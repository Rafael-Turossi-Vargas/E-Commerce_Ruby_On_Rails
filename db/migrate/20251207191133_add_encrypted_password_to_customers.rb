class AddEncryptedPasswordToCustomers < ActiveRecord::Migration[8.1]
  def change
    add_column :customers, :encrypted_password, :string
  end
end
