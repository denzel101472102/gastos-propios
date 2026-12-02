const express = require("express");
const app = express();
const router = require("./routes/router");

app.use(express.json());
app.use("/api", router);

app.get('/programacion2', (req, resp) => {
    resp.send("<h1>hola soy la respuesta del server</h1>");
});

app.listen(3000, () => {
    console.log("hola soy el servidor web");
});