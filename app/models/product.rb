class Product < ApplicationRecord
  # Relacionamentos
  belongs_to :category, optional: true   # optional: true para evitar erro se categoria for nula
  has_many :order_items, dependent: :destroy

  # Validações básicas
  validates :name, presence: true
  validates :price_cents,
            numericality: { greater_than_or_equal_to: 0 },
            allow_nil: true

  # Converte centavos -> reais (float)
  def price_real
    return 0 if price_cents.nil?
    price_cents / 100.0
  end

  # Formata em Real brasileiro (R$ 150,00)
  def price_real_formatado
    "R$ #{'%.2f' % price_real}".gsub('.', ',')
  end
end
