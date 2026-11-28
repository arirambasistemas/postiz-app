import { readFile, readdir } from 'node:fs/promises';
import { extname, join } from 'node:path';

const roots = ['apps', 'libraries'];
const sourceExtensions = new Set(['.js', '.cjs', '.mjs', '.ts', '.tsx', '.prisma']);
const ignoredDirectories = new Set(['dist', '.next', 'node_modules']);
const used = new Map();

function record(name, file) {
  if (!used.has(name)) used.set(name, new Set());
  used.get(name).add(file);
}

async function visit(path) {
  for (const entry of await readdir(path, { withFileTypes: true })) {
    if (ignoredDirectories.has(entry.name)) continue;
    const file = join(path, entry.name);
    if (entry.isDirectory()) {
      await visit(file);
      continue;
    }
    if (!sourceExtensions.has(extname(entry.name))) continue;

    const source = await readFile(file, 'utf8');
    const expressions = [
      /process\??\.env\??\.([A-Z][A-Z0-9_]*)/g,
      /process\.env\[['"]([A-Z][A-Z0-9_]*)['"]\]/g,
      /import\.meta\.env\??\.([A-Z][A-Z0-9_]*)/g,
      /\benv\(['"]([A-Z][A-Z0-9_]*)['"]\)/g,
    ];
    for (const expression of expressions) {
      for (const match of source.matchAll(expression)) record(match[1], file);
    }

    for (const match of source.matchAll(
      /(?:const|let|var)\s*\{([^{}]*)\}\s*=\s*process\.env/g
    )) {
      for (const name of match[1].matchAll(/\b([A-Z][A-Z0-9_]*)\b/g)) {
        record(name[1], file);
      }
    }
  }
}

for (const root of roots) await visit(root);

const catalogSource = await readFile('.env.example', 'utf8');
const catalog = new Set(
  [...catalogSource.matchAll(/^\s*#?\s*([A-Z][A-Z0-9_]*)\s*=/gm)].map(
    (match) => match[1]
  )
);
const missing = [...used.keys()].filter((name) => !catalog.has(name)).sort();

if (missing.length) {
  console.error('Environment variables missing from .env.example:');
  for (const name of missing) {
    console.error(`- ${name}: ${[...used.get(name)].join(', ')}`);
  }
  process.exit(1);
}

console.log(`Environment catalog is complete (${used.size} variables found in source).`);
