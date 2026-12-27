# Balanced signed-four shifts: first binary mismatch, finite defect constraints and exact factored sector
*AI-assisted proof note, 27 December 2026. The finite certificate was also run independently in Python.* Actual modular contacts, not fixed-shift squarefree-infinitude or unrestricted eventual-good exclusion.

## 1. Setup and unconditional first mismatch theorem
Let c=σ 2^v(2^u+2^{v1}−2^r−2^w) be a nonzero integer, σ=±1, with v,u,v1,r,w arbitrary integers and the scaling giving integrality. For clarity v1 is the second positive exponent, not the scale v. Any odd p at which −c belongs to the native lifted subgroup of 2, i.e. modulo p^h where h=v_p(2^(p−1)−1), gives recurrent exact contact at every exponent-depth ≥h by LTE. In particular it contradicts eventual squarefreeness of 2^n+c. An ordinary p has h=1.

Let t be the first binary mismatch: the positive exponent multiset {u,v1} equals the negative multiset {r,w} modulo 2^t but not modulo 2^(t+1). It exists because equality of these multisets modulo every power of 2 would imply exact equality of finite integer multisets and c=0. Relabel r,w to align u≡r and v1≡w (mod 2^t). Let the two flip flags be whether (u−r)/2^t and (v1−w)/2^t are odd. At least one flag is one.

Choose any p|2^(2^t)+1, whose exact order is d=2^(t+1) and native depth h=v_p(2^(2^t)+1). LTE yields 2^(2^t)≡−1 mod p^h. If exactly one pair flips, the normalized signed difference is a single signed power 2^(u+1) or 2^(v1+1) modulo p^h, giving actual native contact. If both flip and u≡v1 mod 2^t, either u,v1 are also congruent mod 2^(t+1), giving signed 4·2^u, or they occupy opposite lifts of the same class, in which case the negative exponents occupy the same multiset mod 2^(t+1), contrary to first mismatch. Thus in an eventual-good balanced representation both pairs must flip, and u,v1 must be distinct modulo 2^t. In particular
  v_2(u−r)=v_2(v1−w)=t > v_2(u−v1),   and 2^(t+1)|(u+v1−r−w).
This is unconditional at every grade, with no ordinary-prime proviso.

## 2. Explicit finite residue certificate for arbitrary balanced shifts
Normalize one negative exponent to zero:
  c=σ 2^v(−1−2^w+2^a+2^b),  Δ=a+b−w.
All signed integer exponents allowed. At ordinary primitive-root primes 3 and 5 failure forces a,b to give the same residue sum as 1+2^w. The mod3 and mod5 tests together imply, after swapping a,b, a≡0 mod4 and b≡w mod4. Indeed modulo3 the parities of the plus exponents match those of 0,w (the three possible signed sums 2,0,−2 are distinct mod3). Modulo5 the four powers of 2 are 1,2,4,3. Directly listing equal pair sums with the required parity pattern shows the only admissible multiset equals {1,2^w}. This yields the stated canonical orientation.

Use L=5800 initially. At p=1451, ordinary primitive, fixing a,w fixes 2^b=1+2^w−2^a modulo p (target must be nonzero), so b is a discrete log mod 1450, with at most four lifts modulo5800. Filter all valid ordered tuples with a divisible4, b≡w mod4 through primes 101,59,11,401,17,41. Raw counts (before canonical deduplication) are
  [8410016,117248,30592,29664,11181,9907,9907].
When b≡0 mod4, also sort a≤b (both choices are valid). This leaves 7966 canonical tuples.
Filter 233,251,1103,2089,5801,6961,9281,17401,59393,266801 for either sign separately, yielding
  [7954,7954,7954,7954,7822,7476,7270,7270,7270,7270].
