DELIMITER //
CREATE PROCEDURE TinhChiPhiBenhNhan(IN p_TongChiPhi DECIMAL(18,2), IN p_DienBenhNhan NVARCHAR(10))
BEGIN
    DECLARE v_SoTienPhaiThu DECIMAL(18,2);
    DECLARE v_error_message VARCHAR(255);
    
    IF p_TongChiPhi < 0 THEN
        SET v_error_message = CONCAT(
            'Lỗi: Chi phí không hợp lệ. Giá trị truyền vào: ', 
            p_TongChiPhi
        );
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_error_message;
    END IF;
    
    IF p_DienBenhNhan = 'BHYT' THEN
        SET v_SoTienPhaiThu = p_TongChiPhi * 0.2;
    ELSEIF p_DienBenhNhan = 'VIP' THEN
        SET v_SoTienPhaiThu = p_TongChiPhi * 0.9;
    ELSEIF p_DienBenhNhan = 'THUONG' THEN
        SET v_SoTienPhaiThu = p_TongChiPhi;
    ELSE
        SET v_SoTienPhaiThu = p_TongChiPhi;
    END IF;
    
    SELECT p_DienBenhNhan AS Dien, p_TongChiPhi AS TongChiPhi, v_SoTienPhaiThu AS SoTienPhaiThu, 'Đã tính toán xong' AS ThongBao;
END 
// DELIMITER;

CALL TinhChiPhiBenhNhan(1000000, 'BHYT');
CALL TinhChiPhiBenhNhan(1000000, 'VIP');
CALL TinhChiPhiBenhNhan(1000000, 'THUONG');
CALL TinhChiPhiBenhNhan(-500000, 'BHYT');
