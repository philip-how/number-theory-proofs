# Actual prime-power exponents retain the nonprivate mass gain

1 January 2027. For fixed odd C>1 let A=−2, B=2+C, and fix a positive integer i. For odd prime r put N_{r,i}=2^{r^i}+C. For each p|N_{r,i}, define Q_p=ord of A in F_p^*/<C>. Then Q_p divides r^i, hence is 1 or a positive power of r. Let M_{r,i} be the full product of actual p^v_p(N) over Q_p=1. For every fixed c_*<1/2, outside o(X/logX) prime rows r∈[X,2X], one has the dichotomy
  M_{r,i}=B  or  M_{r,i}>r exp(c_* log r log_3 r/log_2 r).
This holds simultaneously for any fixed finite menu of indices i. For odd i, the first alternative is impossible on a fixed reduced inverse-anchor prime AP depending only on C; hence relative density one there has the same actual nonprivate mass gain as the i=1 theorem. For even i no mismatch is claimed; M=B may persist. This is an unconditional actual cofactor mass result, not a squareowner existence/rarity assertion.

## 1. Congruence and unit phase multiplicity

All private p have r|p−1 (since Q_p=r^t>1), so nonprivate product satisfies M_{r,i}≡N_{r,i}≡B modr by iterative Fermat. For sufficiently large r, p=r cannot divide N since r∤B. If M≠B then M=jr+B with integer j>=1. Put L=logX, beta=log_3 X/log_2 X, choose c_*<c<1/2, J=ceil(exp(c L beta)); restrict to M<=XJ so j<=J.

For any squarefree divisor d|M, the ordinary tame equality A^{r^i}=C mod d gives one phase r^i modulo D_d=ord_d(A). Because Q_p=1 for every p|d, A,C generate the same cyclic group modp and ord_p(C)=ord_p(A), so gcd(r,D_p)=1 for every p. Thus gcd(r,D_d)=1, and admissible r are unit roots of x^i=phase mod D_d.

For a fixed modulus D, the number of unit roots of x^i=u modulo D is at most O_i(i^{ω(D)}) (zero if no solution; otherwise a coset of the kernel of the power map). Indeed each odd-prime-power unit group is cyclic with kernel size <=i; the 2-primary group is a product of at most two cyclic groups and contributes <=i². For D<=X^{O(1)}, this is at most
  W_i(X)=exp(O_i(logX/loglogX))=exp(o(logX beta)).
The case i=1 has exactly one phase; all our estimates absorb this extra factor W_i. Importantly ordinary/wild lifted statuses are irrelevant since the full M is counted from tame nonprivacy.

## 2. Force smoothness of small M

Take small fixed ν>0 and y=J^(3/2+ν), P1=X/J². For a supporting p in dyadic P<p<=2P between y and P1, the rank-two order inventory for fixed independent A,C gives
  sum_{p in band, Q_p=1 contacts} 1/D_p <<_C P^(1/3)/logP,
as in the i=1 proof: all primes with D_p<=H generate a group of order D_p with both bases; a grid of sqrt H exponents collides, accounting for logarithmic mass O(H^(3/2)), then split order at P^(2/3). This uses only cyclic group equality.

For each p,j, p>y>J makes j a unit modp, and actual p|M=jr+B fixes r modulo p. Separately r^i=phase mod D_p has at most W_i unit residue classes. Since D_p|p−1, CRT fixes at most W_i classes modulo pD_p. Summing 1+O(X/(pD_p)) over these classes, j<=J and supporting primes gives at most
  O_C(W_i[J P/log P + X J P^(−2/3)/logP])
rows per band. Dyadic summation yields o(X/logX): first term dominated by X W_i/J, second by X W_i J^(−2ν/3), and W_i=J^o(1).

For p>P1 dividing M<=XJ, let h=M/p<=J³. Because r^i is the original exponent and M−B=jr,
  A^((M−B)^i)=C^(j^i) mod p.
Since M=ph≡h mod D_p (p≡1 mod D_p), this implies
  A^((h−B)^i)=C^(j^i) mod p.
Clear fixed negative A exponents if h<B. The difference is a nonzero integer by multiplicative independence of |A|=2 and odd C>1, j>=1; its log magnitude is O_{C,i}(h^i+j^i+1). The count of possible triples p,h,j is at most
  O_{C,i}(sum_{h<=J³,j<=J}(h^i+j^i+1)/logX)
   =O_{C,i}(J^(3i+4)/logX)=X^o(1).
Each triple determines r from ph=jr+B, so these rows are negligible. Thus after deletion all prime factors of small M are <=y=X^o(1), including arbitrary valuations.

## 3. Totient-overlap divisor thinning and Kim count

