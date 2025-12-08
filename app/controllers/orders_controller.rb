class OrdersController < ApplicationController
  before_action :authenticate_customer!
  before_action :set_order, only: [:show, :edit, :update, :destroy]

  def index
    @orders = Order.all
  end

  def show
  end

  def new
    @order = Order.new
    @order.order_items.build
  end

  def new_item
    @item = OrderItem.new
    @index = params[:index].to_i
    render partial: "item_fields", locals: { item: @item, index: @index, f: nil }
  end

  def create
    @order = Order.new(order_params)
    @order.calculate_total

    if @order.save
      redirect_to @order, notice: "Pedido criado com sucesso!"
    else
      render :new
    end
  end

  def edit
    @order.order_items.build if @order.order_items.empty?
  end

  def update
    @order.assign_attributes(order_params)
    @order.calculate_total

    if @order.save
      redirect_to @order, notice: "Pedido atualizado!"
    else
      render :edit
    end
  end

  def destroy
    @order.destroy
    redirect_to orders_path, notice: "Pedido removido!"
  end

  private

  def set_order
    @order = Order.find(params[:id])
  end

  def order_params
    params.require(:order).permit(
      :customer_id,
      :status,
      order_items_attributes: [
        :id, :product_id, :quantity, :unit_price_cents, :_destroy
      ]
    )
  end
end
