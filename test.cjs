'use strict';
const plan = require('./gray.cjs');
function check(ok) { if (!ok) throw Error('test failed'); }

// Check the defining inequality directly, with no residual-state recursion.
function allowed(x,n,q) {
  if (!n) return x===0;
  const w=x.toString(2).padStart(n,'0').split('').reverse().join('');
  for (const m of w.matchAll(/(0+)(1+)/g))
    if (m[1].length*q <= m[2].length) return false;
  return true;
}
let instances=0, words=0;
for (let n=0;n<=12;++n) for(let q=2;q<=14;++q) {
  const remaining=new Set();
  for (let x=0;x<2**n;++x) if (allowed(x,n,q)) remaining.add(x);
  ++instances;
  words+=remaining.size;
  const {start,finish,flips}=plan(n,q);
  check(Math.max(start,finish)<(q===2?16:8));
  let x=start;
  check(remaining.delete(x));
  for (const bit of flips) {
    check(Number.isInteger(bit) && bit>=0 && bit<n);
    x^=1<<bit;
    check(remaining.delete(x));
  }
  check(x===finish && remaining.size===0);
}
console.log('exhaustive examples',instances,'words',words);
// Check the exact displayed order, including the interface between halves.
{
  const {start,flips}=plan(4,2);
  let x=start;
  const show=()=>x.toString(2).padStart(4,'0').split('').reverse().join('');
  const example=[show()];
  for (const i of flips) {
    x ^= 1<<i;
    example.push(show());
  }
  check(example.join(' ')==='0000 0100 0101 0001 0011 0010 1010 1110 1111 1101 1001 1000 1100');
}
// Beyond the small examples, stream a prefix without building a codebook.
for (const q of [2,3,4,13,14,15,23,151,100000]) {
  const {flips}=plan(257,q);
  for (let j=0;j<100;++j) {
    const {value:i,done}=flips.next();
    check(!done && Number.isInteger(i) && i>=0 && i<257);
  }
}
console.log('streaming examples passed');

// Extra diagnostic for the example in Section 1. In an order with every
// prefix contiguous, the two children must be traversed as whole blocks.
function contiguous(n) {
  const words=[];
  for (let i=0;i<2**n;++i) if (allowed(i,n,2)) words.push(i);
  function ends(V,k) {
    if (V.length===1) return [[V[0],V[0]]];
    const bit=1<<k;
    const A=V.filter(x=>!(x&bit)), B=V.filter(x=>x&bit);
    if (!A.length || !B.length) return ends(V,k+1);
    const left=ends(A,k+1), right=ends(B,k+1), out=[];
    for (const [u,v] of left) for (const [x,y] of right)
      if ((v^x)===bit) out.push([u,y],[y,u]);
    return out;
  }
  return new Set(ends(words,0).map(p=>p.join(','))).size;
}
const pairs=[8,9,10].map(contiguous);
check(pairs.join(',')==='2,2,0');
console.log('prefix-contiguous endpoint counts',pairs.join(','));
