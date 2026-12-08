

(function () {
  const dropdowns = document.querySelectorAll(".app-header-right .dropdown");
  if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) return;

  dropdowns.forEach((dropdown) => {
    let closing = false;
    let completingHide = false;

    dropdown.addEventListener("hide.bs.dropdown", (event) => {
      if (completingHide) {
        completingHide = false;
        return;
      }

      const menu = dropdown.querySelector(".dropdown-menu");
      const toggle = dropdown.querySelector('[data-bs-toggle="dropdown"]');
      if (!menu || !toggle) return;

      event.preventDefault();
      if (closing) return;

      closing = true;
      menu.classList.add("is-sliding-up");

      let timeout;
      const finish = () => {
        if (!closing) return;
        closing = false;
        window.clearTimeout(timeout);
        menu.removeEventListener("animationend", onAnimationEnd);
        menu.classList.remove("is-sliding-up");
        completingHide = true;
        bootstrap.Dropdown.getOrCreateInstance(toggle).hide();
      };
      const onAnimationEnd = (animationEvent) => {
        if (animationEvent.target === menu) finish();
      };

      menu.addEventListener("animationend", onAnimationEnd);
      timeout = window.setTimeout(finish, 180);
    });
  });
})();


function csrfHeaders(extra = {}) {
  const token =
    document.querySelector('meta[name="csrf-token"]')?.content ?? "";
  return {
    "X-CSRF-TOKEN": token,
    "X-Requested-With": "XMLHttpRequest",
    ...extra,
  };
}


(function () {
  const trackers = new WeakMap();

  function snapshot(form) {
    return JSON.stringify(
      Array.from(form.elements)
        .filter(
          (field) =>
            (field instanceof HTMLInputElement ||
              field instanceof HTMLSelectElement ||
              field instanceof HTMLTextAreaElement) &&
            field.name &&
            field.name !== "_csrf" &&
            !["button", "reset", "submit"].includes(field.type),
        )
        .map((field) => {
          if (field.type === "file") {
            return [
              field.name,
              Array.from(field.files || []).map((file) => [
                file.name,
                file.size,
                file.type,
                file.lastModified,
              ]),
            ];
          }
          if (field.type === "checkbox" || field.type === "radio") {
            return [field.name, field.type, field.value, field.checked];
          }
          if (field instanceof HTMLSelectElement && field.multiple) {
            return [field.name, Array.from(field.selectedOptions, (option) => option.value)];
          }
          return [field.name, field.value];
        }),
    );
  }

  window.setModalSaveChangesTracking = (form, enabled) => {
    if (!(form instanceof HTMLFormElement)) return;

    let tracker = trackers.get(form);
    if (!tracker) {
      const submit = form.querySelector(
        '[data-role="submit"], button[type="submit"], input[type="submit"]',
      );
      if (!submit) return;

      tracker = {
        submit,
        active: false,
        baseline: "",
        update() {
          if (!this.active) return;
          this.submit.disabled = snapshot(form) === this.baseline;
        },
      };
      trackers.set(form, tracker);
      form.addEventListener("input", () => tracker.update());
      form.addEventListener("change", () => tracker.update());
      form.addEventListener("click", (event) => {
        const control =
          event.target instanceof Element ? event.target.closest("button, input") : null;
        if (control?.type === "submit") return;
        requestAnimationFrame(() => tracker.update());
      });
      form.addEventListener("reset", () => requestAnimationFrame(() => tracker.update()));
    }

    tracker.active = Boolean(enabled);
    if (!tracker.active) {
      tracker.submit.disabled = false;
      return;
    }

    tracker.baseline = snapshot(form);
    tracker.update();
  };
})();


