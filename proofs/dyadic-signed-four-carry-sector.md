# Recurring square divisors of signed minority-four dyadic shifts: finite carry-sector exclusion

Unconditional, exact finite certificate and native-depth lifting. Independently reproduced with separate exact JavaScript enumeration and modular Lucas certificates. This proves recurring square divisibility for a finite exponent-span sector and does not settle either fixed-shift component of Erdős #1102. It does not classify balanced two-plus-two-minus representations.

## 1. Scope and initial residue certificate
Let c=σ 2^v B(2) be a nonzero integer (positive or negative), where σ=±1, v integer, B(X)=−1+X^a+X^b+X^w, and a,b,w arbitrary signed integers. Suppose for contradiction that 2^n+c is squarefree for every sufficiently large positive n. Multiplication by 2-power or division by4 does not change membership in any lifted base-two subgroup at odd p. In particular every ordinary odd p must fail the tame contact test −c∈<2 modp>.

The exact 26-prime signed minority residue certificate in Appendix A below gives after relabeling a,b,w:
  a,b≡−2 (mod L), w≡−1 (mod L), L=34800=16·2175.
Define deviations A=a+2, B=b+2, C=w+1. Then L divides all three and
  f=4 B(2)=2^A+2^B+2·2^C−4.
Here f may be a nonzero rational with denominator pure power of 2; all congruences at odd primes use its unit denominator. A=B=C=0 would force c=0, excluded.

## 2. Nine exact odd carry lifts
Suppose L0 divides A,B,C. Let q be an odd prime. Write A=L0 u, B=L0 v, C=L0 w′. If p is ordinary, d=ord_p2 is even, d|qL0 but d∤L0, the element X=2^L0 modp has exact order q. Setting
  f_p = X^u+X^v+2X^w′−4,
failure of the membership test means f_p∉<2 modp>; sign ± does not affect it because d is even and −1∈<2>. Scalar powers of 2 also have no effect. Enumerate u,v,w′ modulo q (sort u≤v by symmetry) and retain only failures. Each of the following finite banks leaves exactly (0,0,0), so qL0 divides all deviations. All modulus tests are on actual powers at actual ordinary primes.

The table row format is [L0,q,[[p,d,survivor count after test],...]].
```
[[34800,3,[[19,18,1]]],[104400,3,[[541,540,1]]],[313200,3,[[163,162,1]]],[34800,7,[[29,28,9],[113,28,2],[211,210,1]]],[243600,7,[[197,196,1]]],[34800,11,[[67,66,9],[353,88,6],[661,660,1]]],[34800,13,[[53,52,24],[131,130,1]]],[34800,17,[[137,68,1299],[307,102,872],[409,204,453],[953,68,418],[1021,340,277],[1361,680,150],[1973,1972,1]]],[34800,19,[[229,76,2426],[457,76,2023],[571,114,1628],[761,380,828],[1217,152,722],[1901,1900,1]]]]
```
Each of the nine lifts starts independently with L0 already known to divide all A,B,C. The three consecutive q=3 lifts have L0=34800,104400,313200. The two consecutive q=7 lifts have L0=34800,243600. Other lifts each start at34800. Taking lcm of all the resulting divisors gives
  16 M* | A,B,C, M* =2175·3³·7²·11·13·17·19 =132910002225.

## 3. Actual first binary grade and T=3 exception
Let s=min v2(A),v2(B),v2(C), omitting zero deviations; s≥4. Define flags α,β,γ to be the parities of A/2^s,B/2^s,C/2^s, and T=α+β+2γ. At least one flag is one, so T∈{1,2,3,4}.

Choose any odd prime p|2^(2^s)+1. Such a prime always exists because that integer is odd and >1. Its exact base-two order is d=2^(s+1), since its order divides d and does not divide d/2. Its native depth h=v_p(2^(p−1)−1)=v_p(2^d−1) equals v_p(2^(d/2)+1) (p cannot also divide 2^(d/2)−1), by LTE and d|p−1. Therefore 2^(2^s)=−1 mod p^h and
  f≡−2T (mod p^h).
