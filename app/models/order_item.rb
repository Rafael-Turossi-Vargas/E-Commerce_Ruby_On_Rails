class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product

  def subtotal
    (unit_price_cents * quantity) / 100.0
  end
end
