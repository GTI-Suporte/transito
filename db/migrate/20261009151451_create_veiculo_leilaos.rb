class CreateVeiculoLeilaos < ActiveRecord::Migration[8.1]
  def change
    create_table :veiculo_leilaos do |t|
      t.string :placa
      t.string :chassi
      t.string :proprietario
      t.string :marca_modelo
      t.string :ano_fabricacao
      t.string :numero_edital
      t.string :renavam
      t.string :uf
      t.string :agente_financeiro

      t.timestamps
    end
  end
end
