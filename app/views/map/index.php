<?php
$kindLabels = ['farms' => 'Farms', 'fishery' => 'Fishery', 'livestock' => 'Livestock', 'equipment' => 'Equipment'];

// Count mapped features per kind
$counts = ['farms' => 0, 'fishery' => 0, 'livestock' => 0, 'equipment' => 0];
$mappedFeatures = [];
foreach ($features as $f) {
    $counts[$f['kind']] = ($counts[$f['kind']] ?? 0) + 1;
    if ($f['latitude'] !== null && $f['longitude'] !== null) {
        $mappedFeatures[] = $f;
    }
}
$totalMapped = count($mappedFeatures);
?>

<div class="map-layout">

    <!-- ── Left sidebar: location list ───────────────────────────────── -->
    <aside class="map-sidebar no-print">

        <!-- Selected location detail -->
        <div class="map-selected-detail" id="mapSelectedDetail">
            <div class="map-selected-detail-head">
                <span class="map-selected-detail-title">Selected location</span>
                <button type="button" class="map-selected-close" id="mapSelectedClose" aria-label="Clear selection">×</button>
            </div>
            <dl class="map-selected-body" id="mapSelectedBody">
                <div class="map-selected-row"><dt id="mapSelKindLabel">Farm / parcel</dt><dd id="mapSelName">—</dd></div>
                <div class="map-selected-row"><dt>Owner / operator</dt><dd id="mapSelOwner">—</dd></div>
                <div class="map-selected-row"><dt>Barangay</dt><dd id="mapSelBarangay">—</dd></div>
                <div class="map-selected-row" id="mapSelAreaRow"><dt>Area (ha)</dt><dd id="mapSelArea">—</dd></div>
                <div class="map-selected-row" id="mapSelCommodityRow"><dt>Commodity</dt><dd id="mapSelCommodity">—</dd></div>
                <div class="map-selected-row" id="mapSelStatusRow"><dt>Status</dt><dd id="mapSelStatus">—</dd></div>
            </dl>
        </div>

        <!-- Count + list -->
        <div class="map-sidebar-head">
            <span class="map-sidebar-count" id="mapSidebarCount"><?= $totalMapped ?> location<?= $totalMapped !== 1 ? 's' : '' ?></span>
        </div>
        <ul class="map-sidebar-list" id="mapSidebarList">
            <?php foreach ($mappedFeatures as $f): ?>
                <li class="map-sidebar-item" data-id="<?= e($f['id']) ?>" data-kind="<?= e($f['kind']) ?>"
                    data-name="<?= e($f['label']) ?>" data-owner="<?= e($f['owner']) ?>"
                    data-barangay="<?= e($f['barangay']) ?>" data-area="<?= e($f['area'] ?? '') ?>"
                    data-commodity="<?= e($f['commodity'] ?? '') ?>" data-status="<?= e($f['status'] ?? '') ?>"
                    data-category="<?= e($f['category'] ?? '') ?>">
                    <span class="map-sidebar-name"><?= e($f['label']) ?></span>
                    <a class="map-sidebar-owner" href="<?= e($f['profileUrl']) ?>" onclick="event.stopPropagation()"><?= e($f['owner']) ?></a>
                </li>
            <?php endforeach; ?>
            <?php if (!$mappedFeatures): ?>
                <li class="map-sidebar-empty">No georeferenced records yet.</li>
            <?php endif; ?>
        </ul>
    </aside>

    <!-- ── Right panel: toolbar + map ───────────────────────────────── -->
    <div class="map-panel">

        <!-- Panel header -->
        <div class="map-panel-header">
            <div class="map-panel-title-group">
                <h1 class="map-panel-title">Agricultural resource map</h1>
                <p class="map-panel-subtitle">Municipal coverage &middot; illustrative geography</p>
            </div>
            <button type="button" class="btn btn-outline-secondary btn-sm" id="mapResetView">Reset view</button>
        </div>

        <!-- Toolbar -->
        <div class="map-toolbar no-print">
            <label class="map-toolbar-item">
                <span>Resource layer</span>
                <select class="form-select form-select-sm" id="mapLayerSelect">
                    <option value="">All layers</option>
                    <?php foreach ($kindLabels as $kind => $label): ?>
                        <?php if (($counts[$kind] ?? 0) > 0): ?>
                            <option value="<?= e($kind) ?>"><?= e($label) ?></option>
                        <?php endif; ?>
                    <?php endforeach; ?>
                </select>
            </label>

            <label class="map-toolbar-item map-toolbar-search">
                <span>Search locations</span>
                <div class="map-search-wrap">
                    <input type="search" id="mapSearch" class="form-control form-control-sm"
                           placeholder="Find resource or barangay" autocomplete="off">
                </div>
            </label>
        </div>

        <!-- Map canvas -->
        <div class="map-canvas-wrap">
            <div id="location-map" class="location-map"
                 role="application" aria-label="Interactive map of agricultural resource locations"></div>
            <?php if (!$mappedFeatures): ?>
                <div class="map-empty-overlay">
                    <i class="bi bi-geo-alt" aria-hidden="true"></i>
                    <strong>No georeferenced locations</strong>
                    <span>Add latitude and longitude to farm or fishery records to show them here.</span>
                </div>
            <?php endif; ?>
        </div>

        <!-- Legend -->
        <div class="map-legend no-print">
            <span class="map-legend-item" data-kind="farms">
                <span class="map-legend-dot" style="background:#26864a;"></span> Farms
            </span>
            <span class="map-legend-item" data-kind="fishery">
                <span class="map-legend-dot" style="background:#2175b8;"></span> Fishery
            </span>
            <span class="map-legend-item" data-kind="livestock">
                <span class="map-legend-dot" style="background:#c07a2a;"></span> Livestock
            </span>
            <span class="map-legend-item" data-kind="equipment">
                <span class="map-legend-dot" style="background:#8e44ad;"></span> Equipment
            </span>
        </div>

        <div class="map-attribution-note">
            Schematic map only &middot; marker positions are simulated, not GPS coordinates. ·
            Map tiles © <a href="https://www.openstreetmap.org/copyright" target="_blank" rel="noopener noreferrer">OpenStreetMap contributors</a>
        </div>
    </div><!-- /map-panel -->
