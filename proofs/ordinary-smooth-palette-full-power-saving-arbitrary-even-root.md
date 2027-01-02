# Ordinary smooth-predecessor palette and full power-saving parity-kernel exceptions for powers of two

**Theorem.** Fix b=2^v with integer v≥1 and signed nonzero integer c. Let d0=0.336767575 and fix any 0<γ<exp(d0) (approximately 1.4004). Invoke the two named 2026 theorem inputs explicitly listed below. Then for some κ>0, there are O_{b,c,γ}(X^(1−κ)) integers n∈(X,2X] for which the true parity kernel of b^n+c is at most (2X)^γ. Consequently the same power-saving exception bound holds for all actual representations

    b^n+c=A^(2j) H,   A≥2, j≥1, 1≤H≤(2X)^γ,

with arbitrary integer A and unrestricted support. In particular the bound includes exact squares. The count is genuinely power-saving on all integer rows, including nonhomogeneous shifts c, and therefore on prime rows as well. This strengthens the prior zero-rich arbitrary-root density-one theorem in this smaller exponent range; it does not establish arbitrary squareowner exclusion or squarefree-infinitude.

## 1. Named primary inputs and construction of one ordinary palette

Use as named published/preprint mathematical inputs, not reproduced here:
* Vitaliy Ogarko, "More than one third of primes are non-Wieferich", arXiv:2612.36233v2 (24 Dec 2026), primary abstract and paper https://arxiv.org/abs/2612.36233v2, reporting lower natural density >0.336767575 of primes with 2^(p−1) not congruent 1 mod p². The v2 abstract also reports a Lean 4 formalization; this corollary is not itself formalized.
* OpenAI, "The Poisson–Dirichlet law for prime predecessors", 24 September 2026, primary source at https://github.com/openai/math/tree/main/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026 , Theorem 1.1 and its Dickman consequence: for every fixed θ∈(0,1), the natural proportion of primes q≤Q with P⁺(q−1)>Q^θ tends to 1−ρ(1/θ). For θ>1/2 this is −log θ. This is the unrestricted theorem, not the separately extended conditional AP version.

For b=2^v, all sufficiently large primes ordinary for base 2 are ordinary for b: LTE gives v_q(b^(q−1)−1)=v_q(2^(q−1)−1)+v_q(v), and the latter added term vanishes outside the fixed primes dividing v. Thus ordinary primes for b have lower natural density at least d0. Here ordinary means v_q(b^ord_q(b)−1)=1, equivalent by LTE to v_q(b^(q−1)−1)=1.

Choose θ>exp(−d0) and 1<A<1/θ so that γ<A; possible since γ<exp(d0). Write L=log X, Q=L^A. The intersection of ordinary and smooth-predecessor primes q≤Q has lower proportion at least d0+log θ+o(1)>0, by subtracting the entire nonsmooth population; no independence hypothesis is used. Fix small constant a>0 and discard q<aQ: by PNT their count is at most (a+o(1))π(Q), so choosing a less than half the positive gap leaves a palette of t≫Q/log Q ordinary primes in [aQ,Q], all with P⁺(q−1)≤Q^θ. This avoids assuming that a lower natural density automatically supplies the same lower proportion on each dyad. Omit the finitely many q|bcv.

The period P=lcm(q−1) has log P ≤π(Q^θ)log Q≪Q^θ=o(L), and for all large X every palette q exceeds Q^θ, hence q∤P. Therefore all row residues are frozen modulo P and the physical lifted integer phases in the zero-heavy regime below remain free mod q.

## 2. Nonzero ordinary palette and quadratic large sieve

For each row write N=b^n+c=T z² with true parity kernel T positive squarefree and z≥1. Take B=ceil((2X)^γ). For any fixed n residue a0 modulo P, its zero set among palette primes is fixed. If at least t/4 of the coordinates are nonzero, retain all of them. On these q the actual T is a unit and its quadratic character is the prescribed value of N.

Split T=2^u T0 with u∈{0,1}, T0 odd squarefree. For each parity u, the odd squarefree T0 character prescriptions at the retained q are still fixed and nonzero (divide the known signs by χ_q(2)^u). Form all products d of k distinct retained q, with k=floor(log B/log Q). Each d≤B is odd squarefree; their primitive quadratic symbols are the products of the individual signs. There are

    G≥binom(floor(t/4),k), 
    log G≥ [γ(1−1/A)+o(1)] L,

