DELIMITER //

CREATE TRIGGER trg_validar_reserva
BEFORE INSERT ON reservas
FOR EACH ROW
BEGIN
    IF NEW.data_checkout <= NEW.data_checkin THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Checkout inválido';
    END IF;
END //

DELIMITER ;

DELIMITER //

CREATE PROCEDURE listar_hospedes()
BEGIN
    SELECT * FROM hospedes;
END //

DELIMITER ;
