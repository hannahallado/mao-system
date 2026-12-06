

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


document.addEventListener("submit", (e) => {
  const btn = e.submitter || e.target.querySelector("[data-confirm]");
  if (!btn || !btn.dataset.confirm || e.target.dataset.confirmed) return;
  e.preventDefault();
  confirm(btn.dataset.confirm, () => {
    e.target.dataset.confirmed = "1";
    e.target.submit();
  });
});


(function () {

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

    let users = JSON.parse(dataEl.textContent || "{}");
    document.addEventListener("filterresultsupdated", (event) => {
      if (event.detail.userRecords) users = event.detail.userRecords;
    });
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

      const userId = id ? String(id) : null;
      activeUserId = userId;
      console.log("Looking up user with userId:", userId, "in users:", users);
      const u = userId ? users[userId] : null;
      console.log("User data found:", u);

      field("full_name").value = u ? u.full_name : "";
      field("username").value = u ? u.username : "";
      field("email").value = u && u.email ? u.email : "";
      role.value = u ? u.role : "";


      sectorsCheckboxes.forEach(cb => cb.checked = false);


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
      if (window.setModalSaveChangesTracking) {
        window.setModalSaveChangesTracking(form, Boolean(u));
      }
      modal.show();
    }

    clear?.addEventListener("click", () => open(activeUserId));


    document.addEventListener("click", (e) => {
      const btn = e.target.closest("[data-user-action]");
      if (!btn) return;
      console.log("User action button clicked:", btn.dataset.userAction, btn.dataset.id);
      const id = btn.dataset.userAction === "edit" ? btn.dataset.id : null;
      open(id);
    });


    if (modalEl.dataset.openOnLoad) {
      syncSectors();
      if (window.setModalSaveChangesTracking) {
        window.setModalSaveChangesTracking(form, Boolean(activeUserId));
      }
      modal.show();
      const params = new URLSearchParams(location.search);
      params.delete("form");
      params.delete("id");
      history.replaceState(null, "", location.pathname + "?" + params.toString());
    }
  }


  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", initUserModal);
  } else {
    initUserModal();
  }
})();
