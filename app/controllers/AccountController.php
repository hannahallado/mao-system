<?php

/**
 * User account management: password changes, profile updates, avatar upload.
 */
class AccountController extends Controller
{
    private const AVATAR_DIR  = BASE_PATH . '/storage/avatars';
    private const AVATAR_MAX  = 2 * 1024 * 1024;   // 2 MB
    private const AVATAR_MIME = ['image/jpeg', 'image/png', 'image/webp', 'image/gif'];

    // ------------------------------------------------------------------ profile

    public function profile(): void
    {
        $user = Auth::user();
        if (!$user) {
            $this->redirect('/login');
        }
        $dbUser = User::find((int) $user['id']);
        $this->view('account/profile', [
            'title'       => 'My Account',
            'user'        => $dbUser,
            'avatarUrl'   => self::avatarUrl((int) $user['id'], $dbUser['avatar'] ?? null),
            'sectorOptions' => Sector::active(),
            'userSectors'   => array_map('intval', array_column(UserSector::active((int) $user['id']), 'sector_id')),
            'breadcrumbs' => [['Home', '/home'], ['My Account', null]],
        ]);
    }

    public function updateProfile(): void
    {
        $sessionUser = Auth::user();
        if (!$sessionUser) {
            abort(401, 'Not logged in');
        }

        $userId = (int) $sessionUser['id'];
        $old = User::find($userId);
        if (!$old) {
            abort(404, 'User not found.');
        }
        if ($old['role'] !== 'agriculturist') {
            abort(403, 'Only a Municipal Agriculturist can edit account profiles.');
        }

        $role = (string) $this->input('role', $old['role']);
        $errors = [];

        $sectorIds = [];
        $rawSectors = $_POST['sectors'] ?? [];
        if (!is_array($rawSectors)) {
            $errors['sectors'][] = 'Select valid sectors.';
        } else {
            foreach ($rawSectors as $sectorId) {
                $sectorId = (string) $sectorId;
                if (!ctype_digit($sectorId)) {
                    $errors['sectors'][] = 'Select valid sectors.';
                    continue;
                }
                $sectorIds[] = (int) $sectorId;
            }
            $sectorIds = array_values(array_unique($sectorIds));
        }

        $data = [
            'full_name' => $this->input('full_name'),
            'username'  => strtolower((string) $this->input('username', '')),
            'email'     => (string) $this->input('email', ''),
            'role'      => $role,
            'sectors'   => $sectorIds,
        ];
        $validator = Validator::make($data, [
            'full_name' => 'required|max:120',
            'username'  => 'required|min:3|max:50|unique:users,username,' . $userId,
            'email'     => 'nullable|email',
            'role'      => 'required|in:technician,agriculturist',
        ], [
            'full_name' => 'Full name',
            'username'  => 'Username',
            'email'     => 'Email',
            'role'      => 'Role',
        ]);
        foreach ($validator->errors() as $field => $messages) {
            $errors[$field] = array_merge($errors[$field] ?? [], $messages);
        }

        if (!isset($errors['username']) && !preg_match('/^[a-z0-9._-]+$/', $data['username'])) {
            $errors['username'][] = 'Username may only use letters, numbers, dots, dashes and underscores.';
        }

        if ($role === 'technician') {
            if ($sectorIds === []) {
                $errors['sectors'][] = 'At least one sector must be selected for technicians.';
            }
            $activeSectorIds = array_map('intval', array_column(Sector::active(), 'id'));
            if (array_diff($sectorIds, $activeSectorIds)) {
                $errors['sectors'][] = 'One or more selected sectors are unavailable.';
            }
        }

        if ($old['role'] === 'agriculturist' && $role !== 'agriculturist') {
            $otherActiveAgriculturists = (int) (Model::rawOne(
                'SELECT COUNT(*) AS total FROM users WHERE role = ? AND is_active = 1 AND id <> ?',
                ['agriculturist', $userId]
            )['total'] ?? 0);
            if ($otherActiveAgriculturists === 0) {
                $errors['role'][] = 'At least one active Municipal Agriculturist account is required.';
            }
        }

        if ($errors) {
            flash_errors($errors);
            flash_old($data);
            $this->redirect('/account');
        }

        $clean = $validator->validated();
        $row = [
            'full_name' => $clean['full_name'],
            'username'  => $clean['username'],
            'email'     => $clean['email'] ?: null,
            'role'      => $clean['role'],
            'sector'    => $clean['role'] === 'agriculturist' ? 'all' : $old['sector'],
        ];
        User::update($userId, $row);

        if ($clean['role'] === 'technician') {
            $this->updateAccountSectors($userId, $sectorIds);
            $rows = Model::raw(
                'SELECT s.code FROM user_sectors us
                 JOIN sectors s ON s.id = us.sector_id
                 WHERE us.user_id = ? AND us.removed_at IS NULL',
                [$userId]
            );
            $codes = array_values(array_unique(array_column($rows, 'code')));
            $row['sector'] = count($codes) === 1 ? $codes[0] : 'all';
            User::update($userId, ['sector' => $row['sector']]);
        }

        [$before, $after] = AuditService::diff($old, $row, ['full_name', 'username', 'email', 'role']);
        if ($after) {
            AuditService::log('update', 'users', $userId, $before ?: null, $after);
        }

        $_SESSION['user'] = array_merge($_SESSION['user'] ?? [], $row);
        flash('success', 'Account details updated.');
        $this->redirect('/account');
    }

