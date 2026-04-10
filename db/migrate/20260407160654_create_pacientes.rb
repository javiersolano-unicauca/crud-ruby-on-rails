class CreatePacientes < ActiveRecord::Migration[8.1]
  def change
    create_table :pacientes do |t|
      t.string :nombre
      t.string :email
      t.string :telefono
      t.text :direccion

      t.timestamps
    end
  end
end
