DROP TABLE IF EXISTS ReservasAlergenos;
DROP TABLE IF EXISTS IngredientesAlergenos;
DROP TABLE IF EXISTS PlatosIngredientes;
DROP TABLE IF EXISTS MenusPlatos;
DROP TABLE IF EXISTS ReservasMenus;
DROP TABLE IF EXISTS Reservas;
DROP TABLE IF EXISTS Alergenos;
DROP TABLE IF EXISTS Ingredientes;
DROP TABLE IF EXISTS Platos;
DROP TABLE IF EXISTS Menus;
DROP TABLE IF EXISTS Localidades;
DROP TABLE IF EXISTS Usuarios;


CREATE TABLE Usuarios (
    usuarioId INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL,
    apellidos VARCHAR(255) NOT NULL,
    correo VARCHAR(255) NOT NULL,
    contraseña VARCHAR(255) NOT NULL CHECK (CHAR_LENGTH(contraseña) > 8),
    esCliente BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (correo)
);


CREATE TABLE Localidades (
    localidadId INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL,
    ubicación VARCHAR(255) NOT NULL,
    aforo INT NOT NULL CHECK (aforo > 0),
    descripción TEXT,
    precioAlquiler DECIMAL(10, 2) NOT NULL CHECK (precioAlquiler >= 0),
    observaciones TEXT,
    esExterna BOOLEAN NOT NULL DEFAULT FALSE,   -- AÑADIDO: distingue ubicaciones externas (R.N.03)
    UNIQUE (nombre, ubicación)
);


CREATE TABLE Reservas (
    reservaId INT PRIMARY KEY AUTO_INCREMENT,
    fechaHoraInicio DATETIME NOT NULL,
    fechaHoraFinal DATETIME NOT NULL,
    comensales INT NOT NULL CHECK (comensales > 0),
    presupuesto DECIMAL(10, 2) CHECK (presupuesto >= 0),
    tipoEvento ENUM('particular', 'corporativo') NOT NULL,
    estado ENUM('pendiente', 'en revisión', 'aceptada', 'rechazada') NOT NULL DEFAULT 'pendiente',
    usuarioId INT NOT NULL,
    supervisor INT,
    localidadId INT NOT NULL,
    CHECK (fechaHoraFinal > fechaHoraInicio),
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(usuarioId)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (supervisor) REFERENCES Usuarios(usuarioId)
        ON DELETE SET NULL
        ON UPDATE CASCADE,
    FOREIGN KEY (localidadId) REFERENCES Localidades(localidadId)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);


CREATE TABLE Menus (
    menuId INT PRIMARY KEY AUTO_INCREMENT,
    descripcion TEXT NOT NULL,
    tipoEvento ENUM('particular', 'corporativo') NOT NULL
);


CREATE TABLE Platos (
    platoId INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL CHECK (precio >= 0),
    UNIQUE (nombre)
);


CREATE TABLE Ingredientes (
    ingredienteId INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL,
    UNIQUE (nombre)
);


CREATE TABLE Alergenos (
    alergenoId INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL,
    UNIQUE (nombre)
);


CREATE TABLE ReservasMenus (
    reservaMenuId INT PRIMARY KEY AUTO_INCREMENT,
    reservaId INT NOT NULL,
    menuId INT NOT NULL,
    FOREIGN KEY (reservaId) REFERENCES Reservas(reservaId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (menuId) REFERENCES Menus(menuId)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    UNIQUE (reservaId, menuId)
);


CREATE TABLE MenusPlatos (
    menuPlatoId INT PRIMARY KEY AUTO_INCREMENT,
    menuId INT NOT NULL,
    platoId INT NOT NULL,
    FOREIGN KEY (menuId) REFERENCES Menus(menuId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (platoId) REFERENCES Platos(platoId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    UNIQUE (menuId, platoId)
);


CREATE TABLE PlatosIngredientes (
    platoIngredienteId INT PRIMARY KEY AUTO_INCREMENT,
    platoId INT NOT NULL,
    ingredienteId INT NOT NULL,
    FOREIGN KEY (platoId) REFERENCES Platos(platoId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (ingredienteId) REFERENCES Ingredientes(ingredienteId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    UNIQUE (platoId, ingredienteId)
);


CREATE TABLE IngredientesAlergenos (
    ingredienteAlergenoId INT PRIMARY KEY AUTO_INCREMENT,
    ingredienteId INT NOT NULL,
    alergenoId INT NOT NULL,
    FOREIGN KEY (ingredienteId) REFERENCES Ingredientes(ingredienteId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (alergenoId) REFERENCES Alergenos(alergenoId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    UNIQUE (ingredienteId, alergenoId)
);


CREATE TABLE ReservasAlergenos (
    reservaAlergenoId INT PRIMARY KEY AUTO_INCREMENT,
    reservaId INT NOT NULL,
    alergenoId INT NOT NULL,
    FOREIGN KEY (reservaId) REFERENCES Reservas(reservaId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (alergenoId) REFERENCES Alergenos(alergenoId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    UNIQUE (reservaId, alergenoId)
);
