# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_04_07_160720) do
  create_table "citas", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "estado", default: 0
    t.datetime "fecha"
    t.time "hora"
    t.text "motivo"
    t.integer "paciente_id", null: false
    t.datetime "updated_at", null: false
    t.index ["paciente_id"], name: "index_citas_on_paciente_id"
  end

  create_table "pacientes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "direccion"
    t.string "email"
    t.string "nombre"
    t.string "telefono"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "citas", "pacientes"
end
