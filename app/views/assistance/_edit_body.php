<?php


echo partial('assistance/_form_body', [
    'programs'      => [],
    'programId'     => '',
    'beneficiaryId' => '',
    'beneficiaries' => [],
    'types'         => $types,
    'typeUnits'     => $typeUnits,
    'record'        => $record,
]);
