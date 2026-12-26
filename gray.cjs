// A streaming encoder. The proof checker does not import this file.
'use strict';
const fs = require('node:fs');
const files = new Map();
function loadRules(file) {
  if (files.has(file)) return files.get(file);
  const rules = new Map();
  const data = fs.readFileSync(__dirname+'/'+file,'utf8').trim();
  const digit = x => parseInt(x,32);
  for (const row of data.split(/\r?\n/)) {
    const [type,ends,...choices] = row.split(' ');
    if (!rules.has(type)) rules.set(type,new Map());
    const [a,b] = [...ends].map(digit);
    const seqs = choices.map(s=>s.match(/.../g).map(t=>[...t].map(digit)));
    const at = rules.get(type);
    at.set(a*32+b,seqs);
    if (a!==b) at.set(b*32+a,seqs.map(seq=>seq.slice().reverse().map(([p,u,v])=>[p,v,u])));
  }
  files.set(file,rules);
  return rules;
}

function plan(n,q) {
  if (!Number.isSafeInteger(n) || n<0 || n>50000000 || !Number.isSafeInteger(q) || q<2)
    throw RangeError('Use integer n from 0 to 50000000 and safe integer q >= 2');
  // Constraints with q>n all give the full cube.
  q = Math.min(q,Math.max(2,n+1));
  const rules = loadRules(q===2?'two.txt':'many.txt');
  const L=q+2;
  function sign(r,s) {
    function test(t) { return +(t>=0 && (t%L===0 || (s<0 && t%L===L-1))); }
    const val = (test(r)-test(r-(s>0?q*s:-s))) * (r%2?-1:1);
    return val===0?'0':val>0?'+':'-';
  }
  function step(s,bit) { return bit ? (s>0?1-q*s:s+1) : (s>0?s+1:1); }
  function type(r,s,h=3) {
    if (r===0) return 'E';
    if (!h) return sign(r,s);
    return '('+type(r-1,step(s,0),h-1)+(s===-1?'_':type(r-1,step(s,1),h-1))+')';
  }
  // Use precisely the existential bound checked for an initial type.
  const bound = q===2 ? 16 : 8;
  const first = [...rules.get(type(n,-Infinity)).keys()].find(
    pair => (pair>>5)<bound && (pair&31)<bound);
  if (first===undefined) throw Error('Missing short initial pair');
  const start = first>>5, finish = first&31;
  function choose({r,s,a,b}) {
    for (const seq of rules.get(type(r,s)).get(a*32+b)) {
      const children=[];
      for (const [p,u,v] of seq) {
        const bits=p.toString(2).slice(1);
        let t=s, m=r, prefix=0, mult=1;
        for (const ch of bits) {
          if (!m || (t===-1 && ch==='1')) { m=-1; break; }
          t=step(t,+ch); --m; prefix+=mult*(+ch); mult*=2;
        }
        if (m<0 || !rules.get(type(m,t))?.has(32*u+v)) break;
        children.push({r:m,s:t,a:u,b:v,from:prefix+mult*u,to:prefix+mult*v});
      }
      if (children.length!==seq.length) continue;
      // An alternative can have valid children yet omit a branch present
      // here. Check exhaustiveness in the actual first three levels.
      const chosen=new Set(seq.map(([p])=>p));
      function covers(m,t,i) {
        if (chosen.has(i)) return true;
        if (!m || i>=8) return false;
        return covers(m-1,step(t,0),2*i) && (t===-1 || covers(m-1,step(t,1),2*i+1));
      }
      if (covers(r,s,1)) return children;
    }
    throw Error('No route for this type');
  }
  function* flips() {
    const stack=[{r:n,s:-Infinity,a:start,b:finish}];
    while (stack.length) {
      const x=stack.pop();
      if (typeof x==='number') { yield x; continue; }
      if (x.r===0) continue;
      const parts=choose(x);
      for (let j=parts.length-1;j>=0;--j) {
        stack.push(parts[j]);
        if (j) {
          const diff=parts[j-1].to^parts[j].from;
          stack.push(n-x.r+31-Math.clz32(diff));
        }
      }
    }
  }
  return {start,finish,flips:flips()};
}
module.exports=plan;
if (require.main===module) {
  const n=Number(process.argv[2]), q=Number(process.argv[3]);
  const {start,flips}=plan(n,q);
  const word=Array.from({length:n},(_,i)=>i<5?(start>>i)&1:0);
  console.log(word.join(''));
  for (const i of flips) {
    word[i]^=1;
    console.log(process.argv[4]==='--flips'?i:word.join(''));
  }
}
