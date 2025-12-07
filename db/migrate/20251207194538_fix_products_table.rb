class FixProductsTable < ActiveRecord::Migration[7.1]
  def change

    # Remove tabela customers errada (caso tenha sido criada pela migration de products)
    if table_exists?(:customers) && !column_exists?(:customers, :encrypted_password)
      drop_table :customers
    end

    # Cria tabela products caso não exista
    unless table_exists?(:products)
      create_table :products do |t|
        t.string  :name, null: false
        t.text    :description
        t.integer :price_cents, null: false, default: 0
        t.integer :stock, null: false, default: 0
        t.references :category, null: false, foreign_key: true

        t.timestamps
      end
    end

    # Se já existir, adiciona colunas faltando
    if table_exists?(:products)
      add_column :products, :price_cents, :integer, default: 0, null: false unless column_exists?(:products, :price_cents)
      add_column :products, :stock, :integer, default: 0, null: false unless column_exists?(:products, :stock)
      add_reference :products, :category, foreign_key: true unless column_exists?(:products, :category_id)
    end

  end
end
