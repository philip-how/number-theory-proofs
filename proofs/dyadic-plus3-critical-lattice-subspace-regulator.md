# Exact dyadic trace strengthens the actual +3 real regulator via the Subspace Theorem
28 Dec 2026, 04:00 pass. Unconditional use of classical p-adic Schmidt Subspace Theorem; threshold ineffective. It crucially uses the pure power y=2^m, unlike the prior exact near-trace Pell compatibility examples. No generic singleton exclusion.

## 1. Statement
Let 2^n+3=T z², n≥3, T squarefree positive, z positive odd. Put u=n mod2, D=2^u T, C=3·2^u, y=2^{(n+u)/2}, α=y+z√D. Then O_K=Z[√D], D≡3 or6 mod8, α norm−C, with asymmetric split-three orientation. Fundamental unit ε>1 of K has norm+1 (some prime factor of T is 3 mod4), R=log ε. Define L=½ log D and s=log z.
For every fixed pair η,δ>0 with 3η+2δ<1, all sufficiently large actual n with s≤η L satisfy
     R > (1+δ) L²/log3.                                   (1)
In particular along ANY actual sequence with log z=o(n),
     liminf R log3/L² ≥ 3/2.                               (2)
The prior pure norm/diamond bound gave asymptotic 1 on the RHS in (2); this improves the leading constant by 50 percent. Polynomial-height singleton z=p is included.

## 2. Critical element
Assume contrary rows arbitrarily large with s≤η L and R≤(1+δ)L²/log3. The earlier [unconditional basic regulator lower bound](dyadic-plus3-prime-kernel-half-regulator.md) R≥(log T)²/(4log3) ensures R≥(L−O(1))²/log3. The exact relation D z²=y²+C gives
     log y=L+s+O(e^{−2L−2s}), 
     a=log α−½log C=L+s+O(1).
Choose integer b nearest R/a. Since R grows ≥c L² and a~L up to fixed factors, b≥2 for large rows and b=O(L), and
     |b a−R|≤a/2,     b log3≤(1+δ)L+O(1).
The latter uses a≥L−O(1). Form integral ξ=ε^{−1} α^b/2^{u floor(b/2)}; it is integral by α's ramified P₂ valuation u, odd-prime ideal norm support at oriented 3, and ε unit. Put v=u(b mod2)∈{0,1}. Its norm N=±2^v 3^b. Its balanced log is b a−R (division by rational 2 preserves this), so log max(|ξ|,|barξ|)≤[1+(η+δ)/2]L+O(1).
Write X=absolute value of the rational coefficient of ξ and Z=absolute value of the radical coefficient in Z[√D]. Both are positive integers. Z≠0 by split-three asymmetry with b≥2. X≠0 since otherwise |N|=D Z², impossible because T>1 is squarefree coprime to 6 (T≡3 mod8). Taking absolute values of coefficients preserves norm and max absolute embeddings, so X²−D Z²=N exactly and X+Z√D=max(|ξ|,|barξ|). Hence
      log Z≤(η+δ)L/2+O(1).
Set W=zX−Z y, an integer. Using exact norm identity and D z²=y²+C:
     |W|≤z |N|/(X+Z√D)+Z C/(z√D+y)
         ≤ exp((η+δ)L+O(1))+exp(((η+δ)/2−1)L+O(1)).
Thus |W|≤exp((η+δ)L+O(1)). W cannot vanish: otherwise gcd(z,y)=1 gives Z=k z, X=k y for positive rational k (indeed integer), and X+Z√D=k α. Since ξ is one of ±(X+Z√D) or ±(X−Z√D), its difference of the two split-three valuations has absolute value 1, whereas constructed ξ has absolute difference b≥2. Contradiction.

## 3. Actual two-base small remainder, Subspace theorem
Eliminate D exactly:
     z² N=2 Z W y+W²−C Z².
