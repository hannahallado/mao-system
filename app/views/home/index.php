<?php
$damageOpts = RecordModule::module('monitoring')['tabs']['damage']['fields'];
$fmtValue = function (array $c): string {
    $v = $c['value'];
    $text = !empty($c['money']) ? number_format((float) $v, 2) : (is_float($v) ? rtrim(rtrim(number_format($v, 2), '0'), '.') : number_format($v));
    return (!empty($c['prefix']) ? '<small>' . e($c['prefix']) . '</small> ' : '') . e($text) . (!empty($c['suffix']) ? ' <small>' . e($c['suffix']) . '</small>' : '');
};
?>
<div class="page-head">
    <h1>Dashboard</h1>
</div>

<?php if ($setupNeeded && $full): ?>
    <div class="alert alert-warning small mb-3">Resources and Monitoring are not set up yet.
        Run <code>database/schema_modules.sql</code> (phpMyAdmin &gt; SQL).</div>
<?php endif; ?>

<?php if (!empty($sectorLabel)): ?>
    <p class="text-muted small mb-3"><i class="bi bi-funnel" aria-hidden="true"></i> <?= e($sectorLabel) ?> — showing records for your assigned sectors.</p>
<?php endif; ?>

<!-- Stat cards row -->
<div class="stat-grid mb-4">
    <?php foreach ($cards as $c): ?>
        <a class="stat-card tone-<?= e($c['tone'] ?? 'green') ?>" href="<?= e(url($c['url'])) ?>">
            <span class="stat-card-icon"><i class="bi bi-<?= e($c['icon']) ?>" aria-hidden="true"></i></span>
            <span class="stat-card-body">
                <span class="stat-card-label"><?= e($c['label']) ?></span>
                <span class="stat-card-value"><?= $fmtValue($c) ?></span>
            </span>
        </a>
    <?php endforeach; ?>
</div>

<?php if ($charts): ?>
<!-- Charts row -->
<div class="dash-row mb-3">
    <div class="card dash-chart-card">
        <div class="card-header">
            <span class="card-title-icon"><i class="bi bi-bar-chart-fill" aria-hidden="true"></i> Profiles by barangay</span>
            <span class="text-muted small fw-normal">Registered farmers and fisherfolk</span>
        </div>
        <div class="card-body"><div class="chart-box"><canvas id="chartBarangay" aria-label="Profiles by barangay" role="img"></canvas></div></div>
    </div>
    <?php if (isset($charts['commodity'])): ?>
    <div class="card dash-chart-card-sm">
        <div class="card-header">
            <span class="card-title-icon"><i class="bi bi-pie-chart-fill" aria-hidden="true"></i> Farm area by commodity</span>
        </div>
        <div class="card-body">
            <?php if ($charts['commodity']['values']): ?>
                <div class="chart-box"><canvas id="chartCommodity" aria-label="Farm area by commodity" role="img"></canvas></div>
            <?php else: ?>
                <?= Ui::emptyState('No farms yet', 'Add farms in Resources to see the breakdown.') ?>
            <?php endif; ?>
        </div>
    </div>
    <?php endif; ?>
</div>

<!-- Bottom row: Production + Field concerns -->
<div class="dash-row">
    <div class="card">
        <div class="card-header">
            <span class="card-title-icon"><i class="bi bi-graph-up-arrow" aria-hidden="true"></i> Agricultural production</span>
            <span class="text-muted small fw-normal">Recorded volume (MT)</span>
        </div>
        <div class="card-body dash-production">
            <?php if ($production): ?>
                <?php foreach ($production as $p): ?>
                    <div class="dash-prod-row">
                        <span class="dash-prod-label"><?= e($p['label']) ?></span>
                        <div class="dash-prod-bar-wrap">
                            <div class="dash-prod-bar" style="width:<?= e($p['pct']) ?>%"></div>
                        </div>
                        <span class="dash-prod-value"><?= e($p['volume']) ?> MT</span>
                    </div>
                <?php endforeach; ?>
            <?php else: ?>
                <?= Ui::emptyState('No production records', 'Add production monitoring data to see volumes here.') ?>
            <?php endif; ?>
        </div>
    </div>

    <div class="card">
        <div class="card-header">
            <span class="card-title-icon is-red"><i class="bi bi-exclamation-triangle-fill" aria-hidden="true"></i> Field concerns</span>
        </div>
        <?php if (!$recentDamage): ?>
            <?= Ui::emptyState('No damage reports', 'Pest, disease and calamity reports will appear here.') ?>
        <?php else: ?>
            <div class="dash-concerns">
                <?php foreach ($recentDamage as $d): ?>
                    <div class="dash-concern-row">
                        <span class="dash-concern-name fw-semibold"><?= e($d['calamity_name'] ?: ($damageOpts['cause_type']['options'][$d['cause_type']] ?? $d['cause_type'])) ?></span>
                        <span class="dash-concern-meta text-muted">
                            <?= e($d['barangay']) ?> &middot;
                            <?= Ui::badge($damageOpts['severity']['options'][$d['severity']] ?? $d['severity'],
                                ['low' => 'muted', 'moderate' => 'warning', 'high' => 'danger', 'total' => 'danger'][$d['severity']] ?? 'muted') ?>
                        </span>
                    </div>
                <?php endforeach; ?>
            </div>
            <div class="card-footer">
                <a class="btn btn-outline-secondary btn-sm" href="<?= url('/monitoring?tab=damage') ?>">View monitoring</a>
            </div>
        <?php endif; ?>
    </div>
</div>

<script id="dashboardCharts" type="application/json"><?= json_encode($charts, JSON_HEX_TAG | JSON_HEX_AMP) ?></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js" defer></script>
<?php endif; ?>

<?php require APP_PATH . '/views/partials/change-password-modal.php'; ?>

<script>
(function() {
    const modalElement = document.getElementById('changePasswordModal');
    if (!modalElement) return;

    const forceChange = <?= !empty($forcePasswordChange) ? 'true' : 'false' ?>;
    const shouldOpen  = <?= !empty($showPasswordModal) ? 'true' : 'false' ?>;

    // Apply forced mode: hide close/cancel so the user cannot dismiss without changing
    if (forceChange) {
        const closeBtn  = document.getElementById('changePasswordClose');
        const cancelBtn = document.getElementById('changePasswordCancel');
        if (closeBtn)  closeBtn.style.display  = 'none';
        if (cancelBtn) cancelBtn.style.display = 'none';
    }

    if (shouldOpen) {
        new bootstrap.Modal(modalElement).show();
    }
})();
</script>
