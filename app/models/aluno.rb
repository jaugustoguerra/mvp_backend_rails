class Aluno < ApplicationRecord
  validates :cpf, presence: true, uniqueness: true
  validates :nome, :email, presence: true

  before_validation :format_cpf

  private

  def format_cpf

    return if cpf.blank?
 
    cleaned_cpf = cpf.to_s.gsub(/\D/, '')
    
    return unless cleaned_cpf.length == 11

    self.cpf = cleaned_cpf.gsub(/(\d{3})(\d{3})(\d{3})(\d{2})/, '\1.\2.\3-\4')
  end
end