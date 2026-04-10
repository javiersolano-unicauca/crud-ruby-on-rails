class CreateCitas < ActiveRecord::Migration[8.0]
  def change
    create_table :citas do |t|
      t.datetime :fecha
      t.string :hora
      t.text :motivo
      t.integer :estado, default: 0
      t.references :paciente, null: false, foreign_key: true

      t.timestamps
    end
  end
end