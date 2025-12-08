class ConvertUnitPriceToDecimalInOrderItems < ActiveRecord::Migration[7.1]
  def change
    change_column :order_items, :unit_price, :decimal, precision: 10, scale: 2
  end
end
