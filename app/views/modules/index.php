<?php


$path = $module['path'];
$tabUrl = fn (string $key) => url($path . '?tab=' . $key);
$isOverview = $tabKey === 'overview';
$schemaHint = 'Run <code>database/schema_modules.sql</code> on your database (phpMyAdmin &gt; SQL) to set up this section.';
$sectorNames = ['crops' => 'Crops', 'livestock_poultry' => 'Livestock and Poultry', 'fisheries' => 'Fisheries', 'all' => 'All sectors'];
$allowedSectors = array_map(fn ($sector) => $sectorNames[$sector] ?? $sector, (array) ($tab['sector'] ?? []));

$addBtn = '';
if (!$isOverview && $ready && $canWrite) {
    $addBtn = '<button type="button" class="btn btn-primary btn-sm" data-module-action="add">'
            . '<i class="bi bi-plus-lg" aria-hidden="true"></i> Add ' . e($tab['singular']) . '</button>';
}
?>
<?= Ui::pageHead($module['title']) ?>

<ul class="nav nav-tabs module-tabs">
    <?php if (!empty($module['overview'])): ?>
        <li class="nav-item"><a class="nav-link <?= $isOverview ? 'active' : '' ?>" href="<?= e($tabUrl('overview')) ?>"
            <?= $isOverview ? 'aria-current="page"' : '' ?>><i class="bi bi-grid-1x2" aria-hidden="true"></i> Overview</a></li>
    <?php endif; ?>
    <?php foreach ($module['tabs'] as $key => $t): ?>
        <li class="nav-item"><a class="nav-link <?= $key === $tabKey ? 'active' : '' ?>" href="<?= e($tabUrl($key)) ?>"
            <?= $key === $tabKey ? 'aria-current="page"' : '' ?>><i class="bi bi-<?= e($t['icon']) ?>" aria-hidden="true"></i> <?= e($t['label']) ?>
        </a></li>
    <?php endforeach; ?>
</ul>

<?php if ($isOverview): ?>
    <?php                                                                               ?>
    <?php if ($overview['missing']): ?>
        <div class="alert alert-warning"><?= $schemaHint ?></div>
    <?php endif; ?>
    <div class="row g-3 mb-4">
        <?php foreach ($overview['cards'] as $c): ?>
            <div class="col-md-4">
                <a class="stat-card tone-<?= e($c['tone']) ?>" href="<?= e($tabUrl($c['key'])) ?>">
                    <span class="stat-card-icon"><i class="bi bi-<?= e($c['icon']) ?>" aria-hidden="true"></i></span>
                    <span class="stat-card-body">
                        <span class="stat-card-label"><?= e($c['label']) ?></span>
                        <span class="stat-card-value"><?= number_format($c['count']) ?> <small><?= $c['count'] === 1 ? 'record' : 'records' ?></small></span>
                        <span class="stat-card-note"><?= e($c['note']) ?></span>
                    </span>
                </a>
            </div>
        <?php endforeach; ?>
    </div>

    <div class="card">
        <div class="card-header"><?= Ui::sectionHeading('Recent monitoring entries') ?></div>
        <?php if (!$overview['recent']): ?>
            <?= Ui::emptyState('No monitoring entries yet', 'Production, damage and training records will be listed here as they are added.') ?>
        <?php else: ?>
            <div class="table-scroll">
                <table class="table mb-0">
                    <thead><tr><th>Date</th><th>Entry</th><th>Barangay</th><th class="table-actions">Actions</th></tr></thead>
                    <tbody>
                    <?php foreach ($overview['recent'] as $r): ?>
                        <tr>
                            <td class="text-nowrap"><?= e(format_date($r['d'])) ?></td>
                            <td><?= e($r['title']) ?></td>
                            <td><?= e($r['barangay'] ?? '—') ?></td>
                            <td class="table-actions"><?= Ui::actions(Ui::action('Open', 'list-ul', ['href' => $tabUrl($r['tab']), 'aria' => 'Open the list for ' . $r['title']])) ?></td>
                        </tr>
                    <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        <?php endif; ?>
    </div>

<?php elseif (!$ready): ?>
    <div class="card"><?= Ui::emptyState($tab['label'] . ' is not set up yet', 'The database table for this section does not exist yet.') ?>
        <p class="text-center text-muted small pb-4 mb-0"><?= $schemaHint ?></p></div>

