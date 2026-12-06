<?php
/** System page (Municipal Agriculturist only). Vars from SystemController::index(). */
$tabUrl = fn (string $key, array $q = []) => url('/system?' . http_build_query(['tab' => $key] + $q));
$addUserButton = '<button type="button" class="btn btn-primary btn-sm" data-user-action="add"><i class="bi bi-person-plus" aria-hidden="true"></i> Add User</button>';
?>
<?= Ui::pageHead('System') ?>

<ul class="nav nav-tabs module-tabs">
    <?php foreach (SystemController::TABS as $key => [$label, $icon]): ?>
        <li class="nav-item"><a class="nav-link <?= $key === $tab ? 'active' : '' ?>" href="<?= e($tabUrl($key)) ?>" <?= $key === $tab ? 'aria-current="page"' : '' ?>>
            <i class="bi bi-<?= e($icon) ?>" aria-hidden="true"></i> <?= e($label) ?></a></li>
    <?php endforeach; ?>
</ul>

<?php if ($tab === 'users'): ?>
    <?php
    $editing = $editId ? array_values(array_filter($users, fn ($u) => (int) $u['id'] === $editId))[0] ?? null : null;
    $userData = [];
    foreach ($users as $u) {
        // Use sectors from controller's pre-fetched userSectors data
        $userSectorIds = $userSectors[$u['id']] ?? [];
        $userData[$u['id']] = [
            'full_name' => $u['full_name'], 
            'username' => $u['username'], 
            'role' => $u['role'], 
            'email' => $u['email'] ?? '',
            'sectors' => $userSectorIds,
        ];
    }
    
    // Build sector lookup map (id => name)
    $sectorLookup = [];
    $allSectors = Model::raw('SELECT id, name FROM sectors WHERE is_active = 1');
    foreach ($allSectors as $s) {
        $sectorLookup[$s['id']] = $s['name'];
    }
    ?>
    <?= Ui::tableCardHeader('User records', '<button type="button" class="btn btn-primary btn-sm" data-user-action="add"><i class="bi bi-person-plus" aria-hidden="true"></i> Add User</button>') ?>
    <?= str_replace('</form>', '<input type="hidden" name="tab" value="users"></form>', Ui::filterBar('/system', [
        ['type' => 'search', 'name' => 'q', 'placeholder' => 'Search name or username'],
        ['name' => 'role', 'all' => 'All roles', 'options' => SystemController::ROLES],
        ['name' => 'sector', 'all' => 'All sectors', 'options' => array_diff_key(SystemController::SECTORS, ['all' => 1]) + ['all' => 'All sectors (agriculturists)']],
        ['name' => 'status', 'all' => 'All statuses', 'options' => ['active' => 'Active', 'inactive' => 'Deactivated']],
    ], $userFilters)) ?>
    <?= Ui::dataTable([
        ['label' => 'Name', 'render' => fn ($u) => '<span class="fw-semibold">' . e($u['full_name']) . '</span>'
            . ((int) $u['id'] === Auth::id() ? ' <span class="badge badge-soft-muted">You</span>' : '')],
        ['label' => 'Username', 'render' => fn ($u) => '<code>' . e($u['username']) . '</code>'],
        ['label' => 'Role', 'render' => fn ($u) => e(SystemController::ROLES[$u['role']] ?? $u['role'])],
        ['label' => 'Sector', 'render' => fn ($u) => $u['role'] === 'technician' ? implode(', ', array_map(fn($sId) => $sectorLookup[$sId] ?? 'Unknown', $userSectors[$u['id']] ?? [])) ?: '<span class="text-muted">None assigned</span>' : e(SystemController::SECTORS[$u['sector']] ?? $u['sector'])],
        ['label' => 'Last login', 'render' => fn ($u) => $u['last_login_at'] ? e(date('M j, Y g:i A', strtotime($u['last_login_at']))) : '<span class="text-muted">Never</span>'],
        ['label' => 'Status', 'render' => fn ($u) => $u['is_active'] ? Ui::badge('Active', 'success') : Ui::badge('Deactivated', 'muted')],
        ['label' => 'Actions', 'class' => 'table-actions', 'render' => function ($u) {
            $id = (int) $u['id'];
            $html = '<div class="row-actions">';
            if ($id === Auth::id()) {
                $html .= '<a class="btn-icon-action" href="' . e(url('/account')) . '" aria-label="Manage your account">'
                    . '<i class="bi bi-person-circle" aria-hidden="true"></i><span class="btn-label">Account</span></a>';
            } else {
                $html .= '<button type="button" class="btn-icon-action" aria-label="Edit ' . e($u['full_name']) . '" data-user-action="edit" data-id="' . $id . '"><i class="bi bi-pencil-square" aria-hidden="true"></i><span class="btn-label">Edit</span></button>';
            }
            if ($id !== Auth::id()) {
                $html .= '<form method="post" action="' . e(url('/system/users/' . $id . '/status')) . '" class="d-inline">' . Csrf::field()
                    . '<button type="submit" class="btn-icon-action' . ($u['is_active'] ? ' is-danger' : '') . '"'
                    . ' aria-label="' . ($u['is_active'] ? 'Deactivate ' : 'Reactivate ') . e($u['full_name']) . '"'
                    . ' data-confirm="' . e(($u['is_active'] ? 'Deactivate ' : 'Reactivate ') . $u['full_name'] . '?') . '">'
                    . '<i class="bi bi-' . ($u['is_active'] ? 'person-slash' : 'person-check') . '" aria-hidden="true"></i><span class="btn-label">' . ($u['is_active'] ? 'Deactivate' : 'Reactivate') . '</span></button></form>';
            }
            return $html . '</div>';
        }],
    ], $listUsers, ['empty' => array_filter($userFilters) ? Ui::emptyState('No matching users', 'Try a different search or set a filter back to "All".', '', 'search')
                                                           : Ui::emptyState('No users', 'Add the first account.')]) ?>
    <div class="modal fade register-modal registry-edit-modal" id="userModal" tabindex="-1" aria-labelledby="userModalTitle" aria-hidden="true" data-bs-backdrop="static"
         <?= $openForm ? 'data-open-on-load="1"' : '' ?> data-store-url="<?= e(url('/system/users')) ?>" data-update-base="<?= e(url('/system/users/')) ?>"
         data-editing-id="<?= $editing ? (int) $editing['id'] : '' ?>">
        <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
            <form class="modal-content" method="post" action="<?= e($editing ? url('/system/users/' . (int) $editing['id']) : url('/system/users')) ?>" novalidate autocomplete="off">
                <div class="modal-header">
                    <div>
                        <h5 class="modal-title" id="userModalTitle"><?= $editing ? 'Edit User' : 'Add User' ?></h5>
                        <p class="register-modal-sub" data-role="hint"><?= $editing ? 'Leave the password blank to keep the current one.' : 'The user logs in with this username and password.' ?></p>
                    </div>
                    <button type="button" class="x-close-btn" data-bs-dismiss="modal" aria-label="Close"><span class="bar"></span><span class="bar"></span></button>
                </div>
                <div class="modal-body">
                    <?= Csrf::field() ?>
                    <section class="reg-section">
                        <div class="reg-section-head"><?= Ui::sectionHeading('Account information') ?></div>
                        <div class="row g-3 reg-section-body">
                            <?= Ui::input('full_name', 'Full name', ['required' => true, 'col' => 'col-12', 'maxlength' => 120, 'value' => $editing['full_name'] ?? '']) ?>
                            <?= Ui::input('username', 'Username', ['required' => true, 'col' => 'col-12', 'maxlength' => 50, 'value' => $editing['username'] ?? '',
                                'help' => 'Letters, numbers, dots, dashes, underscores.']) ?>
                            <?= Ui::input('email', 'Email', ['type' => 'email', 'col' => 'col-12', 'maxlength' => 255, 'value' => $editing['email'] ?? '']) ?>
                        </div>
                    </section>
                    <?php
                        $roleOptions = ['technician' => 'Technician', 'agriculturist' => 'Municipal Agriculturist'];
                        $sectorOptions = array_column(Model::raw('SELECT id, name FROM sectors WHERE is_active = 1 ORDER BY name'), null, 'id');
                        $sectorOptions = array_map(fn($s) => $s['name'], $sectorOptions);
                        $currentUserSectors = $editing && $editing['id'] ? array_column(UserSector::active($editing['id']), 'sector_id') : [];
                    ?>
                    <section class="reg-section">
                        <div class="reg-section-head"><?= Ui::sectionHeading('Role and access') ?></div>
                        <div class="row g-3 reg-section-body">
                            <?= Ui::select('role', 'Role', $roleOptions, ['required' => true, 'col' => 'col-12', 'value' => $editing['role'] ?? '']) ?>
                            <div id="sectorsWrapper" class="col-12" style="display: none;">
                                <label class="form-label">Sectors <span class="text-danger">*</span></label>
                                <div class="sectors-checkboxes">
                                    <?php foreach ($sectorOptions as $sectorId => $sectorName): ?>
                                        <div class="form-check">
                                            <input class="form-check-input sectors-checkbox" type="checkbox" name="sectors[]" value="<?= (int) $sectorId ?>"
                                                   id="sector_<?= (int) $sectorId ?>" <?= in_array((int) $sectorId, $currentUserSectors) ? 'checked' : '' ?>>
                                            <label class="form-check-label" for="sector_<?= (int) $sectorId ?>">
                                                <?= e($sectorName) ?>
                                            </label>
                                        </div>
                                    <?php endforeach; ?>
                                </div>
                                <div class="invalid-feedback" id="sectors-error" style="display: none; margin-top: 0.25rem;">At least one sector must be selected</div>
                            </div>
                        </div>
                    </section>
                    <section class="reg-section">
                        <div class="reg-section-head"><?= Ui::sectionHeading('Security') ?></div>
                        <div class="row g-3 reg-section-body">
                            <?= Ui::input('password', 'Password', ['type' => 'password', 'col' => 'col-12', 'required' => !$editing, 'maxlength' => 72, 'help' => 'At least 8 characters.']) ?>
                            <?= Ui::input('password_confirm', 'Confirm password', ['type' => 'password', 'col' => 'col-12', 'required' => !$editing, 'maxlength' => 72]) ?>
                        </div>
                    </section>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-role="clear">Clear</button>
                    <button type="submit" class="btn btn-primary" data-role="submit"><?= $editing ? 'Save changes' : 'Create account' ?></button>
                </div>
            </form>
        </div>
    </div>
    <script id="userRecords" type="application/json"><?= json_encode($userData, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT) ?></script>

