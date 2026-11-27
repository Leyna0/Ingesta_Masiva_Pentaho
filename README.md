**Práctica: Ingesta Masiva de Datos con Pentaho**  
Universidad Indoamérica | Ciencia de Datos / Data Warehouse  
Respositorio GITHUB: https://github.com/Leyna0/Ingesta_Masiva_Pentaho.git  
**Preparación (pgAdmin)**  
1. Crear una base NUEVA `ingesta_masiva` (Databases > Create > Database). No utilizar `actividad6_olap`.  
2. Abrir Query Tool de `ingesta_masiva`. Ejecutar `sql/01_crear_estructuras.sql` y luego `sql/02_datos_prueba.sql` (F5). Se crean origen `oltp.transacciones_origen`, staging `public.stg_transacciones`, consolidación y control de marca de agua. Los datos son sintéticos porque la guía no adjunta una base origen.  
**Spoon (PDI CE 11)**  
Abrir `pentaho/TR_Ingesta_Masiva_Transacciones.ktr` mediante File > Open. No hay que construir los pasos manualmente. Seleccionar Run (F8) y Parameters:  
  
|  |  |  
| - | - |  
| **Parámetro** |  **Valor** |  
| PG_HOST |  localhost |  
| PG_PORT |  5433 si se mantiene el puerto Docker publicado; 5432 si instalación nativa |  
| PG_DATABASE |  ingesta_masiva |  
| PG_USER |  postgres (o el usuario de pgAdmin) |  
| PG_PASSWORD |  contraseña propia, solo en ejecución |  
  
   
Ambas conexiones JDBC usan la misma base de laboratorio, pero origen y destino están aislados en los esquemas `oltp` y `public`. Probar las conexiones en View > Database connections si es necesario: los parámetros se resuelven al ejecutar; para Test configurar las variables del entorno o introducir los valores temporalmente sin guardar credenciales. Verificar el puerto con `docker ps`. La distribución PDI 11 contiene el driver PostgreSQL.  
**Ejecución y verificación**  
1. Ejecutar la transformación en Spoon. Revisar Execution Results > Step Metrics: primera carga esperada: extracción 8, Unique rows 6, Table Output 6, Errors = 0.  
2. Ejecutar `04_verificar.sql` en pgAdmin y obtener captura del SELECT de staging. Verificar seis filas, suma 300.50, cero duplicados y cero errores de calidad.  
3. SOLO si todos los pasos de Spoon terminaron correctamente, ejecutar `03_confirmar_lote.sql`. Este script consolida con UPSERT y avanza la marca de agua en una sola transacción. Ejecutar `04_verificar.sql` de nuevo: marca 2026-01-01 12:00:06, seis consolidadas.  
4. Ejecutar `05_simular_incremental.sql` y repetir la transformación. Esperado: tres filas leídas/escritas (ID 6 en el límite inclusivo, ID 2 actualizado, ID 7 nuevo), total del lote 165.00.  
5. Confirmar con `03_confirmar_lote.sql` y verificar con `04_verificar.sql`: siete consolidadas, total 405.50, marca 2026-01-01 12:02:00. Repetir sin datos nuevos: una fila de frontera, siete consolidadas sin duplicados.  
6. Opcional: ejecutar `06_volumen_opcional.sql` después del ejemplo y medir el volumen real en Spoon. No se han medido tiempos ni se ha probado este volumen en PostgreSQL.  
**Diseño y calidad**  
Table Input (marca) > Table Input (extracción con parámetro JDBC `?`) > Select Values > Null if (N/A) > Null if (vacío) > If field value is null > Sort rows (ID ascendente, fecha descendente) > Unique rows (ID) > Table Output (mapeo explícito de seis campos). `BigNumber` evita errores de precisión monetaria; fechas con formato ISO, marca TIMESTAMP(3). El origen impide empates exactos de ID y timestamp. Se eliminan espacios exteriores en SQL. No se imputan claves ni fechas: la fuente impone NOT NULL. El lote de staging se reemplaza en cada ejecución, mientras la tabla consolidada conserva la última versión de cada ID. La confirmación es manual por diseño para no adelantar la marca en una carga fallida. No correr cargas simultáneas. El origen debe actualizar el timestamp al crear una nueva versión, con fechas no anteriores a la marca; para datos tardíos haría falta una ventana de reproceso o CDC.  
**Evidencias y entrega**  
La guía pide KTR, capturas del lienzo completo, ejecución sin errores y consulta SQL sobre `stg_transacciones`, más un breve PDF. Incluye `documentacion/Informe_Ingesta_Masiva.pdf` y logs de auditoría real del motor PDI 11 con HSQLDB (conexiones adaptadas para el ensayo). Los logs no son capturas de tu PostgreSQL ni prueban el dialecto PostgreSQL. Generar las tres capturas en tu entorno y añadirlas a `evidencias/`. Publicar en GitHub institucional y Canvas; no se ha realizado la publicación. No subir contraseñas ni la distribución de Pentaho.  
