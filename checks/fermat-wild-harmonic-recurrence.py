"""Exact modular checks for wild harmonic signature and two-pair detector.
Ordinary actual base 2 native rows, plus artificially Teichmuller-lifted base
satisfying a == 2 mod p and a^(p-1) == 1 mod p^2 (NOT base-2 W examples).
Requires Python 3 and sympy for the finite prime list/factorizations.
"""
from sympy import primerange, factorint

def fq(u,p):
    v=pow(u % (p*p),p-1,p*p)
    assert v%p==1
    return ((v-1)//p)%p

def verify(r,p,a):
    p2=p*p
    eta_lift=pow(a,-2,p2); eta=eta_lift%p
    n=(p-1)//r
    assert pow(eta,r,p)==1 and eta!=1
    q=fq(a,p)
    # Direct finite log evaluated by grouping terms on residues mod r,
    # and also ungrouped for sufficiently small p to independently check.
    H=[0]*r
    for j in range(1,p):H[j%r]=(H[j%r]+pow(j,-1,p))%p
    direct=[0]*r
    W=[0]*r
    for z in range(1,r):
        x=pow(eta,z,p)
        W[z]=fq(1-pow(eta_lift,z,p2),p)
        direct[z]=sum(H[k]*pow(x,k,p) for k in range(r))%p
        assert direct[z]==(-(1-x)*W[z]+2*z*q*x)%p
        assert (W[r-z] if r-z<z else fq(1-pow(eta_lift,r-z,p2),p))%p==(W[z]+2*z*q+2*r*q*pow((x-1)%p,-1,p))%p
    assert (W[r-1]==W[1] and W[r-2]==W[2])==(q==0)
    # Check inverse DFT against direct harmonic progressions.
    for k in range(r):
        got=pow(r,-1,p)*sum(pow(eta,-k*z,p)*direct[z] for z in range(r))%p
        assert got==H[k]
        js=range(k if k else r,p,r)
        assert H[k]==sum(pow(j,-1,p) for j in js)%p
    return q==0

def verify_depth(r,p,a,h):
    mod=p**(h+1)
    assert (pow(a,r,mod)+1)%p**h==0
    assert (pow(a,r,mod)+1)%mod!=0
    x=pow(a,-2,mod)
    diffs=[]
    for z in (1,2):
        R=(1-pow(x,r-z,mod))*pow((1-pow(x,z,mod))%mod,-1,mod)%mod
        diffs.append((pow(R,p-1,mod)-1)%mod)
    assert all(v%p**h==0 for v in diffs) and any(v%mod!=0 for v in diffs)

if __name__=='__main__':
    ordinary=lifted=depthcases=0
    for r in primerange(5,62):
        for p in factorint((2**r+1)//3):
            # Finite logarithm summation is O(p); restrict modest actual factors.
            if p>100000:continue
            assert not verify(r,p,2), 'actual base 2 native Wieferich surprise'
            ordinary+=1
            verify_depth(r,p,2,1);depthcases+=1
            for h in range(2,6):
                base=pow(2,p**(h-1),p**h) # Teich lift modulo p^h
                if (pow(base,r,p**(h+1))+1)%p**(h+1)==0:base+=p**h
                verify_depth(r,p,base,h);depthcases+=1
            a=pow(2,p,p*p) # unique Teich lift of residue 2
            assert a%p==2 and verify(r,p,a)
            lifted+=1
    print(f'{ordinary} ordinary base-2 and {lifted} true zero-drift lifted-base native cases passed')
    print(f'{depthcases} exact paired depth checks (actual depth 1, lifted bases depths 2..5) passed')
