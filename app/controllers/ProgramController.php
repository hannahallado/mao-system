<?php
/** Process 5.0 Administer Agricultural Programs - programs and projects (functional). */
class ProgramController extends Controller
{
    private const LABELS = [
        'name' => 'Program name', 'source_agency' => 'Source agency', 'year' => 'Year',
        'allocation_amount' => 'Allocation', 'target_beneficiaries' => 'Target beneficiaries',
        'start_date' => 'Start date', 'end_date' => 'End date', 'status' => 'Status',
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

        // Reopen the Edit modal after a failed save (?edit={id}), like the Registry.
        $editId      = (string) $this->input('edit', '');
        $editProgram = ctype_digit($editId) ? Program::withStats((int) $editId) : null;
        if ($editProgram && Auth::isAgriculturist()) {
            // Stored values + failed-submit values (old input lives one page load;
            // Controller::render moves it into old_now while the page renders).
            $editProgram = $this->formValues($editProgram);
        } else {
            $editProgram = null;
        }

        // Create modal: open on ?create=1, or after a failed store (errors present).
        $old = $_SESSION['old'] ?? [];
        $createProgram = [
            'status'     => 'planned',
            'year'       => date('Y'),
            'start_date' => date('Y-m-d'),
        ];
        if (isset($old['assistance_allocations']) && is_array($old['assistance_allocations'])) {
            $createProgram['allocations'] = $this->rowsToAllocations($old['assistance_allocations']);
        }
        $openCreate = !$editProgram && (isset($_GET['create']) || isset($_SESSION['errors']));

        $this->view('programs/index', [
            'title'       => 'Programs and Projects',
            'breadcrumbs' => [['Home', '/home'], ['Programs', null]],
            'filters'     => $filters,
            'result'      => Program::search($filters, (int) $this->input('page', 1)),
            'years'       => Program::years(),
            'editProgram' => $editProgram,
            'createProgram' => $createProgram,
            'openCreate'  => $openCreate,
            'assistanceTypes' => $this->assistanceTypes(),
            'scripts'     => ['js/list-modals.js', 'js/program-allocations.js'],
        ]);
    }

    /** No separate page: open the create modal on the list. */
    public function create(): void
    {
        $this->redirect('/programs?create=1');
    }

    public function store(): void
    {
        $clean = $this->check($this->formData(), '/programs?create=1');
        $pdo = Database::connect();
        $pdo->beginTransaction();
        try {
            $row = $clean + ['program_no' => IdGenerator::programId()];
            $id = Program::insert($row);

            // Save unit allocations from assistance_allocations
            $this->saveAllocations((int) $id);

            AuditService::log('create', 'programs', $id, null, $row);
            $pdo->commit();
        } catch (Throwable $e) {
            $pdo->rollBack();
            throw $e;
        }
        flash('success', 'Program ' . $row['program_no'] . ' created. Add its beneficiaries next.');
        $this->redirect('/programs/' . $id . '?tab=beneficiaries');
    }

    public function delete(string $id): void
    {
        // Only agriculturists can delete
        if (!Auth::isAgriculturist()) {
            abort(403, 'Unauthorized. Only agriculturists can delete programs.');
        }

        $program = $this->findOr404($id);
        $programNo = $program['program_no'];

        // Refuse deletion when assistance has already been distributed under this
        // program: program_beneficiaries rows are FK targets of assistance_records.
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
            // Delete related records (not soft-deleted since they're just linking records)
            Model::query('DELETE FROM program_beneficiaries WHERE program_id = ?', [(int) $program['id']]);
            Model::query('DELETE FROM program_unit_allocations WHERE program_id = ?', [(int) $program['id']]);

            // Archive program (soft delete)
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

        if ($this->isAjax()) {   // View modal on the Programs list
            $this->view('programs/_view_body', [
                'program'       => $program,
                'distributions' => AssistanceRecord::forProgram((int) $program['id']),
            ], null);
            return;
        }

        $tab = in_array($this->input('tab'), ['overview', 'beneficiaries', 'distributions'], true) ? $this->input('tab') : 'overview';
        $this->view('programs/show', [
            'title'         => $program['name'],
            'breadcrumbs'   => [['Home', '/home'], ['Programs', '/programs'], [$program['name'], null]],
            'program'       => $program,
            'tab'           => $tab,
            'beneficiaries' => ProgramBeneficiary::forProgram((int) $program['id']),
            'distributions' => AssistanceRecord::forProgram((int) $program['id']),
            'scripts'       => ['js/beneficiary-picker.js', 'js/list-modals.js'],
        ]);
    }

