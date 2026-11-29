# RetailChain | Inventario de sucursales con UNION y UNION ALL

La práctica consolida el catálogo de dos sucursales y conserva el detalle que necesita Operaciones para auditar el stock.

## Cómo ejecutar en SQL Server

1. En SSMS, seleccioná una base de práctica y ejecutá [schema.sql](schema.sql) completo. El script reemplaza las dos tablas de inventario si ya existen y carga siete filas por sucursal.
2. Abrí [soluciones.sql](soluciones.sql), seleccioná la misma base de datos y ejecutá el archivo completo. Vas a ver cuatro grillas. Las dos primeras muestran el catálogo y el detalle de stock. Las últimas muestran sus conteos y el stock total.

## ¿Cuántas filas devuelve cada consulta y por qué?

| Consulta | Resultado esperado |
| --- | --- |
| Catálogo con `UNION` | 11 filas |
| Detalle con `UNION ALL` | 14 filas |
| Comparación | `filas_union = 11`, `filas_union_all = 14`, `unidades_stock_total = 200` |

En el catálogo se comparan `id_producto`, `nombre_producto` y `categoria`. Para los productos **103**, **104** y **106**, esas tres columnas coinciden en Norte y Sur. `UNION` elimina una copia de cada fila repetida, así que de 14 filas quedan 11. Las webcams **107** y **111** aparecen en el catálogo porque tienen ID distintos aunque comparten nombre y categoría.

Si se incluyera el stock en el catálogo, las dos filas del monitor **103** serían distintas porque Norte tiene 5 unidades y Sur tiene 3. Lo mismo ocurre con el 104 y el 106, por lo que con esas cuatro columnas `UNION` devolvería 14 filas en estos datos.

En la auditoría, `UNION ALL` conserva los siete registros de cada sucursal. El conteo es **14 registros** y la suma de stock es **200 unidades físicas** (100 de Norte y 100 de Sur).

## ¿Por qué UNION ALL suele ser más eficiente?

`UNION ALL` combina los resultados sin buscar filas repetidas. `UNION` agrega una deduplicación sobre todas las columnas seleccionadas. Según el plan, el motor puede ordenar las filas para detectar duplicados o usar una tabla hash para identificarlos. Ese trabajo puede aumentar el uso de CPU y memoria. [Referencia de operadores de SQL Server](https://learn.microsoft.com/en-us/sql/relational-databases/showplan-logical-and-physical-operators-reference)

## ¿En qué casos de negocio usaría cada operador?

- **UNION.** Armar una lista de contactos para una campaña combinando dos formularios. Si antes se normaliza el correo y se selecciona solo esa columna, una dirección repetida queda una vez.
- **UNION ALL.** Consolidar el registro de cobros de dos cajas. Dos personas pueden pagar el mismo importe a la misma hora. Ambos cobros deben conservarse para conciliar la recaudación.

## ¿Qué pasa si el número o los tipos de columnas no coinciden?

Las consultas deben devolver el mismo número de columnas, en el mismo orden, con tipos compatibles por posición. SQL Server devuelve el **error 205** si un `SELECT` tiene, por ejemplo, cuatro columnas y el otro tiene tres. Cuando los tipos difieren, el motor puede convertir uno al tipo de mayor precedencia. Si intenta convertir un texto como `Laptop` a `INT`, la conversión falla con el **error 245**. Podés usar `CAST` para hacer explícito un tipo común compatible. [Reglas de UNION](https://learn.microsoft.com/en-us/sql/t-sql/language-elements/set-operators-union-transact-sql) · [Conversiones en SQL Server](https://learn.microsoft.com/en-us/sql/t-sql/functions/cast-and-convert-transact-sql)
