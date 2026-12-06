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
$avatarRemovalPending = (string) old('remove_avatar', '0') === '1';
$showUploadAvatar = $hasAvatar && !$avatarRemovalPending;
$originalSectors = array_map('strval', $userSectors);
sort($originalSectors, SORT_STRING);
$originalProfileState = [
    'full_name' => (string) $user['full_name'],
    'username' => (string) $user['username'],
    'email' => (string) ($user['email'] ?? ''),
    'role' => (string) $user['role'],
    'sectors' => $originalSectors,
    'avatar' => $hasAvatar ? 'existing' : null,
];
?>

<div class="page-head">
    <div>
        <h1>My Account</h1>
    </div>
</div>

<div class="account-settings-layout">
    <div class="row g-3 align-items-start account-settings-grid">
        <div class="col-lg-4 col-md-5 account-profile-column">
            <div class="card text-center account-profile-card">
                <div class="card-body py-4">
                    <div class="account-avatar-wrap mb-3">
                        <img src="<?= e($avatarUrl) ?>" data-default-src="<?= e(AccountController::avatarUrl((int) $user['id'], null)) ?>" alt="Profile avatar" class="account-avatar-img" id="avatarPreview">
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
                </div>
            </div>
        </div>

        <div class="col-lg-8 col-md-7 account-content-column">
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
                        <form method="post" action="<?= e(url('/account/profile')) ?>" enctype="multipart/form-data" id="accountProfileForm" data-original-state="<?= e(json_encode($originalProfileState, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES)) ?>" novalidate>
                            <?= Csrf::field() ?>
                            <input type="hidden" name="remove_avatar" id="removeAvatarInput" value="<?= $avatarRemovalPending ? '1' : '0' ?>">
                            <div class="card account-profile-edit-card">
                                <div class="card-body">
                                    <div class="account-profile-edit-layout">
                                        <div class="account-profile-section-title account-profile-photo-title">
                                            <span class="card-title-icon"><i class="bi bi-camera-fill" aria-hidden="true"></i> Profile Photo</span>
                                        </div>
                                        <div class="account-profile-section-title account-profile-details-title">
                                            <span class="card-title-icon"><i class="bi bi-person-fill" aria-hidden="true"></i> Account Details</span>
                                        </div>
                                        <div class="account-profile-photo-col">
                                            <div class="account-profile-photo-wrap">
                                                <button type="button" class="reg-photo-box account-profile-photo-box<?= $showUploadAvatar ? ' has-photo' : '' ?>" id="avatarDropzone" aria-label="Change profile photo">
                                                    <i class="bi bi-camera reg-photo-icon" id="avatarUploadIcon" aria-hidden="true"<?= $showUploadAvatar ? ' hidden' : '' ?>></i>
                                                    <img src="<?= $showUploadAvatar ? e($avatarUrl) : '' ?>" data-original-src="<?= $hasAvatar ? e($avatarUrl) : '' ?>" alt="" class="reg-photo-preview" id="avatarUploadPreview"<?= $showUploadAvatar ? '' : ' hidden' ?>>
                                                    <span class="reg-photo-label">Change Profile Photo</span>
                                                    <span class="reg-photo-hint">JPG, PNG, WebP or GIF<br>Maximum 2 MB</span>
                                                </button>
                                                <button type="button" class="x-close-btn reg-photo-remove account-avatar-remove" id="avatarRemoveButton" aria-label="Remove profile photo"<?= $showUploadAvatar ? '' : ' hidden' ?>>
                                                    <span class="bar"></span><span class="bar"></span>
                                                </button>
                                            </div>
                                            <input type="file" id="avatarFileInput" name="avatar" accept="image/jpeg,image/png,image/webp,image/gif" class="d-none">
                                        </div>
                                        <div class="account-profile-details-col">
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
                                    </div>
                                </div>
                                <div class="card-footer d-flex justify-content-end">
                                    <button type="submit" class="btn btn-primary btn-sm" id="accountProfileSaveButton" disabled>Save Changes</button>
                                </div>
                            </div>
                        </form>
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

    const fileInput = document.getElementById('avatarFileInput');
    const preview   = document.getElementById('avatarPreview');
    const uploadPreview = document.getElementById('avatarUploadPreview');
    const uploadIcon = document.getElementById('avatarUploadIcon');
    const dropzone = document.getElementById('avatarDropzone');
    const removeAvatarButton = document.getElementById('avatarRemoveButton');
    const removeAvatarInput = document.getElementById('removeAvatarInput');
    const topbarPreview = document.querySelector('.profile-avatar-img');
    const defaultAvatarUrl = preview ? preview.dataset.defaultSrc : '';
    const profileForm = document.getElementById('accountProfileForm');
    const saveButton = document.getElementById('accountProfileSaveButton');
    const roleSelect = document.getElementById('f_role');
    const sectorsWrapper = document.getElementById('accountSectorsWrapper');
    const sectorCheckboxes = document.querySelectorAll('.account-sector-checkbox');
    const sectorsError = document.getElementById('accountSectorsError');
    const originalProfileState = profileForm ? JSON.parse(profileForm.dataset.originalState || '{}') : {};
    const originalProfileAvatarUrl = preview ? preview.getAttribute('src') : '';
    const originalUploadAvatarUrl = uploadPreview ? uploadPreview.dataset.originalSrc : '';

    function renderAvatar(src, hasPhoto) {
        const avatarSrc = hasPhoto ? src : defaultAvatarUrl;
        if (preview && avatarSrc) preview.src = avatarSrc;
        if (topbarPreview && avatarSrc) topbarPreview.src = avatarSrc;
        if (uploadPreview) {
            if (hasPhoto) {
                uploadPreview.src = src;
                uploadPreview.hidden = false;
            } else {
                uploadPreview.removeAttribute('src');
                uploadPreview.hidden = true;
            }
        }
        if (uploadIcon) uploadIcon.hidden = hasPhoto;
        if (dropzone) dropzone.classList.toggle('has-photo', hasPhoto);
        if (removeAvatarButton) removeAvatarButton.hidden = !hasPhoto;
    }

    function currentProfileState() {
        const file = fileInput && fileInput.files ? fileInput.files[0] : null;
        const sectors = Array.from(profileForm.querySelectorAll('.account-sector-checkbox:checked'))
            .map((checkbox) => checkbox.value)
            .sort();
        return {
            full_name: profileForm.elements.namedItem('full_name').value,
            username: profileForm.elements.namedItem('username').value,
            email: profileForm.elements.namedItem('email').value,
            role: profileForm.elements.namedItem('role').value,
            sectors: sectors,
            avatar: file
                ? { name: file.name, size: file.size, lastModified: file.lastModified }
                : removeAvatarInput.value === '1' ? null : originalProfileState.avatar
        };
    }

    function updateSaveButton() {
        if (!saveButton || !profileForm) return;
        saveButton.disabled = JSON.stringify(currentProfileState()) === JSON.stringify(originalProfileState);
    }

    if (fileInput && preview && profileForm) {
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


            if (file.size > 2 * 1024 * 1024) {
                alert('File is too large. Maximum size is 2 MB.');
                this.value = '';
                if (removeAvatarInput) removeAvatarInput.value = '0';
                renderAvatar(
                    originalProfileState.avatar ? originalUploadAvatarUrl || originalProfileAvatarUrl : defaultAvatarUrl,
                    Boolean(originalProfileState.avatar)
                );
                updateSaveButton();
                return;
            }

            const reader = new FileReader();
            reader.onload = function () {
                if (typeof reader.result !== 'string') {
                    alert('The selected photo could not be previewed. Please try another image.');
                    fileInput.value = '';
                    if (removeAvatarInput) removeAvatarInput.value = '0';
                    renderAvatar(
                        originalProfileState.avatar ? originalUploadAvatarUrl || originalProfileAvatarUrl : defaultAvatarUrl,
                        Boolean(originalProfileState.avatar)
                    );
                    updateSaveButton();
                    return;
                }
                if (removeAvatarInput) removeAvatarInput.value = '0';
                renderAvatar(reader.result, true);
                updateSaveButton();
            };
            reader.onerror = function () {
                alert('The selected photo could not be previewed. Please try another image.');
                fileInput.value = '';
                if (removeAvatarInput) removeAvatarInput.value = '0';
                renderAvatar(
                    originalProfileState.avatar ? originalUploadAvatarUrl || originalProfileAvatarUrl : defaultAvatarUrl,
                    Boolean(originalProfileState.avatar)
                );
                updateSaveButton();
            };
            reader.readAsDataURL(file);
        });

        if (removeAvatarButton && removeAvatarInput) {
            removeAvatarButton.addEventListener('click', function () {
                fileInput.value = '';
                removeAvatarInput.value = originalProfileState.avatar ? '1' : '0';
                renderAvatar(defaultAvatarUrl, false);
                updateSaveButton();
            });
        }
    }

    if (profileForm && roleSelect && sectorsWrapper) {
        profileForm.addEventListener('input', updateSaveButton);
        profileForm.addEventListener('change', updateSaveButton);
        updateSaveButton();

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
