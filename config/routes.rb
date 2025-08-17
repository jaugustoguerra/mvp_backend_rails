Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      # Mapeia as ações padrão:
      # GET /api/v1/alunos       -> index (listar todos)
      # GET /api/v1/alunos/:cpf  -> show (encontrar um)
      # POST /api/v1/alunos      -> create (criar)
      # DELETE /api/v1/alunos/:cpf -> destroy (deletar)
      resources :alunos, param: :cpf, only: [:index, :show, :create, :destroy], constraints: { cpf: /[^\/]+/ }
    end
  end
end