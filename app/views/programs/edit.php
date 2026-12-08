<?= Ui::pageHead('Edit Program', $program['name'] . ' · ' . $program['program_no'],
    '<a class="btn btn-outline-secondary btn-sm" href="' . e(url('/programs/' . $program['id'])) . '">Back to program</a>') ?>

<form method="post" action="<?= url('/programs/' . $program['id']) ?>" novalidate>
    <?= Csrf::field() ?>
    <?= partial('programs/_form', [
        'program' => $program,
        'assistanceTypes' => $assistanceTypes,
        'beneficiaryProfiles' => $beneficiaryProfiles,
        'selectedBeneficiaries' => $selectedBeneficiaries,
    ]) ?>
    <div class="form-actions">
        <a class="btn btn-outline-secondary" href="<?= url('/programs/' . $program['id']) ?>">Cancel</a>
        <button class="btn btn-primary" type="submit">Save changes</button>
    </div>
</form>
