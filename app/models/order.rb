class Order < ApplicationRecord
  belongs_to :customer
  has_many :order_items, dependent: :destroy

  accepts_nested_attributes_for :order_items, allow_destroy: true

  def calculate_total
    self.total = order_items.map(&:subtotal).sum
  end

  # 🔥 Adicionar método para formatar total em reais
  def total_formatted
    return "R$ 0,00" if total.nil?
    "R$ #{format('%.2f', total).gsub('.', ',')}"
  end

  def total_formatted
  return "R$ 0,00" if total.nil?
  "R$ #{format('%.2f', total).gsub('.', ',')}"
end

end