<?php elseif ($tab === 'access'): ?>
    <?php
    $yes = '<i class="bi bi-check-circle-fill text-success" aria-label="Allowed"></i>';
    $no  = '<i class="bi bi-x-circle text-muted" aria-label="Not allowed"></i>';
    $matrix = [
        ['Registry, Resources, GIS Map, Monitoring and Reports: view and search', $yes, $yes],
        ['Register and edit farmer/fisherfolk profiles', $yes, $yes],
        ['Add and edit resource and monitoring records', $yes . ' <span class="small text-muted">own sector only</span>', $yes],
        ['Program beneficiaries and assistance distribution', $yes, $yes],
        ['Create and edit programs (program setup)', $no, $yes],
        ['Duplicate assistance: enter an override reason', $yes, $yes],
        ['Delete (archive) records', $no, $yes],
        ['Full dashboard', $no . ' <span class="small text-muted">limited cards</span>', $yes],
        ['System: users, access control, audit log, backup, settings', $no, $yes],
    ];
    ?>
    <div class="card">
        <div class="card-header"><?= Ui::sectionHeading('Role capabilities') ?></div>
        <div class="table-scroll">
            <table class="table mb-0 access-table">
                <thead><tr><th>Action</th><th class="text-center">Technician</th><th class="text-center">Municipal Agriculturist</th></tr></thead>
                <tbody>
                    <?php foreach ($matrix as [$label, $tech, $agri]): ?>
                        <tr><td><?= e($label) ?></td><td class="text-center"><?= $tech ?></td><td class="text-center"><?= $agri ?></td></tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </div>
    <div class="row g-3 mt-1">
        <div class="col-md-6">
            <div class="card h-100"><div class="card-body">
                <h6 class="card-title">Sector restriction (technicians)</h6>
                <p class="small mb-2">Each technician can be assigned one or more sectors. They can view everything, but only add and edit records for their assigned sectors:</p>
                <ul class="small mb-0">
                    <li><strong>Crops:</strong> farms, production, damage and pest</li>
                    <li><strong>Livestock and Poultry:</strong> livestock records</li>
                    <li><strong>Fisheries:</strong> fishery assets</li>
                    <li>Equipment, organizations and trainings are open to every sector.</li>
                </ul>
            </div></div>
        </div>
        <div class="col-md-6">
            <div class="card h-100"><div class="card-body">
                <h6 class="card-title">Where it is enforced</h6>
                <p class="small mb-0">Buttons a role can't use are hidden, and the server checks the role and sector again on every save, so a direct link can't get around it.
                    Change a person's role or sectors in the <a href="<?= e($tabUrl('users')) ?>">Users</a> tab.</p>
            </div></div>
        </div>
    </div>

