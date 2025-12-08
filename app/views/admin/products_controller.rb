class Admin::ProductsController < ApplicationController
  before_action :authenticate_customer!
  before_action :require_admin

  def index
    @products = Product.all.order(:name)
  end

  def edit
    @product = Product.find(params[:id])
  end

  def update
    @product = Product.find(params[:id])

    if @product.update(product_params)
      redirect_to admin_products_path, notice: "Produto atualizado com sucesso!"
    else
      render :edit
    end
  end

  def destroy
    product = Product.find(params[:id])
    product.destroy
    redirect_to admin_products_path, notice: "Produto excluído!"
  end

  private

  def require_admin
    redirect_to root_path, alert: "Acesso negado!" unless current_customer.admin?
  end

  def product_params
    params.require(:product).permit(:name, :description, :price, :category_id)
  end
end
