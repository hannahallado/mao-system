<?php
/** Shared by create.php and edit.php. Vars: $profile (stored values or []), $mode, $barangays */
$v = fn (string $k) => $profile[$k] ?? '';
$selectedLivelihood = (string) old('livelihood_type', $v('livelihood_type'));
$showFarmAddress    = in_array($selectedLivelihood, ['farmer', 'both'], true);
$showFisheryAddress = in_array($selectedLivelihood, ['fisherfolk', 'both'], true);
$showFishR          = in_array($selectedLivelihood, ['fisherfolk', 'both'], true);
$photoInputId       = 'profilePhoto-' . $mode;
$hasPhoto           = $mode === 'edit' && !empty($profile['photo_url']);
?>

<?php /* ── Row 1: photo box + Personal Information ── */ ?>
<div class="reg-top-row">

    <div class="reg-photo-col">
        <div class="reg-photo-box">
            <?php if ($hasPhoto): ?>
                <img src="<?= e($profile['photo_url']) ?>" alt="ID photo"
                     class="reg-photo-preview" id="regPhotoPreview">
                <i class="bi bi-camera reg-photo-icon" id="regPhotoIcon"
                   aria-hidden="true" style="display:none"></i>
            <?php else: ?>
                <i class="bi bi-camera reg-photo-icon" id="regPhotoIcon" aria-hidden="true"></i>
                <img src="" alt="" class="reg-photo-preview"
                     id="regPhotoPreview" style="display:none">
            <?php endif; ?>
            <span class="reg-photo-label">Add ID Photo</span>
            <span class="reg-photo-hint">JPG, PNG or WebP<br>Maximum 5 MB</span>
            <input type="file" id="<?= e($photoInputId) ?>" name="photo"
                   accept="image/jpeg,image/png,image/webp" class="reg-photo-input"
                   aria-label="Upload ID photo">
        </div>
    </div>

    <div class="reg-section">
        <div class="reg-section-head">Personal Information</div>
        <div class="row g-3 reg-section-body">
            <?= Ui::input('last_name',   'Last name',   ['value' => $v('last_name'),   'required' => true, 'col' => 'col-md-4', 'maxlength' => 60]) ?>
            <?= Ui::input('first_name',  'First name',  ['value' => $v('first_name'),  'required' => true, 'col' => 'col-md-4', 'maxlength' => 60]) ?>
            <?= Ui::input('middle_name', 'Middle name', ['value' => $v('middle_name'), 'col' => 'col-md-2', 'maxlength' => 60]) ?>
            <?= Ui::select('suffix', 'Suffix',
                ['' => 'None', 'Jr.' => 'Jr.', 'Sr.' => 'Sr.', 'II' => 'II', 'III' => 'III', 'IV' => 'IV', 'V' => 'V'],
                ['value' => $v('suffix'), 'col' => 'col-md-2', 'placeholder' => 'None']) ?>
            <?= Ui::select('sex', 'Sex', Profile::SEXES,
                ['value' => $v('sex'), 'required' => true, 'col' => 'col-md-4', 'placeholder' => 'Select...']) ?>
            <?= Ui::input('birthdate', 'Birthdate', ['value' => $v('birthdate'), 'type' => 'date',
                'max' => date('Y-m-d'), 'col' => 'col-md-4']) ?>
            <?= Ui::input('contact_no', 'Contact number', ['value' => $v('contact_no'), 'col' => 'col-md-4',
                'inputmode' => 'tel', 'maxlength' => 20, 'placeholder' => '09XX XXX XXXX']) ?>
        </div>
    </div>

</div>

<?php /* ── Remaining sections: full width ── */ ?>

<div class="reg-section">
    <div class="reg-section-head">Home Address</div>
    <div class="row g-3 reg-section-body">
        <?= Ui::select('barangay_id', 'Home barangay', $barangays,
            ['value' => $v('barangay_id'), 'required' => true, 'col' => 'col-md-5',
             'placeholder' => 'Select barangay']) ?>
        <?= Ui::input('address_detail', 'Home address (Purok / Sitio / Street)',
            ['value' => $v('address_detail'), 'col' => 'col-md-7', 'maxlength' => 150,
             'placeholder' => 'e.g., Purok 1']) ?>
    </div>
</div>

