class OrdersController < ApplicationController
before_action :authenticate_customer!
before_action :set_order, only: [:show, :edit, :update, :destroy]

def index
@orders = current_customer.orders
end

def show
@items = @order.order_items
end

def new
@order = current_customer.orders.new
end

def create
@order = current_customer.orders.new(order_params)
if @order.save
redirect_to @order, notice: "Pedido criado!"
else
render :new
end
end

def edit; end

def update
if @order.update(order_params)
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
@order = current_customer.orders.find(params[:id])
end

def order_params
params.require(:order).permit(:status, :total_price)
end
end
