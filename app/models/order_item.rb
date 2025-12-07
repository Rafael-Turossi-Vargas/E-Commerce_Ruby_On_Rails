class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product

  validates :quantity, numericality: { greater_than: 0 }
  validates :unit_price_cents, numericality: { greater_than_or_equal_to: 0 }

  def subtotal_cents
    unit_price_cents * quantity
  end

  def subtotal
    subtotal_cents / 100.0
  end

  def subtotal_real
    ActionController::Base.helpers.number_to_currency(
      subtotal,
      unit: "R$ ",
      separator: ",",
      delimiter: "."
    )
  end
end
