USE empleados;

INSERT INTO empleados.nomina 
(id_empleado, periodo_ano, periodo_mes, salario_base, horas_extra, bonos, comisiones, deducciones_fiscales, salario_neto, fecha_pago, estatus_pago)
VALUES
(7, 2025, 8, 20000, 10, 2000, 1500, 2000, 22500, '2025-08-31', 'Pendiente'),
(8, 2025, 8, 35000, 10, 2000, 1500, 3500, 35000, '2025-08-31', 'Pendiente'),
(9, 2025, 8, 28000, 10, 2000, 1500, 2800, 29700, '2025-08-31', 'Pendiente'),
(10, 2025, 8, 15000, 10, 2000, 1500, 1500, 18000, '2025-08-31', 'Pendiente'),
(11, 2025, 8, 18000, 10, 2000, 1500, 1800, 20700, '2025-08-31', 'Pendiente'),
(12, 2025, 8, 22000, 10, 2000, 1500, 2200, 24300, '2025-08-31', 'Pendiente');