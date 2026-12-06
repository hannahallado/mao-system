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
$barangays = array_values(array_unique(array_filter(array_map(
    static fn (array $feature): string => trim((string) ($feature['barangay'] ?? '')),
    $mappedFeatures
))));
sort($barangays, SORT_NATURAL | SORT_FLAG_CASE);
?>

<div class="map-page-head no-print">
    <?= Ui::pageHead('GIS Map') ?>
</div>

<div class="map-layout">

    <!-- ── Left sidebar: location list ───────────────────────────────── -->
    <aside class="map-sidebar no-print">

        <!-- Selected location detail -->
        <div class="map-selected-detail" id="mapSelectedDetail" aria-hidden="true" inert>
            <div class="map-selected-detail-inner">
                <div class="map-selected-detail-head">
                    <span class="map-selected-detail-title">Selected location</span>
                    <button type="button" class="x-close-btn map-selected-close" id="mapSelectedClose" aria-label="Close location details">
                        <span class="bar"></span>
                        <span class="bar"></span>
                    </button>
                </div>
                <dl class="map-selected-body" id="mapSelectedBody">
                    <div class="map-selected-row"><dt id="mapSelKindLabel">Farm / parcel</dt><dd id="mapSelName">—</dd></div>
                    <div class="map-selected-row"><dt>Owner / operator</dt><dd id="mapSelOwner">—</dd></div>
                    <div class="map-selected-row"><dt>Barangay</dt><dd id="mapSelBarangay">—</dd></div>
                    <div class="map-selected-row" id="mapSelCategoryRow"><dt>Category</dt><dd id="mapSelCategory">—</dd></div>
                    <div class="map-selected-row" id="mapSelAreaRow"><dt>Area (ha)</dt><dd id="mapSelArea">—</dd></div>
                    <div class="map-selected-row" id="mapSelCommodityRow"><dt>Commodity</dt><dd id="mapSelCommodity">—</dd></div>
                    <div class="map-selected-row" id="mapSelStatusRow"><dt>Status</dt><dd id="mapSelStatus">—</dd></div>
                    <div class="map-selected-row" id="mapSelDescriptionRow"><dt>Additional details</dt><dd id="mapSelDescription">—</dd></div>
                    <div class="map-selected-row" id="mapSelCoordinatesRow"><dt>Coordinates</dt><dd id="mapSelCoordinates">—</dd></div>
                </dl>
            </div>
        </div>

        <!-- Count + list -->
        <div class="map-sidebar-head">
            <h2 class="map-sidebar-title">Locations</h2>
            <span class="map-sidebar-count" id="mapSidebarCount"
                  aria-label="<?= $totalMapped ?> visible location<?= $totalMapped !== 1 ? 's' : '' ?>"><?= $totalMapped ?></span>
        </div>
        <ul class="map-sidebar-list" id="mapSidebarList">
            <?php foreach ($mappedFeatures as $f): ?>
                <li class="map-sidebar-item" data-id="<?= e($f['id']) ?>" data-kind="<?= e($f['kind']) ?>"
                    data-name="<?= e($f['label']) ?>" data-owner="<?= e($f['owner']) ?>"
                    data-barangay="<?= e($f['barangay']) ?>" data-area="<?= e($f['area'] ?? '') ?>"
                    data-commodity="<?= e($f['commodity'] ?? '') ?>" data-status="<?= e($f['status'] ?? '') ?>"
                    data-category="<?= e($f['category'] ?? '') ?>" data-description="<?= e($f['description'] ?? '') ?>"
                    data-latitude="<?= e((string) $f['latitude']) ?>" data-longitude="<?= e((string) $f['longitude']) ?>">
                    <span class="map-sidebar-name"><?= e($f['label']) ?></span>
                    <span class="map-sidebar-meta">
                        <a class="map-sidebar-owner" href="<?= e($f['profileUrl']) ?>" onclick="event.stopPropagation()"><?= e($f['owner']) ?></a>
                        <span class="map-sidebar-meta-separator" aria-hidden="true">&middot;</span>
                        <span class="map-sidebar-barangay"><?= e($f['barangay']) ?></span>
                    </span>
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
        <header class="report-card-head">
            <h2 class="report-card-title">Agricultural Resource Map</h2>
        </header>

        <!-- Toolbar -->
        <div class="reports-filter-bar no-print">
            <label class="reports-filter-search">
                <span class="reports-filter-label">Search locations</span>
                <span class="reports-filter-search-control">
                    <i class="bi bi-search" aria-hidden="true"></i>
                    <input type="search" id="mapSearch" placeholder="Find resource or barangay" autocomplete="off" aria-label="Search locations">
                </span>
            </label>

            <label class="reports-filter-item">
                <span>Resource layer</span>
                <select class="form-select form-select-sm" id="mapLayerSelect">
                    <option value="">All Resource Layers</option>
                    <?php foreach ($kindLabels as $kind => $label): ?>
                        <?php if (($counts[$kind] ?? 0) > 0): ?>
                            <option value="<?= e($kind) ?>"><?= e($label) ?></option>
                        <?php endif; ?>
                    <?php endforeach; ?>
                </select>
            </label>

            <label class="reports-filter-item">
                <span>Barangay</span>
                <select class="form-select form-select-sm" id="mapBarangaySelect">
                    <option value="">All Barangays</option>
                    <?php foreach ($barangays as $barangay): ?>
                        <option value="<?= e($barangay) ?>"><?= e($barangay) ?></option>
                    <?php endforeach; ?>
                </select>
            </label>

            <button type="button" class="btn btn-sm btn-outline-danger reports-filter-clear" id="mapClearFilters">
                <i class="bi bi-x-lg" aria-hidden="true"></i> Clear filters
            </button>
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

    </div><!-- /map-panel -->
