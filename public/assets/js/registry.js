// Registry list: View / Edit / Delete modals (Register is a plain Bootstrap modal).
// View and Edit load their content from the server (/farmers/{id} and
// /farmers/{id}/edit return just the modal body for X-Requested-With requests),
// so the details and form stay rendered in PHP like every other page.
(function () {
  const viewEl = document.getElementById("viewModal");
  const editEl = document.getElementById("editModal");
  const deleteEl = document.getElementById("deleteModal"); // agriculturists only
  const registerEl = document.getElementById("registerModal");
  if (!viewEl || !editEl || !window.bootstrap) return;

  const modal = (el) => bootstrap.Modal.getOrCreateInstance(el);
  const LOADING =
    '<div class="modal-loading"><span class="spinner-border spinner-border-sm" aria-hidden="true"></span> Loading…</div>';

  async function load(url, target) {
    target.innerHTML = LOADING;
    try {
      const res = await fetch(url, {
        headers: { "X-Requested-With": "XMLHttpRequest" },
        credentials: "same-origin",
      });
      if (res.redirected) {
        // Logged out meanwhile: follow the server to the login modal
        window.location.href = res.url;
        return false;
      }
      if (!res.ok) throw new Error("HTTP " + res.status);
      target.innerHTML = await res.text();
      return true;
    } catch (err) {
      target.innerHTML =
        '<div class="alert alert-danger mb-0">This profile could not be loaded. Please try again.</div>';
      return false;
    }
  }

  // ---- View
  function openView(btn) {
    // Reset header to loading state
    const avatar   = viewEl.querySelector('[data-role="avatar"]');
    const title    = viewEl.querySelector('[data-role="title"]');
    const regDate  = viewEl.querySelector('[data-role="registered"]');
    const tabsSlot = viewEl.querySelector('[data-role="tabs"]');

    title.textContent   = btn.dataset.name;
    regDate.textContent = '';
    tabsSlot.innerHTML  = '<div class="modal-loading-tabs"><span class="spinner-border spinner-border-sm" aria-hidden="true"></span></div>';
    avatar.innerHTML    = '<i class="bi bi-person"></i>';
    avatar.disabled = true;
    avatar.setAttribute("aria-label", "No profile photo");

    viewEl.dataset.name      = btn.dataset.name;
    viewEl.dataset.editUrl   = btn.dataset.editUrl;
    viewEl.dataset.updateUrl = btn.dataset.updateUrl;
    modal(viewEl).show();

    const bodyEl = viewEl.querySelector('[data-role="body"]');
    load(btn.dataset.url, bodyEl).then((ok) => {
      if (!ok) {
        tabsSlot.innerHTML = '';
        return;
      }
      // Pull profile metadata from the JSON script tag emitted by _details.php
      const metaEl = bodyEl.querySelector('#view-modal-profile-meta');
      if (metaEl) {
        try {
          const meta = JSON.parse(metaEl.textContent);
          title.textContent = meta.name;
          regDate.textContent = meta.registered ? 'Registered on ' + meta.registered : '';
          // Avatar
          if (meta.photoUrl) {
            avatar.innerHTML = '<img src="' + escHtml(meta.photoUrl) + '" alt="" loading="lazy">';
            avatar.disabled = false;
            avatar.setAttribute("aria-label", "View profile photo of " + meta.name);
          }
        } catch (e) { /* ignore parse errors */ }
        metaEl.remove();
      }

      // Hoist the tab nav into the tabs slot
      const tabsNav = bodyEl.querySelector('[data-role="tabs-nav"]');
      if (tabsNav) {
        tabsSlot.innerHTML = '';
        tabsSlot.appendChild(tabsNav);
      } else {
        tabsSlot.innerHTML = '';
      }
    });
  }

  function escHtml(str) {
    return String(str).replace(/[&<>"']/g, (c) => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
  }

  // "Edit profile" inside the View modal: swap to the Edit modal
  viewEl.addEventListener("click", (e) => {
    if (!e.target.closest('[data-role="edit"]')) return;
    viewEl.addEventListener(
      "hidden.bs.modal",
      () => openEdit(viewEl.dataset.editUrl, viewEl.dataset.updateUrl),
      { once: true },
    );
    modal(viewEl).hide();
  });

  const photoLightbox = viewEl.querySelector('[data-role="photo-lightbox"]');
  const photoPreview = viewEl.querySelector('[data-role="photo-preview-image"]');
  const photoAvatar = viewEl.querySelector('[data-role="avatar"]');
  const photoTitle = viewEl.querySelector('[data-role="title"]');
  let closeAnimationHandler = null;
  const finishClosePhotoPreview = (restoreFocus) => {
    if (closeAnimationHandler) {
      photoLightbox.removeEventListener("animationend", closeAnimationHandler);
      closeAnimationHandler = null;
    }
    photoLightbox.classList.remove("is-closing");
    photoLightbox.hidden = true;
    photoPreview.removeAttribute("src");
    if (restoreFocus) photoAvatar.focus();
  };
  const closePhotoPreview = () => {
    if (photoLightbox.hidden || photoLightbox.classList.contains("is-closing")) return;
    if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
      finishClosePhotoPreview(true);
      return;
    }
    photoLightbox.classList.add("is-closing");
    closeAnimationHandler = (event) => {
      if (event.target === photoLightbox && event.animationName === "viewPhotoSlideDown") {
        finishClosePhotoPreview(true);
      }
    };
    photoLightbox.addEventListener("animationend", closeAnimationHandler);
  };

  viewEl.addEventListener("click", (e) => {
    if (e.target.closest('[data-role="avatar"]') && !photoAvatar.disabled) {
      const avatarImage = photoAvatar.querySelector("img");
      if (!avatarImage) return;
      finishClosePhotoPreview(false);
      photoLightbox.classList.remove("is-closing");
      photoPreview.src = avatarImage.src;
      photoPreview.alt = "Profile photo of " + photoTitle.textContent;
      photoLightbox.hidden = false;
      viewEl.querySelector('[data-role="close-photo-preview"]').focus();
      return;
    }

    if (e.target.closest('[data-role="close-photo-preview"]') || e.target === photoLightbox) {
      closePhotoPreview();
    }
  });

  viewEl.addEventListener("keydown", (e) => {
    if (e.key === "Escape" && !photoLightbox.hidden) {
      e.preventDefault();
      e.stopImmediatePropagation();
      closePhotoPreview();
    }
  }, true);

  viewEl.addEventListener("hidden.bs.modal", () => {
    finishClosePhotoPreview(false);
  });

  // ---- Edit
  function openEdit(editUrl, updateUrl) {
    const form = editEl.querySelector("form");
    const submit = form.querySelector('[type="submit"]');
    form.action = updateUrl;
    submit.disabled = true; // until the form has loaded
    modal(editEl).show();
    load(editUrl, editEl.querySelector('[data-role="body"]')).then((ok) => {
      submit.disabled = !ok;
      if (ok && window.initProfileAddressForm) window.initProfileAddressForm(form);
    });
  }

  // ---- Delete
  function openDelete(btn) {
    if (!deleteEl) return;
    deleteEl.querySelector('[data-role="name"]').textContent = btn.dataset.name;
    deleteEl.querySelector('[data-role="form"]').action = btn.dataset.url;
    modal(deleteEl).show();
  }

  document.addEventListener("click", (e) => {
    const btn = e.target.closest("[data-action]");
    if (!btn) return;
    const action = btn.dataset.action;
    if (action === "view") openView(btn);
    else if (action === "edit") openEdit(btn.dataset.url, btn.dataset.updateUrl);
    else if (action === "delete") openDelete(btn);
  });

  // ---- Reopen after a failed save (?register=1 / ?edit={id})
  const params = new URLSearchParams(location.search);
  if (params.has("register") || params.has("edit")) {
    params.delete("register");
    params.delete("edit");
    const qs = params.toString();
    history.replaceState(null, "", location.pathname + (qs ? "?" + qs : "") + location.hash);
  }
  // With a duplicate warning, duplicate-guard.js shows it first and returns
  // to the form on "Back to form"
  if (!window.__duplicatePayload) {
    [registerEl, editEl].forEach((el) => {
      if (el && el.dataset.openOnLoad) modal(el).show();
    });
  }
})();

// Profile photo previews are delegated so they also work in AJAX-loaded forms.
(function () {
  document.addEventListener("change", (event) => {
    if (!(event.target instanceof Element)) return;
    const input = event.target.closest(".reg-photo-input");
    if (!input) return;
    const file = input.files?.[0];
    if (!file) return;
    if (file.size > 5 * 1024 * 1024) {
      alert("File is too large. Maximum size is 5 MB.");
      input.value = "";
      return;
    }

    const box = input.closest(".reg-photo-box");
    const preview = box?.querySelector("#regPhotoPreview");
    const icon = box?.querySelector("#regPhotoIcon");
    const removeButton = box?.querySelector('[data-role="remove-photo"]');
    const removeField = input.form?.querySelector('[name="remove_photo"]');
    if (!box || !preview || !icon || !removeButton) return;

    const reader = new FileReader();
    reader.onload = () => {
      if (typeof reader.result !== "string") {
        alert("The selected photo could not be previewed. Please try another image.");
        input.value = "";
        return;
      }
      if (removeField) removeField.value = "0";
      preview.src = reader.result;
      preview.hidden = false;
      icon.hidden = true;
      removeButton.hidden = false;
      box.classList.add("has-photo");
    };
    reader.onerror = () => {
      alert("The selected photo could not be previewed. Please try another image.");
      input.value = "";
    };
    reader.readAsDataURL(file);
  });

  document.addEventListener("click", (event) => {
    if (!(event.target instanceof Element)) return;
    const removeButton = event.target.closest('[data-role="remove-photo"]');
    if (!removeButton) return;
    const box = removeButton.closest(".reg-photo-box");
    const form = removeButton.closest("form");
    const input = box?.querySelector(".reg-photo-input");
    const preview = box?.querySelector("#regPhotoPreview");
    const icon = box?.querySelector("#regPhotoIcon");
    const removeField = form?.querySelector('[name="remove_photo"]');
    if (!box || !input || !preview || !icon) return;

    input.value = "";
    if (removeField) {
      removeField.value = removeField.dataset.existingPhoto === "1" ? "1" : "0";
    }
    preview.removeAttribute("src");
    preview.hidden = true;
    icon.hidden = false;
    removeButton.hidden = true;
    box.classList.remove("has-photo");
  });

  document.addEventListener("reset", (event) => {
    const form = event.target;
    if (!(form instanceof HTMLFormElement) || !form.querySelector(".reg-photo-box")) return;

    window.setTimeout(() => {
      const box = form.querySelector(".reg-photo-box");
      const input = box?.querySelector(".reg-photo-input");
      const preview = box?.querySelector("#regPhotoPreview");
      const icon = box?.querySelector("#regPhotoIcon");
      const removeButton = box?.querySelector('[data-role="remove-photo"]');
      const removeField = form.querySelector('[name="remove_photo"]');
      if (!box || !input || !preview || !icon || !removeButton) return;

      const originalSrc = preview.dataset.originalSrc;
      if (originalSrc && removeField?.value !== "1") {
        preview.src = originalSrc;
        preview.hidden = false;
        icon.hidden = true;
        removeButton.hidden = false;
        box.classList.add("has-photo");
      } else {
        preview.removeAttribute("src");
        preview.hidden = true;
        icon.hidden = false;
        removeButton.hidden = true;
        box.classList.remove("has-photo");
      }

      const livelihood = form.querySelector('[name="livelihood_type"]');
      livelihood?.dispatchEvent(new Event("change", { bubbles: true }));
    }, 0);
  });
})();

// Bulk profile import: CSV or Excel, with preview and duplicate-safe server insertion.
(function () {
  const fileInput = document.getElementById("profileImportFile");
  const submit = document.getElementById("profileImportSubmit");
  const preview = document.getElementById("profileImportPreview");
  const previewHead = document.getElementById("profileImportPreviewHead");
  const previewBody = document.getElementById("profileImportPreviewBody");
  const result = document.getElementById("profileImportResult");
  const importModal = document.getElementById("importModal");
  let rows = [];

  if (!fileInput || !submit) return;

  function parseCsv(text) {
    const records = [];
    let record = [];
    let field = "";
    let quoted = false;

    for (let i = 0; i < text.length; i++) {
      const char = text[i];
      if (char === '"' && quoted && text[i + 1] === '"') {
        field += '"';
        i++;
      } else if (char === '"') {
        quoted = !quoted;
      } else if (char === "," && !quoted) {
        record.push(field.trim());
        field = "";
      } else if ((char === "\n" || char === "\r") && !quoted) {
        if (char === "\r" && text[i + 1] === "\n") i++;
        record.push(field.trim());
        if (record.some((value) => value !== "")) records.push(record);
        record = [];
        field = "";
      } else {
        field += char;
      }
    }
    if (field !== "" || record.length) {
      record.push(field.trim());
      if (record.some((value) => value !== "")) records.push(record);
    }
    return records;
  }

  function normalizeRecords(records) {
    if (!records.length) return [];
    const headers = records[0].map((header) => String(header).trim());
    return records.slice(1).slice(0, 1000).map((values) =>
      Object.fromEntries(headers.map((header, index) => [header, String(values[index] ?? "").trim()])),
    );
  }

  function showPreview(data) {
    preview.hidden = false;
    previewHead.innerHTML = "";
    previewBody.innerHTML = "";
    if (!data.length) {
      preview.hidden = true;
      submit.disabled = true;
      return;
    }
    const headers = Object.keys(data[0]).slice(0, 8);
    headers.forEach((header) => {
      const th = document.createElement("th");
      th.textContent = header;
      previewHead.appendChild(th);
    });
    data.slice(0, 5).forEach((row) => {
      const tr = document.createElement("tr");
      headers.forEach((header) => {
        const td = document.createElement("td");
        td.textContent = row[header] || "—";
        tr.appendChild(td);
      });
      previewBody.appendChild(tr);
    });
    submit.disabled = false;
  }

  fileInput.addEventListener("change", async () => {
    const file = fileInput.files?.[0];
    result.hidden = true;
    rows = [];
    submit.disabled = true;
    if (!file) return;

    try {
      const name = file.name.toLowerCase();
      if (name.endsWith(".csv")) {
        rows = normalizeRecords(parseCsv(await file.text()));
      } else if (window.XLSX) {
        const workbook = XLSX.read(await file.arrayBuffer(), { type: "array" });
        const sheet = workbook.Sheets[workbook.SheetNames[0]];
        rows = XLSX.utils.sheet_to_json(sheet, { defval: "" }).slice(0, 1000);
      } else {
        throw new Error("The Excel reader could not be loaded. Try uploading a CSV file.");
      }
      showPreview(rows);
    } catch (error) {
      result.hidden = false;
      result.className = "alert alert-danger mt-3";
      result.textContent = error.message || "The selected file could not be read.";
    }
  });

  submit.addEventListener("click", async () => {
    if (!rows.length) return;
    submit.disabled = true;
    submit.innerHTML = '<span class="spinner-border spinner-border-sm me-2" aria-hidden="true"></span>Importing...';
    result.hidden = true;
    try {
      const res = await fetch(importModal?.dataset.importUrl || "/farmers/import", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "X-CSRF-TOKEN": document.querySelector('meta[name="csrf-token"]')?.content || "",
          "X-Requested-With": "XMLHttpRequest",
        },
        credentials: "same-origin",
        body: JSON.stringify({ rows }),
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.message || "The profiles could not be imported.");
      result.hidden = false;
      result.className = data.skipped
        ? "alert alert-warning mt-3"
        : "alert alert-success mt-3";
      result.innerHTML =
        "<strong>" + data.imported + " profile(s) imported.</strong>" +
        (data.skipped ? " " + data.skipped + " row(s) skipped." : "") +
        (data.errors?.length ? "<ul class='mb-0 mt-2'>" + data.errors.slice(0, 10).map((error) =>
          "<li>" + escapeHtml(error) + "</li>",
        ).join("") + "</ul>" : "");
      if (data.imported) window.setTimeout(() => window.location.reload(), 1500);
    } catch (error) {
      result.hidden = false;
      result.className = "alert alert-danger mt-3";
      result.textContent = error.message || "The import could not be completed.";
    } finally {
      submit.disabled = false;
      submit.innerHTML = '<i class="bi bi-upload" aria-hidden="true"></i> Import profiles';
    }
  });
})();
