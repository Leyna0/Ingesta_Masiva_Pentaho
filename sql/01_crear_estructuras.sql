-- Ejecutar en una base NUEVA llamada ingesta_masiva (PostgreSQL 15+).
BEGIN;
CREATE SCHEMA IF NOT EXISTS oltp;
CREATE TABLE IF NOT EXISTS oltp.transacciones_origen (
    id_transaccion INT NOT NULL,
    id_cliente VARCHAR(50) NOT NULL,
    monto_total NUMERIC(12,2),
    fecha_transaccion DATE NOT NULL,
    estado VARCHAR(30),
    fecha_actualizacion TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_transaccion, fecha_actualizacion)
);
CREATE INDEX IF NOT EXISTS idx_origen_fch_act
    ON oltp.transacciones_origen(fecha_actualizacion);
-- Estructura de la guía, reforzada con restricciones de calidad.
CREATE TABLE IF NOT EXISTS public.stg_transacciones (
    id_transaccion INT PRIMARY KEY,
    id_cliente VARCHAR(50) NOT NULL,
    monto_total NUMERIC(12,2) NOT NULL,
    fecha_transaccion DATE NOT NULL,
    estado VARCHAR(30) NOT NULL,
    fecha_actualizacion TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_stg_fch_act
    ON public.stg_transacciones(fecha_actualizacion);
-- Consolidación persistente: staging contiene solo el lote actual.
CREATE TABLE IF NOT EXISTS public.transacciones_consolidadas
    (LIKE public.stg_transacciones INCLUDING ALL);
CREATE TABLE IF NOT EXISTS public.control_ingesta (
    proceso VARCHAR(50) PRIMARY KEY,
    watermark TIMESTAMP(3) NOT NULL
);
INSERT INTO public.control_ingesta VALUES ('transacciones', TIMESTAMP '1970-01-01 00:00:00')
ON CONFLICT (proceso) DO NOTHING;
COMMIT;