because k=(γ/A+o(1))L/log L, t≫L^A/log L, and log(t/k)≥(A−1+o(1))log L. The classical quadratic large sieve of Heath-Brown ("A mean value estimate for real character sums", Acta Arith. 72 (1995), 235–275) in odd squarefree variables implies for the set S of possible T0≤B, for every fixed η>0,

    G |S|² ≪_η B^(2η) (2B)|S|,

since for each product d the symbol sum over S has magnitude |S|. Thus |S|≤X^{γ/A+O(η)+o(1)}. Choose η sufficiently small that γ/A+O(η)<1. Sum over P=X^o(1) exponent classes and the two parity values: the same fixed power saving holds.

For a fixed T, its actual row multiplicity in (X,2X] is at most four for large X, uniformly T≥1. Indeed z=T^(−1/2)b^(n/2)+O_c(T^(−1/2)b^(−n/2)). If two exponents n2>n1 of the same parity are in one subblock with n2≤1.5n1, the difference z2−b^((n2−n1)/2) z1 is integral and O_c(b^(n2/2−n1))=o(1), hence zero, implying c=b^(n2−n1)c, impossible. Use two subblocks of ratio≤1.5 and two parities. Therefore the nonzero-class count is O(X^(1−κ1)).

## 3. Zero-heavy ordinary palette: exact lifted congruences

For a fixed remaining class a0 mod P, at least 3t/4 palette primes divide N for every n in the class. Assume T≤B. At most log B/log(aQ)=O(L/log L)=o(t) of the palette primes divide T. Thus at least t/2 ordinary zero coordinates must divide N to even positive valuation, in particular q²|N.

For each ordinary zero coordinate q, write n=a0+jP with any integer j (choose a0≥0). Because ord_q b|P and q∤P, ordinary LTE gives b^P≡1+q u_q mod q² with q∤u_q. Thus b^(a0+jP)+c≡b^a0+c+j q u_q b^a0 mod q², valid also for negative j by inversion. Since q|b^a0+c and the coefficient of j/q after dividing by q is a unit mod q, exactly one residue j mod q gives q²|N.

Choose fixed 0<δ<1/2 and k0=floor((1−δ)L/log Q), which is o(t) because A>1. Each actual candidate n in this class satisfies at least binom(floor(t/2),k0) subsets of k0 of the prescribed congruences. Count all subsets of the entire palette, at most binom(t,k0). For any such subset (with no nonexistent congruences counted if it includes nonzero q), CRT gives at most one j residue modulo d=product q, where d≥(aQ)^k0=X^(1−δ+o(1)). The number of j in the physical interval is at most X/(P d)+1. Dividing the total double count by the guaranteed binomial multiplicity yields

    #candidate rows in class
       ≪ [binom(t,k0)/binom(floor(t/2),k0)]
              [X/(P (aQ)^k0)+1]
       ≤ X^o(1) [X^(δ+o(1))/P+1].

Here the binomial ratio is exp(O(k0))=X^o(1), since k0=o(t). Sum over all P classes to get O(X^(δ+o(1))+X^o(1)), a power saving. This uses no estimate on correlation of Wieferich primes or independence of local conditions: the palette is ordinary by explicit intersection, q∤P by smoothness, and the lifts are exact.

Combine both branches to prove the theorem. For A^(2j) H, the true kernel T is precisely the parity kernel of H and ≤H, so all even-depth roots, prime or composite, are included. The cofactor itself need not be squarefree and no separate depth cap is needed. This proof does not exclude arbitrary odd-depth roots or arbitrary large parity kernels.

## 4. Larger cutoff on positive density of doubly logarithmic scales

Ogarko v2 also gives lower weighted density d_w=0.4745826489 with weight (log q)/q. By partial summation, if A(Q) counts ordinary primes ≤Q and f(Q)=A(Q)/π(Q), then

    Σ_(q≤Q ordinary) (log q)/q
      = A(Q) log Q/Q + ∫_2^Q A(t)(log t−1)/t² dt
      = ∫_(log 2)^(log Q) f(e^y) dy + o(log Q).

