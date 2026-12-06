

(function () {
    'use strict';

    function init() {
        const program = document.getElementById('f_program_id');
        const ben = document.getElementById('f_program_beneficiary_id');
        const type = document.getElementById('f_assistance_type_id');
        const unit = document.getElementById('f_unit');
        if (!type || !unit || type.dataset.formInit) { return; }
        type.dataset.formInit = '1';
        const initialBeneficiary = ben?.dataset.selected || ben?.value || '';


        const dataEl = document.getElementById('assistance_types_data');
        if (dataEl) {
            try { window.__assistanceTypes = JSON.parse(dataEl.textContent); } catch (e) {}
        }


        let auto = !unit.value;
        type.addEventListener('change', () => {
            const u = (window.__assistanceTypes || {})[type.value];
            if (u !== undefined && (auto || !unit.value)) {
                unit.value = u || '';
                auto = true;
            }
        });
        unit.addEventListener('change', () => { auto = false; });


        if (!program || !ben || program.dataset.formInit) { return; }
        program.dataset.formInit = '1';
        let restoringAfterReset = false;

        async function loadBeneficiaries() {
            ben.replaceChildren(new Option('', ''));
            if (!program.value) { return; }
            try {
                const res = await fetch(ben.dataset.optionsUrl.replace('__ID__', encodeURIComponent(program.value)), { headers: { 'X-Requested-With': 'XMLHttpRequest' } });
                const list = await res.json();
                ben.replaceChildren(new Option('', ''));
                list.forEach((o) => ben.add(new Option(o.label + (o.meta ? ' - ' + o.meta : ''), o.id)));
                if (ben.dataset.selected) { ben.value = ben.dataset.selected; ben.dataset.selected = ''; }
            } catch (e) {
                ben.replaceChildren(new Option('Could not load beneficiaries', ''));
            }
            ben.dispatchEvent(new Event('change', { bubbles: true }));
        }
        program.addEventListener('change', () => {
            ben.dataset.selected = restoringAfterReset ? initialBeneficiary : '';
            restoringAfterReset = false;
            loadBeneficiaries();
        });

        type.form?.addEventListener('reset', () => {
            window.setTimeout(() => {
                restoringAfterReset = true;
                program.dispatchEvent(new Event('change', { bubbles: true }));
                type.dispatchEvent(new Event('change', { bubbles: true }));
            }, 0);
        });
    }

    window.initAssistanceForm = init;

    window.listModalAfterLoad = (modal) => {
        if (modal && (modal.id === "editModal" || modal.id === "createModal")) init();
    };

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', init);
    } else {
        init();
    }
})();
