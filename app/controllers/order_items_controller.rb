class OrderItemsController < ApplicationController
  before_action :authenticate_customer!
  before_action :set_order_item, only: [ :edit, :update, :destroy ]

  def edit; end

  def update
    if @order_item.update(order_item_params)
      redirect_to @order_item.order, notice: "Item atualizado!"
    else
      render :edit
    end
  end

  def destroy
    order = @order_item.order
    @order_item.destroy
    redirect_to order, notice: "Item removido!"
  end

  private

  def set_order_item
    @order_item = OrderItem.find(params[:id])
  end

  def order_item_params
    params.require(:order_item).permit(:product_id, :quantity, :unit_price)
  end
end
