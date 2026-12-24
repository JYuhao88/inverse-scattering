#!/usr/bin/env node
// Exact integer check for the nine moments of the axial pressure on a ball.
// Usage on the compute host: node moments927.cjs
'use strict';
const assert = require('node:assert/strict');

// Coefficient arrays start at degree zero. All coefficient arithmetic is BigInt.
function add(p, q) {
  return Array.from({ length: Math.max(p.length, q.length) },
    (_, j) => (p[j] ?? 0n) + (q[j] ?? 0n));
}
function mul(p, q) {
  const out = Array(p.length + q.length - 1).fill(0n);
  p.forEach((c, j) => q.forEach((d, k) => { out[j + k] += c * d; }));
  return out;
}
function scale(p, c) { return p.map(a => c * a); }
function reflect(p) { return p.map((a, i) => i % 2 ? -a : a); }
function binom(n, r) {
  let c = 1n;
  for (let i = 1; i <= r; ++i) {
    c *= BigInt(n - i + 1);
    assert.equal(c % BigInt(i), 0n);
    c /= BigInt(i);
  }
  return c;
}
const D = [[1n], [1n, 1n]];
for (let l = 2; l <= 8; ++l) {
  D.push(add(D[l - 2], mul([0n, BigInt(2 * l - 1)], D[l - 1])));
}
const product = polys => polys.reduce(mul, [1n]);
const H = [];
let least = 1n;
for (let n = 0; n <= 8; ++n) {
  // m_n = (n!)^2 H_n / ((2n+1)! E_n) at z=i/b, E_n=prod_{l<=n} D_l.
  let h = [0n];
  for (let l = 0; l <= n; ++l) {
    const weight = (l % 2 ? -1n : 1n) * BigInt(2*l+1) * binom(2*n+1,n-l);
    const others = D.slice(0, n+1).filter((_, j) => j !== l);
    h = add(h, scale(product(others), weight));
  }
  least *= BigInt(2*n+1);
  assert.equal(h.findIndex(c => c !== 0n), n);
  assert.equal(h[n], least);
  console.log('H_' + n + ' lowest term = ' + least + ' z^' + n);
  H.push(h);
}

// Im L(i/b) = b^(-1) T(L)(b^(-2)). For L_*, test after the substitution
// b^2 = 36 + y, y >= 0, clearing the positive power of 36 + y.
function certify(label, L, order, count, expectedMinimum, substitute) {
  let p = L.filter((_, i) => i%2 === 1).map((c, i) => i%2 ? -c : c);
  assert.equal(p.findIndex(c => c !== 0n), order);
  while (p.at(-1) === 0n) p.pop();
  p = p.slice(order);
  assert.equal(p.length, count);
  if (substitute) {
    let u = [0n];
    for (const c of p) u = add(mul(u, [36n, 1n]), [c]);
    while (u.at(-1) === 0n) u.pop();
    p = u;
    assert.equal(p.length, count);
  }
  const minimum = p.reduce((a, b) => a < b ? a : b);
  assert(minimum > 0n);
  assert.equal(minimum, expectedMinimum);
  console.log(label + '  order=' + order + '  count=' + count +
    '  min=' + minimum + (substitute ? '  after b^2=36+y' : ''));
}
const min = [3n,45n,1575n,99225n,9823275n,1404728325n,273922023375n,69850115960625n];
for (let n = 0; n < 8; ++n) {
  const L = product([reflect(H[n]), reflect(D[n+1]), H[n+1]]);
  certify('L_' + n, L, n, 1 + n*(n+1)/2, min[n], false);
}
certify('L_*', scale(mul(reflect(product(D)), H[8]), -1n), 4, 32, 275675400n, true);
console.log('PASS: eight positive adjacent determinants and Im m_8 < 0 for b >= 6.');
