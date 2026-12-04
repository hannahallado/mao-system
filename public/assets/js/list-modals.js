// Generic list-page modals (View / Edit / Delete), same pattern as the Registry.
// The page markup provides #viewModal, #editModal, #deleteModal (any subset)
// and row buttons carrying data-action / data-name / data-url attributes.
// View and Edit bodies are fetched from the server with X-Requested-With so
// controllers can return just the modal body.
(function () {
  const viewEl = document.getElementById("viewModal");
  const editEl = document.getElementById("editModal");
  const deleteEl = document.getElementById("deleteModal");
  if (!window.bootstrap || (!viewEl && !editEl && !deleteEl)) return;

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
        window.location.href = res.url;   // logged out meanwhile
        return false;
      }
      if (!res.ok) throw new Error("HTTP " + res.status);
      target.innerHTML = await res.text();
      return true;
    } catch (err) {
      target.innerHTML =
        '<div class="alert alert-danger mb-0">This record could not be loaded. Please try again.</div>';
      return false;
    }
  }

  // ---- View
  function openView(btn) {
    if (!viewEl) return;
    viewEl.querySelector('[data-role="title"]').textContent = btn.dataset.name || "";
    const sub = viewEl.querySelector('[data-role="subtitle"]');
    if (sub) sub.textContent = btn.dataset.subtitle || "";
    viewEl.dataset.name = btn.dataset.name || "";
    viewEl.dataset.editUrl = btn.dataset.editUrl || "";
    viewEl.dataset.updateUrl = btn.dataset.updateUrl || "";
    modal(viewEl).show();
    load(btn.dataset.url, viewEl.querySelector('[data-role="body"]')).then((ok) => {
      if (ok && window.listModalAfterLoad) window.listModalAfterLoad(viewEl);
    });
  }

  // "Edit" button inside the View modal: switch to the Edit modal
  if (viewEl) {
    viewEl.addEventListener("click", (e) => {
      if (!e.target.closest('[data-role="edit"]')) return;
      if (!editEl) return;
      viewEl.addEventListener(
        "hidden.bs.modal",
        () => openEdit(viewEl.dataset.name, viewEl.dataset.editUrl, viewEl.dataset.updateUrl),
        { once: true },
      );
      modal(viewEl).hide();
    });
  }

  // ---- Edit
  function openEdit(name, editUrl, updateUrl) {
    if (!editEl || !editUrl) return;
    const form = editEl.querySelector("form");
    if (!form) return;
    form.action = updateUrl || editUrl;
    const title = editEl.querySelector('[data-role="title"]');
    if (title) title.textContent = name || "";
    const submit = form.querySelector('[type="submit"]');
    if (submit) submit.disabled = true;   // until the body has loaded
    modal(editEl).show();
    load(editUrl, editEl.querySelector('[data-role="body"]')).then((ok) => {
      if (submit) submit.disabled = !ok;
      if (ok && window.listModalAfterLoad) window.listModalAfterLoad(editEl);
    });
  }

  // ---- Delete
  function openDelete(btn) {
    if (!deleteEl) return;
    deleteEl.querySelector('[data-role="name"]').textContent = btn.dataset.name || "";
    deleteEl.querySelector('[data-role="form"]').action = btn.dataset.url;
    modal(deleteEl).show();
  }

  document.addEventListener("click", (e) => {
    const btn = e.target.closest("[data-action]");
    if (!btn) return;
    const action = btn.dataset.action;
    if (action === "view") openView(btn);
    else if (action === "edit") openEdit(btn.dataset.name, btn.dataset.url, btn.dataset.updateUrl);
    else if (action === "delete") openDelete(btn);
  });

  // Reopen after a failed save (?edit={id} / ?create=1)
  const params = new URLSearchParams(location.search);
  let stripped = false;
  if (params.has("edit")) { params.delete("edit"); stripped = true; }
  if (params.has("create")) { params.delete("create"); stripped = true; }
  if (stripped) {
    const qs = params.toString();
    history.replaceState(null, "", location.pathname + (qs ? "?" + qs : "") + location.hash);
  }
  [viewEl, editEl, deleteEl].forEach((el) => {
    if (el && el.dataset.openOnLoad) modal(el).show();
  });
})();
