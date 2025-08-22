USE empleados;

INSERT INTO empleados.departamentos
(nombre_departamento, descripcion, presupuesto, ubicacion, creado_en, actualizado_en)
VALUES
('Tecnología', 'Departamento encargado de sistemas, desarrollo de software y soporte técnico', 1000000, 'Edificio A - Piso 2', NOW(), NOW()),
('Recursos Humanos', 'Gestión de personal, contrataciones y clima laboral', 500000, 'Edificio B - Piso 1', NOW(), NOW()),
('Big Data', 'Gestionar y Analizar grandes volumenes de datos', 800000, 'Edificio C - Piso 3', NOW(), NOW()),
('Marketing', 'Encargado de publicidad, redes sociales y estrategias de venta', 600000, 'Edificio D - Piso 4', NOW(), NOW()),
('Desarrollo Web', 'Se encargan de realizar Paginas Web', 1200000, 'Edificio E - Piso 1', NOW(), NOW());