If T=1,2,4 this is a signed power of 2. As −1∈<2 mod p^h> and scaling from f to −c is another signed power of 2, this gives actual native-depth membership. To spell out why it defeats eventual squarefreeness even at a Wieferich prime: ord_(p^e)(2)=d p^(e−h) for e≥h and powers of 2^d exhaust 1+p^h Z/p^e Z. Hence membership at p^h lifts to every depth e≥h; each exponent class of contact has exactly one of its p lifts giving a deeper contact, so exact depth e recurs on infinitely many unbounded positive exponents. This argument uses real primitive primes and actual modulus p^h, not a formal complex identity.

Only T=3 could remain. For a fixed s, take any ordinary prime p whose order d=2^(s+1)D, D odd dividing M*, and 3^d≡1 modp. Since all deviations are multiples of M* and 2^s, 2^(2^s M*)≡−1 modp, with the same flags. Therefore f≡−6 modp. The unique order-d subgroup contains both 2 and 3 (3^d=1), so this gives tame membership; ordinariness supplies full lift and recurrence. Thus such a prime excludes T=3 for this s.

## 4. Complete rank bank s=4,...,50
Each row below is s,p,exact d,Lucas primality generator g. The p−1 factorization is reproducible by stripping the 2-adic part and trial-factorizing the remaining odd part (≤6000 in this table). For g, the exact checks g^(p−1)=1 modp and gcd(g^((p−1)/q)−1,p)=1 for every prime q|p−1 imply p is prime by Lucas's primality criterion, avoiding reliance on a probable-prime test. In addition exact modular arithmetic verifies d|p−1, 2^d=1, 2^(d/q)≠1 for every prime q|d, 3^d=1 modp, and 2^(p−1)≠1 modp². Native JS BigInt verified every row, including the largest p=3161526938414088193, with zero failures.

```
4 193 96 5
5 7297 3648 5
6 769 384 11
7 7681 3840 17
8 64513 32256 5
9 270337 33792 10
10 12289 6144 11
11 5308417 331776 5
12 737281 368640 11
13 11304961 245760 7
14 7667713 3833856 10
15 2752513 1376256 20
16 786433 393216 10
17 240648193 13369344 5
18 81788929 20447232 7
19 1321205761 330301440 11
20 163577857 27262976 23
21 754974721 188743680 11
22 2868903937 478150656 35
23 1711276033 285212672 29
24 25165824001 2516582400 11
25 2013265921 1006632960 31
26 8858370049 4429185024 23
27 3221225473 805306368 5
28 125627793409 62813896704 7
29 1352914698241 338228674560 13
30 734439407617 367219703808 5
31 5566277615617 115964116992 5
32 1700807049217 850403524608 7
33 4638564679681 257698037760 17
34 206158430209 103079215104 22
35 8658654068737 4329327034368 5
36 53601191854081 26800595927040 19
37 39582418599937 2473901162496 5
38 6597069766657 549755813888 5
39 46179488366593 1099511627776 11
40 448600744132609 112150186033152 11
41 2586051348529153 646512837132288 10
42 263882790666241 131941395333120 7
43 9605333580251137 4802666790125568 15
44 62065232364699649 15516308091174912 13
45 16044073672507393 4011018418126848 5
46 186617909559164929 93308954779582464 7
47 315814923869356033 52635820644892672 5
48 303992974847508481 25332747903959040 11
49 371546969258065921 61924494876344320 7
50 3161526938414088193 790381734603522048 5
```

Thus for all s=4,...,50, both the T≠3 and T=3 cases are impossible. Consequently any hypothetical eventual-good signed minority-four translate must satisfy
  2^51 M* | A,B,C,
