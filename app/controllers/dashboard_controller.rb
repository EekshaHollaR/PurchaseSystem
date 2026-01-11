class DashboardController < ApplicationController
  def index
    @inventory = Inventory.first
    
    @recent_sales = Sale.recent(30).order(date: :desc).limit(10)

    
    @pending_orders = PurchaseOrder.pending.order(po_date: :asc)
    @recent_orders = PurchaseOrder.where.not(status: 'pending').order(po_date: :desc).limit(5)
    
    sales_window = 90
    @total_sales_90_days = Sale.recent(sales_window).sum(:quantity)
    @avg_sales = @total_sales_90_days.to_f / sales_window
    
    @suggested_order_quantity = 0           
    @net_position = 0
    @target_stock = 0
    
    if @inventory
      @lead_time_demand = (@avg_sales * @inventory.lead_time_days).round
      @target_stock = (@lead_time_demand + @inventory.safety_stock)
      @pending_quantity = @pending_orders.sum(:quantity)
      @net_position = @inventory.stock_quantity + @pending_quantity
      
      @suggested_order_quantity = [@target_stock - @net_position, 0].max
      if @suggested_order_quantity > 0
        @expected_delivery_date = Date.today + @inventory.lead_time_days.days
      end
    end
  end
end
