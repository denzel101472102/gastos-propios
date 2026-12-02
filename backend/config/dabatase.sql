DROP DATABASE IF EXISTS sistema_financiero;
CREATE DATABASE sistema_financiero;
USE sistema_financiero;

CREATE TABLE ingresos (
    id_ingreso INT AUTO_INCREMENT PRIMARY KEY,
    nombre_ingreso VARCHAR(50),
    valor INT,
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE gastos (
    id_gasto INT AUTO_INCREMENT PRIMARY KEY,
    monto INT,
    fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
    categoria VARCHAR(50),
    id_ingreso INT,
    FOREIGN KEY (id_ingreso) REFERENCES ingresos(id_ingreso)
);

USE sistema_financiero;

INSERT INTO ingresos (nombre_ingreso, valor) VALUES 
('Pago de Nómina Quincena 1', 1800000),
('Proyecto Freelance Web', 650000),
('Venta de repuestos', 320000),
('Rendimientos Nu Colombia', 45000),
('Pago de Nómina Quincena 2', 1800000),
('Reembolso de gastos', 120000),
('Trabajo independiente Python', 450000),
('Venta de accesorio', 85000),
('Cashback compras', 25000),
('Bono por desempeño', 300000);

INSERT INTO gastos (monto, categoria, id_ingreso) VALUES 
(450000, 'Arriendo y servicios', 1),
(85000, 'Alimentación Sándwich Qbano', 1),
(120000, 'Gasolina y mantenimiento moto', 1),
(60000, 'Entretenimiento Cine Colombia', 2),
(35000, 'Suscripción streaming', 2),
(210000, 'Mercado quincenal', 5),
(45000, 'Comida rápida Little Caesars', 5),
(150000, 'Cuota Addi / Crédito', 5),
(90000, 'Repuesto y accesorios moto', 3),
(50000, 'Salida fin de semana', 10);