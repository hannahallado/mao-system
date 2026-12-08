<?php


echo partial('programs/_form', [
    'program' => $program,
    'assistanceTypes' => $assistanceTypes,
    'beneficiaryProfiles' => $beneficiaryProfiles,
    'selectedBeneficiaries' => $selectedBeneficiaries,
]);
