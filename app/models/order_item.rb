class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product

  # subtotal em decimal
  def subtotal
    (unit_price || 0) * quantity
  end
end
