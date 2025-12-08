class ConvertCentsToDecimal < ActiveRecord::Migration[7.1]
  def change
    # Produtos
    remove_column :products, :price_cents, :integer, default: 0
    add_column :products, :price, :decimal, precision: 10, scale: 2, default: 0

    # Itens do Pedido
    remove_column :order_items, :unit_price_cents, :integer, default: 0
    add_column :order_items, :unit_price, :decimal, precision: 10, scale: 2, default: 0

    # Pedidos
    remove_column :orders, :total, :decimal rescue nil
    remove_column :orders, :total_cents, :integer rescue nil
    add_column :orders, :total, :decimal, precision: 10, scale: 2, default: 0
  end
end