    public function edit(string $id): void
    {
        $program = $this->findOr404($id);

        if ($this->isAjax()) {   // Edit modal on the Programs list
            $this->view('programs/_edit_body', [
                'program'          => $this->formValues($program),
                'assistanceTypes'  => $this->assistanceTypes(),
            ], null);
            return;
        }

        $this->renderForm('edit', $this->formValues($program));
    }

    public function update(string $id): void
    {
        $program = $this->findOr404($id);
        // The Edit modal on the list posts back=list; the full edit page posts back=show.
        $fromList  = $this->input('back') === 'list';
        $backTo    = $fromList ? '/programs?edit=' . (int) $program['id'] : '/programs/' . $program['id'] . '/edit';
        $clean = $this->check($this->formData(), $backTo);
        $pdo = Database::connect();
        $pdo->beginTransaction();
        try {
            Program::update((int) $program['id'], $clean);

            // Update unit allocations from assistance_allocations
            Model::query('DELETE FROM program_unit_allocations WHERE program_id = ?', [(int) $program['id']]);
            $this->saveAllocations((int) $program['id']);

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

    // ------------------------------------------------------------------ helpers

    /** Persist assistance_allocations (input) for a program. */
    private function saveAllocations(int $programId): void
    {
        $allocationData = $this->input('assistance_allocations', []);
        if (!is_array($allocationData)) {
            return;
        }
        foreach ($this->rowsToAllocations($allocationData) as $unit => $data) {
            Model::query(
                'INSERT INTO program_unit_allocations (program_id, unit, allocated_amount, unit_value) VALUES (?, ?, ?, ?)',
                [$programId, $unit, $data['amount'], $data['unit_value']]
            );
        }
    }

    /** Aggregate assistance_allocations rows into [unit => ['amount', 'unit_value']]. */
    private function rowsToAllocations(array $allocationData): array
    {
        $unitMap = [];
        foreach ($allocationData as $alloc) {
            $unit = $alloc['unit'] ?? null;
            if (!$unit) {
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

    /** Stored allocations keyed by unit: [unit => ['amount', 'unit_value']]. */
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

    /**
     * Values for the edit form: stored values, with old input layered on top
     * when a failed save reopens the modal.
     */
    private function formValues(array $program): array
    {
        $values = $program + $this->editData((int) $program['id']);
        $old = $_SESSION['old'] ?? [];   // raw failed submission (flash_old)
        if (isset($old['assistance_allocations']) && is_array($old['assistance_allocations'])) {
            $values['allocations'] = $this->rowsToAllocations($old['assistance_allocations']);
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
            'assistanceTypes' => $this->assistanceTypes(),
            'scripts'          => ['js/program-allocations.js'],
        ]);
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
        foreach (['name', 'source_agency', 'year', 'target_beneficiaries', 'status'] as $k) {
            $data[$k] = is_string($data[$k]) ? preg_replace('/\s+/', ' ', $data[$k]) : $data[$k];
        }
        $data['allocation_amount'] = is_string($data['allocation_amount']) ? str_replace([',', ' '], '', $data['allocation_amount']) : $data['allocation_amount'];
        return $data;
    }

    /** Validate; on failure flash errors + old input and go back. Returns clean values. */
    private function check(array $data, string $backTo): array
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
        if ($errors) {
            flash_errors($errors);
            flash_old($data + ['assistance_allocations' => $_POST['assistance_allocations'] ?? []]);
            redirect($backTo);
        }
        return $clean;
    }
}
