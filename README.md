# Proyecto CRUD - Clinica Piedra Azul

## Prerrequisitos

- **Ruby 3.x** 
- **Rails 8.x**
- **Bundler** - Gestor de gemas de Ruby
- **SQLite3** 
- **Node.js** (opcional) 

Para verificar si tienes Ruby instalado:
```bash
ruby --version
```

Para verificar si tienes Rails instalado:
```bash
rails --version
```

---

## Descripcion del Proyecto

Este es un ejemplo pratico de Ruby on Rails que implementa un CRUD (Create, Read, Update, Delete) para la clinica de medicina alternativa Piedra Azul. El sistema permite gestionar dos entidades relacionadas:

1. **Paciente**: Representa a los pacientes de la clinica
2. **Cita**: Representa las citas medicas de los pacientes con el terapeuta

---

## Estructura del Proyecto

A continuacion se explica cada componente del framework Rails utilizado en este proyecto:

### 1. MODELOS (app/models/)

Los modelos representan las entidades de la base de datos y contienen la logica de negocio.

**app/models/paciente.rb**
```ruby
class Paciente < ApplicationRecord
  self.table_name = 'pacientes'
  has_many :citas, dependent: :destroy
  
  validates :nombre, :email, :telefono, presence: true
  validates :email, uniqueness: true
end
```
- `ApplicationRecord`: Clase base de todos los modelos en Rails
- `self.table_name`: Define explicitamente el nombre de la tabla
- `has_many :citas`: Define una relacion uno a muchos (un paciente tiene muchas citas)
- `dependent: :destroy`: Elimina las citas asociadas cuando se elimina el paciente
- `validates`: Define reglas de validacion para los campos

**app/models/cita.rb**
```ruby
class Cita < ApplicationRecord
  self.table_name = 'citas'
  belongs_to :paciente

  enum :estado, { pendiente: 0, confirmada: 1, cancelada: 2, completada: 3 }
  
  validates :fecha, :hora, :motivo, :paciente, presence: true
end
```
- `belongs_to :paciente`: Define la relacion muchos a uno (una cita pertenece a un paciente)
- `enum`: Define un conjunto de valores predefinidos para el campo estado

### 2. MIGRACIONES (db/migrate/)

Las migraciones definen la estructura de la base de datos.

**db/migrate/20260407160654_create_pacientes.rb**
```ruby
class CreatePacientes < ActiveRecord::Migration[8.0]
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
```
- `create_table`: Crea una tabla en la base de datos
- `t.string`: Tipo de dato para texto corto
- `t.text`: Tipo de dato para texto largo
- `t.timestamps`: Agrega campos created_at y updated_at automaticamente

**db/migrate/20260407160720_create_citas.rb**
```ruby
class CreateCitas < ActiveRecord::Migration[8.0]
  def change
    create_table :citas do |t|
      t.datetime :fecha
      t.time :hora
      t.text :motivo
      t.integer :estado, default: 0
      t.references :paciente, null: false, foreign_key: true

      t.timestamps
    end
  end
end
```
- `t.references`: Crea una clave foranea a la tabla pacientes
- `foreign_key: true`: Establece la integridad referencial
- `t.time`: Tipo de dato para hora del dia

### 3. CONTROLADORES (app/controllers/)

Los controladores manejan las peticiones HTTP y coordinan modelos y vistas.

**app/controllers/pacientes_controller.rb**
```ruby
class PacientesController < ApplicationController
  before_action :set_paciente, only: [:show, :edit, :update, :destroy]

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
      redirect_to paciente_path(@paciente), notice: 'Paciente creado exitosamente.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @paciente.update(paciente_params)
      redirect_to paciente_path(@paciente), notice: 'Paciente actualizado exitosamente.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @paciente.destroy
    redirect_to pacientes_url, notice: 'Paciente eliminado exitosamente.'
  end

  private

  def set_paciente
    @paciente = Paciente.find(params[:id])
  end

  def paciente_params
    params.require(:paciente).permit(:nombre, :email, :telefono, :direccion)
  end
end
```
- `before_action`: Ejecuta un metodo antes de ciertas acciones
- `params.require().permit()`: Protege contra ataques de masa assignment (Strong Parameters)
- `redirect_to`: Redirecciona a otra pagina
- `render`: Renderiza una vista sin redireccionar

**app/controllers/citas_controller.rb**
```ruby
class CitasController < ApplicationController
  before_action :set_cita, only: [ :show, :edit, :update, :destroy ]
  before_action :cargar_pacientes, only: [ :new, :edit, :create, :update ]

  def index
    @citas = Cita.includes(:paciente).all
  end
  # ... demas acciones
end
```
- `includes(:paciente)`: Carga eager loading para evitar N+1 queries

### 4. RUTAS (config/routes.rb)

Las rutas mapean URLs a controladores y acciones.

```ruby
Rails.application.routes.draw do
  resources :pacientes
  resources :citas
  root "pacientes#index"
end
```
- `resources`: Genera todas las rutas RESTful automaticamente
- `root`: Define la pagina principal

Rutas generadas para pacientes:
| Verbo   | URL              | Accion     | Descripcion          |
|---------|------------------|------------|----------------------|
| GET     | /pacientes       | index      | Listar pacientes     |
| GET     | /pacientes/new   | new        | Formulario nuevo     |
| POST    | /pacientes       | create     | Crear paciente       |
| GET     | /pacientes/:id   | show       | Ver paciente         |
| GET     | /pacientes/:id/edit | edit    | Formulario editar    |
| PATCH/PUT | /pacientes/:id | update     | Actualizar paciente  |
| DELETE  | /pacientes/:id   | destroy    | Eliminar paciente    |

### 5. VISTAS (app/views/)

Las vistas contienen el HTML que se muestra al usuario.

**Estructura de vistas:**
```
app/views/
├── pacientes/
│   ├── index.html.erb
│   ├── show.html.erb
│   ├── new.html.erb
│   └── edit.html.erb
└── citas/
    ├── index.html.erb
    ├── show.html.erb
    ├── new.html.erb
    └── edit.html.erb
```

**ERB (Embedded Ruby):** Es el lenguaje de plantillas que permite insertar codigo Ruby en HTML.

Ejemplo de index.html.erb:
```erb
<% @pacientes.each do |paciente| %>
  <tr>
    <td><%= paciente.nombre %></td>
    <td><%= paciente.email %></td>
  </tr>
<% end %>
```
- `<%= %>`: Inserta el resultado de la expresion en el HTML
- `<% %>`: Ejecuta codigo Ruby sin mostrar resultado

---

## Como Ejecutar el Proyecto

1. **Instalar dependencias:**
```bash
bundle install
```

2. **Ejecutar las migraciones:**
```bash
rails db:migrate
```

3. **Iniciar el servidor:**
```bash
rails server
```

4. **Abrir el navegador en:** http://localhost:3000

---

## Flujo de Uso

1. **Crear un paciente**: Ir a /pacientes y hacer clic en "Nuevo Paciente"
2. **Ver pacientes**: La pagina principal muestra todos los pacientes
3. **Editar paciente**: Hacer clic en "Editar" en cualquier paciente
4. **Eliminar paciente**: Hacer clic en "Eliminar" (requiere confirmacion)
5. **Gestionar citas**: Ir a /citas para crear, ver, editar o eliminar citas