</div><!-- /map-layout -->

<script type="application/json" id="map-features"><?= json_encode($features, JSON_HEX_TAG | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_HEX_AMP | JSON_UNESCAPED_UNICODE | JSON_THROW_ON_ERROR) ?></script>
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js" integrity="sha256-20nQCchB9co0qIjJZRGuk2/Z9VM+kNiyxNV1lvTlZBo=" crossorigin=""></script>
<script src="<?= e(asset('js/map.js')) ?>" defer></script>

<script>
(function () {
    const body      = document.getElementById('mapSelectedBody');
    const closeBtn  = document.getElementById('mapSelectedClose');
    const kindLabel = document.getElementById('mapSelKindLabel');
    const selName   = document.getElementById('mapSelName');
    const selOwner  = document.getElementById('mapSelOwner');
    const selBrgy   = document.getElementById('mapSelBarangay');
    const selArea   = document.getElementById('mapSelArea');
    const selAreaR  = document.getElementById('mapSelAreaRow');
    const selComm   = document.getElementById('mapSelCommodity');
    const selCommR  = document.getElementById('mapSelCommodityRow');
    const selStat   = document.getElementById('mapSelStatus');
    const selStatR  = document.getElementById('mapSelStatusRow');

    function showDetail(item) {
        const kind = item.dataset.kind;
        kindLabel.textContent = kind === 'farms' ? 'Farm / parcel' : kind === 'fishery' ? 'Fishery asset' : kind === 'livestock' ? 'Livestock' : 'Equipment';
        selName.textContent   = item.dataset.name   || '—';
        selOwner.textContent  = item.dataset.owner  || '—';
        selBrgy.textContent   = item.dataset.barangay || '—';

        const area = item.dataset.area;
        selAreaR.style.display = area ? '' : 'none';
        selArea.textContent = area || '';

        const comm = item.dataset.commodity;
        selCommR.style.display = comm ? '' : 'none';
        selComm.textContent = comm || '';

        const stat = item.dataset.status;
        selStatR.style.display = stat ? '' : 'none';
        selStat.textContent = stat || '';

        body.classList.add('is-visible');
    }

    function clearDetail() {
        body.classList.remove('is-visible');
        document.querySelectorAll('.map-sidebar-item').forEach(function (el) { el.classList.remove('is-active'); });
        document.dispatchEvent(new CustomEvent('map:deselect'));
    }

    closeBtn?.addEventListener('click', clearDetail);

    // Sidebar item click
    document.getElementById('mapSidebarList')?.addEventListener('click', function (e) {
        const item = e.target.closest('.map-sidebar-item');
        if (!item) return;
        document.querySelectorAll('.map-sidebar-item').forEach(function (el) { el.classList.remove('is-active'); });
        item.classList.add('is-active');
        showDetail(item);
        document.dispatchEvent(new CustomEvent('map:select', { detail: { id: item.dataset.id } }));
    });

    // Layer select
    document.getElementById('mapLayerSelect')?.addEventListener('change', function () {
        const kind = this.value;
        document.dispatchEvent(new CustomEvent('map:layer', { detail: { kind: kind } }));
        document.querySelectorAll('.map-sidebar-item').forEach(function (el) {
            el.style.display = (!kind || el.dataset.kind === kind) ? '' : 'none';
        });
        const visible = document.querySelectorAll('.map-sidebar-item:not([style*="none"])').length;
        const countEl = document.getElementById('mapSidebarCount');
        if (countEl) countEl.textContent = visible + ' location' + (visible !== 1 ? 's' : '');
    });

    // Search
    let searchTimer;
    document.getElementById('mapSearch')?.addEventListener('input', function () {
        clearTimeout(searchTimer);
        const q = this.value.trim().toLowerCase();
        searchTimer = setTimeout(function () {
            document.dispatchEvent(new CustomEvent('map:search', { detail: { q: q } }));
            let visible = 0;
            document.querySelectorAll('.map-sidebar-item').forEach(function (el) {
                const match = !q || el.textContent.toLowerCase().includes(q);
                el.style.display = match ? '' : 'none';
                if (match) visible++;
            });
            const countEl = document.getElementById('mapSidebarCount');
            if (countEl) countEl.textContent = visible + ' location' + (visible !== 1 ? 's' : '');
        }, 250);
    });

    // Reset view
    document.getElementById('mapResetView')?.addEventListener('click', function () {
        document.dispatchEvent(new CustomEvent('map:reset'));
        const sel  = document.getElementById('mapLayerSelect');
        const srch = document.getElementById('mapSearch');
        if (sel)  sel.value  = '';
        if (srch) srch.value = '';
        document.querySelectorAll('.map-sidebar-item').forEach(function (el) { el.style.display = ''; });
        const total  = document.querySelectorAll('.map-sidebar-item').length;
        const countEl = document.getElementById('mapSidebarCount');
        if (countEl) countEl.textContent = total + ' location' + (total !== 1 ? 's' : '');
        clearDetail();
    });
})();
</script>
