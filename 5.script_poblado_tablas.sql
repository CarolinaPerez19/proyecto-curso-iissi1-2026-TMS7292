-- Insertar datos en la tabla de Usuarios
INSERT INTO Usuarios ( nombre, apellidos, correo, contraseña, esCliente) VALUES
('Carolina', 'Pérez Soria', 'carolinaperezsoria@gmail.com', '123456789', FALSE),
('Elena Joanna', 'Cook Gonzalez' , 'elenajoannacookgonzalez@gmail.com', '123456789', TRUE),
('Marco', 'Toajas Samaniego' , 'marcotoajassamaniego@gmail.com', '123456789', TRUE),
('Carmen', 'Gavira Baeza', 'carmengavirabaeza@gmail.com', '123456789', TRUE),
('Ana',    'López García',   'analopezgarcia@gmail.com', '123456789',    TRUE),
('Luis',   'Pérez Ruiz',     'luisperezruiz@gmail.com', '123456789',   TRUE),
('Marta',  'Sánchez Gil',    'martasanchezgil@gmail.com', '123456789',  TRUE),
('Carlos', 'Domínguez Vega', 'carlosdominguezvega@gmail.com', '123456789',  TRUE),
('Laura',  'Fernández Mora', 'laurafernandezmora@gmail.com',  '123456789',  TRUE);

-- Insertar datos en la tabla de Localidades
INSERT INTO Localidades (localidadId, nombre, ubicación, aforo, descripción, precioAlquiler, observaciones) VALUES
(1,  'Salón Jardín',          'Calle Mayor 12, Vitoria',               100, 'Salón con jardín exterior',                 1200.00, 'Disponible todo el año'),
(2,  'Sala Ejecutiva',        'Avenida Gasteiz 45, Vitoria',            60, 'Sala para reuniones y cócteles',             800.00, NULL),
(3,  'Gran Salón Real',       'Plaza Nueva 3, Vitoria',                150, 'Salón de banquetes con escenario',          2500.00, 'Incluye equipo de sonido'),
(4,  'Terraza Panorama',      'Paseo de la Senda 8, Vitoria',           80, 'Terraza con vistas a la ciudad',            1500.00, 'Solo en buen tiempo'),
(5,  'Bodega del Valle',      'Camino de la Rioja 21, Laguardia',      200, 'Bodega con sala de barricas y catas',       3200.00, 'Incluye visita guiada opcional'),
(6,  'Palacio de los Duques', 'Calle Fray Zacarías 5, Vitoria',        250, 'Palacio histórico con salones de gala',     5000.00, 'Requiere fianza'),
(7,  'Finca Los Olivos',      'Carretera de Elvillar km 3, Vitoria',   180, 'Finca campestre con carpa y jardines',      2800.00, 'Aparcamiento propio'),
(8,  'Sala Boutique',         'Calle Dato 30, Vitoria',                 35, 'Sala íntima para celebraciones pequeñas',    600.00, NULL),
(9,  'Salón Cristal',         'Gran Vía 10, Bilbao',                   120, 'Salón acristalado en hotel céntrico',       2200.00, 'Acceso para sillas de ruedas'),
(10, 'Atelier Gastronómico',  'Calle Prado 14, Vitoria',                50, 'Espacio con cocina abierta y show cooking',  1100.00, 'Ideal para degustaciones'),
(11, 'Palacio de Congresos',  'Avenida de los Olmos 2, Vitoria',       400, 'Auditorio y salas para eventos de empresa', 6500.00, 'Incluye proyector y wifi'),
(12, 'Casa Rural Aldea',      'Barrio San Roque s/n, Zuia',             70, 'Casa rural con comedor y chimenea',          900.00, 'Alojamiento no incluido');

