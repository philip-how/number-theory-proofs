# Phase-compatible joint-order LCM moments and actual smooth cofactor concentration through δ<1/3

1 January 2027. The previous moments treated arbitrary prime tuples, even with incompatible discrete logarithms. Actual divisors of a fixed shifted power have compatible discrete logarithms. A short two-dimensional lattice relation sharpens exact-order multiplicity after conditioning on a common phase residue. This yields stronger LCM moments, pair smoothness, and arbitrary-factor rough concentration. No unrestricted squareowner exclusion.

## 1. Exact order, phase-residue prime inventory

Fix multiplicatively independent rational A,T modulo sign. Exclude their finite supports. For primes q with T in <A> modulo q, let e=D_q=lcm(ord_q A,ord_q T)=ord_q A, and let c_q mod e uniquely satisfy A^{c_q}=T modq. Only these primes occur in any actual divisor of A^n−T. For q∼P, e∼H, total N(P,H)≪min(P,H^{3/2}) by the standard rank-two collision inventory. For e fixed, g|e and a fixed residue c modg, the number of these q with c_q≡c modg is

    ≪ min(H/√g, P/H)                                              (1)

uniformly in P,H,e,g,c. Indeed choose integers (u,v)≠(0,0) with |u|,|v|≪√g and u+cv≡0 modg (pigeonhole on a square of side ceil√g, including g=1 trivially). For each such q,

    A^{(e/g)u} T^{(e/g)v} ≡1 modq,

because u+c_q v≡0 modg and ord_q A=e. The marker is a nonzero rational difference from 1 by multiplicative independence, with logarithmic numerator height O_{A,T}((e/g)√g)=O(H/√g). Its distinct prime divisors q∼P therefore number O(H/(√g log(2P))), bounded as claimed. The second term follows q≡1 mode, e<2P, endpoints absorbed. No distribution conjecture is used. This improves the old exact-order bound O(min(H,P/H)) when the matching phase is imposed at large g.

## 2. Insertion moments for compatible prime tuples

Call a tuple compatible when some integer n realizes all phase classes n≡c_{q_i} mod D_{q_i}; this is exactly the simultaneous CRT compatibility condition. All actual divisors of one row are compatible. For a compatible prefix with order lcm L and unique phase c mod L, insert q∼P with e=D_q∼H and compatibility c_q≡c mod g, g=gcd(L,e). For fixed s=1 or s=1/2, the weighted insertion sum is

    B_s=Σ_{compatible q} (g/e)^s.

Split g≤G versus g>G. For the former use the total rank-two inventory N(P,H), giving ≤G^s N/H^s≤G^s H^{3/2−s}. For the latter sum over g|L, g≤2H; the number of e∼H divisible by g is O(H/g). For each such e use (1), giving

    B_s(high) ≪ Σ_{g|L,g>G,g≤2H} H^{1−s} g^{s−1} min(H/√g,P/H)
                ≪ τ(L) H^{2−s} G^{s−3/2}.

Take G=max(1,H^{1/3}), balancing powers. Hence

    B_s ≪ τ(L) H^{3/2−2s/3}.

The separate AP term in (1) alone (without high/low split) yields

    B_s≪τ(L) P H^{−s}

as g^{s−1}≤1. Combining,

    B_1≪τ(L) min(H^{5/6},P/H);
    B_{1/2}≪τ(L) min(H^{7/6},P/√H).                           (2)

The exact-order dyad H may be 1; finite support/exceptions and H within [1,2P] cause no problem.

For fixed k≥2 prime dyads P_i and Z=∏P_i, let D=lcm(D_{q_i}). For each fixed set of order dyads H_i, write N_i=N(P_i,H_i) and U_{s,i} the respective minima in (2). Start insertion with any selected i: its total weight ≤N_i/H_i^s. Every subsequent insertion multiplies lcm^{-s} by (g/e)^s. The prefix is compatible; its unique phase class is available for (2). Iterating, then taking geometric mean over all k choices of first index, gives

    Σ_{compatible tuples in these order dyads} D^{-s}
       ≪ X^{o(1)} ∏[(N_i/H_i^s) U_{s,i}^{k−1}]^{1/k},

