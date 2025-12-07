class Admin::DashboardController < ApplicationController
  before_action :authenticate_customer!
  before_action :check_admin

  def index
  end

  private

  def check_admin
    redirect_to root_path, alert: "Acesso negado" unless current_customer.admin?
  end
end
