class AddAdminToCustomers < ActiveRecord::Migration[7.1]
  def change
    add_column :customers, :admin, :boolean, default: false
  end
end