Define E=C Z²−W², U=2 Z W y, V=−z² N. Then U+V=E. The residual E≠0 because C=3 or6 nonsquare and Z,W≠0. All signs allowed. Its absolute value≤exp(2(η+δ)L+O(1)). Since 3η+2δ<1 implies 2(η+δ)<1, while |U|≥2y≥exp(L+O(1)), E/U→0 exponentially. In particular U/V→−1. Put g=gcd(|U|,|V|)>0, dividing E, and primitive integer point (P,Q)=(U/g,V/g).
Height B=max(|P|,|Q|) tends to infinity: B≥|U|/|E|≥exp((1−2(η+δ))L+O(1)); also B≤exp(O_{η,δ}(L)) by the preceding upper bounds. Use classical Schmidt Subspace Theorem over Q with finite places S={∞,2,3}, the following independent rational linear forms at each place:
     at ∞: P+Q, Q; at 2 and 3: P,Q.
(Usual absolute values |ℓ|_ℓ=1/ℓ.) Product of their absolute values is bounded by
     |E V|/g² · (2^{2v₂(g)}/y) · (3^{2v₃(g)}/3^b)
       ≤ |E V|/(y 3^b)
       = |E| z² 2^v / y
       ≤ exp((−1+3η+2δ)L+O(1)).
Indeed U divisible by y (power2), V divisible3^b, and 2^{v₂g}3^{v₃g}≤g; no assumption on signs or other valuations. Since B≤exp(O(L)) and exponent strictly negative, this is <B^{−ε₀} for some fixed ε₀>0 and all large rows. The classical Subspace theorem (primitive integer points version for finitely many places and independent algebraic linear forms) puts all such points in finitely many proper rational subspaces of Q². Hence in finitely many lines. The ratios P/Q=U/V→−1, so any line occurring infinitely often must be P+Q=0. But E≠0 forbids that line. This contradiction proves (1). For any δ<1/2, choose η>0 with 3η+2δ<1; subexponential z has s/L→0 and eventually satisfies s≤η L. Let δ approach1/2 to get (2). No effective threshold extracted.

## 4. Stronger half-step regime
Suppose a principal ramified product β as in the [dominant-prime half-step theorem](dyadic-plus3-prime-kernel-half-regulator.md), with β²/r₀=ε, norm magnitude r₀>1 squarefree, M=lcm(r₀,2^u). Write ρ fixed≥0, log M≤ρ L. Then for every fixed η,δ>0 with 3η+2δ+3ρ<1, all sufficiently large actual rows satisfying s≤η L and this ramified-product condition have
     R > 2(1+δ) L²/log3.
In particular along an actual sequence with log z=o(n) and log M=o(n),
     liminf R log3/(2 L²)≥3/2.
This applies to T prime (M=2), and more generally dominant-prime kernels with T/q of subexponential height by the prior complementary Pell split.
Proof: in the preceding argument choose b nearest (R/2)/a. The earlier half-step lower bound R≥[(log D−log M)_+]²/(2log3) ensures b≥2, b=O(L) under ρ<1/3. Replace ε^{-1} by barβ (the normalized j=−1 factor), multiply by the same normalized α^b, and remove rational 2 only when both residual factors have P₂ to exponent1. Balanced log becomes −R/2+b a, log norm =b log3+log M_b with M_b squarefree dividing M. The integral ξ remains nonrational by split-three valuation asymmetry, X,Z positive as before (for X=0 norm D Z² would have T support; if M_b contains every prime factor of T then D≤2M, impossible for log M≤ρL<2L; more directly M_b≤exp(ρL) while T≈exp(2L)). Now logmax≤[1+(η+δ+ρ)/2]L+O(1), log|N|≤(1+δ+ρ)L+O(1), log Z≤(η+δ+ρ)L/2+O(1), |W|≤exp((η+δ+ρ)L+O(1)) and log|E|≤2(η+δ+ρ)L+O(1). Nonzero W follows exactly as before (split-three orientation abs b≥2). Since 3η+2δ+3ρ<1, E/U→0. In S-adic product, |V|=z²3^b M_b, hence ≤|E| z² M_b/y≤exp((−1+3η+2δ+3ρ)L+O(1)). Same ST contradiction. For subexponential z,M choose δ<1/2 and small η,ρ to deduce the limit. 
This is the same exact dyadic arithmetic lemma, not merely another field/log lattice bound. No proof that the actual R cannot be larger; hence no full owner exclusion.
