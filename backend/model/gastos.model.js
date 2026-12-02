const database = require("../config/conexion.db");

class GastosModel {
    static async obtenerGastos() {
        const [resultado] = await database.query("SELECT * FROM gastos");
        return resultado;
    }

    static async obtenerIngresos() {
        const [resultado] = await database.query("SELECT * FROM ingresos");
        return resultado;
    }
}

module.exports = GastosModel;