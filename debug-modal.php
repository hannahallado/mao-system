<?php
/**
 * Debug modal visibility issue
 * This simulates the full flow: login -> homeController -> view rendering
 */
require_once __DIR__ . '/app/bootstrap.php';

// Get tech2 user from database
$user = Model::query('SELECT * FROM users WHERE username = ? LIMIT 1', ['tech2'])->fetch();

echo "=== PHASE 1: Database ===\n";
echo "tech2 user ID: " . $user['id'] . "\n";
echo "tech2 password_hash: " . substr($user['password_hash'], 0, 20) . "...\n";
echo "tech2 password_status: " . ($user['password_status'] ?? 'NULL') . "\n";
echo "\n";

// Simulate Auth::attempt() - what happens on successful login
echo "=== PHASE 2: Auth::attempt() simulation ===\n";
session_start();
$_SESSION['user'] = [
    'id'        => (int) $user['id'],
    'full_name' => $user['full_name'],
    'username'  => $user['username'],
    'role'      => $user['role'],
    'sector'    => $user['sector'],
    'password_status' => $user['password_status'],
];
echo "Session set: " . json_encode($_SESSION['user']) . "\n";
echo "Auth::user() returns: " . json_encode(Auth::user()) . "\n";
echo "\n";

// Check HomeController logic
echo "=== PHASE 3: HomeController check ===\n";
$user = Auth::user();
$showPasswordModal = false;

if ($user && $user['password_status'] === 'needs_change') {
    echo "✓ Condition met: showPasswordModal = TRUE\n";
    $showPasswordModal = true;
} elseif (isset($_SESSION['show_password_modal'])) {
    echo "✓ Session flag set: showPasswordModal = TRUE\n";
    $showPasswordModal = true;
    unset($_SESSION['show_password_modal']);
} else {
    echo "✗ Condition NOT met: showPasswordModal = FALSE\n";
}

echo "showPasswordModal final value: " . ($showPasswordModal ? 'TRUE' : 'FALSE') . "\n";
echo "\n";

// Check view rendering
echo "=== PHASE 4: View rendering ===\n";
echo "PHP in view will see:\n";
echo "  \$showPasswordModal = " . ($showPasswordModal ? 'true' : 'false') . "\n";
echo "  Auth::user()['password_status'] = '" . Auth::user()['password_status'] . "'\n";
echo "\n";

// Generate the JavaScript that will execute
echo "=== PHASE 5: JavaScript output ===\n";
echo "JavaScript will execute:\n";
?>

<script>
console.log('showPasswordModal: <?= $showPasswordModal ? "true" : "false" ?>');
console.log('Auth status: <?= Auth::user()['password_status'] ?>');
<?php if ($showPasswordModal): ?>
    console.log('Modal should be shown');
<?php else: ?>
    console.log('Modal should NOT be shown');
<?php endif; ?>
</script>
<?php
