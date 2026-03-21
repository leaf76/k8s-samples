import express from "express";

const app = express();
const port = 3000;

app.get("/", (_req, res) => {
  res.json({
    message: "Hello from the TypeScript production sample",
    runtime: "node"
  });
});

app.get("/health", (_req, res) => {
  res.json({ status: "ok" });
});

app.listen(port, () => {
  console.log(`TypeScript server listening on ${port}`);
});
