USE duygu_analizi;

DELIMITER //

-- PROCEDURE 1: yeni yorum ekler
CREATE PROCEDURE yorum_ekle(
    IN p_yazar_id INT,
    IN p_konu_id  INT,
    IN p_metin    TEXT
)
BEGIN
    INSERT INTO Yorum (yazar_id, konu_id, metin)
    VALUES (p_yazar_id, p_konu_id, p_metin);
END//

-- PROCEDURE 2: bir yoruma duygu analizi sonucu ekler
CREATE PROCEDURE analiz_ekle(
    IN p_yorum_id INT,
    IN p_skor     DECIMAL(4,3)
)
BEGIN
    INSERT INTO DuyguAnalizi (yorum_id, skor)
    VALUES (p_yorum_id, p_skor);
END//

-- PROCEDURE 3: bir konunun belirli dönemdeki duygu dağılımı
CREATE PROCEDURE konu_donemsel_dagilim(
    IN p_konu_id   INT,
    IN p_baslangic DATE,
    IN p_bitis     DATE
)
BEGIN
    SELECT d.duygu,
           COUNT(*)    AS yorum_sayisi,
           AVG(d.skor) AS ortalama_skor
    FROM Yorum y
    INNER JOIN DuyguAnalizi d ON d.yorum_id = y.yorum_id
    WHERE y.konu_id = p_konu_id
      AND y.yorum_tarihi >= p_baslangic
      AND y.yorum_tarihi <  p_bitis
    GROUP BY d.duygu
    ORDER BY yorum_sayisi DESC;
END//

-- PROCEDURE 4: bir etiketin belirli dönemdeki duygu dağılımı
CREATE PROCEDURE etiket_donemsel_dagilim(
    IN p_etiket_id INT,
    IN p_baslangic DATE,
    IN p_bitis     DATE
)
BEGIN
    SELECT d.duygu,
           COUNT(*)    AS yorum_sayisi,
           AVG(d.skor) AS ortalama_skor
    FROM Yorum y
    INNER JOIN YorumEtiket ye ON ye.yorum_id = y.yorum_id
    INNER JOIN DuyguAnalizi d ON d.yorum_id = y.yorum_id
    WHERE ye.etiket_id = p_etiket_id
      AND y.yorum_tarihi >= p_baslangic
      AND y.yorum_tarihi <  p_bitis
    GROUP BY d.duygu
    ORDER BY yorum_sayisi DESC;
END//

-- PROCEDURE 5: yazarı ve tüm yorumlarını tek transaction'da siler
CREATE PROCEDURE yazar_sil(IN p_yazar_id INT)
BEGIN
    START TRANSACTION;
    DELETE FROM Yorum WHERE yazar_id = p_yazar_id;
    DELETE FROM Yazar WHERE yazar_id = p_yazar_id;
    COMMIT;
END//

DELIMITER ;