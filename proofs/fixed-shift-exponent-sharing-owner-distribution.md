# Uniform distribution of exponent-sharing squareowners for arbitrary fixed coprime shifts

1 January 2027. Extends the homogeneous inherited index-factor analysis to any fixed signed integer shift, including the original +3, but only for actual owners dividing the exponent n. The unpaired p∤n high-tail branch is untouched.

Fix a≥2 and nonzero integer c with gcd(a,c)=1, and N_n=a^n+c (nonzero for n≥1 by coprimality). Define
    J_c(n)=∏_{p|n,p²|N_n} p^v_p(n).
This is the actual exponent part supported on squareowner primes, not the full square-root part of N_n; it divides n. Let ρ=2/3 when |c|>1 and ρ=1/2 when |c|=1. Then unconditionally, uniformly X≥1,
    X^−1 # {n≤X:J_c(n)>Z}
       ≤ exp(−(sqrt(ρ/2)−o(1)) sqrt(log Z loglog Z))       (1)
as Z→∞ (constants depending fixed a,c). For homogeneous ±1 the stronger Kim tail in the preceding companion can supersede (1). For independent odd shifts e.g. +3, coefficient 1/√3 derives from genuine rank-two inventory. Moreover the joint profile of ACTUAL e-th-root factors supported on primes dividing n, for all e≥2 simultaneously, has a total-variation limiting law from the profinite Haar exponent. This joint law does not assume any bound on the native Wieferich set.

## 1. Actual owner phase, index divisibility and a power-saving rounding bound

For odd p∤ac put d_p=ord_p a, w_p=v_p(a^{d_p}−1). A square contact is either empty or one residue class modulo ord_(p²)a, by cyclicity of the generated subgroup. Intersecting with p|n is either empty or one residue class modulo lcm(p,ord_(p²)a)=p d_p (ordinary lifted order is p d_p, native is d_p). Every such p has −c in <a> modulo p; for |c|>1 multiplicative independence follows from gcd(a,c)=1 and both bases nontrivial. Thus these supporting p have joint rank d_p, and the rank-two prime dyad collision bound yields
    Σ_{p>Y, supporting}1/(p d_p) ≪_(a,c) Y^−2/3.
For completeness in dyad p∼U, ranks≤H have count O(H^{3/2}/log(2H)) by collision among O(H) monomials a^i(-c)^j with each exponent O(√H), integer difference heights O(√H), actual p≥d_p. Dyadic sum reciprocal over ranks≤U^(2/3) gives O(U^(1/3)) and divide U; larger ranks trivially give ≤U^−2/3. Sum prime-height dyads. For |c|=1 use the rank-one inventory from primes dividing products of a^d−1, yielding exponent 1/2. The fixed p=2 is harmless, omitted from large-height bounds.

The +1 rounding per prime is not summed all the way to X. For Y<p≤X^(2/3), summing the exact phase count gives
    ≪_(a,c) X Y^−ρ+O(X^(2/3))
rows with such an exponent-sharing squareowner. For p>X^(2/3), write n=p k, 1≤k<X^(1/3). Fermat reduction gives a^(pk)+c≡a^k+c modp, so p divides the earlier actual nonzero integer N_k. Its log absolute height ≤C_(a,c) k implies at most O_(a,c)(k/log X) such p, since each exceeds X^(2/3). Summing over all k yields O_(a,c)(X^(2/3)/log X) pairs, hence rows. This uses only first-power N_k divisibility, and no height guess on the squareowner. Consequently, uniformly all X,Y≥3,
    X^−1 #{n≤X: some p>Y divides J_c(n)}
       ≪_(a,c) Y^−ρ+X^−1/3.                              (2)
If Z>X then (1) is vacuous; otherwise X^−1/3≤Z^−1/3, negligible at our tail scale.