<?php elseif ($tab === 'audit'): ?>
    <?= Ui::tableCardHeader('Audit entries') ?>
    <form method="get" action="<?= url('/system') ?>" class="filter-bar system-audit-filters">
        <input type="hidden" name="tab" value="audit">
        <div class="filter-field">
            <label class="filter-label" for="auditFilterTable">Record type</label>
            <select class="form-select" id="auditFilterTable" name="table">
                <option value="">All record types</option>
                <?php foreach ($tables as $t): ?><option value="<?= e($t) ?>" <?= $filters['table'] === $t ? 'selected' : '' ?>><?= e(ucwords(str_replace('_', ' ', $t))) ?></option><?php endforeach; ?>
            </select>
        </div>
        <div class="filter-field">
            <label class="filter-label" for="auditFilterAction">Action</label>
            <select class="form-select" id="auditFilterAction" name="action">
                <option value="">All actions</option>
                <?php foreach ($actions as $k => $l): ?><option value="<?= e($k) ?>" <?= $filters['action'] === $k ? 'selected' : '' ?>><?= e($l) ?></option><?php endforeach; ?>
            </select>
        </div>
        <div class="filter-field">
            <label class="filter-label" for="auditFilterUser">User</label>
            <select class="form-select" id="auditFilterUser" name="user_id">
                <option value="">All users</option>
                <?php foreach ($auditUsers as $k => $l): ?><option value="<?= e($k) ?>" <?= $filters['user_id'] === (string) $k ? 'selected' : '' ?>><?= e($l) ?></option><?php endforeach; ?>
            </select>
        </div>
        <div class="filter-field">
            <label class="filter-label" for="auditFilterFrom">From</label>
            <input type="date" class="form-control" id="auditFilterFrom" name="date_from" value="<?= e($filters['date_from']) ?>">
        </div>
        <div class="filter-field">
            <label class="filter-label" for="auditFilterTo">To</label>
            <input type="date" class="form-control" id="auditFilterTo" name="date_to" value="<?= e($filters['date_to']) ?>">
        </div>
        <div class="system-audit-filter-actions">
            <button class="btn btn-primary btn-sm" type="submit">Filter</button>
            <?php if (array_filter($filters)): ?><a class="btn btn-sm btn-outline-danger filter-clear" href="<?= e($tabUrl('audit')) ?>"><i class="bi bi-x-lg" aria-hidden="true"></i> Clear filters</a><?php endif; ?>
        </div>
    </form>
    <?php
    $changes = function (array $r): string {
        $old = json_decode((string) $r['old_values'], true) ?: [];
        $new = json_decode((string) $r['new_values'], true) ?: [];
        $parts = [];
        foreach (array_unique(array_merge(array_keys($old), array_keys($new))) as $k) {
            if (in_array($k, ['created_at', 'updated_at', 'created_by', 'password_hash'], true)) {
                continue;
            }
            $o = $old[$k] ?? null;
            $n = $new[$k] ?? null;
            $fmt = fn ($v) => is_array($v) ? implode(', ', $v) : (($v === null || $v === '') ? '—' : (string) $v);
            $parts[] = '<span class="audit-field">' . e(str_replace('_', ' ', $k)) . '</span> '
                . ($r['action'] === 'update' ? e($fmt($o)) . ' &rarr; ' : '') . e(mb_strimwidth($fmt($n), 0, 60, '…'));
        }
        $html = implode('<br>', array_slice($parts, 0, 6)) . (count($parts) > 6 ? '<br><span class="text-muted">+' . (count($parts) - 6) . ' more</span>' : '');
        return ($r['note'] ? '<div class="text-muted">' . e($r['note']) . '</div>' : '') . $html;
    };
    $actionBadge = ['create' => 'success', 'update' => 'info', 'archive' => 'danger', 'override' => 'warning'];
    ?>
    <?= Ui::dataTable([
        ['label' => 'When', 'render' => fn ($r) => '<span class="text-nowrap">' . e(date('M j, Y g:i A', strtotime($r['created_at']))) . '</span>'],
        ['label' => 'User', 'render' => fn ($r) => e($r['full_name'] ?? 'System')],
        ['label' => 'Action', 'render' => fn ($r) => Ui::badge($actions[$r['action']] ?? $r['action'], $actionBadge[$r['action']] ?? 'muted')],
        ['label' => 'Record', 'render' => fn ($r) => e(ucwords(str_replace('_', ' ', $r['table_name']))) . ($r['record_id'] ? ' <span class="text-muted">#' . (int) $r['record_id'] . '</span>' : '')],
        ['label' => 'Details', 'render' => $changes],
    ], $result['data'], ['empty' => Ui::emptyState('No audit entries', 'Changes to records will be listed here.')]) ?>
    <?= Ui::pagination($result, '/system', array_filter($filters) + ['tab' => 'audit']) ?>

