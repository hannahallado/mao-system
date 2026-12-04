(function () {
  function initialize(form) {
    const livelihood = form.querySelector('[name="livelihood_type"]');
    if (!livelihood || form.dataset.profileAddressesReady) return;
    form.dataset.profileAddressesReady = "1";
    const fishrField = form.querySelector("#fishrFieldWrap");

    function update() {
      const type = livelihood.value;
      if (fishrField) {
        fishrField.style.display = type === "fisherfolk" || type === "both" ? "" : "none";
      }
      form.querySelectorAll("[data-livelihood-address]").forEach((section) => {
        const category = section.dataset.livelihoodAddress;
        const visible = category === "farmer"
          ? type === "farmer" || type === "both"
          : type === "fisherfolk" || type === "both";
        section.hidden = !visible;
        section.querySelectorAll("input, select, textarea").forEach((field) => {
          field.disabled = !visible;
          field.required = visible && field.name.endsWith("_barangay_id");
        });
      });
    }

    livelihood.addEventListener("change", update);
    update();
  }

  window.initProfileAddressForm = initialize;
  document.addEventListener("DOMContentLoaded", () => {
    document.querySelectorAll("form").forEach(initialize);
  });
})();
