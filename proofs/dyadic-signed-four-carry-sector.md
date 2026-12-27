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

## 4. Complete rank bank s=4,...,100
Each row below is s,p,exact d,Lucas primality generator g. The p−1 factorization is reproducible by stripping the 2-adic part and trial-factorizing the remaining odd part (≤24453 in this table). For g, the exact checks g^(p−1)=1 modp and gcd(g^((p−1)/q)−1,p)=1 for every prime q|p−1 imply p is prime by Lucas's primality criterion, avoiding reliance on a probable-prime test. In addition exact modular arithmetic verifies d|p−1, 2^d=1, 2^(d/q)≠1 for every prime q|d, 3^d=1 modp, and 2^(p−1)≠1 modp². Native JS BigInt verified every row, with zero failures.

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
51 41802411741252943873 20901205870626471936 10
52 7728176960567771137 3864088480283885568 14
53 21941537384549056513 10970768692274528256 5
54 37830236869912166401 18915118434956083200 11
55 66148871326817845249 33074435663408922624 11
56 28534807239019462657 14267403619509731328 5
57 1426740361950973132801 64851834634135142400 7
58 51881467707308113921 25940733853654056960 11
59 242113515967437864961 121056757983718932480 11
60 484227031934875729921 242113515967437864960 17
61 17349162801323833294849 8674581400661916647424 7
62 141947695647194999685121 70973847823597499842560 7
63 3652455326594491219969 202914184810805067776 7
64 221360928884514619393 110680464442257309696 10
65 11068046444225730969601 5534023222112865484800 17
66 477254162675013519409153 238627081337506759704576 5
67 150525431641469941186561 75262715820734970593280 11
68 46043073207979040833537 23021536603989520416768 11
69 92086146415958081667073 46043073207979040833536 7
70 2649247596889870964883457 1324623798444935482441728 5
71 2691748895235697771806721 1345874447617848885903360 17
72 59218475695185350979747841 29609237847592675489873920 23
73 52021589175292011674075137 26010794587646005837037568 5
74 271328288639758335398117377 135664144319879167699058688 5
75 104723199124117252258922497 52361599562058626129461248 10
76 26294136576618184549859329 13147068288309092274929664 13
77 698154660827448348392816641 349077330413724174196408320 13
78 431586517602422615370104833 215793258801211307685052416 5
79 1356414769607613934020329473 226069128267935655670054912 43
80 3960440985057525176337432577 1980220492528762588168716288 5
81 493241734402768703280119809 246620867201384351640059904 11
82 2843393527733607818908925953 1421696763866803909454462976 10
83 4061990753905154027012751361 2030995376952577013506375680 19
84 243719445234309241620765081601 60929861308577310405191270400 29
85 1023621669984098814807213342721 511810834992049407403606671360 11
86 350027546107941272727727374337 175013773053970636363863687168 5
87 31567471001777197009927667713 5261245166962866168321277952 5
88 181977185774950900410171260929 90988592887475450205085630464 17
89 23657034150743617053322263920641 11828517075371808526661131960320 74
90 5303335128298569097667848175617 2651667564149284548833924087808 10
91 4308031336713123356648952299521 718005222785520559441492049920 13
92 2079739265999438861830528696321 1039869632999719430915264348160 23
93 7487061357597979902589903306753 1247843559599663317098317217792 13
94 4516005263313067242832005169153 2258002631656533621416002584576 10
95 3874732515922611694349860435132417 1937366257961305847174930217566208 5
96 18064021053252268971328020676609 9032010526626134485664010338304 7
97 275714005549639894825532947169281 137857002774819947412766473584640 23
98 1140885540205406461347032884838401 142610692525675807668379110604800 11
99 3460686138623066266085999750676481 1730343069311533133042999875338240 29
100 16291845514133204268035629595492353 8145922757066602134017814797746176 10
```

Thus for all s=4,...,100, both the T≠3 and T=3 cases are impossible. Consequently any hypothetical eventual-good signed minority-four translate must satisfy
  2^101 M* | A,B,C,
where 2^101 M*=336966888193713110521474482713377583923200.
This is an actual exclusion through 97 successive possible first nonzero binary grades, coupled with explicit odd divisibility. At least one deviation is nonzero, so its magnitude is at least this modulus. In the original signed four-term representation, the exponent span is therefore at least 336966888193713110521474482713377583923198 (since A=a+2,B=b+2,C=w+1 are differences from the minority exponent plus constants). In particular all such signed representations of smaller span give recurring square contacts, independent of the numerical size of the shift or position of its binary support. It is a finite grade exclusion with an enormous exact exponent-span ceiling, not a proof for every signed four-term c.

## 5. Portable exact certificate
First run the 26-prime checker in Appendix A. Then run the following standalone Python code to verify every additional odd carry lift and all 97 rank-bank rows. Both signs are handled by the even-order tests. The code has no heuristic primality loops or factor oracle.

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
50 3161526938414088193 790381734603522048 5
51 41802411741252943873 20901205870626471936 10
52 7728176960567771137 3864088480283885568 14
53 21941537384549056513 10970768692274528256 5
54 37830236869912166401 18915118434956083200 11
55 66148871326817845249 33074435663408922624 11
56 28534807239019462657 14267403619509731328 5
57 1426740361950973132801 64851834634135142400 7
58 51881467707308113921 25940733853654056960 11
59 242113515967437864961 121056757983718932480 11
60 484227031934875729921 242113515967437864960 17
61 17349162801323833294849 8674581400661916647424 7
62 141947695647194999685121 70973847823597499842560 7
63 3652455326594491219969 202914184810805067776 7
64 221360928884514619393 110680464442257309696 10
65 11068046444225730969601 5534023222112865484800 17
66 477254162675013519409153 238627081337506759704576 5
67 150525431641469941186561 75262715820734970593280 11
68 46043073207979040833537 23021536603989520416768 11
69 92086146415958081667073 46043073207979040833536 7
70 2649247596889870964883457 1324623798444935482441728 5
71 2691748895235697771806721 1345874447617848885903360 17
72 59218475695185350979747841 29609237847592675489873920 23
73 52021589175292011674075137 26010794587646005837037568 5
74 271328288639758335398117377 135664144319879167699058688 5
75 104723199124117252258922497 52361599562058626129461248 10
76 26294136576618184549859329 13147068288309092274929664 13
77 698154660827448348392816641 349077330413724174196408320 13
78 431586517602422615370104833 215793258801211307685052416 5
79 1356414769607613934020329473 226069128267935655670054912 43
80 3960440985057525176337432577 1980220492528762588168716288 5
81 493241734402768703280119809 246620867201384351640059904 11
82 2843393527733607818908925953 1421696763866803909454462976 10
83 4061990753905154027012751361 2030995376952577013506375680 19
84 243719445234309241620765081601 60929861308577310405191270400 29
85 1023621669984098814807213342721 511810834992049407403606671360 11
86 350027546107941272727727374337 175013773053970636363863687168 5
87 31567471001777197009927667713 5261245166962866168321277952 5
88 181977185774950900410171260929 90988592887475450205085630464 17
89 23657034150743617053322263920641 11828517075371808526661131960320 74
90 5303335128298569097667848175617 2651667564149284548833924087808 10
91 4308031336713123356648952299521 718005222785520559441492049920 13
92 2079739265999438861830528696321 1039869632999719430915264348160 23
93 7487061357597979902589903306753 1247843559599663317098317217792 13
94 4516005263313067242832005169153 2258002631656533621416002584576 10
95 3874732515922611694349860435132417 1937366257961305847174930217566208 5
96 18064021053252268971328020676609 9032010526626134485664010338304 7
97 275714005549639894825532947169281 137857002774819947412766473584640 23
98 1140885540205406461347032884838401 142610692525675807668379110604800 11
99 3460686138623066266085999750676481 1730343069311533133042999875338240 29
100 16291845514133204268035629595492353 8145922757066602134017814797746176 10"""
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
assert levels==set(range(4,101))
assert Mstar*2**101==336966888193713110521474482713377583923200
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

