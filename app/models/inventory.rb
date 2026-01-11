class Inventory < ApplicationRecord
  validates :stock_quantity, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :safety_stock, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :lead_time_days, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