Lift to modulus17400; 196281 canonical tuples. The tests 7,13,1741 give counts [116314,27490,21720] for σ=+, [116315,27490,21720] for σ=−. Lift to34800; 173758 tuples. Tests 97,673,929,1601 give [69640,69640,52386,48170] for both signs.
Apply ten additional ordinary even-rank primes, each order dividing34800, with effective survivor counts:
  [257,16,47498], [4801,1200,44852], [5569,464,44222], [8353,464,43748],
  [13921,3480,42688], [23201,11600,38804], [55201,1200,38704],
  [75169,1392,38580], [501121,6960,38518], [3085601,11600,38510].
Remaining 38510 canonical rows for both signs. Of these 34800 are formal pair cancellations (a≡0,b≡w or b≡0,a≡w); 3214 additional rows satisfy Δ≡0 mod34800; the last 496 satisfy Δ≡17400 mod34800 and one of a,b equals8700 or26100 modulo34800. In particular **17400 divides Δ** for every hypothetical eventual-good balanced shift, with no exponent size restriction. Hence every balanced nonzero shift with 0<|Δ|<17400 is excluded.

This certificate also shows all balanced nonzero shifts with exponent span <8700 are excluded, by the exact factored sector below: since |Δ|≤2 span <17400, Δ=0, and the exact factored exponents are tiny relative to the proved factorized cutoff. Neither this nor the general divisibility restriction closes balanced arbitrary exponents.

## 3. Exact factored sector and enormous finite exponent bound
When Δ=0 exactly, the normalized signed four terms are −(1−2^a)(1−2^b), with a,b≠0. Equal v2(a)=v2(b)=s gives direct native contact at any primitive p|F_s: both 2^a and 2^b equal −1 modulo p^h, giving product4. No size restriction.

For unequal valuations (or arbitrary), every ordinary primitive-root prime p for base2 requires p|c, hence (p−1)|a or (p−1)|b. Thus for any bank P of ordinary primitive-root primes,
  lcm_{p in P}(p−1) | lcm(|a|,|b|) | |ab|.
The explicit exact bank of all such primes p≤100000 has 3603 primes. Its rank lcm has 4749 decimal digits, begins 5750068013047376130560316773535262292581, ends 8694836548632655233162083320753311187500. The checker below derives this with elementary sieve, exact prime factorization of p−1, exact modular powering for primitive order, and mod p² for ordinary status. In particular every 0<|a|,|b|≤10^2374 is excluded, or more generally every |ab|≤10^4748. This is an enormous finite bound on exponent size, not a bound on c itself or an all-size claim.

For any fixed nonzero a the more precise condition
  lcm_{p∈P,, (p−1)∤a}(p−1) | b
also holds, and symmetrically. This can be much stronger for an unbalanced exact factor representation.

## 4. Genuine algebraic hard sector for unequal valuations
For nonzero a,b with v2(a)≠v2(b), there is no root of unity ζ and integer k with
  (1−ζ^a)(1−ζ^b)=2^k η≠0
for a root of unity η. This is a limitation of pure power-of-two cyclotomic norm packets, not an assertion about accidental evaluation membership modulo actual p.

Set X=ζ^a,Y=ζ^b. Both differ from1; LHS algebraic integral forces k≥0. Norm formula Φ_m(1) shows that neither X nor Y can have odd prime-power order, since each factor is algebraically integral and the product has support only above2. For a factor of 2-power order 2^e its normalized valuation at every prime above2 is 1/2^(e−1); for a non-prime-power order its norm is 1, hence valuation0. If both orders are 2-powers, their valuations sum to the integer k only when e1=e2=1 or e1=e2=2, so their 2-primary orders agree and are nontrivial. If exactly one is a 2-power, integrality forces e=1 and k=1; the other factor is a root of unity, so |1−ξ|=1 and ξ has order6. Again equal nontrivial 2-primary orders.

