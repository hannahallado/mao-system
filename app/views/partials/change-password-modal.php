<?php
/**
 * Change Password Modal
 * Reusable modal for password changes (login + account settings)
 * 
 * Usage:
 *   require 'partials/change-password-modal.php'
 * or in a view:
 *   include('partials/change-password-modal.php')
 */
?>

<div class="modal fade" id="changePasswordModal" tabindex="-1" aria-labelledby="changePasswordTitle" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
    <div class="modal-dialog modal-dialog-centered">
        <form class="modal-content" method="post" action="<?= e(url('/account/password')) ?>" novalidate autocomplete="off">
            <div class="modal-header">
                <h5 class="modal-title" id="changePasswordTitle">Change Password</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" id="changePasswordClose"></button>
            </div>
            <div class="modal-body">
                <?= Csrf::field() ?>

                <?php if (errors()): ?>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <?php foreach (errors() as $field => $errs): ?>
                            <?php foreach ((array) $errs as $err): ?>
                                <div><?= e($err) ?></div>
                            <?php endforeach; ?>
                        <?php endforeach; ?>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                <?php endif; ?>

                <div class="mb-3">
                    <label for="f_current_password" class="form-label">Current Password <span class="text-danger">*</span></label>
                    <input type="password" class="form-control<?= errors('current_password') ? ' is-invalid' : '' ?>" 
                           id="f_current_password" name="current_password" required maxlength="72" autocomplete="current-password">
                    <?php if (errors('current_password')): ?>
                        <div class="invalid-feedback d-block">
                            <?php foreach ((array) errors('current_password') as $err): ?>
                                <div><?= e($err) ?></div>
                            <?php endforeach; ?>
                        </div>
                    <?php endif; ?>
                </div>

                <div class="mb-3">
                    <label for="f_password" class="form-label">New Password <span class="text-danger">*</span></label>
                    <input type="password" class="form-control<?= errors('password') ? ' is-invalid' : '' ?>" 
                           id="f_password" name="password" required maxlength="72" autocomplete="new-password">
                    <small class="form-text text-muted d-block mt-2">At least 8 characters</small>
                    <?php if (errors('password')): ?>
                        <div class="invalid-feedback d-block">
                            <?php foreach ((array) errors('password') as $err): ?>
                                <div><?= e($err) ?></div>
                            <?php endforeach; ?>
                        </div>
                    <?php endif; ?>
                </div>

                <div class="mb-3">
                    <label for="f_password_confirm" class="form-label">Confirm New Password <span class="text-danger">*</span></label>
                    <input type="password" class="form-control<?= errors('password_confirm') ? ' is-invalid' : '' ?>" 
                           id="f_password_confirm" name="password_confirm" required maxlength="72" autocomplete="new-password">
                    <?php if (errors('password_confirm')): ?>
                        <div class="invalid-feedback d-block">
                            <?php foreach ((array) errors('password_confirm') as $err): ?>
                                <div><?= e($err) ?></div>
                            <?php endforeach; ?>
                        </div>
                    <?php endif; ?>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal" id="changePasswordCancel">Cancel</button>
                <button type="submit" class="btn btn-primary">Change Password</button>
            </div>
        </form>
    </div>
</div>

<script>
(function() {
    const modal = document.getElementById('changePasswordModal');
    if (!modal) return;

    // Auto-show modal if there are validation errors from a failed attempt
    if (document.querySelector('#changePasswordModal .alert-danger')) {
        new bootstrap.Modal(modal).show();
    }

    // Reset form when modal closes (voluntary flow only; forced mode never reaches this)
    modal.addEventListener('hidden.bs.modal', function() {
        const form = modal.querySelector('form');
        if (form) form.reset();
    });
})();
</script>
