require("dotenv").config();

const express = require("express");
const havuz = require("./config/db");
const oturum = require("./config/session");
const laboratuvarRoutes = require("./routes/laboratuvarRoutes");
const authRoutes = require("./routes/authRoutes");

const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());
app.use(oturum);

app.get("/", (req, res) => {
    res.json({
        mesaj: "LabTakip sunucusu çalışıyor."
    });
});

app.use("/api/auth", authRoutes);
app.use("/api/laboratuvarlar", laboratuvarRoutes);

async function sunucuyuBaslat() {
    try {
        await havuz.query("SELECT 1");

        console.log("MySQL bağlantısı başarılı.");

        app.listen(PORT, () => {
            console.log(`LabTakip sunucusu ${PORT} portunda çalışıyor.`);
        });
    } catch (hata) {
        console.error("Veritabanı bağlantı hatası:", hata.message);
        process.exit(1);
    }
}

sunucuyuBaslat();