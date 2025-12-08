class Admin::CustomersController < ApplicationController
  before_action :authenticate_customer!
  before_action :require_admin

  def index
    @customers = Customer.order(:name)
  end

  def destroy
  customer = Customer.find(params[:id])

  if customer.orders.exists?
    redirect_to admin_customers_path, alert: "Este cliente possui pedidos e não pode ser excluído."
    return
  end

  customer.destroy
  redirect_to admin_customers_path, notice: "Cliente excluído com sucesso."
end

  private

  def require_admin
    unless current_customer&.admin?
      redirect_to root_path, alert: "Acesso negado!"
    end
  end
end
