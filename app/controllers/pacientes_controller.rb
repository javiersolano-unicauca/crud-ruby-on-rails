class PacientesController < ApplicationController
  before_action :set_paciente, only: [ :show, :edit, :update, :destroy ]

  def index
    @pacientes = Paciente.all
  end

  def show
  end

  def new
    @paciente = Paciente.new
  end

  def edit
  end

  def create
    @paciente = Paciente.new(paciente_params)

    if @paciente.save
      redirect_to @paciente, notice: "Paciente creado exitosamente."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @paciente.update(paciente_params)
      redirect_to @paciente, notice: "Paciente actualizado exitosamente."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @paciente.destroy
    redirect_to pacientes_url, notice: "Paciente eliminado exitosamente."
  end

  private

  def set_paciente
    @paciente = Paciente.find(params[:id])
  end

  def paciente_params
    params.require(:paciente).permit(:nombre, :email, :telefono, :direccion)
  end
end
