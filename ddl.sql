CREATE TABLE ciudades(
    ciudad_id SERIAL PRIMARY KEY,
    nombre_ciudad VARCHAR(100) NOT NULL,
    codigo_postal VARCHAR(20) NOT NULL
);


CREATE TABLE Usuarios (
    usuario_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    tipo_usuario VARCHAR(50) NOT NULL,
    condicion_especial VARCHAR(100),
    ciudad_id INT REFERENCES Ciudades(ciudad_id)
);

-- 3. Tabla de Empleados
CREATE TABLE Empleados (
    empleado_id SERIAL PRIMARY KEY,
    usuario_id INT REFERENCES Usuarios(usuario_id),
    cargo VARCHAR(100) NOT NULL,
    departamento VARCHAR(100) NOT NULL
);

-- 4. Tabla de Servicios (Resuelve: servicio_id → nombre, descripcion, estado)
CREATE TABLE Servicios (
    servicio_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    estado VARCHAR(20) NOT NULL
);

-- 5. Tabla de Medios de Contacto
CREATE TABLE Medios_Contacto (
    medio_id SERIAL PRIMARY KEY,
    nombre_medio VARCHAR(50) NOT NULL
);

-- 6. Tabla de Notificaciones
CREATE TABLE Notificaciones (
    notificacion_id SERIAL PRIMARY KEY,
    usuario_id INT REFERENCES Usuarios(usuario_id),
    medio_id INT REFERENCES Medios_Contacto(medio_id),
    mensaje TEXT NOT NULL,
    fecha_envio TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR(20) NOT NULL
);

-- 7. Tabla de Turnos (Sin 'nombre_servicio' para cumplir normalización, ya que depende de servicio_id)
CREATE TABLE Turnos (
    turno_id SERIAL PRIMARY KEY,
    usuario_id INT REFERENCES Usuarios(usuario_id),
    servicio_id INT REFERENCES Servicios(servicio_id),
    empleado_id INT REFERENCES Empleados(empleado_id),
    fecha DATE NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    estado VARCHAR(20) NOT NULL
);
