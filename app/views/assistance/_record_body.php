<?php
/** View modal body for one distribution record. Var: $r (AssistanceRecord::findFull row). */
$qty = e(AssistanceRecord::qty($r));
$total = $r['total_value'] !== null ? '₱ ' . number_format((float) $r['total_value'], 2) : null;
?>
<div class="row g-3">
    <div class="col-lg-7">
        <div class="card h-100">
            <div class="card-header"><h6 class="card-title mb-0"><?= Ui::sectionHeading('Distribution details') ?></h6></div>
            <div class="card-body">
                <?= Ui::detailList([
                    'Assistance'       => $r['type_name'] . ' (' . trim(($r['unit'] ?? '')) . ')',
                    'Quantity'         => AssistanceRecord::qty($r),
                    'Value per unit'   => $r['unit_value'] !== null ? '₱ ' . number_format((float) $r['unit_value'], 2) : null,
                    'Total value'      => $total,
                    'Date distributed' => format_date($r['date_distributed']),
                    'Ack. receipt no.' => $r['ack_receipt_no'],
                    'Released by'      => $r['released_by'],
                    'Recorded by'      => $r['recorded_by_name'],
                ]) ?>
            </div>
        </div>
    </div>
    <div class="col-lg-5">
        <div class="card h-100">
            <div class="card-header"><h6 class="card-title mb-0"><?= Ui::sectionHeading('Beneficiary and program') ?></h6></div>
            <div class="card-body">
                <?= Ui::detailList([
                    'Beneficiary' => Profile::fullName($r),
                    'Barangay'    => $r['barangay_name'],
                    'Program'     => $r['program_name'],
                    'Program ID'  => $r['program_no'],
                ]) ?>
                <div class="d-flex gap-2 mt-3">
                    <a class="btn btn-outline-secondary btn-sm" href="<?= e(url('/farmers/' . $r['profile_id'])) ?>">Open profile</a>
                    <a class="btn btn-outline-secondary btn-sm" href="<?= e(url('/programs/' . $r['program_id'] . '?tab=distributions')) ?>">Open program</a>
                </div>
                <?php if ($r['duplicate_flag']): ?>
                    <div class="alert alert-warning small mt-3 mb-0">
                        <i class="bi bi-exclamation-triangle-fill" aria-hidden="true"></i>
                        <strong>Duplicate override.</strong>
                        <?= e($r['override_reason'] ?: 'This record was allowed through the duplicate check with an override reason.') ?>
                    </div>
                <?php endif; ?>
            </div>
        </div>
    </div>
</div>
