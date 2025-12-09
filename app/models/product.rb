# app/models/product.rb
class Product < ApplicationRecord
  belongs_to :category, optional: true
  has_many :order_items, dependent: :destroy

  validates :name, presence: true
  validates :price_cents,
            numericality: { greater_than_or_equal_to: 0 },
            allow_nil: true

  def price_real
    return 0 if price_cents.nil?
    price_cents / 100.0
  end

  def price_real_formatado
    "R$ #{'%.2f' % price_real}".gsub('.', ',')
  end
end
