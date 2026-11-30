USE EmpresaDB;

--  1. Calcular el Salario promedio de todos los empleados.
SELECT AVG(Salario) AS Salario_promedio
FROM Empleado;

--  2. Obtener el Salario más alto y el Salario más bajo de la empresa.
SELECT MAX(Salario) AS Salario_mas_alto,
       MIN(Salario) AS Salario_mas_bajo
FROM Empleado;

--  3. Contar el número total de empleados registrados.
SELECT COUNT(*) AS total_empleados
FROM Empleado;

--  4. Calcular la suma de todos los Salarios de la empresa.
SELECT SUM(Salario) AS suma_Salarios
FROM Empleado;

--  5. Determinar la Edad promedio de los empleados.
SELECT AVG(Edad) AS Edad_promedio
FROM Empleado;

--  6. Determinar cuántos empleados tiene cada departamento.
SELECT d.NombreDepto,
       COUNT(e.EmpID) AS cantidad_empleados
FROM Departamento AS d
LEFT JOIN Empleado AS e
       ON e.DeptID = d.DeptID
GROUP BY d.DeptID, d.NombreDepto
ORDER BY d.NombreDepto;

--  7. Calcular el Salario promedio de cada departamento.
SELECT d.NombreDepto,
       AVG(e.Salario) AS Salario_promedio
FROM Departamento AS d
LEFT JOIN Empleado AS e
       ON e.DeptID = d.DeptID
GROUP BY d.DeptID, d.NombreDepto
ORDER BY d.NombreDepto;

--  8. Mostrar los departamentos cuya cantidad de empleados sea superior a 3.
SELECT d.NombreDepto,
       COUNT(e.EmpID) AS cantidad_empleados
FROM Departamento AS d
LEFT JOIN Empleado AS e
       ON e.DeptID = d.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING COUNT(e.EmpID) > 3
ORDER BY cantidad_empleados DESC, d.NombreDepto;

--  9. Mostrar los departamentos cuyo Salario promedio sea superior a $4.000.000.
SELECT d.NombreDepto,
       AVG(e.Salario) AS Salario_promedio
FROM Departamento AS d
JOIN Empleado AS e
     ON e.DeptID = d.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING AVG(e.Salario) > 4000000
ORDER BY Salario_promedio DESC;

--  10. Identificar el Salario máximo registrado en cada departamento.
SELECT d.NombreDepto,
       MAX(e.Salario) AS Salario_maximo
FROM Departamento AS d
LEFT JOIN Empleado AS e
       ON e.DeptID = d.DeptID
GROUP BY d.DeptID, d.NombreDepto
ORDER BY d.NombreDepto;

--  11. Mostrar el nombre y apellido de cada empleado junto con el nombre de su departamento.
SELECT e.Nombre,
       e.Apellido,
       d.NombreDepto
FROM Empleado AS e
JOIN Departamento AS d
     ON d.DeptID = e.DeptID
ORDER BY e.Apellido, e.Nombre;

--  12. Consultar los empleados que pertenecen al departamento de Tecnología.
SELECT e.*
FROM Empleado AS e
JOIN Departamento AS d
     ON d.DeptID = e.DeptID
WHERE d.NombreDepto = 'Tecnologia'
ORDER BY e.Apellido, e.Nombre;

--  13. Mostrar el nombre de cada departamento y la cantidad de empleados asociados.
SELECT d.NombreDepto,
       COUNT(e.EmpID) AS cantidad_empleados
FROM Departamento AS d
LEFT JOIN Empleado AS e
       ON e.DeptID = d.DeptID
GROUP BY d.DeptID, d.NombreDepto
ORDER BY d.NombreDepto;

--  14. Consultar los empleados que trabajan en departamentos ubicados en el edificio principal.
SELECT e.*,
       d.NombreDepto,
       d.Ubicacion
FROM Empleado AS e
JOIN Departamento AS d
     ON d.DeptID = e.DeptID
WHERE d.Ubicacion LIKE '%Edificio principal%'
ORDER BY d.NombreDepto, e.Apellido, e.Nombre;

--  15. Mostrar departamento, empleado y Salario; ordenar por departamento y Salario descendente.
SELECT d.NombreDepto,
       CONCAT(e.Nombre, ' ', e.Apellido) AS nombre_completo,
       e.Salario
FROM Empleado AS e
JOIN Departamento AS d
     ON d.DeptID = e.DeptID
ORDER BY d.NombreDepto, e.Salario DESC;

--  16. Consultar empleados con Salario superior al promedio de la empresa.
SELECT e.*
FROM Empleado AS e
WHERE e.Salario > (SELECT AVG(Salario) FROM Empleado)
ORDER BY e.Salario DESC;

--  17. Identificar empleados que reciben el Salario más alto de toda la empresa.
SELECT e.*
FROM Empleado AS e
WHERE e.Salario = (SELECT MAX(Salario) FROM Empleado)
ORDER BY e.Apellido, e.Nombre;

--  18. Consultar empleados cuyo Salario supere el promedio de su departamento.
SELECT e.*,
       d.NombreDepto
FROM Empleado AS e
JOIN Departamento AS d
     ON d.DeptID = e.DeptID
WHERE e.Salario > (
    SELECT AVG(e2.Salario)
    FROM Empleado AS e2
    WHERE e2.DeptID = e.DeptID
)
ORDER BY d.NombreDepto, e.Salario DESC;

--  19. Identificar el departamento o departamentos con mayor número de empleados.
SELECT d.NombreDepto,
       COUNT(e.EmpID) AS cantidad_empleados
FROM Departamento AS d
LEFT JOIN Empleado AS e
       ON e.DeptID = d.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING COUNT(e.EmpID) = (
    SELECT MAX(conteo_empleados)
    FROM (
        SELECT COUNT(e2.EmpID) AS conteo_empleados
        FROM Departamento AS d2
        LEFT JOIN Empleado AS e2
               ON e2.DeptID = d2.DeptID
        GROUP BY d2.DeptID
    ) AS conteos_por_departamento
)
ORDER BY d.NombreDepto;

