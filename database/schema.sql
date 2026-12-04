CREATE DATABASE IF NOT EXISTS labtakip
CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_ai_ci;

USE labtakip;

CREATE TABLE kullanicilar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    eposta VARCHAR(100) NOT NULL UNIQUE,
    sifre_hash VARCHAR(255) NOT NULL,
    rol ENUM('yonetici', 'teknik_personel') NOT NULL,
    aktif BOOLEAN DEFAULT TRUE,
    olusturma_tarihi DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS laboratuvarlar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ad VARCHAR(100) NOT NULL,
    konum VARCHAR(150),
    aciklama VARCHAR(255),
    aktif BOOLEAN DEFAULT TRUE,
    olusturma_tarihi DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS bilgisayarlar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    laboratuvar_id INT NOT NULL,
    bilgisayar_kodu VARCHAR(50) NOT NULL UNIQUE,
    marka VARCHAR(50),
    model VARCHAR(100),
    isletim_sistemi VARCHAR(100),
    qr_kod VARCHAR(100) NOT NULL UNIQUE,
    durum ENUM('aktif', 'arizali', 'bakimda') DEFAULT 'aktif',
    olusturma_tarihi DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (laboratuvar_id) REFERENCES laboratuvarlar(id)
);

CREATE TABLE IF NOT EXISTS ariza_kategorileri (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ad VARCHAR(100) NOT NULL UNIQUE,
    aciklama VARCHAR(255),
    aktif BOOLEAN DEFAULT TRUE,
    olusturma_tarihi DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS arizalar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    bilgisayar_id INT NOT NULL,
    kategori_id INT NOT NULL,
    sorumlu_id INT,
    baslik VARCHAR(150) NOT NULL,
    aciklama TEXT NOT NULL,
    bildiren_ad VARCHAR(100),
    oncelik ENUM('dusuk', 'orta', 'yuksek') DEFAULT 'orta',
    durum ENUM('bekliyor', 'inceleniyor', 'cozuldu', 'iptal') DEFAULT 'bekliyor',
    cozum_aciklamasi TEXT,
    bildirim_tarihi DATETIME DEFAULT CURRENT_TIMESTAMP,
    cozum_tarihi DATETIME,
    FOREIGN KEY (bilgisayar_id) REFERENCES bilgisayarlar(id),
    FOREIGN KEY (kategori_id) REFERENCES ariza_kategorileri(id),
    FOREIGN KEY (sorumlu_id) REFERENCES kullanicilar(id)
);

CREATE TABLE IF NOT EXISTS ariza_gecmisi (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ariza_id INT NOT NULL,
    kullanici_id INT NOT NULL,
    eski_durum ENUM('bekliyor', 'inceleniyor', 'cozuldu', 'iptal'),
    yeni_durum ENUM('bekliyor', 'inceleniyor', 'cozuldu', 'iptal') NOT NULL,
    aciklama TEXT,
    islem_tarihi DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ariza_id) REFERENCES arizalar(id),
    FOREIGN KEY (kullanici_id) REFERENCES kullanicilar(id)
);