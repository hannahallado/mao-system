<?php

$v = fn (string $k) => $profile[$k] ?? '';
$selectedLivelihood = (string) old('livelihood_type', $v('livelihood_type'));
$showFarmAddress    = in_array($selectedLivelihood, ['farmer', 'both'], true);
$showFisheryAddress = in_array($selectedLivelihood, ['fisherfolk', 'both'], true);
$showFishR          = in_array($selectedLivelihood, ['fisherfolk', 'both'], true);
$photoInputId       = 'profilePhoto-' . $mode;
$photoRemoved       = $mode === 'edit' && (string) old('remove_photo', '0') === '1';
$hasPhoto           = $mode === 'edit' && !empty($profile['photo_url']) && !$photoRemoved;
?>

<?php if (errors()): ?>
    <div class="alert alert-danger" role="alert">
        <strong>Please correct the following before saving:</strong>
        <ul class="mb-0">
            <?php foreach (errors() as $fieldErrors): ?>
                <?php foreach ((array) $fieldErrors as $message): ?>
                    <li><?= e($message) ?></li>
                <?php endforeach; ?>
            <?php endforeach; ?>
        </ul>
    </div>
<?php endif; ?>

<?php                                                             ?>
<div class="reg-top-row">

    <div class="reg-photo-col">
        <div class="reg-photo-box<?= $hasPhoto ? ' has-photo' : '' ?>" data-role="photo-box">
            <i class="bi bi-camera reg-photo-icon" id="regPhotoIcon" aria-hidden="true"<?= $hasPhoto ? ' hidden' : '' ?>></i>
            <img src="<?= $hasPhoto ? e($profile['photo_url']) : '' ?>" alt="" class="reg-photo-preview"
                 id="regPhotoPreview" data-original-src="<?= $hasPhoto ? e($profile['photo_url']) : '' ?>"<?= $hasPhoto ? '' : ' hidden' ?>>
            <span class="reg-photo-label">Add ID Photo</span>
            <span class="reg-photo-hint">JPG, PNG or WebP<br>Maximum 5 MB</span>
            <button type="button" class="x-close-btn reg-photo-remove" data-role="remove-photo"
                    aria-label="Remove profile photo"<?= $hasPhoto ? '' : ' hidden' ?>>
                <span class="bar"></span><span class="bar"></span>
            </button>
            <input type="file" id="<?= e($photoInputId) ?>" name="photo"
                   accept="image/jpeg,image/png,image/webp" class="reg-photo-input"
                   aria-label="Upload ID photo">
        </div>
        <input type="hidden" name="remove_photo" value="<?= $photoRemoved ? '1' : '0' ?>"
               data-existing-photo="<?= $mode === 'edit' && !empty($profile['photo_url']) ? '1' : '0' ?>">
    </div>
    <div class="reg-section">
        <div class="reg-section-head"><?= Ui::sectionHeading('Personal Information') ?></div>
        <div class="row g-3 reg-section-body">
            <?= Ui::input('last_name',   'Last name',   ['value' => $v('last_name'),   'required' => true, 'col' => 'col-md-4', 'maxlength' => 60]) ?>
            <?= Ui::input('first_name',  'First name',  ['value' => $v('first_name'),  'required' => true, 'col' => 'col-md-4', 'maxlength' => 60]) ?>
            <?= Ui::input('middle_name', 'Middle name', ['value' => $v('middle_name'), 'col' => 'col-md-2', 'maxlength' => 60]) ?>
            <?= Ui::select('suffix', 'Suffix',
                ['Jr.' => 'Jr.', 'Sr.' => 'Sr.', 'II' => 'II', 'III' => 'III', 'IV' => 'IV', 'V' => 'V'],
                ['value' => $v('suffix'), 'col' => 'col-md-2']) ?>
            <?= Ui::select('sex', 'Sex', Profile::SEXES,
                ['value' => $v('sex'), 'required' => true, 'col' => 'col-md-4']) ?>
            <?= Ui::input('birthdate', 'Birthdate', ['value' => $v('birthdate'), 'type' => 'date',
                'max' => date('Y-m-d'), 'col' => 'col-md-4']) ?>
            <?= Ui::input('contact_no', 'Contact number', ['value' => $v('contact_no'), 'col' => 'col-md-4',
                'inputmode' => 'tel', 'maxlength' => 20, 'placeholder' => '09XX XXX XXXX']) ?>
        </div>
    </div>