<div class="reg-section">
    <div class="reg-section-head">Profile Type</div>
    <div class="row g-3 reg-section-body">
        <?= Ui::select('livelihood_type', 'Livelihood type', Farmer::LIVELIHOODS,
            ['value' => $v('livelihood_type'), 'required' => true, 'col' => 'col-md-5',
             'placeholder' => 'Select type']) ?>
        <?php if ($mode === 'edit'): ?>
            <?= Ui::select('status', 'Profile status', Profile::STATUSES,
                ['value' => $v('status'), 'required' => true, 'col' => 'col-md-4']) ?>
        <?php endif; ?>
    </div>
</div>

<div class="reg-section">
    <div class="reg-section-head">Registry Numbers</div>
    <div class="row g-3 reg-section-body">
        <?= Ui::input('rsbsa_no', 'RSBSA number', ['value' => $v('rsbsa_no'), 'col' => 'col-md-6', 'maxlength' => 30]) ?>
        <div class="col-md-6" id="fishrFieldWrap"<?= $showFishR ? '' : ' style="display:none"' ?>>
            <?= Ui::input('fishr_no', 'FishR number', ['value' => $v('fishr_no'), 'col' => 'col-12', 'maxlength' => 30]) ?>
        </div>
    </div>
</div>

<div data-livelihood-address="farmer"<?= $showFarmAddress ? '' : ' hidden' ?>>
    <div class="reg-section">
        <div class="reg-section-head">Farm Address</div>
        <div class="row g-3 reg-section-body">
            <?= Ui::select('farm_barangay_id', 'Farm barangay', $barangays,
                ['value' => $v('farm_barangay_id'), 'required' => true, 'col' => 'col-md-5',
                 'placeholder' => 'Select barangay']) ?>
            <?= Ui::input('farm_address_detail', 'Farm address (Purok / Sitio / Street)',
                ['value' => $v('farm_address_detail'), 'col' => 'col-md-7', 'maxlength' => 150]) ?>
        </div>
    </div>
</div>

<div data-livelihood-address="fisherfolk"<?= $showFisheryAddress ? '' : ' hidden' ?>>
    <div class="reg-section">
        <div class="reg-section-head">Fishery / Pond Address</div>
        <div class="row g-3 reg-section-body">
            <?= Ui::select('fishery_barangay_id', 'Fishery barangay', $barangays,
                ['value' => $v('fishery_barangay_id'), 'required' => true, 'col' => 'col-md-5',
                 'placeholder' => 'Select barangay']) ?>
            <?= Ui::input('fishery_address_detail', 'Fishery / pond address (Purok / Sitio / Street)',
                ['value' => $v('fishery_address_detail'), 'col' => 'col-md-7', 'maxlength' => 150]) ?>
        </div>
    </div>
</div>

<script>
(function () {
    // Photo preview
    var input   = document.getElementById('<?= e($photoInputId) ?>');
    var preview = document.getElementById('regPhotoPreview');
    var icon    = document.getElementById('regPhotoIcon');
    if (input && preview) {
        input.addEventListener('change', function () {
            var file = this.files[0];
            if (!file) return;
            if (file.size > 5 * 1024 * 1024) {
                alert('File is too large. Maximum size is 5 MB.');
                this.value = '';
                return;
            }
            var reader = new FileReader();
            reader.onload = function (e) {
                preview.src = e.target.result;
                preview.style.display = 'block';
                if (icon) icon.style.display = 'none';
            };
            reader.readAsDataURL(file);
        });
    }

    // Show/hide FishR field based on livelihood type
    // Scope to the form containing this script to avoid cross-modal conflicts
    var formEl    = document.getElementById('fishrFieldWrap')?.closest('form');
    var livSelect = formEl ? formEl.querySelector('[name="livelihood_type"]') : document.querySelector('[name="livelihood_type"]');
    var fishrWrap = document.getElementById('fishrFieldWrap');
    function toggleFishR() {
        if (!livSelect || !fishrWrap) return;
        var val  = livSelect.value;
        var show = val === 'fisherfolk' || val === 'both';
        fishrWrap.style.display = show ? '' : 'none';
    }
    if (livSelect) {
        livSelect.addEventListener('change', toggleFishR);
        livSelect.addEventListener('input',  toggleFishR);
        toggleFishR(); // run on load
    }
})();
</script>
