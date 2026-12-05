<?php
/**
 * Reports – two-panel split layout.
 * Left: directory sidebar.  Right: live report panel.
 */
// Unpack reportData for the right panel
extract($reportData); // → $report, $slug, $filters, $missing, $rows, $columns

// Totals for columns flagged as totalled
$totals = [];
foreach ($columns as $c) {
    if (!empty($c[3])) {
        $totals[$c[1]] = array_sum(array_map(fn ($r) => (float) ($r[$c[1]] ?? 0), $rows));
    }
}

$fmt = function ($value, string $type): string {
    if ($value === null || $value === '') return '';
    return match ($type) {
        'num'   => number_format((float) $value),
        'dec'   => rtrim(rtrim(number_format((float) $value, 4, '.', ','), '0'), '.'),
        'money' => number_format((float) $value, 2),
        'date'  => format_date((string) $value),
        default => (string) $value,
    };
};

// Applied filters text for print header
$applied = [];
foreach ($filters as $name => $value) {
    if ($value === '' || in_array($name, ['date_from', 'date_to'], true)) continue;
    $opts      = ReportService::filterOptions($name);
    $applied[] = ReportService::filterLabel($name) . ': ' . ($opts[$value] ?? $value);
}
$from   = $filters['date_from'] ?? '';
$to     = $filters['date_to']   ?? '';
$period = $from || $to
    ? (($from ? format_date($from) : 'Start') . ' to ' . ($to ? format_date($to) : 'present'))
    : 'All records to date';
$exportName = $slug . '-' . date('Y-m-d');
$recordCount = count($rows);
?>

<div class="reports-page-head no-print">
    <?= Ui::pageHead('Reports') ?>
</div>

