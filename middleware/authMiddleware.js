const havuz = require("../config/db");

async function girisKontrol(req, res, next) {
    if (!req.session.kullanici) {
        return res.status(401).json({
            mesaj: "Bu işlem için giriş yapmalısınız."
        });
    }

    try {
        const [kullanicilar] = await havuz.execute(
            "SELECT id, ad, soyad, eposta, rol FROM kullanicilar WHERE id = ? AND aktif = 1",
            [req.session.kullanici.id]
        );

        if (kullanicilar.length === 0) {
            return res.status(401).json({
                mesaj: "Kullanıcı hesabı aktif değil."
            });
        }

        req.session.kullanici = kullanicilar[0];

        next();
    } catch (hata) {
        console.error(hata.message);

        res.status(500).json({
            mesaj: "Kimlik doğrulama hatası."
        });
    }
}

function rolKontrol(...roller) {
    return (req, res, next) => {
        if (!req.session.kullanici) {
            return res.status(401).json({
                mesaj: "Bu işlem için giriş yapmalısınız."
            });
        }

        if (!roller.includes(req.session.kullanici.rol)) {
            return res.status(403).json({
                mesaj: "Bu işlem için yetkiniz bulunmuyor."
            });
        }

        next();
    };
}

module.exports = { girisKontrol, rolKontrol };