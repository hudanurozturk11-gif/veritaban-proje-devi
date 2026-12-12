CREATE DATABASE duygu_analizi;
USE duygu_analizi;

CREATE TABLE Platform (
    platform_id   INT PRIMARY KEY AUTO_INCREMENT,
    platform_adi  VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Yazar (
    yazar_id        INT PRIMARY KEY AUTO_INCREMENT,
    platform_id     INT NOT NULL,
    kullanici_adi   VARCHAR(50) NOT NULL,
    takipci_sayisi  INT DEFAULT 0,
    CHECK (takipci_sayisi >= 0),
    UNIQUE (platform_id, kullanici_adi),
    FOREIGN KEY (platform_id) REFERENCES Platform(platform_id)
);

CREATE TABLE Konu (
    konu_id   INT PRIMARY KEY AUTO_INCREMENT,
    konu_adi  VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Etiket (
    etiket_id   INT PRIMARY KEY AUTO_INCREMENT,
    etiket_adi  VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Yorum (
    yorum_id       INT PRIMARY KEY AUTO_INCREMENT,
    yazar_id       INT NOT NULL,
    konu_id        INT NOT NULL,
    metin          TEXT NOT NULL,
    yorum_tarihi   DATETIME DEFAULT CURRENT_TIMESTAMP,
    begeni_sayisi  INT DEFAULT 0,
    CHECK (begeni_sayisi >= 0),
    FOREIGN KEY (yazar_id) REFERENCES Yazar(yazar_id),
    FOREIGN KEY (konu_id)  REFERENCES Konu(konu_id)
);

CREATE TABLE YorumEtiket (
    yorum_id   INT,
    etiket_id  INT,
    PRIMARY KEY (yorum_id, etiket_id),
    FOREIGN KEY (yorum_id)  REFERENCES Yorum(yorum_id) ON DELETE CASCADE,
    FOREIGN KEY (etiket_id) REFERENCES Etiket(etiket_id)
);

CREATE TABLE DuyguAnalizi (
    analiz_id      INT PRIMARY KEY AUTO_INCREMENT,
    yorum_id       INT NOT NULL UNIQUE,
    skor           DECIMAL(4,3) NOT NULL,
    duygu          VARCHAR(10) DEFAULT 'Notr',
    analiz_tarihi  DATETIME DEFAULT CURRENT_TIMESTAMP,
    CHECK (skor BETWEEN -1 AND 1),
    CHECK (duygu IN ('Pozitif', 'Negatif', 'Notr')),
    FOREIGN KEY (yorum_id) REFERENCES Yorum(yorum_id) ON DELETE CASCADE
);

CREATE TABLE SkorGecmisi (
    gecmis_id       INT PRIMARY KEY AUTO_INCREMENT,
    analiz_id       INT NOT NULL,
    eski_skor       DECIMAL(4,3),
    yeni_skor       DECIMAL(4,3),
    degisim_tarihi  DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (analiz_id) REFERENCES DuyguAnalizi(analiz_id) ON DELETE CASCADE
);