-- Lab 9: Subqueries y CTEs
-- Conectate a la base de datos: \c lab_subqueries
-- Completa cada ejercicio reemplazando los comentarios con tu codigo SQL

-- =============================================================================
-- EJERCICIO 1: Subquery en WHERE
-- Encuentra los clientes cuyos pedidos tienen un total mayor al promedio
-- de todos los pedidos.
-- Columnas esperadas: nombre, ciudad, segmento
-- =============================================================================

-- Escribe tu consulta aqui:


-- =============================================================================
-- EJERCICIO 2: Subquery con EXISTS
-- Encuentra los clientes que tienen al menos un pedido con estado 'cancelado'.
-- Usa EXISTS en lugar de IN.
-- Columnas esperadas: id, nombre, ciudad
-- =============================================================================

-- Escribe tu consulta aqui:


-- =============================================================================
-- EJERCICIO 3: Subquery correlacionado en SELECT
-- Para cada cliente, muestra su nombre y el total acumulado de todos sus
-- pedidos completados (estado = 'completado') como una subquery en el SELECT.
-- Columnas esperadas: nombre, total_completados
-- =============================================================================

-- Escribe tu consulta aqui:


-- =============================================================================
-- EJERCICIO 4: CTE simple (Common Table Expression)
-- Usa WITH para crear una CTE llamada 'resumen_clientes' que contenga:
-- cliente_id, nombre, cantidad de pedidos, suma total de pedidos.
-- Luego selecciona de la CTE los clientes con mas de 1 pedido.
-- Columnas esperadas: nombre, num_pedidos, total_gastado
-- =============================================================================

-- Escribe tu consulta aqui:


-- =============================================================================
-- EJERCICIO 5: CTE recursiva
-- Crea una CTE recursiva que genere una serie de numeros del 1 al 10,
-- y para cada numero muestre el factorial.
-- Columnas esperadas: n, factorial
-- =============================================================================

-- Escribe tu consulta aqui:


-- =============================================================================
-- EJERCICIO 6: Multiples CTEs en una sola consulta
-- Crea una consulta con dos CTEs:
--   CTE 1 'ventas_por_ciudad': ciudad, total de ventas (sum de pedidos completados)
--   CTE 2 'promedio_general': el promedio general de ventas por ciudad
-- Luego selecciona las ciudades cuyas ventas superan el promedio general.
-- Columnas esperadas: ciudad, total_ventas, promedio_general
-- =============================================================================

-- Escribe tu consulta aqui:

