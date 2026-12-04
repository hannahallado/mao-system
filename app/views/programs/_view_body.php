<?php
/** View modal body (loaded by list-modals.js from /programs/{id}).
 *  Vars: $program, $beneficiaries (counts), $distributions (recent). */
$id      = (int) $program['id'];
$target  = $program['target_beneficiaries'] !== null ? (int) $program['target_beneficiaries'] : null;
$served  = (int) $program['served_count'];
$onList  = (int) $program['beneficiary_count'];
$pct     = $target ? min(100, (int) round($served / $target * 100)) : null;
?>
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
                    'Schedule'      => ($program['start_date'] || $program['end_date']) ? (format_date($program['start_date']) ?: '?') . ' – ' . (format_date($program['end_date']) ?: 'open') : null,
                    'Allocation'    => $program['allocation_amount'] !== null ? '₱ ' . number_format((float) $program['allocation_amount'], 2) : null,
                    'Description'   => $program['description'],
                    'Objectives'    => $program['objectives'],
                ]) ?>
            </div>
        </div>
    </div>
    <div class="col-12">
        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center gap-2">
                <h6 class="card-title mb-0"><?= Ui::sectionHeading('Recent distributions') ?></h6>
                <a class="btn btn-outline-secondary btn-sm" href="<?= e(url('/programs/' . $id . '?tab=distributions')) ?>">Open full program page</a>
            </div>
            <div class="card-body">
            <?php
            $dcols = [
                ['label' => 'Date', 'render' => fn ($r) => e(format_date($r['date_distributed']))],
                ['label' => 'Beneficiary', 'render' => fn ($r) => '<a href="' . e(url('/profiles/' . $r['profile_id'] . '/assistance-history')) . '">' . e(Profile::fullName($r)) . '</a>'],
                ['label' => 'Assistance', 'key' => 'type_name'],
                ['label' => 'Quantity', 'class' => 'num', 'render' => fn ($r) => e(AssistanceRecord::qty($r))],
            ];
            ?>
            <?= Ui::dataTable($dcols, array_slice($distributions, 0, 5), ['empty' => Ui::emptyState('No distributions yet', 'Recorded assistance for this program will appear here.')]) ?>
            </div>
        </div>
    </div>
</div>
