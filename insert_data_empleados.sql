USE empleados;

INSERT INTO empleados.empleados 
(numero_empleado, nombre, apellido_paterno, apellido_materno, email, telefono, fecha_nacimiento, genero, direccion, fecha_ingreso, estatus, id_departamento, id_puesto, salario_base, creado_en, actualizado_en)
VALUES
('E001', 'Josue', 'Murillo', 'Gomez', 'jouse.murillo@empresa.com', '8123456789', '1990-05-12', 'M', 'Calle A #123', '2023-01-15', 'Activo', 3, 23, 20000, NOW(), NOW()),
('E002', 'Erick', 'Santiago', 'Diaz', 'erick.santiago@empresa.com', '8112345678', '1992-07-20', 'F', 'Av. B #456', '2023-02-10', 'Activo', 1, 24, 35000, NOW(), NOW()),
('E003', 'Andres', 'Abarca', 'Ulloa', 'andres.abarca@empresa.com', '8134567890', '1995-09-05', 'M', 'Calle C #789', '2023-03-01', 'Activo', 5, 25, 28000, NOW(), NOW()),
('E004', 'Brissia', 'Smith', 'Olguin', 'brissia.smith@empresa.com', '8123987456', '1998-12-15', 'F', 'Colonia D #321', '2023-04-01', 'Activo', 5, 26, 15000, NOW(), NOW()),
('E005', 'Omar', 'Guevara', 'Cavazos', 'omar.guevara@empresa.com', '8198765432', '1993-03-25', 'M', 'Privada E #654', '2023-05-01', 'Inactivo', 5, 27, 18000, NOW(), NOW()),
('E006', 'Gael', 'Marroquin', 'Torres', 'gael.marroquin@empresa.com', '8187654321', '1991-11-30', 'M', 'Calle F #987', '2023-06-01', 'Activo', 2, 24, 22000, NOW(), NOW());