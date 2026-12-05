<?= Ui::pageHead('My Account') ?>

<div class="row g-3 account-page">
    <!-- Avatar card -->
    <div class="col-lg-4 col-md-5">
        <section class="card account-profile-card h-100">
            <div class="card-body">
                <div class="account-avatar-wrap">
                    <img src="<?= e($avatarUrl) ?>" alt="Profile photo" class="account-avatar-img" id="avatarPreview">
                    <label for="avatarFileInput" class="account-avatar-edit" title="Change photo" aria-label="Change profile photo">
                        <i class="bi bi-camera-fill" aria-hidden="true"></i>
                    </label>
                </div>
                <h2 class="account-profile-name"><?= e($user['full_name']) ?></h2>
                <span class="account-role-badge">
                    <i class="bi bi-shield-check" aria-hidden="true"></i>
                    <?= e($user['role'] === 'agriculturist' ? 'Municipal Agriculturist' : 'Agricultural Technologist') ?>
                </span>

                <!-- Hidden upload form — triggered by clicking the camera icon -->
                <form method="post" action="<?= url('/account/avatar') ?>" enctype="multipart/form-data" id="avatarForm" class="d-none">
                    <?= Csrf::field() ?>
                    <input type="file" id="avatarFileInput" name="avatar" accept="image/jpeg,image/png,image/webp,image/gif" class="d-none">
                </form>
                <p class="account-photo-hint">JPEG, PNG, WebP or GIF · max 2 MB</p>
            </div>
        </section>
    </div>

    <!-- Account details card -->
    <div class="col-lg-8 col-md-7">
        <section class="card account-details-card h-100">
            <div class="card-header account-details-header">
                <h2 class="card-title-icon account-details-title">
                    <i class="bi bi-person-fill" aria-hidden="true"></i> Account Details
                </h2>
                <button type="button" class="btn btn-primary btn-sm" id="openChangePasswordBtn">
                    <i class="bi bi-key" aria-hidden="true"></i> Change Password
                </button>
            </div>
            <div class="card-body">
                <dl class="detail-list account-detail-list">
                    <div><dt>Full name</dt><dd><?= e($user['full_name']) ?></dd></div>
                    <div><dt>Username</dt><dd><?= e($user['username']) ?></dd></div>
                    <div><dt>Email</dt><dd><?= e($user['email'] ?? '') ?: '—' ?></dd></div>
                    <div><dt>Last login</dt><dd><?= $user['last_login_at'] ? e(format_date($user['last_login_at'])) : '—' ?></dd></div>
                </dl>
            </div>
        </section>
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
