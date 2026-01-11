namespace :orders do
  desc "Run the daily purchase order planning logic"
  task plan: :environment do
    Rails.logger.info "Starting daily purchase order planning..."
    puts "Running PurchaseOrderPlanner..."
    
    # Call the service
    po = PurchaseOrderPlanner.new.call
    
    if po
      puts "Done. Created PO ##{po.id} for #{po.quantity} units."
    else
      puts "Done. No new order created."
    end
    Rails.logger.info "Finished daily purchase order planning."
  end
end
