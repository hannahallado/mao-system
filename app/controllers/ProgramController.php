<?php

class ProgramController extends Controller
{
    private const LABELS = [
        'name' => 'Program name', 'source_agency' => 'Source agency', 'year' => 'Year',
        'allocation_amount' => 'Allocation', 'target_beneficiaries' => 'Target beneficiaries',
        'start_date' => 'Start date', 'end_date' => 'End date', 'status' => 'Status',
        'assistance_allocations' => 'Assistance items',
    ];
    private const FIELDS = [
        'name', 'description', 'objectives', 'source_agency', 'year', 'allocation_amount',
        'target_beneficiaries', 'start_date', 'end_date', 'status',
    ];

    public function index(): void
    {
        $filters = [
            'q'             => trim((string) $this->input('q', '')),
            'status'        => (string) $this->input('status', ''),
            'year'          => (string) $this->input('year', ''),
            'source_agency' => (string) $this->input('source_agency', ''),
        ];


        $editId      = (string) $this->input('edit', '');
        $editProgram = ctype_digit($editId) ? Program::withStats((int) $editId) : null;
        if ($editProgram && Auth::isAgriculturist()) {
            $editProgram = $this->formValues($editProgram);
        } else {
            $editProgram = null;
        }

        $viewId = (string) $this->input('view', '');
        $viewProgram = null;
        $viewTab = (string) $this->input('tab', 'overview');
        if (!in_array($viewTab, ['overview', 'beneficiaries', 'distributions'], true)) {
            $viewTab = 'overview';
        }
        if ($viewId !== '') {
            $viewProgram = ctype_digit($viewId) ? Program::withStats((int) $viewId) : null;
            if (!$viewProgram) {
                abort(404, 'Program not found.');
            }
        }

        $old = $_SESSION['old'] ?? [];
        $createProgram = [
            'start_date' => date('Y-m-d'),
            'status' => 'planned',
            'beneficiary_profile_ids' => $old['beneficiary_profile_ids'] ?? [],
        ];
        if (isset($old['assistance_allocations']) && is_array($old['assistance_allocations'])) {
            $createProgram['allocations'] = $this->rowsToAllocations($old['assistance_allocations']);
        }
        $selectedBeneficiaries = $editProgram['beneficiary_rows'] ?? [];
        $beneficiaryProfiles = Auth::isAgriculturist()
            ? $this->beneficiaryProfiles($selectedBeneficiaries)
            : [];
        $openCreate = !$editProgram && (isset($_GET['create']) || isset($_SESSION['errors']));

        $this->view('programs/index', [
            'title'       => 'Programs and Projects',
            'breadcrumbs' => [['Home', '/home'], ['Programs', null]],
            'filters'     => $filters,
            'result'      => Program::search($filters, (int) $this->input('page', 1)),
            'years'       => Program::years(),
            'editProgram' => $editProgram,
            'viewProgram' => $viewProgram,
            'viewTab' => $viewTab,
            'createProgram' => $createProgram,
            'beneficiaryProfiles' => $beneficiaryProfiles,
            'selectedBeneficiaries' => $selectedBeneficiaries,
            'openCreate'  => $openCreate,
            'assistanceTypes' => $this->assistanceTypes(),
            'scripts'     => ['js/list-modals.js', 'js/program-allocations.js', 'js/program-beneficiaries.js'],
        ]);
    }


    public function create(): void
    {
        $this->redirect('/programs?create=1');
    }

    public function store(): void
    {
        [$clean, $beneficiaryProfileIds] = $this->check($this->formData(), '/programs?create=1');
        $pdo = Database::connect();
        $pdo->beginTransaction();
        try {
            $row = $clean + ['program_no' => IdGenerator::programId()];
            $id = Program::insert($row);


            $this->saveAllocations((int) $id);
            $this->syncBeneficiaries((int) $id, $beneficiaryProfileIds);

            AuditService::log('create', 'programs', $id, null, $row);
            $pdo->commit();
        } catch (Throwable $e) {
            $pdo->rollBack();
            throw $e;
        }
        flash('success', 'Program ' . $row['program_no'] . ' created.');
        $this->redirect('/programs/' . $id . '?tab=beneficiaries');
    }

