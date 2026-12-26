"""Recheck the two data files by the definitions in the article. Python >=3.10.
Run with normal assertions. No package code or libraries required.
"""
from functools import cache, lru_cache
from itertools import product, pairwise, chain
from pathlib import Path
import re
import sys

if not __debug__:
    raise RuntimeError("Assertions must be enabled")
HERE = Path(__file__).resolve().parent
DEFAULT = HERE


@cache
def strings(n):
    return tuple(map("".join, product("01", repeat=n)))


def threshold(s):
    # Least integer q for which the word passes Definition 1.
    return max((1, *(b // a + 1 for a, b in
                     ((len(z), len(o)) for z, o in re.findall('(0+)(1*)', s)))))


@cache
def residual(q, state, s):
    # B(i) is i, F(a) is -a, unlimited B is 0, missing is None.
    # Consume whole blocks by maximal regex matches, independently at each prefix.
    if state < 0:
        s = '0' * (-state) + s
    lead = len(s) - len(s.lstrip("1"))
    if state > 0 and lead >= state:
        return None
    if lead == len(s):
        return state - lead if state else 0
    for z, o in re.findall('(0+)(1*)', s[lead:]):
        budget = len(z)*q - len(o)
        if budget <= 0:
            return None
    return budget if o else -len(z)


def hit(q, t, both):
    return int(t >= 0 and (t % (q+2) == 0 or (both and (t+1) % (q+2) == 0)))


def bottom(q, m, st, loss=None):
    if st is None:
        return None
    if not m:
        return 'E'
    both = st >= 0
    if loss is None:
        loss = 0 if not st else hit(q, m - (st if both else -st*q), both)
    return (-1)**m * (hit(q, m, both) - loss)


def describe(q, n, st):
    return tuple(bottom(q, max(0,n-6), residual(q, st, p))
                 for p in strings(min(n,6)))


