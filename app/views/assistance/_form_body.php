<?php
/** Distribution form fields, shared by the full create page and the Create/Edit
 *  modals on the distribution list. Vars: $programs, $programId, $beneficiaryId,
 *  $beneficiaries, $types, $typeUnits, $record (edit mode: stored values). */
$today     = date('Y-m-d');
$editing   = !empty($record);
$rec       = fn (string $k) => $editing ? ($record[$k] ?? '') : '';
$beneficiarySelected = $editing
    ? (string) $record['program_beneficiary_id']
    : (string) old('program_beneficiary_id', $beneficiaryId);
$programSelected = $editing
    ? (string) $record['program_id']
    : (string) old('program_id', $programId);
?>
<?= Ui::section('Who received what',
    ($editing
        ? '<div class="col-md-6"><label class="form-label">Program</label>'
          . '<div class="form-control bg-light" readonly>' . e($record['program_name']) . ' (' . e($record['program_no']) . ')</div>'
          . '<div class="form-text">The program cannot be changed after the distribution is recorded.</div></div>'
        : Ui::select('program_id', 'Program', $programs, ['value' => $programSelected, 'required' => true, 'col' => 'col-md-6', 'placeholder' => 'Select program']))
  . '<div class="col-md-6"><label class="form-label" for="f_program_beneficiary_id">Beneficiary <span class="text-danger">*</span></label>'
  . ($editing
        ? '<div class="form-control bg-light">' . e(Profile::fullName($record)) . ($record['barangay_name'] ? ' - ' . e($record['barangay_name']) : '') . '</div>'
        : '<select class="form-select' . (errors('program_beneficiary_id') ? ' is-invalid' : '') . '" id="f_program_beneficiary_id" name="program_beneficiary_id"'
          . ' data-options-url="' . e(url('/programs/__ID__/beneficiaries/options')) . '" data-selected="' . e($beneficiarySelected) . '">'
          . '<option value="">' . ($programSelected === '' ? 'Select a program first' : 'Select beneficiary...') . '</option>'
          . implode('', array_map(fn ($bid, $label) => '<option value="' . e($bid) . '"' . ((string) $bid === $beneficiarySelected ? ' selected' : '') . '>' . e($label) . '</option>', array_keys($beneficiaries), $beneficiaries))
          . '</select>'
          . (errors('program_beneficiary_id') ? '<div class="invalid-feedback d-block">' . e(errors('program_beneficiary_id')) . '</div>' : '<div class="form-text">Only people on the program\'s beneficiary list appear here.</div>'))
  . '</div>'
  . Ui::select('assistance_type_id', 'Assistance type', $types, ['value' => old('assistance_type_id', (string) ($editing ? $record['assistance_type_id'] : (count($types) === 1 ? (string) array_key_first($types) : ''))), 'required' => true, 'col' => 'col-md-4', 'placeholder' => 'Select type'])
  . Ui::input('quantity', 'Quantity', ['value' => $rec('quantity'), 'required' => true, 'col' => 'col-md-3', 'inputmode' => 'decimal', 'placeholder' => '0'])
  . '<div class="col-md-2"><label class="form-label" for="f_unit">Unit</label>'
  . '<select class="form-select" id="f_unit" name="unit">'
  . '<option value="">Select unit...</option>'
  . implode('', array_map(fn ($u) => '<option value="' . e($u) . '"' . ((string) old('unit', (string) $rec('unit')) === $u ? ' selected' : '') . '>' . e($u) . '</option>', array_unique(array_values($typeUnits))))
  . '</select></div>'
  . Ui::input('date_distributed', 'Date distributed', ['value' => old('date_distributed', (string) ($editing ? $record['date_distributed'] : $today)), 'type' => 'date', 'max' => $today, 'required' => true, 'col' => 'col-md-3'])
) ?>

<?= Ui::section('Release details',
    Ui::select('released_by', 'Releasing personnel', Lookup::users(), ['value' => old('released_by', (string) ($editing ? $record['released_by'] : (Auth::user()['full_name'] ?? ''))), 'required' => true, 'col' => 'col-md-4', 'placeholder' => 'Select personnel'])
  . Ui::input('ack_receipt_no', 'Acknowledgment receipt no.', ['value' => $rec('ack_receipt_no'), 'col' => 'col-md-4', 'maxlength' => 40, 'help' => 'Optional. From the signed receipt or distribution sheet.'])
  . Ui::input('unit_value', 'Value per unit (PHP)', ['value' => $rec('unit_value'), 'col' => 'col-md-4', 'inputmode' => 'decimal', 'placeholder' => '0.00', 'help' => 'Optional. Used to compute the total value.'])
) ?>

<?php /* JSON data blob read by assistance-form.js; application/json is never executed. */ ?>
<script type="application/json" id="assistance_types_data"><?= json_encode($typeUnits, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT) ?></script>
