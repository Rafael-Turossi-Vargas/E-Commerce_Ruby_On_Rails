class FixOrderItemsTable < ActiveRecord::Migration[7.1]
def change
change_column :order_items, :quantity, :integer, default: 1, null: false
change_column :order_items, :unit_price_cents, :integer, default: 0, null: false
end
end
