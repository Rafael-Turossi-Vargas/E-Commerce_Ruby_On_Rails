class ConvertTotalToDecimalInOrders < ActiveRecord::Migration[7.1]
  def change
    change_column :orders, :total, :decimal, precision: 10, scale: 2
  end
end
