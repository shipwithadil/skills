import fs from "node:fs";

const checkOnly = process.argv.includes("--check");
const pkg = JSON.parse(fs.readFileSync("package.json", "utf8"));
const targets = [".claude-plugin/plugin.json", ".claude-plugin/marketplace.json"];

let drifted = false;
for (const file of targets) {
  if (!fs.existsSync(file)) continue;
  const json = JSON.parse(fs.readFileSync(file, "utf8"));
  if (json.version !== pkg.version) {
    drifted = true;
    if (checkOnly) {
      console.error(`DRIFT ${file}: expected ${pkg.version}, found ${json.version}`);
    } else {
      json.version = pkg.version;
      fs.writeFileSync(file, JSON.stringify(json, null, 2) + "\n");
      console.log(`UPDATED ${file} -> ${pkg.version}`);
    }
  }
}

if (checkOnly && drifted) process.exit(1);
console.log("PASS: Plugin versions are in sync.");