The map r→M=jr+B<=XJ is injective on prime rows: same M at distinct r,s>=X implies rs|M−B<X². As in the independently checked i=1 theorem, remove candidate M with rad(M)<X^(1−eta); the full powerful part is >X^eta, so there are O(XJ X^(−eta/2)) such integers. Also remove G=gcd(rad M,phi(rad M))>X^δ. Erdős–Luca–Pomerance Thm11 (https://math.dartmouth.edu/~carlp/PDF/gcdnphin14.pdf) gives sum_{m<=x} gcd(m,phi m)=x^{1+o(1)}; G divides gcd(M,phi(M)), hence this deletion costs X^(1−δ+o(1)). Both o(X/logX), for fixed eta,δ>0. Remaining R=rad M/G contains only primes not dividing phi(rad M), so for every d|R, gcd(d,D_d)=1.

Choose eta,δ small and fixed alpha with 2c<alpha<1−eta−δ. Since R>=X^(1−eta−δ) and all prime factors <=y, choose squarefree d|R by multiplying primes until first crossing X^alpha; then X^alpha<=d<=X^alpha y and gcd(d,D_d)=1.

For each d,j, actual d|jr+B fixes r modulo d/g0 with g0=gcd(d,j)|B whenever solvable. The tame r^i phase gives at most W_i unit classes modulo D_d, coprime to d/g0. Hence per d,j count <=W_i(1+|B|X/(dD_d)). Sum additive ones O(W_i J X^alpha y)=X^(alpha+o(1))=o(X/logX). For main use Kim (2016), DOI 10.1016/j.jnt.2016.02.009:
  sum_{d<=T,(d,2)=1}1/ord_d(2)
   << T exp[−(1/2+o(1))logT log_3T/log_2T].
Since ord_d(2)<=2D_d, over dyadic d∈[X^alpha,X^alpha y] the sum of 1/(dD_d) is at most exp[−(alpha/2+o(1)) L beta] (including O(L) bands). Multiplying X J W_i gives X exp[(c−alpha/2+o(1)) L beta]=o(X/logX). Thus all M≠B with M<=XJ exceptional, proving the stated dichotomy after dyadic margin c_*<c. All constants can be selected uniformly over a fixed finite menu i.

## 4. Fixed mismatch for odd i

Let M0=lcm_{p^e||B} ord_{p^e}(2), a fixed positive integer (B odd). Choose primes r≡−1 mod M0, a reduced AP of positive prime density. For odd i, r^i≡−1 mod M0, so 2 N_{r,i}≡1+2C modB. If M=B then B divides N, implying B|1+2C=2B−3, impossible B>3. Thus on this fixed AP the dichotomy is a genuine lower bound for every odd i in the chosen finite menu. We do not claim a mismatch for even i (e.g. +3, odd r ⇒ r^i≡1 mod4 for even i).

## Scope

This bridges the actual nonprivate mass theorem from prime rows r to fixed prime-power exponents r^i: the lower scale is the prime parameter r, not the much larger full exponent r^i. It uses the exact complementary-factor power (M−B)^i and controlled unit-phase multiplicity, not a heuristic. It can coexist with exact prime-power recurrence transfer and private rank restrictions. It does not bound arbitrary isolated p² owners or prove fixed-shift squarefree infinitude.


# Supplement: Weighted per-order Kim count supports a growing prime-power index menu

1 January 2027. Strengthens the fixed-index nonprivate mass theorem above to a growing menu, without reducing its coefficient c_*<1/2. Fix odd C>1, A=−2, B=2+C. For prime r and positive integer i let M_{r,i} be the full product of actual prime powers in 2^{r^i}+C whose tame quotient order Q_p=ord of A in F_p^*/<C> is 1. For every fixed 0<c_*<1/2 there is a fixed κ>0 (depending on c_*) such that, on relative density one of prime rows r in [X,2X], simultaneously for all
  1<=i<=I=floor(κ log_2 X/log_3 X),
either M_{r,i}=B or M_{r,i}>r exp(c_* log r log_3 r/log_2 r). On the fixed inverse mismatch AP all odd i satisfy the latter, including the growing menu. Even i may have M=B. The lower mass scale is r, not the full exponent r^i.

## 1. Uniform phases and adjustable smooth cutoff

Put L=logX, beta=log_3 X/log_2 X, choose fixed c_*<c<1/2 and J=ceil(exp(c L beta)). As before all private p are 1 modr, so M≡N≡B modr. For M≠B write M=jr+B, j>=1; small M<=XJ implies j<=J and injectivity r→M for each fixed i.

Tame A^{r^i}=C mod actual d|M gives unit phase r^i mod D=ord_d(A), since all Q=1 factors have gcd(r,D_p)=1. Let R_i(D)=number of roots x^i=1 in (Z/DZ)^*. Every nonempty unit phase has R_i(D) solutions. Local kernel size <=i at odd prime powers, <=i² at 2 powers, hence
  R_i(D)<=i^(ω(D)+1).
Uniformly for i<=I<=1/beta and D<=X^{O(1)}, the elementary maximal omega bound yields
  R_i(D)<= exp(O(L beta))=J^O(1).
For definiteness choose a fixed W exponent w depending only on c and the constant upper bound D<=X² so R_i(D)<=J^w for all large X. Indeed log i<=log_3 X+O(1) and omega(D)=O(L/log_2 X). We will handle this worst-case factor only in smoothness and additive counts; main Kim uses its average.

Choose fixed K>1+w+2 and H>(3/2)(1+w)+2, set P1=X/J^K and y=J^H. Both J^K,y are X^o(1), y<P1. Intermediate p∈[y,P1] dividing M has q>J so r modp fixed by jr+B, and at most R_i(D_p)<=J^w tame classes modulo D_p. The previous rank-two inventory sum 1/D_p<<P^(1/3)/logP per dyadic band yields row count
  O_C(J^w[J P/logP + X J P^(−2/3)/logP]).
Summing bands gives at most X exp(−b L beta) for fixed b>0 by choices of K,H.

For p>P1, put h=M/p<=J^(K+1). The exact congruence A^((h−B)^i)=C^(j^i) modp proved in fixed-index note still holds; after clearing any negative exponent, the nonzero integer magnitude has log O_C((h+B)^i+j^i+1). Bound uniformly using h<=J^(K+1) and fixed B:
  (h+B)^i <= (2 J^(K+1))^i = J^((K+1)i+o(1)),
since i<=1/beta and i/log J→0. Summing over h,j and primes p>P1 (logp≫L) gives
  O_C(J^((K+1)(i+1)+1+o(1))/L).
Choose fixed κ>0 so small that c(K+1)κ<1/2. Then i<=κ/beta gives O(X^{1/2+o(1)}), negligible even after sum over I. Thus all small M candidates outside uniform negligible rows are y-smooth for every index in the menu.

The powerful-part and totient-overlap deletion of the fixed-index theorem is uniform in i by injection r→M for each i and gives polynomial savings X^(1−δ+o(1)). For fixed small eta,δ and 2c<alpha<1−eta−δ, every surviving M admits squarefree d∈[X^alpha,X^alpha y] with gcd(d,D_d)=1 and d odd. Precisely retain R=rad(M)/gcd(rad M,phi(rad M)), then select until crossing X^alpha.

## 2. Weighted per-order rather than global Kim

The actual d|jr+B condition fixes r mod d/g0, g0=gcd(d,j)|B. In the coprime tame phase modulus D_d there are at most R_i(D_d) classes. Thus total integer rows per d,j
  <= R_i(D_d)[1+|B|X/(dD_d)].
The additive part using worst-case R_i<=J^w is O(J^(1+w)X^alpha y)=X^(alpha+o(1)), negligible uniformly.

For main, use the stronger individual-order estimate in S. Kim, Average reciprocals of the order of a modulo n, JNT 2016, Theorem 2.3 (primary author PDF https://www.csun.edu/~sungjin/SJK_TmImprovementModnR2.pdf pages 4–5):
 for fixed a>1, uniformly in n,
  #{m<=T: ord_m(a)=n} <= T exp[−(1/2+o(1)) logT log_3 T/log_2 T].
Since ord_d(2²)=ord_d((−2)²), if D_d=n is fixed then ord_d(2) belongs to {n/2,n,2n} (keep only integers). Thus the same upper estimate up to factor 3 holds for each D_d=n. All such n<=T from D_d<=phi(d)<=d.

The function R_i(n) is multiplicative and local R_i(p^e)<=i (odd p), <=i² (p=2). Hence
  sum_{n<=T} R_i(n)/n
   <= ∏_{p<=T} (1+∑_{e>=1}R_i(p^e)/p^e)
   <= (1+i²) ∏_{3<=p<=T}(1+i/(p−1))
   <= exp(O(i loglog T + log(2i))).
Here Mertens upper bounds suffice. Uniformly i<=κ/beta, logT≈alpha L, this exponent is O((log_2 X)^2/log_3 X)=o(L beta). No worst-case J^w loss in main.

For a dyadic band T<=d<=2T inside [X^alpha,X^alpha y], the per-order estimate gives
  sum_{d in band} R_i(D_d)/(d D_d)
   <= T^(−1) ∑_{n<=2T} R_i(n)/n * #{d<=2T:D_d=n}
   <= exp[−(alpha/2+o(1))L beta].
This is uniform in the growing menu because the per-order estimate is uniform and the weighted Euler product bound is uniform. Sum O(L) bands, multiply X J, gives total O(X exp[−b' L beta]) for fixed b'>0 since c<alpha/2. Adding polynomial and smoothness deletion bounds, and union over I=O(log_2 X/log_3 X), remains o(X/logX). This proves simultaneous dichotomy for all i<=I, with dyadic margin c_*<c.

## 3. Fixed mismatch and scope

As previously, let M0=lcm_{p^e||B} ord_{p^e}(2). On fixed reduced r≡−1 mod M0, every odd i gives r^i≡−1 modM0. Then B|N would force B|2C+1=2B−3, impossible. Thus every odd i of the growing menu has the mass lower. Absolute exceptional count is uniform and negligible relative to the fixed AP.

This is a growing-menu actual fixed-shift theorem (exponent r^i grows with i), not a menu of moving target shifts. The novel technical ingredient is weighted per-order Kim rather than worst-case phase multiplicity. It can cohabit with prime-power clique transfer and native-period arithmetic, but does not exclude an arbitrary isolated prime-square owner. No assertion about M=B for even i.


AI-assisted research note; independently checked internally, not externally refereed.