when all P_i≤X^{O(1)}, k fixed, using uniform τ(L)=X^{o(1)}. Summing O(log^k X) dyadic order bands is harmless. Optimize each bracket:

s=1: N/H≤min(H^.5,P/H); U=min(H^(5/6),P/H) crosses at H=P^(6/11). For H≤P^(6/11), bracket increases as H^{.5+5(k−1)/6}; for P^(6/11)≤H≤P^(2/3), it is ≤P^(k−1)H^{1.5−k}, decreasing for k≥2. For H≥P^(2/3) it is ≤(P/H)^k, smaller than the value at first crossing. Thus bracket ≤P^((5k−2)/11).

s=1/2: N/√H≤min(H,P/√H), U=min(H^(7/6),P/√H) crosses H=P^(3/5). For H≤P^(3/5), bracket ≤H^{1+7(k−1)/6}, increasing. Between P^(3/5) and P^(2/3), it is ≤P^(k−1) H^{(3−k)/2}, increasing for k=2, constant for k=3, decreasing for k≥4. Beyond H=P^(2/3) the bracket decreases as (P/√H)^k. Consequently at k=2,3 bracket ≤P^{2k/3}; for k≥4 bracket ≤P^{(7k−1)/10}.

We obtain the compatible-tuple moments (uniform fixed k)

    Σ D^{-1} ≪ Z^{β_k+o(1)},       β_k=5/11−2/(11k);
    Σ D^{-1/2} ≪ Z^{b_k+o(1)},    b_2=b_3=2/3,
                                     b_k=7/10−1/(10k) (k≥4).      (3)

The second is stronger than Cauchy from the first. For k=1 use prior rank-two prime sums β_1=1/3, b_1=2/3. Define a_k=1−β_k, c_k=b_k−1/2. Thus a_k=(6k+2)/(11k) for k≥2; c_2=c_3=1/6, c_k=1/5−1/(10k) for k≥4. Actual tuple compatibility is essential: these moments do not bound arbitrary tuples of joint-order primes.

## 3. Improved actual pair smoothness

Use prior exact assumptions: fixed integer b≥2 and signed coprime |C|>1, A=b,T=−C; actual nontrivial fixed finite rational residue menu aV≡β modn with V|b^n+C, aV≠β, V≤n^(1+δ). All n∼X; j=(aV−β)/n≤O(X^δ). Prior forced smoothness q|V⇒q≤X^(1.5δ+ε0) holds off power-saving rows whenever δ<1/3.

For any fixed δ<1/3, set Y=X^((11/14)δ+ε1), Z0=X^(1.5δ+ε0), ε0 sufficiently small. Then outside a power-saving exceptional set every such V has at most ONE DISTINCT prime factor >n^((11/14)δ+ε). Proof as prior pair screen, but use (3) compatible pairs. In prime bands P,Q≥Y/2 and d=q1q2 with D=lcm D_i, first suppose gcd(d,D)=1. For small D<4X/(PQ), CRT count with j≤J gives O(XJ (PQ)^(-a_2+o)), a_2=7/11. By Y and 2(11/14)(7/11)=1 this is power-saving. High D≥4X/(PQ) composite modular hyperbola count, summed only over compatible pairs, is O(X^o[PQ+J√X(PQ)^(1/6)]). Since PQ≤Z0²≤X^(3δ+2ε0), both terms power-saving exactly for δ<1/3 and small margin.

If q1|D_2 then q1<q2≤Z0<Y², so each q2 gives at most one q1>Y. Actual phase fixes n modq1 unit (otherwise q1|β), forcing j modq1. Ignore q1 otherwise; phase and jn+β modq2 give O(1+X/(q2D_2)) rows per j, counting ≤O(1+J/Y) choices of j. Sum over q2 and use rank-two tail: O((1+J/Y)(Z0+X Y^{-2/3})), power-saving with margins because 1.5δ<1 and δ−(11/14)δ< (2/3)(11/14)δ. Reverse cross case symmetric. Thus threshold improves from .8δ to (11/14)δ, validity from δ<8/25 to δ<1/3. Repeated powers allowed, claim distinct primes only.

## 4. Arbitrary-factor rough radical concentration, all δ<1/3

