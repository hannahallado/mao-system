<?= Ui::pageHead('Record Distribution', null,
    '<a class="btn btn-outline-secondary btn-sm" href="' . e(url('/assistance')) . '">Back to list</a>') ?>

<form method="post" action="<?= url('/assistance') ?>" data-duplicate-check="<?= url('/assistance/check-duplicate') ?>" novalidate>
    <?= Csrf::field() ?>
    <input type="hidden" name="back" value="create">

    <?= partial('assistance/_form_body', [
        'programs'      => $programs,
        'programId'     => $programId,
        'beneficiaryId' => $beneficiaryId,
        'beneficiaries' => $beneficiaries,
        'types'         => $types,
        'typeUnits'     => $typeUnits,
    ]) ?>

    <div class="form-actions">
        <a class="btn btn-outline-secondary" href="<?= url('/assistance') ?>">Cancel</a>
        <button class="btn btn-primary" type="submit">Save distribution</button>
    </div>
</form>

<?= partial('duplicate-modal') ?>
<?php if (!empty($duplicatePayload)): ?>
<script>window.__duplicatePayload = <?= json_encode($duplicatePayload, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT) ?>;</script>
<?php endif; ?>
