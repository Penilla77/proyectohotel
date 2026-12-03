-- Tabla de usuarios del sistema web (login). Para una base "hotel" que ya existe.
-- Ejecutar con:  mysql -uroot --default-character-set=utf8mb4 hotel < sql/usuario.sql
-- La clave se guarda cifrada con scrypt (nunca en texto plano). El primer usuario se crea desde la pagina web.

USE hotel;

CREATE TABLE IF NOT EXISTS usuario (
    idUsuario BIGINT       NOT NULL AUTO_INCREMENT,
    usuario   VARCHAR(40)  NOT NULL,
    nombre    VARCHAR(80)  NOT NULL,
    claveHash VARCHAR(200) NOT NULL,
    activo    TINYINT(1)   NOT NULL DEFAULT 1,
    createdAt DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (idUsuario),
    UNIQUE KEY uq_usuario_usuario (usuario)
) ENGINE=InnoDB;