Apply prior rough mean λ<ν/2 (exact-order theorem) and ELP strip G=gcd(rad V,φ(rad V))≤X^(δ+ε0). Let R=rad V/G, every d|R has gcd(d,D(d))=1. As before suppose rough product >X^(δ+δ/λ+ε); then stripped remaining rough product exceeds X^α for α slightly above δ/λ≈2δ. Sort its primes decreasingly. Fix finite K large, and prefix thresholds α_k slightly above δ/a_k, k≤K, where a_1=2/3 and a_k=(6k+2)/(11k) for k≥2. Choose ν,λ near 1 and 1/2, respectively, and fixed sufficiently small margins, so α>max α_k (all a_k>1/2).

Stop at first prefix length k≤K crossing X^α_k, if any. All these d are actual compatible tuples in R with gcd(d,D)=1. Small-D CRT summed using (3) gives O(XJ Z^(−a_k+o)), power-saving since α_k a_k>δ. High-D composite hyperbola summed using direct moment (3) gives O(X^o[Z+J√X Z^c_k]). For k1 size bound exponent γ≤1.5δ+ε0. For k2 preceding prefix log <α_1 log X≈1.5δ log X, second ≤1.5δ+ε0, so γ≤3δ+small; can also use improved pair screen, not needed. Then γ c_2≤δ/2+small. For k≥3 preceding prefix log <α_{k−1} log X; last prime log ≤preceding mean; hence γ≤k α_{k−1}/(k−1), approaching 11kδ/(6k−4). At k3, γ c_3 tends to (11/28)δ. At k≥4 it tends to (11k/(6k−4))(1/5−1/(10k))δ < δ/2. All γ<1 for δ<1/3 (largest limiting γ=3δ), and δ+γ c_k<1/2. Fix margins appropriately.

If no crossing through K, continue to first prefix reaching X^α (exists). Its length> K, last prime log ≤α log X/K, hence d≤X^[(1+1/K)α]. Use generic rough hyperbola from prior theorem, which succeeds when γ=(1+1/K)α<1 and δ+γ(1−λ)/2<1/2. Both hold for K large fixed and λ near1/2 because δ<1/3. Low-D main strict αλ>δ. Therefore all cases excluded off power-saving exceptional rows. We have for every fixed δ<1/3, ε>0, suitable ν∈(0,1), λ<ν/2 sufficiently near1/2,

    prod_{q|V, q>exp((log n)^ν)} q < n^(δ+δ/λ+ε).

If V squarefree, its smooth prime-factor product exceeds n^(1−δ−δ/λ−2ε), positive exponent approaching 1−3δ. This is uniform without any factor-count bound. The actual private singleton cofactor M_r on the prime-row mismatch progression is squarefree, so the result applies there. Under the separate unproved hypothesis H of O(loglog Y) rank-two reciprocal prime mean, smooth mass would be o(log r); then conditionally M_r>r^(4/3−ε). H remains unproved. Unconditional smooth-mass concentration alone does not exclude arbitrary M_r or true squareowners.

No new literature priority claim. The inputs are elementary collision/CRT plus the [exact-order catalogue and LCM estimates](exact-order-multiplicity-lcm-actual-almost-smooth.md), the [rank-independent rough mean and adaptive prefix theorem (including the ELP strip)](exact-order-rough-mean-half-exponent-simple-mass.md), and the [bilinear modular-hyperbola argument](bilinear-hyperbola-actual-divisor-polynomial-smoothness.md). The phase-conditioned marker (1) and compatible moment (3) are distinct from the previous unrestricted exact-order multiplicity catalogue.


## Part II: Growing-length phase-compatible rough squarefree order moments

 Extends the fixed-k compatible LCM theorem to arbitrarily many prime factors in a stretched-log rough squarefree modulus, without a fixed factor-count hypothesis or payment of all phase classes. This is a result about compatible moduli, not all moduli and not fixed-shift squarefree infinitude.

Fix multiplicatively independent rational A,T modulo sign and exclude their supports. A squarefree m is called compatible if A^c≡T modm for some integer c; then D(m)=ord_m A is also the joint order of A,T modulo m, and the phase is unique mod D(m). We count m with all primes q>exp((log x)^ν), 0<ν<1 fixed, m≤x.

## 1. Reciprocal rough compatible mean

