class Admin::OrdersController < ApplicationController
  before_action :authenticate_customer!
  before_action :require_admin

  def index
    @orders = Order.includes(:customer).order(id: :desc)
  end

  def show
    @order = Order.find(params[:id])
  end

  private

  def require_admin
    redirect_to root_path, alert: "Acesso negado!" unless current_customer.admin?
  end
end
