(() => {
    const dataElement = document.getElementById('map-features');
    const mapElement = document.getElementById('location-map');
    if (!dataElement || !mapElement || typeof L === 'undefined') return;

    const features = JSON.parse(dataElement.textContent || '[]');
    const map = L.map(mapElement, { scrollWheelZoom: false }).setView([10.5192005, 122.8034563], 12);
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
        maxZoom: 19,
        attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap contributors</a>',
    }).addTo(map);

    const layer = L.featureGroup().addTo(map);
    const colors = {
        farms: '#26864a',
        fishery: '#2175b8',
        livestock: '#c07a2a',
        equipment: '#8e44ad',
    };
    const searchInput = document.getElementById('mapSearch');
    const layerSelect = document.getElementById('mapLayerSelect');
    const barangaySelect = document.getElementById('mapBarangaySelect');

    function matchesFilters(feature, filters) {
        const query = filters.q.toLowerCase();
        return (!filters.kind || feature.kind === filters.kind)
            && (!filters.barangay || feature.barangay === filters.barangay)
            && (!query || [feature.label, feature.owner, feature.barangay]
                .some((value) => String(value || '').toLowerCase().includes(query)));
    }

    function selectFeature(feature) {
        document.dispatchEvent(new CustomEvent('map:select', {
            detail: { id: String(feature.id) },
        }));
    }

    function render(filters) {
        layer.clearLayers();
        const matching = features.filter((feature) => matchesFilters(feature, filters));

        matching.forEach((feature) => {
            const featureLayer = L.featureGroup();
            const color = colors[feature.kind] || '#53665c';
            let hasGeometry = false;

            if (feature.boundary) {
                try {
                    L.geoJSON(feature.boundary, {
                        style: { color, weight: 2, fillColor: color, fillOpacity: 0.16 },
                        onEachFeature: (_geoFeature, boundaryLayer) => {
                            boundaryLayer.on('click', () => selectFeature(feature));
                        },
                    }).addTo(featureLayer);
                    hasGeometry = true;
                } catch (error) {
                    console.error(`Unable to render boundary for ${feature.kind} ${feature.id}.`, error);
                }
            }

            if (Number.isFinite(Number(feature.latitude))
                && Number.isFinite(Number(feature.longitude))
                && feature.latitude !== null
                && feature.longitude !== null) {
                const marker = L.circleMarker([Number(feature.latitude), Number(feature.longitude)], {
                    radius: 7,
                    color: '#fff',
                    weight: 2,
                    fillColor: color,
                    fillOpacity: 1,
                });
                marker.on('click', () => selectFeature(feature));
                const tooltip = document.createElement('span');
                tooltip.textContent = feature.label || '';
                marker.bindTooltip(tooltip);
                marker.addTo(featureLayer);
                hasGeometry = true;
            }

            if (hasGeometry) featureLayer.addTo(layer);
        });

        const bounds = layer.getBounds();
        if (bounds.isValid()) map.fitBounds(bounds, { padding: [24, 24], maxZoom: 15 });
    }

    function currentFilters() {
        return {
            q: searchInput.value.trim(),
            kind: layerSelect.value,
            barangay: barangaySelect.value,
        };
    }

    document.addEventListener('map:filters', (event) => render(event.detail));
    render(currentFilters());
    requestAnimationFrame(() => map.invalidateSize());

    if (window.ResizeObserver) {
        let pending = 0;
        new ResizeObserver(() => {
            cancelAnimationFrame(pending);
            pending = requestAnimationFrame(() => map.invalidateSize({ pan: false }));
        }).observe(map.getContainer());
    }
})();
