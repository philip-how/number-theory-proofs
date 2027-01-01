# Bilinear modular-hyperbola bridge for actual rational-residue divisors
1 January 2027. Replaces the crude additive j-count in actual prime-divisor CRT by a short modular hyperbola bound. Improves forced smoothness range from δ<1/5 to δ<1/3. Also improves rough radical concentration for polynomial small actual divisors using composite moduli. This is a new bilinear step, still not unrestricted high owner exclusion.

## 1. Elementary asymmetric shifted hyperbola
Let integer d≥2, shift c mod d, nonzero residue a mod d with gcd(a,d) bounded by a fixed constant. Suppose 1≤K≤d, j∈[1,J], k∈[0,K−1] and
    j(k+c)≡a mod d.
If d, J and K are at most fixed powers of a large parameter X and d≥X^κ fixed κ>0, then uniformly
    # pairs ≪ X^o(1) (1+J sqrt(K/d)).                    (H)
Proof: put T0=ceil(sqrt(d/K)); by Dirichlet pigeonhole there exists integer 1≤t≤T0 with least absolute residue u of t c modd satisfying |u|≤d/T0 (harmless absolute constant). As K≤d, T0 K +d/T0≪sqrt(d K). Multiply congruence by t:
    j(t k+u)=t a0+ℓ d
for an integer ℓ and any fixed representative a0 of a modulo d. The left absolute value is O(J sqrt(dK)), hence there are O(1+J sqrt(K/d)) possible integer products. Since gcd(a,d) is bounded and t≤T0≤sqrt d+1, for sufficiently large d none of these products is zero (d∤t a). For each product 0<|R|≪X^O(1), positive j is a divisor of |R|; standard maximal divisor bound gives X^o(1) choices. Then k uniquely determined (t≠0). Works for composite d too, with no need t invertible. This is the one-shift asymmetric modular hyperbola argument; we prove it directly rather than invoke general short-interval results.

Actual congruence application: if n in a dyad X<n≤2X obeys A^n=T modulo actual d, write n=n0+D(d) k in its unique phase class, k starts at 0 and K≪1+X/D. If gcd(d,D)=1 and jn+β≡0 modd, dividing by D gives j(k+c)≡a modd with c=n0 D^(-1), a=−β D^(-1), gcd(a,d)≤|β| fixed. For D≤X and D≥2X/d, K≤d for large d (choose the exact number of phase representatives); then (H) gives
    # (n,j) ≪ X^o(1) (1+J sqrt(X/(d D(d)))).
If there is no phase, count zero. If D>X, K≤1 and actual one n; equation gives at most one j if J<d/g, but our applications have D≤d<X. Small D below 2X/d use ordinary CRT count.

## 2. Improved polynomial actual divisor smoothness
In the setup of [the previous polynomial-height divisor note](actual-rational-residue-polynomial-height-factor-mass.md), fixed b≥2, signed coprime |C|>1, A=b,T=−C, actual V|N_n=b^n+C with nontrivial fixed rational residue aV≡β mod n with aV≠β (fixed integer a≥1 and nonzero β). For every fixed 0<δ<1/3 and ε>0, on all but O(X^(1−κ)) integer n∈(X,2X] (some κ>0), every such V≤n^(1+δ) has all prime factors q≤n^((3/2)δ+ε). Fixed finite rational menu uniform. This improves δ<1/5 to δ<1/3.

Proof: actual j=(aV−β)/n∈[1,J] with J=O(X^δ), V≫X. Choose tiny positive ε0,ε1,ε2 so Y=X^((3/2)δ+ε0) < X^(1−δ−ε1) < X^(1−ε2), and exponent margins below hold. This is possible δ<1/3, in particular 2.5δ<1. For primes q dividing V, D(q)=ord_q(A) equals joint rank-two subgroup order as T=A^n modq; q>D(q), gcd(q,D(q))=1. For Y<q≤X^(1−δ−ε1), the old CRT count gives power-saving
    J X^(1−δ−ε1) + XJ Σ_{q>Y}1/(qD(q))
     ≪ X^(1−ε1)+X^(1−(2/3)ε0).

For high intermediate dyads P≤q<2P with P between X^(1−δ−ε1)/2 and X^(1−ε2), split small joint orders D<4X/P and the rest. The rank-two inventory counts small D primes per band at most O((X/P)^(3/2)) (fixed small H handled harmlessly). Their ordinary CRT additive cost is
    O(J (X/P)^(3/2)) ≤ X^(2.5δ+1.5ε1+o(1))=o(X)
with power margin. Their main CRT component ≤XJ Σ_{q>Y}1/(qD) up to endpoint constants, already power-saving.

For D≥4X/P, actual n phase modulo D has K≪X/D+1 and K≤q (since q≥P and D≥4X/P). For each q the hyperbola bound (H) applies, since q prime and q∤β fixed; sum gives
    O(X^o(1) [P + J sqrt(X/P) Σ_{q∼P} D(q)^(−1/2)]).
Rank-two inventory yields
    Σ_{q∼P}D(q)^(−1/2) ≪ P^(2/3)
