-- Base de datos para el sistema Wheels
CREATE DATABASE IF NOT EXISTS Wheels;
USE Wheels;

-- Tabla: Usuarios
CREATE TABLE Usuarios (
  id_usuario INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100),
  id_universitario VARCHAR(20) UNIQUE NOT NULL,
  correo VARCHAR(100) UNIQUE NOT NULL,
  telefono VARCHAR(15) NOT NULL,
  contrasena_hash VARCHAR(255) NOT NULL,
  foto_perfil VARCHAR(255),
  activo BOOLEAN DEFAULT TRUE,
  fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabla: Roles
CREATE TABLE Roles (
  id_rol INT AUTO_INCREMENT PRIMARY KEY,
  nombre_rol VARCHAR(50) UNIQUE NOT NULL
);

-- Tabla: Usuarios_Roles
CREATE TABLE Usuarios_Roles (
  id_usuario_rol INT AUTO_INCREMENT PRIMARY KEY,
  id_usuario INT,
  id_rol INT,
  rol_activo BOOLEAN DEFAULT FALSE,
  fecha_asignacion DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario),
  FOREIGN KEY (id_rol) REFERENCES Roles(id_rol)
);

-- Tabla: Sesiones
CREATE TABLE Sesiones (
  id_sesion INT AUTO_INCREMENT PRIMARY KEY,
  id_usuario INT,
  token_sesion VARCHAR(255) NOT NULL,
  fecha_inicio DATETIME DEFAULT CURRENT_TIMESTAMP,
  fecha_fin DATETIME,
  activa BOOLEAN DEFAULT TRUE,
  FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario)
);

-- Tabla: Vehiculos
CREATE TABLE Vehiculos (
  id_vehiculo INT AUTO_INCREMENT PRIMARY KEY,
  id_usuario INT,
  placa VARCHAR(10) UNIQUE NOT NULL,
  marca VARCHAR(50) NOT NULL,
  modelo VARCHAR(50) NOT NULL,
  capacidad INT NOT NULL,
  foto VARCHAR(255),
  soat VARCHAR(255),
  fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario)
);

-- Tabla: Viajes
CREATE TABLE Viajes (
  id_viaje INT AUTO_INCREMENT PRIMARY KEY,
  id_conductor INT,
  id_vehiculo INT,
  origen VARCHAR(100) NOT NULL,
  destino VARCHAR(100) NOT NULL,
  fecha_salida DATETIME NOT NULL,
  cupos_totales INT NOT NULL,
  cupos_disponibles INT NOT NULL,
  tarifa DECIMAL(10,2) NOT NULL,
  estado VARCHAR(20) DEFAULT 'Activo',
  fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_conductor) REFERENCES Usuarios(id_usuario),
  FOREIGN KEY (id_vehiculo) REFERENCES Vehiculos(id_vehiculo)
);

-- Tabla: Historial_Viajes
CREATE TABLE Historial_Viajes (
  id_historial INT AUTO_INCREMENT PRIMARY KEY,
  id_viaje INT,
  id_conductor INT,
  estado_final VARCHAR(20) NOT NULL,
  fecha_cierre DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_viaje) REFERENCES Viajes(id_viaje),
  FOREIGN KEY (id_conductor) REFERENCES Usuarios(id_usuario)
);

-- Tabla: Reservas
CREATE TABLE Reservas (
  id_reserva INT AUTO_INCREMENT PRIMARY KEY,
  id_viaje INT,
  id_pasajero INT,
  cupos_reservados INT DEFAULT 1,
  punto_recogida VARCHAR(100) NOT NULL,
  estado VARCHAR(20) DEFAULT 'Pendiente',
  fecha_reserva DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_viaje) REFERENCES Viajes(id_viaje),
  FOREIGN KEY (id_pasajero) REFERENCES Usuarios(id_usuario)
);

-- Tabla: Ubicaciones_Comunes
CREATE TABLE Ubicaciones_Comunes (
  id_ubicacion INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  activo BOOLEAN DEFAULT TRUE
);

-- Tabla: Notificaciones
CREATE TABLE Notificaciones (
  id_notificacion INT AUTO_INCREMENT PRIMARY KEY,
  id_usuario INT,
  titulo VARCHAR(100) NOT NULL,
  mensaje TEXT NOT NULL,
  leida BOOLEAN DEFAULT FALSE,
  fecha_envio DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario)
);

-- Tabla: Intentos_Login
CREATE TABLE Intentos_Login (
  id_intento INT AUTO_INCREMENT PRIMARY KEY,
  id_usuario INT,
  fecha_intento DATETIME DEFAULT CURRENT_TIMESTAMP,
  exito BOOLEAN DEFAULT FALSE,
  ip_origen VARCHAR(50),
  FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario)
);
