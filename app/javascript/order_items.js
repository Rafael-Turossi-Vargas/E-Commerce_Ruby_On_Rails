document.addEventListener("DOMContentLoaded", () => {
  const addBtn = document.querySelector("#add-item-btn");
  const container = document.querySelector("#items-container");

  if (!addBtn || !container) return;

  addBtn.addEventListener("click", () => {
    const timestamp = new Date().getTime();

    // Constrói template de item
    const template = container.dataset.template
      .replace(/NEW_RECORD/g, timestamp);

    container.insertAdjacentHTML("beforeend", template);
  });

  // Remover item dinamicamente
  document.addEventListener("click", (e) => {
    if (e.target.classList.contains("remove-item")) {
      e.target.closest(".order-item").remove();
    }
  });
});
