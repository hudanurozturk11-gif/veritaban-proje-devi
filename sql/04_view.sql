USE duygu_analizi;

-- VIEW 1: yorum, yazar, platform, konu ve analiz bilgisini tek tabloda gösterir
CREATE VIEW v_yorum_detay AS
SELECT y.yorum_id,
       p.platform_adi,
       a.kullanici_adi,
       k.konu_adi,
       y.metin,
       y.yorum_tarihi,
       d.skor,
       d.duygu
FROM Yorum y
INNER JOIN Yazar a    ON a.yazar_id = y.yazar_id
INNER JOIN Platform p ON p.platform_id = a.platform_id
INNER JOIN Konu k     ON k.konu_id = y.konu_id
LEFT JOIN DuyguAnalizi d ON d.yorum_id = y.yorum_id;

-- VIEW 2: platform bazında duygu dağılımı
CREATE VIEW v_platform_duygu_ozeti AS
SELECT p.platform_adi,
       d.duygu,
       COUNT(*)    AS yorum_sayisi,
       AVG(d.skor) AS ortalama_skor
FROM Platform p
INNER JOIN Yazar a ON a.platform_id = p.platform_id
INNER JOIN Yorum y ON y.yazar_id = a.yazar_id
INNER JOIN DuyguAnalizi d ON d.yorum_id = y.yorum_id
GROUP BY p.platform_adi, d.duygu;

-- VIEW 3: konu bazında özet (en az 2 analizli yorumu olan konular)
CREATE VIEW v_konu_ozeti AS
SELECT k.konu_adi,
       COUNT(*)    AS yorum_sayisi,
       AVG(d.skor) AS ortalama_skor
FROM Konu k
INNER JOIN Yorum y ON y.konu_id = k.konu_id
INNER JOIN DuyguAnalizi d ON d.yorum_id = y.yorum_id
GROUP BY k.konu_adi
HAVING COUNT(*) >= 2;