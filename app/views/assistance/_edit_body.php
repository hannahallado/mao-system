<?php
/** Edit modal body (loaded by list-modals.js from /assistance/{id}/edit).
 *  Vars: $record (AssistanceRecord::findFull row), $types, $typeUnits. */
echo partial('assistance/_form_body', [
    'programs'      => [],
    'programId'     => '',
    'beneficiaryId' => '',
    'beneficiaries' => [],
    'types'         => $types,
    'typeUnits'     => $typeUnits,
    'record'        => $record,
]);
