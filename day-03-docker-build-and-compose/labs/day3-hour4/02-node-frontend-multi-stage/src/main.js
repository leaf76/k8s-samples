import "./styles.css";

const app = document.querySelector("#app");

app.innerHTML = `
  <main class="shell">
    <p class="eyebrow">Dockerfile Example</p>
    <h1>Node frontend multi-stage build</h1>
    <p class="copy">
      The builder stage installs dependencies and creates <code>dist/</code>.
      The runtime stage ships static assets with an unprivileged Nginx image.
    </p>
  </main>
`;
