# Prime-kernel half-step regulator refinement for actual shifted powers

*AI-assisted proof note, 28 December 2026. The assertion is restricted to prime squarefree kernel T. It uses classical prime-kernel Pell splitting and geometry of numbers; no priority claim is made. This is a regulator lower bound, not an exclusion of a square owner or a solution of Erdős #1102.*


Let n≥3, 2^n+3=T z² with T prime, z odd positive. T≡3 mod8 and T≡(−1)^n mod3 (so T≥19 for even n, ≥11 for odd n). Put u=n mod2, D=2^u T, y=2^{(n+u)/2}, α=y+z√D of norm −3·2^u. Then D≡1 mod3, O_K=Z[√D], 3 splits, and α generates one oriented prime over3 times the unique prime over2 to exponent u. The fundamental unit ε>1 has norm+1, since reducing a norm−1 equation mod T contradicts (−1/T)=−1.

## Classical prime-kernel half-step
There is β∈O_K, positive at first embedding, norm−2, with β²/2=ε. Here is an elementary verification, not a priority claim.
Write ε=X+Y√D, X,Y positive integers.

If D=T≡3 mod8 and X odd, Y even by the norm equation. The positive coprime integers (X−1)/2,(X+1)/2 have product T(Y/2)², so one is a square and one is T times a square. Their difference is one, yielding a smaller norm±1 solution; norm−1 is impossible, and the square of the resulting norm+1 solution is ε, contradiction to fundamentality. More explicitly if (X+1)/2=a² and (X−1)/2=T b² then a²−Tb²=1 and (a+b√T)²=ε. If allocations reversed then norm−1 impossible. Thus X even,Y odd. Now coprime X−1,X+1 have product T Y², so one is a², other T b². Difference two gives a²−Tb²=±2. Mod8 norm+2 impossible (Y odd as product ab, b odd; a odd), so −2. β=a+b√T has β²/2=X+ab√T=ε with Y=ab.

If D=2T, X odd, Y even (odd Y would violate mod8 because D≡6 mod8). The coprime (X−1)/2,(X+1)/2 have product 2T(Y/2)². If 2 and T are allocated to one factor, a smaller norm±1 solution again contradicts fundamentality exactly as before. Otherwise allocation is 2a² and T b², difference one giving 2a²−T b²=±1. Then β=2a+b√(2T) has norm±2, and +2 impossible by (2/T)=−1. Thus norm−2, β²/2=(2a²+T b²)+2ab√D=ε with Y=2ab.

In both cases (β)=ramified P₂. This establishes actual second independent prime-support generator, but log β=R/2+log2/2, so it is not a second small-house element. Here R=log ε.

## Half-step S-unit lattice
Set γ=α/β^u (integral by ideal factorization, first embedding positive), norm magnitude3 and ideal one oriented split prime over3. Put A=log γ−(log3)/2. For integers (j,b)≠(0,0), form the integral element product of:
- β^j/2^{floor(j/2)} if j≥0, or barβ^{−j}/2^{floor((−j)/2)} if j<0;
- γ^b if b≥0, or barγ^{−b} if b<0.
The β factors are integral because β²/2=ε and its conjugate is a unit. The element ξ is nonrational when b≠0 by asymmetry of oriented 3 valuation; when b=0,j even nonzero it is a nontrivial unit up to sign, and j odd gives norm magnitude2, impossible for a rational integer. The maximum of the logs of its two absolute embeddings, log max(|ξ|,|barξ|), is
      |jR/2+b A| + |b| log3/2 + (|j| mod2) log2/2.
Any nonrational integral element in Z[√D] has maximum absolute embedding at least √D (difference of embeddings at least2√D). Therefore the lattice (jR/2+b A, b log3/2), covolume R log3/4, misses the open diamond |X|+|Y|< (log D−log2)/2 except origin. Minkowski area bound 2((log D−log2)/2)²≤4 det=R log3 yields
      R ≥ (log(D/2))²/(2 log3).
For odd n, D=2T: R≥(log T)²/(2log3). Even n D=T: R≥(log(T/2))²/(2log3). This improves the prior general +3 bound (log T)²/(4log3) asymptotically by factor two in this prime-kernel sector.
Compare the [general +3 regulator bound](shifted-plus3-quadratic-logarithmic-regulator-barrier.md), the [odd-shift same-kernel rigidity result](shifted-power-odd-c-same-kernel-rigidity.md), and the [linked-kernel unit-index discussion](linked-kernel-kuroda-unit-indices.md). The extra half-step uses the prime-kernel assumption. Moreover β/barβ=−ε, so it does not introduce an independent local p-adic logarithm or resolve the singleton case.
