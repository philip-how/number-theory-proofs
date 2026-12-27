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
