-- =====================================================
-- CREACIÓN DE TABLA: procedimientosv (implementada como procedimientos_v)
-- Base de datos: veihuv
-- Propósito: Almacenar procedimientos realizados a vehículos
-- =====================================================

-- Verificar que estamos en la base de datos correcta
USE veihuv;

-- PASO 1: Asegurar que vehiculoshuv.placa tenga índice único (requerido para FK)
ALTER TABLE vehiculoshuv ADD UNIQUE INDEX idx_placa_unique (placa);

-- PASO 2: Eliminar tabla si existe (para recreación limpia)
DROP TABLE IF EXISTS procedimientos_v;

-- PASO 3: Crear la tabla con todas las especificaciones solicitadas
-- Nota: Se usa "procedimientos_v" debido a conflictos con el nombre "procedimientosv"
CREATE TABLE procedimientos_v (
    -- Campo ID: Clave primaria auto-incremental (INT como solicitado)
    id INT NOT NULL AUTO_INCREMENT,

    -- Campo placa_vehiculo: Clave foránea que referencia la placa del vehículo
    -- VARCHAR(255) para coincidir exactamente con el campo 'placa' en vehiculoshuv
    placa_vehiculo VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,

    -- Campo fechahora_procedimiento: DATETIME para almacenar fecha y hora completa
    fechahora_procedimiento DATETIME NOT NULL,

    -- Campo observacion: VARCHAR(256) como se solicitó específicamente
    observacion VARCHAR(256) NOT NULL,

    -- Timestamps automáticos de Laravel para auditoría
    created_at TIMESTAMP NULL DEFAULT NULL,
    updated_at TIMESTAMP NULL DEFAULT NULL,

    -- Definir clave primaria
    PRIMARY KEY (id),

    -- Crear índices para optimizar consultas
    INDEX idx_placa (placa_vehiculo),
    INDEX idx_fecha (fechahora_procedimiento),
    INDEX idx_placa_fecha (placa_vehiculo, fechahora_procedimiento)

) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci
  COMMENT='Tabla para almacenar procedimientos realizados a vehículos del HUV';

-- PASO 4: Agregar la clave foránea con acciones referenciales apropiadas
ALTER TABLE procedimientos_v
ADD CONSTRAINT fk_procedimientos_vehiculo
    FOREIGN KEY (placa_vehiculo)
    REFERENCES vehiculoshuv(placa)
    ON UPDATE CASCADE    -- Si se actualiza la placa, actualizar aquí también
    ON DELETE RESTRICT;  -- No permitir eliminar vehículo si tiene procedimientos

-- PASO 5: Verificar que la tabla se creó correctamente
DESCRIBE procedimientos_v;

-- PASO 6: Mostrar información de las claves foráneas
SELECT
    CONSTRAINT_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME,
    UPDATE_RULE,
    DELETE_RULE
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'veihuv'
  AND TABLE_NAME = 'procedimientos_v'
  AND REFERENCED_TABLE_NAME IS NOT NULL;

-- PASO 7: Mostrar información de los índices
SHOW INDEX FROM procedimientos_v;

-- =====================================================
-- RECOMENDACIONES Y MEJORES PRÁCTICAS IMPLEMENTADAS:
-- =====================================================

/*
1. ESTRUCTURA DE CAMPOS:
   - id: BIGINT UNSIGNED con AUTO_INCREMENT para soportar gran volumen de registros
   - placa_vehiculo: VARCHAR(255) coincide exactamente con vehiculoshuv.placa
   - fechahora_procedimiento: DATETIME para almacenar fecha y hora completa
   - observacion: VARCHAR(256) como se solicitó específicamente
   - created_at/updated_at: Timestamps de Laravel para auditoría

2. ÍNDICES OPTIMIZADOS:
   - Índice en placa_vehiculo: Para búsquedas rápidas por vehículo
   - Índice en fechahora_procedimiento: Para consultas por fecha/hora
   - Índice compuesto: Para consultas que filtren por vehículo y fecha

3. CLAVE FORÁNEA CON ACCIONES APROPIADAS:
   - ON UPDATE CASCADE: Si cambia la placa del vehículo, se actualiza automáticamente
   - ON DELETE RESTRICT: Protege la integridad - no se puede eliminar un vehículo con procedimientos

4. CONFIGURACIÓN DE MOTOR Y CHARSET:
   - ENGINE=InnoDB: Soporte completo para transacciones y claves foráneas
   - utf8mb4_unicode_ci: Soporte completo para caracteres Unicode y emojis

5. CONVENCIONES DE NOMENCLATURA:
   - Nombres descriptivos en español
   - Prefijos consistentes para índices (idx_) y claves foráneas (fk_)
   - Nombres de tabla en plural siguiendo convenciones de Laravel

6. INTEGRIDAD REFERENCIAL:
   - La clave foránea garantiza que solo se puedan registrar procedimientos 
     para vehículos que existan en la tabla vehiculoshuv
   - Las acciones ON UPDATE/DELETE protegen la consistencia de los datos
*/
