# Sistema de Gestión de Gimnasio

Proyecto Final de Bases de Datos - Universidad Nacional de Colombia.
Aplicación web desarrollada en PHP (PDO) con HTML y CSS, conectada a una base de datos relacional en MySQL y desplegada mediante GitHub Codespaces.

Repositorio oficial: https://github.com/lrubianot19/Gimnasio.git

## Estructura del repositorio

- `.devcontainer/`: configuración del contenedor de Codespaces (MySQL y PHP).
- `base_de_datos/`: scripts SQL del proyecto (`01_prueba5.sql`, `02_permisos_web.sql`, `charset.cnf`).
- `web/`: código fuente de la aplicación web (PHP, CSS, configuración, includes y modelo).
- `LEEME.md`: instrucciones generales del proyecto.

## Cómo abrir la página web

1. Crear o iniciar el Codespace:
   - Ingresa a https://github.com/codespaces o abre el repositorio en GitHub.
   - Haz clic en el botón Code, selecciona la pestaña Codespaces y elige Create codespace on main (o inicia el Codespace existente).
   - Espera a que el contenedor termine de configurarse. La base de datos `gimnasio` se crea y puebla automáticamente a partir de los scripts de la carpeta `base_de_datos`.

2. Iniciar el servidor PHP:
   - Abre la terminal integrada de VS Code.
   - Ejecuta los siguientes comandos:

     cd /workspaces/gimnasio
     php -S 0.0.0.0:8000 -t /workspaces/gimnasio/web

   - Deja esta terminal abierta mientras usas la aplicación, ya que el servidor debe permanecer en ejecución.
   - Si el puerto 8000 ya está en uso, significa que el servidor ya está corriendo; no es necesario volver a ejecutar el comando.

3. Abrir el puerto en el navegador:
   - En la parte inferior de VS Code, haz clic en la pestaña Puertos.
   - Ubica el puerto 8000.
   - Haz clic en el ícono del globo (Open in Browser) para abrir la aplicación en una nueva pestaña del navegador.
   - Si el puerto 8000 no aparece en la lista, haz clic en Agregar puerto, escribe 8000 y presiona Enter; luego abre el globo.

## Credenciales de acceso

- Administrador: usuario `admin_gym`, contraseña `Admin#2026`
- Recepción: usuario `recepcion1`, contraseña `Recep#2026`
- Entrenador: usuario `entrenador1`, contraseña `Entren#2026`
- Consulta: usuario `consulta1`, contraseña `Consul#2026`

La aplicación web se conecta internamente mediante el usuario `app_web`.

## Base de datos y scripts SQL

El archivo `base_de_datos/01_prueba5.sql` contiene todo el proyecto de bases de datos organizado en cuatro bloques:

1. DDL: creación de las doce tablas (persona, cliente, entrenador, plan_gimnasio, membresia, pago, clase_grupal, horario_clase, inscripcion_clase, rutina, detalle_rutina y ejercicio) con sus llaves primarias, foráneas y restricciones.
2. DML: inserción de datos de prueba (40 personas, 30 clientes, 10 entrenadores, 6 planes, 30 membresías, 30 pagos, 10 clases, 30 horarios, 30 inscripciones, 30 ejercicios, 32 rutinas y 60 detalles).
3. PL/SQL (lógica de negocio): tres funciones almacenadas, seis triggers de validación y automatización, y tres procedimientos almacenados.
4. DCL (seguridad): creación de roles (`rol_admin`, `rol_recepcion`, `rol_entrenador`, `rol_consulta`), usuarios y asignación de privilegios.

El script `base_de_datos/02_permisos_web.sql` complementa los permisos necesarios para la conexión desde la aplicación web.

## Autores

- Kevin Ochoa - kochoac@unal.edu.co
- Lizeth Rubiano - lrubianot@unal.edu.co
- Andrés Vargas - avargasor@unal.edu.co

Universidad Nacional de Colombia - Bogotá
Proyecto Final de Bases de Datos - Diciembre de 2026
