-- FUNCIONES
DELIMITER //

-- Precio de un menú por comensal = suma del precio de sus platos
DROP FUNCTION IF EXISTS precioMenu //
CREATE FUNCTION precioMenu(p_menuId INT)
RETURNS DECIMAL(10, 2)
BEGIN
    DECLARE v_precio DECIMAL(10, 2);

    SELECT COALESCE(SUM(p.precio), 0) INTO v_precio
    FROM MenusPlatos mp
    JOIN Platos p ON p.platoId = mp.platoId
    WHERE mp.menuId = p_menuId;

    RETURN v_precio;
END //


-- Devuelve verdadero si el usuario existe y no es cliente
DROP FUNCTION IF EXISTS esAdministrador //
CREATE FUNCTION esAdministrador(p_usuarioId INT)
RETURNS BOOLEAN
BEGIN
    DECLARE v_admin INT;

    SELECT COUNT(*) INTO v_admin
    FROM Usuarios
    WHERE usuarioId = p_usuarioId
      AND esCliente = FALSE;

    RETURN v_admin > 0;
END //


-- R.N.04: presupuesto = (alquiler + precio menú × comensales) × 1,2 (20 % de beneficio)
DROP FUNCTION IF EXISTS calcularPresupuesto //
CREATE FUNCTION calcularPresupuesto(p_reservaId INT)
RETURNS DECIMAL(10, 2)
BEGIN
    DECLARE v_alquiler DECIMAL(10, 2);
    DECLARE v_comensales INT;
    DECLARE v_menus DECIMAL(10, 2);

    SELECT l.precioAlquiler, r.comensales INTO v_alquiler, v_comensales
    FROM Reservas r
    JOIN Localidades l ON l.localidadId = r.localidadId
    WHERE r.reservaId = p_reservaId;

    IF v_alquiler IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La reserva no existe';
    END IF;

    SELECT COALESCE(SUM(precioMenu(rm.menuId)), 0) INTO v_menus
    FROM ReservasMenus rm
    WHERE rm.reservaId = p_reservaId;

    RETURN (v_alquiler + v_menus * v_comensales) * 1.2;
END //


-- R.I.08: comprueba que no haya otra reserva ACEPTADA solapada en la misma localidad
-- p_reservaIdExcluida: id de la reserva que se está confirmando (o NULL)
DROP FUNCTION IF EXISTS localidadDisponible //
CREATE FUNCTION localidadDisponible(
    p_localidadId INT,
    p_inicio DATETIME,
    p_fin DATETIME,
    p_reservaIdExcluida INT
)
RETURNS BOOLEAN
BEGIN
    DECLARE v_conflictos INT;

    SELECT COUNT(*) INTO v_conflictos
    FROM Reservas
    WHERE localidadId = p_localidadId
      AND estado = 'aceptada'
      AND (p_reservaIdExcluida IS NULL OR reservaId <> p_reservaIdExcluida)
      AND fechaHoraInicio < p_fin
      AND fechaHoraFinal > p_inicio;

    RETURN v_conflictos = 0;
END //


-- R.N.02: un menú es seguro si tiene platos, todos sus platos tienen ingredientes
-- registrados y ningún ingrediente contiene un alérgeno marcado en la reserva
DROP FUNCTION IF EXISTS menuEsSeguro //
CREATE FUNCTION menuEsSeguro(p_menuId INT, p_reservaId INT)
RETURNS BOOLEAN
BEGIN
    DECLARE v_platos INT;
    DECLARE v_sinIngredientes INT;
    DECLARE v_conflictos INT;

    SELECT COUNT(*) INTO v_platos
    FROM MenusPlatos
    WHERE menuId = p_menuId;

    SELECT COUNT(*) INTO v_sinIngredientes
    FROM MenusPlatos mp
    WHERE mp.menuId = p_menuId
      AND NOT EXISTS (SELECT 1 FROM PlatosIngredientes pli WHERE pli.platoId = mp.platoId);

    SELECT COUNT(*) INTO v_conflictos
    FROM MenusPlatos mp
    JOIN PlatosIngredientes pli ON pli.platoId = mp.platoId
    JOIN IngredientesAlergenos ia ON ia.ingredienteId = pli.ingredienteId
    JOIN ReservasAlergenos ra ON ra.alergenoId = ia.alergenoId
                             AND ra.reservaId = p_reservaId
    WHERE mp.menuId = p_menuId;

    RETURN v_platos > 0 AND v_sinIngredientes = 0 AND v_conflictos = 0;
