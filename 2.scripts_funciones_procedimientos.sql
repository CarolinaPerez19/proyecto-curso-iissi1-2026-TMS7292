FUNCIONES Y PROCEDIMIENTOS

FUNCIONES
  
-- Precio de un menú por comensal es igual a la suma del precio de sus platos.
  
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


-- Presupuesto = (alquiler + precio menú × comensales) × 1,2 (20 % de beneficio)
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

    RETURN ((v_alquiler + v_menus * v_comensales) * 1.2);
END //


-- Comprueba que no haya otra reserva ACEPTADA solapada en la misma localidad
-- p_reservaIdExcluida: se pasa el id de la reserva que se está confirmando (o NULL)
  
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



PROCEDIMIENTOS

-- Comprueba titularidad, tipo de evento y seguridad frente a alérgenos.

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

    INSERT IGNORE INTO ReservasMenus (reservaId, menuId)
    VALUES (p_reservaId, p_menuId);

    CALL actualizarPresupuesto(p_reservaId);
END //




-- Un cliente solo ve sus reservas; un administrador ve todas.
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


-- Localidades libres para una fecha y horario, con aforo suficiente.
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
    WHERE l.aforo >= p_comensales
      AND localidadDisponible(l.localidadId, p_inicio, p_fin, NULL);
END //

DELIMITER ;
