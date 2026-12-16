"""Exact reference for the remainder-tree factorial corridor algorithm."""
from math import gcd, isqrt

big = int

def primes_through(x):
    sieve = bytearray(b"\1") * (x+1)
    sieve[:2] = b"\0" * min(2, x+1)
    for i in range(2, isqrt(x)+1):
        if sieve[i]:
            sieve[i*i::i] = b"\0" * (1 + (x-i*i)//i)
    return [p for p in range(3, x+1) if sieve[p]]

def tree(values):
    levels=[list(map(big, values))]
    while len(levels[-1])>1:
        level=levels[-1]
        levels.append([level[i]*(level[i+1] if i+1<len(level) else 1)
                       for i in range(0,len(level),2)])
    return levels

def residues(value, moduli):
    if not moduli:
        return []
    ts=tree(moduli)
    rs=[value%ts[-1][0]]
    for level in reversed(ts[:-1]):
        rs=[rs[i//2]%q for i,q in enumerate(level)]
    return rs

def prefix_factorials(moduli):
    n=len(moduli)
    if not n:
        return []
    prod=tree(range(1,n+1))
    mod=tree(moduli)
    before=[1%mod[-1][0]]
    for depth in range(len(mod)-2,-1,-1):
        before=[(before[i//2]*(prod[depth][i-1] if i%2 else 1))%q
                for i,q in enumerate(mod[depth])]
    return [r*(i+1)%q for i,(r,q) in enumerate(zip(before,moduli))]

def corridor_hits(x, hmax, shifts):
    if x<3 or hmax<0 or hmax>x or not shifts or 0 in shifts:
        raise ValueError("require x>=3, 0<=hmax<=x and nonzero shifts")
    ps=primes_through(x)
    pt=tree(ps)
    meta=[]
    f=o=b=big(1)                           # h!, (2h-1)!!, 4**h
    for h in range(hmax+1):
        if h:
            f*=h
            o*=2*h-1
            b*=4
        for c in sorted(set(shifts)):
            meta.append((abs(c*f-(-1)**h),h,c,"endpoint",0))
            for s in (-1,1):
                meta.append((abs(c*c*b-s*o*o),h,c,"upper",s))
                if h:
                    meta.append((abs(c*c*o*o-s*b),h,c,"lower",s))
    candidates=set()
    def handle(idx,p):
        _,h,c,side,s=meta[idx]
        m=(p-1)//2
        if side=="endpoint":
            n=p-1-h
        else:
            if (-1)**(m+1)!=s:
                return
            n=m+(h if side=="upper" else -h)
        if 2<=n<p:
            candidates.add((n,p,c))
    idxs=[i for i,record in enumerate(meta) if record[0]]
    values=[meta[i][0] for i in idxs]
    root=pt[-1][0]
    tagged=[]
    for idx,v,r in zip(idxs,values,residues(root,values)):
        g=gcd(v,r)
        if g>1:
            tagged.append((idx,g))
    def route(depth,j,tagged):
        if not tagged:
            return
        if depth==0:
            for idx,_ in tagged:
                handle(idx,ps[j])
            return
        lev=pt[depth-1]
        left=2*j
        if left+1==len(lev):
            route(depth-1,left,tagged)
            return
        rr=residues(lev[left],[v for _,v in tagged])
        lft,rgt=[],[]
        for (idx,v),r in zip(tagged,rr):
            a=gcd(v,r)
            if a>1:
                lft.append((idx,a))
            if v//a>1:
                rgt.append((idx,v//a))
        route(depth-1,left,lft)
        route(depth-1,left+1,rgt)
    route(len(pt)-1,0,tagged)
    for idx,(v,*_) in enumerate(meta):
        if v==0:
            for p in ps:
                handle(idx,p)
    qs=[1]*x
    for n,p in {(n,p) for n,p,_ in candidates}:
        qs[n-1]*=p*p
    fs=prefix_factorials(qs)
    return sorted((n,p,c) for n,p,c in candidates if (fs[n-1]+c)%(p*p)==0)

def direct(x,hmax,shifts):
    out=[]
    for p in primes_through(x):
        f=1
        for n in range(2,p):
            f=f*n%(p*p)
            if min(p-1-n,abs(n-(p-1)//2))<=hmax:
                out.extend((n,p,c) for c in set(shifts) if (f+c)%(p*p)==0)
    return sorted(out)

if __name__=="__main__":
    import argparse
    pa=argparse.ArgumentParser(description=__doc__)
    pa.add_argument("x",type=int)
    pa.add_argument("h",type=int)
    pa.add_argument("c",type=int,nargs="+")
    pa.add_argument("--check",action="store_true")
    pa.add_argument("--flint",action="store_true",help="use python-flint big integers")
    a=pa.parse_args()
    if a.flint:
        from flint import fmpz
        big=fmpz
        gcd=lambda a,b: fmpz(a).gcd(b)
    hits=corridor_hits(a.x,a.h,a.c)
    if a.check:
        assert hits==direct(a.x,a.h,a.c)
    print("n,p,c")
    for row in hits:
        print(*row,sep=",")
