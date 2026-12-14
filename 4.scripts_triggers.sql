DELIMITER //

-- TRIGGERS SOBRE RESERVAS


DROP TRIGGER IF EXISTS trg_reservas_bi //
CREATE TRIGGER trg_reservas_bi
BEFORE INSERT ON Reservas
FOR EACH ROW
BEGIN
    DECLARE v_alquiler DECIMAL(10, 2);

    -- R.N.06: la fecha no puede ser anterior a hoy
    IF DATE(NEW.fechaHoraInicio) < CURDATE() THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.06: la fecha del evento no puede ser anterior a la actual';
    END IF;

    -- Toda solicitud nueva nace en estado pendiente
    IF NEW.estado <> 'pendiente' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Toda solicitud nueva debe crearse en estado pendiente';
    END IF;

    -- Si se indica supervisor, debe ser administrador
    IF NEW.supervisor IS NOT NULL AND NOT esAdministrador(NEW.supervisor) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.03: el supervisor debe ser un administrador';
    END IF;

    -- R.N.04: presupuesto inicial = alquiler (aún sin menús) con el 20 % de beneficio
    SELECT precioAlquiler INTO v_alquiler
    FROM Localidades
    WHERE localidadId = NEW.localidadId;

    SET NEW.presupuesto = v_alquiler * 1.2;
END //


DROP TRIGGER IF EXISTS trg_reservas_bu //
CREATE TRIGGER trg_reservas_bu
BEFORE UPDATE ON Reservas
FOR EACH ROW
BEGIN
    DECLARE v_aforo INT;
    DECLARE v_externa BOOLEAN;
    DECLARE v_alquiler DECIMAL(10, 2);
    DECLARE v_menus DECIMAL(10, 2);

    -- Una reserva rechazada es definitiva
    IF OLD.estado = 'rechazada' AND NEW.estado <> 'rechazada' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.03: una reserva rechazada no puede volver a tramitarse';
    END IF;

    -- R.N.03: solo un administrador puede cambiar el estado
    IF NEW.estado <> OLD.estado THEN
        IF NEW.supervisor IS NULL OR NOT esAdministrador(NEW.supervisor) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'R.N.03: solo un administrador puede cambiar el estado de la reserva';
        END IF;
    END IF;

    -- R.N.03: una ubicación externa solo se confirma tras pasar por evaluación (en revisión)
    IF NEW.estado = 'aceptada' AND OLD.estado <> 'aceptada' THEN
        SELECT esExterna INTO v_externa
        FROM Localidades
        WHERE localidadId = NEW.localidadId;

        IF v_externa AND OLD.estado <> 'en revisión' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'R.N.03: una ubicación externa debe pasar por evaluación antes de confirmarse';
        END IF;
    END IF;

    -- R.N.06: si se cambia la fecha, no puede ser pasada
    IF NEW.fechaHoraInicio <> OLD.fechaHoraInicio
       AND DATE(NEW.fechaHoraInicio) < CURDATE() THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.06: la fecha del evento no puede ser anterior a la actual';
    END IF;

    -- R.N.01 y R.I.08: comprobaciones al confirmar
    IF NEW.estado = 'aceptada' THEN
        SELECT aforo INTO v_aforo
        FROM Localidades
        WHERE localidadId = NEW.localidadId;

        IF NEW.comensales > v_aforo THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'R.N.01: los comensales superan el aforo de la localidad';
        END IF;

        IF NOT localidadDisponible(NEW.localidadId, NEW.fechaHoraInicio,
                                   NEW.fechaHoraFinal, NEW.reservaId) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'R.I.08: la localidad ya está reservada en ese horario';
        END IF;
    END IF;

    -- R.N.04: si cambian los comensales o la localidad, se recalcula el presupuesto
    IF NEW.comensales <> OLD.comensales OR NEW.localidadId <> OLD.localidadId THEN
        SELECT precioAlquiler INTO v_alquiler
        FROM Localidades
        WHERE localidadId = NEW.localidadId;

        SELECT COALESCE(SUM(precioMenu(rm.menuId)), 0) INTO v_menus
        FROM ReservasMenus rm
        WHERE rm.reservaId = NEW.reservaId;

        SET NEW.presupuesto = (v_alquiler + v_menus * NEW.comensales) * 1.2;
    END IF;
END //

  
-- TRIGGERS SOBRE RESERVASMENUS


DROP TRIGGER IF EXISTS trg_reservasmenus_bi //
CREATE TRIGGER trg_reservasmenus_bi
BEFORE INSERT ON ReservasMenus
FOR EACH ROW
BEGIN
    DECLARE v_tipoReserva VARCHAR(20);
    DECLARE v_tipoMenu VARCHAR(20);

    SELECT tipoEvento INTO v_tipoReserva 
    FROM Reservas 
    WHERE reservaId = NEW.reservaId;

    SELECT tipoEvento INTO v_tipoMenu 
    FROM Menus 
    WHERE menuId = NEW.menuId;

    IF v_tipoMenu <> v_tipoReserva THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El menú no corresponde al tipo de evento de la reserva';
    END IF;

    -- R.N.02
    IF NOT menuEsSeguro(NEW.menuId, NEW.reservaId) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.02: el menú contiene alérgenos marcados o no tiene la información completa';
    END IF;
END //


DROP TRIGGER IF EXISTS trg_reservasmenus_ai //
CREATE TRIGGER trg_reservasmenus_ai
AFTER INSERT ON ReservasMenus
FOR EACH ROW
BEGIN
    CALL actualizarPresupuesto(NEW.reservaId);
END //


DROP TRIGGER IF EXISTS trg_reservasmenus_ad //
CREATE TRIGGER trg_reservasmenus_ad
AFTER DELETE ON ReservasMenus
FOR EACH ROW
BEGIN
    CALL actualizarPresupuesto(OLD.reservaId);
END //


-- TRIGGER SOBRE RESERVASALERGENOS


DROP TRIGGER IF EXISTS trg_reservasalergenos_ai //
CREATE TRIGGER trg_reservasalergenos_ai
AFTER INSERT ON ReservasAlergenos
FOR EACH ROW
BEGIN
    -- R.N.02: un alérgeno nuevo no puede dejar inseguro un menú ya asignado
    IF EXISTS (SELECT 1
               FROM ReservasMenus rm
               WHERE rm.reservaId = NEW.reservaId
                 AND NOT menuEsSeguro(rm.menuId, NEW.reservaId)) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.02: un menú ya asignado contiene el alérgeno marcado';
    END IF;
END //


-- TRIGGERS DE PRECIOS (R.N.04: presupuesto actualizado)


DROP TRIGGER IF EXISTS trg_platos_au //
CREATE TRIGGER trg_platos_au
AFTER UPDATE ON Platos
FOR EACH ROW
BEGIN
    IF NEW.precio <> OLD.precio THEN
        CALL recalcularPresupuestosPendientes();
    END IF;
END //


DROP TRIGGER IF EXISTS trg_localidades_au //
CREATE TRIGGER trg_localidades_au
AFTER UPDATE ON Localidades
FOR EACH ROW
BEGIN
    IF NEW.precioAlquiler <> OLD.precioAlquiler THEN
        CALL recalcularPresupuestosPendientes();
    END IF;
END //

DELIMITER ;
