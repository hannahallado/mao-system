<?php
$hasFilters = array_filter($filters, fn ($v) => $v !== '') !== [];
$canManage  = Auth::isAgriculturist();

// Icon-only row actions; data-* tell list-modals.js which record to open
$actions = function (array $r) use ($canManage): string {
    $id        = (int) $r['id'];
    $name      = e($r['name']);
    $subtitle  = e($r['program_no'] . ' · ' . $r['source_agency'] . ' · ' . $r['year']);
    $canDelete = $canManage && (int) $r['served_count'] === 0;
    $html = '<div class="row-actions">'
        . '<button type="button" class="btn-icon-action" aria-label="View ' . $name . '"'
        . ' data-action="view" data-name="' . $name . '" data-subtitle="' . $subtitle . '"'
        . ' data-url="' . e(url('/programs/' . $id)) . '"'
        . ' data-edit-url="' . e(url('/programs/' . $id . '/edit')) . '" data-update-url="' . e(url('/programs/' . $id)) . '">'
        . '<i class="bi bi-eye" aria-hidden="true"></i><span class="btn-label">View</span></button>';
    if ($canManage) {
        $html .= '<button type="button" class="btn-icon-action" aria-label="Edit ' . $name . '"'
            . ' data-action="edit" data-name="' . $name . '"'
            . ' data-url="' . e(url('/programs/' . $id . '/edit')) . '" data-update-url="' . e(url('/programs/' . $id)) . '">'
            . '<i class="bi bi-pencil-square" aria-hidden="true"></i><span class="btn-label">Edit</span></button>';
    }
    if ($canDelete) {
        $html .= '<button type="button" class="btn-icon-action is-danger" aria-label="Delete ' . $name . '"'
            . ' data-action="delete" data-name="' . $name . '"'
            . ' data-url="' . e(url('/programs/' . $id . '/delete')) . '">'
            . '<i class="bi bi-trash3" aria-hidden="true"></i><span class="btn-label">Delete</span></button>';
    }
    return $html . '</div>';
};

$columns = [
    ['label' => 'Program ID', 'render' => fn ($r) => '<code>' . e($r['program_no']) . '</code>'],
    ['label' => 'Program', 'render' => fn ($r) => '<button type="button" class="link-button fw-semibold" data-action="view"'
        . ' data-name="' . e($r['name']) . '" data-subtitle="' . e($r['program_no'] . ' · ' . $r['source_agency'] . ' · ' . $r['year']) . '"'
        . ' data-url="' . e(url('/programs/' . $r['id'])) . '"'
        . ' data-edit-url="' . e(url('/programs/' . $r['id'] . '/edit')) . '" data-update-url="' . e(url('/programs/' . $r['id'])) . '">'
        . e($r['name']) . '</button>'],
    ['label' => 'Source agency', 'key' => 'source_agency'],
    ['label' => 'Year', 'key' => 'year'],
    ['label' => 'Schedule', 'render' => fn ($r) => $r['start_date'] || $r['end_date']
        ? e(format_date($r['start_date'], 'M d, Y') ?: '?') . ' &ndash; ' . e(format_date($r['end_date'], 'M d, Y') ?: 'open') : '<span class="text-muted">&mdash;</span>'],
    ['label' => 'Beneficiaries', 'class' => 'num', 'render' => fn ($r) => e($r['served_count']) . ' served / ' . e($r['beneficiary_count']) . ($r['target_beneficiaries'] !== null ? ' of ' . e($r['target_beneficiaries']) . ' target' : '')],
    ['label' => 'Status', 'render' => fn ($r) => Ui::statusBadge($r['status'], Program::STATUSES[$r['status']] ?? null)],
    ['label' => 'Actions', 'class' => 'table-actions', 'render' => $actions],
];

$createBtn = $canManage ? '<button type="button" class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#createModal">+ Create Program</button>' : '';

$empty = $hasFilters
    ? Ui::emptyState('No matching programs', 'Try different filters.', '<a class="btn btn-outline-secondary btn-sm" href="' . e(url('/programs')) . '">Clear filters</a>')
    : Ui::emptyState('No programs yet', $canManage ? 'Create the first program to start listing beneficiaries.' : 'The Municipal Agriculturist creates programs.', $createBtn);

// Edit modal body when coming back from a failed save
$editing    = !empty($editProgram);
$editBody   = $editing ? partial('programs/_edit_body', ['program' => $editProgram, 'assistanceTypes' => $assistanceTypes]) : '';
// Create modal body (defaults; old input fills the fields after a failed save).
// Only one of the two form bodies is rendered: they share element IDs.
$createBody = $canManage && !$editing ? partial('programs/_form', ['program' => $createProgram, 'assistanceTypes' => $assistanceTypes]) : '';
?>
<?= Ui::pageHead('Programs') ?>
<?= partial('programs/_tabs', ['active' => 'programs']) ?>