    public function delete(string $id): void
    {

        if (!Auth::isAgriculturist()) {
            abort(403, 'Unauthorized. Only agriculturists can delete programs.');
        }

        $program = $this->findOr404($id);
        $programNo = $program['program_no'];


        $distributed = (int) Model::query(
            'SELECT COUNT(*) FROM assistance_records ar
             JOIN program_beneficiaries pb ON pb.id = ar.program_beneficiary_id
             WHERE pb.program_id = ?',
            [(int) $program['id']]
        )->fetchColumn();
        if ($distributed > 0) {
            flash('danger', 'Program ' . $programNo . ' has ' . $distributed . ' recorded assistance distribution(s) and cannot be deleted.');
            $this->redirect('/programs');
        }

        $pdo = Database::connect();
        $pdo->beginTransaction();
        try {

            Model::query('DELETE FROM program_beneficiaries WHERE program_id = ?', [(int) $program['id']]);
            Model::query('DELETE FROM program_unit_allocations WHERE program_id = ?', [(int) $program['id']]);


            Program::archive((int) $program['id']);

            AuditService::log('archive', 'programs', (int) $program['id'], null, ['program_no' => $programNo], 'Program deleted by user');
            $pdo->commit();
        } catch (Throwable $e) {
            $pdo->rollBack();
            throw $e;
        }

        flash('success', 'Program ' . $programNo . ' has been removed.');
        $this->redirect('/programs');
    }

    public function show(string $id): void
    {
        $program = $this->findOr404($id);

        if ($this->isAjax()) {
            $this->view('programs/_view_body', [
                'program'       => $program,
                'beneficiaries' => ProgramBeneficiary::forProgram((int) $program['id']),
                'distributions' => AssistanceRecord::forProgram((int) $program['id']),
                'activeTab'     => in_array($this->input('tab'), ['overview', 'beneficiaries', 'distributions'], true)
                    ? $this->input('tab')
                    : 'overview',
            ], null);
            return;
        }

        $tab = in_array($this->input('tab'), ['overview', 'beneficiaries', 'distributions'], true)
            ? $this->input('tab')
            : 'overview';
        $this->redirect('/programs?view=' . (int) $program['id'] . '&tab=' . urlencode((string) $tab));
    }

    public function edit(string $id): void
    {
        $program = $this->findOr404($id);

        if ($this->isAjax()) {
            $program = $this->formValues($program);
            $selectedBeneficiaries = $program['beneficiary_rows'];
            $this->view('programs/_edit_body', [
                'program'          => $program,
                'assistanceTypes'  => $this->assistanceTypes(),
                'beneficiaryProfiles' => $this->beneficiaryProfiles($selectedBeneficiaries),
                'selectedBeneficiaries' => $selectedBeneficiaries,
            ], null);
            return;
        }

        $this->renderForm('edit', $this->formValues($program));
    }

    public function update(string $id): void
    {
        $program = $this->findOr404($id);

        $fromList  = $this->input('back') === 'list';
        $backTo    = $fromList ? '/programs?edit=' . (int) $program['id'] : '/programs/' . $program['id'] . '/edit';
        [$clean, $beneficiaryProfileIds] = $this->check($this->formData(), $backTo, (int) $program['id']);
        $pdo = Database::connect();
        $pdo->beginTransaction();
        try {
            Program::update((int) $program['id'], $clean);


            Model::query('DELETE FROM program_unit_allocations WHERE program_id = ?', [(int) $program['id']]);
            $this->saveAllocations((int) $program['id']);
            $this->syncBeneficiaries((int) $program['id'], $beneficiaryProfileIds);

            [$old, $new] = AuditService::diff($program, $clean, array_keys($clean));
            if ($new) {
                AuditService::log('update', 'programs', (int) $program['id'], $old, $new);
            }
            $pdo->commit();
        } catch (Throwable $e) {
            $pdo->rollBack();
            throw $e;
        }
        flash('success', 'Program updated.');
        $this->redirect($fromList ? '/programs' : '/programs/' . $program['id']);
    }


    private function saveAllocations(int $programId): void
    {
        $allocationData = $this->input('assistance_allocations', []);
        if (!is_array($allocationData)) {
            throw new UnexpectedValueException('Program allocation data must be an array.');
        }
        foreach ($this->rowsToAllocations($allocationData) as $unit => $data) {
            Model::query(
                'INSERT INTO program_unit_allocations (program_id, unit, allocated_amount, unit_value) VALUES (?, ?, ?, ?)',
                [$programId, $unit, $data['amount'], $data['unit_value']]
            );
        }
    }


