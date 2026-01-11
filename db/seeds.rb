Rails.logger.info "Seeding database..."

puts "Cleaning old data..."
Inventory.destroy_all
Sale.destroy_all
PurchaseOrder.destroy_all

puts "Creating Inventory..."

inventory = Inventory.create!(
  stock_quantity: 200,
  safety_stock: 75,
  lead_time_days: 14
)
puts "  Created Inventory: Stock=#{inventory.stock_quantity}, Safety=#{inventory.safety_stock}, LeadTime=#{inventory.lead_time_days}"

puts "Creating Sales Data (Last 90 Days)..."


sales_to_create = []
end_date = Date.yesterday
start_date = 90.days.ago.to_date

(start_date..end_date).each do |date|
  is_weekend = date.saturday? || date.sunday?
  
  base_qty = is_weekend ? 35 : 22

  noise = rand(-0.3..0.3)
  
  final_qty = (base_qty * (1 + noise)).round
  
  final_qty = [0, final_qty].max
  
  sales_to_create << {
    date: date,
    quantity: final_qty,
    created_at: Time.current,
    updated_at: Time.current
  }
end

Sale.insert_all(sales_to_create)
puts "  Created #{Sale.count} sales records."

puts "Seeding Done."
