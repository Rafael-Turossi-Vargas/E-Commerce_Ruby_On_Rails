class Product < ApplicationRecord
  belongs_to :category
  has_many :order_items

  validates :name, presence: true
  validates :price_cents, numericality: { greater_than_or_equal_to: 0 }

  # Converte centavos → reais (float)
  def price
    price_cents / 100.0
  end

  # Exibe no formato Real brasileiro
  def price_real
    ActionController::Base.helpers.number_to_currency(
      price,
      unit: "R$ ",
      separator: ",",
      delimiter: "."
    )
  end

  # Converte reais digitados no formulário → centavos antes de salvar
  def price_real=(value)
    self.price_cents = (value.to_f * 100).to_i
  end
end
