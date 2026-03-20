const express = require("express");

const app = express();
const port = Number(process.env.API_PORT || 3000);

app.get("/", (_req, res) => {
  res.json({
    service: "api",
    version: process.env.APP_VERSION || "1.0.0",
    nodeEnv: process.env.NODE_ENV || "production",
  });
});

app.get("/health", (_req, res) => {
  res.json({
    status: "ok",
    dbHost: process.env.DB_HOST || "db",
    dbName: process.env.DB_NAME || "myapp",
  });
});

app.listen(port, () => {
  console.log(`Compose API listening on ${port}`);
});
