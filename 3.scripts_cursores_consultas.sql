-- Localidades libres durante el próximo mes

-- RF.04 y RI.08 (consultar la disponibilidad de los espacios)
-- Horario hábil: 0:00-3:00 y 9:00-23:59

SELECT l.localidadId, l.nombre, l.ubicación, l.aforo, l.precioAlquiler
FROM Localidades l
WHERE NOT EXISTS (
    SELECT 1
    FROM Reservas r
    WHERE r.localidadId = l.localidadId
      AND r.estado = 'aceptada'
      AND r.fechaHoraInicio < DATE_ADD(NOW(), INTERVAL 1 MONTH)
      AND r.fechaHoraFinal  > NOW()
      AND (
            -- la reserva empieza en horario hábil
            TIME(r.fechaHoraInicio) < '03:00:00'
         OR TIME(r.fechaHoraInicio) >= '09:00:00'
            -- o termina en horario hábil
         OR TIME(r.fechaHoraFinal) > '09:00:00'
         OR TIME(r.fechaHoraFinal) <= '03:00:00'
      )
)
ORDER BY l.aforo DESC;



-- Reservas del próximo mes

-- RI.08 (control de ocupación) 
--	RF.08 (estado de las solicitudes)
-- RN.07 (el administrador accede a todas las reservas)

SELECT r.reservaId,
       CONCAT(u.nombre, ' ', u.apellidos) AS cliente,
       l.nombre AS localidad,
       r.fechaHoraInicio, r.fechaHoraFinal,
       r.comensales, r.tipoEvento, r.estado
FROM Reservas r
JOIN Usuarios u    ON u.usuarioId = r.usuarioId
JOIN Localidades l ON l.localidadId = r.localidadId
WHERE r.fechaHoraInicio >= NOW()
  AND r.fechaHoraInicio <  DATE_ADD(NOW(), INTERVAL 30 DAY)
ORDER BY r.fechaHoraInicio;



-- Carga de trabajo de cada administrador

-- RI.011 (el dueño quiere controlar la cantidad de reservas supervisadas)

SELECT u.usuarioId,
       CONCAT(u.nombre, ' ', u.apellidos) AS administrador,
       COUNT(r.reservaId)                 AS reservasSupervisadas,
       COALESCE(SUM(r.estado = 'aceptada'), 0) AS aceptadas
FROM Usuarios u
LEFT JOIN Reservas r ON r.supervisor = u.usuarioId
WHERE u.esCliente = FALSE
GROUP BY u.usuarioId, u.nombre, u.apellidos;



-- Menús asignados que contienen alérgenos marcados

-- RN.02 (control de alergias) y RF.03 (advertencias sobre los alérgenos marcados)

SELECT DISTINCT r.reservaId, m.menuId, m.descripcion,
       a.nombre AS alergenoConflicto
FROM Reservas r
JOIN ReservasAlergenos ra          ON ra.reservaId = r.reservaId
JOIN ReservasMenus rm              ON rm.reservaId = r.reservaId
JOIN Menus m                       ON m.menuId = rm.menuId
JOIN MenusPlatos mp                ON mp.menuId = m.menuId
JOIN PlatosIngredientes pli        ON pli.platoId = mp.platoId
JOIN IngredientesAlergenos ia      ON ia.ingredienteId = pli.ingredienteId
                                  AND ia.alergenoId = ra.alergenoId
JOIN Alergenos a                   ON a.alergenoId = ra.alergenoId
ORDER BY r.reservaId, m.menuId;
