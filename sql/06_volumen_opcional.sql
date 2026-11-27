-- OPCIONAL: prueba de volumen, no requerida para las evidencias del ejemplo.
-- Ejecutar después de completar el escenario de 8/6 y 3/3 registros.
-- Crea 10 000 transacciones sintéticas y 1 000 versiones posteriores.
INSERT INTO oltp.transacciones_origen
(id_transaccion,id_cliente,monto_total,fecha_transaccion,estado,fecha_actualizacion)
SELECT 10000+n,'C'||n,CASE WHEN n%10=0 THEN NULL ELSE (n%10000)/10.0 END,
 DATE '2026-01-02',CASE WHEN n%7=0 THEN 'N/A' ELSE 'Pagado' END,
 TIMESTAMP '2026-01-02 00:00:00' + n*INTERVAL '1 millisecond'
FROM generate_series(1,10000) AS g(n)
ON CONFLICT (id_transaccion,fecha_actualizacion) DO NOTHING;
INSERT INTO oltp.transacciones_origen
(id_transaccion,id_cliente,monto_total,fecha_transaccion,estado,fecha_actualizacion)
SELECT 10000+n,'C'||n,(n%10000)/10.0+1,DATE '2026-01-02','Pagado',
 TIMESTAMP '2026-01-02 01:00:00' + n*INTERVAL '1 millisecond'
FROM generate_series(1,1000) AS g(n)
ON CONFLICT (id_transaccion,fecha_actualizacion) DO NOTHING;