def universe(q):
    period = q+2
    exceptional = {tuple(hit(q, t-j*(q+1), j != 6) for j in range(7))
                   for t in range(-1, 7*period)}
    # The seven special indices are 63,31,...,0 in left-to-right order.
    sensitive = [(1 << (6-j))-1 for j in range(7)]
    for r in range(7+8*period):
        yield True, describe(q,r,0)
        for st in chain(range(1,7), range(-(6//q),0)):
            yield False, describe(q,r,st)
        wide = list(describe(q,r,7))
        zeros = list(describe(q,r,-7))
        if r > 6:
            for take in (0,1):
                wide[-1] = bottom(q,r-6,1,take)
                yield False, tuple(wide)
            for vec in exceptional:
                for j, pos in enumerate(sensitive):
                    zeros[pos] = bottom(q,r-6,-1 if j==6 else 1,vec[j])
                yield False, tuple(zeros)
        else:
            yield False, tuple(wide)
            yield False, tuple(zeros)


@lru_cache(maxsize=40000)
def label(row):
    # Recover a prefix's type by taking its interval of the last row.
    if all(x is None for x in row):
        return '_'
    if row == ('E',):
        return 'E'
    fields = ['_' if x is None else 'E' if x=='E' else '0+-'[x] for x in row]
    if len(row)>8:
        size = len(row)//8
        fields = []
        for pos in range(0,len(row),size):
            seg = row[pos:pos+size]
            if all(x is None for x in seg):
                fields.append('_')
            else:
                balance = sum((-1)**i.bit_count() * (0 if x is None else 1 if x=='E' else x)
                              for i,x in enumerate(seg))
                assert abs(balance)<=1
                fields.append('0+-'[balance])
    while len(fields)>1:
        fields = ['_' if a==b=='_' else '('+a+b+')'
                  for a,b in zip(fields[::2],fields[1::2])]
    return fields[0]


def table(path):
    data = {}
    for line in path.read_text('ascii').splitlines():
        name, ends, *witnesses = line.split()
        assert re.fullmatch('[0-9a-v]{2}', ends)
        a,b = [int(d,32) for d in ends]
        assert a<=b and (a,b) not in data.setdefault(name,{})
        routes = []
        for w in witnesses:
            assert re.fullmatch('([0-9a-v]{3})+',w)
            triples = []
            for i in range(0,len(w),3):
                idx,x,y = (int(ch,32) for ch in w[i:i+3])
                assert 2<=idx<16
                triples.append((bin(idx)[3:], x, y))
            routes.append(tuple(triples))
        assert len(set(routes))==len(routes)
        assert bool(routes)==(name!='E')
        data[name][a,b]=routes
    assert data['E']=={(0,0):[]}
    return data


@cache
def attach(p,x):
    return int(p[::-1],2) | (x<<len(p))


def passes(T,row,ends,route):
    used = set()
    for k,(p,x,y) in enumerate(route):
        width = len(row)>>len(p)
        start = int(p,2)*width
        if not width:
            return False
        segment = row[start:start+width]
        if (min(x,y),max(x,y)) not in T.get(label(segment),{}):
            return False
        slots = {start+j for j,v in enumerate(segment) if v is not None}
        if not slots or not used.isdisjoint(slots):
            return False
        used.update(slots)
        u = attach(p,x)
        if k==0:
            if u!=ends[0]:
                return False
        elif (prev ^ u).bit_count()!=1:
            return False
        prev = attach(p,y)
    return prev==ends[1] and len(used)==len(row)-row.count(None)


def audit(T,qs,bound):
    roots, cover = set(),set()
    for q in qs:
        for init,row in universe(q):
            cover.add(row)
            if init:
                roots.add(label(row))
    kinds = set(map(label, cover))
    for name in roots:
        assert any(b < bound for a,b in T[name])
    assert set(T)<=kinds
    seen = set()
    checks = 0
    for row in cover:
        t = label(row)
        if t=='E':
            continue
        for ab, options in T.get(t,{}).items():
            valid = [route for route in options if passes(T,row,ab,route)]
            assert valid, (row,t,ab)
            for route in valid:
                rev = [(p,y,x) for p,x,y in reversed(route)]
                assert passes(T,row,ab[::-1],rev)
            checks += 1
            seen.update((t,ab,route) for route in valid)
    pairs = sum(map(len,T.values()))
    routes = sum(len(v) for block in T.values() for v in block.values())
    assert routes==len(seen)
    counts = len(cover),len(kinds),len(roots),pairs,routes,checks
    print(qs, counts, flush=True)
    assert counts==((233,62,9,131,167,550) if bound==16 else (1855,146,26,307,806,5939))
    return cover


def prefix_ends(words):
    if len(words)==1:
        s, = words
        return {(s,s)}
    halves = [[w[1:] for w in words if w[0]==b] for b in '01']
    left,right = ([ (b+x,b+y) for x,y in prefix_ends(part) ] if part else []
                  for b,part in zip('01',halves))
    if not left or not right:
        return set(left+right)
    pairs = {(a,d) for a,b in left for c,d in right if b[1:]==c[1:]}
    return pairs | {(d,a) for a,d in pairs}


def check_prefix():
    sizes = [len(prefix_ends([s for s in strings(n) if threshold(s)<=2])) for n in (8,9,10)]
    print('ordered prefix endpoints',sizes)
    assert sizes==[2,2,0]


def stress(q,cover):
    # Check actual signed counts by elementary recursion, without residues.
    @cache
    def parity(r,t):
        if not r:
            return 1
        a = parity(r-1, t-1 if t<0 else -1)
        if t==1:
            return a
        return a-parity(r-1,-t*q-1 if t<0 else max(t-1,0))
    for r in range(83):
        for st in range(-12,17):
            val = parity(r,st)
            assert val==(bottom(q,r,st) if r else 1)
    parity.cache_clear()
    for r in chain(range(33),(6+8*(q+2),7+8*(q+2),1003,10**30+5)):
        for st in range(-10,12):
            assert describe(q,r,st) in cover, (q,r,st)
    residual.cache_clear()


def integer(s):
    return int(s or "0",2)


def order(T,q,n):
    # Produce actual words as binary integers, most significant bit first.
    # Expand the chosen route recursively. Reverse by iterating pieces backwards.
    row = describe(q,n,0)
    a,b = next(ab for ab in T[label(row)] if ab[1]<(16 if q==2 else 8))

    @cache
    def parts(r,st,x,y):
        v = describe(q,r,st)
        t = label(v)
        ends = min(x,y),max(x,y)
        route = next(c for c in T[t][ends] if passes(T,v,ends,c))
        if x>y:
            route = [(p,e,d) for p,d,e in reversed(route)]
        return tuple((integer(p)<<(r-len(p)),r-len(p),residual(q,st,p),d,e)
                     for p,d,e in route)

    @cache
    def block(r,st,x,y):
        if not r:
            assert x==y==0
            return (0,)
        out = tuple(head|w for head,k,z,i,j in parts(r,st,x,y)
                    for w in block(k,z,i,j))
        for end,code in ((out[0],x),(out[-1],y)):
            assert integer(format(end,'0%db'%r)[::-1])==code
        return out

    def stream(head,r,st,x,y):
        if r<=11:
            for v in block(r,st,x,y):
                yield head | v
        else:
            for p,k,z,i,j in parts(r,st,x,y):
                yield from stream(head|p,k,z,i,j)

    yield from stream(0,n,0,a,b)
    parts.cache_clear()
    block.cache_clear()


@cache
def starts_zero(n):
    # q=1. Diagonals of BKV, Theorem 3 (author manuscript, Lemmas 4 and 5).
    if n<=3:
        return ['0'*n]+(['001'] if n==3 else [])

    def diagonal(r):
        return [['0'*(r-j)+'1'*j+w for w in starts_zero(n-r)]
                for j in range(1,(r-1)//2+1)]

    def snake(rows,reverse_first):
        return [w for i,row in enumerate(rows)
                for w in (row[::-1] if i%2==reverse_first else row)]

    def group(r):
        if r==3:
            return diagonal(3)[0]
        lo,hi = diagonal(r-1),diagonal(r)
        if r==n-1:
            cross = [x+y for x,y in zip(diagonal(n)[1:],hi)]
            path = [piece[0] for piece in lo]+hi[-1]+snake(cross, r%4==1)[::-1]
            if r%4==1:
                path += diagonal(n)[0]
            return path
        if r%4==1:
            return snake(lo,0)+snake(hi,0)[::-1]
        if n-r in (0,2):
            return snake(lo,1)+[x[0] for x in reversed(hi)]
        core = [v[1:]+u for u,v in zip(lo,hi[1:])]
        return [x[0] for x in hi]+snake(core[::-1],1)+hi[0][1:]

    up = list(range(5,n+1,4))
    down = list(range(3,n+1,4))[::-1]
    center = (['0'*(n-1)+'1'] if n%4==0 else [])+['0'*n]
    return [w for r in up for w in group(r)]+center+[w for r in down for w in group(r)]


def unit(n):
    yield (1<<n)-1
    for m in range(1,n+1):
        z = starts_zero(m)
        assert z[0]==('0'+'001'*m)[:m] and z[-1]==('001'*m)[:m]
        for word in z:
            yield ((1<<n)-(1<<m)) | integer(word)


def examples(T):
    sample = '0000 0100 0101 0001 0011 0010 1010 1110 1111 1101 1001 1000 1100'
    example = [integer(w) for w in sample.split()]
    assert list(order(T,2,4))==example
    assert all((x^y).bit_count()==1 for x,y in pairwise(example))
    assert label(describe(2,4,0))=='(((00)(0_))((0+)(00)))'
    assert (('0',0,2),('1',2,1)) in T[label(describe(2,4,0))][0,3]
    assert {s for s in strings(4) if threshold(s)==1}==set(
        '0000 0001 0010 1000 1001 1100 1110 1111'.split())
    counts = [0,0]
    for s in strings(7):
        if all(3*len(z)>2*len(o) for z,o in re.findall('(0+)(1*)',s)):
            counts[s.count('1')%2]+=1
    print('q=3/2, n=7, even/odd',counts)
    assert counts==[37,39]


def full(two,many,N):
    total = cases = 0
    for n in range(N+1):
        limits = bytes(threshold(format(i,'0%db'%n) if n else '') for i in range(1<<n))
        for q in range(1,n+3):
            unseen = bytearray(limits.translate(bytes(int(k<=q) for k in range(256))))
            words = unit(n) if q==1 else order(two if q==2 else many,q,n)
            last = None
            for x in words:
                assert unseen[x] and (last is None or (x^last).bit_count()==1), (n,q,last,x)
                unseen[x] = 0
                last = x
                total += 1
            assert 1 not in unseen, (n,q,unseen.find(1))
            cases += 1
        print(n,cases,total,flush=True)
    residual.cache_clear()


if __name__=='__main__':
    directory = Path(sys.argv[1]) if len(sys.argv)>1 else DEFAULT
    two = table(directory/'two.txt')
    many = table(directory/'many.txt')
    small = audit(two,range(2,3),16)
    big = audit(many,range(3,15),8)
    check_prefix()
    examples(two)
    for q in (2,3,4,7,12,13,14,15,16,17,18,31,100,997,10**12+1):
        stress(q,small if q==2 else big)
    full(two,many,int(sys.argv[2]) if len(sys.argv)>2 else 16)
