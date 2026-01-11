class PurchaseOrder < ApplicationRecord
  # Tracks orders sent to vendor.
  
  validates :po_date, presence: true
  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :status, presence: true, inclusion: { in: %w[pending received cancelled] }

  scope :pending, -> { where(status: 'pending') }
end
