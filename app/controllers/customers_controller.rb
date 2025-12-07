class CustomersController < ApplicationController
  before_action :authenticate_customer!
  before_action :set_customer, only: [:show, :edit, :update]

  def index
    @customers = Customer.all
  end

  def show
    @orders = @customer.orders
  end

  def new
    @customer = Customer.new
  end

  def create
    @customer = Customer.new(customer_params)
    if @customer.save
      redirect_to @customer, notice: "Cliente criado!"
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @customer.update(customer_params)
      redirect_to @customer, notice: "Cliente atualizado!"
    else
      render :edit
    end
  end

  # ⚠️ IMPORTANTE:
  # NÃO implementamos destroy aqui.
  # Se existir, o LOGOUT do Devise quebra completamente.
  # O logout usa DELETE /customers/sign_out,
  # e o Rails tentaria achar um Customer com ID = "sign_out".

  private

  def set_customer
    @customer = Customer.find(params[:id])
  end

  def customer_params
    params.require(:customer).permit(:name, :email, :phone, :password, :password_confirmation)
  end
end
