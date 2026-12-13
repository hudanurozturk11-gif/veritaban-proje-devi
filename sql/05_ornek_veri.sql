USE duygu_analizi;

INSERT INTO Platform (platform_adi)
VALUES ('Twitter'), ('Instagram'), ('YouTube');

INSERT INTO Yazar (platform_id, kullanici_adi, takipci_sayisi)
VALUES
    (1, 'ayse_k',    1200),
    (1, 'mehmet_y',   340),
    (2, 'zeynep.d',  5400),
    (2, 'can_t',       90),
    (3, 'ece_ozt',    780),
    (3, 'burak61',    150);

INSERT INTO Konu (konu_adi)
VALUES ('Yeni telefon lansmanı'), ('Kargo hizmeti'), ('Üniversite yemekhanesi');

INSERT INTO Etiket (etiket_adi)
VALUES ('telefon'), ('teknoloji'), ('kargo'), ('yemek');

INSERT INTO Yorum (yazar_id, konu_id, metin, yorum_tarihi, begeni_sayisi)
VALUES
    (1, 1, 'Kamera kalitesi harika, çok memnun kaldım.',     '2026-10-05 10:15:00', 25),
    (2, 1, 'Fiyatı çok yüksek, bu özellikler için değmez.',   '2026-10-06 14:30:00', 12),
    (3, 1, 'Ekran fena değil ama pil ortalama.',              '2026-10-12 09:00:00',  8),
    (4, 2, 'Kargom 5 günde geldi, çok yavaştı.',              '2026-10-15 18:45:00',  3),
    (5, 2, 'Paket sağlam ve hızlı geldi, teşekkürler.',       '2026-10-20 11:20:00', 17),
    (6, 2, 'Kargo görevlisi telefonu açmadı, rezalet.',       '2026-11-02 16:05:00',  5),
    (1, 3, 'Yemekhane yemekleri bu dönem çok güzel.',         '2026-11-03 12:30:00', 40),
    (3, 3, 'Porsiyonlar küçük ve fiyatlar arttı.',            '2026-11-05 13:10:00', 22),
    (2, 3, 'Yemekhane bugün normaldi, bir şey diyemem.',      '2026-11-10 12:50:00',  2),
    (4, 1, 'Yeni telefon beklediğimden daha hızlı.',          '2026-11-12 20:00:00', 14),
    (5, 2, 'Kargo takibi hiç güncellenmiyor, sinir bozucu.',  '2026-11-18 09:40:00',  9),
    (6, 1, 'Henüz denemedim, yorum yapmak için erken.',       '2026-11-20 15:25:00',  0);

INSERT INTO YorumEtiket (yorum_id, etiket_id)
VALUES
    (1, 1), (1, 2), (2, 1), (3, 2), (4, 3), (5, 3),
    (6, 3), (7, 4), (8, 4), (10, 1), (11, 3);

-- 12. yorum bilerek analizsiz bırakıldı. 'duygu' sütununu trigger doldurur.
INSERT INTO DuyguAnalizi (yorum_id, skor)
VALUES
    (1,   0.900),
    (2,  -0.650),
    (3,   0.050),
    (4,  -0.700),
    (5,   0.800),
    (6,  -0.850),
    (7,   0.750),
    (8,  -0.400),
    (9,   0.000),
    (10,  0.600),
    (11, -0.750);