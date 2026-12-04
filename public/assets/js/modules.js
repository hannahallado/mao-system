// Tabbed record modules (Resources, Monitoring): Add / View / Edit / Delete modals.
// Record data for the current page comes from <script id="moduleRecords">, so
// View and Edit open instantly without another request.
(function () {
  const dataEl = document.getElementById("moduleRecords");
  const formEl = document.getElementById("recordFormModal");
  if (!dataEl || !formEl || !window.bootstrap) return;

  const records = JSON.parse(dataEl.textContent || "{}");
  const viewEl = document.getElementById("recordViewModal");
  const deleteEl = document.getElementById("recordDeleteModal");
  const modal = (el) => bootstrap.Modal.getOrCreateInstance(el);

  const form = formEl.querySelector("form");
  const title = formEl.querySelector(".modal-title");
  const submit = form.querySelector('[data-role="submit"]');
  const singular = formEl.dataset.singular;
  let clearValues = null;

  // Defaults rendered by the server for "Add" (and the failed-save values)
  const initial = new Map();
  form.querySelectorAll("input[name], select[name], textarea[name]").forEach((el) => {
    if (el.name === "_csrf") return;
    initial.set(el, el.multiple ? [...el.selectedOptions].map((o) => o.value) : el.value);
  });

  function clearErrors() {
    form.querySelectorAll(".is-invalid").forEach((el) => el.classList.remove("is-invalid"));
    form.querySelectorAll(".invalid-feedback.d-block").forEach((el) => el.remove());
  }

  function setValues(values) {
    form.querySelectorAll("input[name], select[name], textarea[name]").forEach((el) => {
      if (el.name === "_csrf") return;
      const key = el.name.replace(/\[\]$/, "");
      const v = values ? values[key] : initial.get(el);
      if (el.multiple) {
        const list = (Array.isArray(v) ? v : []).map(String);
        [...el.options].forEach((o) => (o.selected = list.includes(o.value)));
      } else {
        el.value = v === null || v === undefined ? "" : String(v);
      }
    });
    updateYield();
  }

  function openAdd() {
    clearErrors();
    clearValues = null;
    setValues(null);
    form.action = formEl.dataset.storeUrl;
    title.textContent = "Add " + singular;
    submit.textContent = "Save";
    modal(formEl).show();
  }

  function openEdit(id) {
    const rec = records[id];
    if (!rec) return;
    clearErrors();
    clearValues = rec.values;
    setValues(rec.values);
    form.action = formEl.dataset.updateBase + id;
    title.textContent = "Edit " + singular;
    submit.textContent = "Save changes";
    modal(formEl).show();
  }

  function openView(id) {
    const rec = records[id];
    if (!rec || !viewEl) return;
    viewEl.querySelector('[data-role="title"]').textContent = rec.name;
    const body = viewEl.querySelector('[data-role="body"]');
    body.replaceChildren();
    let detailList = null;
    rec.view.forEach(([label, value, iconName]) => {
      if (label === "__section") {
        const section = document.createElement("section");
        section.className = "view-detail-section";
        section.dataset.sectionTitle = value;
        const heading = document.createElement("h6");
        heading.className = "view-detail-section-title";
        const title = document.createElement("span");
        title.className = "card-title-icon";
        const icon = document.createElement("i");
        icon.className = "bi bi-" + (iconName || "card-text");
        icon.setAttribute("aria-hidden", "true");
        const text = document.createElement("span");
        text.textContent = value;
        title.append(icon, text);
        heading.append(title);
        detailList = document.createElement("dl");
        detailList.className = "detail-list";
        section.append(heading, detailList);
        body.append(section);
        return;
      }
      if (!detailList) {
        const section = document.createElement("section");
        section.className = "view-detail-section";
        detailList = document.createElement("dl");
        detailList.className = "detail-list";
        section.append(detailList);
        body.append(section);
      }
      const row = document.createElement("div");
      const dt = document.createElement("dt");
      const dd = document.createElement("dd");
      dt.textContent = label;
      dd.textContent = value === "" || value === null ? "—" : value;
      row.append(dt, dd);
      detailList.append(row);
    });
    if (body.classList.contains("view-detail-sections-fishery")) {
      const left = document.createElement("div");
      const right = document.createElement("div");
      left.className = "view-detail-column";
      right.className = "view-detail-column";
      const leftSectionTitles = new Set(["Asset details", "Specifications"]);
      [...body.children].forEach((section) => {
        (leftSectionTitles.has(section.dataset.sectionTitle) ? left : right).append(section);
      });
      body.replaceChildren(left, right);
    }
    modal(viewEl).show();
  }

  function openDelete(id) {
    const rec = records[id];
    if (!rec || !deleteEl) return;
    deleteEl.querySelector('[data-role="name"]').textContent = rec.name;
    deleteEl.querySelector('[data-role="form"]').action = deleteEl.dataset.deleteBase + id + "/delete";
    modal(deleteEl).show();
  }

  document.addEventListener("click", (e) => {
    const btn = e.target.closest("[data-module-action]");
    if (!btn) return;
    const { moduleAction, id } = btn.dataset;
    if (moduleAction === "add") openAdd();
    else if (moduleAction === "view") openView(id);
    else if (moduleAction === "edit") openEdit(id);
    else if (moduleAction === "delete") openDelete(id);
  });

  // Production: live yield preview (volume / area harvested)
  const yieldBox = form.querySelector("[data-yield-preview]");
  function updateYield() {
    if (!yieldBox) return;
    const vol = parseFloat(form.querySelector('[name="volume"]')?.value);
    const area = parseFloat(form.querySelector('[name="area_harvested_ha"]')?.value);
    const unitSel = form.querySelector('[name="unit"]');
    const unit = unitSel && unitSel.value ? unitSel.value : "units";
    const ok = vol > 0 && area > 0;
    yieldBox.hidden = !ok;
    if (ok) {
      yieldBox.querySelector("[data-yield-value]").textContent =
        (vol / area).toLocaleString(undefined, { maximumFractionDigits: 2 }) + " " + unit + " per ha";
    }
  }
  form.addEventListener("input", updateYield);
  form.addEventListener("change", updateYield);
  form.querySelector('[data-role="clear"]')?.addEventListener("click", () => {
    clearErrors();
    setValues(clearValues);
  });

  // Disable Save while submitting (prevents double entries)
  form.addEventListener("submit", () => {
    submit.disabled = true;
  });

  // Reopen after a failed save: server rendered the values + errors already
  if (formEl.dataset.openOnLoad) {
    const editingId = formEl.dataset.editingId;
    title.textContent = (editingId ? "Edit " : "Add ") + singular;
    updateYield();
    modal(formEl).show();
    const params = new URLSearchParams(location.search);
    params.delete("form");
    params.delete("id");
    params.delete("profile_id");
    history.replaceState(null, "", location.pathname + "?" + params.toString() + location.hash);
  }
})();
