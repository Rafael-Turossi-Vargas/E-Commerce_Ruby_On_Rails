module Admin
  class CategoriesController < ApplicationController
    before_action :authenticate_customer!
    before_action :require_admin
    before_action :set_category, only: [:edit, :update, :destroy]

    def index
      @categories = Category.all.order(:name)
    end

    def new
      @category = Category.new
    end

    def edit; end

    def create
      @category = Category.new(category_params)
      if @category.save
        redirect_to admin_categories_path, notice: "Categoria criada!"
      else
        render :new
      end
    end

    def update
      if @category.update(category_params)
        redirect_to admin_categories_path, notice: "Categoria atualizada!"
      else
        render :edit
      end
    end

    def destroy
      @category.destroy
      redirect_to admin_categories_path, notice: "Categoria removida!"
    end

    private

    def set_category
      @category = Category.find(params[:id])
    end

    def category_params
      params.require(:category).permit(:name, :description)
    end

    def require_admin
      redirect_to root_path, alert: "Acesso não autorizado." unless current_customer&.admin?
    end
  end
end
