// Proof replay for the two certificate files. No path search or generator imports.
'use strict';
const fs = require('node:fs');
const read = name => fs.readFileSync(__dirname + '/' + name, 'utf8').trim();
function check(x, msg) { if (!x) throw Error(msg); }

// Enumerate depth-six trees independently of the path table.
// Positive s denotes F_s. Negative s denotes B_{-s}; B_infinity uses -Infinity.
// Compute the state at a leaf by reading its prefix from left to right.
function cover(lo, hi) {
  const trees = new Set(), roots = new Set();
  for (let q = lo; q <= hi; ++q) {
    const L = q+2;
    const D = x => +(x >= 0 && x%L === 0);
    const C = x => +(x >= 0 && (x%L === 0 || x%L === L-1));
    const patterns = new Set();
    for (let t = -1; t < 7*L; ++t) {
      let bits = '';
      for (let j = 0; j <= 6; ++j)
        bits += (j === 6 ? D : C)(t - j*(q+1));
      patterns.add(bits);
    }
    for (let n = 0; n <= 6+8*L; ++n) {
      const m = n-6, depth = Math.min(6,n);
      function add(initial, exception = '', root = false) {
        const layer = [];
        for (let i = 0; i < 2**depth; ++i) {
          let s = initial, zeros = 0, reset = false;
          for (let j = depth-1; j >= 0; --j) {
            if ((i >> j) & 1) {
              if (s === -1) { s = 0; break; }
              s = s > 0 ? 1-q*s : s+1;
            } else {
              ++zeros;
              if (s < 0) reset = true;
              s = s > 0 ? s+1 : 1;
            }
          }
          if (!s) { layer.push('_'); continue; }
          if (m <= 0) { layer.push('E'); continue; }
          const baseline = s > 0 ? D(m) : C(m);
          const loss = exception && !reset ? +exception[zeros] :
            s > 0 ? D(m-q*s) : C(m+s);
          const sign = (baseline-loss) * (m%2 ? -1 : 1);
          layer.push(sign > 0 ? '+' : sign < 0 ? '-' : '0');
        }
        while (layer.length > 1) {
          for (let j = 0; j < layer.length/2; ++j) {
            const a = layer[2*j], b = layer[2*j+1];
            if (a === '_') check(b === '_','missing zero child');
            layer[j] = a === '_' ? '_' : '('+a+b+')';
          }
          layer.length /= 2;
        }
        trees.add(layer[0]);
        if (root) roots.add(layer[0]);
      }
      add(-Infinity,'',true);
      for (let i = 1; i <= 6; ++i) add(-i);
      for (let a = 1; a*q <= 6; ++a) add(a);
      // Both large dummy parameters allow any first run of at most six bits.
      add(-7,'1');
      for (const p of patterns) add(7,p);
    }
  }
  return {trees,roots};
}

// Decode a parenthesized tree. Form the type at EVERY node up to depth three
// by folding leaves back with even-minus-odd addition and subtraction.
function describe(code) {
  let pos = 0;
  const types = new Map();
  function visit(i,depth) {
    const a = code[pos++];
    if (a === '_') return {sign:0, tags:['_','_','_','_']};
    let sign, tags;
    if (a === '(') {
      const x = visit(i*2,depth+1), y = visit(i*2+1,depth+1);
      check(code[pos++] === ')','tree format');
      sign = x.sign - y.sign;
      check(Math.abs(sign) <= 1, 'invalid sign');
      tags = [sign > 0 ? '+' : sign < 0 ? '-' : '0'];
      for (let h = 1; h <= 3; ++h)
        tags.push('('+x.tags[h-1]+y.tags[h-1]+')');
    } else {
      sign = a === '0' ? 0 : a === '-' ? -1 : 1;
      tags = [a,a,a,a];
    }
    if (depth <= 3) types.set(i,tags[3]);
    return {sign,tags};
  }
  visit(1,0);
  check(pos === code.length,'unread tree data');
  return types;
}

function table(file) {
  const T = new Map();
  for (const line of read(file).split(/\r?\n/)) {
    const [sig, pair, ...options] = line.split(' ');
    if (!T.has(sig)) T.set(sig,new Map());
    check(/^[0-9a-v]{2}$/.test(pair) && pair[0] <= pair[1],'bad endpoints');
    check(!T.get(sig).has(pair),'duplicate requirement');
    const routes = options.map(word => {
      check(/^(?:[2-9a-f][0-9a-v]{2})+$/.test(word),'bad instruction');
      return word.match(/.../g).map(s => [...s].map(x=>parseInt(x,32)));
    });
    T.get(sig).set(pair,routes);
  }
  return T;
}

// The binary expansion of i, minus its leading 1, is a prefix.
// The first symbol of an endpoint is its LEAST significant bit.
function attach(i,v) {
  while (i > 1) { v = 2*v+(i%2); i >>= 1; }
  return v;
}
function valid(types,T,pair,route) {
  const chosen = new Set();
  let end;
  for (const [i,x,y] of route) {
    const child = T.get(types.get(i));
    const key = Math.min(x,y).toString(32)+Math.max(x,y).toString(32);
    if (!child || !child.has(key) || chosen.has(i)) return false;
    chosen.add(i);
    const start = attach(i,x);
    if (end === undefined) {
      if (start !== parseInt(pair[0],32)) return false;
    } else {
      const u = end ^ start;
      if (u === 0 || (u & (u-1)) !== 0) return false;
    }
    end = attach(i,y);
  }
  if (end !== parseInt(pair[1],32)) return false;
  // Each maximal prefix at depth <=3 must have exactly one chosen ancestor
  // (possibly itself). Every chosen node is present by the child check.
  for (const i of types.keys()) if (!types.has(2*i)) {
    let count = 0;
    for (let j=i; j; j>>=1) count += +chosen.has(j);
    if (count !== 1) return false;
  }
  return true;
}

function verify(file,lo,hi) {
  const T = table(file), {trees,roots} = cover(lo,hi);
  const seen = new Set(), top = new Set();
  const useful = new Set();
  let obligations = 0, claims = 0, options = 0;
  for (const info of T.values()) for (const paths of info.values()) {
    ++claims; options += paths.length;
  }
  for (const code of trees) {
    const types = describe(code), tag = types.get(1);
    seen.add(tag);
    if (roots.has(code)) {
      top.add(tag);
      const limit = lo === 2 ? 16 : 8;
      check(T.has(tag) && [...T.get(tag).keys()].some(ends =>
        parseInt(ends[1],32) < limit),'uncovered initial type '+tag);
    }
    if (!T.has(tag)) continue;
    for (const [pair,paths] of T.get(tag)) {
      if (tag === 'E') {
        check(pair === '00' && paths.length === 0,'bad base');
      } else {
        const good = paths.filter(route=>valid(types,T,pair,route));
        for (const route of good) useful.add(route);
        check(good.length,
              'failed '+tag+' '+pair+' on '+code);
        ++obligations;
      }
    }
  }
  check(useful.size === options,'unused or invalid instruction');
  for (const sig of T.keys()) check(seen.has(sig),'unknown type '+sig);
  console.log(file, 'trees',trees.size,'types',seen.size,'roots',top.size,
    'claims',claims,'options',options,'nonterminal checks',obligations);
}
verify('two.txt',2,2);
verify('many.txt',3,14);
