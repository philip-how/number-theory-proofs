from math import gcd
from random import Random
from sympy import factorint, primitive_root, n_order

def mod(a, f):
    n=f.bit_length()-1
    while a.bit_length()>n:
        a ^= f << (a.bit_length()-1-n)
    return a

def pgcd(a,b):
    while b: a,b=b,mod(a,b)
    return a

EXPAND=tuple(sum(((x>>j)&1)<<(2*j) for j in range(8)) for x in range(256))
def sq(a,f):
    z=0
    for i,b in enumerate(a.to_bytes((a.bit_length()+7)//8,'little')):
        z |= EXPAND[b]<<(16*i)
    return mod(z,f)

def mul(a,b,f):
    z=0
    while b:
        l=b&-b; z ^= a<<(l.bit_length()-1); b ^= l
    return mod(z,f)
def power(a,n,f):
    z=1
    while n:
        if n&1: z=mul(z,a,f)
        a=sq(a,f); n>>=1
    return z

def irreducible(n):
    rng=Random(0xBADA55+n)
    checks={n//q for q in factorint(n)}
    tries=0
    while True:
        f=(1<<n)|rng.getrandbits(n)|1; tries+=1
        if f.bit_count()%2==0: continue
        z=2; ok=True
        for j in range(1,n+1):
            z=sq(z,f)
            if j in checks and pgcd(z^2,f)!=1:
                ok=False;break
        if ok and z==2:
            print('irreducible',n,'tries',tries,flush=True)
            return f

def trace_mask(f):
    n=f.bit_length()-1
    s=[n%2]
    for k in range(1,n):
        t=((f>>(n-k))&1)*(k%2)
        for i in range(1,k):
            t ^= ((f>>(n-i))&1)*s[k-i]
        s.append(t)
    return sum(v<<j for j,v in enumerate(s))

def berlekamp_massey(seq):
    C=B=1; L=0;m=-1;H=0
    for n,v in enumerate(seq):
        H=(H<<1)|v
        d=(C&H).bit_count()%2
        if d:
            T=C;C ^= B<<(n-m)
            if 2*L<=n:
                L=n+1-L; B=T;m=n
    return C,L

fields={}
def orbit_rank(p,a):
    M=p**a; f=int(n_order(2,M));g=(p-1)*p**(a-1)//f
    if f not in fields: fields[f]=irreducible(f)
    P=fields[f]
    mask=trace_mask(P)
    # Directly verify field trace on deterministic basis samples.
    for j in {0,1,min(2,f-1),f//2,f-1}:
        x=1<<j; z=x; tr=0
        for _ in range(f): tr ^= z;z=sq(z,P)
        assert tr==((mask>>j)&1)
    rng=Random(M)
    while True:
        z=power(rng.randrange(1,1<<f),((1<<f)-1)//M,P)
        if power(z,M//p,P)!=1: break
    assert power(z,M,P)==1
    seq=[];x=1
    for _ in range(2*f):
        seq.append((mask&x).bit_count()%2)
        x=mul(x,z,P)
    C,L=berlekamp_massey(seq);assert L==f
    H=sum(v<<j for j,v in enumerate(reversed(seq[-L:])))
    maskH=(1<<L)-1
    T=bytearray(seq)
    for _ in range(len(T),M):
        v=((C>>1)&H).bit_count()%2
        T.append(v);H=((H<<1)|v)&maskH
    assert len(T)>=M
    for j in {0,1,M-1,M//2,M//p}:
        assert T[j]==(mask&power(z,j,P)).bit_count()%2
    gen=int(primitive_root(M))
    k=1;F=0
    for i in range(g):
        F |= T[k]<<i;k=k*gen%M
    rank=g-(pgcd(F,(1<<g)|1).bit_length()-1)
    if a==1: expect=g
    else:
        fp=int(n_order(2,p**(a-1))); gp=(p-1)*p**(a-2)//fp
        expect=g-gp if f==fp else 0
    assert rank==expect,(p,a,f,g,rank,expect)
    print('PASS p,a,f,g,primitive trace rank',p,a,f,g,rank,flush=True)
    return g,rank

if __name__=='__main__':
    for p,a in [(3,1),(3,2),(5,1),(5,2),(7,1),(7,2),(11,1),(11,2),(1093,1),(1093,2)]:
        orbit_rank(p,a)