where 2^51 M*=299286718247160897129676800.
This is an actual exclusion through 47 successive possible first nonzero binary grades, coupled with explicit odd divisibility. At least one deviation is nonzero, so its magnitude is at least this modulus. In the original signed four-term representation, the exponent span is therefore at least 299286718247160897129676798 (since A=a+2,B=b+2,C=w+1 are differences from the minority exponent plus constants). In particular all such signed representations of smaller span give recurring square contacts, independent of the numerical size of the shift or position of its binary support. It is a finite grade exclusion with an enormous exact exponent-span ceiling, not a proof for every signed four-term c.

## 5. Portable exact certificate
First run the 26-prime checker in Appendix A. Then run the following standalone Python code to verify every additional odd carry lift and all 47 rank-bank rows. Both signs are handled by the even-order tests. The code has no heuristic primality loops or factor oracle.

```python
from math import gcd, isqrt
def factors(n):
    ans=[]
    while n%2==0:
        if not ans:ans.append(2)
        n//=2
    q=3
    while q*q<=n:
        if n%q==0:
            ans.append(q)
            while n%q==0:n//=q
        q+=2
    if n>1:ans.append(n)
    return ans
def order_checks(p,d):
    assert (p-1)%d==0
    assert pow(2,d,p)==1
    assert all(pow(2,d//q,p)!=1 for q in factors(d))
    assert pow(2,p-1,p*p)!=1
ODD = [[34800,3,[[19,18,1]]],[104400,3,[[541,540,1]]],[313200,3,[[163,162,1]]],[34800,7,[[29,28,9],[113,28,2],[211,210,1]]],[243600,7,[[197,196,1]]],[34800,11,[[67,66,9],[353,88,6],[661,660,1]]],[34800,13,[[53,52,24],[131,130,1]]],[34800,17,[[137,68,1299],[307,102,872],[409,204,453],[953,68,418],[1021,340,277],[1361,680,150],[1973,1972,1]]],[34800,19,[[229,76,2426],[457,76,2023],[571,114,1628],[761,380,828],[1217,152,722],[1901,1900,1]]]]
M=34800
for L0,q,tests in ODD:
    assert M%L0==0
    rows={(u,v,w) for u in range(q) for v in range(u,q) for w in range(q)}
    for p,d,count in tests:
        assert p>=3 and all(p%j for j in range(2,isqrt(p)+1))
        order_checks(p,d)
        assert d%2==0 and L0*q%d==0 and L0%d!=0
        x=pow(2,L0,p)
        assert x!=1 and pow(x,q,p)==1
        V=[pow(x,j,p) for j in range(q)]
        rows={(u,v,w) for u,v,w in rows
              if pow((4-V[u]-V[v]-2*V[w])%p,d,p)!=1}
        assert len(rows)==count
    assert rows=={(0,0,0)}
    M=M*(L0*q)//gcd(M,L0*q)
assert M==16*132910002225
RANK = """4 193 96 5
5 7297 3648 5
6 769 384 11
7 7681 3840 17
8 64513 32256 5
9 270337 33792 10
10 12289 6144 11
11 5308417 331776 5
12 737281 368640 11
13 11304961 245760 7
14 7667713 3833856 10
15 2752513 1376256 20
16 786433 393216 10
17 240648193 13369344 5
18 81788929 20447232 7
19 1321205761 330301440 11
20 163577857 27262976 23
21 754974721 188743680 11
22 2868903937 478150656 35
23 1711276033 285212672 29
24 25165824001 2516582400 11
25 2013265921 1006632960 31
26 8858370049 4429185024 23
27 3221225473 805306368 5
28 125627793409 62813896704 7
29 1352914698241 338228674560 13
30 734439407617 367219703808 5
31 5566277615617 115964116992 5
32 1700807049217 850403524608 7
33 4638564679681 257698037760 17
34 206158430209 103079215104 22
35 8658654068737 4329327034368 5
36 53601191854081 26800595927040 19
37 39582418599937 2473901162496 5
38 6597069766657 549755813888 5
39 46179488366593 1099511627776 11
40 448600744132609 112150186033152 11
41 2586051348529153 646512837132288 10
42 263882790666241 131941395333120 7
43 9605333580251137 4802666790125568 15
44 62065232364699649 15516308091174912 13
45 16044073672507393 4011018418126848 5
46 186617909559164929 93308954779582464 7
47 315814923869356033 52635820644892672 5
48 303992974847508481 25332747903959040 11
49 371546969258065921 61924494876344320 7
50 3161526938414088193 790381734603522048 5"""
Mstar=M//16
levels=set()
for line in RANK.splitlines():
    s,p,d,g=map(int,line.split())
    assert pow(g,p-1,p)==1
    assert all(gcd(pow(g,(p-1)//q,p)-1,p)==1 for q in factors(p-1))
    order_checks(p,d)
    assert pow(3,d,p)==1
    assert d%(2**(s+1))==0 and d%(2**(s+2))!=0
    assert Mstar%(d//2**(s+1))==0
    levels.add(s)
assert levels==set(range(4,51))
assert Mstar*2**51==299286718247160897129676800
print("All exact carry-lift and rank-bank certificates pass.")
```


