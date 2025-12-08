class Order < ApplicationRecord
  belongs_to :customer
  has_many :order_items, dependent: :destroy

  accepts_nested_attributes_for :order_items, allow_destroy: true

  def calculate_total
    self.total = order_items.map(&:subtotal).sum
  end
end
