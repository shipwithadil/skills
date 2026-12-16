import fs from "node:fs";
import path from "node:path";
import { parseDocument } from "yaml";

const ROOTS = ["skills", "maintainer"];
let errors = 0;
let checked = 0;

function walk(dir) {
  if (!fs.existsSync(dir)) return [];
  const entries = fs.readdirSync(dir, { withFileTypes: true });
  const files = [];
  for (const entry of entries) {
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) files.push(...walk(full));
    else if (entry.name === "SKILL.md") files.push(full);
  }
  return files;
}

for (const root of ROOTS) {
  for (const skillFile of walk(root)) {
    checked++;
    const raw = fs.readFileSync(skillFile, "utf8");
    const match = raw.match(/^---\r?\n([\s\S]*?)\r?\n---/);
    if (!match) {
      console.error(`FAIL ${skillFile}: Missing YAML frontmatter block.`);
      errors++;
      continue;
    }

    const doc = parseDocument(match[1], { strict: true, uniqueKeys: true });
    if (doc.errors.length > 0) {
      console.error(`FAIL ${skillFile}: Invalid YAML:`, doc.errors.map((e) => e.message).join("; "));
      errors++;
      continue;
    }

    const data = doc.toJSON();
    if (!data?.name || typeof data.name !== "string") {
      console.error(`FAIL ${skillFile}: 'name' must be a non-empty string.`);
      errors++;
    }
    if (!data?.description || typeof data.description !== "string") {
      console.error(`FAIL ${skillFile}: 'description' must be a non-empty string.`);
      errors++;
    }

    // Verify agents/openai.yaml parity for student skills
    if (root === "skills") {
      const openaiPath = path.join(path.dirname(skillFile), "agents", "openai.yaml");
      if (!fs.existsSync(openaiPath)) {
        console.error(`FAIL ${skillFile}: Missing ${openaiPath}`);
        errors++;
      } else {
        const openaiDoc = parseDocument(fs.readFileSync(openaiPath, "utf8"), { strict: true });
        const openaiData = openaiDoc.toJSON();
        const isUserOnly = data["disable-model-invocation"] === true;
        const openaiDisallowsImplicit = openaiData?.policy?.allow_implicit_invocation === false;
        if (isUserOnly !== openaiDisallowsImplicit) {
          console.error(`FAIL ${skillFile}: Invocation mismatch between SKILL.md and agents/openai.yaml.`);
          errors++;
        }
      }
    }
  }
}

if (errors > 0) {
  console.error(`\nValidation failed with ${errors} error(s) across ${checked} skill(s).`);
  process.exit(1);
}
console.log(`PASS: Validated ${checked} SKILL.md file(s) with zero errors.`);