For every

    λ < Λ(ν) = { 2ν/3,                         0<ν≤1/2;
                  ν/(ν+1/2+1/(1+2ν)),          1/2<ν<1 },

we have

    Σ_{m≤x squarefree compatible, P^−(m)>exp((log x)^ν)} 1/D(m)
        ≪ x^(1−λ).

In particular Λ(ν)>ν/2 for all 0<ν<1, and Λ(ν)→6/11 as ν→1. This supersedes generic rough reciprocal mean λ<ν/2 for these specific compatible squarefree moduli. No assertion about fixed exponent fibres individually.

Proof: write L0=log x, choose t fixed with 1−ν<t<1 sufficiently close to 1−ν. For any m≤x the number k of distinct primes is ≤L0^(1−ν). Use previous exact marker and phase insertion proof from Part I above, but control truncated divisor sums with

    Σ_{g|L} g^−t = σ_{−t}(L),    log σ_{−t}(L) ≪_{t} L0^(1−t) (loglog L0)^O(1),

uniformly L≤x^{O(1)}. This follows by moving the bounded product of its distinct prime factors to the smallest primes, bounding the Euler product, and partial summation (even the elementary integer sum up to O(L0 log L0) suffices). Let E=exp(O_t(L0^(1−t)(loglog L0)^O(1))). In all insertion estimates the accumulated loss E^k=x^{o(1)}, uniformly k≤L0^(1−ν), because 1−ν−t<0. Fixed constants per step also x^o.

For previously compatible prefix order L and phase c, inserting q∼P with exact order e∼H, matching mod g=gcd(L,e), gives weighted B_1=Σ g/e. Small g≤G: ≤G H^.5 from rank-two inventory. For g>G with t<.5, the short phase marker (exact e, common c modg) bounds number of primes by O(H/√g), and number of e per g by O(H/g); thus large weighted sum ≤H Σ_{g|L,g>G,g≤2H}g^−.5 ≪E H G^{t−.5}. Balance at G=H^{1/(3−2t)}. If t≥.5 use entire marker sum ≤E H (2H)^{t−.5}, no split needed. Separately AP q≡1 mode gives bound B_1≤E P H^{t−1} by counting e multiples g and #g≤2H with divisor sigma. Hence

    B_1≪E min(H^{a(t)}, P H^{t−1}),
    a(t)= .5+1/(3−2t) if t<.5; .5+t if .5≤t<1.

All feasible H≥1, H≤2P; endpoints absorbed. These bounds are uniform in prefix and k. The initial factor sum ≤N/H ≤min(H^.5,P/H). For a k-tuple prime bands P_i, order bands H_i and product Z=∏P_i, take geometric mean over starts exactly as in fixed-k proof. Bracket per factor is

    min(H^.5,P/H) [min(H^{a(t)},P H^{t−1})]^{k−1}.

The insertion crossing point H=P^{1/(a+1−t)} lies at or below P^{2/3}, because a+1−t≥3/2. For k sufficiently large depending only t, the bracket grows up to this crossing and decreases thereafter: the intermediate exponent .5+(k−1)(t−1)<0. Its maximum is ≤P^{(.5+(k−1)a)/(a+1−t)}. Taking 1/k powers gives per prime exponent at most β(t)=a/(a+1−t), dropping the favorable (.5−a) term. For the finite smaller k use the prior fixed-k compatible moment β_k≤5/11≤β(t), with k1 β1=1/3. Thus uniformly all k≤L0^(1−ν) the reciprocal tuple sum is ≤x^o Z^{β(t)}. Here E^k, fixed constants, divisor loss in the small fixed-k cases are all x^o. Sum dyadic prime and order bands and k values: number ≤(O(log x))^{2k+O(1)}=x^o uniformly. For m≤x the product Z≤x and prefix orders L≤(2^k)x=x^{1+o(1)} even if summing all tuples in the dyadic bands; all estimates remain valid. Ordered tuples overcount m harmlessly. Hence total ≤ x^{β(t)+o(1)}. Let t↓1−ν; direct substitution gives 1−β(t)→Λ(ν) as displayed. A strict λ margin absorbs x^o.

The essential new point is that the compatible phase marker lowers insertion multiplicity at shared gcd. We never independently sum all n or c residue classes; the prefix actually determines the phase on its own order.

