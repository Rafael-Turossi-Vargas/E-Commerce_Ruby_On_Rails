module Admin
  class OrdersController < ApplicationController
    before_action :authenticate_customer!
    before_action :require_admin
    before_action :set_order, only: [:show, :destroy]

    def index
      @orders = Order.includes(:customer).order(created_at: :desc)
    end

    def show; end

    def destroy
      @order.destroy
      redirect_to admin_orders_path, notice: "Pedido removido com sucesso."
    end

    private

    def set_order
      @order = Order.find(params[:id])
    end

    def require_admin
      unless current_customer&.admin?
        redirect_to root_path, alert: "Acesso não autorizado."
      end
    end
  end
end
