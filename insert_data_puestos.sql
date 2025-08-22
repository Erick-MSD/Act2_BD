USE empleados;

SELECT * FROM empleados.puestos;

INSERT INTO empleados.puestos
(nombre_puesto, descripcion, salario_minimo, salario_maximo, nivel, area_funcional, creado_en)
VALUES
('Analista de Datos', 'Analiza informacion para toma de decisiones', 19000, 27000, 'Mid', 'Big Data', NOW()),
('Analista de Sistemas', 'Encargado del análisis y diseño de sistemas informáticos', 30000, 50000, 'Senior', 'Tecnología', NOW()),
('Desarrollador Full Stack', 'Desarrolla aplicaciones web y mantiene sitios web', 25000, 40000, 'Senior', 'Desarrollo Web', NOW()),
('Desarrollador Frontend', 'Se encarga de hacer el UX/UI', 12000, 20000, 'Junior', 'Desarrollo Web', NOW()),
('Desarrollador Backend', 'Encargado de la lógica del servidor y la base de datos', 15000, 25000, 'Junior', 'Desarrollo Web', NOW());


SELECT * 
FROM empleados.puestos
ORDER BY id_puesto DESC
LIMIT 5;


