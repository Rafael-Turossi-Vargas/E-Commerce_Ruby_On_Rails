class Order < ApplicationRecord
  belongs_to :customer
  has_many :order_items, dependent: :destroy

  before_save :calculate_total

  def calculate_total
    self.total = order_items.sum(&:subtotal)
  end

  def total_real
    ActionController::Base.helpers.number_to_currency(
      total,
      unit: "R$ ",
      separator: ",",
      delimiter: "."
    )
  end
end
