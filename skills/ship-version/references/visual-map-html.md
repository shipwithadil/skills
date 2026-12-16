# Interactive Browser Visual Map Template (`docs/maps/v<N>-map.html`)

Generate a single, self-contained HTML5 file at `docs/maps/v<N>-map.html` with **zero `package.json` dependencies**. Populate every card and Mermaid block from actual disk truth (`docs/maps/v<N>-architecture.md` and completed tickets).

```html
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Version N Architecture Map</title>
  <style>
    :root {
      --bg: #0f172a;
      --surface: #1e293b;
      --border: #334155;
      --text: #f8fafc;
      --muted: #94a3b8;
      --accent: #38bdf8;
      --ok: #34d399;
    }
    * { box-sizing: border-box; }
    body {
      margin: 0;
      padding: 2rem;
      font-family: system-ui, -apple-system, sans-serif;
      background: var(--bg);
      color: var(--text);
      line-height: 1.5;
    }
    .wrap { max-width: 1100px; margin: 0 auto; display: grid; gap: 1.5rem; }
    header { display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 1rem; }
    .badge {
      background: rgba(52, 211, 153, 0.15);
      color: var(--ok);
      border: 1px solid var(--ok);
      padding: 0.25rem 0.75rem;
      border-radius: 999px;
      font-size: 0.875rem;
      font-weight: 600;
    }
    .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 1rem; }
    .card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 0.75rem;
      padding: 1.25rem;
    }
    .card h2, .card h3 { margin-top: 0; color: var(--accent); }
    .muted { color: var(--muted); font-size: 0.9rem; }
    .mermaid { background: #ffffff; color: #0f172a; padding: 1rem; border-radius: 0.5rem; overflow-x: auto; }
  </style>
</head>
<body>
  <main class="wrap">
    <header>
      <div>
        <h1>Version &lt;N&gt;: &lt;Version Title&gt;</h1>
        <p class="muted">Shipped architecture, ticket DAG, and primary flow verified from disk.</p>
      </div>
      <span class="badge">Shipped</span>
    </header>

    <section class="grid">
      <article class="card">
        <h3>What Version &lt;N&gt; Added</h3>
        <p>&lt;2-3 sentence summary from disk truth&gt;</p>
      </article>
      <article class="card">
        <h3>Legend</h3>
        <p class="muted">Solid lines = direct runtime or ticket dependencies.<br />Dashed lines = integration with V1..V{N-1}.</p>
      </article>
      <article class="card">
        <h3>Verified Entry Points</h3>
        <p class="muted">&lt;List key routes / files / scripts&gt;</p>
      </article>
    </section>

    <section class="card">
      <h2>1. System Architecture</h2>
      <pre class="mermaid">
        <!-- Insert shipped System Architecture Mermaid diagram -->
      </pre>
    </section>

    <section class="card">
      <h2>2. Completed Ticket DAG</h2>
      <pre class="mermaid">
        <!-- Insert Ticket DAG with every completed ticket checked/labeled -->
      </pre>
    </section>

    <section class="card">
      <h2>3. Primary Request Flow</h2>
      <pre class="mermaid">
        <!-- Insert Primary Sequence Diagram -->
      </pre>
    </section>
  </main>

  <script type="module">
    import mermaid from "https://cdn.jsdelivr.net/npm/mermaid@11/dist/mermaid.esm.min.mjs";
    mermaid.initialize({ startOnLoad: true, theme: "default" });
  </script>
</body>
</html>
```

Tell the student they can open `docs/maps/v<N>-map.html` directly in their browser (`open` on macOS, `start` on Windows, or double-click the file).