## 2. Direct inverse-square-root rough moment

The same proof gives

    Σ_{m≤x squarefree compatible, P^−(m)>exp((log x)^ν)} D(m)^(-1/2)
      ≪ x^{B(ν)+ε}

for every fixed ε>0, where

    B(ν)=a_s/(a_s+v),  a_s=1+1/[2(1+2ν)],  v=min(1/2,ν).

In particular B(ν)→7/10 as ν→1, stronger than applying Cauchy to reciprocal mean.

Indeed for s=1/2 small g≤G gives G^.5 H; large g via short marker gives H^1.5∑_{g|L,g>G}g^-1 ≪E H^1.5 G^{t−1}. Balance G=H^{1/(3−2t)}, giving U≤E H^{a_s(t)} with a_s(t)=1+1/[2(3−2t)]. The AP count separately gives E P H^{−v(t)}, where v(t)=min(.5,1−t), since Σ_{g|L,g≤2H}g^-1/2 ≤E (2H)^{max(0,t−.5)}. The initial sum ≤min(H,P/√H). The insertion crossing H=P^{1/(a_s+v)}≤P^{2/3}, as a_s+v≥3/2 (for t≤.5 immediate; for t>.5 set u=1−t and use 1+u+1/(2(1+2u))≥3/2, since u(1+2u)≥u). The bracket endpoint between crossing and P^(2/3) has exponent 1−v(k−1)<0 for sufficiently large fixed k depending t. Thus optimize at crossing, giving per prime exponent ≤a_s/(a_s+v). Fixed smaller k use prior b_k≤.7, and a_s/(a_s+v)≥.7 for 0<t<1 (for t≤.5 numerator ≥7/6 and constant v=.5; for t>.5 v<.5 and a_s≥5/4). Same uniform product and dyadic summation. Let t↓1−ν.

## 3. Actual cofactor concentration improves even inside δ<1/3

For fixed independent signed shift and nontrivial rational residue V|b^n+C, aV≡β modn, j=(aV−β)/n, V≤n^(1+δ), all actual squarefree divisors are compatible. Prior fixed δ<1/3 forced smoothness and ELP strip apply. Use improved λ<Λ(ν), ν near1, and B(ν)+ε near .7. For generic rough divisor d∼P with gcd(d,D)=1, low-D CRT D<4X/P: number of such d≤(4X/P)Σ1/D, so total main plus additive O(XJ P^−λ) by reciprocal bound (no separate fixed-D fibre estimate required). High D≥4X/P: composite modular hyperbola per d, sum over rough compatible d, gives O(X^o[P+J√X P^(B(ν)−1/2+ε)]). Both power-saving if selected d lies between X^α and X^γ with αλ>δ, γ<1, δ+γ(B−1/2+ε)<1/2.

Use adaptive prefix thresholds of Part I above §4, but generic α slightly above δ/λ≈(11/6)δ. Unlike earlier α≈2δ, this may be SMALLER than some fixed-prefix thresholds α_k≈δ/a_k; since a_k>6/11 and λ<6/11, still α>all α_k (if ν<1, λ strictly less). For k≤K crossing use unchanged fixed moments and δ<1/3 as before. For k>K generic γ≤α(1+1/K); in limit ν→1, λ→6/11, B→7/10, require γ<1 and δ+(11/6)δ/5<1/2, holding even for δ<15/41≈.3658. Prior polynomial prime cutoff currently still only δ<1/3, so do not assert actual larger δ. Choose K large fixed and margins small. Therefore off power-saving exceptional rows,

    prod_{q|V, q>exp((log n)^ν)} q < n^(δ+δ/λ+ε),

with stronger λ tending to6/11. For squarefree V, smooth product > n^(1−δ−δ/λ−2ε). Limiting exponent 1−17δ/6; as δ→1/3 this stays >1/18 rather than tending to zero. Furthermore moderate ν endpoint: for any ν with λ<Λ(ν), and fixed δ satisfying strict generic inequalities above, this forces smooth mass below that smaller stretched-log threshold; no assumption H. The interpretation for the actual squarefree private singleton M_r is unchanged. This remains concentration, not contradiction or arbitrary owner exclusion.