<?php elseif ($tab === 'backup'): ?>
    <div class="row g-3">
        <div class="col-lg-5">
            <div class="card h-100"><div class="card-body">
                <h6 class="card-title">Download a backup</h6>
                <p class="small">Saves the whole database (all tables and records) as one <code>.sql</code> file. To restore it, open phpMyAdmin, select the database, and use <strong>Import</strong>.</p>
                <div class="d-flex flex-wrap gap-2">
                    <form method="post" action="<?= url('/system/backup') ?>">
                        <?= Csrf::field() ?>
                        <input type="hidden" name="mode" value="download">
                        <button class="btn btn-primary" type="submit"><i class="bi bi-download" aria-hidden="true"></i> Download backup (.sql)</button>
                    </form>
                    <form method="post" action="<?= url('/system/backup') ?>">
                        <?= Csrf::field() ?>
                        <input type="hidden" name="mode" value="server">
                        <button class="btn btn-outline-secondary" type="submit"><i class="bi bi-hdd" aria-hidden="true"></i> Save copy on server</button>
                    </form>
                </div>
                <p class="small text-muted mt-2 mb-0">Server copies are saved in <code>storage/backups</code> on this computer and can't be opened from the browser.</p>
                <hr>
                <h6 class="card-title">Keep backups safe</h6>
                <ul class="small mb-0">
                    <li>The file has personal data and password hashes. Store it on an office drive, not a personal phone or public cloud folder.</li>
                    <li>Make a backup at least once a week, and before any big change.</li>
                    <li>Keep a few older copies, and test restoring one now and then.</li>
                    <li>Each backup is recorded in the Audit Log.</li>
                </ul>
            </div></div>
        </div>
        <div class="col-12 order-last">
            <div class="card">
                <div class="card-header"><?= Ui::sectionHeading('Backups saved on the server') ?></div>
                <?php if (!$storedBackups): ?>
                    <?= Ui::emptyState('No server copies yet', 'Use "Save copy on server" to keep one in storage/backups.', '', 'hdd') ?>
                <?php else: ?>
                    <div class="table-scroll">
                        <table class="table mb-0">
                            <thead><tr><th>File</th><th>Created</th><th class="num">Size</th><th class="table-actions">Actions</th></tr></thead>
                            <tbody>
                                <?php foreach ($storedBackups as $b): ?>
                                    <tr>
                                        <td><code><?= e($b['file']) ?></code></td>
                                        <td><?= e(date('M j, Y g:i A', $b['created'])) ?></td>
                                        <td class="num"><?= number_format($b['size_kb']) ?> KB</td>
                                        <td class="table-actions">
                                            <div class="row-actions">
                                                <form method="post" action="<?= url('/system/backup') ?>" class="d-inline" data-no-loading>
                                                    <?= Csrf::field() ?>
                                                    <input type="hidden" name="mode" value="verify">
                                                    <input type="hidden" name="file" value="<?= e($b['file']) ?>">
                                                    <?= Ui::action('Verify', 'shield-check', ['type' => 'submit', 'aria' => 'Verify ' . $b['file']]) ?>
                                                </form>
                                                <form method="post" action="<?= url('/system/backup') ?>" class="d-inline" data-confirm-restore>
                                                    <?= Csrf::field() ?>
                                                    <input type="hidden" name="mode" value="restore">
                                                    <input type="hidden" name="file" value="<?= e($b['file']) ?>">
                                                    <?= Ui::action('Restore', 'arrow-counterclockwise', ['type' => 'submit', 'danger' => true, 'aria' => 'Restore ' . $b['file']]) ?>
                                                </form>
                                            </div>
                                        </td>
                                    </tr>
                                <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                <?php endif; ?>
            </div>
        </div>
        <div class="col-lg-7">
            <div class="card h-100">
                <div class="card-header"><?= Ui::sectionHeading('What the backup includes') ?></div>
                <div class="table-scroll">
                    <table class="table mb-0">
                        <thead><tr><th>Table</th><th class="num">Records (approx.)</th><th class="num">Size</th></tr></thead>
                        <tbody>
                            <?php foreach ($tables as $t): ?>
                                <tr><td><code><?= e($t['name']) ?></code></td><td class="num"><?= number_format((int) $t['approx_rows']) ?></td><td class="num"><?= number_format((int) $t['size_kb']) ?> KB</td></tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

