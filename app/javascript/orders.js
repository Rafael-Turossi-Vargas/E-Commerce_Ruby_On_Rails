document.addEventListener("DOMContentLoaded", () => {
  const addItemBtn = document.getElementById("add-item");
  const itemsDiv = document.getElementById("items");

  if (!addItemBtn) return;

  addItemBtn.addEventListener("click", () => {
    const index = Date.now(); // id único
    const template = `
      <div class="order-item">
        <label>Produto</label>
        <select name="order[order_items_attributes][${index}][product_id]">
          ${window.productsOptions}
        </select>

        <label>Qtd</label>
        <input type="number" name="order[order_items_attributes][${index}][quantity]" min="1" value="1" />

        <label>Preço Unitário (centavos)</label>
        <input type="number" name="order[order_items_attributes][${index}][unit_price_cents]" min="1" />

        <button type="button" class="remove-item">Remover</button>
        <hr>
      </div>
    `;

    itemsDiv.insertAdjacentHTML("beforeend", template);
  });

  document.addEventListener("click", (e) => {
    if (e.target.classList.contains("remove-item")) {
      e.target.closest(".order-item").remove();
    }
  });
});