</div>

<?php                                                    ?>

<div class="reg-section">
    <div class="reg-section-head"><?= Ui::sectionHeading('Home Address') ?></div>
    <div class="row g-3 reg-section-body">
        <?= Ui::select('barangay_id', 'Home barangay', $barangays,
            ['value' => $v('barangay_id'), 'required' => true, 'col' => 'col-md-5']) ?>
        <?= Ui::input('address_detail', 'Home address (Purok / Sitio / Street)',
            ['value' => $v('address_detail'), 'col' => 'col-md-7', 'maxlength' => 150,
             'placeholder' => 'e.g., Purok 1']) ?>
    </div>
</div>

<div class="reg-section">
    <div class="reg-section-head"><?= Ui::sectionHeading('Profile Type') ?></div>
    <div class="row g-3 reg-section-body">
        <?= Ui::select('livelihood_type', 'Livelihood type', Farmer::LIVELIHOODS,
            ['value' => $v('livelihood_type'), 'required' => true, 'col' => 'col-md-5']) ?>
        <?php if ($mode === 'edit'): ?>
            <?= Ui::select('status', 'Profile status', Profile::STATUSES,
                ['value' => $v('status'), 'required' => true, 'col' => 'col-md-4']) ?>
        <?php endif; ?>
    </div>
</div>

<div class="reg-section">
    <div class="reg-section-head"><?= Ui::sectionHeading('Registry Numbers') ?></div>
    <div class="row g-3 reg-section-body">
        <?= Ui::input('rsbsa_no', 'RSBSA number', ['value' => $v('rsbsa_no'), 'col' => 'col-md-6', 'maxlength' => 30]) ?>
        <div class="col-md-6" id="fishrFieldWrap"<?= $showFishR ? '' : ' style="display:none"' ?>>
            <?= Ui::input('fishr_no', 'FishR number', ['value' => $v('fishr_no'), 'col' => 'col-12', 'maxlength' => 30]) ?>
        </div>
    </div>
</div>

<div data-livelihood-address="farmer"<?= $showFarmAddress ? '' : ' hidden' ?>>
    <div class="reg-section">
        <div class="reg-section-head"><?= Ui::sectionHeading('Farm Address') ?></div>
        <div class="row g-3 reg-section-body">
            <?= Ui::select('farm_barangay_id', 'Farm barangay', $barangays,
                ['value' => $v('farm_barangay_id'), 'required' => true, 'col' => 'col-md-5']) ?>
            <?= Ui::input('farm_address_detail', 'Farm address (Purok / Sitio / Street)',
                ['value' => $v('farm_address_detail'), 'col' => 'col-md-7', 'maxlength' => 150]) ?>
        </div>
    </div>
</div>

<div data-livelihood-address="fisherfolk"<?= $showFisheryAddress ? '' : ' hidden' ?>>
    <div class="reg-section">
        <div class="reg-section-head"><?= Ui::sectionHeading('Fishery / Pond Address') ?></div>
        <div class="row g-3 reg-section-body">
            <?= Ui::select('fishery_barangay_id', 'Fishery barangay', $barangays,
                ['value' => $v('fishery_barangay_id'), 'required' => true, 'col' => 'col-md-5']) ?>
            <?= Ui::input('fishery_address_detail', 'Fishery / pond address (Purok / Sitio / Street)',
                ['value' => $v('fishery_address_detail'), 'col' => 'col-md-7', 'maxlength' => 150]) ?>
        </div>
    </div>
</div>
