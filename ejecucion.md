# Guia de Instalacion y Ejecucion

Este archivo te ayuda a configurar el entorno desde cero, tanto en Windows como en Linux.

---

## Requisitos Previos

Antes de comenzar, necesitas tener instalado:
- Git (para clonar o extraer el proyecto)
- Un editor de texto (VS Code recomendado)

---

## Windows

### Paso 1: Instalar Ruby

1. Descarga Ruby desde: https://rubyinstaller.org/
2. Ejecuta el instalador (rubyinstaller-3.x.x-x64.exe)
3. Durante la instalacion, marca la opcion **"Add Ruby to PATH"**
4. Verifica la instalacion:
```cmd
ruby --version
```

### Paso 2: Instalar Rails

1. Abre una terminal (cmd o PowerShell)
2. Instala Rails:
```cmd
gem install rails
```

3. Verifica la instalacion:
```cmd
rails --version
```

### Paso 3: Extraer el proyecto

1. Extrae el archivo `piedra_azul_crud.tar.gz` usando 7-Zip o WinRAR
2. Abre una terminal en la carpeta del proyecto
3. Instala las dependencias:
```cmd
bundle install
```

### Paso 4: Ejecutar el proyecto

1. Ejecuta las migraciones de la base de datos:
```cmd
rails db:migrate
```

2. Inicia el servidor:
```cmd
rails server
```

3. Abre tu navegador y ve a: **http://localhost:3000**

---

## Linux (Ubuntu/Debian)

### Paso 1: Instalar Ruby

1. Abre una terminal
2. Actualiza los paquetes:
```bash
sudo apt update
sudo apt upgrade
```

3. Instala Ruby:
```bash
sudo apt install ruby-full
```

4. Verifica la instalacion:
```bash
ruby --version
```

### Paso 2: Instalar Bundler y dependencias del sistema

```bash
sudo apt install build-essential libpq-dev
gem install bundler
```

### Paso 3: Instalar Rails

```bash
gem install rails
```

4. Verifica la instalacion:
```bash
rails --version
```

### Paso 4: Extraer el proyecto

1. Extrae el archivo:
```bash
tar -xzf piedra_azul_crud.tar.gz
```

2. Ve a la carpeta del proyecto:
```bash
cd piedra_azul_clinic
```

3. Instala las dependencias:
```bash
bundle install
```

### Paso 5: Ejecutar el proyecto

1. Ejecuta las migraciones de la base de datos:
```bash
rails db:migrate
```

2. Inicia el servidor:
```bash
rails server
```

3. Abre tu navegador y ve a: **http://localhost:3000**

---

## Linux (Fedora/RHEL)

### Paso 1: Instalar Ruby

```bash
sudo dnf install ruby
```

### Paso 2: Instalar dependencias

```bash
sudo dnf install ruby-devel sqlite-devel
gem install bundler
```

### Paso 3: Instalar Rails

```bash
gem install rails
```

### Paso 4: Ejecutar el proyecto

```bash
tar -xzf piedra_azul_crud.tar.gz
cd piedra_azul_clinic
bundle install
rails db:migrate
rails server
```

---

## Linux (Arch Linux)

### Paso 1: Instalar Ruby

```bash
sudo pacman -S ruby
```

### Paso 2: Configurar Ruby

Agrega esta linea a tu ~/.bashrc o ~/.zshrc:
```bash
export PATH="$(ruby -e 'puts Gem.user_dir')/bin:$PATH"
```

Luego ejecuta:
```bash
source ~/.bashrc
```

### Paso 3: Instalar Rails y dependencias

```bash
gem install rails
sudo pacman -S sqlite
```

### Paso 4: Ejecutar el proyecto

```bash
tar -xzf piedra_azul_crud.tar.gz
cd piedra_azul_clinic
bundle install
rails db:migrate
rails server
```

---

## Solucion de Problemas

### Error: "rails: command not found"
En Linux, puede que necesites agregar Ruby al PATH. Agrega esto a ~/.bashrc:
```bash
export PATH="$HOME/.gem/ruby/3.x.0/bin:$PATH"
```

### Error: "sqlite3 gem not found"
En Windows, SQLite ya viene incluido con RubyInstaller.
En Linux, instala las dependencias:
- Ubuntu/Debian: `sudo apt install libsqlite3-dev`
- Fedora: `sudo dnf install sqlite-devel`

### Error: "Port 3000 is already in use"
Puedes usar otro puerto:
```bash
rails server -p 3001
```

### Verificar que todo esta bien

Si despues de `bundle install` ves errores, verifica que Ruby este bien instalado:
```bash
ruby --version
gem --version
rails --version
```

---

## Comandos Rapidos de Referencia

| Accion | Comando |
|--------|---------|
| Instalar gemas | `bundle install` |
| Crear base de datos | `rails db:migrate` |
| Iniciar servidor | `rails server` |
| Ver rutas | `rails routes` |
| Consola de Rails | `rails console` |

---

## Mas Informacion

Para aprender mas sobre Ruby on Rails, visita:
- https://guides.rubyonrails.org/
- https://www.ruby-lang.org/es/documentation/