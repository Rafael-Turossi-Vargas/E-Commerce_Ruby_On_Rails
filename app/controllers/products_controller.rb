class ProductsController < ApplicationController
  before_action :set_product, only: %i[show edit update destroy]
  before_action :authenticate_customer!

  def index
    # Busca
    if params[:q].present?
      @products = Product.where("name LIKE ?", "%#{params[:q]}%").order(:created_at)
    else
      @products = Product.all.order(:created_at)
    end

    # Carrossel
    @recent_products = Product.order(created_at: :desc).limit(10)
  end

  def show; end

  def new
    @product = Product.new
  end

  def edit; end

  def create
    @product = Product.new(product_params)

    if @product.save
      redirect_to @product, notice: "Produto criado com sucesso!"
    else
      render :new
    end
  end

  def update
    if @product.update(product_params)
      redirect_to @product, notice: "Produto atualizado!"
    else
      render :edit
    end
  end

  def destroy
    if @product.destroy
      redirect_to products_path, notice: "Produto removido!"
    else
      msg = @product.errors.full_messages.to_sentence.presence ||
            "Não foi possível remover: o produto está em pedidos."
      redirect_to @product, alert: msg
    end
  rescue ActiveRecord::InvalidForeignKey
    redirect_to @product, alert: "Este produto não pode ser removido pois está vinculado a pedidos."
  end

  private

  def set_product
    @product = Product.find(params[:id])
  end

  def product_params
    params.require(:product)
          .permit(:name, :description, :price, :category_id, :stock)
  end
end
