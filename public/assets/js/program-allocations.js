// Assistance-items builder for the Program form (create page and Edit modal).
// The form markup ships the data as JSON in <script type="application/json">
// tags (see programs/_form.php); this wires the Add / Remove buttons.
(function () {
  function showAlert(message) {
    const modal = document.createElement("div");
    modal.className = "modal fade";
    modal.setAttribute("role", "dialog");
    modal.setAttribute("tabindex", "-1");
    modal.innerHTML = `
      <div class="modal-dialog modal-dialog-centered" role="document">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title">Message</h5>
            <button type="button" class="x-close-btn" data-bs-dismiss="modal" aria-label="Close"><span class="bar"></span><span class="bar"></span></button>
          </div>
          <div class="modal-body">${escapeHtml(message)}</div>
          <div class="modal-footer">
            <button type="button" class="btn btn-primary" data-bs-dismiss="modal">OK</button>
          </div>
        </div>
      </div>`;
    document.body.appendChild(modal);
    const bsModal = new bootstrap.Modal(modal);
    modal.addEventListener("hidden.bs.modal", () => document.body.removeChild(modal));
    bsModal.show();
  }

  function parseJson(id) {
    const el = document.getElementById(id);
    if (!el) return null;
    try {
      return JSON.parse(el.textContent);
    } catch (e) {
      return null;
    }
  }

  function init() {
    const container = document.getElementById("assistance_items_container");
    const typeSelect = document.getElementById("assistance_type_select");
    const qtyInput = document.getElementById("assistance_qty");
    const valueInput = document.getElementById("assistance_unit_value");
    const addBtn = document.getElementById("add_assistance_btn");
    if (!container || container.dataset.allocInit) return;
    container.dataset.allocInit = "1";
    if (!typeSelect || !qtyInput || !valueInput || !addBtn) return;

    const addedItems = [];

    // Seed from stored allocations (edit) or nothing (create)
    const existing = parseJson("program_allocations_data") || {};
    const types = parseJson("program_assistance_types") || {};
    Object.keys(existing).forEach((unit) => {
      const alloc = existing[unit] || {};
      const type = Object.values(types).find((t) => t && t.unit === unit);
      if (type) {
        addedItems.push({
          typeId: null,
          typeName: type.name,
          unit: unit,
          quantity: parseFloat(alloc.amount) || 0,
          unitValue: alloc.unit_value !== null && alloc.unit_value !== undefined ? parseFloat(alloc.unit_value) : null,
        });
      }
    });
    const initialItems = addedItems.map((item) => ({ ...item }));
    const form = container.closest("form");

    function renderTable() {
      if (addedItems.length === 0) {
        container.innerHTML = '<p class="text-muted small">No items added yet</p>';
        return;
      }
      let html =
        '<div class="table-responsive"><table class="table table-sm table-bordered">' +
        '<thead><tr><th>Assistance Item</th><th class="text-end">Quantity</th><th class="text-end">Value per Unit</th><th class="text-end">Total Value</th><th></th></tr></thead><tbody>';
      addedItems.forEach((item, idx) => {
        const totalValue = (item.quantity || 0) * (item.unitValue || 0);
        html += `
          <tr>
            <td><strong>${escapeHtml(item.typeName || "")}</strong> <span class="text-muted">(${escapeHtml(item.unit || "")})</span></td>
            <td class="text-end">${item.quantity}</td>
            <td class="text-end">${item.unitValue !== null && item.unitValue !== undefined ? item.unitValue.toFixed(2) : "—"}</td>
            <td class="text-end"><strong>${totalValue.toLocaleString("en-US", { minimumFractionDigits: 2, maximumFractionDigits: 2 })}</strong></td>
            <td class="text-end">
              <button type="button" class="btn btn-sm btn-outline-danger" data-remove-item="${idx}">Remove</button>
              <input type="hidden" name="assistance_allocations[${idx}][type_name]" value="${escapeHtml(item.typeName || "")}">
              <input type="hidden" name="assistance_allocations[${idx}][unit]" value="${escapeHtml(item.unit || "")}">
              <input type="hidden" name="assistance_allocations[${idx}][quantity]" value="${item.quantity}">
              <input type="hidden" name="assistance_allocations[${idx}][unit_value]" value="${item.unitValue || ""}">
            </td>
          </tr>`;
      });
      container.innerHTML = html + "</tbody></table></div>";
    }

    form?.addEventListener("reset", () => {
      window.setTimeout(() => {
        addedItems.splice(0, addedItems.length, ...initialItems.map((item) => ({ ...item })));
        renderTable();
      }, 0);
    });

    container.addEventListener("click", (e) => {
      const btn = e.target.closest("[data-remove-item]");
      if (!btn) return;
      const idx = parseInt(btn.dataset.removeItem, 10);
      confirm("Remove this assistance item from the allocation?", () => {
        addedItems.splice(idx, 1);
        renderTable();
      });
    });

    addBtn.addEventListener("click", () => {
      const typeId = typeSelect.value;
      const typeName = typeSelect.options[typeSelect.selectedIndex].text;
      const unit = typeSelect.options[typeSelect.selectedIndex].getAttribute("data-unit");
      const qty = parseFloat(qtyInput.value);
      const value = valueInput.value !== "" ? parseFloat(valueInput.value) : null;

      if (!typeId) return showAlert("Please select an assistance item");
      if (!qty || qty <= 0) return showAlert("Please enter a valid quantity");
      if (addedItems.find((item) => item.unit === unit && item.typeName === typeName)) {
        return showAlert("This item is already added");
      }

      addedItems.push({ typeId, typeName, unit, quantity: qty, unitValue: value });
      renderTable();
      typeSelect.value = "";
      qtyInput.value = "";
      valueInput.value = "";
      typeSelect.focus();
    });

    renderTable();
  }

  window.initProgramAllocationForm = init;

  // Called by list-modals.js after an Edit modal body (with this form) is injected.
  // Also handles the Create modal which is server-rendered but may need re-init
  // if it was hidden and re-shown.
  window.listModalAfterLoad = (modal) => {
    if (modal && (modal.id === "editModal" || modal.id === "createModal")) init();
  };

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init);
  } else {
    init();
  }
})();