</div><!-- /map-layout -->

<script type="application/json" id="map-features"><?= json_encode($features, JSON_HEX_TAG | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_HEX_AMP | JSON_UNESCAPED_UNICODE | JSON_THROW_ON_ERROR) ?></script>
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js" integrity="sha256-20nQCchB9co0qIjJZRGuk2/Z9VM+kNiyxNV1lvTlZBo=" crossorigin=""></script>
<script src="<?= e(asset('js/map.js')) ?>" defer></script>

<script>
(function () {
    const selectedDetail = document.getElementById('mapSelectedDetail');
    const closeBtn  = document.getElementById('mapSelectedClose');
    const kindLabel = document.getElementById('mapSelKindLabel');
    const selName   = document.getElementById('mapSelName');
    const selOwner  = document.getElementById('mapSelOwner');
    const selBrgy   = document.getElementById('mapSelBarangay');
    const selCategory = document.getElementById('mapSelCategory');
    const selCategoryR = document.getElementById('mapSelCategoryRow');
    const selArea   = document.getElementById('mapSelArea');
    const selAreaR  = document.getElementById('mapSelAreaRow');
    const selComm   = document.getElementById('mapSelCommodity');
    const selCommR  = document.getElementById('mapSelCommodityRow');
    const selStat   = document.getElementById('mapSelStatus');
    const selStatR  = document.getElementById('mapSelStatusRow');
    const selDescription = document.getElementById('mapSelDescription');
    const selDescriptionR = document.getElementById('mapSelDescriptionRow');
    const selCoordinates = document.getElementById('mapSelCoordinates');
    const layerSelect = document.getElementById('mapLayerSelect');
    const barangaySelect = document.getElementById('mapBarangaySelect');
    const searchInput = document.getElementById('mapSearch');
    const clearFiltersButton = document.getElementById('mapClearFilters');

    function showDetail(item) {
        const kind = item.dataset.kind;
        kindLabel.textContent = kind === 'farms' ? 'Farm / parcel' : kind === 'fishery' ? 'Fishery asset' : kind === 'livestock' ? 'Livestock' : 'Equipment';
        selName.textContent   = item.dataset.name   || '—';
        selOwner.textContent  = item.dataset.owner  || '—';
        selBrgy.textContent   = item.dataset.barangay || '—';

        const category = item.dataset.category;
        selCategoryR.style.display = category ? '' : 'none';
        selCategory.textContent = category || '';

        const area = item.dataset.area;
        selAreaR.style.display = area ? '' : 'none';
        selArea.textContent = area || '';

        const comm = item.dataset.commodity;
        selCommR.style.display = comm ? '' : 'none';
        selComm.textContent = comm || '';

        const stat = item.dataset.status;
        selStatR.style.display = stat ? '' : 'none';
        selStat.textContent = stat || '';

        const description = item.dataset.description;
        selDescriptionR.style.display = description ? '' : 'none';
        selDescription.textContent = description || '';

        const latitude = Number(item.dataset.latitude);
        const longitude = Number(item.dataset.longitude);
        selCoordinates.textContent = Number.isFinite(latitude) && Number.isFinite(longitude)
            ? latitude.toFixed(5) + ', ' + longitude.toFixed(5)
            : '—';

        selectedDetail.removeAttribute('inert');
        selectedDetail.setAttribute('aria-hidden', 'false');
        selectedDetail.classList.add('is-open');
    }

    function clearDetail() {
        selectedDetail.classList.remove('is-open');
        selectedDetail.setAttribute('aria-hidden', 'true');
        selectedDetail.setAttribute('inert', '');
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

    function applyFilters() {
        const q = searchInput.value.trim().toLowerCase();
        const kind = layerSelect.value;
        const barangay = barangaySelect.value;
        let visible = 0;
        document.querySelectorAll('.map-sidebar-item').forEach(function (el) {
            const matches = (!kind || el.dataset.kind === kind)
                && (!barangay || el.dataset.barangay === barangay)
                && (!q || [el.dataset.name, el.dataset.owner, el.dataset.barangay]
                    .some(function (value) { return (value || '').toLowerCase().includes(q); }));
            el.style.display = matches ? '' : 'none';
            if (matches) visible++;
        });
        const countEl = document.getElementById('mapSidebarCount');
        if (countEl) {
            countEl.textContent = String(visible);
            countEl.setAttribute('aria-label', visible + ' visible location' + (visible !== 1 ? 's' : ''));
        }
        const activeItem = document.querySelector('.map-sidebar-item.is-active');
        if (activeItem && activeItem.style.display === 'none') clearDetail();
        document.dispatchEvent(new CustomEvent('map:filters', {
            detail: { q: q, kind: kind, barangay: barangay }
        }));
    }

    layerSelect.addEventListener('change', applyFilters);
    barangaySelect.addEventListener('change', applyFilters);

    // Search
    let searchTimer;
    searchInput.addEventListener('input', function () {
        clearTimeout(searchTimer);
        searchTimer = setTimeout(applyFilters, 200);
    });

    clearFiltersButton.addEventListener('click', function () {
        clearTimeout(searchTimer);
        searchInput.value = '';
        layerSelect.value = '';
        barangaySelect.value = '';
        applyFilters();
        clearDetail();
    });

    document.addEventListener('map:select', function (event) {
        const item = Array.from(document.querySelectorAll('.map-sidebar-item'))
            .find(function (el) { return el.dataset.id === event.detail.id; });
        if (!item || item.style.display === 'none') return;
        document.querySelectorAll('.map-sidebar-item').forEach(function (el) { el.classList.remove('is-active'); });
        item.classList.add('is-active');
        showDetail(item);
    });
})();
</script>
