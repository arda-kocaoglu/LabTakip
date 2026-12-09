const express = require("express");
const router = express.Router();

const {
    laboratuvarlariListele
} = require("../controllers/laboratuvarController");

const {
    girisKontrol
} = require("../middleware/authMiddleware");

router.get("/", girisKontrol, laboratuvarlariListele);

module.exports = router;