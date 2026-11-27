-- Ejecutar SOLO cuando Spoon indique Errors = 0 en TODOS los pasos.
-- Un único proceso a la vez; no ejecutar mientras Spoon esté cargando.
BEGIN;
LOCK TABLE public.stg_transacciones IN SHARE MODE;
SELECT watermark FROM public.control_ingesta
WHERE proceso = 'transacciones' FOR UPDATE;
INSERT INTO public.transacciones_consolidadas AS actual
(id_transaccion,id_cliente,monto_total,fecha_transaccion,estado,fecha_actualizacion)
SELECT id_transaccion,id_cliente,monto_total,fecha_transaccion,estado,fecha_actualizacion
FROM public.stg_transacciones
ON CONFLICT (id_transaccion) DO UPDATE SET
    id_cliente = EXCLUDED.id_cliente,
    monto_total = EXCLUDED.monto_total,
    fecha_transaccion = EXCLUDED.fecha_transaccion,
    estado = EXCLUDED.estado,
    fecha_actualizacion = EXCLUDED.fecha_actualizacion
WHERE EXCLUDED.fecha_actualizacion >= actual.fecha_actualizacion;
UPDATE public.control_ingesta c
SET watermark = GREATEST(c.watermark,
    COALESCE((SELECT MAX(fecha_actualizacion) FROM public.stg_transacciones),c.watermark))
WHERE c.proceso = 'transacciones';
COMMIT;
SELECT * FROM public.control_ingesta;
