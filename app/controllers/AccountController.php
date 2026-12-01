<?php

/**
 * User account management: password changes, profile updates
 */
class AccountController extends Controller
{
    /**
     * Show change password modal (redirects to home with modal open flag)
     */
    public function showChangePassword(): void
    {
        $user = Auth::user();
        if (!$user) {
            $this->redirect('/login');
        }

        // For first-login flow, show modal and return to home
        $_SESSION['show_password_modal'] = true;
        $this->redirect('/home');
    }

    /**
     * Process password change
     */
    public function changePassword(): void
    {
        $user = Auth::user();
        if (!$user) {
            abort(401, 'Not logged in');
        }

        $userId = (int) $user['id'];
        $currentPassword = (string) ($_POST['current_password'] ?? '');
        $newPassword = (string) ($_POST['password'] ?? '');
        $confirmPassword = (string) ($_POST['password_confirm'] ?? '');

        // Validate current password
        $dbUser = User::find($userId);
        if (!$dbUser || !password_verify($currentPassword, $dbUser['password_hash'])) {
            flash_errors(['current_password' => ['Current password is incorrect.']]);
            $_SESSION['show_password_modal'] = true;
            $this->redirect('/home');
        }

        // Validate new password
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
            $errors['password'][] = 'New password must be different from current password.';
        }

        if ($errors) {
            flash_errors($errors);
            $_SESSION['show_password_modal'] = true;
            $this->redirect('/home');
        }

        // Update password
        try {
            $newHash = password_hash($newPassword, PASSWORD_DEFAULT);
            User::update($userId, [
                'password_hash' => $newHash,
                'password_status' => 'active',  // Mark as no longer needing change
                'updated_at' => date('Y-m-d H:i:s'),
            ]);

            // Log to audit
            UserAudit::logAction($userId, 'password_changed', $userId);

            // Update session
            $_SESSION['user']['password_status'] = 'active';
            unset($_SESSION['show_password_modal']);

            flash('success', 'Password changed successfully.');
            $this->redirect('/home');
        } catch (Exception $e) {
            flash_errors(['password' => ['Failed to change password. Please try again.']]);
            $_SESSION['show_password_modal'] = true;
            $this->redirect('/home');
        }
    }
}
