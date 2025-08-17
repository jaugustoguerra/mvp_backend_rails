# app/controllers/api/v1/alunos_controller.rb
class Api::V1::AlunosController < ApplicationController
  before_action :set_aluno, only: [:show, :destroy]

  # GET /api/v1/alunos/index
  def index
    @alunos = Aluno.all
    render json: @alunos
  end

  # GET /api/v1/alunos/:cpf
  def show
    render json: @aluno
  end

  # POST /api/v1/alunos
  def create
    @aluno = Aluno.new(aluno_params)
    if @aluno.save
      render json: { mensagem: 'Aluno cadastrado com sucesso' }, status: :created
    else
      render json: @aluno.errors, status: :unprocessable_entity
    end
  end

  # DELETE /api/v1/alunos/:cpf
  def destroy
    @aluno.destroy
    render json: { mensagem: 'Aluno excluído com sucesso' }
  end

  private

  def set_aluno
    # Pega o CPF vindo da URL
    cpf_param = params[:cpf]
    return render json: { erro: 'CPF não fornecido' }, status: :bad_request if cpf_param.blank?

    # 1. Limpa o CPF, removendo qualquer formatação
    cleaned_cpf = cpf_param.to_s.gsub(/\D/, '')
    
    # 2. Formata o CPF limpo para o padrão do banco de dados
    formatted_cpf = cleaned_cpf.gsub(/(\d{3})(\d{3})(\d{3})(\d{2})/, '\1.\2.\3-\4')

    # 3. Busca o aluno no banco de dados usando o CPF formatado
    @aluno = Aluno.find_by(cpf: formatted_cpf)
    
    render json: { erro: 'Aluno não encontrado' }, status: :not_found unless @aluno
  end

  def aluno_params
    params.require(:aluno).permit(:nome, :email, :data_nascimento, :cpf)
  end
end