<?php elseif ($tab === 'settings'): ?>
    <?php if (!$settingsReady): ?>
        <div class="alert alert-warning">Settings are not set up yet. Run <code>database/schema_modules.sql</code> on your database (phpMyAdmin &gt; SQL). The values below are the defaults.</div>
    <?php endif; ?>
    <form method="post" action="<?= url('/system/settings') ?>" class="card system-settings-form" novalidate>
        <div class="card-body">
            <?= Csrf::field() ?>
            <?php
            $field = fn (string $key, string $col) => Ui::input($key, Setting::FIELDS[$key][0], [
                'value' => $settings[$key] ?? '', 'col' => $col, 'maxlength' => Setting::FIELDS[$key][2],
                'help' => Setting::FIELDS[$key][1], 'required' => in_array($key, ['office_name', 'wet_season_label', 'dry_season_label'], true),
                'type' => $key === 'email' ? 'email' : (in_array($key, Setting::DATE_FIELDS, true) ? 'date' : 'text')]);
            ?>
            <?= Ui::section('Office', $field('office_name', 'col-md-6') . $field('municipality', 'col-md-3') . $field('province', 'col-md-3')
                . $field('contact_no', 'col-md-6') . $field('email', 'col-md-6')) ?>
            <?= Ui::section('Reports', $field('report_header', 'col-md-6') . $field('reporting_start', 'col-md-3') . $field('reporting_end', 'col-md-3'),
                'The reporting period is printed on every report.') ?>
            <?= Ui::section('Report signatories', $field('prepared_by', 'col-md-4') . $field('approved_by', 'col-md-4') . $field('approved_title', 'col-md-4'),
                'Printed at the bottom of every report. Leave "Prepared by" blank to use the name of whoever generates the report.') ?>
            <?= Ui::section('Cropping seasons', $field('wet_season_label', 'col-md-6') . $field('dry_season_label', 'col-md-6')) ?>
        </div>
        <div class="card-footer d-flex justify-content-end">
            <button class="btn btn-primary" type="submit" <?= $settingsReady ? '' : 'disabled' ?>>Save settings</button>
        </div>
    </form>
<?php endif; ?>
