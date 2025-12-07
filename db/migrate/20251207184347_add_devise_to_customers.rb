class AddDeviseToCustomers < ActiveRecord::Migration[7.1]
  def up
    change_table :customers do |t|
      # Removemos email e encrypted_password porque já existem
      t.string   :reset_password_token
      t.datetime :reset_password_sent_at
      t.datetime :remember_created_at

      # Caso você queira usar trackable (opcional)
      # t.integer  :sign_in_count, default: 0, null: false
      # t.datetime :current_sign_in_at
      # t.datetime :last_sign_in_at
      # t.string   :current_sign_in_ip
      # t.string   :last_sign_in_ip
    end

    add_index :customers, :reset_password_token, unique: true
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
