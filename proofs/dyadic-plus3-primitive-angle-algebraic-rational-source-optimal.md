# Primitive-angle refinement: near-optimal algebraic and rational reconstruction counts at actual +3 square owners

31 December 2026. Unconditional critical h=2 refinement of the canonical UNSQUARED source collapse. The key gain is spacing of PRIMITIVE owner-generator directions, not raw lattice-area perimeter terms. Combines the exact normalized norm identity from the Fermat-lane simultaneous collapse with the actual quadratic owner geometry. No generic singleton exclusion.

## 1. Primitive angle lemma

For a fixed d∈{3,6} and κ∈{1,2}, the integral owner coordinates ρ=a+b√−d of norm κp for prime p>3 are primitive: gcd(a,b)² divides κp, a squarefree integer (κ=1 or2), so gcd(a,b)=1. For p∼P their Euclidean vectors (a,√d b) have length ≍√P. Any two nonparallel such directions have sine of angular separation of magnitude
  √d |a b'−a' b|/(|ρ||ρ'|) ≥ c/P
by nonzero integer determinant. Parallel primitive pairs differ only by sign. Thus in any angular interval of length θ, their count is O(P θ+1), including fixed finite possible d, κ and orientations. This is uniform for all rotations.

For a fixed nonzero δ in O_K, the condition |Im(ρ²δ)|≤C H places the angle of ρ in a bounded number of intervals of width O(H/(P |δ|)), by polar form and zeros of sine, whenever H≪P|δ|; for H≥constant P|δ| use the full O(P) angle count. In either case the primitive direction bound gives

             # {ρ : |Im(ρ²δ)|≤C H} ≪ H/|δ|+1.         (1)

Every point determines at most one p. Crucially there is NO sqrt P perimeter cost. In each fixed imaginary quadratic field the number of nonzero δ with Normδ≤Z is O(Z), and sum |δ|^(-1) over them is O(sqrt Z), by disk lattice counts and dyadic summation.

## 2. Rational source bound

For actual h2 owner p∼P and arbitrary bank I norm B≤R, suppose the canonical unsquared source has a rational unit representative r/t of height≤H. If sqrt R H≤c_*P, the exact rational-source collapse (divide norm-sum congruence by denominator t first) forces rotated generator W'=W ξ with coefficient b'=t/r, so |b'|≤H. Let ρ generate P_p if principal (norm p) or P_p P₂ if nonprincipal in d=6 (norm2p). Then g=ρ²/κ is an integral generator of P_p² with integer coordinates in Z[s]. The rotated generator W'=gδ for some δ∈O_K of norm 2^c B≤2R, absorbing the unit rotation into δ. Therefore |Im(ρ²δ)|≤C H. Summing (1) over δ with norm≤2R gives

      # exceptional p∼P ≪ H sqrt R + R.               (2)

This strictly improves the preceding raw angle rectangle count O(H sqrt R+R sqrt P); it includes any actual or arbitrary integral bank and both parities. No field class-count asymptotics.

## 3. Algebraic fraction source bound: RH² instead of RH³

Use the complete normalized norm collapse from the Fermat-lane simultaneous identity. For clarity derive the relevant conclusion here. If α/β with α,β∈O_K of house≤H represents the canonical unsquared source modulo P_p², absorb the unit into λ=ξβ. Put A=Normα, C=Normλ, T=Tr(α barλ), S=Tr(α overline{sλ}). Sum of norms of the congruences aα+sλ and bα−λ (the latter multiplied by d) forces S a−dTb+2dC=0 exactly whenever sqrt R H²≤c_*P. Thus

                      bar W α/λ = u/v − s

for coprime rational integers u,v, v>0. Since (u−v s)λ/v is integral and u−vs is a local unit at every prime dividing v (its norm≡u² mod any rational prime dividing v), it follows that λ/v is integral; hence v²|C, v≤H. Norms yield

              u²+d v² = (2^c B A v²/C) p².

Since H²<p for sufficiently large p in the strict smallness range (choose c_*<1 and R≥1), p∤A,C; also p∤B. Therefore C/v² divides 2^c B A and

       u²+d v² = k p²,    k positive integer ≤2R H², p∤k.

As gcd(u,v)=1 and p>3, the algebraic integer u+vs is divisible by exactly one oriented prime over p to depth two, not both. It need not be the same orientation as the original owner, but either orientation is allowed. Let ρ be the primitive norm-κp generator for that orientation (or its dyadic principalization), as in §2. The integral generator g=ρ²/κ of this P² divides u+v s, thus u+v s=g δ with δ∈O_K, Normδ=k≤2R H². Its imaginary coefficient v≤H gives |Im(ρ²δ)|≤C H. Apply (1) and sum over ALL δ with norm≤2R H²:

       # exceptional p∼P ≪ H sqrt( R H² ) + R H²
                           ≪ R H².                   (3)

This improves the Pell enumeration bound RH^(3+ζ) from the normalized norm equation to RH² with no divisor-log loss, for h2 and the same smallness condition sqrt R H²≤c_*P. The use of primality of p is exactly in the primitive angle spacing (not distribution of p). No claim for higher h in this count, where the powered generator has different phase multiplicity.

## 4. Density-one actual owner consequences

For n∈[N,2N] and fixed polynomial-height corridor n<p≤n^A (A>1), choose bank B≤p^ε, algebraic target house H≤p^η with A(ε+2η)<1. Then ε/2+2η<1, so the exact smallness condition holds with strict margin. Summation of (3) over p dyads gives O(N^{A(ε+2η)}) exceptional distinct p; every actual ordinary p>n is private on the interval, so this is o(N/log N) affected rows, even on prime exponents. The surviving actual singleton cofactor unsquared source must therefore escape every algebraic fraction of house p^η after ANY bank B≤p^ε. The unconditional predetermined inventory-stripping theorem supplies such a physical bank for the entire growing small-prime/short-marker/low-rank menu with norm N^o(1).

The rational version (2) similarly yields O(N^{A max(η+ε/2,ε)}) exceptional rows, so require A max(η+ε/2,ε)<1. This improves the previous raw-angle count and has no upper-A restriction from a spurious sqrt P perimeter term. At empty bank it gives the almost-optimal p^η with η<1/A on the polynomial p corridor.

In the linear strip N<p≤C N, take R=(log N)^r with r≥0. For rational reps take H=N/(log N)^(1+r/2+τ), τ>0, as before. For algebraic reps take H=sqrt N/(log N)^((1+r+τ)/2). In each case the smallness holds, and the total exceptional count across the bounded number of dyads is O(N/(log N)^(1+τ)+(log N)^r) or smaller, hence o(N/log N). This gives rational height near p and algebraic height near sqrt p on a density-one set of actual private owner rows after any such bank. The latter is the natural size given four real coordinates in an algebraic fraction vs index p² in the local congruence; existence of p-unit small reps is not required here.

For stretched/all-private-height T≥log N, use common R,H with sqrt R H²≪N and T R H²=o(N/log N) for algebraic reps, or sqrt R H≪N and T(H sqrt R+R)=o(N/log N) for rational reps. Then every actual p>N with true period>N, log p≤T, escapes these cutoffs on relative-density-one prime/integer rows. This follows by O(T) dyadic prime bands, (2)/(3), and private charging. All p with log p>C sqrt N are automatically tame-private, regardless of ordinary status, by rank-box floor.

These are actual source reconstruction restrictions in the critical square case. Large-height residues, including generic ones, remain possible; none establishes fixed-shift squarefree infinitude.


## Universal rational reconstruction benchmark

For comparison EVERY unit x modulo p² has a rational representative of height ≤p with numerator and denominator p-units. Apply Minkowski to the index-p² lattice of integer (r,t) with r≡xt modp² to find a nonzero vector with sup norm ≤p (use side p+ε and integrality). Neither coordinate can vanish, and if either is p-divisible both are, so both equal ±p; that exceptional case forces x≡±1 modp. Replace x by its negative if necessary and write x=1+kp modp². If k=0 take 1/1. Otherwise choose the negative least representative t of k^(-1) modp, −p<t<0, and r=t+p; then r−xt≡0 modp², both are p-units and height≤p. Reduce by their gcd and change both signs to make denominator positive. This proves the universal benchmark without any uniformity assumption.
