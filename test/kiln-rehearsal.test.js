import test from "node:test";
import assert from "node:assert/strict";
import { writeFileSync } from "node:fs";
import { homedir } from "node:os";
import { join } from "node:path";

test("a failed check cannot leave a file in the next fork", () => {
  // Exclusive creation fails if a previous attempt changed the checkpoint.
  writeFileSync(join(homedir(), "kiln-demo-sentinel"), "attempt", { flag: "wx" });
  assert.equal(process.env.KILN_RUN_ATTEMPT, "2", "intentional first-attempt failure");
});