## Appendix A: Initial signed residue certificate

Let c be a nonzero integer of signed form
  c=σ 2^v B(2),  B(X)=−1+X^a+X^b+X^w,
where σ=±1, v is an integer such that c is integral, and a,b,w are arbitrary integers (can be negative since the normalization at the minority sign may involve a rational power-of-two factor). Consider a hypothetical eventually squarefree dyadic translate 2^n+c. Scaling by 2^v does not change subgroup tests at odd p. If −σ B(2)∈<2 mod p> for an ordinary p, then the translate has recurring square and arbitrarily high exact-depth divisibility, contradiction.

**Finite-test conclusion.** If all ordinary primes in the explicit bank below fail, then after relabeling the positive terms,
  a≡b≡−2 (mod 34800), w≡−1 (mod 34800).
This applies to both signs σ, i.e. representations with exactly one sign minority (three same-sign and one opposite sign). It refines the existing results for nonnegative binary digit weight ≤10 in a genuinely different direction; signed cancellation prevents a finite bank from solving all such patterns. No balanced-two-plus-two-minus classification is claimed.

### Initial constraints
At 3 and 5 base2 is primitive and ordinary, so failure means B(2)=0 in both fields, irrespective of sign. Mod3, −1 plus three ±1 terms vanishes iff two positive exponent residues are even, one odd: the sum of the three signs must be 1 modulo3, hence exactly two +1 and one −1. Write a,b even and w odd. Mod5 the even terms are ±1, odd ±2. Divisibility of −1+2^a+2^b+2^w by5 forces both even terms −1 and the odd term −2 (sum −5); hence a,b≡2 mod4, w≡3 mod4. This holds for arbitrary integer exponents after reducing modulo the order.

### Exact finite certificate
The first bank has orders dividing 5800; 1451 is primitive, hence 2^w=1−2^a−2^b mod1451 determines w mod1450 (unless target zero, impossible). Work modulo L=5800, sort a≤b, and test all valid lifts of this discrete log to w≡3 mod4. Remaining exact counts at the seven stages (initial primitive congruence, then 101,59,11,401,17,41) for either sign:
  [1051978,11534,190,22,11,4,4].
The four survivors are [1762,2230,27], [2898,5798,2899], [5074,5590,4579], [5798,5798,5799].
Then test 233,251,1103,2089,5801,6961,9281,17401,59393,266801. For σ=+ the successive survivor counts are 4,4,4,4,4,3,3,3,3,3; for σ=− they are 4,4,3,3,3,3,3,3,3,3.
Lift modulo 17400: each side has 72 tuples. Tests 7,13,1741 give σ=+ counts 38,3,2; σ=− counts 42,8,2. Both sides leave [8698,17398,8699], [17398,17398,17399]. Lift modulo34800 to 14 tuples. Tests 97,673,929,1601 both give counts 6,6,2,1. Only [34798,34798,34799] survives. New p1601 verified prime, order400, 2^200=1600, 2^80=953 modulo1601, and 2^1600=2058887 modulo1601², confirming ordinary status. All other test primes/order pairs previously used in positive sparse shift proof; independent checker below validates them directly.

