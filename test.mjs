import { test } from "node:test";
import assert from "node:assert/strict";
import { readFileSync, existsSync } from "node:fs";
import { join } from "node:path";

const root = new URL("./", import.meta.url).pathname;
const html = readFileSync(join(root, "buy.html"), "utf8");

test("every local href/src in buy.html exists", () => {
  const refs = [...html.matchAll(/(?:href|src)="([^"]+)"/g)].map(m => m[1])
    .filter(u => !/^(https?:|mailto:|tel:|#|data:)/.test(u))
    .map(u => u.replace(/[?#].*$/, ""));
  const missing = refs.filter(u => !existsSync(join(root, u.replace(/^\//, ""))));
  assert.deepEqual(missing, []);
});

test("sitemap urls exist", () => {
  const sm = readFileSync(join(root, "sitemap.xml"), "utf8");
  const paths = [...sm.matchAll(/<loc>https?:\/\/[^/]+(\/[^<]*)<\/loc>/g)].map(m => m[1]);
  const missing = paths.filter(p => { const f = p.replace(/^\//, ""); return !(existsSync(join(root, f)) || existsSync(join(root, f, "index.html"))); });
  assert.deepEqual(missing, []);
});

test("projects.json has the shape the iOS app decodes and every icon it loads exists", () => {
  const shelves = JSON.parse(readFileSync(join(root, "projects.json"), "utf8"));
  assert.ok(Array.isArray(shelves) && shelves.length > 0);
  const problems = [];
  for (const s of shelves) {
    if (typeof s.shelf !== "string" || !Array.isArray(s.items)) { problems.push(`bad shelf: ${JSON.stringify(s).slice(0, 60)}`); continue; }
    for (const p of s.items) {
      for (const k of ["name", "url", "blurb"]) if (typeof p[k] !== "string" || !p[k]) problems.push(`${p.name ?? "?"} has no ${k}`);
      try { new URL(p.url); } catch { problems.push(`${p.name} has a bad url`); }
      if (p.icon && !existsSync(join(root, p.icon))) problems.push(`${p.name} icon missing: ${p.icon}`);
    }
  }
  assert.deepEqual(problems, []);
});

test("no old project names on the page", () => {
  const page = readFileSync(join(root, "index.html"), "utf8");
  const old = ["Plaintxt", "Icelus", "Nimble Answers", "Quotestreak", "Thinkpond", "Curbfind", "Windgate", "Conics", "Tripwire", "Noema", "Voxprint"];
  assert.deepEqual(old.filter(n => new RegExp(`>${n}<`, "i").test(page)), []);
});
