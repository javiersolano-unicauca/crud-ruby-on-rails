class ChangeHoraToTimeInCitas < ActiveRecord::Migration[8.0]
  def change
    change_column :citas, :hora, :time
  end
end