Full reproducible Python checker expressing the same exact finite enumeration (the run in this pass used native JS exact modular residue loops; code below is an equivalent portable implementation):
```python
from math import isqrt
from itertools import product
orders = {3:2,5:4,11:10,17:8,41:20,59:58,101:100,401:200,1451:1450,
          233:29,251:50,1103:29,2089:29,5801:2900,6961:1160,
          9281:1160,17401:580,59393:232,266801:2900,
          7:3,13:12,1741:1740,97:48,673:48,929:464,1601:400}
V = {}
for p,d in orders.items():
    assert all(p%q for q in range(2,isqrt(p)+1))
    assert pow(2,p-1,p*p)!=1 and pow(2,d,p)==1
    v = [pow(2,i,p) for i in range(d)]
    assert len(set(v))==d
    V[p]=v
assert orders[1451]==1450
def passes(row,p,sigma):
    a,b,w=row
    d=orders[p];v=V[p]
    value=(-1+v[a%d]+v[b%d]+v[w%d])%p
    return pow((-sigma*value)%p,d,p)==1
L=5800
assert all(L%orders[p]==0 for p in [3,5,11,17,41,59,101,401,1451,
        233,251,1103,2089,5801,6961,9281,17401,59393,266801])
logs={x:i for i,x in enumerate(V[1451])}
stages=[101,59,11,401,17,41];N=[0]*7;S=[]
for a in range(2,L,4):
    for b in range(a,L,4):
        target=(1-V[1451][a%1450]-V[1451][b%1450])%1451
        if target not in logs:continue
        for w in range(logs[target],L,1450):
            if w%4!=3:continue
            row=(a,b,w);N[0]+=1
            for j,p in enumerate(stages,1):
                assert orders[p]%2==0
                if passes(row,p,+1):break
                N[j]+=1
            else:S.append(row)
assert N==[1051978,11534,190,22,11,4,4]
assert set(S)=={(1762,2230,27),(2898,5798,2899),(5074,5590,4579),(5798,5798,5799)}
def lift(rows,L,k):
    return {(*sorted((a+i*L,b+j*L)),w+h*L)
            for a,b,w in rows for i,j,h in product(range(k),repeat=3)}
def test(rows,bank,sigma):
    counts=[]
    for p in bank:
        rows={r for r in rows if not passes(r,p,sigma)}
        counts.append(len(rows))
    return rows,counts
for sigma in [+1,-1]:
    T,counts=test(set(S),[233,251,1103,2089,5801,6961,9281,17401,59393,266801],sigma)
    assert counts==([4,4,4,4,4,3,3,3,3,3] if sigma==1 else [4,4,3,3,3,3,3,3,3,3])
    T=lift(T,5800,3);assert len(T)==72
    assert all(17400%orders[p]==0 for p in [7,13,1741])
    T,counts=test(T,[7,13,1741],sigma)
    assert counts==([38,3,2] if sigma==1 else [42,8,2])
    assert T=={(8698,17398,8699),(17398,17398,17399)}
    T=lift(T,17400,2);assert len(T)==14
    assert all(34800%orders[p]==0 for p in [97,673,929,1601])
    T,counts=test(T,[97,673,929,1601],sigma)
    assert counts==[6,6,2,1]
    assert T=={(34798,34798,34799)}
print("Both signed orientations reduced to the carry residue.")
```
The checker is a finite exponent congruence argument, not a bound on the numerical value of c. The only pattern remaining is a formal rational carry cancellation
  −1 + 2^(−2) + 2^(−2) + 2^(−1)=0.
Thus we cannot eliminate it with these finite primitive/moderate-index tests; actual exponents differing by large periods need not be equal, and c may be genuinely nonzero.

