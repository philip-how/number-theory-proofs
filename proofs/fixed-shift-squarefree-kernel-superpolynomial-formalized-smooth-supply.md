# Superpolynomial squarefree kernels for fixed shifted powers and rational binary exponentials, from formalized arbitrary smooth-predecessor supply

2 January 2027. This is a theorem about actual squarefree kernels, not squarefree terms or a resolution of Erdős #1102. The named smooth-predecessor input has a public formalization; the source and author-recorded successful verification were inspected, not independently rebuilt here.

**Theorem.** Fix integers b>d≥1, a>0, c≠0. Set u_n=a b^n+c d^n and let sf(|u_n|) denote the positive squarefree kernel for nonzero terms. For every fixed C>0, sf(|u_n|)>n^C on a set of relative density one both among positive integers and among prime exponents. For each fixed even depth h≥2, the number of n in [X,2X] with actual |u_n|=H p^h (p prime, H positive integer ≤n^C) is O(X^(1−κ)), for some κ>0 depending on the fixed parameters. In particular this applies to 2^n±c for every fixed nonzero integer c (choose d=1, a=1). No claim of an explicit uniformly growing exponent is made.

## 1. Named input, with exact formalization references

The arbitrary smooth-shifted-prime supply of OpenAI's [Weighted Dilation Graphs, Smooth Shifted Primes, and Totient Fibers](https://github.com/openai/math/tree/main/preprints/Weighted-Dilation-Graphs-Smooth-Shifted-Primes-and-Totient-Fibers-September-24-2026) has a public Lean formalization in Yao Xu's [totient-fibers-lean4 v1.0.0](https://github.com/cadamcat/totient-fibers-lean4/tree/v1.0.0), commit dfce35707a67fce7362cb2bd95af8b80a0b0373e. Specifically:
- [Erdos821/Supply.lean](https://github.com/cadamcat/totient-fibers-lean4/blob/v1.0.0/Erdos821/Supply.lean), blob f69b9e229635324ac6dde085cf92254c8082a3f5, defines smoothShiftedPrimes δ x as primes p in (floor(2x), floor(5x)] with every prime divisor q of p−1 satisfying q≤x^δ. SmoothShiftedPrimeSupply says for every 0<δ<1/4 and every σ>0, eventually x^(1−σ)≤card.
- [Erdos821/Final/Assembly.lean](https://github.com/cadamcat/totient-fibers-lean4/blob/v1.0.0/Erdos821/Final/Assembly.lean), blob 8216cca9bc541c22efbe3c50e3c699f99a85edb8, explicitly proves theorem supply : Erdos821.SmoothShiftedPrimeSupply := Erdos821.Blueprint.supply_of_package_interfaces packageInterfaces and uses it to obtain Final.statement.
- [Erdos821/Theorem.lean](https://github.com/cadamcat/totient-fibers-lean4/blob/v1.0.0/Erdos821/Theorem.lean), blob 0d4c86cc63e1fc44e506a7fa688ea4bdbcaf0623, gives the final erdos_821 := Final.statement.
- [Verification record](https://github.com/cadamcat/totient-fibers-lean4/blob/main/docs/verification.md), inspected blob 6a4f16a3c04bd89b04d83fa8e2c329a88736099d, reports fresh-clone v1.0.0 Lake build success (9940 jobs), axioms of Erdos821.erdos_821 only propext, Classical.choice, Quot.sound, leanchecker --fresh Erdos821.Theorem success, and comparator acceptance by nanoda and Lean. Those are the author's recorded results; this note does not report its own complete kernel replay, nor does it claim the corollary below is itself formalized.

Thus for any fixed δ in (0,1/4), σ>0, all sufficiently large Q have t≥Q^(1−σ) primes q in (2Q,5Q] whose q−1 is Q^δ-smooth. No arithmetic progression or algebraic splitting refinement is assumed.

## 2. Residue palette and zero-rich count

Choose α>max(1,C), e.g. 2C+2; choose σ>0 sufficiently small so α(1−σ)>1 and C(σ+1/α)<1. Fix δ<min(1/4,1/α). Set Q=(log X)^α. Discard primes dividing 2abcd from the above palette (eventually none). Let M be the lcm of all positive integers at most 5Q supported on primes ≤Q^δ. Then log M ≤ π(Q^δ) log(5Q)=O(Q^δ)=o(log X), by the elementary prime-counting bound. Every q−1 divides M, so the full residue profile of u_n modulo the palette is fixed by n mod M. In particular M=X^o(1).

Call a row zero-rich if ≥t/2 palette primes divide u_n. Two rows with common zeros at s primes have their product dividing b^g−d^g, where g is the nonzero difference of exponents (cancel unit coefficients and bases). Hence g≥s log(2Q)/log b. Among any five zero-rich rows, the sum of their zero-set sizes is at least 5t/2. The sum of pairwise intersections is at least 2t (by convexity, or binomial(j,2)≥j−1 for j≥1 giving ≥3t/2); in particular some pair shares at least t/10. Therefore any interval of length less than t log(2Q)/(10 log b) contains at most four zero-rich rows. Their total in [X,2X] is O(1+X/(t log Q))=o(X/log X). This deterministic argument does not assume equidistributed exponents and also works when restricting to prime exponents.

## 3. Candidate count by the quadratic large sieve

Set B=(2X)^C. For each non-zero-rich class retain a set S of t'≥t/2 primes where u_n mod q is nonzero. For an actual squarefree kernel T≤B, u_n=T y² for all sufficiently large n (since b>d, a>0). Each retained q has Legendre symbol (T/q)=(u_n/q) a fixed sign. Split T=ε A where ε∈{1,2} and A odd squarefree, and absorb (ε/q) into the fixed signs s_q. Take k=floor(log B/log(5Q)) and G=binom(t',k); for large X, k≤t'/2. Let D=(5Q)^k≤B. For each squarefree product m of k distinct retained primes, assign coefficient c_m=product of corresponding s_q. For every candidate A the sum over these m of c_m (A/m) equals G, since each individual term is 1.

Use Heath-Brown's quadratic large sieve for odd squarefree variables (the real-character large sieve), with Jacobi reciprocity splitting residue classes modulo 4 if needed:
    sum_(A≤B, A odd squarefree) |sum_(m≤D,m odd squarefree) c_m (A/m)|² ≪_η (BD)^η(B+D) sum_m|c_m|².
Consequently the candidate count per class, summed over both ε, is O_η(B^(1+2η)/G). By binomial lower bound G≥(t'/k)^k,
    log G ≥ [C(1−σ−1/α)−o(1)] log X.
Therefore there are at most X^[C(σ+1/α)+2η C+o(1)] candidates per profile. Take η sufficiently small so exponent <1. This is a power saving even after multiplying by M=X^o(1).

## 4. Uniform actual multiplicity

A candidate T must not be counted as one row without an injectivity argument. The existing checked [binary recurrence argument](nondegenerate-binary-recurrence-squarefree-kernel-quadratic-large-sieve.md), §1, gives exp(O(1+ω(T))) possible n per T by the Evertse–Schlickewei–Schmidt uniform S-unit theorem. For completeness, split n=2j+s with s=0 or 1; let ξ=√(T a b^s). In Q(ξ) the elements U±=Ty±ξ b^j have product T c d^n, both are integral outside primes dividing 2Tabcd, and their difference 2ξ b^j is a unit there. Thus U+/(U+−U−) and −U−/(U+−U−) are S-units summing to 1. Their S-unit rank is O(1+ω(T)); the uniform finite-rank two-variable theorem gives exp(O(1+ω(T))) solutions. Each computes y/b^j, and the equation determines (d/b)^(2j), which is injective. Uniformly T≤B, this is X^o(1). Combining with §3, all non-zero-rich rows with T≤n^C number O(X^(1−κ)). Adding §2 gives o(X/log X) bad rows, proving both integer and prime density-one statements (dyadic summation, PNT).

For actual |u_n|=H p^h at fixed even depth, exponential growth and H≤n^C imply p>5Q for large X. Every palette zero must therefore divide H; there are at most log H/log(2Q)=o(t) of them. Such rows are non-zero-rich, and their true parity kernel divides H, so the good-class power-saving applies with no zero-rich contribution.

## Scope

For each fixed C this is a superpolynomial-in-density sense: a diagonal argument gives an unspecified function tending to infinity for the exponent on some density-one set, not an explicit uniform growing rate. Arbitrary intermediate/high-cofactor squareowners are not excluded. The theorem neither establishes nor refutes squarefree infinitude for any fixed shift; it is an actual small-kernel elimination on a much larger scale than a fixed polynomial cap. Arbitrary algebraic conjugate roots require a splitting palette not supplied by the cited formal theorem, and odd power kernels do not follow from the quadratic sieve. No novelty-priority or independent human peer-review claim is made.
