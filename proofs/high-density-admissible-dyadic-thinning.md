# A nearly optimal admissible thinning for joint dyadic and factorial translates

*AI-assisted proof note. The exponent density bounds are unconditional. The final prime-parameter consequence uses the inputs of the companion squarefree-window theorem. The shift varies with the window.*

There is a computable set \(E\) of positive exponents with natural density greater than **0.7850** such that
\[
 \{2^n-1,2^n+1:n\in E\}\ \cup\
 \{j!-1,j!+1:j\ge5\}                                             \tag{1}
\]
misses a unit modulo \(p^2\) for every odd prime \(p\). Conversely every \(E'\) with that property has upper density at most
\[
             \frac{78\,016\,086}{99\,279\,180}
                 =0.7858252455\ldots .
\]
Thus the optimal density is pinned down to within 0.083 percentage points. The restriction to units is appropriate if the translating parameter is \(2q\) with \(q\) prime. The value at 2 poses no obstruction, since every offset in (1) is odd.

## Local construction and natural density

For each odd \(p\), choose a unit \(t_p\bmod p^2\) absent from all factorial offsets. Delete the exponent classes for which \(2^n\pm1\equiv t_p\bmod p^2\). There are at most two such classes modulo \(D_p=\operatorname{ord}_{p^2}(2)\). At most \(4p-2\) classes are forbidden by the factorial offsets, because \(j!\equiv0\bmod p^2\) for \(j\ge2p\).

At \(p=3,5,11,13,19,29\) prescribe the residues \(7,11,23,7,9,59\) respectively. These achieve the stated upper bound when no other primes are imposed. In particular, the restrictions at 3 and 5 are \(n\equiv3\bmod6\) and \(n\equiv9\bmod20\). For the remaining \(7\le p\le601\), minimize the extra density loss outside those two restrictions. Exact enumeration bounds the summed loss by \(0.000748458414\). The certificate below counts all primes between 7 and 601 and then subtracts the individually optimal losses at the four already prescribed primes \(11,13,19,29\).

For \(p>601\), if \(2\) is not primitive modulo \(p\), there need be no deletion. When the index is at least 3, at least \((p-1)/3\) nonzero tame residues miss all \(2^n\pm1\bmod p\). When the index is 2, at least \((p-5)/4\) residues \(t\) have both \(t-1,t+1\) quadratic nonresidues, by \(\sum_t\chi(t^2-1)=-1\); none is zero. In both cases the available lifts outnumber the factorial exclusions. If \(2\) is primitive modulo \(p\) but \(p\) is Wieferich to base 2, the orbit modulo \(p^2\) has just \(p-1\) elements and direct counting again gives a residue with no deletion.

In the remaining case \(D_p=p(p-1)\). If \(p\equiv1\bmod3\), require both \(t-1,t+1\) to belong modulo \(p\) to the coset of sixth powers represented by \(2^3\). Then all its deletions are already in \(n\equiv3\bmod6\). The elementary Jacobi sum estimate gives at least \((p-53-20\sqrt p)/36\) **nonzero** choices. Indeed expand the two coset indicators using an order-six character, with every character (even the zeroth power) extended by zero at zero. The trivial pair sums to \(p-2\), the ten terms with one trivial character and the five nontrivial pairs of inverse characters each have modulus at most 1, and the remaining twenty have modulus \(\sqrt p\). Finally subtract at most one choice \(t=0\). The Jacobi sum modulus follows from the two standard Gauss-sum identities for multiplicative characters of a prime field. For \(p\ge1009\) there are at least five choices, so their \(p\) lifts outnumber the factorial exclusions. The same fact for \(601<p<1009\) is checked by enumerating that coset; the minimum among primitive-base primes in this range is 14.

If \(p\equiv2\bmod3\), choose both \(t-1,t+1\) quadratic nonresidues modulo \(p\), and also exclude every lift that is a factorial offset or is \(2^n\pm1\bmod p^2\) for \(1\le n\le\lfloor p^2/100\rfloor\). At least \(p(p-5)/4-(4p-2)-2\lfloor p^2/100\rfloor>p^2/5\) units remain. Every new deletion is odd. Since \(\gcd(D_p,6)=2\), one third of any odd class modulo \(D_p\) is already in \(n\equiv3\bmod6\). The net additional loss is at most \(4/[3p(p-1)]\) per such prime. The certificate sums this only over primitive-base primes up to \(100000\), upper-bounding it by \(0.000060003408\). Above \(100000\), summing over all integers instead of primes costs at most \(4/(3\cdot100000)\). Combined with the certified six-prime count this gives \(d(E)>0.7850034503\).

The countable sieve really has a natural density. Apart from the restrictions already implied by \(p=3\), only primes \(p\le10\sqrt L\) can delete any exponent in \([1,L]\). For a fixed cutoff \(B>601\), the tail removes at most \(2L\sum_{p>B}1/[p(p-1)]+O(\sqrt L)\), using the initial-range exclusions. This tends to zero relatively after taking \(L\to\infty\) and then \(B\to\infty\). The least suitable \(t_p\) (and least minimizer at a finite prime not prescribed) makes \(E\) computable.

## Exact upper bound and certificate

Any unit-admissible \(E'\) must survive some choice of the six local masks above. For their periods \(D_i\), let \(K\) be the lcm of all pairwise gcds. Here \(K=60\). Put \(g_i=\gcd(D_i,K)\), \(v_i=D_i/g_i\). Given \(n\equiv r\bmod K\), the remaining moduli are the pairwise coprime \(v_i\). If \(b_i(r)\) is the number of bad classes modulo \(D_i\) congruent to \(r\bmod g_i\), the survivor count at that \(r\), in a full period, is \(\prod_i(v_i-b_i(r))\). Thus for each prime the choices can be collapsed to their lists of bad residues modulo \(g_i\), **with multiplicities**. Exhausting these finite lists gives the exact upper bound. The chosen masks achieve it.

```python
from math import gcd, lcm
from itertools import product
from fractions import Fraction

def data(p):
    m = p*p
    F = set()
    w = 1
    for n in range(1,max(5,2*p)+1):
        w = w*n % m
        if n>=5: F.update(((w-1)%m,(w+1)%m))
    plus, minus, w, D = {}, {}, 1, 0
    while True:
        w,D=2*w%m,D+1
        plus[(w+1)%m],minus[(w-1)%m]=D,D
        if w==1: break
    return D, {t:tuple(j%D for j in (plus.get(t),minus.get(t))
                       if j is not None)
               for t in range(1,m) if t%p and t not in F}

def ceildiv(a,b): return (a+b-1)//b

def ac(p):
    D,opts=data(p)
    L=60//gcd(D,60)
    def w(r):
        return sum((r+D*k)%6!=3 and (r+D*k)%20!=9 for k in range(L))
    weights=[w(r) for r in range(D)]
    num=min(sum(weights[r] for r in rr) for rr in opts.values())
    return num,D*L

def prim(p):
    m=p-1
    l=2
    while l*l<=m:
        if m%l==0:
            if pow(2,(p-1)//l,p)==1: return False
            while m%l==0: m//=l
        l+=1
    return m==1 or pow(2,(p-1)//m,p)!=1

B=100000
bits=bytearray(B+1)
primes=[]
for p in range(2,B+1):
    if not bits[p]:
        primes.append(p)
        if p*p<=B:
            bits[p*p:B+1:p]=bytes([1])*((B-p*p)//p+1)
small=sum(ceildiv(10**9*a,b) for a,b in (ac(p) for p in primes if 7<=p<=601))
assert small==15225663
tail=sum(ceildiv(4*10**12,3*p*(p-1)) for p in primes
         if p>601 and p%3==2 and prim(p))
assert tail==60003408
for p in primes:
    if 601<p<1009 and p%3==1 and prim(p):
        C={pow(2,6*j+3,p) for j in range((p-1)//6)}
        assert sum(t-1 in C and (t+1)%p in C for t in range(1,p))>=5

dats=[data(p) for p in (3,5,11,13,19,29)]
D=[d for d,_ in dats]
K=lcm(*(gcd(d,e) for i,d in enumerate(D) for e in D[i+1:]))
G=[gcd(d,K) for d in D]
V=[d//g for d,g in zip(D,G)]
S=[{tuple(sorted(i%g for i in rr)) for rr in opts.values()}
   for g,(_,opts) in zip(G,dats)]
coeff=[[[v-q.count(r%g) for r in range(K)] for q in ss]
       for v,g,ss in zip(V,G,S)]
def score(s,i=0):
    if i==len(coeff): return sum(s)
    return max(score([a*b for a,b in zip(s,cs)],i+1) for cs in coeff[i])
from math import prod
M=K*prod(V)
top=score([1]*K)
assert (top,M)==(78016086,99279180)
ts=[7,11,23,7,9,59]
assert sum(prod(v-sum(j%g==r%g for j in opts[t])
                for v,g,(_,opts),t in zip(V,G,dats,ts))
           for r in range(K))==top
remaining=Fraction(small,10**9)-sum(Fraction(*ac(p)) for p in (11,13,19,29))
assert Fraction(top,M)-remaining-Fraction(tail,10**12)-Fraction(4,3*B)>Fraction(7850,10000)
```

## Distribution on short exponent intervals

A selection with the same two density bounds can be made to satisfy
\[
 \#(E\cap(L,L+H])=(d(E)+o(1))H
 \quad\hbox{uniformly in integers }\log L\le H\le2\log L .
\]
For the large \(p\equiv2\bmod3\) primitive ordinary primes choose independently and uniformly among the allowed units stipulated above; no other choice needs to be random. Truncate at \(P=\frac1{10}\log H\). The full period below \(P\) divides \(\prod_{p\le P}p(p-1)\le H^{1/3}\) for large \(H\), so its density count on the interval is asymptotic uniformly. Primes between \(P\) and \(2\sqrt H\) remove at most \(O(H/P+\sqrt H)=o(H)\) additional exponents deterministically, discarding operations already implied by the \(p=3\) restriction.

Each remaining nonredundant prime can remove at most two exponents in an interval of length \(H\). For such a prime the probability of removing anyone is at most \(10H/p^2\), because at least \(p^2/5\) choices remain and each exponent supplies at most two bad choices. These indicators are independent, with total mean \(O(\sqrt H)\). For large \(H\), the usual exponential moment bound gives probability \(\exp(-\Omega(H\sqrt{\log H}))\) that at least \(H/\sqrt{\log H}\) of them fire. The sum over all integer \(L\) and all \(H\) in the displayed range converges. Borel–Cantelli and existence of the natural density show the claimed uniform result for almost every selection. This short-interval statement is existential; computability asserted above concerns the deterministic choice and the natural density.

## Actual finite windows

Apply the [prime-parameter squarefree-window theorem](squarefree-translation-windows-at-primes.md) with slope \(A=2\) to offsets (1) up to \(X^{5+\eta/2}\). For each parameter interval \(X\le T\le X^{2-\delta}\), \(T<q\le T+X\), there are \(X^{1-o(1)}\) prime parameters for which every retained value is squarefree. This covers more than \(78.50\%\) of the available dyadic exponents in the limit, with both signs at those exponents and both signs on the full factorial window starting at 5. It does not give one \(q\) that works for the whole infinite set.