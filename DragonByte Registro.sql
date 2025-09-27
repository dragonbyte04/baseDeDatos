create database Registro
use Registro

CREATE TABLE Roles (
    codigoRol INT IDENTITY(1,1) PRIMARY KEY,
    nombreRol VARCHAR(10) NOT NULL UNIQUE
)
INSERT INTO Roles (nombreRol) VALUES ('Player'), ('Admin');


CREATE TABLE Usuarios (
    idUsuario INT IDENTITY(1,1) PRIMARY KEY,
    username VARCHAR(20) NOT NULL,
    email VARCHAR(50) NOT NULL,
    password NVARCHAR(20) NOT NULL, 
    birthDate DATE NOT NULL,
    CONSTRAINT UQ_Usuarios_username UNIQUE (username),
    CONSTRAINT UQ_Usuarios_email UNIQUE (email),
	)


CREATE TABLE UsuarioRol (
    idUsuario INT NOT NULL,
    idRol INT NOT NULL,
	)
    

