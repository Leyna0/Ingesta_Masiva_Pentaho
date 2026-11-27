-- Ejecutar solo después de confirmar la carga inicial.
-- Nueva versión del ID 2 y transacción nueva ID 7 (datos sintéticos).
INSERT INTO oltp.transacciones_origen
(id_transaccion,id_cliente,monto_total,fecha_transaccion,estado,fecha_actualizacion)
VALUES
(2,'C002',35.00,'2026-01-01','Pagado','2026-01-01 12:01:00'),
(7,'C007',70.00,'2026-01-01','Pagado','2026-01-01 12:02:00')
ON CONFLICT (id_transaccion,fecha_actualizacion) DO NOTHING;
