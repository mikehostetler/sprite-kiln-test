import { test } from "node:test";
import assert from "node:assert/strict";
import { slots } from "../src/index.js";

test("assigns jobs in queue order up to the capacity", () => {
  assert.deepEqual(slots([1, 2, 3, 4, 5], 4), [1, 2, 3, 4]);
  assert.deepEqual(slots([1], 0), []);
  assert.throws(() => slots([1], -1), RangeError);
});
