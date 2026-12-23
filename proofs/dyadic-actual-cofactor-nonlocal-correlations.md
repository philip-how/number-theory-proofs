# Uniform cyclic-shift correlation of actual primitive cofactors, and secondary Wieferich resonances

Research note, 2026-12-23. AI-assisted proof, internally cross-checked; not externally refereed. Uses the primary exponential-sum inputs and precise hypotheses in the [companion digit-normality note](dyadic-actual-cofactor-digit-normality.md).

Fix d=2^s, B>1, η∈(0,1), H≥1, n=dr for odd prime r. Let D=p^h be any actual divisor of 2^n+1 with ord_p(2)=2n, p≤r^B, 1≤h≤H. The order of 2 modulo D is exactly 2n (its order divides 2n and is a multiple of 2n). Write
\[
f(x)=\begin{cases}1,&0\le \{x\}<1/2\\-1,&1/2\le\{x\}<1.\end{cases}
\quad c_j=f(2^j/D),
\]
where negative j use the modular inverse of 2. Thus c_j is the periodic ±1 binary digit sequence of 1/D, and c_{j+n}=−c_j. For every integer lag ℓ and contiguous window J of t≥r^η integer indices, define
\[
C_J(\ell)=\frac1t\sum_{j\in J} c_j c_{j+\ell}.
\]
There are constants σ,c>0 depending only on d,B,η,H such that, with M=floor(r^σ), the following classification holds uniformly.

If no nonzero pair (a,b)∈Z² with |a|,|b|≤M satisfies a+b2^ℓ≡0 mod D, then C_J(ℓ)=O(r^{-c}). Otherwise there is a primitive such pair (a₀,b₀) with a₀b₀≠0, unique up to sign, all resonances within that box being its multiples. For this pair,
\[
C_J(\ell)=
\begin{cases}
-1/(a₀b₀)+O(r^{-c}), & a₀,b₀\text{ both odd},\\
O(r^{-c}), &\text{otherwise}.
\end{cases}
\]
In particular every ℓ≠0,n mod 2n has local Hamming distance between the two shifted binary strings in [(1/3−O(r^{-c}))t,(2/3+O(r^{-c}))t]. The two excluded lags give exactly 0 or t. This applies to all shifts and short windows, not just a fixed lag.

If D₁≠D₂ are two denominators satisfying the same hypotheses for the same row, then for every shift ℓ and window J the cross-correlation C_J(D₁,D₂;ℓ)=t^{-1}Σ_{j∈J} f(2^j/D₁) f(2^{j+ℓ}/D₂) is O(r^{-c}), even with the same prime at different depths. Their aligned Hamming distance is (1/2+O(r^{-c}))t.

These assertions transfer to simultaneous non-wrapping windows of the actual padded binary cofactors (2^n+1)/D and (2^n+1)/D_i because they differ from the first n digits of 1/D and 1/D_i only at the final bit; there are at most two affected positions per comparison, absorbed in the error since t≥r^η. They hold for ordinary unpadded strings as well, after incorporating offsets into ℓ.

## Proof
For x_j={2^j/D}, y_j={2^{j+ℓ}/D}, note that every small Fourier frequency (a,b) has phase numerator A=a+b2^ℓ modulo D. If A not divisible by D, reduce A/D to unit numerator and conductor p^k with 1≤k≤h. The order of 2 modulo p is 2n and the conductor lies in (r,r^{BH}]; Bourgain–Chang 2004, Theorem 2.5, applied as in the companion theorem, gives normalized exponential average O(r^{-δ}) for a fixed δ>0. The same is true for translates J, uniformly in A, even when A has large p-valuation. If D|A, the average equals exactly 1. Take σ<min(1/4,δ/4).

For two resonances (a,b),(a',b') in the frequency box, ab'−a'b≡0 mod D. Its absolute value is ≤2M²<D, so it is zero. Any nonzero resonance has neither coordinate zero since M<p. Divide by the coordinate gcd, which is a unit mod D, to produce primitive (a₀,b₀) within the frequency box. Every other resonance is then an integer multiple of it; conversely every multiple is a resonance. Thus the small Fourier averages agree up to O(r^{-δ}) with those of the comparison measure μ: uniform Haar measure on the two-dimensional torus if there is no resonance, and the distribution of (b₀ u,−a₀ u) mod 1 for u uniform on the circle otherwise. In both cases each marginal is uniform. In the second case the Fourier coefficient at (a,b) is 1 exactly when ab₀−ba₀=0, equivalently when (a,b) is a multiple of the primitive pair.

