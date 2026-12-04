USE labtakip;

INSERT INTO ariza_kategorileri (ad, aciklama)
VALUES
    ('Donanım', 'Bilgisayar donanımı ile ilgili sorunlar'),
    ('Yazılım', 'Program ve işletim sistemi sorunları'),
    ('Ağ ve İnternet', 'İnternet ve ağ bağlantısı sorunları'),
    ('Elektrik', 'Güç ve elektrik kaynaklı sorunlar'),
    ('Diğer', 'Diğer arıza türleri');

INSERT INTO laboratuvarlar (ad, konum, aciklama)
VALUES
    ('LAB-01', '1. Kat', 'Yazılım geliştirme laboratuvarı'),
    ('LAB-02', '2. Kat', 'Bilgisayar uygulama laboratuvarı');

INSERT INTO bilgisayarlar
    (laboratuvar_id, bilgisayar_kodu, marka, model, isletim_sistemi, qr_kod)
VALUES
    (1, 'LAB01-PC01', 'Dell', 'OptiPlex 7090', 'Windows 11', 'QR-LAB01-PC01'),
    (1, 'LAB01-PC02', 'Dell', 'OptiPlex 7090', 'Windows 11', 'QR-LAB01-PC02'),
    (1, 'LAB01-PC03', 'Dell', 'OptiPlex 7090', 'Windows 11', 'QR-LAB01-PC03'),
    (2, 'LAB02-PC01', 'HP', 'ProDesk 400', 'Windows 11', 'QR-LAB02-PC01'),
    (2, 'LAB02-PC02', 'HP', 'ProDesk 400', 'Windows 11', 'QR-LAB02-PC02'),
    (2, 'LAB02-PC03', 'HP', 'ProDesk 400', 'Windows 11', 'QR-LAB02-PC03');

INSERT INTO arizalar
    (bilgisayar_id, kategori_id, baslik, aciklama, bildiren_ad, oncelik)
VALUES
    (1, 1, 'Klavye çalışmıyor', 'Bilgisayarın klavyesi tepki vermiyor.', 'Test Kullanıcı 1', 'orta'),
    (3, 3, 'İnternet bağlantısı yok', 'Bilgisayar internete bağlanamıyor.', 'Test Kullanıcı 2', 'yuksek'),
    (5, 2, 'Program açılmıyor', 'Visual Studio Code başlatılamıyor.', 'Test Kullanıcı 3', 'dusuk');

UPDATE bilgisayarlar
SET durum = 'arizali'
WHERE id IN (1, 3, 5);

INSERT INTO kullanicilar
    (ad, soyad, eposta, sifre_hash, rol, aktif)
VALUES
    ('Test', 'Personel', 'personel@example.com',
     'TEST_HASH', 'teknik_personel', FALSE);

SET @personel_id = LAST_INSERT_ID();

UPDATE arizalar
SET sorumlu_id = @personel_id,
    durum = 'inceleniyor'
WHERE id = 1;

INSERT INTO ariza_gecmisi
    (ariza_id, kullanici_id, eski_durum, yeni_durum, aciklama)
VALUES
    (1, @personel_id, 'bekliyor', 'inceleniyor',
     'Klavye bağlantısı kontrol ediliyor.');