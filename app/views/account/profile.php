<div class="page-head">
    <div>
        <h1>My Account</h1>
    </div>
</div>

<div class="row g-3">
    <!-- Avatar card -->
    <div class="col-lg-4 col-md-5">
        <div class="card text-center">
            <div class="card-body py-4">
                <div class="account-avatar-wrap mb-3">
                    <img src="<?= e($avatarUrl) ?>" alt="Profile photo" class="account-avatar-img" id="avatarPreview">
                    <label for="avatarFileInput" class="account-avatar-edit" title="Change photo" aria-label="Change profile photo">
                        <i class="bi bi-camera-fill" aria-hidden="true"></i>
                    </label>
                </div>
                <div class="fw-semibold"><?= e($user['full_name']) ?></div>
                <div class="text-muted small"><?= e($user['role'] === 'agriculturist' ? 'Municipal Agriculturist' : 'Agricultural Technologist') ?></div>

                <!-- Hidden upload form — triggered by clicking the camera icon -->
                <form method="post" action="<?= url('/account/avatar') ?>" enctype="multipart/form-data" id="avatarForm" class="d-none">
                    <?= Csrf::field() ?>
                    <input type="file" id="avatarFileInput" name="avatar" accept="image/jpeg,image/png,image/webp,image/gif" class="d-none">
                </form>
                <p class="text-muted small mt-2 mb-0">JPEG, PNG, WebP or GIF · max 2 MB</p>
            </div>
        </div>
    </div>

    <!-- Account details card -->
    <div class="col-lg-8 col-md-7">
        <div class="card h-100">
            <div class="card-header">
                <span class="card-title-icon"><i class="bi bi-person-fill" aria-hidden="true"></i> Account Details</span>
            </div>
            <div class="card-body">
                <dl class="detail-list">
                    <div><dt>Full name</dt><dd><?= e($user['full_name']) ?></dd></div>
                    <div><dt>Username</dt><dd><?= e($user['username']) ?></dd></div>
                    <div><dt>Role</dt><dd><?= e($user['role'] === 'agriculturist' ? 'Municipal Agriculturist' : 'Agricultural Technologist') ?></dd></div>
                    <div><dt>Last login</dt><dd><?= $user['last_login_at'] ? e(format_date($user['last_login_at'])) : '—' ?></dd></div>
                </dl>
            </div>
            <div class="card-footer">
                <button type="button" class="btn btn-primary btn-sm" id="openChangePasswordBtn">
                    <i class="bi bi-key" aria-hidden="true"></i> Change Password
                </button>
            </div>
        </div>
    </div>
</div>

<?php require APP_PATH . '/views/partials/change-password-modal.php'; ?>

<script>
(function () {
    // Change password modal
    const pwBtn = document.getElementById('openChangePasswordBtn');
    if (pwBtn) pwBtn.addEventListener('click', function () {
        const el = document.getElementById('changePasswordModal');
        if (el) new bootstrap.Modal(el).show();
    });

    // Avatar: preview then auto-submit when a file is chosen
    const fileInput = document.getElementById('avatarFileInput');
    const preview   = document.getElementById('avatarPreview');
    const form      = document.getElementById('avatarForm');

    if (fileInput && preview && form) {
        fileInput.addEventListener('change', function () {
            const file = this.files[0];
            if (!file) return;

            // Client-side size check (2 MB)
            if (file.size > 2 * 1024 * 1024) {
                alert('File is too large. Maximum size is 2 MB.');
                this.value = '';
                return;
            }

            // Show instant preview before upload
            const reader = new FileReader();
            reader.onload = function (e) { preview.src = e.target.result; };
            reader.readAsDataURL(file);

            // Submit
            form.submit();
        });
    }
})();
</script>