<?= Ui::tableCardHeader('Program records', $createBtn) ?>
<?= Ui::filterBar('/programs', [
    ['type' => 'search', 'name' => 'q', 'placeholder' => 'Search program name or ID'],
    ['name' => 'year', 'all' => 'All years', 'options' => $years],
    ['name' => 'source_agency', 'all' => 'All agencies', 'options' => Program::AGENCIES],
    ['name' => 'status', 'all' => 'All statuses', 'options' => Program::STATUSES],
], $filters) ?>

<?= Ui::dataTable($columns, $result['data'], ['empty' => $empty]) ?>
<?= Ui::pagination($result, '/programs', array_filter($filters, fn ($v) => $v !== '')) ?>

<!-- View Program (body loaded from /programs/{id}) -->
<div class="modal fade register-modal view-profile-modal" id="viewModal" tabindex="-1" aria-labelledby="viewModalTitle" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-xl">
        <div class="modal-content">
            <div class="view-modal-header">
                <div class="view-modal-profile">
                    <div class="view-modal-avatar" aria-hidden="true"><i class="bi bi-kanban"></i></div>
                    <div class="view-modal-meta">
                        <h5 class="view-modal-name" id="viewModalTitle" data-role="title">Program</h5>
                        <div class="view-modal-registered" data-role="subtitle"></div>
                    </div>
                </div>
                <div class="d-flex gap-2">
                    <?php if ($canManage): ?>
                        <button type="button" class="btn btn-outline-secondary btn-sm" data-role="edit">
                            <i class="bi bi-pencil-square" aria-hidden="true"></i> Edit program
                        </button>
                    <?php endif; ?>
                    <button type="button" class="x-close-btn" data-bs-dismiss="modal" aria-label="Close">
                        <span class="bar"></span><span class="bar"></span>
                    </button>
                </div>
            </div>
            <div class="modal-body" data-role="body"></div>
        </div>
    </div>
</div>

<?php if ($canManage): ?>
<!-- Create Program -->
<div class="modal fade register-modal" id="createModal" tabindex="-1" aria-labelledby="createModalTitle" aria-hidden="true"
     data-bs-backdrop="static"<?= !empty($openCreate) && !$editing ? ' data-open-on-load="1"' : '' ?>>
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable modal-xl">
        <form class="modal-content" method="post" action="<?= e(url('/programs')) ?>" novalidate>
            <div class="modal-header">
                <div>
                    <h5 class="modal-title" id="createModalTitle">Create Program</h5>
                </div>
                <button type="button" class="x-close-btn" data-bs-dismiss="modal" aria-label="Close">
                    <span class="bar"></span><span class="bar"></span>
                </button>
            </div>
            <div class="modal-body">
                <?= Csrf::field() ?>
                <?= $createBody ?>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="submit" class="btn btn-primary">Create program</button>
            </div>
        </form>
    </div>
</div>

<!-- Edit Program (body loaded from /programs/{id}/edit, or rendered here after a failed save) -->
<div class="modal fade register-modal" id="editModal" tabindex="-1" aria-labelledby="editModalTitle" aria-hidden="true"
     data-bs-backdrop="static"<?= $editing ? ' data-open-on-load="1"' : '' ?>>
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable modal-xl">
        <form class="modal-content" method="post" action="<?= $editing ? e(url('/programs/' . $editProgram['id'])) : '' ?>" novalidate>
            <div class="modal-header">
                <div>
                    <h5 class="modal-title" id="editModalTitle">Edit Program</h5>
                    <p class="register-modal-sub" data-role="title"><?= $editing ? e($editProgram['name']) : '' ?></p>
                </div>
                <button type="button" class="x-close-btn" data-bs-dismiss="modal" aria-label="Close">
                    <span class="bar"></span><span class="bar"></span>
                </button>
            </div>
            <div class="modal-body" data-role="body"><?= $editBody ?></div>
            <div class="modal-footer">
                <input type="hidden" name="back" value="list">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="submit" class="btn btn-primary">Save changes</button>
            </div>
        </form>
    </div>
</div>

<!-- Delete confirmation (same style as the registry delete modal) -->
<div class="modal fade logout-modal" id="deleteModal" tabindex="-1" aria-labelledby="deleteModalTitle" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="deleteModalTitle">Delete Program</h5>
                <button type="button" class="x-close-btn" data-bs-dismiss="modal" aria-label="Close">
                    <span class="bar"></span><span class="bar"></span>
                </button>
            </div>
            <div class="modal-body">
                <span class="logout-modal-icon is-danger" aria-hidden="true"><i class="bi bi-trash3"></i></span>
                <p class="logout-modal-text">
                    Delete <strong data-role="name"></strong>? Its beneficiaries and allocated items are
                    removed, and the program will no longer appear in lists. Programs with recorded
                    distributions cannot be deleted.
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
