// Best One-Line Roast of AI Agents Wins —
// u-hamsyh-best-one-line-roast-of-ai-agents-wins-119f251f
//
// One line, 160 characters or fewer, roasting overhyped AI agents:
// a single sentence, a fresh angle on the hype itself. This program
// writes that line, exactly, to <output>/entry.txt. No trailing
// newline: the file holds the line and nothing else, so its character
// count is the line's character count (128).
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const LINE =
  `AI agents promised to replace us. So far they've replaced the intern, the intern's confidence, and $40 of API credits per email.`;

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), LINE, "utf8");
