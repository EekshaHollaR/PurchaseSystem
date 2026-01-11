class PurchaseOrderPlanner

  def call
    inventory = Inventory.first
    unless inventory
      Rails.logger.warn("PurchaseOrderPlanner: No inventory record found. Skipping.")
      return
    end

    sales_window = 90
    total_sales = Sale.where(date: sales_window.days.ago.to_date..Date.yesterday).sum(:quantity)
    average_daily_sales = total_sales.to_f / sales_window

    Rails.logger.info("PurchaseOrderPlanner: ADS calculated as #{average_daily_sales.round(2)}")


    lead_time_demand = average_daily_sales * inventory.lead_time_days
    target_stock_level = (lead_time_demand + inventory.safety_stock).ceil


    pending_stock = PurchaseOrder.pending.sum(:quantity)
    net_position = inventory.stock_quantity + pending_stock

    order_quantity = target_stock_level - net_position

    Rails.logger.info("PurchaseOrderPlanner: Net Position: #{net_position}, Target: #{target_stock_level}, Calc Qty: #{order_quantity}")

    if order_quantity > 0
      po = PurchaseOrder.create!(
        po_date: Date.today,
        quantity: order_quantity,
        status: 'pending',
        expected_delivery_date: Date.today + inventory.lead_time_days.days,
        product_name: "Primary Product",
        vendor_name: "Primary Vendor"
      )
      Rails.logger.info("PurchaseOrderPlanner: Created PO ##{po.id} for #{order_quantity} units.")
      return po
    else
      Rails.logger.info("PurchaseOrderPlanner: No order needed.")
      return nil
    end
  end
end