<div class="reports-layout">
    <!-- ── Left sidebar: report directory ─────────────────────────────── -->
    <aside class="reports-sidebar no-print">
        <?php foreach ($catalogue as $gkey => $group): ?>
            <div class="reports-sidebar-group">
                <div class="reports-sidebar-grouplabel"><?= e($group['title']) ?></div>
                <?php foreach ($group['reports'] as $rslug => [$rtitle, ]): ?>
                    <a href="<?= url('/reports?report=' . rawurlencode($rslug)) ?>"
                       class="reports-sidebar-item<?= $rslug === $activeSlug ? ' is-active' : '' ?>"
                       data-report="<?= e($rslug) ?>">
                        <i class="bi bi-file-earmark-text" aria-hidden="true"></i>
                        <span><?= e($rtitle) ?></span>
                        <i class="bi bi-chevron-right reports-sidebar-chevron" aria-hidden="true"></i>
                    </a>
                <?php endforeach; ?>
            </div>
        <?php endforeach; ?>
    </aside>

    <!-- ── Right panel: report content ───────────────────────────────── -->
    <div class="reports-panel" id="reportPanel">

        <?php if (!$report): ?>
            <div class="reports-panel-empty">
                <?= Ui::emptyState('Select a report', 'Choose a report from the directory on the left.') ?>
            </div>
        <?php else: ?>

        <?php if ($missing): ?>
            <div class="reports-panel-head no-print">
                <h2 class="reports-panel-title"><?= e($report['title']) ?></h2>
            </div>
            <div class="card mb-3">
                <?= Ui::emptyState('This report is not set up yet',
                    'Its records are stored in tables that do not exist yet: ' . implode(', ', $missing) . '.') ?>
                <p class="text-center text-muted small pb-4 mb-0">
                    Run <code>database/schema_modules.sql</code> on your database (phpMyAdmin &gt; SQL).
                </p>
            </div>
        <?php else: ?>

        <section class="report-card">
            <header class="report-card-head no-print">
                <h2 class="report-card-title"><?= e($report['title']) ?></h2>
                <div class="report-card-actions">
                    <button type="button" class="btn btn-outline-secondary btn-sm" data-report-action="excel"
                            data-filename="<?= e($exportName) ?>" data-sheet="<?= e(mb_substr($report['title'], 0, 31)) ?>">
                        <i class="bi bi-file-earmark-excel" aria-hidden="true"></i> Excel
                    </button>
                    <button type="button" class="btn btn-primary btn-sm" data-report-action="print" title="Print or save as PDF">
                        <i class="bi bi-printer" aria-hidden="true"></i> PDF / Print
                    </button>
                </div>
            </header>

            <!-- Filters + actions -->
            <form method="get" action="<?= url('/reports') ?>" class="reports-filter-bar no-print" id="reportFilterForm">
                <input type="hidden" name="report" value="<?= e($slug) ?>">

                <!-- Search: client-side filter on the rendered table rows -->
                <label class="reports-filter-search">
                    <span class="reports-filter-label">Search records</span>
                    <span class="reports-filter-search-control">
                        <i class="bi bi-search" aria-hidden="true"></i>
                        <input type="search" id="reportSearch" placeholder="Search records…" autocomplete="off" aria-label="Search report records">
                    </span>
                </label>

                <?php foreach ($filters as $name => $value): ?>
                    <?php if (in_array($name, ['date_from', 'date_to'], true)): ?>
                        <label class="reports-filter-item reports-filter-date">
                            <span><?= e(ReportService::filterLabel($name)) ?></span>
                            <input type="date" class="form-control form-control-sm" name="<?= e($name) ?>" value="<?= e($value) ?>">
                        </label>
                    <?php elseif ($name === 'q'): ?>
                        <?php /* skip — replaced by the search bar above */ ?>
                    <?php else: ?>
                        <?php
                        $filterOptions = ReportService::filterOptions($name);
                        $allOption = 'All ' . ucwords(ReportService::filterLabel($name));
                        $optionLengths = array_map(fn ($label) => mb_strlen((string) $label), array_values($filterOptions));
                        $optionLengths[] = mb_strlen($allOption);
                        $filterWidth = max($optionLengths) + 1;
                        ?>
                        <label class="reports-filter-item reports-filter-select"
                               style="--report-filter-width: calc(<?= e((string) $filterWidth) ?>ch + 2.5rem)">
                            <span><?= e(ReportService::filterLabel($name)) ?></span>
                            <select class="form-select form-select-sm" name="<?= e($name) ?>">
                                <option value=""><?= e($allOption) ?></option>
                                <?php foreach ($filterOptions as $ov => $ol): ?>
                                    <option value="<?= e($ov) ?>" <?= (string)$ov === $value ? 'selected' : '' ?>><?= e($ol) ?></option>
                                <?php endforeach; ?>
                            </select>
                        </label>
                    <?php endif; ?>
                <?php endforeach; ?>

                <a class="btn btn-sm btn-outline-danger filter-clear reports-filter-clear"
                   href="<?= url('/reports?report=' . rawurlencode($slug)) ?>">
                    <i class="bi bi-x-lg" aria-hidden="true"></i> Clear filters
                </a>

            </form>

            <!-- Printable document -->
            <div class="report-doc">
            <header class="report-doc-head">
                <div class="report-doc-office">Republic of the Philippines &middot; Municipal Agriculture Office</div>
                <div class="report-doc-place"><?= e(trim(($settings['municipality'] ?? '') . ', ' . ($settings['province'] ?? ''), ', ')) ?></div>
                <dl class="report-doc-meta">
                    <div><dt>Reporting period</dt><dd><?= e($period) ?></dd></div>
                    <?php if ($applied): ?>
                        <div><dt>Filters</dt><dd><?= e(implode(' · ', $applied)) ?></dd></div>
                    <?php endif; ?>
                    <div>
                        <dt>Records</dt>
                        <dd><?= e(($filters['date_from'] ?? '') && ($filters['date_to'] ?? '') ? format_date($filters['date_from']) . ' – ' . format_date($filters['date_to']) . ' · ' : '') ?><?= number_format($recordCount) ?> <?= $recordCount === 1 ? 'record' : 'records' ?></dd>
                    </div>
                </dl>
                <h2 class="report-doc-title report-doc-title-print"><?= e($report['title']) ?></h2>
            </header>

            <?php if (!$rows): ?>
                <div class="report-empty">
                    <i class="bi bi-search" aria-hidden="true"></i>
                    <p><strong>No records match the selected filters.</strong><br>Try a wider date range or set a filter back to "All".</p>
                </div>
            <?php else: ?>
                <div class="table-scroll">
                    <table class="table report-table" id="reportTable">
                        <thead>
                            <tr>
                                <th class="num">#</th>
                                <?php foreach ($columns as $c): ?>
                                    <th class="<?= in_array($c[2] ?? 'text', ['num','dec','money'], true) ? 'num' : '' ?>"><?= e($c[0]) ?></th>
                                <?php endforeach; ?>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($rows as $i => $r): ?>
                                <tr>
                                    <td class="num"><?= $i + 1 ?></td>
                                    <?php foreach ($columns as $c): ?>
                                        <?php $type = $c[2] ?? 'text'; $text = $fmt($r[$c[1]] ?? null, $type); ?>
                                        <td class="<?= in_array($type, ['num','dec','money'], true) ? 'num' : '' ?>"
                                            <?= in_array($type, ['num','dec','money'], true) && ($r[$c[1]] ?? null) !== null ? 'data-v="' . e((float)$r[$c[1]]) . '"' : '' ?>><?= $text === '' ? '—' : e($text) ?></td>
                                    <?php endforeach; ?>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                        <?php if ($totals): ?>
                            <tfoot>
                                <tr>
                                    <th>Total</th>
                                    <?php foreach ($columns as $c): ?>
                                        <th class="num"><?= isset($totals[$c[1]]) ? e($fmt($totals[$c[1]], $c[2] ?? 'num')) : '' ?></th>
                                    <?php endforeach; ?>
                                </tr>
                            </tfoot>
                        <?php endif; ?>
                    </table>
                </div>
            <?php endif; ?>

            <footer class="report-doc-sign">
                <div>
                    <span class="report-sign-label">Prepared by</span>
                    <span class="report-sign-line"><?= e($settings['prepared_by'] ?: (Auth::user()['full_name'] ?? '')) ?></span>
                </div>
                <div>
                    <span class="report-sign-label">Approved by</span>
                    <span class="report-sign-line"><?= e($settings['approved_by'] ?? '') ?></span>
                    <span class="report-sign-title"><?= e($settings['approved_title'] ?? '') ?></span>
                </div>
            </footer>
            </div>
        </section>

        <?php endif; // missing ?>
        <?php endif; // report ?>
    </div><!-- /reports-panel -->
