// Runs a test program for `wasm32-wasip1` under Node, which has WASI built in.
//
//   CARGO_TARGET_WASM32_WASIP1_RUNNER="node --stack-size=900 tests/wasm/run.mjs"
//
// The path of this file in the variable has to be absolute. The program sees the repository.

import { existsSync } from "node:fs";
import { readFile } from "node:fs/promises";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { WASI } from "node:wasi";

const root = path.resolve(fileURLToPath(import.meta.url), "../../..");
// Rust joins paths with a slash, also after the backslashes of a path from Windows.
const crate = path.join(root, "crates", "nasm-oxide");
const target = path.join(root, "target");
const temporary = [path.join(target, "tmp"), path.join(target, "wasm32-wasip1", "tmp")];
const folders = [root, crate, ...temporary].filter((folder) => existsSync(folder));
const preopens = Object.fromEntries(folders.map((folder) => [folder, folder]));
preopens[`${crate}/../..`] = root;
preopens["."] = process.cwd();

const wasi = new WASI({
  version: "preview1",
  args: process.argv.slice(2),
  env: process.env,
  preopens,
});
const program = await WebAssembly.compile(await readFile(process.argv[2]));
const instance = await WebAssembly.instantiate(program, wasi.getImportObject());
process.exitCode = wasi.start(instance);
