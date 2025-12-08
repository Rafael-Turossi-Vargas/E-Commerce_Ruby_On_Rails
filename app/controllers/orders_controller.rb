class OrdersController < ApplicationController
  before_action :authenticate_customer!
  before_action :set_order, only: [:show, :edit, :update, :destroy]

  def index
    @orders = Order.where(customer: current_customer).order(created_at: :desc)
  end

  def show; end

  def new
    @order = Order.new
    @order.order_items.build
  end

  def edit; end

  def create
    @order = Order.new(order_params)
    @order.customer = current_customer

    if @order.save
      redirect_to @order, notice: "Pedido criado com sucesso!"
    else
      render :new
    end
  end

  def update
    if @order.update(order_params)
      redirect_to @order, notice: "Pedido atualizado!"
    else
      render :edit
    end
  end

  def destroy
    @order.destroy
    redirect_to orders_path, notice: "Pedido excluído!"
  end

  private

  def set_order
    @order = Order.find(params[:id])
  end

  def order_params
    params.require(:order)
          .permit(:customer_id, :status,
            order_items_attributes: [:id, :product_id, :quantity, :unit_price, :_destroy]
          )
  end
end
