class CreatePurchaseOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :purchase_orders do |t|
      t.date :po_date, null: false
      t.integer :quantity, null: false
      t.string :status, default: "pending"
      t.date :expected_delivery_date

      t.timestamps
    end
    add_index :purchase_orders, :po_date
  end
end
