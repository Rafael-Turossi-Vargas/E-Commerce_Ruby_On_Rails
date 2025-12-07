class ApplicationController < ActionController::Base
  # 🔒 Exige login para acessar QUALQUER parte do sistema
  before_action :authenticate_customer!

  # Permite adicionar campos extras no Devise (nome, telefone, etc.)
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  # Libera novos campos para cadastro e edição de perfil
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :phone])
    devise_parameter_sanitizer.permit(:account_update, keys: [:name, :phone])
  end
end
