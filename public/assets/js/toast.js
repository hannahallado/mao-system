// Toast notifications (top-right). Server flash messages are shown
// automatically (see views/partials/toasts.php); scripts can call:
//
//   Toast.success("Profile saved.");
//   Toast.error("Could not save.", { title: "Save failed", duration: 10000 });
//   Toast.show({ type: "warning", title: "Heads up", message: "...", duration: 0 }); // 0 = stays until closed
//   Toast.configure({ durations: { success: 4000 }, pauseOnHover: false, max: 4 });
//
// Accessibility: success/info toasts are role="status" (polite), warning/error
// are role="alert" (assertive). Text is filled in after the toast is in the
// page, so screen readers announce it. The close button works with mouse and
// keyboard; Escape closes the focused toast. Hovering or focusing a toast
// pauses its timer (and its progress bar).
(function () {
  "use strict";

  const TYPES = {
    success: { title: "Success", icon: "check-circle-fill", role: "status" },
    info: { title: "Information", icon: "info-circle-fill", role: "status" },
    warning: { title: "Warning", icon: "exclamation-triangle-fill", role: "alert" },
    error: { title: "Error", icon: "x-octagon-fill", role: "alert" },
  };
  const ALIASES = { danger: "error", notice: "info" };

  const config = {
    durations: { success: 4000, info: 4000, warning: 5500, error: 6500 },
    pauseOnHover: true,
    max: 5, // older toasts close when more than this are open
  };

  const reduceMotion = window.matchMedia("(prefers-reduced-motion: reduce)");
  let stack = null;

  function getStack() {
    if (stack) return stack;
    stack = document.createElement("section");
    stack.className = "mao-toasts";
    stack.setAttribute("aria-label", "Notifications");
    document.body.appendChild(stack);
    placeStack();
    window.addEventListener("resize", placeStack);
    return stack;
  }

  // Sit just under the top bar when there is one
  function placeStack() {
    const header = document.querySelector(".app-header");
    stack.style.setProperty("--toast-top", (header ? header.getBoundingClientRect().bottom : 0) + 12 + "px");
  }

  function el(tag, className, attrs) {
    const node = document.createElement(tag);
    if (className) node.className = className;
    Object.entries(attrs || {}).forEach(([k, v]) => node.setAttribute(k, v));
    return node;
  }

  function show(options) {
    const opts = typeof options === "string" ? { message: options } : { ...options };
    const type = TYPES[opts.type] ? opts.type : ALIASES[opts.type] || "info";
    const def = TYPES[type];
    const duration = Number.isFinite(opts.duration) ? Math.max(0, opts.duration) : config.durations[type];
    const pauseOnHover = opts.pauseOnHover ?? config.pauseOnHover;

    const item = el("div", "mao-toast mao-toast-" + type + " is-entering", {
      role: def.role,
      "aria-live": def.role === "alert" ? "assertive" : "polite",
      "aria-atomic": "true",
    });
    const clip = el("div", "mao-toast-clip");
    const card = el("div", "mao-toast-card");
    const icon = el("span", "mao-toast-icon", { "aria-hidden": "true" });
    icon.appendChild(el("i", "bi bi-" + def.icon));
    const body = el("div", "mao-toast-body");
    const title = el("p", "mao-toast-title");
    const message = el("p", "mao-toast-message");
    body.append(title, message);
    const close = el("button", "mao-toast-close", { type: "button", "aria-label": "Dismiss notification" });
    close.appendChild(el("i", "bi bi-x-lg", { "aria-hidden": "true" }));
    card.append(icon, body, close);

    let bar = null;
    if (duration > 0) {
      const track = el("div", "mao-toast-progress", { "aria-hidden": "true" });
      bar = el("span");
      bar.style.animationDuration = duration + "ms";
      track.appendChild(bar);
      card.appendChild(track);
    }
    clip.appendChild(card);
    item.appendChild(clip);

    const host = getStack();
    host.prepend(item); // newest on top

    // Fill the text a moment after the live region is in the page, so screen
    // readers announce it (a timer, so it also fills in a background tab)
    setTimeout(() => {
      title.textContent = opts.title || def.title;
      message.textContent = opts.message || "";
      if (!opts.message) message.hidden = true;
    }, 60);

    // Enter: grow the slot (others slide down), then slide in from the edge
    void item.offsetWidth;
    requestAnimationFrame(() => item.classList.remove("is-entering"));
    item.addEventListener(
      "transitionend",
      (e) => {
        if (e.target === item) item.classList.add("is-shown");
      },
      { once: true },
    );

    // Timer = the progress bar animation; pausing the bar pauses the timer
    let hovered = false;
    let focused = false;
    const syncPause = () =>
      item.classList.toggle("is-paused", (pauseOnHover && (hovered || focused)) || document.hidden);
    if (bar) {
      bar.addEventListener("animationend", () => dismiss(item));
      item.addEventListener("mouseenter", () => {
        hovered = true;
        syncPause();
      });
      item.addEventListener("mouseleave", () => {
        hovered = false;
        syncPause();
      });
      item.addEventListener("focusin", () => {
        focused = true;
        syncPause();
      });
      item.addEventListener("focusout", (e) => {
        if (item.contains(e.relatedTarget)) return;
        focused = false;
        syncPause();
      });
      item._syncPause = syncPause;
    }

    close.addEventListener("click", () => dismiss(item));
    item.addEventListener("keydown", (e) => {
      if (e.key === "Escape") {
        e.stopPropagation(); // don't also close a modal underneath
        dismiss(item);
      }
    });

    // Keep the stack short
    const open = host.querySelectorAll(".mao-toast:not(.is-leaving)");
    for (let i = config.max; i < open.length; i++) dismiss(open[i]);

    return item;
  }

  function dismiss(item) {
    if (!item || !item.isConnected || item.classList.contains("is-leaving")) return;
    // Don't strand keyboard users: move focus to the next toast or the page
    if (item.contains(document.activeElement)) {
      const next = [...stack.querySelectorAll(".mao-toast:not(.is-leaving)")].find((t) => t !== item);
      (next?.querySelector(".mao-toast-close") || document.getElementById("main-content") || document.body).focus?.();
    }
    item.classList.remove("is-shown");
    item.classList.add("is-leaving");
    let removed = false;
    const remove = () => {
      if (removed) return;
      removed = true;
      item.remove();
    };
    if (reduceMotion.matches) {
      setTimeout(remove, 160);
      return;
    }
    // Removed once the slot has collapsed (the card slides out first)
    item.addEventListener("transitionend", (e) => {
      if (e.target === item && e.propertyName === "grid-template-rows") remove();
    });
    setTimeout(remove, 700); // fallback
  }

  function clear() {
    stack?.querySelectorAll(".mao-toast").forEach(dismiss);
  }

  function configure(options) {
    if (options?.durations) Object.assign(config.durations, options.durations);
    if (typeof options?.pauseOnHover === "boolean") config.pauseOnHover = options.pauseOnHover;
    if (Number.isInteger(options?.max) && options.max > 0) config.max = options.max;
  }

  // Background tab: hold every timer so messages aren't missed
  document.addEventListener("visibilitychange", () => {
    stack?.querySelectorAll(".mao-toast").forEach((t) => t._syncPause?.());
  });

  const shortcut = (type) => (message, opts) => show({ ...(opts || {}), type, message });
  window.Toast = {
    show,
    dismiss,
    clear,
    configure,
    success: shortcut("success"),
    info: shortcut("info"),
    warning: shortcut("warning"),
    error: shortcut("error"),
  };

  // Server flash messages (views/partials/toasts.php)
  function showFlashes() {
    const data = document.getElementById("flashToasts");
    if (!data) return;
    let list = [];
    try {
      list = JSON.parse(data.textContent || "[]");
    } catch (e) {}
    data.remove();
    // Short delay so they arrive after the page's own entrance animation
    list.forEach((f, i) => setTimeout(() => show(f), 250 + i * 120));
  }
  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", showFlashes);
  } else {
    showFlashes();
  }
})();
