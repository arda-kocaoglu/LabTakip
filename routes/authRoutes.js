const express = require("express");
const router = express.Router();

const {
    girisYap,
    cikisYap,
    oturumBilgisi
} = require("../controllers/authController");

const {
    girisKontrol
} = require("../middleware/authMiddleware");

router.post("/giris", girisYap);
router.post("/cikis", cikisYap);
router.get("/oturum", girisKontrol, oturumBilgisi);

module.exports = router;