The last equality uses PNT, the bounded function f∈[0,1], boundary O(1), and the lower-order integral with factor 1/log t. As before for b=2^v the finite possible exceptional q|v do not affect either density. Thus the liminf mean of f(e^y) over y≤Y is ≥d_w. For any fixed 0<d'<d_w, the measurable set of scales y with f(e^y)≥d' has lower Lebesgue density at least (d_w−d')/(1−d')>0: otherwise integration bounding f by d' outside the set and 1 inside would contradict the mean.

For every fixed γ<exp(d_w) (approximately 1.6073), choose d'<d_w such that γ<exp(d'), then θ>exp(−d') and 1<A<1/θ with γ<A. At every sufficiently large good scale Q=e^y just found, the same smooth ordinary palette proof applies with d' replacing d0, since the PD smoothness frequency holds at all sufficiently large Q. Set X=exp(Q^(1/A)). The scales loglog X=y/A have positive lower Lebesgue density, and on these scales the full O(X^(1−κ)) arbitrary-root parity-kernel exception bound holds for this larger γ, with uniform constants throughout the good scales. This is a statement on a positive lower density of doubly logarithmic scales, not on all X or even a positive density of integer rows over the whole line.

## 5. Uniform moving signed shifts and menus

The palette depends on b and X only. In section 1 omit q|b v, but need not omit q|c: a zero coordinate q∤b automatically has q∤c, and nonzero coordinates at q|c cause no difficulty. Thus the entire palette and character/lift counts are uniform over all nonzero signed integers c. The sole size dependence is the four-row multiplicity in section 2: if log max(2,|c|)≤ε_b X with fixed ε_b<log b/8, then b^n+c>0 and the approximation error there is O(|c| T^(−1/2)b^(−n/2)) with an absolute constant. Comparing two rows as before gives error ≤O(exp(ε_b X)b^(−X/4))=o(1) uniformly. Hence the same multiplicity and exceptional estimate O(X^(1−κ)) hold separately for every such moving c. One may union any prescribed shift menu of at most X^β elements with β<κ, obtaining O(X^(1−κ+β)), still power-saving. The same statement applies on the good scales of section 4. This does not require the shifts to be pairwise distinct except for menu counting, nor any distribution of ordinary primes conditional on shifts.

## 6. The larger cutoff holds uniformly at every scale

2 January 2027 strengthening. The preceding Section 4 can be replaced by an all-scale power-saving result, with cutoff
```
γ < exp(1−R/I) = 1.607334...,
R=1957/576−(169/144)log 2−0.182568−109/2520,
I=50/11−2/35.
```
In particular it holds for every γ<exp(0.4745826489) on **all** integer and prime exponent scales, not merely a positive lower density of doubly logarithmic scales. The small difference between the two constants is immaterial.

The additional named input is Ogarko v2 Proposition 7.1 (equations 7.1–7.3, [primary source](https://arxiv.org/html/2612.36233v2)), the pre-averaging determinant inequality
```
F(t)=max(0,min(11t/12−1,t/3,1−t/12)),
Σ_{q Wieferich} F(q/m) log q ≤(R+o(1))m.
```
The function F is supported in [12/11,12], with maximum 4/5 and integral I. Fix θ>exp(R/I−1), with θ<1 and choose A such that γ<A<1/θ, A>1. Such θ,A exist by the stated cutoff. Use PNT and the named PD law to calculate natural prime density d=1+log θ for D={q : log P⁺(q−1)/log(q−1)≤θ}; here θ>1/2, so this is the Dickman consequence. Its weighted localized count is (dI+o(1))m for the weight F(q/m) log q, by fixed proportional interval PNT and step-function approximation. Subtract the Wieferich upper bound and obtain (dI−R−o(1))m ≫m weighted mass on D∩ordinary. With m=floor(Q/12), Q=(log X)^A, it implies ≫Q/log Q ordinary primes q∈[aQ,Q] for some fixed a>0, for every sufficiently large Q. Omit fixed q|bv. All remaining q satisfy P⁺(q−1)≤(q−1)^θ≤Q^θ.

This supplies exactly the palette of Section 1 with the enlarged γ range, at **every sufficiently large X**. Sections 2 and 3 are unchanged: log lcm(q−1)=o(log X), q∤P, and t≫Q/log Q; both quadratic character and exact lifted congruence counts have fixed power savings. Section 5's uniform moving-shift condition and prescribed polynomial-size menu extension follow as before. The result is a partial exclusion of near-perfect-power rows, not the generic fixed-shift squarefree-infinitude theorem. The named preprint inputs are not independently reproved.
