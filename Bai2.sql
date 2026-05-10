-- TEST LỖI TRIGGER CŨ
UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;

-- Giải thích:
-- Phải dùng OLD vì OLD là trạng thái trước khi UPDATE trong database.
-- NEW chỉ là giá trị mới muốn cập nhật, không phản ánh lịch khám trước đó đã Completed hay chưa.


-- SỬA TRIGGER
DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN

    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lỗi: Không được phép thay đổi trạng thái lịch khám đã Completed!';
    END IF;
END //
DELIMITER ;