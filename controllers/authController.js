const bcrypt = require("bcrypt");
const havuz = require("../config/db");

async function girisYap(req, res) {
    try {
        const { eposta, sifre } = req.body || {};

        if (typeof eposta !== "string" ||
            typeof sifre !== "string" ||
            !eposta.trim() || !sifre) {
            return res.status(400).json({
                mesaj: "E-posta ve şifre zorunludur."
            });
        }

        const [kullanicilar] = await havuz.execute(
            "SELECT * FROM kullanicilar WHERE eposta = ? AND aktif = 1",
            [eposta.trim()]
        );

        if (kullanicilar.length === 0) {
            return res.status(401).json({
                mesaj: "E-posta veya şifre hatalı."
            });
        }

        const kullanici = kullanicilar[0];

        const sifreDogru = await bcrypt.compare(
            sifre,
            kullanici.sifre_hash
        );

        if (!sifreDogru) {
            return res.status(401).json({
                mesaj: "E-posta veya şifre hatalı."
            });
        }

        req.session.regenerate((hata) => {
            if (hata) {
                return res.status(500).json({
                    mesaj: "Oturum oluşturulamadı."
                });
            }

            req.session.kullanici = {
                id: kullanici.id,
                ad: kullanici.ad,
                soyad: kullanici.soyad,
                eposta: kullanici.eposta,
                rol: kullanici.rol
            };

            req.session.save((hata) => {
                if (hata) {
                    return res.status(500).json({
                        mesaj: "Oturum kaydedilemedi."
                    });
                }

                res.json({
                    mesaj: "Giriş başarılı.",
                    kullanici: req.session.kullanici
                });
            });
        });

    } catch (hata) {
        console.error(hata.message);

        res.status(500).json({
            mesaj: "Giriş işlemi sırasında hata oluştu."
        });
    }
}

function cikisYap(req, res) {
    req.session.destroy((hata) => {
        if (hata) {
            return res.status(500).json({
                mesaj: "Çıkış işlemi başarısız."
            });
        }

        res.clearCookie("labtakip.sid");

        res.json({
            mesaj: "Çıkış başarılı."
        });
    });
}

function oturumBilgisi(req, res) {
    if (!req.session.kullanici) {
        return res.status(401).json({
            mesaj: "Oturum bulunamadı."
        });
    }

    res.json({
        kullanici: req.session.kullanici
    });
}

module.exports = {
    girisYap,
    cikisYap,
    oturumBilgisi
};