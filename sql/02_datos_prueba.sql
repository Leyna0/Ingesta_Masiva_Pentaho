-- Datos SINTÉTICOS diseñados para probar las reglas de la guía.
-- No se trata de registros reales ni de datos proporcionados por UTI.
INSERT INTO oltp.transacciones_origen
(id_transaccion,id_cliente,monto_total,fecha_transaccion,estado,fecha_actualizacion)
VALUES
(1,'C001',100.00,'2026-01-01','Pendiente','2026-01-01 12:00:00'),
(1,'C001',120.00,'2026-01-01',' Pagado ','2026-01-01 12:00:01'),
(2,'C002',NULL,'2026-01-01','N/A','2026-01-01 12:00:02'),
(3,'C003',20.00,'2026-01-01','Pendiente','2026-01-01 12:00:00'),
(3,'C003',25.00,'2026-01-01',NULL,'2026-01-01 12:00:03'),
(4,'C004',40.00,'2026-01-01','','2026-01-01 12:00:04'),
(5,'C005',55.50,'2026-01-01','Pagado','2026-01-01 12:00:05'),
(6,'C006',60.00,'2026-01-01','Pendiente','2026-01-01 12:00:06')
ON CONFLICT (id_transaccion,fecha_actualizacion) DO NOTHING;
SELECT * FROM oltp.transacciones_origen ORDER BY id_transaccion, fecha_actualizacion;
