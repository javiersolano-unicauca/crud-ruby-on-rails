class Paciente < ApplicationRecord
  self.table_name = "pacientes"
  has_many :citas, dependent: :destroy

  validates :nombre, :email, :telefono, presence: true
  validates :email, uniqueness: true
end
