# Prime-kernel half-step regulator refinement for actual shifted powers

*AI-assisted proof note, 28 December 2026. The first assertion is for prime squarefree kernel T; the subsequent extension treats arbitrary kernels and improves the earlier estimate when a single prime dominates the kernel. It uses classical prime-kernel Pell splitting and geometry of numbers; no priority claim is made. This is a regulator lower bound, not an exclusion of a square owner or a solution of Erdős #1102.*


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


## General dominant-prime kernel extension (no T-primality assumption)
Let now any positive squarefree T arise from 2^n+3=T z², n≥3. As above T≡3 mod8, D=2^u T≡3 or6 mod8, O_K=Z[√D], 3 splits, and α=y+z√D has exactly the oriented split-three prime and the ramified-two prime to exponent u. At least one prime divisor of T is ≡3 mod4, so norm−1 units are impossible by reducing the Pell equation at that divisor. Write the fundamental ε=X+Y√D>1, norm+1.
The same classical Pell factor split as in the prime case, without assuming any primality of T, has the following precise outputs:
- D odd and X odd: Y even; coprime (X+1)/2=r a²,(X−1)/2=s b² with r,s positive squarefree, rs=D, Y=2ab. β₁=r a+b√D, β₂=s b+a√D have norms r, −s respectively, and β₁²/r=β₂²/s=ε.
- D odd and X even: Y odd; coprime X+1=r a²,X−1=s b² with rs=D, Y=ab. β₁=r a+b√D, β₂=s b+a√D have norms 2r, −2s and β₁²/(2r)=β₂²/(2s)=ε.
- D even: X odd and Y even because D≡6 mod8; use exactly the first /2 split, now rs=D includes 2 in one factor, still with squarefree r,s and norms r,−s.
All displayed identities follow by expansion, e.g. in the first case r a²−s b²=1, r a²+s b²=X, Y=2ab; in the second their difference is2 and sum2X. A norm magnitude1 in any output is impossible: β_i²=ε would contradict fundamental ε (or norm−1 absent). All β_i are algebraic integers with norm squarefree supported on rational ramified primes of K (in D odd X even, 2 is also ramified because D≡3 mod4). Thus their ideals are exactly the ramified prime products with exponent one.
For any fixed prime q|T, choose the displayed β whose squarefree norm magnitude r₀ avoids q (one of complementary factors r,s). It satisfies r₀>1 and β²/r₀=ε, with β positive at first embedding; r₀≤2D/q for D odd, and r₀≤D/q for D even. These bounds use only r,s complementary divisors of D. Put M=lcm(r₀,2^u). Then M≤2D/q in both parities. In fact any principal squarefree ramified product of magnitude r₀>1 with generator β²/r₀=ε may be used in the next argument.
Let A=log α−(log(3·2^u))/2. For integers (j,b)≠(0,0), form β^j/r₀^{floor(j/2)} if j≥0, or barβ^{-j}/r₀^{floor((-j)/2)} if j<0; likewise α^b/2^{u floor(b/2)} if b≥0, or barα^{-b}/2^{u floor((-b)/2)} if b<0. These are integral by ideal factorization (β normalized using its units), and their product has valuation at most two at each ramified prime, exactly the sum of the two residual parities. If u=1, 2|r₀, and both |j|,|b| odd, divide the product by rational 2, cancelling the double P₂ valuation. This preserves integrality; it has no effect on balanced embedding log, which is log|ξ|−(log|Nξ|)/2 and invariant under rational scaling. The final element ξ has balanced log j R/2+b A (by β²/r₀=ε and conjugation negating balanced log), norm magnitude 3^{|b|} M_{j,b}, with M_{j,b} a squarefree ramified-prime product dividing M. If b≠0, its split-three valuations are asymmetric and ξ is nonrational. If b=0,j even≠0 it is a nontrivial power of ε up to sign, hence nonrational; if b=0,j odd, norm magnitude r₀>1 squarefree, hence nonrational. Therefore log max(|ξ|,|barξ|)≥(log D)/2 by integrality in Z[√D], while the exact log formula is |jR/2+b A|+(|b|/2)log3+(log M_{j,b})/2.
Minkowski's same two-dimensional lattice argument, using det R log3/4, now excludes nonzero points in the open diamond radius (log(D/M))_+/2. It gives
      R ≥ [(log(D/M))_+]² / (2 log3)
        ≥ [(log(q/2))_+]² / (2 log3)
for every prime q|T. In particular if q is dominant with log q>(1/√2+δ)log T for fixed δ>0, this asymptotically improves the previous general bound denominator4. If T/q has subpower height, this is the same asymptotic factor two as in the prime kernel. No generic singleton exclusion or priority claim.

## Fixed positive odd shifts

For every fixed positive odd c>1 with c≡3 mod4 and n≥3, in the sector T>1, actual 2^n+c=T z² has T≡c mod8 and D=2^u T≡3 mod4 or even with at least one prime≡3 mod4, so norm−1 impossible. The Pell split is the same (for even D=2T≡6 mod8, Y even; odd D≡3 mod8 or7 mod8, the /2 or X±1 split according to X parity works unchanged). The ramified product β is coprime to c because gcd(T,c)=1. In the lattice replace norm3 by c: for each rational prime ℓ|c, α generates only one oriented split prime over ℓ with its fixed exponent, so nonrationality for b≠0 still follows. Same bound with denominator 2 log c. More generally, for a fixed positive odd c>1, if the fundamental unit ε has norm+1 in the field, the same argument applies (with T>1). If D≡1 mod4, write ε=(X+Y√D)/2 with same parity. X odd implies coprime X±2=r a²,s b²,rs=D,Y=ab, and half-integral β₁=(r a+b√D)/2, β₂=(s b+a√D)/2 have norms r,−s and β_i²/|norm|=ε. If ε is integral, X_0+Y_0√D, norm+1 and D≡1 mod4 force X_0 odd,Y_0 even, so the first /2 split applies. In that ring choose M as above and use nonrational log-max ≥(log D)/2−log2; this gives denominator2 and square numerator [(log(q/2)−2log2)_+]². For D even≡2 mod8 (possible c≡1 mod4), norm+1 still forces Y even by mod8. No claim when fundamental ε has norm−1. The half-integral case uses the same exact cancellation. No unrestricted square-owner exclusion is implied.