Remaining both factors are units, k=0. Use the weight-five vanishing sum classification (minimal pentagon or cancelling pair plus equilateral triangle, repetitions allowed): 1,−X,−Y,XY,−η sum to zero. (See [Christie–Dykema–Klep, Lemma 3.1 and Theorem 3.2](https://arxiv.org/pdf/2008.11268).) The pentagon has a constant 2-primary component, including 1, so −X and −Y have component1, giving X,Y both component−1. For a cancelling pair among the first four roots, pairing 1 with −X or −Y or pairing −X/−Y with XY implies X=1 or Y=1, excluded. Pair 1 with XY gives XY=−1, and remaining triangle forces X/Y odd order; the two 2-primary components agree and have square−1. Pair −X with −Y gives X/Y=−1, and remaining triangle forces XY odd order; each component again has square−1. Finally if the cancelling pair includes −η, the other three original terms form a triangle, hence have the same 2-primary component. If the triple contains1, its components all equal1 and in each choice X,Y have component−1; if triple is −X,−Y,XY then −U=−V=UV for their components U,V, giving U=V=−1. Thus in all cases X and Y have equal nontrivial 2-primary orders. Writing m=ord ζ implies v2(a)=v2(b)<v2(m), contradiction.

## 5. Complete portable checker (integer arithmetic)
Native JavaScript loops and exact BigInt checks produced all counts below; the portable Python checker independently reproduces them. It may take modest time for the initial few million tuples.
```python
from math import isqrt, gcd, lcm
from itertools import product
orders = {3:2,5:4,11:10,17:8,41:20,59:58,101:100,401:200,1451:1450,
          233:29,251:50,1103:29,2089:29,5801:2900,6961:1160,
          9281:1160,17401:580,59393:232,266801:2900,
          7:3,13:12,1741:1740,97:48,673:48,929:464,1601:400,
          257:16,4801:1200,5569:464,8353:464,13921:3480,
          23201:11600,55201:1200,75169:1392,501121:6960,3085601:11600}
def factors(n):
    ans=[]
    q=2
    while q*q<=n:
        if n%q==0:
            ans.append(q)
            while n%q==0:n//=q
        q+=1
    if n>1:ans.append(n)
    return ans
V={};H={}
for p,d in orders.items():
    assert all(p%q for q in range(2,isqrt(p)+1))
    assert (p-1)%d==0 and pow(2,d,p)==1
    assert all(pow(2,d//q,p)!=1 for q in factors(d))
    assert pow(2,p-1,p*p)!=1
    V[p]=[pow(2,i,p) for i in range(d)]
    H[p]=set(V[p])
# Also verify the parity/orientation reduction in all 4^3 possibilities.
for a,b,w in product(range(4),repeat=3):
    if all((pow(2,a,p)+pow(2,b,p)-pow(2,w,p)-1)%p==0 for p in (3,5)):
        assert (a==0 and b==w) or (b==0 and a==w)
assert orders[1451]==1450
def contact(r,p,sigma):
    a,b,w=r;d=orders[p];v=V[p]
    return (sigma*(1+v[w%d]-v[a%d]-v[b%d]))%p in H[p]
def canonical(r):
    a,b,w=r
    assert a%4==0 and b%4==w%4
    if b%4==0 and b<a:a,b=b,a
    return (a,b,w)
L=5800; logs={x:i for i,x in enumerate(V[1451])}
stages=[101,59,11,401,17,41]; counts=[0]*7; S=set()
assert all(orders[p]%2==0 for p in stages)
for a in range(0,L,4):
    for w in range(L):
        target=(1+V[1451][w%1450]-V[1451][a%1450])%1451
        if target not in logs:continue
        for b in range(logs[target],L,1450):
            if b%4!=w%4:continue
            row=(a,b,w);counts[0]+=1
            for j,p in enumerate(stages,1):
                if contact(row,p,1):break
                counts[j]+=1
            else:S.add(canonical(row))
assert counts==[8410016,117248,30592,29664,11181,9907,9907]
assert len(S)==7966
def lift(rows,L,k):
    return {canonical((a+i*L,b+j*L,w+h*L))
            for a,b,w in rows for i,j,h in product(range(k),repeat=3)}
def test(rows,bank,sigma):
    counts=[]
    for p in bank:
        rows={r for r in rows if not contact(r,p,sigma)}
        counts.append(len(rows))
    return rows,counts
bank1=[233,251,1103,2089,5801,6961,9281,17401,59393,266801]
bank2=[7,13,1741]
bank3=[97,673,929,1601]
bank4=[257,4801,5569,8353,13921,23201,55201,75169,501121,3085601]
assert all(5800%orders[p]==0 for p in stages+bank1+[3,5,1451])
assert all(17400%orders[p]==0 for p in bank2)
assert all(34800%orders[p]==0 for p in bank3+bank4)
for sigma in (1,-1):
    T,N=test(S,bank1,sigma)
    assert N==[7954,7954,7954,7954,7822,7476,7270,7270,7270,7270]
    T=lift(T,5800,3);assert len(T)==196281
    T,N=test(T,bank2,sigma)
    assert N==([116314,27490,21720] if sigma==1 else [116315,27490,21720])
    T=lift(T,17400,2);assert len(T)==173758
    T,N=test(T,bank3,sigma)
    assert N==[69640,69640,52386,48170]
    T,N=test(T,bank4,sigma)
    assert N==[47498,44852,44222,43748,42688,38804,38704,38580,38518,38510]
    assert sum((a==0 and b==w) or (b==0 and a==w) for a,b,w in T)==34800
    nonfactor=[r for r in T if (r[0]+r[1]-r[2])%34800]
    assert len(nonfactor)==496
    assert all((a+b-w)%34800==17400 and (a in [8700,26100] or b in [8700,26100]) for a,b,w in nonfactor)
# Factorized ordinary primitive-root prime inventory.
N=100000
sieve=bytearray(N+1)
for p in range(2,isqrt(N)+1):
    if not sieve[p]:
        sieve[p*p:N+1:p]=bytes([1])*(((N-p*p)//p)+1)
L=1;count=0
for p in range(3,N+1,2):
    if sieve[p]:continue
    if any(pow(2,(p-1)//q,p)==1 for q in factors(p-1)):continue
    if pow(2,p-1,p*p)==1:continue
    count+=1
    L=lcm(L,p-1)
assert count==3603
# Python 3.11's default int-to-str digit cap is 4300; compare integers directly.
assert 5750068013047376130560316773535262292581*10**4709 <= L < (5750068013047376130560316773535262292581+1)*10**4709
assert L%10**40==8694836548632655233162083320753311187500
assert L>10**4748
print("Verified balanced residue and primitive-root bank restrictions.")
```

Residual nonfactor congruence family not empty and no closure. The higher-grade primitive p tests at doubled modulus69600 reduce 496 nonfactor rows' 3968 lifts to484 (bank 193,9601,23041,55681,57601,65537,139201,414721), but do not eliminate, so omitted.

## 6. Mixed-factor balanced sector: unconditional all-grade contact and one-sided huge bound
Consider c=σ2^v(1−2^r)(1+2^s), with r≠0 and arbitrary signed integers r,s giving nonzero integral c. Interpret v2(0)=∞ for s=0. If v2(r)<v2(s), any native primitive p|F_{v2(r)} gives 2^r=−1, 2^s=1 modulo p^h, product4. If v2(r)=v2(s)=t, use p|F_{t+1}. Then X=2^r,Y=2^s both have exact order4 modulo p^h, Y=X or −X (since r/2^t and s/2^t odd and X^2=−1). Consequently (1−X)(1+Y) equals either 2 or (1−X)^2=−2X, a signed power2. Thus v2(r)≤v2(s) is unconditionally excluded at every size, both signs. This covers the balanced exact linear relation w=a−b (and swap) by taking r=b,s=a−b, up to sign and scaling. The residual v2(r)>v2(s) is cyclotomic-power hard: the proof of §4 in fact gives the necessary condition that the two arguments of (1−X)(1−Y) have equal nontrivial 2-primary orders. Apply it here with arguments X=ζ^r, −Y=−ζ^s. If v2(r)>v2(s), the 2-primary order of X is strictly smaller than that of Y when Y is nontrivial, and if the latter is ≥4, multiplying by −1 preserves it. If the order of Y is 2, that of −Y is trivial. If Y has trivial 2-primary order, X does too. Thus equal nontrivial 2-primary orders are impossible.

At every ordinary primitive-root p, p|c requires either d=(p−1)|r or s≡d/2 mod d. So LCM of all bank ranks divides lcm(|r|,|2s|) when s≠0. More strongly for base2 primitive p, quadratic reciprocity gives p≡3 or5 mod8, hence v2(d) is either1 or2. The second branch requires v2(s)=v2(d)−1, so at least one rank category always divides r alone. For the verified p≤100000 bank from §5, the category v2(d)=1 has 1800 primes and rank lcm L1 of 3162 digits; category v2(d)=2 has 1803 primes and rank lcm L2 of 2619 digits. If s odd then L2|r; if v2(s)=1 then L1|r; if v2(s)≥2 (or s=0) then full L|r. In all cases this requires |r|>10^2618 independently of how large |s| is. This is stronger than a symmetric finite exponent cutoff. It remains finite and does not close unequal valuation arbitrary r.
For reproducibility, in the final primitive bank loop in §5 initialize L1=L2=1, n1=n2=0 before the loop, then after the count increment set
```python
    if (p-1)%4:
        n1+=1;L1=lcm(L1,p-1)
    else:
        assert (p-1)%8==4
        n2+=1;L2=lcm(L2,p-1)
```
and check after the loop:
```python
assert (n1,n2)==(1800,1803)
assert 125283553900005369345854789134*10**3132 <= L1 < (125283553900005369345854789134+1)*10**3132
assert 262116533812868906280634729075*10**2589 <= L2 < (262116533812868906280634729075+1)*10**2589
assert L1%10**30==698323170917723935827883498750
assert L2%10**30==78344572539101551966595062500
```
All category counts and LCMs checked exact native BigInt.

## 7. Arbitrary products: complete cyclotomic binary folding and native contact consequence
Let c=σ2^v∏_{i=1}^K(1−ε_i2^{r_i}) be a fixed nonzero integer, ε_i∈{±1}, σ∈{±1}, signed integer exponents and scaling as usual. Fix t≥0 and d=2^(t+1), ζ a primitive complex d-th root. Convert each plus factor to 1−ζ^e by adding d/2 to r_i when ε_i=−1, keeping e modulo d. If any e=0, the evaluation at ζ is zero; likewise c≡0 mod every p|F_t, so that grade supplies no contact. Otherwise consider the following finite binary folding procedure. Its input is only the residues of actual exponents modulo d.
* Identify e and −e: 1−ζ^(−e)=−ζ^(−e)(1−ζ^e), so they differ by a root-of-unity multiplier.
* At the highest order 2^j≥8 still present, view the primitive exponents relative to a primitive root ξ of that order, as inverse pairs u∈(Z/2^j Z)×/{±1}. Partition inverse pairs into their antipodal siblings u and u+2^(j−1). If the two multiplicities for every sibling pair agree, fold paired factors using (1−ξ^u)(1+ξ^u)=1−ξ^(2u), adding the resulting factors at order 2^(j−1). If any disagree, the procedure fails.
* At order4, there is one inverse class, and any two such factors fold to 2 times a root of unity since (1−i)^2=−2i. Require even multiplicity. All order2 factors are 2.

If every fold succeeds, the product equals 2^k times a root of unity with integer k≥0. More importantly every identity here evaluates exactly modulo p^h for **every actual prime p|F_t**, with ζ replaced by 2, h=v_p(F_t). Inverse and sign multipliers lie in <2 mod p^h>, and 2 is a generator of that subgroup by definition. Therefore c gives recurring native contacts at arbitrary depths and excludes eventual squarefreeness. This actual theorem works at arbitrary product length, exponent height and Fermat grade, with no ordinariness proviso.

The folding test is also **necessary for the algebraic cyclotomic identity** that the product be a nonzero integer power of 2 times a root of unity. Here is a complete proof. Suppose such an identity holds. Take absolute values under every Galois embedding ζ↦ζ^u, u odd, obtaining a constant log-absolute vector. At highest order m=2^j≥8 with any primitive factors, their log contributions are a convolution on G=(Z/mZ)×/{±1}, of the count function N and f(u)=log|1−exp(2πiu/m)|. Every lower-order contribution is invariant under multiplication by h0=1+m/2; indeed for odd u this multiplication sends u to u+m/2, preserving its residue modulo m/2. The nontrivial h0-odd characters of G are precisely the even Dirichlet characters modulo m whose conductor is m (since m is a 2-power; the only maximal proper conductor divides m/2).
For any such character χ, the Fourier coefficient of f is nonzero. Explicitly on the full unit group, for primitive even χ,
  Σ_(u mod m, gcd(u,m)=1) χ̄(u) log|1−exp(2πiu/m)|
    = −τ(χ̄) L(1,χ) ≠ 0.
For completeness, expand the log with radial factor 0<ρ<1 as −Σ_(n≥1)ρ^n cos(2πnu/m)/n; finite summation of the primitive Gauss sum gives χ(n)τ(χ̄), since χ is even. Let ρ↑1; the left side converges (no u zero), and Abel's theorem for the convergent Dirichlet series at 1 gives the displayed formula. The Gauss sum has magnitude √m and the classical nonvanishing of Dirichlet L(1,χ) for nonprincipal characters applies. On G the coefficient is half of the full-group one and likewise nonzero.
Taking the h0-odd Fourier components of the constant log-absolute vector, the lower-order terms vanish, as does the constant vector. The convolution coefficients are the product of the nonzero f coefficient and the corresponding count coefficient (possibly conjugated depending Fourier convention). Hence all h0-odd count coefficients vanish. Finite character orthogonality gives N(u)=N(u h0), i.e. exact sibling multiplicity equality. Fold to the lower order, preserving an identity of the same type up to a root of unity. Induct down to order4. There the absolute value per factor is √2, whereas order2 contributes 2, so the integer exponent condition forces even order4 multiplicity. This proves necessity.

A further **actual nonmembership** refinement: if all high-order siblings fold yet the order4 multiplicity is odd, for d≥8 every p|F_t fails even the tame test for this product. Indeed the folded expression is 2^K ζ^e (1−i)^n up to sign, n odd, i=ζ^(d/4). Its square is 2^(2K+n) times ζ^(2e+n(d/4)) up to sign. Replace ζ by 2 modulo p; d/4 even and the negative sign is 2^(d/2), also even exponent. Thus the square is an **odd** power of the cyclic generator 2 in an even-order group. If the original expression belonged to the group, its square would be an even power, impossible. This certifies actual nonmembership for this terminal obstruction, not merely absence of algebraic identity. It does not generalize to an imbalance at an earlier order, which may accidentally yield membership modulo p. For d=4 the parity argument is inapplicable (and p=5 actually has full group).

As simple corollary, at grade t≥2 if each minus-factor exponent has v2 in {t−1,t}, each plus-factor exponent has v2=t−1 or >t, and no other exponents occur, this grade supplies a native contact iff the number of order4 factors (valuation t−1) is even; if any factor instead evaluates to zero then the grade supplies no contact. These product-level results classify an actual modular sector at any height, but arbitrary product shifts may have no successful grade; the minority-four hard sector is additive rather than a product and remains unresolved.

The algebraic folding search is finite for any fixed actual product. Remove plus factors with r_i=0 (constant2), and note a minus factor with r_i=0 would make c=0, excluded. If N>0 nonconstant factors remain and V=max_i v2(r_i), then for grade t>V every converted exponent e_i has v2(e_i)=v2(r_i), so each factor has normalized 2-adic field valuation 2^(v2(r_i)−t). Their sum is positive and ≤N·2^(V−t). If t>V+log₂N this lies strictly between0 and1 and cannot be an integer. Thus it suffices to test grades 0≤t≤V+floor(log₂N) for any pure-power2 cyclotomic folding identity, even when exponents are huge; constant2 multipliers do not alter this criterion. This does not bound grades for accidental actual modular membership.


## 8. Complete finite cyclotomic fifth-root completion test for balanced signed terms

There is also a complete finite test for the more general identity that a balanced signed four-term evaluation is a *single root of unity*, with no power-of-two multiplier. This test is not a test for accidental subgroup membership modulo individual primes.

Normalize \(c=\sigma 2^v(-1-2^w+2^a+2^b)\), and fix a primitive \(m\)-th root \(\zeta\). Consider the multiset of signed roots \(R=\{\zeta^a,\zeta^b,-1,-\zeta^w\}\). By the same weight-five vanishing-sum classification as in §4, a fifth root completes \(R\) to a vanishing sum if and only if one of the following holds:
- Two members cancel and the remaining pair have ratio a primitive cube root;
- Three members form a rotated equilateral triangle (the fifth root cancels the remaining member);
- The four members are distinct vertices of a rotated regular pentagon.

The first condition is sufficient because any two vertices with primitive cube-root ratio complete to an equilateral triangle. For odd \(m\) no completion is possible: the cosets \(\mu_m,-\mu_m\) are disjoint, every cancelling pair consists of opposite signs leaving two opposite signs whose ratio cannot have odd order; an equilateral triple or pentagon must have homogeneous signs, of which there are only two of each. For even \(m\) every successful completion has its fifth root in \(\mu_m\): in the pair/triangle cases use the ratios already present, and in the pentagon case the ratio between two vertices forces \(5\mid m\) so that the remaining vertex belongs to \(\mu_m\).

For any such even \(m\), use Zsigmondy's theorem for \(2^m-1\) to choose an odd prime \(p\) of exact order \(m\) (the sole positive even exception is \(m=6\)). Put \(h=v_p(2^m-1)\); this equals the native depth \(v_p(2^{p-1}-1)\) by LTE. Also \(v_p(\Phi_m(2))=h\), since \(p\) divides no \(2^{m'}-1\) with \(m'<m\). The cyclotomic identity, after clearing powers of \(\zeta\), is an integer polynomial multiple of \(\Phi_m\). Substitution of 2 gives the corresponding nonzero signed power of 2 modulo \(p^h\); multiplying by \(\sigma2^v\) and changing sign preserves subgroup membership because \(m\) is even. Hence the fixed shift has infinitely many square contacts (indeed arbitrary depths). At the exceptional \(m=6\), \(\Phi_6(2)=3\) and \(p=3\) is ordinary; the identical substitution works modulo 3 and therefore still yields recurrent contacts.

A finite list of all candidate ranks follows directly from the completion classification. If a cancelling pair has equal signs, some nonzero difference of original exponents must have exact order 2 in \(\mathbb Z/m\mathbb Z\). If the cancelling pair has opposite signs, the remaining pair also have opposite signs; their primitive cube-root ratio implies the corresponding unsigned exponent difference has order 6. Any equilateral triple of balanced signs contains opposite signs, again forcing a difference of order 6. In a pentagon there is an opposite-sign pair with ratio a primitive fifth root, hence an unsigned difference of order 10. In every case at least one nonzero pairwise difference \(U\) of the four exponents has order \(k\in\{2,6,10\}\). Thus \(m=k\gcd(m,|U|)\); it suffices to enumerate \(m=k g'\) with \(g'\mid |U|\) over the finite set of nonzero pairwise differences. Test the three exact combinatorial conditions by representing signed roots as residues modulo each candidate even \(m\) (add \(m/2\) to the negative terms). This covers every possible completion, regardless of exponent sizes, without complex numerical comparisons. It does not cover a product that evaluates to a higher nonzero power of 2 times a root, or modular membership not implied by a cyclotomic identity.
