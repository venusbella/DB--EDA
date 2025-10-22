DROP DATABASE IF EXISTS EDA;
CREATE DATABASE EDA CHARACTER SET utf8mb4;
USE EDA;

CREATE TABLE Cliente (
id INT PRIMARY KEY,
nombre VARCHAR(100),
telefono int (10),
direccion varchar (100)
);
CREATE TABLE Proveedor(
id_proveedor INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(100) NOT NULL,
telefono varchar (20),
direccion varchar (100)
);

CREATE TABLE Producto (
id_producto INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(100),
precio float,
cantidad int,
id_proveedor int UNSIGNED NOT NULL,
FOREIGN KEY (id_proveedor) REFERENCES Proveedor(id_proveedor)
);

CREATE TABLE Compra (
id_compra INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
fecha date,
cantidad int,
total float ,
id_cliente int  ,
id_producto INT  UNSIGNED NOT NULL,
FOREIGN KEY (id_cliente) REFERENCES cliente(id),
FOREIGN KEY (id_producto) REFERENCES Producto(id_producto)
);

insert into Cliente (id,nombre,telefono,direccion)
VALUES
(111, "Sebastian Martinez",10359-78426,"calle 25 #32a"),
(112, "Maria Castillo",85439-27162,"calle 50 #10a"),
(113, "Yaneth Medina",14785-24695,"calle 90 #44b"),
(114, "Fernando Velez",59874-25648,"calle 60 #54a"),
(115, "Samuel Sanchez",74165-487216,"carrera 25 #18a"),
(116, "Julietta Morales",95102-36870,"calle 18 #90a"),
(117, "Andres Mesa",90157-84623,"carrera 40 #44a"),
(118, "Camilo Puerta",96348-51027,"calle 30 #10a"),
(119, "Eliott Castillo",57841-269046,"carrera 10 #3a"),
(120, "Camila Ospina",63598-74125,"calle 12 #14a");
insert into Proveedor (nombre, telefono, direccion)
VALUES
("Accesorios mandy",2037649053,"calle 40 sur #24"),
("Bisuteria rey",1945302740,"carrera 45b #12"),
("Bisuteria royal",18943267430,"calle 12a #35"),
("Atelie accesorios",1239045632,"calle 71b #23"),
("Gold star accesorios",112300543674,"carrera 45a #30");

insert into Producto (nombre, precio, cantidad, id_proveedor)
VALUES
("Manilla oro",12000,50,2),
("Manilla plata",11000,50,2),
("Manilla mostacilla",14000,50,2),
("Aretas grandes",10000,40,1),
("Aretas pequeñas",6000,40,1),
("Aretas mostacilla",13000,40,1),
("Collar oro",20000,20,3),
("Collar plata",18000,20,3),
("Collar con dige",19000,20,3),
("Earcuff grande",9000,30,4),
("Earcuff pequeño",7000,30,4),
("Anillo oro",12000,20,5),
("Anillo plata",10000,20,5);


insert into compra (fecha, cantidad, total, id_cliente, id_producto)
values
("2024-01-05",3,21000,111,11),
("2024-01-10",4,40000,113,4),
("2024-01-20",2,18000,115,10),
("024-02-05",1,12000,114,1),
("2024-02-15",3,30000,116,13),
("2024-02-28",2,36000,117,8),
("2024-03-15",7,6000,119,5),
("2024-03-26",3,33000,118,2),
("2024-04-04",2,28000,112,3),
("2024-04-10",3,39000,111,6),
("2024-04-16",4,80000,112,7),
("2024-04-24",2,38000,115,9),
("2024-05-04",1,12000,114,12),
("2024-05-10",4,80000,116,7),
("2024-05-20",6,18000,120,5);

-- Consultas
-- 1

SELECT c.id, c.nombre, c.telefono
FROM compra as com
INNER JOIN cliente as c ON com.id_cliente = c.id
WHERE com.total = (SELECT MAX(total) FROM compra);

-- 2
SELECT SUM(cantidad) from compra;

-- 3
select sum(total) from compra;

-- 4

SELECT p.id_producto, p.nombre, SUM(com.cantidad) AS cantidad_total_vendida
FROM producto as p
JOIN compra as com ON p.id_producto = com.id_producto
GROUP BY p.id_producto, p.nombre
ORDER BY cantidad_total_vendida DESC
LIMIT 1;

-- 5 

SELECT p.id_producto, p.nombre, SUM(com.cantidad) AS cantidad_total_vendida
FROM producto as p
JOIN compra as com ON p.id_producto = com.id_producto
GROUP BY p.id_producto, p.nombre
ORDER BY cantidad_total_vendida ASC
LIMIT 1;

-- 6 

SELECT nombre FROM cliente
ORDER BY nombre ASC;

-- 7

SELECT p.id_producto, p.nombre, pr.id_proveedor, pr.nombre, pr.telefono
FROM producto as p
INNER JOIN proveedor as pr ON p.id_proveedor = pr.id_proveedor;

-- 8

SELECT nombre FROM proveedor
ORDER BY nombre ASC;

-- 9

SELECT p.id_producto, p.nombre, SUM(com.cantidad) AS cantidad_total_vendida
FROM producto as p
JOIN compra as com ON p.id_producto = com.id_producto
GROUP BY p.id_producto, p.nombre
ORDER BY p.id_producto ASC;

-- 10
SELECT p.id_producto, p.nombre, SUM(com.total) AS cantidad_total_vendida
FROM producto as p
JOIN compra as com ON p.id_producto = com.id_producto
GROUP BY p.id_producto, p.nombre
ORDER BY p.id_producto ASC;

