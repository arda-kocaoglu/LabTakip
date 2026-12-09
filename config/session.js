const session = require("express-session");
const MySQLStore = require("express-mysql-session")(session);
const havuz = require("./db");

const sessionStore = new MySQLStore({
    createDatabaseTable: true,
    expiration: 30 * 60 * 1000
}, havuz);

const oturum = session({
    name: "labtakip.sid",
    secret: process.env.SESSION_SECRET,
    store: sessionStore,
    resave: false,
    saveUninitialized: false,
    cookie: {
        httpOnly: true,
        secure: false,
        sameSite: "lax",
        maxAge: 30 * 60 * 1000
    }
});

module.exports = oturum;