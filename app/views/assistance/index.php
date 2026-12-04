<?php
$hasFilters = array_filter($filters, fn ($v) => $v !== '') !== [];
$canDelete  = Auth::isAgriculturist();

$viewBtn = function (array $r): string {
    return '<button type="button" class="btn-icon-action" aria-label="View ' . e($r['assistance_no']) . '"'
        . ' data-action="view" data-name="' . e($r['assistance_no']) . '"'
        . ' data-subtitle="' . e(Profile::fullName($r) . ' · ' . $r['program_name']) . '"'
        . ' data-url="' . e(url('/assistance/' . (int) $r['id'])) . '">'
        . '<i class="bi bi-eye" aria-hidden="true"></i><span class="btn-label">View</span></button>';
};
$editBtn = function (array $r): string {
    return '<button type="button" class="btn-icon-action" aria-label="Edit ' . e($r['assistance_no']) . '"'
        . ' data-action="edit" data-name="' . e($r['assistance_no']) . '"'
        . ' data-url="' . e(url('/assistance/' . (int) $r['id'] . '/edit')) . '"'
        . ' data-update-url="' . e(url('/assistance/' . (int) $r['id'])) . '">'
        . '<i class="bi bi-pencil-square" aria-hidden="true"></i><span class="btn-label">Edit</span></button>';
};
$deleteBtn = fn (array $r): string => $canDelete
    ? '<button type="button" class="btn-icon-action is-danger" aria-label="Delete ' . e($r['assistance_no']) . '"'
      . ' data-action="delete" data-name="' . e($r['assistance_no']) . '"'
      . ' data-url="' . e(url('/assistance/' . (int) $r['id'] . '/delete')) . '">'
      . '<i class="bi bi-trash3" aria-hidden="true"></i><span class="btn-label">Delete</span></button>'
    : '';

$columns = [
    ['label' => 'Date', 'render' => fn ($r) => e(format_date($r['date_distributed']))],
    ['label' => 'Assistance ID', 'render' => fn ($r) => '<button type="button" class="link-button" data-action="view"'
        . ' data-name="' . e($r['assistance_no']) . '"'
        . ' data-subtitle="' . e(Profile::fullName($r) . ' · ' . $r['program_name']) . '"'
        . ' data-url="' . e(url('/assistance/' . (int) $r['id'])) . '">'
        . '<code>' . e($r['assistance_no']) . '</code></button>'],
    ['label' => 'Beneficiary', 'render' => fn ($r) => '<a class="fw-semibold" href="' . e(url('/profiles/' . $r['profile_id'] . '/assistance-history')) . '">' . e(Profile::fullName($r)) . '</a>'],
    ['label' => 'Barangay', 'key' => 'barangay_name'],
    ['label' => 'Program', 'render' => fn ($r) => '<a href="' . e(url('/programs/' . $r['program_id'] . '?tab=distributions')) . '">' . e($r['program_name']) . '</a>'],
    ['label' => 'Assistance', 'key' => 'type_name'],
    ['label' => 'Quantity', 'class' => 'num', 'render' => fn ($r) => e(AssistanceRecord::qty($r))],
    ['label' => '', 'render' => fn ($r) => $r['duplicate_flag']
        ? '<span title="' . e($r['override_reason']) . '">' . Ui::badge('Duplicate override', 'warning') . '</span>' : ''],
    ['label' => 'Actions', 'class' => 'table-actions', 'render' => fn ($r) => '<div class="row-actions">'
        . $viewBtn($r) . $editBtn($r) . $deleteBtn($r) . '</div>'],
];

$recordBtn = '<button type="button" class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#createModal">+ Record Distribution</button>';
$empty = $hasFilters
    ? Ui::emptyState('No matching distributions', 'Try different filters.', '<a class="btn btn-outline-secondary btn-sm" href="' . e(url('/assistance')) . '">Clear filters</a>')
    : Ui::emptyState('No distributions recorded yet', 'Assistance given to beneficiaries will be listed here.', $recordBtn);

// Create modal body (old input fills the fields after a failed save);
// only one of create/edit bodies is rendered: they share element IDs.
$editing   = !empty($editRecord);
$createBody = $editing ? '' : partial('assistance/_form_body', [
    'programs'      => $createData['programs'],
    'programId'     => $createData['programId'],
    'beneficiaryId' => $createData['beneficiaryId'],
    'beneficiaries' => $createData['beneficiaries'],
    'types'         => $createData['types'],
    'typeUnits'     => $createData['typeUnits'],
]);
$openCreate = !empty($openCreate) && !$editing;
?>
<?= Ui::pageHead('Programs') ?>
<?= partial('programs/_tabs', ['active' => 'distribution']) ?>

<?= Ui::tableCardHeader('Distribution records', $recordBtn) ?>
<?= Ui::filterBar('/assistance', [
    ['type' => 'search', 'name' => 'q', 'placeholder' => 'Search beneficiary, assistance ID or receipt no.'],
    ['name' => 'program_id', 'all' => 'All programs', 'options' => $programs],
    ['name' => 'barangay_id', 'all' => 'All barangays', 'options' => $barangays],
    ['name' => 'flagged', 'all' => 'All records', 'options' => ['1' => 'Flagged duplicates only']],
], $filters) ?>

