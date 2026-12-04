-- Tabla de usuarios del sistema web (login y roles). Para una base "hotel" que ya existe.
-- Ejecutar con:  mysql -uroot --default-character-set=utf8mb4 hotel < sql/usuario.sql
-- Sirve tanto si todavia no tienes la tabla usuario como si ya la tenias de antes (le agrega rol e idCliente).
-- Los usuarios que ya existian quedan como ADMIN. Necesita MariaDB (XAMPP) o MySQL 8.0.29 o mas nuevo para ADD COLUMN IF NOT EXISTS.
-- La clave se guarda cifrada con scrypt (nunca en texto plano). El primer usuario se crea desde la pagina web.
-- rol: ADMIN (todo, incluida la pantalla de usuarios), EMPLEADO (todo menos usuarios) o CLIENTE (solo ve sus reservas y gastos).

USE hotel;

CREATE TABLE IF NOT EXISTS usuario (
    idUsuario BIGINT       NOT NULL AUTO_INCREMENT,
    usuario   VARCHAR(40)  NOT NULL,
    nombre    VARCHAR(80)  NOT NULL,
    claveHash VARCHAR(200) NOT NULL,
    rol       VARCHAR(10)  NOT NULL DEFAULT 'ADMIN',
    idCliente INT          NULL,
    activo    TINYINT(1)   NOT NULL DEFAULT 1,
    createdAt DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (idUsuario),
    UNIQUE KEY uq_usuario_usuario (usuario),
    UNIQUE KEY uq_usuario_cliente (idCliente),
    CONSTRAINT fk_usuario_cliente FOREIGN KEY (idCliente) REFERENCES cliente (id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- Si la tabla ya existia sin estas columnas:
ALTER TABLE usuario ADD COLUMN IF NOT EXISTS rol VARCHAR(10) NOT NULL DEFAULT 'ADMIN' AFTER claveHash;
ALTER TABLE usuario ADD COLUMN IF NOT EXISTS idCliente INT NULL AFTER rol;
ALTER TABLE usuario ADD UNIQUE KEY IF NOT EXISTS uq_usuario_cliente (idCliente);
ALTER TABLE usuario ADD FOREIGN KEY IF NOT EXISTS fk_usuario_cliente (idCliente) REFERENCES cliente (id) ON DELETE SET NULL;