const systemLoadingBar = document.createElement("div");
systemLoadingBar.className = "system-loading-bar";
systemLoadingBar.setAttribute("aria-hidden", "true");
document.addEventListener("DOMContentLoaded", () => {
  document.body.appendChild(systemLoadingBar);
});
if (!document.body.contains(systemLoadingBar)) {
  document.body.appendChild(systemLoadingBar);
}
let activeFetches = 0;
const nativeFetch = window.fetch.bind(window);
window.fetch = async (...args) => {
  activeFetches++;
  document.body.classList.add("is-loading");
  systemLoadingBar.classList.add("is-active");
  try {
    return await nativeFetch(...args);
  } finally {
    activeFetches = Math.max(0, activeFetches - 1);
    if (activeFetches === 0) {
      window.setTimeout(() => {
        if (activeFetches === 0) {
          document.body.classList.remove("is-loading");
          systemLoadingBar.classList.remove("is-active");
        }
      }, 180);
    }
  }
};


(function () {
  document.addEventListener("click", (event) => {
    const modalEl = event.target;
    if (
      !(modalEl instanceof HTMLElement) ||
      !modalEl.matches(".modal.show") ||
      modalEl.getAttribute("data-bs-backdrop") !== "static"
    ) {
      return;
    }

    const modal = bootstrap.Modal.getInstance(modalEl);
    if (!modal) return;
    event.preventDefault();
    event.stopImmediatePropagation();
    modal.hide();
  }, true);
})();


function confirm(message, onConfirm, onCancel = null) {

  const isFormSubmit = typeof onConfirm !== "function";
  const form = isFormSubmit ? event?.target : null;

  const modal = document.createElement("div");
  modal.className = "modal fade confirmation-modal";
  modal.setAttribute("role", "dialog");
  modal.setAttribute("tabindex", "-1");
  modal.innerHTML = `
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Confirm Action</h5>
                    <button type="button" class="x-close-btn" data-bs-dismiss="modal" aria-label="Close"><span class="bar"></span><span class="bar"></span></button>
                </div>
                <div class="modal-body confirmation-prompt-body">
                    <span class="confirmation-prompt-icon" aria-hidden="true"><i class="bi bi-question-circle"></i></span>
                    <p class="confirmation-prompt-text">${escapeHtml(message)}</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn-pill btn-pill-outline" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn-pill btn-pill-danger" id="confirm-btn">Confirm</button>
                </div>
            </div>
        </div>
    `;

  document.body.appendChild(modal);
  const bsModal = new bootstrap.Modal(modal);
  let confirmed = false;

  modal.querySelector("#confirm-btn").addEventListener("click", () => {
    confirmed = true;
    bsModal.hide();
  });

  modal.addEventListener("hidden.bs.modal", () => {
    document.body.removeChild(modal);
    if (confirmed) {
      if (typeof onConfirm === "function") {
        onConfirm();
      } else if (form) {
        form.submit();
      }
    } else if (onCancel) {
      onCancel();
    }
  });

  bsModal.show();
  return false;
}


(function () {
  const toggle = document.getElementById("sidebarToggle");
  const backdrop = document.getElementById("sidebarBackdrop");
  if (!toggle) return;
  const mobile = window.matchMedia("(max-width: 1199px)");
  const body = document.body;

  function syncAria() {
    const open = mobile.matches
      ? body.classList.contains("sidebar-open")
      : !body.classList.contains("sidebar-collapsed");
    toggle.setAttribute("aria-expanded", open ? "true" : "false");
  }

  toggle.addEventListener("click", () => {
    if (mobile.matches) {
      body.classList.toggle("sidebar-open");
    } else {
      const collapsed = body.classList.toggle("sidebar-collapsed");
      try {
        localStorage.setItem("mao_sidebar", collapsed ? "collapsed" : "open");
      } catch (e) {}
    }
    syncAria();
  });


  document.getElementById("appSidebar")?.addEventListener("transitionend", (e) => {

    if (e.propertyName === "width" && e.target === e.currentTarget) window.dispatchEvent(new Event("resize"));
  });


  document.querySelectorAll(".sidebar .nav-group-toggle").forEach((btn) => {
    btn.addEventListener(
      "click",
      (e) => {
        if (mobile.matches || !body.classList.contains("sidebar-collapsed")) return;
        e.preventDefault();
        e.stopPropagation();
        body.classList.remove("sidebar-collapsed");
        try {
          localStorage.setItem("mao_sidebar", "open");
        } catch (err) {}
        syncAria();
        const target = document.querySelector(btn.dataset.bsTarget);
        if (target && window.bootstrap) {
          bootstrap.Collapse.getOrCreateInstance(target, { toggle: false }).show();
        }
      },
      true,
    );
  });

  backdrop?.addEventListener("click", () => {
    body.classList.remove("sidebar-open");
    syncAria();
  });

  document.addEventListener("keydown", (e) => {
    if (e.key === "Escape" && body.classList.contains("sidebar-open")) {
      body.classList.remove("sidebar-open");
      syncAria();
      toggle.focus();
    }
  });

  mobile.addEventListener("change", () => {
    body.classList.remove("sidebar-open");
    syncAria();
  });


  requestAnimationFrame(() =>
    requestAnimationFrame(() => body.classList.add("sidebar-anim")),
  );
  syncAria();
})();