-- Insertar datos en la tabla de Alérgenos
INSERT INTO Alergenos (alergenoId, nombre) VALUES
(1,'Gluten'),
(2,'Lactosa'),
(3,'Huevo'),
(4,'Frutos secos'),
(5,'Pescado'),
(6,'Crustáceos'),
(7,'Cacahuetes'),
(8,'Soja'),
(9,'Apio'),
(10,'Mostaza'),
(11,'Sésamo'),
(12,'Sulfitos'),
(13,'Moluscos'),
(14,'Altramuces');

-- Insertar datos en la tabla de Ingredientes
INSERT INTO Ingredientes (ingredienteId, nombre) VALUES
(1,'Tomate'),
(2,'Harina de trigo'),
(3,'Leche'),
(4,'Huevo'),
(5,'Almendra'),
(6,'Merluza'),
(7,'Pollo'),
(8,'Arroz'),
(9,'Patata'),
(10,'Aceite de oliva'),
(11,'Gambas'),
(12,'Mejillones'),
(13,'Cacahuete'),
(14,'Salsa de soja'),
(15,'Apio'),
(16,'Mostaza'),
(17,'Sésamo'),
(18,'Vino blanco'),
(19,'Ternera'),
(20,'Cerdo'),
(21,'Queso'),
(22,'Nata'),
(23,'Chocolate'),
(24,'Cebolla'),
(25,'Pimiento'),
(26,'Espárragos'),
(27,'Pan'),
(28,'Calamar'),
(29,'Bacalao'),
(30,'Lentejas'),
(31,'Azúcar'),
(32,'Pasta');

-- Insertar en la tabla de Platos
INSERT INTO Platos (platoId, nombre, precio) VALUES
(1,'Ensalada de tomate',8.50),
(2,'Croquetas de pollo',10.00),
(3,'Merluza al horno',18.00),
(4,'Arroz con pollo',14.00),
(5,'Tarta de almendra',6.00),
(6,'Flan de huevo',5.00),
(7,'Tortilla española',9.00),
(8,'Gambas al ajillo',16.00),
(9,'Mejillones en salsa',12.50),
(10,'Solomillo de ternera',24.00),
(11,'Cochinillo asado',26.00),
(12,'Bacalao al pil-pil',20.00),
(13,'Espárragos con vinagreta',11.00),
(14,'Pasta al pesto',13.00),
(15,'Gazpacho',7.50),
(16,'Lentejas estofadas',9.50),
(17,'Calamares a la romana',13.50),
(18,'Tarta de queso',6.50),
(19,'Mousse de chocolate',6.00),
(20,'Wok de pollo y verduras',15.00),
(21,'Pollo satay',14.50),
(22,'Tostas de queso y tomate',8.00),
(23,'Helado de vainilla',4.50);

-- Insertar en la tabla de Menus
INSERT INTO Menus (menuId, descripcion, tipoEvento) VALUES
(1,  'Menú celebración: entrante, plato principal y postre', 'particular'),
(2,  'Menú familiar: platos tradicionales para compartir', 'particular'),
(3,  'Menú ejecutivo: comida de negocios de tres platos', 'corporativo'),
(4,  'Menú cóctel: aperitivos para networking', 'corporativo'),
(5,  'Menú boda: marisco, pescado, carne y tarta nupcial', 'particular'),
(6,  'Menú cumpleaños: raciones variadas y postre', 'particular'),
(7,  'Menú vegetariano: platos sin carne ni pescado', 'particular'),
(8,  'Menú de mariscos: especial para amantes del mar', 'particular'),
(9,  'Menú comunión: platos suaves y helado', 'particular'),
(10, 'Menú congreso: comida rápida y ligera entre ponencias', 'corporativo'),
(11, 'Menú de gala empresarial: cena de cuatro platos', 'corporativo'),
(12, 'Menú reunión de equipo: almuerzo sencillo', 'corporativo'),
(13, 'Menú fin de año de empresa: cena de celebración', 'corporativo'),
(14, 'Menú tradicional vasco: bacalao, cochinillo y lentejas', 'particular');

