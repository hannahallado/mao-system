<?php
$profiles = $beneficiaryProfiles ?? [];
$selectedRows = $selectedBeneficiaries ?? [];
$selectedIds = old('beneficiary_profile_ids', $program['beneficiary_profile_ids'] ?? []);
$selectedIds = is_array($selectedIds)
    ? array_values(array_unique(array_map('strval', array_filter(
        $selectedIds,
        static fn ($id) => (is_string($id) || is_int($id)) && ctype_digit((string) $id) && (int) $id > 0
    ))))
    : [];
$lockedIds = [];
foreach ($selectedRows as $row) {
    if ((int) ($row['assistance_count'] ?? 0) > 0) {
        $lockedIds[(string) $row['profile_id']] = true;
    }
}
$canAddBeneficiaries = ($program['status'] ?? '') !== 'completed';
?>
<div class="col-12" data-members-bulk data-program-beneficiaries-editor data-can-add="<?= $canAddBeneficiaries ? '1' : '0' ?>">
    <select multiple class="form-select d-none" name="beneficiary_profile_ids[]" data-selected-beneficiaries>
        <?php foreach ($profiles as $profileId => $profile): ?>
            <?php $profileId = (string) $profileId; ?>
            <option value="<?= e($profileId) ?>"
                    data-locked="<?= isset($lockedIds[$profileId]) ? '1' : '0' ?>"
                    data-active="<?= !empty($profile['active']) ? '1' : '0' ?>"
                    <?= in_array($profileId, $selectedIds, true) ? 'selected' : '' ?>><?= e($profile['label']) ?></option>
        <?php endforeach; ?>
    </select>
    <div class="organization-members-layout">
        <div class="organization-members-selected">
            <div class="organization-members-selected-toolbar mb-2">
                <div class="organization-members-search">
                    <input type="search" class="form-control organization-members-search-input"
                           aria-label="Search selected beneficiaries" placeholder="Search selected beneficiaries"
                           autocomplete="off" data-beneficiaries-selected-search>
                    <button type="button" class="organization-members-clear-button" aria-label="Clear selected beneficiaries search"
                            data-beneficiaries-selected-clear hidden><span class="bar"></span><span class="bar"></span></button>
                </div>
                <button type="button" class="btn btn-outline-danger text-nowrap organization-members-remove-button"
                        data-beneficiaries-remove-selected disabled>Remove selected</button>
            </div>
            <div class="table-wrap organization-members-table-wrap">
                <div class="table-scroll">
                    <table class="table table-hover organization-members-table">
                        <thead>
                            <tr>
                                <th scope="col" class="text-center"><input type="checkbox" class="form-check-input"
                                    data-beneficiaries-select-all aria-label="Select all removable beneficiaries"></th>
                                <th scope="col">Beneficiaries</th>
                                <th scope="col" class="table-actions">Actions</th>
                            </tr>
                        </thead>
                        <tbody data-beneficiaries-selected-list></tbody>
                    </table>
                </div>
            </div>
        </div>
        <div class="organization-members-picker">
            <div class="d-flex gap-2 align-items-stretch mb-2">
                <div class="organization-members-search">
                    <input type="search" class="form-control organization-members-search-input"
                           aria-label="Search beneficiaries to add" placeholder="Search beneficiaries"
                           autocomplete="off" data-beneficiaries-search>
                    <button type="button" class="organization-members-clear-button" aria-label="Clear beneficiary search"
                            data-beneficiaries-clear hidden><span class="bar"></span><span class="bar"></span></button>
                </div>
                <button type="button" class="btn btn-success text-nowrap organization-members-add-button"
                        data-beneficiaries-add disabled<?= $canAddBeneficiaries ? '' : ' title="Completed programs cannot have new beneficiaries"' ?>>Add selected</button>
            </div>
            <div class="form-text mb-2">
                Hold Ctrl or Shift while selecting to choose multiple beneficiaries.
                <span data-beneficiaries-completed-help<?= $canAddBeneficiaries ? ' hidden' : '' ?>>
                    Completed programs cannot have new beneficiaries.
                </span>
            </div>
            <div class="organization-members-listbox-wrap">
                <select size="10" multiple class="form-select organization-members-listbox"
                        aria-label="Available beneficiaries to add" data-beneficiaries-add-list<?= $canAddBeneficiaries ? '' : ' disabled' ?>></select>
            </div>
        </div>
    </div>
    <?php if ($error = errors('beneficiary_profile_ids')): ?>
        <div class="invalid-feedback d-block"><?= e($error) ?></div>
    <?php endif; ?>
</div>
