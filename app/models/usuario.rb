class Usuario < ApplicationRecord
devise :database_authenticatable, :rememberable, :validatable,
       :timeoutable, :lockable
  validates :nome, presence: true, uniqueness: { case_sensitive: false }

  # Impede utilizadores desativados de fazerem login
  def active_for_authentication?
    super && ativo?
  end
  
  def email_required?
    false
  end

  def will_save_change_to_email?
    false
  end
end