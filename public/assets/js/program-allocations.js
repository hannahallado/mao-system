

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

  function parseJson(root, id) {
    const el = root.querySelector(`#${id}`);
    if (!el) throw new Error(`Missing allocation data element: ${id}`);
    return JSON.parse(el.textContent);
  }

  function init(root = document) {
    const container = root.querySelector("#assistance_items_container");
    if (!container || container.dataset.allocInit) return;
    const form = container.closest("form");
    const typeSelect = form?.querySelector("#assistance_type_select");
    const qtyInput = form?.querySelector("#assistance_qty");
    const valueInput = form?.querySelector("#assistance_unit_value");
    const addBtn = form?.querySelector("#add_assistance_btn");
    if (!typeSelect || !qtyInput || !valueInput || !addBtn) return;

    const addedItems = [];


    let existing;
    try {
      existing = parseJson(form, "program_allocations_data");
      if (!existing || typeof existing !== "object" || Array.isArray(existing)) {
        throw new Error("Allocation data must be a JSON object.");
      }
    } catch (error) {
      console.error("Could not initialize program allocation data.", error);
      form.addEventListener("submit", (event) => {
        event.preventDefault();
        event.stopImmediatePropagation();
      }, true);
      form.querySelectorAll('button[type="submit"], input[type="submit"]').forEach((button) => {
        button.disabled = true;
      });
      showAlert("Allocation details could not be loaded. Reopen this form before saving.");
      return;
    }

    container.dataset.allocInit = "1";
    Object.keys(existing).forEach((unit) => {
      const alloc = existing[unit] || {};
      const type = [...typeSelect.options].find((option) => option.value && option.dataset.unit === unit);
      if (type) {
        addedItems.push({
          typeId: null,
          typeName: type.dataset.name,
          unit: unit,
          quantity: parseFloat(alloc.amount) || 0,
          unitValue: alloc.unit_value !== null && alloc.unit_value !== undefined ? parseFloat(alloc.unit_value) : null,
        });
      }
    });
    const initialItems = addedItems.map((item) => ({ ...item }));
    function renderTable() {
      if (addedItems.length === 0) {
        container.innerHTML = '<p class="text-muted small">No items added yet</p>';
        form?.dispatchEvent(new Event("input", { bubbles: true }));
        return;
      }
      let html =
        '<div class="table-wrap"><div class="table-scroll"><table class="table table-hover program-assistance-items-table">' +
        '<thead><tr><th class="text-center">Assistance Item</th><th class="text-center">Quantity</th><th class="text-center">Value per Unit</th><th class="text-center">Total Value</th><th class="table-actions text-center">Action</th></tr></thead><tbody>';
      addedItems.forEach((item, idx) => {
        const totalValue = (item.quantity || 0) * (item.unitValue || 0);
        html += `
          <tr>
            <td><strong>${escapeHtml(item.typeName || "")}</strong> <span class="text-muted">(${escapeHtml(item.unit || "")})</span></td>
            <td class="text-end">${item.quantity}</td>
            <td class="text-end">${item.unitValue !== null && item.unitValue !== undefined ? item.unitValue.toFixed(2) : "—"}</td>
            <td class="text-end"><strong>${totalValue.toLocaleString("en-US", { minimumFractionDigits: 2, maximumFractionDigits: 2 })}</strong></td>
            <td class="table-actions">
              <div class="row-actions"><button type="button" class="btn-icon-action is-danger" aria-label="Remove assistance item" data-remove-item="${idx}">
                <i class="bi bi-trash3" aria-hidden="true"></i><span class="btn-label">Remove</span>
              </button></div>
              <input type="hidden" name="assistance_allocations[${idx}][type_name]" value="${escapeHtml(item.typeName || "")}">
              <input type="hidden" name="assistance_allocations[${idx}][unit]" value="${escapeHtml(item.unit || "")}">
              <input type="hidden" name="assistance_allocations[${idx}][quantity]" value="${item.quantity}">
              <input type="hidden" name="assistance_allocations[${idx}][unit_value]" value="${item.unitValue !== null && item.unitValue !== undefined ? item.unitValue : ""}">
            </td>
          </tr>`;
      });
      container.innerHTML = html + "</tbody></table></div></div>";
      form?.dispatchEvent(new Event("input", { bubbles: true }));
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
      const selectedType = typeSelect.options[typeSelect.selectedIndex];
      const typeName = selectedType.dataset.name;
      const unit = selectedType.dataset.unit;
      const qty = parseFloat(qtyInput.value);
      const value = valueInput.value !== "" ? parseFloat(valueInput.value) : null;

      if (!typeId) return showAlert("Please select an assistance item");
      if (!Number.isFinite(qty) || qty <= 0) return showAlert("Please enter a valid quantity");
      if (value !== null && (!Number.isFinite(value) || value < 0)) return showAlert("Please enter a valid value per unit");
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

  const previousAfterLoad = window.listModalAfterLoad;
  window.listModalAfterLoad = (modal) => {
    if (previousAfterLoad) previousAfterLoad(modal);
    if (modal && (modal.id === "editModal" || modal.id === "createModal")) init(modal);
  };

  document.addEventListener("shown.bs.modal", (event) => {
    if (event.target.matches("#createModal, #editModal")) init(event.target);
  });

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init);
  } else {
    init();
  }
})();