<?php else: ?>
    <?php

    $fields = $tab['fields'];
    $filterFields = [['type' => 'search', 'name' => 'q', 'placeholder' => 'Search ' . strtolower($tab['label'])]];
    foreach ($tab['filters'] ?? [] as $fname) {
        $filterFields[] = ['name' => $fname, 'all' => 'All ' . plural(strtolower($fields[$fname]['label'])),
                           'options' => RecordModule::options($fields[$fname])];
    }
    $hasFilters = array_filter($filters, fn ($v) => $v !== '') !== [];

    $columns = [];
    foreach ($tab['list'] as $col) {
        if (str_starts_with($col, 'computed:')) {
            $ckey = substr($col, 9);
            $columns[] = ['label' => RecordModule::computedLabel($ckey), 'render' => fn ($r) => RecordModule::computed($ckey, $r, $tab)[1]];
            continue;
        }
        $f = $fields[$col];
        $numeric = in_array($f['type'], ['number', 'integer'], true);
        $columns[] = [
            'label'  => $f['label'],
            'class'  => $numeric ? 'num' : '',
            'render' => function ($r) use ($f, $col) {
                $text = RecordModule::display($f, $col, $r);
                return $text === '' ? '<span class="text-muted">—</span>' : e($text);
            },
        ];
    }

    $firstRender = $columns[0]['render'];
    $columns[0]['render'] = fn ($r) => '<button type="button" class="link-button fw-semibold" data-module-action="view" data-id="' . (int) $r['id'] . '">'
        . $firstRender($r) . '</button>';

    $columns[] = ['label' => 'Actions', 'class' => 'table-actions', 'render' => function ($r) use ($canWrite, $canDelete) {
        $id = (int) $r['id'];
        $html = '<div class="row-actions">'
            . '<button type="button" class="btn-icon-action" aria-label="View" data-module-action="view" data-id="' . $id . '"><i class="bi bi-eye" aria-hidden="true"></i><span class="btn-label">View</span></button>';
        if ($canWrite) {
            $html .= '<button type="button" class="btn-icon-action" aria-label="Edit" data-module-action="edit" data-id="' . $id . '"><i class="bi bi-pencil-square" aria-hidden="true"></i><span class="btn-label">Edit</span></button>';
        }
        if ($canDelete) {
            $html .= '<button type="button" class="btn-icon-action is-danger" aria-label="Delete" data-module-action="delete" data-id="' . $id . '"><i class="bi bi-trash3" aria-hidden="true"></i><span class="btn-label">Delete</span></button>';
        }
        return $html . '</div>';
    }];


    $records = [];
    foreach ($result['data'] as $r) {
        $records[(int) $r['id']] = [
            'values' => RecordModule::formValues($tab, $r),
            'view'   => array_map(static function (array $pair): array {
                if (($pair[0] ?? null) === '__section') {
                    $pair[] = Ui::sectionIcon((string) ($pair[1] ?? ''));
                }
                return $pair;
            }, RecordModule::viewPairs($tab, $r)),
            'name'   => html_entity_decode(strip_tags($firstRender($r)), ENT_QUOTES, 'UTF-8'),
        ];
    }
    if ($editRow && !isset($records[(int) $editRow['id']])) {
        $records[(int) $editRow['id']] = ['values' => RecordModule::formValues($tab, $editRow), 'view' => [], 'name' => ''];
    }

    $empty = $hasFilters
        ? Ui::emptyState('No matching ' . strtolower($tab['label']), 'Try a different search, or clear the filters.',
            '<a class="btn btn-outline-secondary btn-sm" href="' . e($tabUrl($tabKey)) . '">Clear filters</a>')
        : Ui::emptyState('No ' . strtolower($tab['label']) . ' records yet', 'Records you add will be listed here.', $addBtn);


    $filterAction = $path . '?tab=' . $tabKey;
    ?>
    <?php if (!$canWrite): ?>
        <div class="alert alert-info small py-2">You can view <?= e(strtolower($tab['label'])) ?> records. Adding and editing is limited to the
            <?= e(implode(' or ', $allowedSectors)) ?> sector.</div>
    <?php endif; ?>

    <?= Ui::tableCardHeader($tab['label'] . ' records', $addBtn) ?>
    <?= str_replace('</form>', '<input type="hidden" name="tab" value="' . e($tabKey) . '"></form>',
        Ui::filterBar($filterAction, $filterFields, $filters)) ?>

    <div class="filter-results" data-filter-results aria-live="polite" aria-busy="false">
        <?= Ui::dataTable($columns, $result['data'], ['empty' => $empty]) ?>
        <?= Ui::pagination($result, $path, array_filter($filters, fn ($v) => $v !== '') + ['tab' => $tabKey]) ?>
    </div>

    <?php

    $editing   = $editRow !== null;
    $formUrl   = url($path . '/' . $tabKey . ($editing ? '/' . (int) $editRow['id'] : ''));
    $fieldHtml = '';
    $sectionFields = '';
    $sectionTitle = '';
    foreach ($fields as $name => $f) {
        if (isset($tab['sections'][$name])) {
            if ($sectionFields !== '') {
                $fieldHtml .= Ui::section($sectionTitle !== '' ? $sectionTitle : $tab['label'], $sectionFields);
                $sectionFields = '';
            }
            $sectionTitle = $tab['sections'][$name];
        }
        $col = $f['col'] ?? 'col-md-6';
        $req = !empty($f['required']);
        $isSelect = in_array($f['type'], ['select', 'barangay', 'profile', 'farm', 'fishery_asset', 'organization', 'user', 'members'], true);
        $value = $editing ? RecordModule::formValues($tab, $editRow)[$name] : ($isSelect ? '' : ($f['default'] ?? ''));

        if (!$editing && $name === 'profile_id' && ctype_digit((string) ($_GET['profile_id'] ?? ''))) {
            $value = (string) $_GET['profile_id'];
        }
        switch ($f['type']) {
            case 'textarea':
                $sectionFields .= Ui::textarea($name, $f['label'], ['value' => $value, 'required' => $req, 'col' => $col, 'help' => $f['help'] ?? null, 'rows' => 2]);
                break;
            case 'profile':
                $sectionFields .= Ui::select($name, $f['label'], RecordModule::options($f), [
                    'value' => $value, 'required' => $req, 'col' => $col, 'help' => $f['help'] ?? null, 'searchable' => true]);
                break;
            case 'select':
            case 'barangay':
            case 'farm':
            case 'fishery_asset':
            case 'organization':
            case 'user':
                $sectionFields .= Ui::select($name, $f['label'], RecordModule::options($f), [
                    'value' => $value, 'required' => $req, 'col' => $col, 'help' => $f['help'] ?? null]);
                break;
            case 'members':
                $selected = array_map('strval', (array) old($name, $value ?: []));
                $err = errors($name);
                $membersPlural = strtolower($f['label']);
                $membersSingular = $membersPlural === 'participants' ? 'participant' : 'member';
                $bulkMembers = ($moduleKey === 'monitoring' && $tabKey === 'training' && $name === 'participants')
                    || ($moduleKey === 'resources' && $tabKey === 'organizations' && $name === 'members');
                if (
                    ($moduleKey === 'resources' && $tabKey === 'organizations')
                    || ($moduleKey === 'monitoring' && $tabKey === 'training' && $name === 'participants')
                ) {
                    $opts = '';
                    $addOpts = '';
                    $memberRows = '';
                    foreach (RecordModule::options($f) as $oid => $olabel) {
                        $isSelected = in_array((string) $oid, $selected, true);
                        $opts .= '<option value="' . e($oid) . '"' . ($isSelected ? ' selected' : '') . '>' . e($olabel) . '</option>';
                        if ($isSelected) {
                            $selectCell = $bulkMembers
                                ? '<td class="text-center"><input type="checkbox" class="form-check-input" data-member-bulk-remove="' . e($oid) . '" aria-label="Select ' . e($olabel) . ' for removal"></td>'
                                : '';
                            $memberRows .= '<tr>' . $selectCell . '<td>' . e($olabel) . '</td><td class="table-actions"><div class="row-actions">'
                                . '<button type="button" class="btn-icon-action is-danger" aria-label="Remove member" data-member-remove="' . e($oid) . '">'
                                . '<i class="bi bi-trash3" aria-hidden="true"></i><span class="btn-label">Remove</span></button></div></td></tr>';
                        } else {
                            $addOpts .= '<option value="' . e($oid) . '">' . e($olabel) . '</option>';
                        }
                    }
                    if ($memberRows === '') {
                        $memberRows = '<tr><td colspan="' . ($bulkMembers ? '3' : '2') . '" class="text-muted">No members added yet.</td></tr>';
                    }
                    $sectionFields .= '<div class="' . e($col) . '" data-members-editor data-members-singular="' . e($membersSingular) . '" data-members-plural="' . e($membersPlural) . '"' . ($bulkMembers ? ' data-members-bulk' : '') . '>'
                        . '<select multiple class="form-select d-none" id="f_' . e($name) . '" name="' . e($name) . '[]" data-members-selected>' . $opts . '</select>'
                        . '<div class="organization-members-layout">'
                        . '<div class="organization-members-selected">'
                        . '<div class="organization-members-selected-toolbar mb-2">'
                        . '<div class="organization-members-search">'
                        . '<input type="search" class="form-control organization-members-search-input" aria-label="Search selected ' . e($membersPlural) . '" placeholder="Search selected ' . e($membersPlural) . '" autocomplete="off" data-members-selected-search>'
                        . '<button type="button" class="organization-members-clear-button" aria-label="Clear selected ' . e($membersPlural) . ' search" data-members-selected-clear hidden><span class="bar"></span><span class="bar"></span></button></div>'
                        . ($bulkMembers ? '<button type="button" class="btn btn-outline-danger text-nowrap organization-members-remove-button" data-members-remove-selected disabled>Remove selected</button>' : '')
                        . '</div>'
                        . '<div class="table-wrap organization-members-table-wrap"><div class="table-scroll"><table class="table table-hover organization-members-table">'
                        . '<thead><tr>' . ($bulkMembers ? '<th scope="col" class="text-center"><input type="checkbox" class="form-check-input" data-members-select-all aria-label="Select all ' . e($membersPlural) . '"></th>' : '')
                        . '<th scope="col">' . e($f['label']) . '</th><th scope="col" class="table-actions">Actions</th></tr></thead>'
                        . '<tbody data-members-list>' . $memberRows . '</tbody></table></div></div></div>'
                        . '<div class="organization-members-picker">'
                        . '<div class="d-flex gap-2 align-items-stretch mb-2">'
                        . '<div class="organization-members-search">'
                        . '<input type="search" class="form-control organization-members-search-input" aria-label="Search ' . e($membersPlural) . ' to add" placeholder="Search ' . e($membersPlural) . '" autocomplete="off" data-members-search>'
                        . '<button type="button" class="organization-members-clear-button" aria-label="Clear search" data-members-clear hidden><span class="bar"></span><span class="bar"></span></button></div>'
                        . '<button type="button" class="btn btn-success text-nowrap organization-members-add-button" data-members-add disabled>' . ($bulkMembers ? 'Add selected' : 'Add') . '</button></div>'
                        . ($bulkMembers ? '<div class="form-text mb-2">Hold Ctrl or Shift while selecting to choose multiple ' . e($membersPlural) . '.</div>' : '')
                        . '<div class="organization-members-listbox-wrap"><select size="10"' . ($bulkMembers ? ' multiple' : '') . ' class="form-select organization-members-listbox" id="f_' . e($name) . '_add" aria-label="Available ' . e($membersPlural) . ' to add" data-members-add-list>' . $addOpts . '</select></div></div>'
                        . '</div>'
                        . ($err ? '<div class="invalid-feedback d-block">' . e($err) . '</div>' : '') . '</div>';
                } else {
                    $opts = '';
                    foreach (RecordModule::options($f) as $oid => $olabel) {
                        $opts .= '<option value="' . e($oid) . '"' . (in_array((string) $oid, $selected, true) ? ' selected' : '') . '>' . e($olabel) . '</option>';
                    }
                    $sectionFields .= '<div class="' . e($col) . '"><label class="form-label" for="f_' . e($name) . '">' . e($f['label']) . '</label>'
                        . '<select multiple size="6" class="form-select' . ($err ? ' is-invalid' : '') . '" id="f_' . e($name) . '" name="' . e($name) . '[]">' . $opts . '</select>'
                        . ($err ? '<div class="invalid-feedback d-block">' . e($err) . '</div>' : '') . '</div>';
                }
                break;
            default:
                $type = ['number' => 'number', 'integer' => 'number', 'date' => 'date', 'month' => 'month'][$f['type']] ?? 'text';
                $o = ['value' => $value, 'required' => $req, 'col' => $col, 'help' => $f['help'] ?? null, 'type' => $type];
                if ($f['type'] === 'number') { $o['step'] = $f['step'] ?? 'any'; $o['inputmode'] = 'decimal'; }
                if ($f['type'] === 'integer') { $o['step'] = '1'; $o['inputmode'] = 'numeric'; }
                if (in_array($f['type'], ['number', 'integer'], true)) {
                    $o['min'] = $f['min'] ?? 0;
                    if (isset($f['max_value'])) { $o['max'] = $f['max_value']; }
                }
                if (!empty($f['max'])) { $o['maxlength'] = $f['max']; }
                if (!empty($f['not_future'])) { $o['max'] = date('Y-m-d'); }
                $sectionFields .= Ui::input($name, $f['label'], $o);
        }
    }
    if ($sectionFields !== '') {
        $fieldHtml .= Ui::section($sectionTitle !== '' ? $sectionTitle : $tab['label'], $sectionFields);
    }
    ?>
    <div class="modal fade register-modal registry-edit-modal" id="recordFormModal" tabindex="-1" aria-labelledby="recordFormTitle" aria-hidden="true"
         data-bs-backdrop="static" <?= $openForm ? 'data-open-on-load="1"' : '' ?>
         data-store-url="<?= e(url($path . '/' . $tabKey)) ?>" data-update-base="<?= e(url($path . '/' . $tabKey . '/')) ?>"
         data-singular="<?= e($tab['singular']) ?>" data-editing-id="<?= $editing ? (int) $editRow['id'] : '' ?>">
        <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable modal-xl">
            <form class="modal-content" method="post" action="<?= e($formUrl) ?>" novalidate>
                <div class="modal-header">
                    <div>
                        <h5 class="modal-title" id="recordFormTitle"><?= $editing ? 'Edit ' : 'Add ' ?><?= e($tab['singular']) ?></h5>
                    </div>
                    <button type="button" class="x-close-btn" data-bs-dismiss="modal" aria-label="Close"><span class="bar"></span><span class="bar"></span></button>
                </div>
                <div class="modal-body">
                    <?= Csrf::field() ?>
                    <?= $fieldHtml ?>
                    <?php if (!empty($tab['yield_preview'])): ?>
                        <div class="yield-preview" data-yield-preview hidden>
                            <i class="bi bi-calculator" aria-hidden="true"></i> Yield: <strong data-yield-value></strong>
                        </div>
                    <?php endif; ?>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-role="clear">Clear</button>
                    <button type="submit" class="btn btn-primary" data-role="submit"><?= $editing ? 'Save changes' : 'Save' ?></button>
                </div>
            </form>
        </div>
    </div>


    <div class="modal fade register-modal view-profile-modal" id="recordViewModal" tabindex="-1" aria-labelledby="recordViewTitle" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content">
                <div class="view-modal-header">
                    <div class="view-modal-meta">
                        <h5 class="view-modal-name" id="recordViewTitle" data-role="title"></h5>
                        <?php if ($path !== '/resources'): ?>
                            <div class="view-modal-registered"><?= e($tab['singular']) ?> details</div>
                        <?php endif; ?>
                    </div>
                    <button type="button" class="x-close-btn" data-bs-dismiss="modal" aria-label="Close"><span class="bar"></span><span class="bar"></span></button>
                </div>
                <div class="modal-body"><div class="view-detail-sections<?= $moduleKey === 'monitoring' ? ' view-detail-sections-monitoring' : '' ?><?= $moduleKey === 'monitoring' && $tabKey === 'training' ? ' view-detail-sections-monitoring-training' : '' ?><?= $moduleKey === 'resources' && $tabKey === 'farms' ? ' view-detail-sections-farm' : '' ?><?= $moduleKey === 'resources' && $tabKey === 'fishery' ? ' view-detail-sections-fishery' : '' ?><?= $moduleKey === 'resources' && $tabKey === 'livestock' ? ' view-detail-sections-livestock' : '' ?><?= $moduleKey === 'resources' && $tabKey === 'equipment' ? ' view-detail-sections-equipment' : '' ?><?= $moduleKey === 'resources' && $tabKey === 'organizations' ? ' view-detail-sections-organizations' : '' ?>" data-role="body"></div></div>
            </div>
        </div>
    </div>

    <?php if ($canDelete): ?>

    <div class="modal fade logout-modal" id="recordDeleteModal" tabindex="-1" aria-labelledby="recordDeleteTitle" aria-hidden="true"
         data-delete-base="<?= e(url($path . '/' . $tabKey . '/')) ?>">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="recordDeleteTitle">Delete <?= e($tab['singular']) ?></h5>
                    <button type="button" class="x-close-btn" data-bs-dismiss="modal" aria-label="Close"><span class="bar"></span><span class="bar"></span></button>
                </div>
                <div class="modal-body">
                    <span class="logout-modal-icon is-danger" aria-hidden="true"><i class="bi bi-trash3"></i></span>
                    <p class="logout-modal-text">Delete <strong data-role="name"></strong>? The record is archived and will no longer appear in lists or reports.</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn-pill btn-pill-outline" data-bs-dismiss="modal">Cancel</button>
                    <form method="post" action="" class="m-0" data-role="form">
                        <?= Csrf::field() ?>
                        <button type="submit" class="btn-pill btn-pill-danger"><i class="bi bi-trash3" aria-hidden="true"></i> Delete</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <?php endif; ?>

    <script id="moduleRecords" type="application/json"><?= json_encode($records, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT) ?></script>
<?php endif; ?>
