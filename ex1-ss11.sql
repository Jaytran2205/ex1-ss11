-- Gọi thủ tục với ID của lịch khám đã hoàn tất
CALL CancelAppointment(105);

-- Kiểm tra kết quả (Dữ liệu sẽ bị sai lệch thành 'Cancelled')
SELECT * FROM Appointments WHERE appointment_id = 105;

DROP PROCEDURE IF EXISTS CancelAppointment;

DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    DECLARE v_status VARCHAR(20);

    -- Lấy trạng thái hiện tại của lịch khám
    SELECT status INTO v_status 
    FROM Appointments 
    WHERE appointment_id = p_appointment_id;

    -- Kiểm tra logic: Chỉ cho phép hủy nếu trạng thái là 'Pending'
    IF v_status = 'Pending' THEN
        UPDATE Appointments
        SET status = 'Cancelled'
        WHERE appointment_id = p_appointment_id;
        
        SELECT CONCAT('Thành công: Lịch khám ', p_appointment_id, ' đã được hủy.') AS Message;
    ELSE
        -- Trả về thông báo lỗi nếu trạng thái không phải Pending hoặc không tìm thấy ID
        IF v_status IS NULL THEN
            SELECT 'Lỗi: Không tìm thấy ID lịch khám này.' AS ErrorMessage;
        ELSE
            SELECT CONCAT('Lỗi: Không thể hủy lịch khám. Trạng thái hiện tại là: ', v_status) AS ErrorMessage;
        END IF;
    END IF;
END //

DELIMITER ;