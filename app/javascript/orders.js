document.addEventListener("turbo:load", () => {
  const addItemBtn = document.getElementById("add-item-btn");
  const container = document.getElementById("items-container");

  if (!addItemBtn || !container) return;

  addItemBtn.addEventListener("click", () => {
    const index = container.children.length;

    fetch(`/orders/new_item?index=${index}`)
      .then(response => response.text())
      .then(html => {
        container.insertAdjacentHTML("beforeend", html);
        attachRemoveEvents();
      });
  });

  function attachRemoveEvents() {
    document.querySelectorAll(".remove-item-btn").forEach(btn => {
      btn.onclick = () => btn.closest(".order-item").remove();
    });
  }

  attachRemoveEvents();
});
