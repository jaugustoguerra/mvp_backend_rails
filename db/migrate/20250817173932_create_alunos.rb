class CreateAlunos < ActiveRecord::Migration[8.0]
  def change
    create_table :alunos do |t|
      t.string :nome
      t.string :email
      t.date :data_nascimento
      t.string :cpf

      t.timestamps
    end
  end
end