    private function rowsToAllocations(array $allocationData): array
    {
        $unitMap = [];
        foreach ($allocationData as $alloc) {
            if (!is_array($alloc)) {
                continue;
            }
            $unit = $alloc['unit'] ?? null;
            if (!is_string($unit) || $unit === '') {
                continue;
            }
            $unitMap[$unit] ??= ['amount' => 0, 'unit_value' => null];
            $unitMap[$unit]['amount'] += (float) ($alloc['quantity'] ?? 0);
            if (($alloc['unit_value'] ?? null) !== null && $alloc['unit_value'] !== '') {
                $unitMap[$unit]['unit_value'] = (float) $alloc['unit_value'];
            }
        }
        return $unitMap;
    }

    private function assistanceTypes(): array
    {
        $assistanceTypes = [];
        foreach (Model::query('SELECT id, name, unit FROM assistance_types ORDER BY name')->fetchAll() as $type) {
            $assistanceTypes[$type['id']] = ['name' => $type['name'], 'unit' => $type['unit']];
        }
        return $assistanceTypes;
    }


    private function editData(int $programId): array
    {
        $allocations = [];
        $allocs = Model::query('SELECT unit, allocated_amount, unit_value FROM program_unit_allocations WHERE program_id = ?', [$programId])->fetchAll();
        foreach ($allocs as $alloc) {
            $allocations[$alloc['unit']] = [
                'amount'     => $alloc['allocated_amount'],
                'unit_value' => $alloc['unit_value'],
            ];
        }
        return ['allocations' => $allocations];
    }


    private function formValues(array $program): array
    {
        $values = $program + $this->editData((int) $program['id']);
        $beneficiaries = ProgramBeneficiary::forProgram((int) $program['id']);
        $values['beneficiary_rows'] = $beneficiaries;
        $values['beneficiary_profile_ids'] = array_map(
            'strval',
            array_column($beneficiaries, 'profile_id')
        );
        $old = $_SESSION['old'] ?? [];
        if (isset($old['assistance_allocations']) && is_array($old['assistance_allocations'])) {
            $values['allocations'] = $this->rowsToAllocations($old['assistance_allocations']);
        }
        if (isset($old['beneficiary_profile_ids']) && is_array($old['beneficiary_profile_ids'])) {
            $values['beneficiary_profile_ids'] = $old['beneficiary_profile_ids'];
        }
        return $values;
    }

    private function renderForm(string $mode, array $program): void
    {
        $title = $mode === 'create' ? 'Create Program' : 'Edit Program';
        $crumbs = [['Home', '/home'], ['Programs', '/programs']];
        if ($mode === 'edit') {
            $crumbs[] = [$program['name'], '/programs/' . $program['id']];
        }
        $crumbs[] = [$title, null];

        $this->view('programs/' . $mode, [
            'title'            => $title,
            'breadcrumbs'      => $crumbs,
            'program'          => $program,
            'beneficiaryProfiles' => $this->beneficiaryProfiles($program['beneficiary_rows'] ?? []),
            'selectedBeneficiaries' => $program['beneficiary_rows'] ?? [],
            'assistanceTypes' => $this->assistanceTypes(),
            'scripts'          => ['js/program-allocations.js', 'js/program-beneficiaries.js'],
        ]);
    }

    private function beneficiaryProfiles(array $selectedBeneficiaries = []): array
    {
        $options = [];
        $profiles = Model::raw(
            "SELECT id, last_name, first_name, middle_name, suffix
             FROM profiles WHERE deleted_at IS NULL AND status = 'active'
             ORDER BY last_name, first_name LIMIT 2000"
        );
        foreach ($profiles as $profile) {
            $options[(int) $profile['id']] = [
                'label' => Profile::fullName($profile),
                'active' => true,
            ];
        }
        foreach ($selectedBeneficiaries as $beneficiary) {
            $profileId = (int) $beneficiary['profile_id'];
            if (!isset($options[$profileId])) {
                $options[$profileId] = [
                    'label' => Profile::fullName($beneficiary),
                    'active' => false,
                ];
            }
        }
        return $options;
    }

    private function findOr404(string $id): array
    {
        $program = ctype_digit($id) ? Program::withStats((int) $id) : null;
        if (!$program) {
            abort(404, 'Program not found.');
        }
        return $program;
    }

