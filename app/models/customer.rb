class Customer < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :orders

  # Garantir que admin? funciona mesmo se admin for nil
  def admin?
    self.admin == true
  end
end
