DELIMITER //

CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT,
    IN p_phone VARCHAR(15),
    OUT p_total_debt DECIMAL(12, 2),
    OUT p_status_message VARCHAR(255)
)
BEGIN
    SET p_total_debt = 0;

    IF p_patient_id IS NULL AND (p_phone IS NULL OR p_phone = '') THEN
        SET p_status_message = 'Lỗi: Vui lòng nhập ID hoặc Số điện thoại để tra cứu!';
    
    ELSE
        IF p_patient_id IS NOT NULL THEN
            SELECT SUM(debt_amount) INTO p_total_debt 
            FROM PatientDebts 
            WHERE patient_id = p_patient_id;
        ELSE
            SELECT SUM(debt_amount) INTO p_total_debt 
            FROM PatientDebts 
            WHERE phone = p_phone;
        END IF;

        IF p_total_debt IS NULL THEN
            SET p_total_debt = 0;
            SET p_status_message = 'Thông báo: Không tìm thấy thông tin bệnh nhân hoặc bệnh nhân không có nợ.';
        ELSE
            SET p_status_message = 'Thành công: Đã tìm thấy thông tin tổng nợ.';
        END IF;
    END IF;
END //

DELIMITER ;