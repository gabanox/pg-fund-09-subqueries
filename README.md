# Subqueries y CTEs

## Descripcion
Tecnicas avanzadas de consulta: subqueries correlacionados, IN/EXISTS, y Common Table Expressions (WITH).

## Instrucciones

### Conexion a PostgreSQL
```bash
psql -U postgres -h localhost -d lab_subqueries
# Password: postgres
```

### Ejercicios

Abre el archivo `src/advanced_queries.sql` y completa los 6 ejercicios:

1. **Subquery en WHERE**: Encuentra clientes cuyos pedidos superan el promedio general usando un subquery en la clausula WHERE.
2. **Subquery con EXISTS**: Usa EXISTS para encontrar clientes que tienen pedidos cancelados.
3. **Subquery correlacionado en SELECT**: Calcula el total de pedidos completados por cliente usando un subquery dentro del SELECT.
4. **CTE simple**: Usa WITH para crear un resumen de clientes y filtrar los que tienen mas de un pedido.
5. **CTE recursiva**: Genera una serie de numeros del 1 al 10 con su factorial usando WITH RECURSIVE.
6. **Multiples CTEs**: Combina dos CTEs en una sola consulta para comparar ventas por ciudad contra el promedio general.

### Datos disponibles

- **clientes**: 20 registros (4 ciudades, 3 segmentos)
- **pedidos**: 40 registros (estados: completado, pendiente, cancelado)
- **detalle_pedido**: 80 registros (2 detalles por pedido)

### Conceptos clave

- **Subquery**: Consulta anidada dentro de otra consulta (en WHERE, SELECT, o FROM)
- **EXISTS**: Retorna TRUE si el subquery retorna al menos una fila
- **CTE (WITH)**: Define una tabla temporal nombrada para simplificar consultas complejas
- **CTE recursiva (WITH RECURSIVE)**: CTE que se referencia a si misma para generar datos iterativos

## Validacion
```bash
./validate.sh
```
