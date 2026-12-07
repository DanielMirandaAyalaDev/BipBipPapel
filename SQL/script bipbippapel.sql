DROP DATABASE IF EXISTS bipbiopapel;
CREATE DATABASE bipbiopapel;
USE bipbiopapel;

-- 1. Tabla usuario
CREATE TABLE usuario (
    id_usuario INT  PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nombre_completo_usuario VARCHAR(100) NOT NULL,
    rol_usuario VARCHAR(45) NOT NULL,
    correo_usuario VARCHAR(100) NOT NULL UNIQUE,
    contrasenia VARCHAR(15) NOT NULL,
    telefono_usuario VARCHAR(15)
);

-- 2. Tabla mensaje_contacto (1:N desde usuario)
CREATE TABLE mensaje_contacto (
    id_mensaje INT NOT NULL AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    asunto VARCHAR(100) NOT NULL,
    mensaje TEXT NOT NULL,
    fecha_mensaje DATETIME NOT NULL,
    PRIMARY KEY (id_mensaje),
    CONSTRAINT fk_mensaje_usuario FOREIGN KEY (id_usuario)
        REFERENCES usuario (id_usuario)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 3. Tabla categoria
CREATE TABLE categoria (
    id_categoria INT NOT NULL AUTO_INCREMENT,
    nombre_categoria VARCHAR(50) NOT NULL,
    descripcion_categoria VARCHAR(100),
    PRIMARY KEY (id_categoria)
);

-- 4. Tabla productos (1:N desde categoria)
CREATE TABLE productos (
    id_producto INT NOT NULL AUTO_INCREMENT,
    id_categoria INT NOT NULL,
    nombre_producto VARCHAR(50) NOT NULL,
    descripcion_producto VARCHAR(100),
    precio DECIMAL(12,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    imagen VARCHAR(150),
    texto_personalizado VARCHAR(100),
    diseno_personalizado VARCHAR(150),
    color_personalizado VARCHAR(50),
    costo_personalizacion DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (id_producto),
    CONSTRAINT fk_productos_categoria FOREIGN KEY (id_categoria)
        REFERENCES categoria (id_categoria)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 5. Tabla pedido (1:N desde usuario)
CREATE TABLE pedido (
    id_pedido INT NOT NULL AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    fecha_pedido DATETIME NOT NULL,
    metodo_pago VARCHAR(45) NOT NULL,
    total DECIMAL(12,2) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    PRIMARY KEY (id_pedido),
    CONSTRAINT fk_pedido_usuario FOREIGN KEY (id_usuario)
        REFERENCES usuario (id_usuario)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 6. Tabla detalle_pedido (1:N desde pedido y 1:N desde productos)
CREATE TABLE detalle_pedido (
    id_detalle INT NOT NULL AUTO_INCREMENT,
    id_pedido INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (id_detalle),
    CONSTRAINT fk_detalle_pedido FOREIGN KEY (id_pedido)
        REFERENCES pedido (id_pedido)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_detalle_producto FOREIGN KEY (id_producto)
        REFERENCES productos (id_producto)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- =====================================================================
-- INSERCIÓN DE 5 REGISTROS FICTICIOS POR TABLA
-- =====================================================================

-- Registros en usuario (5)
INSERT INTO usuario (nombre_completo_usuario, rol_usuario, correo_usuario, contrasenia, telefono_usuario) VALUES
('Valeria Mendoza Ríos', 'ADMIN', 'valeria.mendoza@bipbipapel.mx', 'admin', '5512345678'),
('Carlos Alberto Núñez', 'CLIENTE', 'carlos.nunez@correo.mx', '1234', '5523456789'),
('Sofía Gabriela Ortiz', 'CLIENTE', 'sofia.ortiz@correo.mx', '1234', '5534567890'),
('Diego Armando Castro', 'CLIENTE', 'diego.castro@correo.mx', '1234', '5545678901'),
('Mariana Fernanda López', 'CLIENTE', 'mariana.lopez@bipbipapel.mx', '1234', '5556789012');
select * from usuario;


-- Registros en mensaje_contacto (5)
INSERT INTO mensaje_contacto (id_usuario, asunto, mensaje, fecha_mensaje) VALUES
(2, 'Consulta sobre libretas personalizadas', 'Hola, quisiera saber si puedo pedir 30 libretas con el logo de mi empresa.', '2026-11-10 09:30:00'),
(3, 'Cambio de color en agenda', 'Buen día, en mi último pedido preferiría el color lila en lugar de rosa.', '2026-11-12 14:15:00'),
(4, 'Tiempo de entrega a domicilio', '¿Cuánto tarda en llegar un pedido estándar al Estado de México?', '2026-11-15 11:05:00'),
(2, 'Factura de pedido anterior', 'Solicito por favor apoyo para generar la factura de mi compra pasada.', '2026-11-20 16:40:00'),
(3, 'Disponibilidad de stickers troquelados', '¿Tienen disponibilidad de planillas de stickers para eventos?', '2026-12-01 10:20:00');

select * from mensaje_contacto;


-- Registros en categoria (5)
INSERT INTO categoria (nombre_categoria, descripcion_categoria) VALUES
('Libretas', 'Cuadernos y libretas cocidas o de argolla con portada personalizable'),
('Agendas', 'Agendas anuales, semanales y planeadores diarios'),
('Papelería Social', 'Invitaciones, tarjetas de agradecimiento y sobres decorados'),
('Stickers y Etiquetas', 'Calcomanías troqueladas, etiquetas escolares y de embalaje'),
('Accesorios de Escritorio', 'Separadores, carpetas, postales y organizadores de papel');

select * from categoria;


-- Registros en productos (5)
INSERT INTO productos (
    id_categoria, nombre_producto, descripcion_producto, precio, stock, imagen,
    texto_personalizado, diseno_personalizado, color_personalizado, costo_personalizacion
) VALUES
(1, 'Libreta Italiana A5', 'Libreta de 160 hojas rayadas con pasta dura', 145.00, 40, '/img/libreta-a5.jpg', 'Carlos Núñez', '/disenos/botanico-a5.png', 'Verde Olivo', 35.00),
(2, 'Agenda Semanal 2027', 'Agenda con vista semanal y sección de notas', 220.00, 25, '/img/agenda-2027.jpg', 'Sofía Ortiz', '/disenos/minimal-2027.png', 'Lila Pastel', 45.00),
(3, 'Set Tarjetas Agradecimiento', 'Paquete de 20 tarjetas con sobres kraft', 180.00, 50, '/img/tarjetas-set.jpg', 'Gracias por acompañarnos', '/disenos/floral-dorado.png', 'Marfil', 50.00),
(4, 'Pack Stickers Troquelados', 'Planilla de 24 stickers vinílicos resistentes', 75.00, 100, '/img/stickers-pack.jpg', 'Bip Bip Edición', '/disenos/ilustracion-01.png', 'Multicolor', 20.00),
(5, 'Carpeta Folio Personalizada', 'Carpeta rígida tamaño carta con elástico', 130.00, 35, '/img/carpeta-folio.jpg', 'Proyectos 2027', '/disenos/geometrico.png', 'Azul Marino', 30.00);

select * from productos;


-- Registros en pedido (5)
INSERT INTO pedido (id_usuario, fecha_pedido, metodo_pago, total, direccion) VALUES
(2, '2026-11-11 12:00:00', 'Tarjeta de débito', 360.00, 'Av. Universidad 120, Col. Del Valle, CDMX'),
(3, '2026-11-13 15:25:00', 'Transferencia SPEI', 530.00, 'Calle Hidalgo 45, Centro, Toluca, Edo. Méx.'),
(4, '2026-11-16 18:10:00', 'Tarjeta de crédito', 190.00, 'Blvd. Manuel Ávila Camacho 88, Naucalpan, Edo. Méx.'),
(2, '2026-11-21 09:50:00', 'Efectivo', 230.00, 'Av. Universidad 120, Col. Del Valle, CDMX'),
(3, '2026-12-02 13:30:00', 'Tarjeta de crédito', 320.00, 'Calle Hidalgo 45, Centro, Toluca, Edo. Méx.');
select * from pedido;

-- Registros en detalle_pedido (5)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(1, 1, 2, 180.00),
(2, 2, 2, 265.00),
(3, 4, 2, 95.00),
(4, 3, 1, 230.00),
(5, 5, 2, 160.00);

select * from detalle_pedido;