END //


-- =====================================================
-- PROCEDIMIENTOS
-- =====================================================

-- Guarda en Reservas el presupuesto recalculado
DROP PROCEDURE IF EXISTS actualizarPresupuesto //
CREATE PROCEDURE actualizarPresupuesto(IN p_reservaId INT)
BEGIN
    DECLARE v_presupuesto DECIMAL(10, 2);

    SET v_presupuesto = calcularPresupuesto(p_reservaId);

    UPDATE Reservas
    SET presupuesto = v_presupuesto
    WHERE reservaId = p_reservaId;
END //


-- Recalcula los presupuestos de las reservas aún no cerradas (cursor)
DROP PROCEDURE IF EXISTS recalcularPresupuestosPendientes //
CREATE PROCEDURE recalcularPresupuestosPendientes()
BEGIN
    DECLARE v_fin BOOLEAN DEFAULT FALSE;
    DECLARE v_id INT;
    DECLARE c_reservas CURSOR FOR
        SELECT reservaId FROM Reservas WHERE estado IN ('pendiente', 'en revisión');
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_fin = TRUE;

    OPEN c_reservas;
    bucle: LOOP
        FETCH c_reservas INTO v_id;
        IF v_fin THEN
            LEAVE bucle;
        END IF;
        CALL actualizarPresupuesto(v_id);
    END LOOP;
    CLOSE c_reservas;
END //


-- Asigna un menú a la reserva y recalcula el presupuesto
-- Comprueba titularidad (R.N.07), tipo de evento y seguridad frente a alérgenos (R.N.02)
DROP PROCEDURE IF EXISTS asignarMenuReserva //
CREATE PROCEDURE asignarMenuReserva(
    IN p_reservaId INT,
    IN p_usuarioId INT,
    IN p_menuId INT
)
BEGIN
    DECLARE v_tipoReserva VARCHAR(20);
    DECLARE v_tipoMenu VARCHAR(20);

    SELECT tipoEvento INTO v_tipoReserva
    FROM Reservas
    WHERE reservaId = p_reservaId AND usuarioId = p_usuarioId;

    IF v_tipoReserva IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Solo el titular puede modificar la reserva';
    END IF;

    SELECT tipoEvento INTO v_tipoMenu
    FROM Menus
    WHERE menuId = p_menuId;

    IF v_tipoMenu IS NULL OR v_tipoMenu <> v_tipoReserva THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El menú no existe o no corresponde al tipo de evento';
    END IF;

    IF NOT menuEsSeguro(p_menuId, p_reservaId) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El menú contiene alérgenos marcados o no tiene la información completa';
    END IF;

    INSERT INTO ReservasMenus (reservaId, menuId)
    VALUES (p_reservaId, p_menuId)
    ON DUPLICATE KEY UPDATE reservaId = reservaId;

    CALL actualizarPresupuesto(p_reservaId);
END //


-- R.F.08 / R.N.07: un cliente solo ve sus reservas; un administrador ve todas
DROP PROCEDURE IF EXISTS listarReservasUsuario //
CREATE PROCEDURE listarReservasUsuario(IN p_usuarioId INT)
BEGIN
    SELECT r.reservaId,
           r.fechaHoraInicio,
           r.fechaHoraFinal,
           r.comensales,
           r.tipoEvento,
           r.estado,
           r.presupuesto,
           l.nombre AS localidad
    FROM Reservas r
    JOIN Localidades l ON l.localidadId = r.localidadId
    WHERE esAdministrador(p_usuarioId)
       OR r.usuarioId = p_usuarioId
    ORDER BY r.fechaHoraInicio;
END //


-- R.I.08: espacios de Eatsii libres para una fecha y horario, con aforo suficiente
DROP PROCEDURE IF EXISTS localidadesDisponibles //
CREATE PROCEDURE localidadesDisponibles(
    IN p_inicio DATETIME,
    IN p_fin DATETIME,
    IN p_comensales INT
)
BEGIN
    SELECT l.localidadId,
           l.nombre,
           l.ubicación,
           l.aforo,
           l.precioAlquiler
    FROM Localidades l
    WHERE l.esExterna = FALSE
      AND l.aforo >= p_comensales
      AND localidadDisponible(l.localidadId, p_inicio, p_fin, NULL);
END //

DELIMITER ;
