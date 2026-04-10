class Cita < ApplicationRecord
  self.table_name = "citas"
  belongs_to :paciente

  enum :estado, { pendiente: 0, confirmada: 1, cancelada: 2, completada: 3 }

  validates :fecha, :hora, :motivo, :paciente, presence: true
end