For clarity, one may pass to the discontinuous leading-bit correlation without requiring an equidistribution theorem for singular μ. Let f_M be the Fejér convolution of f with the nonnegative circle Fejér kernel at degree M. Its supremum norm is ≤1. For ρ=M^{-1/2}, all x at circular distance ≥ρ from {0,1/2} satisfy |f_M(x)−f(x)|≪1/(Mρ): the kernel tail outside [−ρ,ρ] is O(1/(Mρ)), directly from its sine-squared expression. Everywhere the difference is ≤2. By the companion 1D discrepancy theorem for the marginals x_j and y_j, the empirical fraction within ρ of the two endpoints is O(ρ+r^{-γ}) for some γ>0, uniformly in ℓ and J; for μ the fraction is O(ρ). Consequently replacing f(x)f(y) by f_M(x)f_M(y) in either average costs O(M^{-1/2}+r^{-γ}), using both factors bounded by 1. The Fourier coefficients of f_M have total absolute sum O(1+log M), since f has coefficients 2/(π i k) for nonzero odd k, 0 otherwise. Comparing the smoothed product averages using the Fourier bounds above costs O(r^{-δ}(1+log M)^2). All errors are O(r^{-c}) for some fixed c>0.

The Haar torus has product correlation zero. For a resonant line the correlation is exactly
\[
\int_0^1 f(b₀ u) f(-a₀ u)\,du.
\]
Use the L² Fourier series of f (the maps u↦k u preserve Lebesgue measure for nonzero integer k, so the integral of the products is the limit of truncated Fourier products). Matching frequencies requires k b₀=l a₀, hence k=a₀ m and l=b₀ m since gcd(a₀,b₀)=1. If either coordinate even no pair of odd frequencies matches; otherwise the integral is
\[
\sum_{m\ne0,\ m\text{ odd}} -4/(\pi^2 a₀ b₀ m^2)=-1/(a₀ b₀).
\]
If |a₀|=|b₀|=1 then 2^ℓ≡±1 mod D; order 2n and 2^n≡−1 imply ℓ≡0 or n, respectively. Otherwise both odd gives |a₀ b₀|≥3. This proves the single-denominator assertions.

For the cross-denominator case D₁=p₁^{h₁}, D₂=p₂^{h₂}, the phase at (a,b) has numerator aQ/D₁+b2^ℓ Q/D₂ modulo Q=lcm(D₁,D₂). Every nonzero small vector is nonresonant by the same p-adic highest-active-depth argument as the companion joint normality theorem: for each active prime p, the highest exponent denominator among those with nonzero coefficient is unique (because D₁≠D₂), the associated coefficient has valuation zero (|a|,|b|<p and 2 is a unit); all others have strictly larger valuation after clearing. For any active prime the reduced conductor thus contains its positive power. The reduced conductor lies in (r,r^{2BH}], has bounded prime factors and each prime supports order 2n. Bourgain–Chang gives uniform power saving, perhaps δ smaller; pick σ and c allowing both cases. No resonance except (0,0), hence product Haar torus and zero correlation by the same argument. ∎

## Secondary Wieferich obstruction and near-orthogonal family
If h≥2 and some nontrivial lag has |C_J(ℓ)|≥κ for fixed κ>0, then eventually the classification supplies a primitive pair of odd nonzero integers |a₀b₀|≤2/κ such that
\[
2^\ell\equiv-a₀/b₀\pmod {p^h}.
\]
In particular \(( -a₀/b₀)^{p-1}\equiv1\pmod {p^h}\), because ord_{p^h}(2)=2n divides p−1. Thus any substantial atypical autocorrelation forces the square owner to be Wieferich for a rational base from a fixed finite set depending only on κ. The highest possible nontrivial magnitude 1/3+O(r^{-c}) requires |a₀b₀|=3, namely one coordinate ±1 and the other ±3, and therefore p^h|3^{p-1}−1 (simultaneous base-2/base-3 Wieferich if h≥2). If p not Wieferich base3, magnitude is at most 1/5+O(r^{-c}).

For each pair (a₀,b₀) with product absolute ≤2/κ there is at most one ℓ mod 2n satisfying the congruence, because order is exactly 2n. The number of such integer pairs is at most 4Σ_{1≤m≤2/κ} floor((2/κ)/m)=O(κ^{-1}(1+log(1/κ))) for 0<κ≤1. Thus outside a bounded exceptional lag set all cyclic shifts are pairwise almost orthogonal, uniformly in windows. This bound is on actual lags modulo 2n and excludes the two trivial lags separately if desired.

More generally one may let κ decrease as r^{-c'} for c'<c, obtaining a power-small exceptional correlation with at most O(r^{c'}log r) exceptional lags. The theorem is not a claim that simultaneous rational-base Wieferich primes cannot exist, nor that the primitive square owner itself cannot exist. Instead it rigorously excludes long near-repeats in actual cofactors at all lags, and identifies the only mechanism for fixed positive deviations from half-distance, with no fixed graph assumption.
