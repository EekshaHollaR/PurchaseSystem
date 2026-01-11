class Sale < ApplicationRecord
  # Records daily sales history
  validates :date, presence: true
  validates :quantity, presence: true, numericality: { greater_than_or_equal_to: 0 }
  
  # Scope for convenient history lookup
  scope :recent, ->(days) { where(date: days.days.ago.to_date..Date.today) }
end