    private function formData(): array
    {
        $data = $this->only(self::FIELDS);
        $data['beneficiary_profile_ids'] = $this->input('beneficiary_profile_ids', []);
        foreach (['name', 'source_agency', 'year', 'target_beneficiaries', 'status'] as $k) {
            $data[$k] = is_string($data[$k]) ? preg_replace('/\s+/', ' ', $data[$k]) : $data[$k];
        }
        $data['allocation_amount'] = is_string($data['allocation_amount']) ? str_replace([',', ' '], '', $data['allocation_amount']) : $data['allocation_amount'];
        return $data;
    }


    private function check(array $data, string $backTo, ?int $programId = null): array
    {
        $v = Validator::make($data, [
            'name'                 => 'required|max:150',
            'description'          => 'nullable|max:2000',
            'objectives'           => 'nullable|max:2000',
            'source_agency'        => 'required|in:' . implode(',', array_keys(Program::AGENCIES)),
            'year'                 => 'required|integer',
            'allocation_amount'    => 'nullable|numeric',
            'target_beneficiaries' => 'nullable|integer',
            'start_date'           => 'nullable|date',
            'end_date'             => 'nullable|date',
            'status'               => 'required|in:' . implode(',', array_keys(Program::STATUSES)),
        ], self::LABELS);
        $errors = $v->errors();
        $clean = $v->validated();
        $beneficiaryProfileIds = $this->validateBeneficiarySelection(
            $data['beneficiary_profile_ids'] ?? [],
            $programId,
            (string) ($data['status'] ?? ''),
            $errors
        );

        if (!isset($errors['year']) && $clean['year'] !== null && ((int) $clean['year'] < 2000 || (int) $clean['year'] > 2100)) {
            $errors['year'][] = 'Year must be between 2000 and 2100.';
        }
        if (!isset($errors['allocation_amount']) && $clean['allocation_amount'] !== null && (float) $clean['allocation_amount'] < 0) {
            $errors['allocation_amount'][] = 'Allocation cannot be negative.';
        }
        if (!isset($errors['target_beneficiaries']) && $clean['target_beneficiaries'] !== null && (int) $clean['target_beneficiaries'] < 0) {
            $errors['target_beneficiaries'][] = 'Target beneficiaries cannot be negative.';
        }
        if ($clean['start_date'] && $clean['end_date'] && !isset($errors['end_date']) && $clean['end_date'] < $clean['start_date']) {
            $errors['end_date'][] = 'End date cannot be before the start date.';
        }
        $allocationData = $this->input('assistance_allocations', []);
        if (!is_array($allocationData)) {
            $errors['assistance_allocations'][] = 'Assistance allocation data is invalid.';
        } else {
            $validUnits = array_values(array_filter(
                array_column($this->assistanceTypes(), 'unit'),
                static fn ($unit) => is_string($unit) && $unit !== ''
            ));
            foreach ($allocationData as $allocation) {
                if (!is_array($allocation)) {
                    $errors['assistance_allocations'][] = 'An assistance item is invalid.';
                    continue;
                }
                $unit = $allocation['unit'] ?? null;
                $quantity = $allocation['quantity'] ?? null;
                $unitValue = $allocation['unit_value'] ?? '';
                if (!is_string($unit) || !in_array($unit, $validUnits, true)) {
                    $errors['assistance_allocations'][] = 'An assistance item has an invalid unit.';
                }
                if (!is_scalar($quantity) || !is_numeric($quantity) || (float) $quantity <= 0) {
                    $errors['assistance_allocations'][] = 'Assistance item quantities must be greater than zero.';
                }
                if ($unitValue !== '' && (!is_scalar($unitValue) || !is_numeric($unitValue) || (float) $unitValue < 0)) {
                    $errors['assistance_allocations'][] = 'Assistance item values cannot be negative.';
                }
            }
        }
        if ($errors) {
            flash_errors($errors);
            flash_old($data + ['assistance_allocations' => $allocationData]);
            redirect($backTo);
        }
        return [$clean, $beneficiaryProfileIds];
    }

