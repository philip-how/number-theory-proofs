"""Independent check of listed hits and an exhaustive initial prefix."""
import argparse
from pathlib import Path
from verify import factorial_mod, primes

def direct(p):
    r=(p-1)//2
    m=p*p
    f=factorial_mod(r,m)
    signsq=((-1 if r&1 else 1)*f*f)%m
    result=set()
    if factorial_mod(p-1,m)==m-1: result.add(('Wilson',p,p-1))
    if signsq==m-1: result.add(('normalized-0',p,f))
    if signsq==2*p-1: result.add(('normalized-2',p,f))
    if (f+1)%m==0: result.add(('midpoint +1',p,r))
    if (factorial_mod(r-1,m)+2)%m==0: result.add(('midpoint-back +2',p,r-1))
    return result

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('result');ap.add_argument('upper',type=int)
    ap.add_argument('--brute',type=int,default=5000)
    a=ap.parse_args()
    rows=[]
    for l in Path(a.result).read_text().splitlines():
        kind,p,v=l.rsplit(' ',2)
        p=int(p);v=int(v)
        assert 5<=p<=a.upper and p in primes(p)
        rows.append((kind,p,v))
    assert len(rows)==len(set(rows))
    for p in sorted({r[1] for r in rows}):
        assert direct(p)=={r for r in rows if r[1]==p}
    want=set()
    for p in primes(min(a.upper,a.brute)):
        if p>=5: want|=direct(p)
    assert want=={r for r in rows if r[1]<=a.brute}
    print(f'Validated all {len(rows)} reported canonical labels using direct factorials; prefix p <= {min(a.upper,a.brute)} verified exhaustively.')
