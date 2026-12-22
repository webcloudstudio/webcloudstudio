import { defineConfig } from 'astro/config';
import { readdir, readFile, writeFile } from 'node:fs/promises';
import { join } from 'node:path';
import { fileURLToPath } from 'node:url';

// Static snapshots bypass Astro layouts. Apply the theme only to built HTML.
async function themeDocs(dir) {
  const entries = await readdir(dir, { withFileTypes: true });
  for (const entry of entries) {
    const path = join(dir, entry.name);
    if (entry.isDirectory()) {
      await themeDocs(path);
      continue;
    }
    if (!entry.name.endsWith('.html')) continue;
    const html = await readFile(path, 'utf8');
    const head = html.split('</head>', 1)[0];
    if (!/--pre-bg:|styles\/(spec|gem)\.css|url=index_sections\//i.test(head)) continue;
    if (head.includes('/studio.css')) continue;
    const themed = html
      .replace(/<html\b/i, '<html data-studio-doc')
      .replace(/<head>/i, `<head>
<meta name="color-scheme" content="dark">
<meta name="theme-color" content="#0e1722">
<link rel="stylesheet" href="/studio.css" media="screen">`)
      .replace(/(mermaid\.initialize\(\{[^}]*?theme:\s*)["']neutral["']/g, '$1"dark"');
    await writeFile(path, themed);
  }
}

export default defineConfig({
  site: 'https://webcloudstudio.com',
  integrations: [{
    name: 'studio-document-colors',
    hooks: {
      'astro:build:done': ({ dir }) => themeDocs(fileURLToPath(new URL('project-docs/', dir))),
    },
  }],
});
