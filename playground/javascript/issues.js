// Deliberate problems that should show as diagnostics.

const unused = 1; // eslint: no-unused-vars

export function isOne(x) {
  return x == 1; // eslint: eqeqeq
}
