class EndurecerUsuariosEDeviseLockable < ActiveRecord::Migration[8.1]
  def change
    add_column :usuarios, :failed_attempts, :integer, default: 0, null: false
    add_column :usuarios, :unlock_token, :string
    add_column :usuarios, :locked_at, :datetime
    add_index :usuarios, :unlock_token, unique: true

    reversible do |dir|
      dir.up do
        execute "UPDATE usuarios SET ativo = false WHERE ativo IS NULL"
        execute "UPDATE usuarios SET admin = false WHERE admin IS NULL"
      end
    end
    change_column_default :usuarios, :ativo, from: nil, to: false
    change_column_null :usuarios, :ativo, false
    change_column_null :usuarios, :admin, false

    add_index :usuarios, "lower(nome)",
              unique: true,
              where: "nome IS NOT NULL",
              name: "index_usuarios_on_lower_nome"

    remove_index :usuarios, :email, unique: true, name: "index_usuarios_on_email"
    add_index :usuarios, :email,
              unique: true,
              where: "email <> ''",
              name: "index_usuarios_on_email"
  end
end
