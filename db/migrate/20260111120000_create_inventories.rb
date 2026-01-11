class CreateInventories < ActiveRecord::Migration[8.1]
  def change
    create_table :inventories do |t|
      t.integer :stock_quantity, null: false, default: 0
      t.integer :safety_stock, null: false, default: 0
      t.integer :lead_time_days, null: false, default: 0

      t.timestamps
    end
  end
end
