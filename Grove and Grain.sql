CREATE TABLE Generos (
    IdGenero INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(60) NOT NULL,
    Activo BIT NOT NULL DEFAULT 1
);

CREATE TABLE Artistas (
    IdArtista INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Pais NVARCHAR(60) NULL,
    Activo BIT NOT NULL DEFAULT 1
);

CREATE TABLE Productos (
    IdProducto INT IDENTITY(1,1) PRIMARY KEY,
    Titulo NVARCHAR(150) NOT NULL,
    IdArtista INT NOT NULL FOREIGN KEY REFERENCES Artistas(IdArtista),
    IdGenero INT NOT NULL FOREIGN KEY REFERENCES Generos(IdGenero),
    Formato NVARCHAR(10) NOT NULL,          -- 'CD' o 'Vinilo'
    Anio INT NULL,
    Precio DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL DEFAULT 0,
    Activo BIT NOT NULL DEFAULT 1
);

CREATE TABLE Clientes (
    IdCliente INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Correo NVARCHAR(120) NOT NULL,
    Telefono NVARCHAR(20) NULL,
    Activo BIT NOT NULL DEFAULT 1
);

