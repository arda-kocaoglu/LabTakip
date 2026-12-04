USE labtakip;

SELECT
    a.id AS ariza_id,
    l.ad AS laboratuvar,
    b.bilgisayar_kodu,
    k.ad AS kategori,
    a.baslik,
    a.oncelik,
    a.durum
FROM arizalar a
JOIN bilgisayarlar b ON a.bilgisayar_id = b.id
JOIN laboratuvarlar l ON b.laboratuvar_id = l.id
JOIN ariza_kategorileri k ON a.kategori_id = k.id
ORDER BY a.id;

SELECT
    l.ad AS laboratuvar,
    b.bilgisayar_kodu,
    b.marka,
    b.model,
    b.durum
FROM bilgisayarlar b
JOIN laboratuvarlar l ON b.laboratuvar_id = l.id
ORDER BY l.id, b.id;

SELECT
    a.baslik,
    CONCAT(k.ad, ' ', k.soyad) AS personel,
    g.eski_durum,
    g.yeni_durum,
    g.aciklama,
    g.islem_tarihi
FROM ariza_gecmisi g
JOIN arizalar a ON g.ariza_id = a.id
JOIN kullanicilar k ON g.kullanici_id = k.id;