class DropVeiculoLeilaos < ActiveRecord::Migration[8.1]
  def up
    drop_table :veiculo_leilaos, if_exists: true
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
