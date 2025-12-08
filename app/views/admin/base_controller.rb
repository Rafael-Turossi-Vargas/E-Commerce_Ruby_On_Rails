class Admin::BaseController < ApplicationController
  before_action :authenticate_customer!
  before_action :check_admin

  layout "admin" # caso futuramente use layout próprio

  private

  def check_admin
    redirect_to root_path, alert: "Acesso não permitido." unless current_customer.admin?
  end
end
