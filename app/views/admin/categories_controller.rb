class Admin::CategoriesController < ApplicationController
  before_action :authenticate_customer!
  before_action :require_admin

  def index
    @categories = Category.all.order(:name)
  end

  def destroy
    category = Category.find(params[:id])
    category.destroy
    redirect_to admin_categories_path, notice: "Categoria excluída!"
  end

  private

  def require_admin
    redirect_to root_path, alert: "Acesso negado!" unless current_customer.admin?
  end
end
