"""Audit base-two exponents through 1500 using external Cunningham data as divisor hints, not primality labels."""
from concurrent.futures import ProcessPoolExecutor
from itertools import combinations
from math import gcd
import re
import sys
from flint import fmpz

def parse_main(path):
    from pathlib import Path
    raw=Path(path).read_text()
    tables=re.split(r"^\s*Table\s+(2-|2\+\(odd\)|2LM|2\+\(4k\))[^\n]*\n",raw,flags=re.M)
    data={}
    for header,tab in zip(tables[1::2],tables[2::2]):
        sign = -1 if header == "2-" else 1
        last=None
        for ln in tab.splitlines():
            if re.match(r"^\s*Table\b",ln):
                break
            a=re.match(r"^ {0,4}(\d{1,4})(?:[LM])?\s+(.*)$",ln)
            b=re.match(r"^ {0,6}[LM]\s+(.*)$",ln)
            if a:
                last=int(a[1]),sign
                data[last]=re.sub(r"^\([^)]*\)","",a[2].strip())
            elif last and b:
                data[last]+="."+re.sub(r"^\([^)]*\)","",b[1].strip())
            elif last and (ln.strip().startswith(".") or data[last].endswith("\\") or (not data[last].strip() and ln.strip()[:1].isdigit())):
                data[last]+=" "+ln.strip()
    return {k:re.sub(r"[\s\\]+","",s).strip(".") for k,s in data.items()}

def odd_prime_divisors(n):
    p=3
    while p*p<=n:
        if n%p==0:
            yield p
            while n%p==0:n//=p
        p+=2
    if n>1:yield n

def certificate_parts(layer,hint):
    # Invalid hints are ignored; return an exact multiplicative partition.
    chunks=[]
    for item in hint.split('.'):
        if not re.fullmatch(r'\d+\*?',item):continue
        a=int(item.rstrip('*'))
        if a>1 and layer%a==0:
            layer//=a
            chunks.append(a)
    if layer>1:chunks.append(layer)
    return chunks

def prove_layer(z, hint, key):
    n,s=key
    initial=[z]
    if s==1 and n%4==2:
        u=n//2
        minus=2**u-2**((u+1)//2)+1
        # The two Aurifeuilian factors have product 2^n+1 and gcd 1.
        g=gcd(z,minus)
        initial=[g,z//g]
    factors=[p for a in initial for p in certificate_parts(a,hint)]
    if not all(gcd(a,b)==1 for a,b in combinations(factors,2)):
        return None
    if not all(fmpz(a).is_prime() for a in factors):
        return None
    return factors

def main(path):
    from math import prod
    data=parse_main(path)
    maxn=1500
    oddpart=lambda n: n//(n&-n)
    odd_divisors={n:[d for d in range(1,n+1,2) if n%d==0]
                  for n in range(1,maxn+1,2)}
    def layer_keys(n, sign):
        u=oddpart(n)
        k=n//u
        ds=odd_divisors[u]
        if sign==1:
            return [(k*d,1) for d in ds]
        out=[(d,-1) for d in ds]
        t=1
        while t<k:
            out.extend((t*d,1) for d in ds)
            t*=2
        return out
    ds={n:[layer_keys(n,s) for s in (-1,1)] for n in range(1,maxn+1)}
    bad={}
    for n in ds:
        for p in sorted(set(odd_prime_divisors(oddpart(n)))|{1093,3511}):
            for sign in (-1,1):
                if (pow(2,n,p*p)+sign)%(p*p)==0:
                    bad[n]=(p,sign)
                    break
            if n in bad:
                break
    needed={key for n in ds if n not in bad for ls in ds[n] for key in ls}
    layers={}
    for n in ds:
        for sign,ks in zip((-1,1),ds[n]):
            if ks[-1]!=(n,sign):
                continue
            z=2**n+sign
            for key in ks[:-1]:
                z,r=divmod(z,layers[key])
                assert r==0
            layers[n,sign]=z
    keys=sorted(needed)
    jobs=[(layers[key],data.get(key,""),key) for key in keys]
    with ProcessPoolExecutor(max_workers=5) as pool:
        cert=dict(zip(keys,pool.map(prove_layer,*zip(*jobs))))
    good,unresolved=[],[]
    for n in ds:
        if n in bad:
            continue
        row=[]
        for s,ks in zip((-1,1),ds[n]):
            pieces=[cert[key] for key in ks]
            if any(z is None for z in pieces):
                break
            factors=[p for block in pieces for p in block]
            assert prod(factors)==2**n+s
            if len(factors)!=len(set(factors)):
                break
            row.append(factors)
        if len(row)==2:
            good.append(n)
        else:
            unresolved.append(n)
    print("proven",len(good),*good)
    print("excluded",len(bad),*(f"{n}:{p}:{sign}" for n,(p,sign) in bad.items()))
    print("unresolved",len(unresolved),*unresolved)

if __name__=='__main__':
    main(sys.argv[1])