(function () {
  const content = document.querySelector(".app-content");
  const done = () => document.body.classList.remove("page-anim", "page-sidebar-nav");
  if (!content || window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
    done();
    return;
  }
  const animations = content
    .getAnimations({ subtree: true })
    .filter((animation) => animation.animationName === "pageContentUp");
  if (animations.length === 0) {
    done();
    return;
  }
  Promise.allSettled(animations.map((animation) => animation.finished)).then(done);
  setTimeout(done, 2000);
})();


(function () {
  const updates = new WeakMap();
  const sizeObserver =
    "ResizeObserver" in window
      ? new ResizeObserver((entries) => {
          entries.forEach((entry) => {
            const nav =
              entry.target instanceof Element && entry.target.matches(".nav-tabs")
                ? entry.target
                : entry.target.closest(".nav-tabs");
            const update = nav && updates.get(nav);
            if (update) update();
          });
        })
      : null;

  function initializeTabList(nav) {
    if (updates.has(nav)) return;

    nav.classList.add("has-tab-indicator");

    const update = (selectedLink) => {
      const activeLink =
        selectedLink instanceof Element && selectedLink.matches(".nav-link")
          ? selectedLink
          : nav.querySelector(".nav-link.active");
      if (!activeLink) return;

      const navRect = nav.getBoundingClientRect();
      const linkRect = activeLink.getBoundingClientRect();
      nav.style.setProperty("--tab-indicator-width", `${linkRect.width}px`);
      nav.style.setProperty(
        "--tab-indicator-x",
        `${linkRect.left - navRect.left + nav.scrollLeft}px`,
      );
    };

    updates.set(nav, update);
    update();
    void nav.offsetWidth;
    requestAnimationFrame(() => nav.classList.add("tab-indicator-ready"));
    if (sizeObserver) {
      sizeObserver.observe(nav);
      nav.querySelectorAll(".nav-link").forEach((link) => sizeObserver.observe(link));
    }

    nav.addEventListener("click", (event) => {
      const link =
        event.target instanceof Element ? event.target.closest(".nav-link") : null;
      if (link && nav.contains(link)) update(link);
    });

    nav.addEventListener("shown.bs.tab", (event) => {
      if (event.target instanceof Element && nav.contains(event.target)) {
        update(event.target);
      }
    });
  }

  function initializeWithin(node) {
    if (!(node instanceof Element)) return;
    if (node.matches(".nav-tabs")) initializeTabList(node);
    node.querySelectorAll(".nav-tabs").forEach(initializeTabList);
  }

  document.querySelectorAll(".nav-tabs").forEach(initializeTabList);

  const observer = new MutationObserver((mutations) => {
    mutations.forEach((mutation) => {
      mutation.addedNodes.forEach(initializeWithin);
    });
  });
  observer.observe(document.body, { childList: true, subtree: true });

  window.addEventListener("resize", () => {
    document.querySelectorAll(".nav-tabs.has-tab-indicator").forEach((nav) => {
      const update = updates.get(nav);
      if (update) update();
    });
  });
})();