    private function validateBeneficiarySelection(mixed $selection, ?int $programId, string $programStatus, array &$errors): array
    {
        if (!is_array($selection)) {
            $errors['beneficiary_profile_ids'][] = 'The beneficiary selection is invalid.';
            return [];
        }

        $profileIds = [];
        foreach ($selection as $value) {
            if (!is_string($value) && !is_int($value)) {
                $errors['beneficiary_profile_ids'][] = 'The beneficiary selection is invalid.';
                continue;
            }
            $value = (string) $value;
            if (!ctype_digit($value) || (int) $value < 1) {
                $errors['beneficiary_profile_ids'][] = 'The beneficiary selection contains an invalid profile.';
                continue;
            }
            $profileIds[] = (int) $value;
        }
        $profileIds = array_values(array_unique($profileIds));
        if (count($profileIds) > 2000) {
            $errors['beneficiary_profile_ids'][] = 'Select no more than 2,000 beneficiaries.';
            return [];
        }

        $existingIds = $programId
            ? array_map('intval', array_column(
                Model::raw('SELECT profile_id FROM program_beneficiaries WHERE program_id = ? AND status <> "removed"', [$programId]),
                'profile_id'
            ))
            : [];
        if ($profileIds) {
            $placeholders = implode(',', array_fill(0, count($profileIds), '?'));
            $profiles = Model::raw(
                "SELECT id, status FROM profiles WHERE deleted_at IS NULL AND id IN ($placeholders)",
                $profileIds
            );
            $validProfiles = [];
            foreach ($profiles as $profile) {
                $validProfiles[(int) $profile['id']] = $profile['status'];
            }
            foreach ($profileIds as $profileId) {
                if (!array_key_exists($profileId, $validProfiles)) {
                    $errors['beneficiary_profile_ids'][] = 'One or more selected beneficiaries are no longer available.';
                    continue;
                }
                if ($validProfiles[$profileId] !== 'active' && !in_array($profileId, $existingIds, true)) {
                    $errors['beneficiary_profile_ids'][] = 'Only active profiles can be added as beneficiaries.';
                    continue;
                }
                if ($programStatus === 'completed' && !in_array($profileId, $existingIds, true)) {
                    $errors['beneficiary_profile_ids'][] = 'Completed programs cannot have new beneficiaries.';
                }
            }
        }
        return $profileIds;
    }

    private function syncBeneficiaries(int $programId, array $profileIds): void
    {
        $selected = array_fill_keys(array_map('intval', $profileIds), true);
        $current = Model::raw(
            'SELECT pb.id, pb.profile_id, pb.status,
                    (SELECT COUNT(*) FROM assistance_records ar WHERE ar.program_beneficiary_id = pb.id) AS assistance_count
             FROM program_beneficiaries pb
             WHERE pb.program_id = ? AND pb.status <> "removed"',
            [$programId]
        );

        foreach ($current as $beneficiary) {
            $profileId = (int) $beneficiary['profile_id'];
            if (isset($selected[$profileId]) || (int) $beneficiary['assistance_count'] > 0) {
                continue;
            }
            ProgramBeneficiary::update((int) $beneficiary['id'], ['status' => 'removed']);
            AuditService::log(
                'archive',
                'program_beneficiaries',
                (int) $beneficiary['id'],
                ['status' => $beneficiary['status']],
                ['status' => 'removed']
            );
        }

        foreach ($profileIds as $profileId) {
            $existing = ProgramBeneficiary::findInProgram($programId, (int) $profileId);
            if ($existing && $existing['status'] !== 'removed') {
                continue;
            }
            if ($existing) {
                $hasAssistance = (int) Model::query(
                    'SELECT COUNT(*) FROM assistance_records WHERE program_beneficiary_id = ?',
                    [(int) $existing['id']]
                )->fetchColumn() > 0;
                $status = $hasAssistance ? 'served' : 'identified';
                ProgramBeneficiary::update((int) $existing['id'], ['status' => $status]);
                AuditService::log(
                    'update',
                    'program_beneficiaries',
                    (int) $existing['id'],
                    ['status' => 'removed'],
                    ['status' => $status]
                );
                continue;
            }
            $beneficiaryId = ProgramBeneficiary::insert([
                'program_id' => $programId,
                'profile_id' => (int) $profileId,
                'status' => 'identified',
            ]);
            AuditService::log(
                'create',
                'program_beneficiaries',
                $beneficiaryId,
                null,
                ['program_id' => $programId, 'profile_id' => (int) $profileId]
            );
        }
    }
}
