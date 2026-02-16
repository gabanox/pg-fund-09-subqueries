#!/bin/bash
# Validacion - Lab 9: Subqueries y CTEs

PASS=0
FAIL=0
TOTAL=6

DB="lab_subqueries"
PSQL="psql -U postgres -h localhost -d $DB -t -A"

echo "==========================================="
echo " Lab 9: Subqueries y CTEs - Validacion"
echo "==========================================="
echo ""

SQL_FILE="src/advanced_queries.sql"

if [ ! -f "$SQL_FILE" ]; then
    echo "ERROR: No se encuentra $SQL_FILE"
    exit 1
fi

# -------------------------------------------
# Ejercicio 1: Subquery en WHERE
# -------------------------------------------
echo -n "Ejercicio 1 - Subquery en WHERE (clientes con pedidos > promedio): "
RESULT=$(echo "
WITH avg_total AS (SELECT AVG(total) as avg_val FROM pedidos)
SELECT COUNT(DISTINCT c.id)
FROM clientes c
JOIN pedidos p ON c.id = p.cliente_id
WHERE p.total > (SELECT avg_val FROM avg_total);
" | $PSQL 2>/dev/null)

STUDENT=$(echo "
SELECT COUNT(*) FROM (
$(sed -n '/EJERCICIO 1/,/EJERCICIO 2/p' "$SQL_FILE" | grep -v '^\-\-' | grep -v 'EJERCICIO' | grep -v '^$' | head -20)
) AS student_result;
" | $PSQL 2>/dev/null)

if [ -n "$STUDENT" ] && [ "$STUDENT" != "0" ] && [ "$STUDENT" != "" ]; then
    echo "PASS (Consulta retorna resultados)"
    PASS=$((PASS + 1))
else
    echo "FAIL (La consulta no retorna resultados o tiene errores)"
    FAIL=$((FAIL + 1))
fi

# -------------------------------------------
# Ejercicio 2: EXISTS subquery
# -------------------------------------------
echo -n "Ejercicio 2 - Subquery con EXISTS: "
STUDENT_SQL=$(sed -n '/EJERCICIO 2/,/EJERCICIO 3/p' "$SQL_FILE" | grep -v '^\-\-' | grep -v 'EJERCICIO' | grep -v '^$' | head -20)

if echo "$STUDENT_SQL" | grep -iq "EXISTS"; then
    RESULT=$(echo "$STUDENT_SQL" | $PSQL 2>/dev/null)
    if [ -n "$RESULT" ]; then
        echo "PASS (Usa EXISTS y retorna resultados)"
        PASS=$((PASS + 1))
    else
        echo "FAIL (Usa EXISTS pero no retorna resultados)"
        FAIL=$((FAIL + 1))
    fi
else
    echo "FAIL (Debe usar EXISTS en la consulta)"
    FAIL=$((FAIL + 1))
fi

# -------------------------------------------
# Ejercicio 3: Subquery correlacionado en SELECT
# -------------------------------------------
echo -n "Ejercicio 3 - Subquery correlacionado en SELECT: "
STUDENT_SQL=$(sed -n '/EJERCICIO 3/,/EJERCICIO 4/p' "$SQL_FILE" | grep -v '^\-\-' | grep -v 'EJERCICIO' | grep -v '^$' | head -20)

if echo "$STUDENT_SQL" | grep -iq "SELECT.*SELECT"; then
    RESULT=$(echo "$STUDENT_SQL" | $PSQL 2>/dev/null)
    if [ -n "$RESULT" ]; then
        echo "PASS (Subquery correlacionado retorna resultados)"
        PASS=$((PASS + 1))
    else
        echo "FAIL (Subquery correlacionado no retorna resultados)"
        FAIL=$((FAIL + 1))
    fi
else
    echo "FAIL (Debe usar un subquery dentro del SELECT)"
    FAIL=$((FAIL + 1))
fi

# -------------------------------------------
# Ejercicio 4: CTE simple
# -------------------------------------------
echo -n "Ejercicio 4 - CTE simple: "
STUDENT_SQL=$(sed -n '/EJERCICIO 4/,/EJERCICIO 5/p' "$SQL_FILE" | grep -v '^\-\-' | grep -v 'EJERCICIO' | grep -v '^$' | head -20)

if echo "$STUDENT_SQL" | grep -iq "WITH"; then
    RESULT=$(echo "$STUDENT_SQL" | $PSQL 2>/dev/null)
    if [ -n "$RESULT" ]; then
        echo "PASS (CTE simple funciona correctamente)"
        PASS=$((PASS + 1))
    else
        echo "FAIL (CTE simple no retorna resultados)"
        FAIL=$((FAIL + 1))
    fi
else
    echo "FAIL (Debe usar WITH para crear una CTE)"
    FAIL=$((FAIL + 1))
fi

# -------------------------------------------
# Ejercicio 5: CTE recursiva
# -------------------------------------------
echo -n "Ejercicio 5 - CTE recursiva: "
STUDENT_SQL=$(sed -n '/EJERCICIO 5/,/EJERCICIO 6/p' "$SQL_FILE" | grep -v '^\-\-' | grep -v 'EJERCICIO' | grep -v '^$' | head -20)

if echo "$STUDENT_SQL" | grep -iq "RECURSIVE"; then
    RESULT=$(echo "$STUDENT_SQL" | $PSQL 2>/dev/null)
    if [ -n "$RESULT" ]; then
        echo "PASS (CTE recursiva funciona correctamente)"
        PASS=$((PASS + 1))
    else
        echo "FAIL (CTE recursiva no retorna resultados)"
        FAIL=$((FAIL + 1))
    fi
else
    echo "FAIL (Debe usar WITH RECURSIVE)"
    FAIL=$((FAIL + 1))
fi

# -------------------------------------------
# Ejercicio 6: Multiples CTEs
# -------------------------------------------
echo -n "Ejercicio 6 - Multiples CTEs: "
STUDENT_SQL=$(sed -n '/EJERCICIO 6/,$ p' "$SQL_FILE" | grep -v '^\-\-' | grep -v 'EJERCICIO' | grep -v '^$' | head -25)

CTE_COUNT=$(echo "$STUDENT_SQL" | grep -io "AS\s*(" | wc -l)
if [ "$CTE_COUNT" -ge 2 ]; then
    RESULT=$(echo "$STUDENT_SQL" | $PSQL 2>/dev/null)
    if [ -n "$RESULT" ]; then
        echo "PASS (Multiples CTEs funcionan correctamente)"
        PASS=$((PASS + 1))
    else
        echo "FAIL (Multiples CTEs no retornan resultados)"
        FAIL=$((FAIL + 1))
    fi
else
    echo "FAIL (Debe definir al menos 2 CTEs en una sola consulta)"
    FAIL=$((FAIL + 1))
fi

# -------------------------------------------
# Resumen
# -------------------------------------------
echo ""
echo "==========================================="
echo " Resultado: $PASS/$TOTAL ejercicios correctos"
echo "==========================================="

if [ $PASS -eq $TOTAL ]; then
    echo " *** LABORATORIO COMPLETADO ***"
    exit 0
else
    echo " Revisa los ejercicios marcados como FAIL"
    exit 1
fi