(function () {
  const reduceMotion = window.matchMedia("(prefers-reduced-motion: reduce)");
  const cleanups = new WeakMap();

  function slideIn(element, className) {
    const previousCleanup = cleanups.get(element);
    if (previousCleanup) {
      element.removeEventListener("animationend", previousCleanup);
      cleanups.delete(element);
    }

    element.classList.remove(className);
    if (reduceMotion.matches) return;

    void element.offsetWidth;
    element.classList.add(className);
    const finish = (animationEvent) => {
      if (animationEvent.target !== element || animationEvent.animationName !== "pageContentUp") return;
      element.classList.remove(className);
      element.removeEventListener("animationend", finish);
      cleanups.delete(element);
    };
    cleanups.set(element, finish);
    element.addEventListener("animationend", finish);
  }

  document.addEventListener("shown.bs.tab", (event) => {
    const tab = event.target;
    if (!(tab instanceof Element) || !tab.matches('[data-bs-toggle="tab"]')) return;

    const selector = tab.getAttribute("data-bs-target");
    if (!selector || !selector.startsWith("#")) return;

    const pane = document.getElementById(selector.slice(1));
    if (pane && pane.classList.contains("tab-pane")) {
      slideIn(pane, "tab-pane-slide-in");
    }
  });

  document.addEventListener("show.bs.modal", (event) => {
    const modal = event.target;
    if (!(modal instanceof Element) || !modal.matches(".register-modal")) return;

    const body = modal.querySelector(".modal-body");
    if (body) slideIn(body, "modal-body-slide-in");
  });
})();


function escapeHtml(text) {
  const div = document.createElement("div");
  div.textContent = text;
  return div.innerHTML;
}


const filterRequests = new WeakMap();
const appBasePath = document.currentScript?.src
  ? new URL("../../", document.currentScript.src).pathname.replace(/\/$/, "")
  : "";

async function updateFilterResults(form, results) {
  filterRequests.get(form)?.abort();
  const controller = new AbortController();
  filterRequests.set(form, controller);

  const url = new URL(form.action, window.location.href);
  if (
    url.origin === window.location.origin &&
    appBasePath &&
    url.pathname !== appBasePath &&
    !url.pathname.startsWith(appBasePath + "/")
  ) {
    url.pathname = appBasePath + url.pathname;
  }
  const params = new URLSearchParams();
  new FormData(form).forEach((value, name) => {
    if (typeof value === "string" && value !== "") params.append(name, value);
  });
  url.search = params.toString();

  results.setAttribute("aria-busy", "true");
  results.classList.add("is-loading");
  try {
    const response = await fetch(url, {
      credentials: "same-origin",
      headers: { "X-Requested-With": "XMLHttpRequest" },
      signal: controller.signal,
    });
    if (response.redirected) {
      window.location.assign(response.url);
      return;
    }
    if (!response.ok) throw new Error("Search request failed with HTTP " + response.status);

    const page = new DOMParser().parseFromString(await response.text(), "text/html");
    const updatedResults = page.querySelector("[data-filter-results]");
    if (!updatedResults) throw new Error("Search response did not contain filter results.");

    const updatedState = {};
    const moduleRecords = page.querySelector("#moduleRecords");
    const userRecords = page.querySelector("#userRecords");
    if (moduleRecords) updatedState.moduleRecords = JSON.parse(moduleRecords.textContent || "{}");
    if (userRecords) updatedState.userRecords = JSON.parse(userRecords.textContent || "{}");

    results.innerHTML = updatedResults.innerHTML;
    if (Object.keys(updatedState).length > 0) {
      document.dispatchEvent(new CustomEvent("filterresultsupdated", { detail: updatedState }));
    }
    window.history.replaceState(
      window.history.state,
      "",
      url.pathname + url.search + window.location.hash,
    );
  } catch (error) {
    if (error.name !== "AbortError") {
      console.error("Could not refresh filter results; falling back to a full page request.", error);
      window.location.assign(url.href);
    }
  } finally {
    if (filterRequests.get(form) === controller) {
      filterRequests.delete(form);
      results.setAttribute("aria-busy", "false");
      results.classList.remove("is-loading");
    }
  }
}

