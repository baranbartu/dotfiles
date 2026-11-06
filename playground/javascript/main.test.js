import assert from "node:assert/strict";
import test from "node:test";
import { greet } from "./main.js";

test("greet returns a greeting", () => {
  assert.equal(greet("world"), "Hello, world!");
});
