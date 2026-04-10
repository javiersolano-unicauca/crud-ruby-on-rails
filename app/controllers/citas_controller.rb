class CitasController < ApplicationController
  before_action :set_cita, only: [ :show, :edit, :update, :destroy ]
  before_action :cargar_pacientes, only: [ :new, :edit, :create, :update ]

  def index
    @citas = Cita.includes(:paciente).all
  end

  def show
  end

  def new
    @cita = Cita.new
  end

  def edit
  end

  def create
    @cita = Cita.new(cita_params)

    if @cita.save
      redirect_to cita_path(@cita), notice: "Cita creada exitosamente."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @cita.update(cita_params)
      redirect_to cita_path(@cita), notice: "Cita actualizada exitosamente."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @cita.destroy
    redirect_to citas_url, notice: "Cita eliminada exitosamente."
  end

  private

  def set_cita
    @cita = Cita.find(params[:id])
  end

  def cargar_pacientes
    @pacientes = Paciente.all
  end

  def cita_params
    params.require(:cita).permit(:fecha, :hora, :motivo, :estado, :paciente_id).tap do |p|
      p[:estado] = p[:estado].to_i if p[:estado].present?
    end
  end
end