There is also a direct depth-sensitive arithmetic distinction: if p|n and p²|N_n, then c is itself p-Wieferich, since a^{n(p−1)}≡1 modp² (n multiple p); raising a^n≡−c modp² to p−1 gives c^{p−1}≡1 modp². More exactly compare w_c=v_p(c^{p−1}−1) (∞ if c=±1) with w_p+v_p(n). On every first-power contact p|N_n, v_p(N_n)=v_p(a^{n(p−1)}−c^{p−1}) by factoring the prime-to-p power difference of units. If w_c≠w_p+v_p(n), its depth is exactly the smaller; if equal, cancellation can lift. In particular exponent-sharing squareowners require target wild depth≥2 regardless of base ordinariness.

## 2. Uniform inherited-index tail

Outside the event (2), J_c(n) divides the Y-smooth part n_{≤Y}. Use the elementary divisor-expansion bound for θ∈(0,1/4)
    X^−1 Σ_{n≤X}n_{≤Y}^θ ≤ ∏_{p≤Y}(1−p^−1)/(1−p^(θ−1))
                           ≤ exp(O(1+Y^θ)).
Proof identical to preceding homogeneous inheritance note: expand with nonnegative g(p^j)=p^(jθ)−p^((j−1)θ), count multiples by X/d, and log Euler product bound by θΣ_{p≤Y}p^(θ−1)log p+O(1)≪1+Y^θ via Chebyshev. Let L=log Z,
    A=sqrt(1/(2ρ)), log Y=A sqrt(L log L),
    θ=[.5 log L−loglog L]/log Y.
Eventually θ>0 and <1/4. Then Markov exponent θ L=(.5/A−o(1))sqrt(Llog L), with Y^θ=sqrt L/log L negligible. The other tail (2) has exponent ρ A sqrt(Llog L) and a polynomially negligible X^−1/3. Since these two constants coincide at sqrt(ρ/2), this proves (1). The same bound applies to every simultaneous truncated e-th-root factor with p exponent min(v_p(n),floor(v_p(N_n)/e)), since each divides J_c(n).

## 3. Actual all-depth supported profile and limiting law

For each e≥2 put
    U_e(n)=∏_{p|n} p^floor(v_p(N_n)/e).
This is the ACTUAL e-th-root factor supported on exponent-sharing primes; unlike J_c it need not divide n, so (1) is not incorrectly applied to its full depth. We claim the law of the entire sequence (U_e(n))_{e≥2} for uniform n≤X converges in total variation to its profinite law on eventually-one integer sequences.

Define a Haar U in Zhat. For each p, p|U is an ordinary residue predicate, and every level p^h|a^U+c is defined as the actual integer exponent hit progression at that modulus (cyclic generated subgroup, possibly empty), which makes sense on U. At any p∤a the order of a modulo p^h tends to infinity with h (otherwise a positive finite power of a is identically1 in Z_p, impossible for integer a≥2). Thus any such depth random variable is finite almost surely. Primes p|a never contact by coprimality. For odd p, the probability of p|U and square contact equals 0 or 1/(p d_p) by §1. This converges in sum; hence Borel–Cantelli ensures only finitely many supported squareowners almost surely, and depth finiteness gives an eventually-one sequence.

For finite prime cutoff Y and depth cutoff H, the entire truncated profile is a finite function of the exponent modulo the lcm of p≤Y and all ord_(p^H)a for p≤Y, p∤a. Its empirical law tends to the Haar finite law by complete residue periods. The actual probability of any supported squareowner p>Y has limsup O(Y^−ρ) by (2), and the Haar tail obeys the same bound. For fixed Y, the probability of some p≤Y exceeding depth H has limsup at most the finite sum Σ_{p≤Y,p∤a}1/ord_(p^H)a, also bounding the Haar probability, tending to zero as H→∞. Hence take X→∞, then H→∞, then Y→∞: empirical and Haar profiles agree in total variation. In particular high-depth supported obstructions have probability tending to zero in the limiting density. No analogous claim about primes p∤n follows, nor a uniform bound on the full U_e depth product beyond its index-supported truncated factor.

This provides an unconditional, genuinely fixed arbitrary-shift constraint on every owner sharing the exponent, using a direct arithmetic bound for the large-p rounding sector and the rank-sensitive actual contact spectrum. It isolates rather than eliminates the unpaired branch p∤n.
