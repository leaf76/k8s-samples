const express = require("express");

const app = express();
const port = Number(process.env.API_PORT || 3000);
const version = process.env.APP_VERSION || "1.0.0";

app.get("/", (_req, res) => {
  res.json({ message: "Hello Docker!", version });
});

app.get("/health", (_req, res) => {
  res.json({ status: "ok" });
});

app.listen(port, () => {
  console.log(`Server on port ${port}`);
});
