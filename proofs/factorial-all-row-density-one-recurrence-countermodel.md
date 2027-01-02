# All-row bad countermodel with exact low valuations and density-one factorial recurrence

2 January 2027. This is a precise negative result about a *relaxed* factorial sequence, not a counterexample concerning actual n!+c. It strengthens the previous local block and globally divisible-chain CRT models by covering every sufficiently large physical row, at the cost of losing exact divisibility/recurrence at sparse block boundaries.

Fix nonzero integer c, any fixed A>1, and any fixed integer target depth e≥2. There exists a positive integer sequence F_n with the following properties for every sufficiently large n:
- v_q(F_n)=v_q(n!) for every rational prime q≤n, and F_n/n! is one prime K>n^{A} (different blocks may choose different K).
- log F_n / log n!→1, indeed log(F_n/n!)=O_A,e(sqrt n log n).
- Every n has a selected actual exterior prime n^A≤p_n≤C_A n^A with exact v_(p_n)(F_n+c)=e, not merely a congruence approximation.
- F_(n+1)=(n+1)F_n except O(sqrt X) transitions n≤X.
It therefore has no squarefree row at all after its starting index; density-one exact factorial recurrence, exact low-prime valuations, and asymptotically correct logarithmic size are collectively insufficient, even with only a single exterior multiplier prime.

Proof: partition sufficiently large consecutive integers into blocks N≤n<N+H, H=floor(sqrt N), with next start N+H. For each block choose H distinct primes p_n in ( (2N)^A, 2(2N)^A ], possible by PNT since A>1. In particular p_n>N+H, p_n∤c n!, and p_n/n^A lies within fixed positive constants. The congruence
   K n! ≡ −c + p_n^e mod p_n^(e+1)
is a reduced residue class for K modulo p_n^(e+1). Choose one further prime r in (8(2N)^A, 16(2N)^A] and impose K≡floor(4(2N)^A)+1 mod r, another reduced class since its residue lies strictly between 0 and r. CRT gives a reduced class modulo M=r∏_n p_n^(e+1). Apply the classical Linnik least-prime theorem: there exists prime K in that class with K≤C M^L for absolute constants C,L. The extra r congruence ensures K>floor(4(2N)^A), so K is exterior to the whole block and larger than all its marked owner primes. The log bound is
   log K ≤ O_A,e(H log N)=O_A,e(sqrt N log N).
Define F_n=K n! throughout this block. All low-prime valuations are literally correct since K>n. The congruences force exact p_n-depth e of the actual relaxed integer F_n+c, and at all internal transitions the ordinary factorial recurrence holds exactly. Block lengths ≥c sqrt n mean O(sqrt X) boundaries up to X (e.g. each dyadic interval [Y,2Y] has O(sqrt Y) blocks). The size bound is uniform throughout every complete block, giving the required relative asymptotic.

Important distinction from the earlier globally divisible model: we deliberately start the next block immediately at N+H, choosing a fresh K, not waiting until n reaches the old K. Unless the multipliers happen to agree (which is not needed), the transition from old to new block need not preserve divisibility F_n|F_(n+1). Thus the result cannot refute a proof that uses the exact recurrence or divisibility globally at every transition. The former globally divisible model retained those stronger global divisibility/valuation features but only had arbitrarily long bad blocks separated by uncontrolled gaps. This variant trades that feature for a complete all-row bad sequence and density-one exact recurrence. No generic actual n! squareowner rarity or Erdős #1102 closure follows.
