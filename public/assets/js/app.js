// shared JS helpers

// Animate top-bar dropdowns out before Bootstrap completes the hide action.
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

// Send the CSRF token with every fetch() POST:
//   fetch(url, { method: 'POST', headers: csrfHeaders(), body: formData })
function csrfHeaders(extra = {}) {
  const token =
    document.querySelector('meta[name="csrf-token"]')?.content ?? "";
  return {
    "X-CSRF-TOKEN": token,
    "X-Requested-With": "XMLHttpRequest",
    ...extra,
  };
}

// Global slow-operation indicator for AJAX fetches.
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

// Allow outside clicks to close modals that were configured with a static backdrop.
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

// Custom confirmation dialog
// Can be used two ways:
// 1. confirm('message', callback) - shows modal and calls callback on confirm
// 2. onsubmit="return confirm('message')" - shows modal and submits form if confirmed
function confirm(message, onConfirm, onCancel = null) {
  // Handle onsubmit usage - when called without callback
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
  return false; // Prevent default form submission
}

// Sidebar menu button (top bar, left).
// Desktop: switch between the full sidebar and the icon-only rail, remembered
// in localStorage. Clicking a group icon in the rail expands the sidebar and
// opens that group.
// Below 1200px: slide the sidebar in over the content (same breakpoint as style.css).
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

  // The content area changes width with the sidebar; tell width-dependent
  // widgets (charts, map) once the slide has finished
  document.getElementById("appSidebar")?.addEventListener("transitionend", (e) => {
    // Rows animate their width too; only react to the sidebar itself
    if (e.propertyName === "width" && e.target === e.currentTarget) window.dispatchEvent(new Event("resize"));
  });

  // Rail: a group's links are hidden, so expand the sidebar and open the group
  document.querySelectorAll(".sidebar .nav-group-toggle").forEach((btn) => {
    btn.addEventListener(
      "click",
      (e) => {
        if (mobile.matches || !body.classList.contains("sidebar-collapsed")) return;
        e.preventDefault();
        e.stopPropagation(); // keep Bootstrap from toggling it closed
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
      true, // capture: run before Bootstrap's own click handler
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

  // Animate the desktop hide/show only after the first paint, so restoring a
  // collapsed sidebar on page load doesn't slide
  requestAnimationFrame(() =>
    requestAnimationFrame(() => body.classList.add("sidebar-anim")),
  );
  syncAria();
})();

// Page slide-up (see .page-anim in style.css): once the page content or panels
// have finished sliding, drop the class so temporary clipping cannot affect
// sticky elements, dropdowns or modals inside the page.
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
  setTimeout(done, 1500); // fallback if animationend never fires
})();

// Escape HTML to prevent XSS
function escapeHtml(text) {
  const div = document.createElement("div");
  div.textContent = text;
  return div.innerHTML;
}

// Filter bars: dropdowns submit immediately; the search box submits on Enter.
// Empty fields are left out of the URL so shared links stay short (?status=active).
document.querySelectorAll("form[data-auto-submit]").forEach((form) => {
  form.addEventListener("submit", () => {
    form.querySelectorAll("input[name], select[name]").forEach((el) => {
      if (el.value === "") {
        el.disabled = true;
      }
    });
  });
  form
    .querySelectorAll("select")
    .forEach((sel) =>
      sel.addEventListener("change", () => form.requestSubmit()),
    );
});

// Submit buttons: while a form is on its way, disable the button that sent it
// and show a small spinner in place of its contents (.is-loading in style.css;
// the button keeps its width, so nothing nearby moves). Runs after every other
// submit handler, and only if none of them cancelled the submit (e.g. a
// confirmation modal), so a cancelled form never gets stuck.
// Opt out with data-no-loading; duplicate-guard forms handle this themselves.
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

// Back button can restore a page from memory with buttons still loading
window.addEventListener("pageshow", (e) => {
  if (!e.persisted) return;
  document.querySelectorAll(".is-loading").forEach((btn) => setButtonLoading(btn, false));
});

// Successful feedback is visible long enough to notice, then closes cleanly.
document.querySelectorAll(".app-content > .alert").forEach((alert) => {
  if (alert.classList.contains("alert-danger")) return;
  window.setTimeout(() => {
    if (window.bootstrap) bootstrap.Alert.getOrCreateInstance(alert).close();
  }, 5000);
});

// Close the mobile navigation after a destination is selected.
document.querySelectorAll(".sidebar a.nav-link-item").forEach((link) => {
  link.addEventListener("click", () => {
    if (window.matchMedia("(max-width: 1199px)").matches) {
      document.body.classList.remove("sidebar-open");
    }
  });
});

// Sliding page highlight: clicking a sidebar link slides the highlight from
// the current row up or down to the clicked one while the page opens. The
// slide is a transform-only transition, so the browser keeps animating it
// while the next page loads; that page then shows its highlight on the row.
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
  // Back button may restore this page from memory mid-slide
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
      if (!current.offsetParent || !link.offsetParent) return; // hidden row (closed group)
      e.preventDefault();

      // The highlight is the row's ::after, which reaches past the row to the
      // sidebar edges; copy its size and colour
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

      // Text and icon colours cross-fade from the old row to the new one;
      // the moving copy draws the background and marker meanwhile
      target = link;
      current.classList.remove("active");
      current.classList.add("is-arriving"); // its background leaves with the copy
      link.classList.add("active", "is-arriving");

      const dy = link.offsetTop - current.offsetTop;
      void ghost.offsetWidth; // start from the current row
      ghost.style.transform = "translate3d(0, " + dy + "px, 0)";

      // Open the page right away: wait only until the slide's first frame is
      // drawn, so it keeps running while the next page loads
      requestAnimationFrame(() =>
        requestAnimationFrame(() => {
          if (ghost) window.location.href = link.href;
        }),
      );
    });
  });
})();

// Slide the active report highlight between directory entries.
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
