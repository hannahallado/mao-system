<?php

$v = fn (string $k) => $program[$k] ?? '';
$allocations = $program['allocations'] ?? [];
$assistanceTypes = $assistanceTypes ?? [];
$years = [];
for ($year = (int) date('Y') + 1; $year >= (int) date('Y') - 10; $year--) {
    $years[(string) $year] = (string) $year;
}
?>
<?= Ui::section('Program information',
    Ui::input('name', 'Program name', ['value' => $v('name'), 'required' => true, 'col' => 'col-md-8', 'maxlength' => 150, 'placeholder' => 'e.g. Rice Seed Distribution 2026'])
  . Ui::select('source_agency', 'Source agency', Program::AGENCIES, ['value' => $v('source_agency'), 'required' => true, 'col' => 'col-md-4'])
  . Ui::textarea('description', 'Description', ['value' => $v('description'), 'col' => 'col-md-6', 'rows' => 3])
  . Ui::textarea('objectives', 'Objectives', ['value' => $v('objectives'), 'col' => 'col-md-6', 'rows' => 3])
) ?>

<?= Ui::section('Schedule and targets',
    Ui::select('year', 'Year', $years, ['value' => $v('year'), 'required' => true, 'col' => 'col-md-2'])
  . Ui::input('start_date', 'Start date', ['value' => $v('start_date'), 'type' => 'date', 'col' => 'col-md-3'])
  . Ui::input('end_date', 'End date', ['value' => $v('end_date'), 'type' => 'date', 'col' => 'col-md-3'])
  . Ui::select('status', 'Status', Program::STATUSES, ['value' => $v('status'), 'required' => true, 'col' => 'col-md-4'])
  . Ui::input('allocation_amount', 'Total Budget (PHP)', ['value' => $v('allocation_amount'), 'col' => 'col-md-4', 'inputmode' => 'decimal', 'placeholder' => '0.00', 'help' => 'Total program budget or allocation amount'])
  . Ui::input('target_beneficiaries', 'Target beneficiaries', ['value' => $v('target_beneficiaries'), 'col' => 'col-md-4', 'inputmode' => 'numeric', 'help' => 'Optional. Used for the progress bar.'])
  . Ui::input('program_no_display', 'Program ID', ['value' => $v('program_no') ?: 'Assigned automatically on save', 'col' => 'col-md-4', 'readonly' => true])
) ?>

<?php

$assistanceInputs = '<div class="col-md-4">'
    . '<label class="form-label">Assistance Item</label>'
    . '<select class="form-select" id="assistance_type_select">'
    . '<option value=""></option>';

if (!empty($assistanceTypes)) {
    foreach ($assistanceTypes as $typeId => $typeData) {
        $assistanceInputs .= '<option value="' . e($typeId) . '" data-unit="' . e($typeData['unit']) . '">'
            . e($typeData['name']) . ' (' . e($typeData['unit']) . ')'
            . '</option>';
    }
}

$assistanceInputs .= '</select>'
    . '</div>'
    . '<div class="col-md-3">'
    . '<label class="form-label">Quantity</label>'
    . '<input type="number" class="form-control" id="assistance_qty" step="0.01" inputmode="decimal" placeholder="e.g. 100">'
    . '</div>'
    . '<div class="col-md-3">'
    . '<label class="form-label">Value per Unit (PHP)</label>'
    . '<input type="number" class="form-control" id="assistance_unit_value" step="0.01" inputmode="decimal" placeholder="e.g. 100">'
    . '</div>'
    . '<div class="col-md-2 d-flex align-items-end">'
    . '<button type="button" class="btn btn-primary w-100" id="add_assistance_btn">Add</button>'
    . '</div>'
    . '<div class="col-md-12 mt-4">'
    . '<div id="assistance_items_container"></div>'
    . '</div>';

if (empty($assistanceTypes)) {
    $assistanceInputs = '<div class="col-md-12"><p class="text-muted">No assistance types available. Create assistance types first.</p></div>';
}
?>

<?= Ui::section('Assistance items', $assistanceInputs) ?>

<?= Ui::section('Beneficiaries', partial('programs/_beneficiaries', [
    'program' => $program,
    'beneficiaryProfiles' => $beneficiaryProfiles ?? [],
    'selectedBeneficiaries' => $selectedBeneficiaries ?? [],
])) ?>

<?php                                                                                                  ?>
<script type="application/json" id="program_allocations_data"><?= json_encode($allocations, JSON_UNESCAPED_UNICODE | JSON_HEX_TAG) ?></script>
<script type="application/json" id="program_assistance_types"><?= json_encode($assistanceTypes, JSON_UNESCAPED_UNICODE | JSON_HEX_TAG) ?></script>