by splitting D≤P^(2/3) (dyad H count O(H^1.5), weight H^−.5) and the rest (≤P primes, weight≤P^−1/3). Thus total
    ≪ X^o(1) [P + J X^1/2 P^1/6]
    ≪ X^(1−ε2+o(1))+X^(δ+2/3+o(1)).
This is power-saving for δ<1/3. Sum logarithmically many dyads, absorb constants.

Finally q>X^(1−ε2) implies complement m=V/q≪X^(δ+ε2); actual marker A^(a m−β)=T^j modq nonzero, log height O(m+j+1). Sum q counts over m,j to get O(X^(3δ+2ε2+o(1))) triples, each determines n uniquely. Again power-saving by tiny ε2. Thus all q>Y excluded except power-saving row count. Converting X to n with ε0<ε proves theorem.

### Actual mass consequences
If Ω(V)≤k fixed, the smoothness gives V≤n^(k((3/2)δ+ε)), contradicting V≫n whenever δ<min(1/3,2/(3k)). Therefore on relative-density-one prime and all integer rows
    V>n^(1+min(1/3,2/(3k))−ε')
for every fixed ε'>0. In particular Ω≤2 yields n^(4/3−ε') (previously 5/4), Ω≤3 yields n^(11/9−ε') (previously 6/5), and prime-power V still independently has n^(3/2−ε') from marker theorem. At prime original +3 row r on mismatch AP, V=M_r nonprivate mass; if true singleton repeated owner is private then all M factors SIMPLE, and these bounds apply to its actual simple mass when Ω bounded. Also any small M≤r^(1+δ), δ<1/3, has forced very smooth factors and ≥1/((3/2)δ+ε)−o(1) distinct simple factors in that branch. No assumption that Ω is generically bounded.

## 3. Rough RADICAL concentration with bilinear composite counting
Combine §1 with the rough mean of [the rough joint-order mean theorem](rough-joint-order-polynomial-saving-actual-smooth-mass.md). Fix ν∈(0,1) and λ<ν/(3/2+ν). For an actual V≤n^(1+δ), with
    δ<1/3,
    δ/λ +1.5δ < min(1,(1−2δ)/(1−λ)),                (R)
we retain exactly the same rough-radical conclusion as that note:
    ∏_{q|V, q>exp((log n)^ν)} q < n^(δ+δ/λ+ε)
on density-one rows, power-saving exceptions. Condition (R) improves the earlier α additive restriction; as ν→1 and λ→2/5, it allows δ<5/22≈.22727 rather than 1/5.

Proof: use improved smoothness §2, strip G=gcd(rad V,φ(rad V))≤X^(δ+ε0) by ELP as before (candidate V≤X^(1+δ), fixed coefficients row multiplicity X^o). If rough radical too large, select d actual rough squarefree independent divisor with
    X^α≤d≤X^γ, γ=α+1.5δ+ε0,
    δ/λ<α<δ/λ+small ε, γ<min(1,(1−2δ)/(1−λ)).
Here d primes>Y=exp((log X)^ν), gcd(d,D(d))=1. Rough fixed-exponent theorem gives O(P^(1−λ')) candidates d≤2P for each fixed exponent D, with λ'>λ chosen inside allowed range. Rough reciprocal mean gives Σ_{d≤2P,rough}1/D(d)≪P^(1−λ). These hold uniformly if P≤X^γ<X, because Y≥exp((log(2P))^ν) for sufficiently large X.

For small D(d)<4X/P in dyad P≤d<2P, ordinary CRT additive cost summed over exponents and j is
    O(J (X/P) P^(1−λ')) ≪ X^(1+δ) P^(−λ'),
power-saving by αλ'>δ. Main CRT cost ≤XJ Σ1/(dD)≪X^(1+δ)P^(−λ), also saving. For all larger D, §1 composite hyperbola applies because gcd(d,D)=1, β fixed; K≤d and d≥X^α. Sum using Cauchy–Schwarz
    Σ_{d∼P,rough} D(d)^(−1/2)
      ≤(O(P)· O(P^(1−λ)))^(1/2) ≪ P^(1−λ/2).
Thus high-order rows ≤X^o(1)[P + J X^1/2 P^((1−λ)/2)], power-saving by γ<1 and δ+1/2+γ(1−λ)/2<1. Sum dyads. This proves the rough radical threshold. For squarefree V, its smooth part again has size ≥n^(1−δ−δ/λ−2ε). At δ→5/22, λ→.4, that exponent ≈1−(5/22)(1+2.5)=9/44>0. Under the additional unproved rank-two prime mean-index hypothesis H: Σ_{q≤Y}1/D(q) ≪ loglog(3Y), the small-prime logmass o(log n) contradiction now extends polynomial simple-cofactor lower to n^(27/22−ε) on relative-density-one prime rows. This last conditional claim does not establish H and is not a GRH assertion. For arbitrary non-squarefree V, the powerful-part stripping cost2δ still limits that conditional corollary, as previously.

Unrestricted high squareowner arbitrary residue remains open. The bilinear argument is a genuine additive-term saving in actual divisor incidence, but generic smooth-number savings remain only subpower, and the theorem does not control arbitrary V beyond its stated polynomial cap.
