# Auditoría técnica
Validación real con Pan (motor PDI CE 11.0.0.2-294, Java 21) y HSQLDB local. Se adaptaron exclusivamente las conexiones JDBC de una copia de la transformación para utilizar HSQLDB; el KTR entregado conserva las conexiones PostgreSQL parametrizadas. Las consultas de extracción, los pasos de calidad, Sort rows, Unique rows y Table Output se ejecutaron con el motor real. El ensayo empleó tablas equivalentes y la marca se avanzó mediante SQL de HSQLDB, no mediante el script PostgreSQL de consolidación. No se dispone de un servidor PostgreSQL accesible para validar los scripts específicos ni de Spoon gráfico para capturas.

| Prueba | Resultado observado |
|---|---|
| Primera carga | 8 leídas, 6 escritas, 0 errores, total 300.50 |
| Limpieza | ID 2: monto 0 y estado No Registrado; ID 3 y 4: estado No Registrado |
| Deduplicación | IDs 1 y 3 conservan las últimas versiones |
| Segunda carga | 3 leídas, 3 escritas, 0 errores, total 165.00 |
| Reintento sin confirmar el segundo lote | 3 leídas, 3 escritas, 0 errores; no se duplican claves |

Los archivos de registro y las consultas JDBC de comprobación corresponden a esas ejecuciones. La consolidación de 7 filas y 405.50 es el resultado calculado esperado del script PostgreSQL, no un resultado observado en el servidor del estudiante. La confirmación después de una carga exitosa es manual. Los escenarios de concurrencia, llegada tardía y volumen de 11 000 versiones no fueron ensayados. Deben generarse capturas reales en el entorno de entrega.
