class CreateOrders < ActiveRecord::Migration[7.1]
  def change
    create_table :orders do |t|
      t.references :customer, null: false, foreign_key: true
      t.decimal :total, precision: 10, scale: 2, default: 0
      t.timestamps
    end
  end
end
class CreateOrders < ActiveRecord::Migration[7.1]
def change
create_table :orders do |t|
t.references :customer, null: false, foreign_key: true
t.decimal :total, precision: 10, scale: 2, default: 0, null: false
t.string :status, default: "pending"

```
  t.timestamps
end
```

end
end
