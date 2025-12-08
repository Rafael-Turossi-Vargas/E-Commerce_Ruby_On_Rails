class Product < ApplicationRecord
  # Relacionamentos
  belongs_to :category, optional: true
  has_many :order_items, dependent: :destroy

  # Validações
  validates :name, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  # Retorna o preço como número decimal seguro
  def price_value
    price || 0
  end

  # Formata o preço em reais — PARA USO NAS VIEWS
  def price_formatted
    "R$ #{format('%.2f', price_value).gsub('.', ',')}"
  end
end
