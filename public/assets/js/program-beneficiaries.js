(function () {
  const pendingAdds = new WeakMap();

  function render(editor) {
    const selectedSelect = editor.querySelector("[data-selected-beneficiaries]");
    const selectedList = editor.querySelector("[data-beneficiaries-selected-list]");
    const availableList = editor.querySelector("[data-beneficiaries-add-list]");
    const selectedSearch = editor.querySelector("[data-beneficiaries-selected-search]");
    const availableSearch = editor.querySelector("[data-beneficiaries-search]");
    const removeSelected = editor.querySelector("[data-beneficiaries-remove-selected]");
    const selectAll = editor.querySelector("[data-beneficiaries-select-all]");
    const addButton = editor.querySelector("[data-beneficiaries-add]");
    const selectedQuery = selectedSearch.value.trim().toLowerCase();
    const availableQuery = availableSearch.value.trim().toLowerCase();
    const pending = pendingAdds.get(editor);
    const selectedOptions = [...selectedSelect.options].filter((option) => option.selected);
    const availableOptions = [...selectedSelect.options].filter(
      (option) => !option.selected && option.dataset.active === "1",
    );
    const checkedForRemoval = new Set(
      [...selectedList.querySelectorAll("[data-beneficiary-remove-check]:checked")]
        .map((checkbox) => checkbox.dataset.beneficiaryRemoveCheck),
    );

    selectedList.replaceChildren();
    if (selectedOptions.length === 0) {
      const row = document.createElement("tr");
      const cell = document.createElement("td");
      cell.colSpan = 3;
      cell.className = "text-muted";
      cell.textContent = "No beneficiaries added yet.";
      row.append(cell);
      selectedList.append(row);
    } else {
      selectedOptions.forEach((option) => {
        const row = document.createElement("tr");
        row.hidden = !option.textContent.toLowerCase().includes(selectedQuery);

        const checkboxCell = document.createElement("td");
        checkboxCell.className = "text-center";
        const checkbox = document.createElement("input");
        checkbox.type = "checkbox";
        checkbox.className = "form-check-input";
        checkbox.dataset.beneficiaryRemoveCheck = option.value;
        checkbox.disabled = option.dataset.locked === "1";
        checkbox.checked = checkedForRemoval.has(option.value);
        checkbox.setAttribute("aria-label", `Select ${option.textContent} for removal`);
        checkboxCell.append(checkbox);

        const name = document.createElement("td");
        name.textContent = option.textContent;

        const actions = document.createElement("td");
        actions.className = "table-actions";
        const actionGroup = document.createElement("div");
        actionGroup.className = "row-actions";
        const remove = document.createElement("button");
        remove.type = "button";
        remove.className = "btn-icon-action is-danger";
        remove.dataset.beneficiaryRemove = option.value;
        remove.disabled = option.dataset.locked === "1";
        remove.title = remove.disabled
          ? "Cannot remove a beneficiary who received assistance"
          : "Remove beneficiary";
        remove.setAttribute("aria-label", `Remove ${option.textContent}`);
        const icon = document.createElement("i");
        icon.className = "bi bi-trash3";
        icon.setAttribute("aria-hidden", "true");
        const label = document.createElement("span");
        label.className = "btn-label";
        label.textContent = "Remove";
        remove.append(icon, label);
        actionGroup.append(remove);
        actions.append(actionGroup);
        row.append(checkboxCell, name, actions);
        selectedList.append(row);
      });
    }

    availableList.replaceChildren();
    const matches = availableOptions.filter((option) =>
      option.textContent.toLowerCase().includes(availableQuery),
    );
    if (matches.length === 0) {
      const empty = document.createElement("option");
      empty.disabled = true;
      empty.textContent = availableOptions.length
        ? "No matching beneficiaries."
        : "All available beneficiaries are added.";
      availableList.append(empty);
    } else {
      matches.forEach((option) => {
        const choice = document.createElement("option");
        choice.value = option.value;
        choice.textContent = option.textContent;
        choice.selected = pending.has(option.value);
        availableList.append(choice);
      });
    }
    availableList.disabled = editor.dataset.canAdd !== "1" || availableOptions.length === 0;
    addButton.disabled = editor.dataset.canAdd !== "1" || pending.size === 0;

    const visibleChecks = [...selectedList.querySelectorAll("[data-beneficiary-remove-check]")]
      .filter((checkbox) => !checkbox.disabled && !checkbox.closest("tr").hidden);
    const checkedCount = visibleChecks.filter((checkbox) => checkbox.checked).length;
    selectAll.disabled = visibleChecks.length === 0;
    selectAll.checked = visibleChecks.length > 0 && checkedCount === visibleChecks.length;
    selectAll.indeterminate = checkedCount > 0 && checkedCount < visibleChecks.length;
    removeSelected.disabled = !selectedList.querySelector("[data-beneficiary-remove-check]:checked:not(:disabled)");
  }

  function init(root = document) {
    const editors = [...root.querySelectorAll("[data-program-beneficiaries-editor]")];
    if (root instanceof Element && root.matches("[data-program-beneficiaries-editor]")) {
      editors.unshift(root);
    }
    editors.forEach((editor) => {
      if (editor.dataset.beneficiariesInitialized) return;
      editor.dataset.beneficiariesInitialized = "1";

      const form = editor.closest("form");
      const selectedSelect = editor.querySelector("[data-selected-beneficiaries]");
      const availableList = editor.querySelector("[data-beneficiaries-add-list]");
      const availableSearch = editor.querySelector("[data-beneficiaries-search]");
      const selectedSearch = editor.querySelector("[data-beneficiaries-selected-search]");
      const statusField = form.querySelector('[name="status"]');
      pendingAdds.set(editor, new Set());

      const updateAddAvailability = () => {
        if (statusField) {
          editor.dataset.canAdd = statusField.value === "completed" ? "0" : "1";
        }
        editor.querySelector("[data-beneficiaries-completed-help]").hidden = editor.dataset.canAdd === "1";
        render(editor);
      };

      selectedSelect.addEventListener("change", () => {
        render(editor);
        form.dispatchEvent(new Event("input", { bubbles: true }));
      });
      availableSearch.addEventListener("input", () => {
        editor.querySelector("[data-beneficiaries-clear]").hidden = !availableSearch.value;
        render(editor);
      });
      selectedSearch.addEventListener("input", () => {
        editor.querySelector("[data-beneficiaries-selected-clear]").hidden = !selectedSearch.value;
        render(editor);
      });
      availableList.addEventListener("change", () => {
        const pending = pendingAdds.get(editor);
        const visibleIds = new Set(
          [...availableList.options].filter((option) => !option.disabled).map((option) => option.value),
        );
        visibleIds.forEach((id) => pending.delete(id));
        [...availableList.selectedOptions].forEach((option) => pending.add(option.value));
        render(editor);
      });
      if (statusField) statusField.addEventListener("change", updateAddAvailability);
      editor.querySelector("[data-beneficiaries-select-all]").addEventListener("change", (event) => {
        editor.querySelectorAll("[data-beneficiary-remove-check]").forEach((checkbox) => {
          if (!checkbox.disabled && !checkbox.closest("tr").hidden) checkbox.checked = event.target.checked;
        });
        render(editor);
      });
      editor.addEventListener("change", (event) => {
        if (event.target.matches("[data-beneficiary-remove-check]")) render(editor);
      });
      editor.addEventListener("click", (event) => {
        const clearButton = event.target.closest("[data-beneficiaries-clear], [data-beneficiaries-selected-clear]");
        if (clearButton) {
          const isSelectedSearch = clearButton.matches("[data-beneficiaries-selected-clear]");
          const search = isSelectedSearch ? selectedSearch : availableSearch;
          search.value = "";
          clearButton.hidden = true;
          render(editor);
          search.focus();
          return;
        }

        const removeIds = new Set();
        const removeButton = event.target.closest("[data-beneficiary-remove]");
        if (removeButton && !removeButton.disabled) {
          removeIds.add(removeButton.dataset.beneficiaryRemove);
        } else if (event.target.closest("[data-beneficiaries-remove-selected]")) {
          editor.querySelectorAll("[data-beneficiary-remove-check]:checked:not(:disabled)").forEach((checkbox) => {
            removeIds.add(checkbox.dataset.beneficiaryRemoveCheck);
          });
        } else if (event.target.closest("[data-beneficiaries-add]")) {
          const pending = pendingAdds.get(editor);
          const addIds = new Set(pending);
          [...selectedSelect.options].forEach((option) => {
            if (addIds.has(option.value)) option.selected = true;
          });
          pending.clear();
          availableSearch.value = "";
          editor.querySelector("[data-beneficiaries-clear]").hidden = true;
        } else {
          return;
        }

        if (removeIds.size > 0) {
          [...selectedSelect.options].forEach((option) => {
            if (removeIds.has(option.value) && option.dataset.locked !== "1") option.selected = false;
          });
        }
        selectedSelect.dispatchEvent(new Event("change", { bubbles: true }));
      });
      form.addEventListener("reset", () => window.setTimeout(() => {
        pendingAdds.get(editor).clear();
        updateAddAvailability();
      }, 0));
      updateAddAvailability();
    });
  }

  window.initProgramBeneficiaryEditor = init;
  const previousAfterLoad = window.listModalAfterLoad;
  window.listModalAfterLoad = (modal) => {
    if (previousAfterLoad) previousAfterLoad(modal);
    init(modal);
  };

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", () => init(), { once: true });
  } else {
    init();
  }
})();