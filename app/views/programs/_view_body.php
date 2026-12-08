<?php
$id = (int) $program['id'];
$target = $program['target_beneficiaries'] !== null ? (int) $program['target_beneficiaries'] : null;
$served = (int) $program['served_count'];
$onList = (int) $program['beneficiary_count'];
$pct = $target ? min(100, (int) round($served / $target * 100)) : null;
$beneficiaries = $beneficiaries ?? [];
$distributions = $distributions ?? [];
$activeTab = $activeTab ?? 'overview';
if (!in_array($activeTab, ['overview', 'beneficiaries', 'distributions'], true)) {
    $activeTab = 'overview';
}
$tabs = [
    'overview' => 'Overview',
    'beneficiaries' => 'Beneficiaries (' . count($beneficiaries) . ')',
    'distributions' => 'Distributions (' . count($distributions) . ')',
];
$beneficiaryColumns = [
    ['label' => 'Farmer / Fisherfolk', 'render' => fn ($row) => '<a class="fw-semibold" href="' . e(url('/farmers/' . $row['profile_id'])) . '">' . e(Profile::fullName($row)) . '</a>'],
    ['label' => 'Barangay', 'key' => 'barangay_name'],
    ['label' => 'Livelihood', 'render' => fn ($row) => ProgramBeneficiary::livelihoodBadges($row)],
    ['label' => 'Registry no.', 'render' => fn ($row) => e(ProgramBeneficiary::registryLabel($row) ?: '—')],
    ['label' => 'Status', 'render' => function ($row) use ($id): string {
        if ($row['status'] === 'served' || !Auth::isAgriculturist()) {
            return Ui::statusBadge($row['status'], ProgramBeneficiary::STATUSES[$row['status']] ?? ucfirst($row['status']));
        }

        $html = '<form method="post" action="' . e(url('/programs/' . $id . '/beneficiaries/' . $row['id'] . '/status')) . '" class="d-flex gap-1 align-items-center">'
            . Csrf::field()
            . '<select name="status" class="form-select form-select-sm" style="width:130px;min-width:130px" onchange="this.form.submit()" aria-label="Beneficiary status">';
        foreach (ProgramBeneficiary::MANUAL_STATUSES as $status => $label) {
            $html .= '<option value="' . e($status) . '"' . ($status === $row['status'] ? ' selected' : '') . '>' . e($label) . '</option>';
        }
        return $html . '</select></form>';
    }],
    ['label' => 'Assistance', 'class' => 'num', 'render' => fn ($row) => $row['assistance_count'] > 0
        ? '<a href="' . e(url('/profiles/' . $row['profile_id'] . '/assistance-history')) . '">' . e($row['assistance_count']) . ' received</a>'
        : '<span class="text-muted">None yet</span>'],
];
$distributionColumns = [
    ['label' => 'Date', 'render' => fn ($row) => e(format_date($row['date_distributed']))],
    ['label' => 'Assistance ID', 'render' => fn ($row) => '<code>' . e($row['assistance_no']) . '</code>'],
    ['label' => 'Beneficiary', 'render' => fn ($row) => '<a href="' . e(url('/profiles/' . $row['profile_id'] . '/assistance-history')) . '">' . e(Profile::fullName($row)) . '</a>'],
    ['label' => 'Assistance', 'key' => 'type_name'],
    ['label' => 'Quantity', 'class' => 'num', 'render' => fn ($row) => e(AssistanceRecord::qty($row))],
    ['label' => '', 'render' => fn ($row) => $row['duplicate_flag']
        ? '<span title="' . e($row['override_reason']) . '">' . Ui::badge('Duplicate override', 'warning') . '</span>'
        : ''],
];
?>
<ul class="nav nav-tabs view-modal-nav-tabs" role="tablist" data-role="tabs-nav">
    <?php foreach ($tabs as $key => $label): ?>
        <li class="nav-item" role="presentation">
            <button class="nav-link <?= $key === $activeTab ? 'active' : '' ?>"
                    data-bs-toggle="tab" data-bs-target="#tab-<?= e($key) ?>"
                    type="button" role="tab" aria-controls="tab-<?= e($key) ?>"
                    aria-selected="<?= $key === $activeTab ? 'true' : 'false' ?>"><?= e($label) ?></button>
        </li>
    <?php endforeach; ?>
</ul>

<div class="tab-content">
    <div class="tab-pane fade <?= $activeTab === 'overview' ? 'show active' : '' ?>" id="tab-overview" role="tabpanel">
        <div class="row g-3">
            <div class="col-lg-5">
                <div class="card h-100">
                    <div class="card-header"><h6 class="card-title mb-0"><?= Ui::sectionHeading('Progress') ?></h6></div>
                    <div class="card-body">
                        <div class="d-flex justify-content-between small text-muted mb-1">
                            <span><?= e($served) ?> served of <?= e($onList) ?> on the list</span>
                            <span><?= $target ? e($served) . ' / ' . e($target) . ' target' : 'No target set' ?></span>
                        </div>
                        <div class="progress" style="height: 10px;"><div class="progress-bar" style="width: <?= (int) ($pct ?? 0) ?>%; background-color: var(--c-secondary, #2d5a3d);"></div></div>
                        <p class="small text-muted mt-2 mb-0"><?= $target ? e($pct) . '% of the target beneficiaries have received assistance.' : 'Set a target on the program to track progress.' ?></p>
                        <div class="mt-3">
                            <?= Ui::statusBadge($program['status'], Program::STATUSES[$program['status']] ?? null) ?>
                            <span class="badge badge-soft-info ms-1"><i class="bi bi-calendar3" aria-hidden="true"></i> <?= e($program['year']) ?></span>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-7">
                <div class="card h-100">
                    <div class="card-header"><h6 class="card-title mb-0"><?= Ui::sectionHeading('Program details') ?></h6></div>
                    <div class="card-body">
                        <?= Ui::detailList([
                            'Source agency' => $program['source_agency'],
                            'Schedule' => ($program['start_date'] || $program['end_date']) ? (format_date($program['start_date']) ?: '?') . ' – ' . (format_date($program['end_date']) ?: 'open') : null,
                            'Allocation' => $program['allocation_amount'] !== null ? '₱ ' . number_format((float) $program['allocation_amount'], 2) : null,
                            'Description' => $program['description'],
                            'Objectives' => $program['objectives'],
                        ]) ?>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="tab-pane fade <?= $activeTab === 'beneficiaries' ? 'show active' : '' ?>" id="tab-beneficiaries" role="tabpanel">
        <?= Ui::dataTable($beneficiaryColumns, $beneficiaries, [
            'empty' => Ui::emptyState('No beneficiaries yet', 'People assigned to this program will appear here.'),
        ]) ?>
    </div>

    <div class="tab-pane fade <?= $activeTab === 'distributions' ? 'show active' : '' ?>" id="tab-distributions" role="tabpanel">
        <?= Ui::dataTable($distributionColumns, $distributions, [
            'empty' => Ui::emptyState('No distributions yet', 'Recorded assistance for this program will appear here.'),
        ]) ?>
    </div>
</div>