    private function updateAccountSectors(int $userId, array $newSectorIds): void
    {
        $assignments = UserSector::active($userId);
        $currentIds = array_map('intval', array_column($assignments, 'sector_id'));

        foreach ($assignments as $assignment) {
            $sectorId = (int) $assignment['sector_id'];
            if (in_array($sectorId, $newSectorIds, true)) {
                continue;
            }
            UserSector::update($assignment['id'], [
                'removed_at' => date('Y-m-d H:i:s'),
                'removal_reason' => 'Updated by account owner',
            ]);
            $sector = Sector::find($sectorId);
            UserAudit::logAction($userId, 'sectors_removed', $userId, null, [
                'sector_id' => $sectorId,
                'sector_name' => $sector['name'] ?? 'Unknown',
            ]);
        }

        foreach ($newSectorIds as $sectorId) {
            if (in_array($sectorId, $currentIds, true)) {
                continue;
            }
            UserSector::insert([
                'user_id' => $userId,
                'sector_id' => $sectorId,
                'assigned_by' => $userId,
                'assigned_at' => date('Y-m-d H:i:s'),
            ]);
            $sector = Sector::find($sectorId);
            UserAudit::logAction($userId, 'sectors_assigned', $userId, null, [
                'sector_id' => $sectorId,
                'sector_name' => $sector['name'] ?? 'Unknown',
            ]);
        }
    }

    // ------------------------------------------------------------------ avatar

    /**
     * Serve the avatar image from storage (keeps files outside web root).
     * GET /account/avatar?id={userId}
     */
    public function serveAvatar(): void
    {
        $userId = (int) ($_GET['id'] ?? Auth::id());
        $dbUser = User::find($userId);
        $file   = $dbUser['avatar'] ?? null;
        $path   = $file ? self::AVATAR_DIR . '/' . basename($file) : null;

        if (!$path || !is_file($path)) {
            // Return the default SVG placeholder
            header('Content-Type: image/svg+xml');
            header('Cache-Control: public, max-age=3600');
            echo self::defaultAvatarSvg();
            exit;
        }

        $mime = mime_content_type($path) ?: 'image/jpeg';
        header('Content-Type: ' . $mime);
        header('Content-Length: ' . filesize($path));
        header('Cache-Control: private, max-age=86400');
        readfile($path);
        exit;
    }

    /**
     * Handle avatar upload.
     * POST /account/avatar
     */
    public function uploadAvatar(): void
    {
        $user = Auth::user();
        if (!$user) {
            abort(401, 'Not logged in');
        }

        $userId = (int) $user['id'];
        $account = User::find($userId);
        if (!$account) {
            abort(404, 'User not found.');
        }
        if ($account['role'] !== 'agriculturist') {
            abort(403, 'Only a Municipal Agriculturist can change a profile avatar.');
        }
        $back   = '/account';

        $file = $_FILES['avatar'] ?? null;
        if (!$file || ($file['error'] ?? UPLOAD_ERR_NO_FILE) === UPLOAD_ERR_NO_FILE) {
            flash('danger', 'No file was uploaded.');
            $this->redirect($back);
        }

        if ($file['error'] !== UPLOAD_ERR_OK) {
            flash('danger', 'Upload failed (error code ' . $file['error'] . ').');
            $this->redirect($back);
        }

        if ($file['size'] > self::AVATAR_MAX) {
            flash('danger', 'File is too large. Maximum size is 2 MB.');
            $this->redirect($back);
        }

        // Verify the actual MIME type from the file contents, not the browser header
        $mime = mime_content_type($file['tmp_name']);
        if (!in_array($mime, self::AVATAR_MIME, true)) {
            flash('danger', 'Only JPEG, PNG, WebP and GIF images are accepted.');
            $this->redirect($back);
        }

        $ext      = match ($mime) {
            'image/jpeg' => 'jpg',
            'image/png'  => 'png',
            'image/webp' => 'webp',
            'image/gif'  => 'gif',
            default      => 'jpg',
        };
        $filename = 'avatar_' . $userId . '_' . bin2hex(random_bytes(6)) . '.' . $ext;
        $dest     = self::AVATAR_DIR . '/' . $filename;

        if (!is_dir(self::AVATAR_DIR)) {
            mkdir(self::AVATAR_DIR, 0755, true);
        }

        if (!move_uploaded_file($file['tmp_name'], $dest)) {
            flash('danger', 'Could not save the file. Please try again.');
            $this->redirect($back);
        }

        // Delete the previous avatar file if one exists
        $dbUser = User::find($userId);
        if (!empty($dbUser['avatar'])) {
            $old = self::AVATAR_DIR . '/' . basename($dbUser['avatar']);
            if (is_file($old)) {
                @unlink($old);
            }
        }

        User::update($userId, ['avatar' => $filename]);

        // Keep session in sync so the topbar updates immediately
        $_SESSION['user']['avatar'] = $filename;

        flash('success', 'Profile avatar updated.');
        $this->redirect($back);
    }

