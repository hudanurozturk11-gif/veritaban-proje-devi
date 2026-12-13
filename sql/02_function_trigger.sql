USE duygu_analizi;

DELIMITER //

-- FUNCTION 1: skoru duygu etiketine çevirir
CREATE FUNCTION duygu_etiketi(p_skor DECIMAL(4,3))
RETURNS VARCHAR(10)
DETERMINISTIC
NO SQL
BEGIN
    DECLARE v_duygu VARCHAR(10);

    IF p_skor > 0.200 THEN
        SET v_duygu = 'Pozitif';
    ELSE
        IF p_skor < -0.200 THEN
            SET v_duygu = 'Negatif';
        ELSE
            SET v_duygu = 'Notr';
        END IF;
    END IF;

    RETURN v_duygu;
END//

-- FUNCTION 2: bir yazarın ortalama duygu skoru
CREATE FUNCTION yazar_ortalama_skor(p_yazar_id INT)
RETURNS DECIMAL(4,3)
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_ort DECIMAL(4,3);

    SELECT AVG(d.skor) INTO v_ort
    FROM Yorum y
    INNER JOIN DuyguAnalizi d ON d.yorum_id = y.yorum_id
    WHERE y.yazar_id = p_yazar_id;

    RETURN v_ort;
END//

-- TRIGGER 1: boş yorum eklenmesini engeller
CREATE TRIGGER trg_yorum_kontrol
BEFORE INSERT ON Yorum
FOR EACH ROW
BEGIN
    IF NEW.metin = '' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Yorum metni bos olamaz';
    END IF;
END//

-- TRIGGER 2: analiz eklenirken duygu etiketini skordan hesaplar
CREATE TRIGGER trg_analiz_duygu_ekle
BEFORE INSERT ON DuyguAnalizi
FOR EACH ROW
BEGIN
    SET NEW.duygu = duygu_etiketi(NEW.skor);
END//

-- TRIGGER 3: skor güncellenirse duygu etiketini yeniden hesaplar
CREATE TRIGGER trg_analiz_duygu_guncelle
BEFORE UPDATE ON DuyguAnalizi
FOR EACH ROW
BEGIN
    SET NEW.duygu = duygu_etiketi(NEW.skor);
END//

-- TRIGGER 4: skor değişince eski ve yeni skoru log tablosuna yazar
CREATE TRIGGER trg_skor_gecmisi
AFTER UPDATE ON DuyguAnalizi
FOR EACH ROW
BEGIN
    IF OLD.skor <> NEW.skor THEN
        INSERT INTO SkorGecmisi (analiz_id, eski_skor, yeni_skor)
        VALUES (OLD.analiz_id, OLD.skor, NEW.skor);
    END IF;
END//

DELIMITER ;