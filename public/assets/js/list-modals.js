

(function () {
  const viewEl = document.getElementById("viewModal");
  const editEl = document.getElementById("editModal");
  const createEl = document.getElementById("createModal");
  const deleteEl = document.getElementById("deleteModal");
  if (!window.bootstrap || (!viewEl && !editEl && !createEl && !deleteEl)) return;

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
        window.location.href = res.url;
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


  function openViewData(name, subtitle, url, editUrl, updateUrl, activeTab = "overview") {
    if (!viewEl) return;
    viewEl.querySelector('[data-role="title"]').textContent = name || "";
    const sub = viewEl.querySelector('[data-role="subtitle"]');
    if (sub) sub.textContent = subtitle || "";
    viewEl.dataset.name = name || "";
    viewEl.dataset.editUrl = editUrl || "";
    viewEl.dataset.updateUrl = updateUrl || "";
    const tabsSlot = viewEl.querySelector('[data-role="tabs"]');
    if (tabsSlot) tabsSlot.replaceChildren();
    modal(viewEl).show();
    load(url, viewEl.querySelector('[data-role="body"]')).then((ok) => {
      if (!ok) return;
      const tabsNav = viewEl.querySelector('[data-role="body"] [data-role="tabs-nav"]');
      if (tabsSlot && tabsNav) tabsSlot.appendChild(tabsNav);
      if (activeTab !== "overview" && tabsSlot) {
        const tabButton = tabsSlot.querySelector(`[data-bs-target="#tab-${activeTab}"]`);
        if (tabButton) bootstrap.Tab.getOrCreateInstance(tabButton).show();
      }
      if (window.listModalAfterLoad) window.listModalAfterLoad(viewEl);
    });
  }

  function openView(btn) {
    openViewData(
      btn.dataset.name,
      btn.dataset.subtitle,
      btn.dataset.url,
      btn.dataset.editUrl,
      btn.dataset.updateUrl,
      btn.dataset.tab || "overview",
    );
  }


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


  function openEdit(name, editUrl, updateUrl) {
    if (!editEl || !editUrl) return;
    const form = editEl.querySelector("form");
    if (!form) return;
    form.action = updateUrl || editUrl;
    const title = editEl.querySelector('[data-role="title"]');
    if (title) title.textContent = name || "";
    const submit = form.querySelector('[type="submit"]');
    if (submit) submit.disabled = true;
    modal(editEl).show();
    load(editUrl, editEl.querySelector('[data-role="body"]')).then((ok) => {
      if (submit) submit.disabled = !ok;
      if (ok && window.listModalAfterLoad) window.listModalAfterLoad(editEl);
      if (ok && window.setModalSaveChangesTracking) {
        window.setModalSaveChangesTracking(form, true);
      }
    });
  }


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


  const params = new URLSearchParams(location.search);
  let stripped = false;
  if (params.has("edit")) { params.delete("edit"); stripped = true; }
  if (params.has("create")) { params.delete("create"); stripped = true; }
  if (stripped) {
    const qs = params.toString();
    history.replaceState(null, "", location.pathname + (qs ? "?" + qs : "") + location.hash);
  }
  [viewEl, editEl, createEl, deleteEl].forEach((el) => {
    if (el && el.dataset.openOnLoad) {
      if (el === viewEl) {
        openViewData(
          el.dataset.name,
          el.dataset.subtitle,
          el.dataset.url,
          el.dataset.editUrl,
          el.dataset.updateUrl,
          el.dataset.tab || "overview",
        );
        return;
      }
      if (el === createEl) {
        modal(el).show();
        return;
      }
      if (el === editEl && window.setModalSaveChangesTracking) {
        const form = el.querySelector("form");
        const submit = form?.querySelector('[type="submit"]');
        if (submit) submit.disabled = true;

        const initializeEditForm = () => {
          if (window.listModalAfterLoad) window.listModalAfterLoad(el);
          window.setModalSaveChangesTracking(form, true);
        };
        if (document.readyState === "loading") {
          document.addEventListener("DOMContentLoaded", initializeEditForm, { once: true });
        } else {
          initializeEditForm();
        }
      }
      modal(el).show();
    }
  });
})();