document.querySelectorAll('input[type="search"]').forEach((input) => {
  if (input.closest(".organization-members-search")) return;

  const wrapper = document.createElement("span");
  wrapper.className = "search-clear-wrap";
  input.parentNode.insertBefore(wrapper, input);
  wrapper.appendChild(input);

  const clearButton = document.createElement("button");
  clearButton.type = "button";
  clearButton.className = "organization-members-clear-button";
  clearButton.setAttribute("aria-label", "Clear search");
  clearButton.innerHTML = '<span class="bar"></span><span class="bar"></span>';
  clearButton.hidden = input.value === "";
  wrapper.appendChild(clearButton);

  input.addEventListener("input", () => {
    clearButton.hidden = input.value === "";
  });
  clearButton.addEventListener("click", () => {
    input.value = "";
    clearButton.hidden = true;
    input.dispatchEvent(new Event("input", { bubbles: true }));
    input.focus();
  });
});

document.querySelectorAll("form[data-auto-submit]").forEach((form) => {
  let searchTimer;
  if (form.matches(".system-audit-filters")) {
    form.querySelector('input[type="search"]')?.addEventListener("input", () => {
      window.clearTimeout(searchTimer);
      searchTimer = window.setTimeout(() => form.requestSubmit(), 400);
    });
    form
      .querySelectorAll("select, input[type='date']")
      .forEach((input) => input.addEventListener("change", () => form.requestSubmit()));
    return;
  }

  const results = form.nextElementSibling?.matches("[data-filter-results]")
    ? form.nextElementSibling
    : null;

  form.addEventListener("submit", (event) => {
    window.clearTimeout(searchTimer);
    if (!results) {
      form.querySelectorAll("input[name], select[name]").forEach((el) => {
        if (el.value === "") el.disabled = true;
      });
      return;
    }
    event.preventDefault();
    updateFilterResults(form, results);
  });

  form.querySelectorAll('input[type="search"]').forEach((input) => {
    const scheduleSearch = () => {
      window.clearTimeout(searchTimer);
      searchTimer = window.setTimeout(() => form.requestSubmit(), 400);
    };
    input.addEventListener("input", (event) => {
      if (!event.isComposing) scheduleSearch();
    });
    input.addEventListener("compositionend", scheduleSearch);
  });

  form
    .querySelectorAll("select")
    .forEach((sel) =>
      sel.addEventListener("change", () => form.requestSubmit()),
    );
  form
    .querySelectorAll('input[type="date"]')
    .forEach((input) =>
      input.addEventListener("change", () => form.requestSubmit()),
    );
});


document.addEventListener("submit", (e) => {
  const form = e.target;
  if (!(form instanceof HTMLFormElement) || form.matches("[data-no-loading], [data-duplicate-check]")) return;
  const submitter = e.submitter || form.querySelector('[type="submit"]');
  setTimeout(() => {
    if (e.defaultPrevented || !submitter) return;
    setButtonLoading(submitter, true);
  }, 0);
});

function setButtonLoading(btn, loading) {
  btn.classList.toggle("is-loading", loading);
  btn.disabled = loading;
  if (loading) btn.setAttribute("aria-busy", "true");
  else btn.removeAttribute("aria-busy");
}


window.addEventListener("pageshow", (e) => {
  if (!e.persisted) return;
  document.querySelectorAll(".is-loading").forEach((btn) => setButtonLoading(btn, false));
});


document.querySelectorAll(".app-content > .alert").forEach((alert) => {
  if (alert.classList.contains("alert-danger")) return;
  window.setTimeout(() => {
    if (window.bootstrap) bootstrap.Alert.getOrCreateInstance(alert).close();
  }, 5000);
});


document.querySelectorAll(".sidebar a.nav-link-item").forEach((link) => {
  link.addEventListener("click", () => {
    if (window.matchMedia("(max-width: 1199px)").matches) {
      document.body.classList.remove("sidebar-open");
    }
  });
});