    // ------------------------------------------------------------------ helpers

    /**
     * Returns the URL to serve a user's avatar (or the default placeholder URL).
     */
    public static function avatarUrl(int $userId, ?string $filename): string
    {
        return url('/account/avatar?id=' . $userId . ($filename ? '&v=' . substr(md5($filename), 0, 8) : ''));
    }

    private static function defaultAvatarSvg(): string
    {
        return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 40 40">'
             . '<circle cx="20" cy="20" r="20" fill="#d1e8d5"/>'
             . '<circle cx="20" cy="15" r="7" fill="#5a9e6f"/>'
             . '<path d="M4 36c0-8.837 7.163-12 16-12s16 3.163 16 12" fill="#5a9e6f"/>'
             . '</svg>';
    }

    // ------------------------------------------------------------------ password

    public function showChangePassword(): void
    {
        $user = Auth::user();
        if (!$user) {
            $this->redirect('/login');
        }
        $_SESSION['show_password_modal'] = true;
        $this->redirect('/home');
    }

    public function changePassword(): void
    {
        $user = Auth::user();
        if (!$user) {
            abort(401, 'Not logged in');
        }

        $userId          = (int) $user['id'];
        $currentPassword = (string) ($_POST['current_password'] ?? '');
        $newPassword     = (string) ($_POST['password'] ?? '');
        $confirmPassword = (string) ($_POST['password_confirm'] ?? '');

        // Determine where to redirect back on error
        $back = !empty($_POST['from_account']) ? '/account' : '/home';

        $dbUser = User::find($userId);
        if (!$dbUser || !password_verify($currentPassword, $dbUser['password_hash'])) {
            flash_errors(['current_password' => ['Current password is incorrect.']]);
            if ($back === '/home') {
                $_SESSION['show_password_modal'] = true;
            }
            $this->redirect($back);
        }

        $errors = [];
        if (empty($newPassword)) {
            $errors['password'][] = 'Password is required.';
        } elseif (strlen($newPassword) < 8) {
            $errors['password'][] = 'Password must be at least 8 characters.';
        } elseif (strlen($newPassword) > 72) {
            $errors['password'][] = 'Password must not exceed 72 characters.';
        }
        if ($newPassword !== $confirmPassword) {
            $errors['password_confirm'][] = 'Passwords do not match.';
        }
        if ($newPassword === $currentPassword) {
            $errors['password'][] = 'New password must be different from the current password.';
        }

        if ($errors) {
            flash_errors($errors);
            if ($back === '/home') {
                $_SESSION['show_password_modal'] = true;
            }
            $this->redirect($back);
        }

        try {
            $newHash = password_hash($newPassword, PASSWORD_DEFAULT);
            User::update($userId, [
                'password_hash'   => $newHash,
                'password_status' => 'active',
                'updated_at'      => date('Y-m-d H:i:s'),
            ]);

            UserAudit::logAction($userId, 'password_changed', $userId);

            $_SESSION['user']['password_status'] = 'active';
            unset($_SESSION['show_password_modal']);

            flash('success', 'Password changed successfully.');
            $this->redirect($back);
        } catch (Exception $e) {
            flash_errors(['password' => ['Failed to change password. Please try again.']]);
            if ($back === '/home') {
                $_SESSION['show_password_modal'] = true;
            }
            $this->redirect($back);
        }
    }
}
