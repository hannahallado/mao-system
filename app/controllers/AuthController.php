<?php
class AuthController extends Controller
{

    public const LOGIN_URL = '/?login=1';


    public function showLogin(): void
    {
        $this->redirect(Auth::check() ? '/home' : self::LOGIN_URL);
    }

    public function login(): void
    {
        $posted = $this->only(['identifier', 'email', 'username', 'password']);
        $identifier = trim((string) ($posted['identifier'] ?? ''))
            ?: trim((string) ($posted['email'] ?? ''))
            ?: trim((string) ($posted['username'] ?? ''));
        $data = [
            'identifier' => $identifier,
            'password' => (string) ($posted['password'] ?? ''),
        ];
        $back = self::LOGIN_URL;

        if (Auth::lockedOut()) {
            flash('danger', 'Too many failed attempts. Please wait a few minutes and try again.');
            $this->redirect($back);
        }

        $clean = $this->validate($data, [
            'identifier' => 'required|max:255',
            'password' => 'required',
        ], $back, ['identifier' => 'Email or username']);

        if (!Auth::attempt($clean['identifier'], (string) $data['password'])) {
            flash('danger', 'Invalid email, username, or password.');
            flash_old(['identifier' => $clean['identifier']]);
            $this->redirect($back);
        }


        $_SESSION['just_logged_in'] = true;


        $user = Auth::user();
        if ($user && ($user['password_status'] ?? null) === 'needs_change') {
            $_SESSION['show_password_modal'] = true;
        }

        $this->redirect('/home');
    }

    public function logout(): void
    {
        Auth::logout();

        $this->redirect(self::LOGIN_URL);
    }
}