<?= Ui::dataTable($columns, $result['data'], ['empty' => $empty]) ?>
<?= Ui::pagination($result, '/assistance', array_filter($filters, fn ($v) => $v !== '')) ?>

<!-- View Distribution (body loaded from /assistance/{id}) -->
<div class="modal fade register-modal view-profile-modal" id="viewModal" tabindex="-1" aria-labelledby="viewModalTitle" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content">
            <div class="view-modal-header">
                <div class="view-modal-profile">
                    <div class="view-modal-avatar" aria-hidden="true"><i class="bi bi-box-seam"></i></div>
                    <div class="view-modal-meta">
                        <h5 class="view-modal-name" id="viewModalTitle" data-role="title">Distribution</h5>
                        <div class="view-modal-registered" data-role="subtitle"></div>
                    </div>
                </div>
                <div class="d-flex gap-2">
                    <button type="button" class="btn btn-outline-secondary btn-sm" data-role="edit">
                        <i class="bi bi-pencil-square" aria-hidden="true"></i> Edit record
                    </button>
                    <button type="button" class="x-close-btn" data-bs-dismiss="modal" aria-label="Close">
                        <span class="bar"></span><span class="bar"></span>
                    </button>
                </div>
            </div>
            <div class="modal-body" data-role="body"></div>
        </div>
    </div>
</div>

<!-- Create Distribution (Record Distribution happens here, like the registry) -->
<div class="modal fade register-modal" id="createModal" tabindex="-1" aria-labelledby="createModalTitle" aria-hidden="true"
     data-bs-backdrop="static"<?= $openCreate ? ' data-open-on-load="1"' : '' ?>>
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable modal-lg">
        <form class="modal-content" method="post" action="<?= e(url('/assistance')) ?>"
              data-duplicate-check="<?= e(url('/assistance/check-duplicate')) ?>" novalidate>
            <div class="modal-header">
                <div>
                    <h5 class="modal-title" id="createModalTitle">Record Distribution</h5>
                </div>
                <button type="button" class="x-close-btn" data-bs-dismiss="modal" aria-label="Close">
                    <span class="bar"></span><span class="bar"></span>
                </button>
            </div>
            <div class="modal-body">
                <?= Csrf::field() ?>
                <input type="hidden" name="back" value="list">
                <?= $createBody ?>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="submit" class="btn btn-primary">Save distribution</button>
            </div>
        </form>
    </div>
</div>

<!-- Edit Distribution (body loaded from /assistance/{id}/edit, or rendered here after a failed save) -->
<div class="modal fade register-modal" id="editModal" tabindex="-1" aria-labelledby="editModalTitle" aria-hidden="true"
     data-bs-backdrop="static"<?= $editing ? ' data-open-on-load="1"' : '' ?>>
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable modal-lg">
        <form class="modal-content" method="post" action="<?= $editing ? e(url('/assistance/' . (int) $editRecord['id'])) : '' ?>" novalidate>
            <div class="modal-header">
                <div>
                    <h5 class="modal-title" id="editModalTitle">Edit Distribution</h5>
                    <p class="register-modal-sub" data-role="title"><?= $editing ? e($editRecord['assistance_no'] . ' · ' . Profile::fullName($editRecord)) : '' ?></p>
                </div>
                <button type="button" class="x-close-btn" data-bs-dismiss="modal" aria-label="Close">
                    <span class="bar"></span><span class="bar"></span>
                </button>
            </div>
            <div class="modal-body">
                <?= Csrf::field() ?>
                <input type="hidden" name="back" value="list">
                <?= $editBody ?>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="submit" class="btn btn-primary">Save changes</button>
            </div>
        </form>
    </div>
</div>

<?php if ($canDelete): ?>
<!-- Delete confirmation -->
<div class="modal fade logout-modal" id="deleteModal" tabindex="-1" aria-labelledby="deleteModalTitle" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="deleteModalTitle">Delete Distribution</h5>
                <button type="button" class="x-close-btn" data-bs-dismiss="modal" aria-label="Close">
                    <span class="bar"></span><span class="bar"></span>
                </button>
            </div>
            <div class="modal-body">
                <span class="logout-modal-icon is-danger" aria-hidden="true"><i class="bi bi-trash3"></i></span>
                <p class="logout-modal-text">
                    Delete distribution <strong data-role="name"></strong>? The record is removed
                    and the beneficiary's served status is recalculated.
                </p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn-pill btn-pill-outline" data-bs-dismiss="modal">Cancel</button>
                <form method="post" action="" class="m-0" data-role="form">
                    <?= Csrf::field() ?>
                    <button type="submit" class="btn-pill btn-pill-danger">
                        <i class="bi bi-trash3" aria-hidden="true"></i> Delete
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>
<?php endif; ?>

<?= partial('duplicate-modal') ?>
