import { copyFile, mkdir } from 'node:fs/promises';
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const source = resolve(root, 'node_modules/sql.js/dist');
const destination = resolve(root, 'public/build/assets');

await mkdir(destination, { recursive: true });
await copyFile(resolve(source, 'sql-wasm-browser.wasm'), resolve(destination, 'sql-wasm-browser.wasm'));
await copyFile(resolve(source, 'sql-wasm.wasm'), resolve(destination, 'sql-wasm.wasm'));
