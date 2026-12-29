import test from "node:test";
import { setTimeout } from "node:timers/promises";

test("a controller restart must clean this worker", async () => {
  await setTimeout(120000);
});
