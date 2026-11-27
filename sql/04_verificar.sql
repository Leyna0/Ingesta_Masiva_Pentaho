-- Verificar tras cada ejecución y tras confirmar el lote.
SELECT * FROM public.stg_transacciones ORDER BY id_transaccion;
SELECT COUNT(*) AS registros, COUNT(DISTINCT id_transaccion) AS claves_unicas,
       COUNT(*) FILTER (WHERE monto_total IS NULL OR estado IS NULL
           OR BTRIM(estado) IN ('','N/A')) AS errores_calidad,
       COALESCE(SUM(monto_total),0) AS total_lote
FROM public.stg_transacciones;
SELECT id_transaccion,COUNT(*) FROM public.stg_transacciones
GROUP BY id_transaccion HAVING COUNT(*) > 1;
SELECT * FROM public.transacciones_consolidadas ORDER BY id_transaccion;
SELECT COUNT(*) AS registros_consolidados, SUM(monto_total) AS total_consolidado
FROM public.transacciones_consolidadas;
SELECT * FROM public.control_ingesta;
