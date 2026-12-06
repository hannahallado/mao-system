

(function () {
  const dataEl = document.getElementById("moduleRecords");
  const formEl = document.getElementById("recordFormModal");
  if (!dataEl || !formEl || !window.bootstrap) return;

  let records = JSON.parse(dataEl.textContent || "{}");
  document.addEventListener("filterresultsupdated", (event) => {
    if (event.detail.moduleRecords) records = event.detail.moduleRecords;
  });
  const viewEl = document.getElementById("recordViewModal");
  const deleteEl = document.getElementById("recordDeleteModal");
  const modal = (el) => bootstrap.Modal.getOrCreateInstance(el);

  const form = formEl.querySelector("form");
  const title = formEl.querySelector(".modal-title");
  const submit = form.querySelector('[data-role="submit"]');
  const singular = formEl.dataset.singular;
  let clearValues = null;


  const initial = new Map();
  form.querySelectorAll("input[name], select[name], textarea[name]").forEach((el) => {
    if (el.name === "_csrf") return;
    initial.set(el, el.multiple ? [...el.selectedOptions].map((o) => o.value) : el.value);
  });

  function filterProfileOptions(container) {
    const search = container.querySelector("[data-profile-search]");
    const select = container.querySelector("[data-profile-searchable]");
    const empty = container.querySelector("[data-profile-search-empty]");
    if (!search || !select || !empty) return;
    const query = search.value.trim().toLowerCase();
    const selectedOption = select.selectedOptions[0];
    if (select.value !== "" && selectedOption.textContent.toLowerCase() !== query) select.value = "";

    let matchCount = 0;
    [...select.options].forEach((option) => {
      const matches = query === "" || (option.value !== "" && option.textContent.toLowerCase().includes(query));
      option.hidden = !matches;
      if (matches && option.value !== "") matchCount++;
    });
    select.size = 6;
    if (query !== "" && select.value === "") select.selectedIndex = -1;
    select.hidden = query === "" || matchCount === 0;
    empty.hidden = query === "" || matchCount > 0;
    search.setAttribute("aria-expanded", String(!select.hidden));
  }

  function resetProfileSearch(container) {
    const search = container.querySelector("[data-profile-search]");
    const select = container.querySelector("[data-profile-searchable]");
    const empty = container.querySelector("[data-profile-search-empty]");
    if (!search || !select || !empty) return;
    search.value = select.selectedOptions[0]?.textContent || "";
    select.hidden = true;
    select.size = 6;
    empty.hidden = true;
    search.setAttribute("aria-expanded", "false");
    [...select.options].forEach((option) => { option.hidden = false; });
  }

  form.querySelectorAll(".profile-searchable-select").forEach(resetProfileSearch);

  function updateBulkRemoveState(field) {
    const checkboxes = [...field.querySelectorAll("[data-member-bulk-remove]")];
    const checkedCount = checkboxes.filter((checkbox) => checkbox.checked).length;
    const visibleCheckboxes = checkboxes.filter((checkbox) => !checkbox.closest("tr").hidden);
    const visibleCheckedCount = visibleCheckboxes.filter((checkbox) => checkbox.checked).length;
    const selectAll = field.querySelector("[data-members-select-all]");
    const removeButton = field.querySelector("[data-members-remove-selected]");

    if (selectAll) {
      selectAll.checked = visibleCheckboxes.length > 0 && visibleCheckedCount === visibleCheckboxes.length;
      selectAll.indeterminate = visibleCheckedCount > 0 && visibleCheckedCount < visibleCheckboxes.length;
      selectAll.disabled = visibleCheckboxes.length === 0;
    }
    if (removeButton) removeButton.disabled = checkedCount === 0;
  }

  function renderMembersEditor(select) {
    const field = select.closest("[data-members-editor]");
    const list = field.querySelector("[data-members-list]");
    const addList = field.querySelector("[data-members-add-list]");
    const search = field.querySelector("[data-members-search]");
    const addButton = field.querySelector("[data-members-add]");
    const bulk = field.hasAttribute("data-members-bulk");
    const singular = field.dataset.membersSingular;
    const plural = field.dataset.membersPlural;
    const selected = [...select.options].filter((option) => option.selected);
    const available = [...select.options].filter((option) => !option.selected);
    const selectedSearch = field.querySelector("[data-members-selected-search]");
    const selectedQuery = selectedSearch ? selectedSearch.value.trim().toLowerCase() : "";
    const checkedForRemoval = new Set(
      [...field.querySelectorAll("[data-member-bulk-remove]:checked")].map((checkbox) => checkbox.dataset.memberBulkRemove),
    );

    list.replaceChildren();
    if (selected.length === 0) {
      const row = document.createElement("tr");
      const cell = document.createElement("td");
      cell.colSpan = bulk ? 3 : 2;
      cell.className = "text-muted";
      cell.textContent = `No ${plural} added yet.`;
      row.append(cell);
      list.append(row);
    } else {
      const matches = selected.filter((option) => option.textContent.toLowerCase().includes(selectedQuery));
      if (matches.length === 0) {
        const row = document.createElement("tr");
        const cell = document.createElement("td");
        cell.colSpan = bulk ? 3 : 2;
        cell.className = "text-muted";
        cell.textContent = `No matching ${plural}.`;
        row.append(cell);
        list.append(row);
      }
      selected.forEach((option) => {
        const row = document.createElement("tr");
        row.hidden = !option.textContent.toLowerCase().includes(selectedQuery);
        if (bulk) {
          const selection = document.createElement("td");
          selection.className = "text-center";
          const checkbox = document.createElement("input");
          checkbox.type = "checkbox";
          checkbox.className = "form-check-input";
          checkbox.dataset.memberBulkRemove = option.value;
          checkbox.checked = checkedForRemoval.has(option.value);
          checkbox.setAttribute("aria-label", `Select ${option.textContent} for removal`);
          selection.append(checkbox);
          row.append(selection);
        }
        const name = document.createElement("td");
        name.textContent = option.textContent;
        const actions = document.createElement("td");
        actions.className = "table-actions";
        const actionGroup = document.createElement("div");
        actionGroup.className = "row-actions";
        const remove = document.createElement("button");
        remove.type = "button";
        remove.className = "btn-icon-action is-danger";
        remove.setAttribute("aria-label", `Remove ${singular}`);
        remove.dataset.memberRemove = option.value;
        const icon = document.createElement("i");
        icon.className = "bi bi-trash3";
        icon.setAttribute("aria-hidden", "true");
        const label = document.createElement("span");
        label.className = "btn-label";
        label.textContent = "Remove";
        remove.append(icon, label);
        actionGroup.append(remove);
        actions.append(actionGroup);
        row.append(name, actions);
        list.append(row);
      });
    }
    updateBulkRemoveState(field);

    const query = search.value.trim().toLowerCase();
    const matches = available.filter((option) => option.textContent.toLowerCase().includes(query));
    addList.replaceChildren();
    if (matches.length === 0) {
      const empty = document.createElement("option");
      empty.disabled = true;
      empty.textContent = available.length ? `No matching ${plural}` : `All available ${plural} added`;
      addList.append(empty);
    } else {
      matches.forEach((option) => {
        const choice = document.createElement("option");
        choice.value = option.value;
        choice.textContent = option.textContent;
        addList.append(choice);
      });
    }
    addList.selectedIndex = -1;
    addList.disabled = available.length === 0;
    search.disabled = available.length === 0;
    addButton.disabled = true;
  }

  form.querySelectorAll("[data-members-selected]").forEach(renderMembersEditor);
  form.addEventListener("input", (event) => {
    if (event.target.matches("[data-profile-search]")) {
      filterProfileOptions(event.target.closest(".profile-searchable-select"));
    } else if (event.target.matches("[data-members-search]")) {
      const field = event.target.closest("[data-members-editor]");
      field.querySelector("[data-members-clear]").hidden = !event.target.value;
      const memberSelect = field.querySelector("[data-members-selected]");
      renderMembersEditor(memberSelect);
    } else if (event.target.matches("[data-members-selected-search]")) {
      const field = event.target.closest("[data-members-editor]");
      field.querySelector("[data-members-selected-clear]").hidden = !event.target.value;
      renderMembersEditor(field.querySelector("[data-members-selected]"));
    }
  });
  form.addEventListener("change", (event) => {
    if (event.target.matches("[data-profile-searchable]")) {
      const container = event.target.closest(".profile-searchable-select");
      const search = container.querySelector("[data-profile-search]");
      if (event.target.value !== "") {
        search.value = event.target.selectedOptions[0].textContent;
        resetProfileSearch(container);
      } else {
        filterProfileOptions(container);
      }
    } else if (event.target.matches("[data-members-selected]")) {
      renderMembersEditor(event.target);
    } else if (event.target.matches("[data-members-add-list]")) {
      const field = event.target.closest("[data-members-editor]");
      const selectedOptions = [...event.target.selectedOptions].filter((option) => !option.disabled);
      if (event.target.multiple) {
        field.querySelector("[data-members-add]").disabled = selectedOptions.length === 0;
        return;
      }
      const selectedOption = selectedOptions[0];
      if (selectedOption && !selectedOption.disabled) {
        const search = field.querySelector("[data-members-search]");
        search.value = selectedOption.textContent;
        field.querySelector("[data-members-clear]").hidden = false;
      }
      field.querySelector("[data-members-add]").disabled = selectedOptions.length === 0;
    } else if (event.target.matches("[data-members-select-all]")) {
      const field = event.target.closest("[data-members-editor]");
      field.querySelectorAll("[data-member-bulk-remove]").forEach((checkbox) => {
        if (!checkbox.closest("tr").hidden) checkbox.checked = event.target.checked;
      });
      updateBulkRemoveState(field);
    } else if (event.target.matches("[data-member-bulk-remove]")) {
      updateBulkRemoveState(event.target.closest("[data-members-editor]"));
    }
  });
  form.addEventListener("click", (event) => {
    const removeButton = event.target.closest("[data-member-remove]");
    const removeSelectedButton = event.target.closest("[data-members-remove-selected]");
    const addButton = event.target.closest("[data-members-add]");
    const clearButton = event.target.closest("[data-members-clear], [data-members-selected-clear]");
    const field = (removeButton || removeSelectedButton || addButton || clearButton)?.closest("[data-members-editor]");
    if (!field) return;

    if (clearButton) {
      const isSelectedSearch = clearButton.matches("[data-members-selected-clear]");
      const search = field.querySelector(isSelectedSearch ? "[data-members-selected-search]" : "[data-members-search]");
      search.value = "";
      clearButton.hidden = true;
      renderMembersEditor(field.querySelector("[data-members-selected]"));
      search.focus();
      return;
    }

    const memberSelect = field.querySelector("[data-members-selected]");
    if (removeSelectedButton) {
      const ids = new Set(
        [...field.querySelectorAll("[data-member-bulk-remove]:checked")].map((checkbox) => checkbox.dataset.memberBulkRemove),
      );
      if (ids.size === 0) return;
      [...memberSelect.options].forEach((option) => {
        if (ids.has(option.value)) option.selected = false;
      });
      memberSelect.dispatchEvent(new Event("change", { bubbles: true }));
      return;
    }

    if (removeButton) {
      const option = [...memberSelect.options].find((item) => item.value === removeButton.dataset.memberRemove);
      if (option) {
        option.selected = false;
        memberSelect.dispatchEvent(new Event("change", { bubbles: true }));
      }
      return;
    }

    const addList = field.querySelector("[data-members-add-list]");
    const ids = new Set(
      [...addList.selectedOptions].filter((option) => !option.disabled).map((option) => option.value),
    );
    if (ids.size === 0) return;
    [...memberSelect.options].forEach((option) => {
      if (ids.has(option.value)) option.selected = true;
    });
    const search = field.querySelector("[data-members-search]");
    search.value = "";
    field.querySelector("[data-members-clear]").hidden = true;
    memberSelect.dispatchEvent(new Event("change", { bubbles: true }));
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
    form.querySelectorAll("[data-members-selected]").forEach((el) => {
      el.dispatchEvent(new Event("change", { bubbles: true }));
    });
    form.querySelectorAll(".profile-searchable-select").forEach(resetProfileSearch);
    updateYield();
  }

  function openAdd() {
    clearErrors();
    clearValues = null;
    setValues(null);
    form.action = formEl.dataset.storeUrl;
    title.textContent = "Add " + singular;
    submit.textContent = "Save";
    if (window.setModalSaveChangesTracking) {
      window.setModalSaveChangesTracking(form, false);
    }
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
    if (window.setModalSaveChangesTracking) {
      window.setModalSaveChangesTracking(form, true);
    }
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
    if (
      body.classList.contains("view-detail-sections-fishery")
      || body.classList.contains("view-detail-sections-livestock")
      || body.classList.contains("view-detail-sections-equipment")
      || body.classList.contains("view-detail-sections-organizations")
      || body.classList.contains("view-detail-sections-monitoring-training")
    ) {
      const left = document.createElement("div");
      const right = document.createElement("div");
      left.className = "view-detail-column";
      right.className = "view-detail-column";
      let leftSectionTitles;
      if (body.classList.contains("view-detail-sections-monitoring-training")) {
        leftSectionTitles = new Set(["Activity details", "Notes"]);
      } else if (body.classList.contains("view-detail-sections-livestock")) {
        leftSectionTitles = new Set(["Raiser", "Animals"]);
      } else if (body.classList.contains("view-detail-sections-equipment")) {
        leftSectionTitles = new Set(["Equipment", "Acquisition"]);
      } else if (body.classList.contains("view-detail-sections-organizations")) {
        leftSectionTitles = new Set(["Organization", "Registration and contact"]);
      } else {
        leftSectionTitles = new Set(["Asset details", "Specifications"]);
      }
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
    if (window.setModalSaveChangesTracking) {
      window.setModalSaveChangesTracking(form, clearValues !== null);
    }
  });


  form.addEventListener("submit", () => {
    submit.disabled = true;
  });


  if (formEl.dataset.openOnLoad) {
    const editingId = formEl.dataset.editingId;
    clearValues = editingId && records[editingId] ? records[editingId].values : null;
    title.textContent = (editingId ? "Edit " : "Add ") + singular;
    updateYield();
    if (window.setModalSaveChangesTracking) {
      window.setModalSaveChangesTracking(form, Boolean(editingId));
    }
    modal(formEl).show();
    const params = new URLSearchParams(location.search);
    params.delete("form");
    params.delete("id");
    params.delete("profile_id");
    history.replaceState(null, "", location.pathname + "?" + params.toString() + location.hash);
  }
})();