</div><!-- /reports-layout -->

<!-- SheetJS for Excel export -->
<script src="https://cdn.sheetjs.com/xlsx-0.20.3/package/dist/xlsx.full.min.js" defer></script>

<script>
// Auto-submit filters on change — no Generate button needed
(function () {
    const form = document.getElementById('reportFilterForm');
    if (!form) return;

    let debounceTimer;

    // Selects and date inputs submit immediately (selects) or after a short pause (dates/text)
    form.querySelectorAll('select').forEach(function (el) {
        el.addEventListener('change', function () { form.submit(); });
    });

    form.querySelectorAll('input[type="date"], input[type="search"]').forEach(function (el) {
        el.addEventListener('change', function () { form.submit(); });
        el.addEventListener('input', function () {
            clearTimeout(debounceTimer);
            debounceTimer = setTimeout(function () { form.submit(); }, 600);
        });
    });
})();

// Client-side search — filters visible table rows instantly
(function () {
    const searchInput = document.getElementById('reportSearch');
    if (!searchInput) return;

    function filterRows(q) {
        const term = q.trim().toLowerCase();
        const tbody = document.querySelector('#reportTable tbody');
        if (!tbody) return;
        let visible = 0;
        tbody.querySelectorAll('tr').forEach(function (tr) {
            const match = term === '' || tr.textContent.toLowerCase().includes(term);
            tr.style.display = match ? '' : 'none';
            if (match) visible++;
        });
        // Show/hide "no results" row
        let noResult = tbody.querySelector('.report-search-empty');
        if (!match && visible === 0) {
            if (!noResult) {
                const cols = tbody.closest('table').querySelectorAll('thead th').length;
                noResult = document.createElement('tr');
                noResult.className = 'report-search-empty';
                noResult.innerHTML = '<td colspan="' + cols + '" class="text-center text-muted py-4">No records match "<strong>' +
                    q.replace(/</g, '&lt;') + '</strong>"</td>';
                tbody.appendChild(noResult);
            }
            noResult.style.display = '';
        } else if (noResult) {
            noResult.style.display = 'none';
        }
    }

    let debounce;
    searchInput.addEventListener('input', function () {
        clearTimeout(debounce);
        debounce = setTimeout(function () { filterRows(searchInput.value); }, 200);
    });
    searchInput.addEventListener('search', function () { filterRows(searchInput.value); });
})();

// Sidebar navigation
(function () {
    document.querySelectorAll('[data-report]').forEach(function (link) {
        link.addEventListener('click', function (e) {
            e.preventDefault();
            document.querySelectorAll('[data-report]').forEach(function (l) { l.classList.remove('is-active'); });
            this.classList.add('is-active');
            window.location.href = this.href;
        });
    });
})();
</script>
