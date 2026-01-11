class CreateSales < ActiveRecord::Migration[8.1]
  def change
    create_table :sales do |t|
      t.date :date, null: false
      t.integer :quantity, null: false, default: 0
      t.timestamps
    end
    add_index :sales, :date
  end
end
