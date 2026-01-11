class AddProductAndVendorToPurchaseOrders < ActiveRecord::Migration[8.1]
  def change
    add_column :purchase_orders, :product_name, :string, default: "Primary Product"
    add_column :purchase_orders, :vendor_name, :string, default: "Primary Vendor"
  end
end
