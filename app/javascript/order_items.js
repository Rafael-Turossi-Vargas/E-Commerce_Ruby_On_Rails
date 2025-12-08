document.addEventListener("DOMContentLoaded", () => {
  const container = document.getElementById("items-container");
  if (!container) return;

  const template = container.dataset.template;
  const addBtn = document.getElementById("add-item-btn");

  addBtn.addEventListener("click", () => {
    const newItem = template.replace(/NEW_RECORD/g, Date.now());
    container.insertAdjacentHTML("beforeend", newItem);
  });

  document.addEventListener("click", (e) => {
    if (e.target.classList.contains("remove-item")) {
      const item = e.target.closest(".order-item");
      item.remove();
    }
  });
});
