<?php


class AccountController extends Controller
{
    private const AVATAR_DIR  = BASE_PATH . '/storage/avatars';
    private const AVATAR_MAX  = 2 * 1024 * 1024;
    private const AVATAR_MIME = ['image/jpeg', 'image/png', 'image/webp', 'image/gif'];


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
            'remove_avatar' => (string) $this->input('remove_avatar', '0'),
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

        $avatarFile = $_FILES['avatar'] ?? null;
        $hasAvatarUpload = is_array($avatarFile)
            && ($avatarFile['error'] ?? UPLOAD_ERR_NO_FILE) !== UPLOAD_ERR_NO_FILE;
        if ($hasAvatarUpload) {
            $avatarError = $this->avatarUploadError($avatarFile);
            if ($avatarError !== null) {
                flash('danger', $avatarError);
                flash_old($data);
                $this->redirect('/account');
            }
        }

        $clean = $validator->validated();
        $oldAvatar = $old['avatar'] ?? null;
        $avatar = $oldAvatar;
        if ($hasAvatarUpload) {
            $avatar = $this->storeAvatarUpload($userId, $avatarFile);
            if ($avatar === null) {
                flash('danger', 'Could not save the profile photo. Please try again.');
                flash_old($data);
                $this->redirect('/account');
            }
        } elseif ($data['remove_avatar'] === '1') {
            $avatar = null;
        }

        $row = [
            'full_name' => $clean['full_name'],
            'username'  => $clean['username'],
            'email'     => $clean['email'] ?: null,
            'role'      => $clean['role'],
            'sector'    => $clean['role'] === 'agriculturist' ? 'all' : $old['sector'],
            'avatar'    => $avatar,
        ];
        if (!User::update($userId, $row)) {
            if ($avatar !== $oldAvatar && $avatar !== null && !$this->deleteStoredAvatar($avatar)) {
                error_log('[account-avatar] Could not delete uncommitted avatar for user ' . $userId . PHP_EOL, 3, BASE_PATH . '/storage/logs/app.log');
            }
            flash('danger', 'Could not save account changes. Please try again.');
            flash_old($data);
            $this->redirect('/account');
        }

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

        $avatarCleanupFailed = $oldAvatar !== null
            && $oldAvatar !== $avatar
            && !$this->deleteStoredAvatar($oldAvatar);
        if ($avatarCleanupFailed) {
            error_log('[account-avatar] Could not delete replaced avatar for user ' . $userId . PHP_EOL, 3, BASE_PATH . '/storage/logs/app.log');
        }

        [$before, $after] = AuditService::diff($old, $row, ['full_name', 'username', 'email', 'role']);
        if ($after) {
            AuditService::log('update', 'users', $userId, $before ?: null, $after);
        }

        $_SESSION['user'] = array_merge($_SESSION['user'] ?? [], $row);
        if ($avatarCleanupFailed) {
            flash('danger', 'Account details were saved, but the previous profile photo file could not be deleted.');
        } else {
            flash('success', 'Account details updated.');
        }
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


    public function serveAvatar(): void
    {
        $userId = (int) ($_GET['id'] ?? Auth::id());
        $dbUser = User::find($userId);
        $file   = $dbUser['avatar'] ?? null;
        $path   = $file ? self::AVATAR_DIR . '/' . basename($file) : null;

        if (!$path || !is_file($path)) {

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

        if ((string) $this->input('remove_avatar', '0') === '1') {
            if (!User::update($userId, ['avatar' => null])) {
                flash('danger', 'Could not remove the profile avatar. Please try again.');
                $this->redirect($back);
            }

            $_SESSION['user']['avatar'] = null;
            if (!$this->deleteStoredAvatar($account['avatar'] ?? null)) {
                error_log('[account-avatar] Could not delete stored avatar for user ' . $userId . PHP_EOL, 3, BASE_PATH . '/storage/logs/app.log');
                flash('danger', 'The profile avatar was removed, but its image file could not be deleted.');
                $this->redirect($back);
            }

            flash('success', 'Profile avatar removed.');
            $this->redirect($back);
        }

        $file = $_FILES['avatar'] ?? null;
        if (!$file || ($file['error'] ?? UPLOAD_ERR_NO_FILE) === UPLOAD_ERR_NO_FILE) {
            flash('danger', 'No file was uploaded.');
            $this->redirect($back);
        }

        $avatarError = $this->avatarUploadError($file);
        if ($avatarError !== null) {
            flash('danger', $avatarError);
            $this->redirect($back);
        }

        $filename = $this->storeAvatarUpload($userId, $file);
        if ($filename === null) {
            flash('danger', 'Could not save the file. Please try again.');
            $this->redirect($back);
        }

        $oldAvatar = $account['avatar'] ?? null;
        if (!User::update($userId, ['avatar' => $filename])) {
            if (!$this->deleteStoredAvatar($filename)) {
                error_log('[account-avatar] Could not delete uncommitted avatar for user ' . $userId . PHP_EOL, 3, BASE_PATH . '/storage/logs/app.log');
            }
            flash('danger', 'Could not save the profile avatar. Please try again.');
            $this->redirect($back);
        }


        $_SESSION['user']['avatar'] = $filename;

        if (!$this->deleteStoredAvatar($oldAvatar)) {
            error_log('[account-avatar] Could not delete replaced avatar for user ' . $userId . PHP_EOL, 3, BASE_PATH . '/storage/logs/app.log');
            flash('danger', 'The profile avatar was updated, but its previous image file could not be deleted.');
            $this->redirect($back);
        }

        flash('success', 'Profile avatar updated.');
        $this->redirect($back);
    }

    private function avatarUploadError(array $file): ?string
    {
        $error = (int) ($file['error'] ?? UPLOAD_ERR_NO_FILE);
        if ($error !== UPLOAD_ERR_OK) {
            return $error === UPLOAD_ERR_NO_FILE
                ? 'No file was uploaded.'
                : 'Upload failed (error code ' . $error . ').';
        }

        if ((int) ($file['size'] ?? 0) > self::AVATAR_MAX) {
            return 'File is too large. Maximum size is 2 MB.';
        }

        $temporaryPath = (string) ($file['tmp_name'] ?? '');
        if ($temporaryPath === '' || !is_file($temporaryPath)) {
            return 'The uploaded file could not be read. Please try again.';
        }

        $mime = mime_content_type($temporaryPath);
        if (!in_array($mime, self::AVATAR_MIME, true)) {
            return 'Only JPEG, PNG, WebP and GIF images are accepted.';
        }

        return null;
    }

    private function storeAvatarUpload(int $userId, array $file): ?string
    {
        $mime = mime_content_type($file['tmp_name']);
        $extension = match ($mime) {
            'image/jpeg' => 'jpg',
            'image/png' => 'png',
            'image/webp' => 'webp',
            'image/gif' => 'gif',
        };

        if (!is_dir(self::AVATAR_DIR) && !mkdir(self::AVATAR_DIR, 0755, true) && !is_dir(self::AVATAR_DIR)) {
            return null;
        }
        if (!is_writable(self::AVATAR_DIR)) {
            return null;
        }

        $filename = 'avatar_' . $userId . '_' . bin2hex(random_bytes(6)) . '.' . $extension;
        $destination = self::AVATAR_DIR . '/' . $filename;
        return move_uploaded_file($file['tmp_name'], $destination) ? $filename : null;
    }

    private function deleteStoredAvatar(?string $filename): bool
    {
        if (!$filename) {
            return true;
        }

        $path = self::AVATAR_DIR . '/' . basename($filename);
        return !is_file($path) || @unlink($path);
    }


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
