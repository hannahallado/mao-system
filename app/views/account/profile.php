<?php
$securityActive = errors('current_password') || errors('password') || errors('password_confirm');
$canEditProfile = $user['role'] === 'agriculturist';
$hasAvatar = !empty($user['avatar']);
$profileRole = (string) old('role', $user['role']);
$selectedSectors = old('sectors', $userSectors);
if (!is_array($selectedSectors)) {
    $selectedSectors = [];
}
$selectedSectors = array_map('strval', $selectedSectors);
$roleOptions = SystemController::ROLES;
?>

<div class="page-head">
    <div>
        <h1>My Account</h1>
    </div>
</div>

<div class="account-settings-layout">
    <div class="row g-3 align-items-start">
        <div class="col-lg-4 col-md-5">
            <div class="card text-center account-profile-card">
                <div class="card-body py-4">
                    <div class="account-avatar-wrap mb-3">
                        <img src="<?= e($avatarUrl) ?>" alt="Profile avatar" class="account-avatar-img" id="avatarPreview">
                    </div>
                    <h2 class="account-profile-name"><?= e($user['full_name']) ?></h2>
                    <span class="account-role-badge">
                        <i class="bi bi-person-badge" aria-hidden="true"></i>
                        <?= e(SystemController::ROLES[$user['role']] ?? $user['role']) ?>
                    </span>
                    <dl class="detail-list account-summary-list mt-3 text-start">
                        <div><dt>Username</dt><dd><?= e($user['username']) ?></dd></div>
                        <div><dt>Email</dt><dd><?= e($user['email'] ?: '—') ?></dd></div>
                        <div><dt>Last login</dt><dd><?= $user['last_login_at'] ? e(format_date($user['last_login_at'])) : '—' ?></dd></div>
                    </dl>

                    <?php if ($canEditProfile): ?>
                        <form method="post" action="<?= e(url('/account/avatar')) ?>" enctype="multipart/form-data" id="avatarForm" class="d-none">
                            <?= Csrf::field() ?>
                            <input type="file" id="avatarFileInput" name="avatar" accept="image/jpeg,image/png,image/webp,image/gif" class="d-none">
                        </form>
                    <?php endif; ?>
                </div>
            </div>
        </div>

        <div class="col-lg-8 col-md-7">
            <ul class="nav nav-tabs module-tabs" role="tablist" aria-label="Account settings">
                <li class="nav-item" role="presentation">
                    <button class="nav-link <?= $securityActive ? '' : 'active' ?>" id="account-profile-tab" data-bs-toggle="tab" data-bs-target="#account-profile-pane" type="button" role="tab" aria-controls="account-profile-pane" aria-selected="<?= $securityActive ? 'false' : 'true' ?>">
                        <i class="bi bi-person" aria-hidden="true"></i> Profile
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link <?= $securityActive ? 'active' : '' ?>" id="account-security-tab" data-bs-toggle="tab" data-bs-target="#account-security-pane" type="button" role="tab" aria-controls="account-security-pane" aria-selected="<?= $securityActive ? 'true' : 'false' ?>">
                        <i class="bi bi-shield-lock" aria-hidden="true"></i> Security
                    </button>
                </li>
            </ul>

            <div class="tab-content">
                <div class="tab-pane fade <?= $securityActive ? '' : 'show active' ?>" id="account-profile-pane" role="tabpanel" aria-labelledby="account-profile-tab" tabindex="0">
                    <?php if ($canEditProfile): ?>
                        <div class="account-profile-edit-layout">
                            <div class="account-profile-photo-col">
                                <div class="card h-100">
                                    <div class="card-header account-card-header">
                                        <span class="card-title-icon"><i class="bi bi-camera-fill" aria-hidden="true"></i> Profile Photo</span>
                                    </div>
                                    <div class="card-body d-flex align-items-center justify-content-center">
                                        <button type="button" class="reg-photo-box account-profile-photo-box<?= $hasAvatar ? ' has-photo' : '' ?>" id="avatarDropzone" aria-label="Change profile photo">
                                            <i class="bi bi-camera reg-photo-icon" id="avatarUploadIcon" aria-hidden="true"<?= $hasAvatar ? ' hidden' : '' ?>></i>
                                            <img src="<?= $hasAvatar ? e($avatarUrl) : '' ?>" alt="" class="reg-photo-preview" id="avatarUploadPreview"<?= $hasAvatar ? '' : ' hidden' ?>>
                                            <span class="reg-photo-label">Change Profile Photo</span>
                                            <span class="reg-photo-hint">JPG, PNG, WebP or GIF<br>Maximum 2 MB</span>
                                        </button>
                                    </div>
                                </div>
                            </div>

                            <form method="post" action="<?= e(url('/account/profile')) ?>" id="accountProfileForm" novalidate>
                                <?= Csrf::field() ?>
                                <div class="card h-100">
                                    <div class="card-header account-card-header">
                                        <span class="card-title-icon"><i class="bi bi-person-fill" aria-hidden="true"></i> Account Details</span>
                                    </div>
                                    <div class="card-body">
                                        <div class="row g-3">
                                            <?= Ui::input('full_name', 'Full name', ['required' => true, 'maxlength' => 120, 'value' => old('full_name', $user['full_name'])]) ?>
                                            <?= Ui::input('username', 'Username', ['required' => true, 'maxlength' => 50, 'value' => old('username', $user['username']), 'help' => 'Letters, numbers, dots, dashes, underscores.']) ?>
                                            <?= Ui::input('email', 'Email', ['type' => 'email', 'maxlength' => 255, 'value' => old('email', $user['email'] ?? '')]) ?>
                                            <?= Ui::select('role', 'Role', $roleOptions, ['required' => true, 'value' => $profileRole]) ?>
                                            <div class="col-12" id="accountSectorsWrapper"<?= $profileRole === 'technician' ? '' : ' style="display: none;"' ?>>
                                                <fieldset class="mb-0">
                                                    <legend class="form-label">Sectors <span class="text-danger">*</span></legend>
                                                    <div class="sectors-checkboxes">
                                                        <?php foreach ($sectorOptions as $sector): ?>
                                                            <?php $sectorId = (string) $sector['id']; ?>
                                                            <div class="form-check">
                                                                <input class="form-check-input account-sector-checkbox" type="checkbox" name="sectors[]" value="<?= e($sectorId) ?>"
                                                                       id="account_sector_<?= e($sectorId) ?>" <?= in_array($sectorId, $selectedSectors, true) ? 'checked' : '' ?>>
                                                                <label class="form-check-label" for="account_sector_<?= e($sectorId) ?>"><?= e($sector['name']) ?></label>
                                                            </div>
                                                        <?php endforeach; ?>
                                                    </div>
                                                    <div class="invalid-feedback d-block" id="accountSectorsError"<?= errors('sectors') ? '' : ' style="display: none;"' ?>><?= e(errors('sectors') ?: 'At least one sector must be selected for technicians.') ?></div>
                                                </fieldset>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="card-footer d-flex justify-content-end">
                                        <button type="submit" class="btn btn-primary btn-sm">Save Account Details</button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    <?php else: ?>
                        <div class="card">
                            <div class="card-header account-card-header">
                                <span class="card-title-icon"><i class="bi bi-person-fill" aria-hidden="true"></i> Account Details</span>
                            </div>
                            <div class="card-body">
                                <dl class="detail-list account-detail-list">
                                    <div><dt>Full name</dt><dd><?= e($user['full_name']) ?></dd></div>
                                    <div><dt>Username</dt><dd><?= e($user['username']) ?></dd></div>
                                    <div><dt>Email</dt><dd><?= e($user['email'] ?: '—') ?></dd></div>
                                    <div><dt>Role</dt><dd><?= e(SystemController::ROLES[$user['role']] ?? $user['role']) ?></dd></div>
                                </dl>
                                <p class="text-muted small mt-3 mb-0">Profile changes are managed by a Municipal Agriculturist.</p>
                            </div>
                        </div>
                    <?php endif; ?>
                </div>

                <div class="tab-pane fade <?= $securityActive ? 'show active' : '' ?>" id="account-security-pane" role="tabpanel" aria-labelledby="account-security-tab" tabindex="0">
                    <form method="post" action="<?= e(url('/account/password')) ?>" novalidate autocomplete="off">
                        <?= Csrf::field() ?>
                        <input type="hidden" name="from_account" value="1">
                        <div class="card">
                            <div class="card-header account-card-header">
                                <span class="card-title-icon"><i class="bi bi-shield-lock" aria-hidden="true"></i> Security</span>
                            </div>
                            <div class="card-body">
                                <div class="row g-3">
                                    <?= Ui::input('current_password', 'Current password', ['type' => 'password', 'required' => true, 'maxlength' => 72, 'col' => 'col-12']) ?>
                                    <?= Ui::input('password', 'New password', ['type' => 'password', 'required' => true, 'maxlength' => 72, 'col' => 'col-md-6', 'help' => 'At least 8 characters.']) ?>
                                    <?= Ui::input('password_confirm', 'Confirm new password', ['type' => 'password', 'required' => true, 'maxlength' => 72, 'col' => 'col-md-6']) ?>
                                </div>
                            </div>
                            <div class="card-footer d-flex justify-content-end">
                                <button type="submit" class="btn btn-primary btn-sm">Change Password</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
