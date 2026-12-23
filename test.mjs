import { test } from "node:test";
import assert from "node:assert/strict";
import { spawnSync } from "node:child_process";
import { readFileSync, readdirSync, existsSync } from "node:fs";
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
      if ("with" in p && !s.items.some(m => m.name === p.with && !("with" in m))) problems.push(`${p.name} shares a card that isn't on its shelf: ${p.with}`);
      for (const k of ["name", "url", "blurb"]) if (typeof p[k] !== "string" || !p[k]) problems.push(`${p.name ?? "?"} has no ${k}`);
      try { new URL(p.url); } catch { problems.push(`${p.name} has a bad url`); }
      if (p.icon && !existsSync(join(root, p.icon))) problems.push(`${p.name} icon missing: ${p.icon}`);
    }
  }
  assert.deepEqual(problems, []);
});

// Type-checks against the iOS SDK where Xcode is installed. SwiftUI doesn't exist on Linux, so there it only checks syntax.
test("the iOS app's Swift compiles", t => {
  const dir = join(root, "ios/Sources");
  const files = readdirSync(dir).filter(f => f.endsWith(".swift")).map(f => join(dir, f));
  assert.ok(files.length > 0);
  const sdk = spawnSync("xcrun", ["--sdk", "iphonesimulator", "--show-sdk-path"], { encoding: "utf8" });
  const run = sdk.status === 0
    ? spawnSync("xcrun", ["--sdk", "iphonesimulator", "swiftc", "-typecheck", "-parse-as-library", "-swift-version", "5", "-target", "arm64-apple-ios17.0-simulator", ...files], { encoding: "utf8" })
    : spawnSync("swiftc", ["-parse", "-parse-as-library", ...files], { encoding: "utf8" });
  if (run.error?.code === "ENOENT") return t.skip("no Swift compiler here");
  t.diagnostic(sdk.status === 0 ? "type-checked against the iOS SDK" : "syntax only, no iOS SDK here");
  assert.equal(run.status, 0, run.stderr);
});

// Same for the watch app. Its project list and ranking only need Foundation, so that file is type-checked on Linux too.
test("the watch app's Swift compiles", t => {
  const dir = join(root, "watchos");
  const files = readdirSync(dir, { recursive: true }).filter(f => f.endsWith(".swift")).map(f => join(dir, f));
  assert.ok(files.length > 0);
  const flags = ["-parse-as-library", "-swift-version", "6"];
  const sdk = spawnSync("xcrun", ["--sdk", "watchsimulator", "--show-sdk-path"], { encoding: "utf8" });
  const runs = sdk.status === 0
    ? [["xcrun", ["--sdk", "watchsimulator", "swiftc", "-typecheck", ...flags, "-target", "arm64-apple-watchos10.0-simulator", ...files]]]
    : [["swiftc", ["-typecheck", ...flags, join(dir, "Models/PortfolioData.swift")]], ["swiftc", ["-parse", ...flags, ...files]]];
  for (const [cmd, args] of runs) {
    const run = spawnSync(cmd, args, { encoding: "utf8" });
    // Skipping is fine on a laptop, but the pull request check has to really compile it.
    if (run.error?.code === "ENOENT" && !process.env.CI) return t.skip("no Swift compiler here");
    assert.equal(run.status, 0, run.stderr || String(run.error));
  }
  t.diagnostic(sdk.status === 0 ? "type-checked against the watchOS SDK" : "project list type-checked, views syntax only, no watchOS SDK here");
});

test("no old project names on the page", () => {
  const page = readFileSync(join(root, "index.html"), "utf8");
  const old = ["Plaintxt", "Icelus", "Nimble Answers", "Quotestreak", "Thinkpond", "Curbfind", "Windgate", "Conics", "Tripwire", "Noema", "Voxprint"];
  assert.deepEqual(old.filter(n => new RegExp(`>${n}<`, "i").test(page)), []);
});
