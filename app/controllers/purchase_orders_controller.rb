class PurchaseOrdersController < ApplicationController
  def new
    @purchase_order = PurchaseOrder.new
    
    planner = PurchaseOrderPlanner.new
    @inventory = Inventory.first
    if @inventory
      sales_window = 90
      total_sales = Sale.recent(sales_window).sum(:quantity)
      avg_sales = total_sales.to_f / sales_window
      lead_time_demand = (avg_sales * @inventory.lead_time_days).round
      target_stock = (lead_time_demand + @inventory.safety_stock)
      net_position = @inventory.stock_quantity + PurchaseOrder.pending.sum(:quantity)
      
      suggested_qty = [target_stock - net_position, 0].max
      if suggested_qty > 0
        @purchase_order.quantity = suggested_qty
        @purchase_order.product_name = "Primary Product" # Default
        @purchase_order.vendor_name = "Primary Vendor"   # Default
        @purchase_order.expected_delivery_date = Date.today + @inventory.lead_time_days.days
        @suggestion_message = "Based on current stock (#{net_position}) vs target (#{target_stock}), we recommend ordering #{suggested_qty} units."
      end
    end
  end

  def create
    @purchase_order = PurchaseOrder.new(purchase_order_params)
    @purchase_order.po_date = Date.today
    @purchase_order.status = 'pending'

    if @purchase_order.save
      redirect_to root_path, notice: "Purchase Order created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def purchase_order_params
    params.require(:purchase_order).permit(:product_name, :vendor_name, :quantity, :expected_delivery_date)
  end

end
