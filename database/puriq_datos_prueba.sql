-- =====================================================================
-- PURIQ - Datos de prueba para puriq_db
-- Ejecutar DESPUÉS del script DDL (Anexo A del informe).
-- Crea un administrador, un cliente y tres reservas del cliente
-- (dos pendientes y una pagada para la prueba 409 de Postman).
-- Se puede ejecutar más de una vez: no duplica usuarios ni reservas.
-- =====================================================================
USE puriq_db;

-- ---------------------------------------------------------------------
-- 1. Usuarios (contraseñas cifradas con BCrypt)
--    admin@puriq.com   / Admin123*    -> rol ADMIN
--    cliente@puriq.com / Cliente123*  -> rol CLIENTE
-- ---------------------------------------------------------------------
INSERT INTO usuarios (nombres, apellidos, correo, telefono, password_hash, estado, rol)
SELECT 'Administrador', 'PURIQ', 'admin@puriq.com', '999000111',
       '$2a$10$O63dHLIGee6S4VR6it57ROW.90ZtPK4zQDv6XzMiDt0HiFrM3rAC2', 1, 'ADMIN'
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'admin@puriq.com');

INSERT INTO usuarios (nombres, apellidos, correo, telefono, password_hash, estado, rol)
SELECT 'Cliente', 'Prueba', 'cliente@puriq.com', '999000222',
       '$2a$10$NCAuWgvm0ikYVcfbBkKm0u.rxp1Ebf2xkE45sQW0XM90nVmCksDne', 1, 'CLIENTE'
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'cliente@puriq.com');

SET @cliente = (SELECT id_usuario FROM usuarios WHERE correo = 'cliente@puriq.com');

-- ---------------------------------------------------------------------
-- 2. Reservas del cliente (precios calculados igual que la API)
--    precio_unitario = paquete + hotel + comidas + tour
--    precio_total    = precio_unitario x (adultos + niños)
-- ---------------------------------------------------------------------
-- Pendiente: Cusco, 2 adultos, hotel Premium, comidas, paseo adicional
--   1999 + 100 + 50 + 80 = 2229 x 2 = 4458
INSERT INTO reservas (id_usuario, nombre_paquete, fecha_viaje, adultos, ninos, hotel,
                      comidas, tour_adicional, tipo_tour, precio_unitario, precio_total, estado)
SELECT @cliente, 'Cusco', DATE_ADD(CURDATE(), INTERVAL 30 DAY), 2, 0, 'Premium',
       1, 1, 'Paseo adicional', 2229.00, 4458.00, 'Pendiente'
WHERE NOT EXISTS (SELECT 1 FROM reservas WHERE id_usuario = @cliente AND nombre_paquete = 'Cusco');

-- Pendiente: Paracas y Huacachina, 2 adultos y 1 niño, hotel Estandar
--   899 + 0 + 0 + 0 = 899 x 3 = 2697
INSERT INTO reservas (id_usuario, nombre_paquete, fecha_viaje, adultos, ninos, hotel,
                      comidas, tour_adicional, tipo_tour, precio_unitario, precio_total, estado)
SELECT @cliente, 'Paracas y Huacachina', DATE_ADD(CURDATE(), INTERVAL 45 DAY), 2, 1, 'Estandar',
       0, 0, 'Ninguna', 899.00, 2697.00, 'Pendiente'
WHERE NOT EXISTS (SELECT 1 FROM reservas WHERE id_usuario = @cliente AND nombre_paquete = 'Paracas y Huacachina');

-- Pagada (demo): Arequipa y Colca, 1 adulto, hotel Lujo, actividad de aventura
--   1999 + 200 + 0 + 120 = 2319 x 1 = 2319   -> se usa para la prueba 409
INSERT INTO reservas (id_usuario, nombre_paquete, fecha_viaje, adultos, ninos, hotel,
                      comidas, tour_adicional, tipo_tour, precio_unitario, precio_total, estado)
SELECT @cliente, 'Arequipa y Colca', DATE_ADD(CURDATE(), INTERVAL 60 DAY), 1, 0, 'Lujo',
       0, 1, 'Actividad de aventura', 2319.00, 2319.00, 'Pagada (demo)'
WHERE NOT EXISTS (SELECT 1 FROM reservas WHERE id_usuario = @cliente AND nombre_paquete = 'Arequipa y Colca');

-- ---------------------------------------------------------------------
-- 3. Verificación
--    Copie el id_reserva de la fila «Pagada (demo)» en la variable
--    idReservaPagada de la colección de Postman.
-- ---------------------------------------------------------------------
SELECT u.correo, u.rol, r.id_reserva, r.nombre_paquete, r.precio_total, r.estado
FROM usuarios u
LEFT JOIN reservas r ON r.id_usuario = u.id_usuario
WHERE u.correo IN ('admin@puriq.com', 'cliente@puriq.com')
ORDER BY u.rol, r.id_reserva;
