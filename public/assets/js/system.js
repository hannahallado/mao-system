// System page: Add / Edit User modal and the deactivate / reactivate confirmation.

// Deactivate/reactivate confirmation
document.addEventListener("submit", (e) => {
  if (!e.target.matches("[data-confirm-restore]") || e.target.dataset.confirmed) return;
  e.preventDefault();
  confirm(
    "Restore this backup? The current database will be replaced. A pre-restore safety backup will be created automatically.",
    () => {
      e.target.dataset.confirmed = "1";
      e.target.submit();
    },
  );
});

// Confirm before deactivating or reactivating (app.js confirm() shows a modal)
document.addEventListener("submit", (e) => {
  const btn = e.submitter || e.target.querySelector("[data-confirm]");
  if (!btn || !btn.dataset.confirm || e.target.dataset.confirmed) return;
  e.preventDefault();
  confirm(btn.dataset.confirm, () => {
    e.target.dataset.confirmed = "1";
    e.target.submit();
  });
});

// User modal - initialize when DOM is ready
(function () {
  // Wait for DOM and bootstrap to be available
  function initUserModal() {
    const modalEl = document.getElementById("userModal");
    const dataEl = document.getElementById("userRecords");
    
    if (!modalEl || !dataEl) {
      console.warn("User modal elements not found");
      return;
    }
    
    if (!window.bootstrap) {
      console.warn("Bootstrap not available yet");
      return;
    }

    const users = JSON.parse(dataEl.textContent || "{}");
    const form = modalEl.querySelector("form");
    const title = modalEl.querySelector(".modal-title");
    const hint = modalEl.querySelector('[data-role="hint"]');
    const submit = form.querySelector('[data-role="submit"]');
    const clear = form.querySelector('[data-role="clear"]');
    const modal = new bootstrap.Modal(modalEl);
    let activeUserId = modalEl.dataset.editingId || null;
    const field = (name) => form.querySelector('[name="' + name + '"]');
    const role = field("role");
    const sectorsWrapper = document.getElementById("sectorsWrapper");
    const sectorsCheckboxes = form.querySelectorAll('.sectors-checkbox');
    const sectorsError = document.getElementById("sectors-error");

    console.log("User modal initialized successfully");

    // Show/hide and manage sectors field based on role
    function syncSectors() {
      if (role.value === "technician") {
        sectorsWrapper.style.display = "block";
        sectorsCheckboxes.forEach(cb => cb.required = true);
        return;
      }

      sectorsWrapper.style.display = "none";
      sectorsCheckboxes.forEach((cb) => {
        cb.required = false;
        cb.checked = false;
      });
      sectorsError.style.display = "none";
    }
    
    role.addEventListener("change", syncSectors);
    
    // Validate at least one sector is selected for technicians
    form.addEventListener("submit", (e) => {
      if (role.value === "technician") {
        const anyChecked = Array.from(sectorsCheckboxes).some(cb => cb.checked);
        if (!anyChecked) {
          e.preventDefault();
          sectorsError.style.display = "block";
          sectorsWrapper.classList.add("is-invalid");
          return false;
        }
      }
      submit.disabled = true;
    });

    function clearErrors() {
      form.querySelectorAll(".is-invalid").forEach((el) => el.classList.remove("is-invalid"));
      form.querySelectorAll(".invalid-feedback.d-block").forEach((el) => el.remove());
      sectorsError.style.display = "none";
      sectorsWrapper.classList.remove("is-invalid");
    }

    function open(id) {
      console.log("Opening modal with id:", id);
      clearErrors();
      // Convert id to string to match JSON keys
      const userId = id ? String(id) : null;
      activeUserId = userId;
      console.log("Looking up user with userId:", userId, "in users:", users);
      const u = userId ? users[userId] : null;
      console.log("User data found:", u);
      
      field("full_name").value = u ? u.full_name : "";
      field("username").value = u ? u.username : "";
      field("email").value = u && u.email ? u.email : "";
      role.value = u ? u.role : "";
      
      // Clear all sector selections first
      sectorsCheckboxes.forEach(cb => cb.checked = false);
      
      // Re-check assigned sectors if editing
      if (u && u.sectors && Array.isArray(u.sectors)) {
        u.sectors.forEach(sectorId => {
          const checkbox = form.querySelector(`[name="sectors[]"][value="${sectorId}"]`);
          if (checkbox) {
            checkbox.checked = true;
          }
        });
      }
      
      field("password").value = "";
      field("password_confirm").value = "";
      form.action = u ? modalEl.dataset.updateBase + userId : modalEl.dataset.storeUrl;
      title.textContent = u ? "Edit User" : "Add User";
      hint.textContent = u
        ? "Leave the password blank to keep the current one."
        : "The user logs in with this username and password.";
      submit.textContent = u ? "Save changes" : "Create account";
      
      syncSectors();
      modal.show();
    }

    clear?.addEventListener("click", () => open(activeUserId));

    // Handle Add User and Edit buttons
    document.addEventListener("click", (e) => {
      const btn = e.target.closest("[data-user-action]");
      if (!btn) return;
      console.log("User action button clicked:", btn.dataset.userAction, btn.dataset.id);
      const id = btn.dataset.userAction === "edit" ? btn.dataset.id : null;
      open(id);
    });

    // Check if should open on page load
    if (modalEl.dataset.openOnLoad) {
      syncSectors();
      modal.show();
      const params = new URLSearchParams(location.search);
      params.delete("form");
      params.delete("id");
      history.replaceState(null, "", location.pathname + "?" + params.toString());
    }
  }

  // Run initialization when DOM is ready
  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", initUserModal);
  } else {
    initUserModal();
  }
})();