(function () {
    // Avatar: preview then auto-submit when a file is chosen
    const fileInput = document.getElementById('avatarFileInput');
    const preview   = document.getElementById('avatarPreview');
    const form      = document.getElementById('avatarForm');
    const uploadPreview = document.getElementById('avatarUploadPreview');
    const uploadIcon = document.getElementById('avatarUploadIcon');
    const dropzone = document.getElementById('avatarDropzone');
    const profileForm = document.getElementById('accountProfileForm');
    const roleSelect = document.getElementById('f_role');
    const sectorsWrapper = document.getElementById('accountSectorsWrapper');
    const sectorCheckboxes = document.querySelectorAll('.account-sector-checkbox');
    const sectorsError = document.getElementById('accountSectorsError');

    if (fileInput && preview && form) {
        if (dropzone) {
            dropzone.addEventListener('click', function () {
                fileInput.click();
            });
            dropzone.addEventListener('dragover', function (e) {
                e.preventDefault();
                dropzone.classList.add('is-dragover');
            });
            dropzone.addEventListener('dragleave', function () {
                dropzone.classList.remove('is-dragover');
            });
            dropzone.addEventListener('drop', function (e) {
                e.preventDefault();
                dropzone.classList.remove('is-dragover');
                if (!e.dataTransfer.files.length) return;
                fileInput.files = e.dataTransfer.files;
                fileInput.dispatchEvent(new Event('change', { bubbles: true }));
            });
        }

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
            reader.onload = function (e) {
                preview.src = e.target.result;
                if (uploadPreview) {
                    uploadPreview.src = e.target.result;
                    uploadPreview.hidden = false;
                }
                if (uploadIcon) uploadIcon.hidden = true;
                if (dropzone) dropzone.classList.add('has-photo');
            };
            reader.readAsDataURL(file);

            // Submit
            form.submit();
        });
    }

    if (profileForm && roleSelect && sectorsWrapper) {
        roleSelect.addEventListener('change', function () {
            sectorsWrapper.style.display = roleSelect.value === 'technician' ? '' : 'none';
            if (sectorsError) sectorsError.style.display = 'none';
        });

        profileForm.addEventListener('submit', function (e) {
            if (roleSelect.value === 'technician' && !Array.from(sectorCheckboxes).some((checkbox) => checkbox.checked)) {
                e.preventDefault();
                if (sectorsError) {
                    sectorsError.textContent = 'At least one sector must be selected for technicians.';
                    sectorsError.style.display = 'block';
                }
                sectorsWrapper.querySelector('input[type="checkbox"]')?.focus();
                return;
            }
        });
    }
})();
</script>