-- Insertar en la tabla de Reservas
INSERT INTO Reservas (reservaId, fechaHoraInicio, fechaHoraFinal, comensales, presupuesto, tipoEvento, estado, usuarioId, supervisor, localidadId) VALUES
(1,  '2026-12-20 14:00:00', '2026-12-20 20:00:00',  80,  4800.00, 'particular',  'aceptada',    (SELECT usuarioId FROM Usuarios WHERE correo='analopezgarcia@gmail.com'),           (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 1),
(2,  '2026-12-22 20:00:00', '2026-12-22 23:30:00',  40,  3000.00, 'corporativo', 'pendiente',   (SELECT usuarioId FROM Usuarios WHERE correo='luisperezruiz@gmail.com'),            NULL, 2),
(3,  '2027-01-10 13:00:00', '2027-01-10 18:00:00', 120,  9000.00, 'particular',  'en revisión', (SELECT usuarioId FROM Usuarios WHERE correo='martasanchezgil@gmail.com'),         (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 3),
(4,  '2027-01-15 09:00:00', '2027-01-15 14:00:00',  60,  5500.00, 'corporativo', 'aceptada',    (SELECT usuarioId FROM Usuarios WHERE correo='elenajoannacookgonzalez@gmail.com'),  (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 4),
(5,  '2027-02-05 19:00:00', '2027-02-05 23:00:00',  30,  1800.00, 'particular',  'rechazada',   (SELECT usuarioId FROM Usuarios WHERE correo='luisperezruiz@gmail.com'),            (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 1),
(6,  '2027-02-14 20:00:00', '2027-02-14 23:59:00',  50,  NULL,    'particular',  'pendiente',   (SELECT usuarioId FROM Usuarios WHERE correo='marcotoajassamaniego@gmail.com'),     NULL, 2),
(7,  '2026-12-05 21:00:00', '2026-12-06 01:00:00', 100,  6500.00, 'particular',  'aceptada',    (SELECT usuarioId FROM Usuarios WHERE correo='carmengavirabaeza@gmail.com'),        (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 5),
(8,  '2026-12-12 10:00:00', '2026-12-12 18:00:00', 300, 18000.00, 'corporativo', 'aceptada',    (SELECT usuarioId FROM Usuarios WHERE correo='elenajoannacookgonzalez@gmail.com'),  (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 11),
(9,  '2026-12-18 20:00:00', '2026-12-18 23:59:00',  90,  7200.00, 'corporativo', 'aceptada',    (SELECT usuarioId FROM Usuarios WHERE correo='marcotoajassamaniego@gmail.com'),     (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 6),
(10, '2026-12-27 13:00:00', '2026-12-27 19:00:00',  25,  1500.00, 'particular',  'pendiente',   (SELECT usuarioId FROM Usuarios WHERE correo='laurafernandezmora@gmail.com'),       NULL, 8),
(11, '2026-12-31 21:00:00', '2027-01-01 03:00:00', 150, 15000.00, 'corporativo', 'en revisión', (SELECT usuarioId FROM Usuarios WHERE correo='carlosdominguezvega@gmail.com'),      (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 6),
(12, '2027-01-03 14:00:00', '2027-01-03 18:00:00',  45,  2700.00, 'particular',  'aceptada',    (SELECT usuarioId FROM Usuarios WHERE correo='analopezgarcia@gmail.com'),           (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 10),
(13, '2027-01-20 09:30:00', '2027-01-20 17:00:00', 170, 12600.00, 'corporativo', 'pendiente',   (SELECT usuarioId FROM Usuarios WHERE correo='luisperezruiz@gmail.com'),            NULL, 7),
(14, '2027-01-24 12:00:00', '2027-01-24 17:00:00',  65,  4550.00, 'particular',  'aceptada',    (SELECT usuarioId FROM Usuarios WHERE correo='martasanchezgil@gmail.com'),          (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 12),
(15, '2027-02-01 19:00:00', '2027-02-01 22:30:00',  30,  2250.00, 'corporativo', 'rechazada',   (SELECT usuarioId FROM Usuarios WHERE correo='carmengavirabaeza@gmail.com'),        (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 8),
(16, '2027-02-20 13:00:00', '2027-02-20 20:00:00', 110,  8800.00, 'particular',  'aceptada',    (SELECT usuarioId FROM Usuarios WHERE correo='elenajoannacookgonzalez@gmail.com'),  (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 9),
(17, '2027-02-27 20:00:00', '2027-02-27 23:30:00', 200, 16000.00, 'particular',  'en revisión', (SELECT usuarioId FROM Usuarios WHERE correo='marcotoajassamaniego@gmail.com'),     (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 6),
(18, '2027-03-06 14:00:00', '2027-03-06 19:00:00',  70,  4200.00, 'particular',  'pendiente',   (SELECT usuarioId FROM Usuarios WHERE correo='carlosdominguezvega@gmail.com'),      NULL, 1),
(19, '2027-03-13 10:00:00', '2027-03-13 15:00:00',  55,  NULL,    'corporativo', 'pendiente',   (SELECT usuarioId FROM Usuarios WHERE correo='laurafernandezmora@gmail.com'),       NULL, 2),
(20, '2027-03-20 12:30:00', '2027-03-20 18:00:00', 140, 10500.00, 'particular',  'aceptada',    (SELECT usuarioId FROM Usuarios WHERE correo='analopezgarcia@gmail.com'),           (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 3),
(21, '2027-03-27 09:00:00', '2027-03-27 13:00:00',  75,  5250.00, 'corporativo', 'aceptada',    (SELECT usuarioId FROM Usuarios WHERE correo='luisperezruiz@gmail.com'),            (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 4),
(22, '2027-04-10 13:00:00', '2027-04-10 21:00:00', 160, 11200.00, 'particular',  'aceptada',    (SELECT usuarioId FROM Usuarios WHERE correo='martasanchezgil@gmail.com'),          (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 7),
(23, '2027-04-17 11:00:00', '2027-04-17 16:00:00', 350, 21000.00, 'corporativo', 'en revisión', (SELECT usuarioId FROM Usuarios WHERE correo='carmengavirabaeza@gmail.com'),        (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 11),
(24, '2027-04-24 18:00:00', '2027-04-24 23:00:00',  45,  3150.00, 'particular',  'pendiente',   (SELECT usuarioId FROM Usuarios WHERE correo='elenajoannacookgonzalez@gmail.com'),  NULL, 10),
(25, '2027-05-08 12:00:00', '2027-05-08 18:00:00', 190, 13300.00, 'particular',  'aceptada',    (SELECT usuarioId FROM Usuarios WHERE correo='marcotoajassamaniego@gmail.com'),     (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 5),
(26, '2027-05-15 20:00:00', '2027-05-15 23:30:00',  60,  4800.00, 'corporativo', 'rechazada',   (SELECT usuarioId FROM Usuarios WHERE correo='carlosdominguezvega@gmail.com'),      (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 12),
(27, '2027-05-22 13:00:00', '2027-05-22 19:00:00', 100,  8000.00, 'particular',  'pendiente',   (SELECT usuarioId FROM Usuarios WHERE correo='laurafernandezmora@gmail.com'),       NULL, 9),
(28, '2027-06-05 14:00:00', '2027-06-05 20:00:00', 200, 14000.00, 'particular',  'aceptada',    (SELECT usuarioId FROM Usuarios WHERE correo='analopezgarcia@gmail.com'),           (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 6),
(29, '2027-06-12 09:00:00', '2027-06-12 14:00:00',  30,  1650.00, 'corporativo', 'aceptada',    (SELECT usuarioId FROM Usuarios WHERE correo='luisperezruiz@gmail.com'),            (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 8),
(30, '2027-06-19 21:00:00', '2027-06-20 02:00:00', 120,  9600.00, 'particular',  'en revisión', (SELECT usuarioId FROM Usuarios WHERE correo='martasanchezgil@gmail.com'),          (SELECT usuarioId FROM Usuarios WHERE correo='carolinaperezsoria@gmail.com'), 5);

-- Insertar en la tabla de ReservasMenus
INSERT INTO ReservasMenus (reservaId, menuId) VALUES
(1,1),(2,3),(3,1),(3,2),(4,4),(5,1),(6,2),
(7,5),(8,10),(8,12),(9,11),(10,6),(11,13),(12,7),(13,10),(14,14),(15,12),
(16,8),(17,5),(17,8),(18,9),(19,12),(20,5),(21,3),(22,14),(23,10),(23,4),
(24,7),(25,5),(25,6),(26,11),(27,6),(28,5),(28,8),(29,12),(30,1),(30,6);

-- Insertar en la tabla de MenusPlatos
INSERT INTO MenusPlatos (menuId, platoId) VALUES
(1,1),(1,2),(1,3),(1,5),
(2,2),(2,7),(2,6),
(3,1),(3,3),(3,5),
(4,2),(4,7),
(5,8),(5,3),(5,10),(5,18),
(6,2),(6,7),(6,17),(6,23),
(7,1),(7,13),(7,14),(7,15),(7,22),(7,19),
(8,8),(8,9),(8,17),(8,12),(8,23),
(9,2),(9,4),(9,7),(9,6),(9,23),
(10,22),(10,15),(10,20),(10,19),
(11,9),(11,12),(11,10),(11,18),(11,19),
(12,15),(12,16),(12,4),(12,6),
(13,8),(13,11),(13,10),(13,19),(13,18),
(14,12),(14,16),(14,11),(14,18);

-- Insertar en la tabla de PlatosIngredientes
INSERT INTO PlatosIngredientes (platoId, ingredienteId) VALUES
(1,1),(1,10),
(2,7),(2,2),(2,3),(2,10),
(3,6),(3,9),(3,10),
(4,8),(4,7),(4,10),
(5,5),(5,4),(5,2),(5,3),
(6,4),(6,3),
(7,4),(7,9),(7,10),
(8,11),(8,10),
(9,12),(9,18),(9,24),(9,1),
(10,19),(10,9),(10,10),
(11,20),(11,9),
(12,29),(12,10),
(13,26),(13,16),(13,10),
(14,32),(14,21),(14,10),(14,5),
(15,1),(15,25),(15,27),(15,10),(15,24),
(16,30),(16,24),(16,15),(16,20),
(17,28),(17,2),(17,4),
(18,21),(18,22),(18,4),(18,31),(18,2),
(19,23),(19,22),(19,4),
(20,7),(20,14),(20,25),(20,17),(20,24),
(21,7),(21,13),(21,14),
(22,27),(22,21),(22,1),
(23,3),(23,22),(23,4),(23,31);

-- Insertar en la tabla de IngredientesAlergenos
INSERT IGNORE INTO IngredientesAlergenos (ingredienteId, alergenoId) VALUES
(2,1),
(27,1),
(32,1),
(3,2),
(21,2),
(22,2),
(23,2),
(4,3),
(6,5),
(29,5),
(5,4),
(11,6),
(13,7),
(14,8),
(15,9),
(16,10),
(17,11),
(18,12),
(12,13),
(28,13);

-- Insertar en la tabla de ReservasAlergenos
INSERT INTO ReservasAlergenos (reservaId, alergenoId) VALUES
(1,2),(1,4),(3,1),(4,5),(6,3),
(7,6),(7,13),(8,1),(8,2),(8,9),(9,12),(10,7),(11,8),(11,10),(12,2),
(14,5),(16,6),(16,13),(17,4),(18,1),(18,3),(20,2),(20,14),(21,5),
(22,11),(23,1),(23,8),(25,4),(25,7),(27,3),(28,6),(29,9),(30,12);

