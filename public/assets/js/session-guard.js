

(function () {
  const REGISTRY_KEY = "mao_open_tabs";
  const TAB_KEY = "mao_tab_id";
  const HEARTBEAT_MS = 30 * 1000;


  const STALE_MS = 3 * 60 * 1000;

  try {
    localStorage.setItem("__mao_test", "1");
    localStorage.removeItem("__mao_test");
    sessionStorage.setItem("__mao_test", "1");
    sessionStorage.removeItem("__mao_test");
  } catch (e) {
    return;
  }

  function readRegistry() {
    try {
      return JSON.parse(localStorage.getItem(REGISTRY_KEY)) || {};
    } catch (e) {
      return {};
    }
  }

  function writeRegistry(registry) {
    localStorage.setItem(REGISTRY_KEY, JSON.stringify(registry));
  }

  function liveTabs() {
    const registry = readRegistry();
    const now = Date.now();
    Object.keys(registry).forEach((id) => {
      if (now - registry[id] > STALE_MS) delete registry[id];
    });
    writeRegistry(registry);
    return registry;
  }

  function register() {
    const registry = liveTabs();
    registry[tabId] = Date.now();
    writeRegistry(registry);
  }

  function unregister() {
    const registry = readRegistry();
    delete registry[tabId];
    writeRegistry(registry);
  }

  function logout() {

    document.documentElement.style.visibility = "hidden";
    const form = document.createElement("form");
    form.method = "post";
    form.action = document.body.dataset.logoutUrl;
    const token = document.createElement("input");
    token.type = "hidden";
    token.name = "_csrf";
    token.value = document.querySelector('meta[name="csrf-token"]')?.content ?? "";
    form.appendChild(token);
    document.body.appendChild(form);
    form.submit();
  }

  let tabId = sessionStorage.getItem(TAB_KEY);
  const freshLogin = document.body.dataset.freshLogin === "1";

  if (!tabId) {
    const otherTabsOpen = Object.keys(liveTabs()).length > 0;
    if (!freshLogin && !otherTabsOpen) {
      logout();
      return;
    }
    tabId = Date.now().toString(36) + Math.random().toString(36).slice(2);
    sessionStorage.setItem(TAB_KEY, tabId);
  }

  register();
  setInterval(register, HEARTBEAT_MS);


  window.addEventListener("pagehide", unregister);

  window.addEventListener("pageshow", (e) => {
    if (e.persisted) register();
  });
})();
