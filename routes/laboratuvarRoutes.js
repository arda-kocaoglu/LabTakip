const express = require("express");
const router = express.Router();

const {
    laboratuvarlariListele
} = require("../controllers/laboratuvarController");

router.get("/", laboratuvarlariListele);

module.exports = router;