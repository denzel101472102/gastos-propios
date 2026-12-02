const express = require("express");
const router = express.Router();
const controller = require("../controller/gastos.controller");

router.get("/gastos", controller.obtenerGastos);
router.get("/ingresos", controller.obtenerIngresos);
router.get("/categorias", controller.obtenerIngresos);

module.exports = router;