(function () {
  const nav = document.querySelector(".sidebar .sidebar-nav");
  if (!nav) return;
  const current = nav.querySelector("a.nav-link-item.active");
  const reduce = window.matchMedia("(prefers-reduced-motion: reduce)");
  const drawer = window.matchMedia("(max-width: 1199px)");
  let ghost = null;
  let target = null;

  function reset() {
    ghost?.remove();
    ghost = null;
    target?.classList.remove("active", "is-arriving");
    target = null;
    current?.classList.remove("is-arriving");
    current?.classList.add("active");
  }

  window.addEventListener("pageshow", (e) => {
    if (e.persisted) reset();
  });

  nav.querySelectorAll("a.nav-link-item").forEach((link) => {
    link.addEventListener("click", (e) => {
      if (e.defaultPrevented || e.button !== 0 || e.ctrlKey || e.metaKey || e.shiftKey || e.altKey) return;
      if (link === current) return;
      try {
        sessionStorage.setItem("mao_page_navigation", "sidebar");
      } catch (e) {}
      if (!current || ghost || reduce.matches || drawer.matches) return;
      if (!current.offsetParent || !link.offsetParent) return;
      e.preventDefault();


      const look = getComputedStyle(current, "::after");
      const inset = parseFloat(look.left) || 0;
      ghost = document.createElement("span");
      ghost.className = "nav-ghost";
      ghost.setAttribute("aria-hidden", "true");
      Object.assign(ghost.style, {
        left: current.offsetLeft + inset + "px",
        top: current.offsetTop + "px",
        width: current.offsetWidth - 2 * inset + "px",
        height: current.offsetHeight + "px",
        background: look.backgroundColor,
        borderRadius: look.borderRadius,
      });
      nav.prepend(ghost);


      target = link;
      current.classList.remove("active");
      current.classList.add("is-arriving");
      link.classList.add("active", "is-arriving");

      const dy = link.offsetTop - current.offsetTop;
      void ghost.offsetWidth;
      ghost.style.transform = "translate3d(0, " + dy + "px, 0)";


      requestAnimationFrame(() =>
        requestAnimationFrame(() => {
          if (ghost) window.location.href = link.href;
        }),
      );
    });
  });
})();


(function () {
  const directory = document.querySelector(".reports-sidebar");
  if (!directory) return;
  const current = directory.querySelector(".reports-sidebar-item.is-active");
  const reduce = window.matchMedia("(prefers-reduced-motion: reduce)");
  let ghost = null;
  let target = null;

  function reset() {
    ghost?.remove();
    ghost = null;
    target?.classList.remove("is-active", "is-arriving");
    target = null;
    current?.classList.remove("is-arriving");
    current?.classList.add("is-active");
  }

  window.addEventListener("pageshow", (e) => {
    if (e.persisted) reset();
  });

  directory.querySelectorAll(".reports-sidebar-item").forEach((link) => {
    link.addEventListener("click", (e) => {
      if (e.defaultPrevented || e.button !== 0 || e.ctrlKey || e.metaKey || e.shiftKey || e.altKey) return;
      if (!current || link === current || ghost || reduce.matches) return;
      if (!current.offsetParent || !link.offsetParent) return;
      e.preventDefault();

      const look = getComputedStyle(current, "::after");
      const inset = parseFloat(look.left) || 0;
      ghost = document.createElement("span");
      ghost.className = "reports-nav-ghost";
      ghost.setAttribute("aria-hidden", "true");
      Object.assign(ghost.style, {
        left: current.offsetLeft + inset + "px",
        top: current.offsetTop + "px",
        width: current.offsetWidth - 2 * inset + "px",
        height: current.offsetHeight + "px",
        background: look.backgroundColor,
        borderRadius: look.borderRadius,
      });
      directory.prepend(ghost);

      const dy = link.offsetTop - current.offsetTop;
      target = link;
      current.classList.remove("is-active");
      current.classList.add("is-arriving");
      link.classList.add("is-active", "is-arriving");

      void ghost.offsetWidth;
      ghost.style.transform = "translate3d(0, " + dy + "px, 0)";

      let navigated = false;
      const navigate = () => {
        if (navigated) return;
        navigated = true;
        window.location.href = link.href;
      };
      ghost.addEventListener("transitionend", (event) => {
        if (event.propertyName === "transform") navigate();
      });
      window.setTimeout(navigate, 500);
    });
  });
})();
