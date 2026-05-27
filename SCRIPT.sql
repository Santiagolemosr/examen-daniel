create database examen_sql;
use examen_sql;

create table productos (
id_producto int auto_increment primary key,
nombre varchar(50),
precio decimal (10,2),
fecha date,
id_proveedor int,
id_subcategoria int,
foreign  key  (id_subcategoria) references subcategorias ( id_subcategoria),
foreign  key  (id_proveedor) references proveedores ( id_proveedor)
);

create table categorias (
id_categoria int auto_increment primary key,
nombre varchar(50)
);

create table subcategorias (
id_subcategoria int auto_increment primary key,
nombre varchar(50),
id_categoria int,
foreign  key  (id_categoria) references categorias ( id_categoria)
);

create table proveedores (
id_proveedor int auto_increment primary key,
nombre varchar(50),
nit int
);

create table cliente (
id_cliente int auto_increment primary key,
nombre varchar(50),
telefono varchar(100)
);

create table ventas (
id_ventas int auto_increment primary key,
nombre varchar(50),
id_cliente int,
id_administrador int,
fecha time, 
total int,
foreign  key  (id_cliente) references cliente( id_cliente),
foreign  key  (id_administrador) references administradores ( id_administrador)
);

create table detalle_venta (
id_detalle int auto_increment primary key,
id_ventas int,
id_producto int,
cantidad int, 
precio_unitario decimal (10,2),
foreign key(id_ventas) references ventas (id_ventas),
foreign key(id_producto) references productos (id_producto)
);

create table administradores (
id_administrador int auto_increment primary key,
nombre varchar(50)
);



/* CONSULTAS*/

/*EJ1*/
select 
p.nombre , c.nombre , s.nombre
from productos p 
inner join subcategorias s 
on p.id_subcategoria = s.id_subcategoria
inner join categorias c 
on s.id_categoria = c.id_categoria
order by p.id_producto Desc;


select*from categorias;


/*ej2*/
select 
 c.nombre  as cliente,
 a.nombre  as administrador,
 v.total,
 v.fecha 
from ventas v
inner join cliente c 
on v.id_cliente = c.id_cliente
inner join administradores a 
on v.id_administrador = a.id_administrador
order by v.fecha Desc;

insert into categorias (nombre)
values 
("hogar"),
("tecnologia");

SELECT
    p.nombre AS producto,
    dv.cantidad AS cantidad,
    dv.precio_unitario AS precio_unitario,
    (dv.cantidad * dv.precio_unitario) AS subtotal
FROM detalle_ventas dv
INNER JOIN productos p
ON dv.id_producto = p.id_producto
WHERE dv.id_venta = 1;

 SELECT 
productos.nombre AS producto,
detalle_venta.cantidad,
detalle_venta.precio_unitario,
(detalle_venta.cantidad * detalle_venta.precio_unitario) AS subtotal
FROM detalle_venta
INNER JOIN productos
ON detalle_venta.id_producto = productos.id_producto
WHERE detalle_venta.id_ventas = 1;



SELECT 
productos.nombre AS producto,
proveedores.nombre AS proveedor,
proveedores.nit
FROM productos
INNER JOIN proveedores
ON productos.id_proveedor = proveedores.id_proveedor;


SELECT 
categorias.nombre AS categoria,
SUM(detalle_venta.cantidad * detalle_venta.precio_unitario) AS total_vendido
FROM detalle_venta
INNER JOIN productos
ON detalle_venta.id_producto = productos.id_producto
INNER JOIN subcategorias
ON productos.id_subcategoria = subcategorias.id_subcategoria
INNER JOIN categorias
ON subcategorias.id_categoria = categorias.id_categoria
GROUP BY categorias.nombre;


INSERT INTO categorias (nombre)
VALUES
('Tecnología'),
('Hogar'),
('Ropa'),
('Deportes');
INSERT INTO subcategorias (nombre, id_categoria)
VALUES
('Computadores', 1),
('Celulares', 1),
('Cocina', 2),
('Muebles', 2);


INSERT INTO proveedores (nombre, nit)
VALUES
('TecnoShop', 123456),
('HogarPlus', 654321),
('ModaCenter', 987654);

INSERT INTO productos (nombre, precio, fecha, id_proveedor, id_subcategoria)
VALUES
('Laptop Lenovo', 2500000, '2026-05-20', 1, 1),
('iPhone 14', 4200000, '2026-05-20', 1, 2),
('Sartén', 80000, '2026-05-20', 2, 3),
('Camisa Nike', 120000, '2026-05-20', 3, 5);

INSERT INTO cliente (nombre, telefono)
VALUES
('Santiago', '3001284567'),
('Maria', '3019876543');

INSERT INTO administradores (nombre)
VALUES
('Carlos'),
('Andres');

INSERT INTO ventas (nombre, id_cliente, id_administrador, fecha, total)
VALUES
('Venta 1', 1, 1, '10:30:00', 5000000),
('Venta 2', 2, 2, '11:00:00', 200000);

INSERT INTO detalle_venta (id_ventas, id_producto, cantidad, precio_unitario)
VALUES
(1, 1, 1, 2500000),
(1, 2, 1, 4200000),
(2, 3, 2, 80000),
(2, 4, 1, 120000);

