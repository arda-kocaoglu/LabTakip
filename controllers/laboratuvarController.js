const havuz = require("../config/db");

async function laboratuvarlariListele(req, res) {
    try {
        const [laboratuvarlar] = await havuz.query(
            "SELECT * FROM laboratuvarlar"
        );

        res.json(laboratuvarlar);
    } catch (hata) {
        console.error(hata.message);

        res.status(500).json({
            mesaj: "Laboratuvarlar listelenemedi."
        });
    }
}

module.exports = { laboratuvarlariListele };