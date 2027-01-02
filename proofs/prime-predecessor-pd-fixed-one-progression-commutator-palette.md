# Prime predecessor Poisson–Dirichlet law in a fixed one progression, and a commutator-sized smooth splitting palette

A source-based extension of OpenAI's published September 24, 2026 prime predecessor Poisson–Dirichlet theorem. The restriction p≡1 mod a fixed M is special: its equivalent M|p−1 is invariant under multiplication by every marking prime once x is large. This permits a direct adaptation of the two-sided marked correlation, which was previously the identified obstacle. This is not a claim of Lean formalization or arbitrary nonabelian smoothness.

**Theorem.** For every fixed M>=1, the normalized ordered logarithms of the prime factors of p−1, with multiplicity, for primes p≡1 mod M converge to PD(1), in the same sense as the original theorem. In particular for every fixed theta∈(0,1) the fraction of primes in (Q,2Q] congruent to 1 mod M with P^+(p−1)>Q^theta tends to 1−rho(1/theta).

**Consequence.** For fixed finite Galois K/Q with maximal abelian subfield E, put D'=[K:E]=|[Gal(K/Q),Gal(K/Q)]|. If D'>1 and exp(−1/D')<theta<1, the count of q∈(Q,2Q] splitting completely in K and satisfying P^+(q−1)<=Q^theta is ≫_{K,theta} Q/log Q. In contrast with the earlier PD unconditional density subtraction using degree [K:Q], the parameter here depends only on the commutator size. This still gives a fixed positive theta, not arbitrary small theta.

## 1. Exact source and reduction target

Use OpenAI, "The Poisson--Dirichlet law for prime predecessors", source at https://github.com/openai/math/tree/main/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026 (September 24, 2026). Relevant TeX files under build/sections:
- 03-determinant.tex, thm:type-II (one-sided marked Type II).
- 05-major-arcs.tex, maj:long-coefficient (uniform prime-minus-rough cancellation against Dirichlet characters and Mellin twists).
- 06-correlations.tex, thm:two-sided (two-sided marked correlation).
- 07-extraction.tex, thm:interior (centered interior prime factor statistic), lem:progressions, mark removal.
- 08-poisson-dirichlet.tex (factorial measures, size-biased sampling, boundary and sorting).

The published thm:interior uses any fixed number of distinct long-prime slots with primes at least x^eps and product bounds <=x^(1−eps). Denote f_x(u)=sum_l 1_(l|u) over ordered distinct prime tuples l=l_1...l_d in these slots, and C_x=sum_l 1/l. Its assertion is

    sum_(p prime) Phi((p−1)/x) (f_x(p−1)−C_x)=o(x/log x).

We show precisely the same with p≡1 mod M inserted:

    sum_(p prime, M|p−1) Phi((p−1)/x)
                      (f_x(p−1)−C_x)=o_M(x/log x).       (I)

On fixed dyads the number of such primes is asymptotic x/(phi(M) log x). The final probability argument of the source uses only (I), bounded slot counts, relative PNT on prime dyads for smooth cutoffs, and the elementary bound on square factors >x^a. Thus that entire passage remains valid with this normalization; the limiting interior factorial measures and their probability normalization are unchanged. We verify (I) in detail.

## 2. Progression remainder with M|u

Use the original lem:progressions from 07-extraction with weight H(u) one of a fixed finite collection of marking arrays/products/constant/bounded linear combinations. Add M|u, and restrict sieve moduli r to (r,M)=1 because u+1≡1 mod M. The long prime tuple product l and every inert/active marking prime are coprime M for large x (M fixed; all these primes grow). In the original represented-list and Bonferroni expansion of H(u), let d' be the divisor of marking primes; then also (d',M)=1.

With u=l y the two conditions r|u+1 and d'|y from the source, and the new M|u equivalent to M|y, produce zero if (d',r)>1 and otherwise a unique residue class modulo M r d' by CRT. At source label ext:crt-count the exact replacement is

    sum_(y>=1, ly≡−1 mod r, d'|y, M|y) Phi(ly/x)
       = x/(l M r d') integral Phi(t)dt + O_Phi(1).

The original condition (l,r)=1 follows unchanged from r<=x^c0 with c0<eps/2 and all long primes >=x^eps. All rounding errors still O(1) per tuple/divisor/modulus; same summed bound x^(1−eps+c0+o(1)), same reciprocal coefficient and Bonferroni tail estimates. The forced-absence divisor-model correction only concerns marking primes dividing r, exactly as original; adding fixed M imposes none of these (all marking primes coprime M).

Consequently for r<=x^c0, (r,M)=1 the remainder estimate is unchanged after replacing its main x/r by x/(M r). The same holds without tuple factors, and for constant, repeated-array and squared mark-removal weights. All constants may depend on M.

## 3. Presieving and one-sided replacements on composites

In the block sieve for u+1 omit primes dividing M entirely; they cannot divide u+1. The remaining local densities stay g(l)=1/l, and
    prod_(l<=z,l∤M)(1−1/l) ~ [M/phi(M)] V(z).
Thus when multiplied by the x/M mass from section 2 the sieve scale is x/phi(M), with identical e^(−h) relative error. The extraction's ext:presift becomes the restricted version with M|u, bound O_M(e^(−h)/gamma) after normalizing by x m_W/L (or by x m_W/(phi(M)L)); the constants remain independent of the number K of marking bands and h. The two main terms still cancel because they both carry exactly C_x times the same restricted model mass. Prime-factorization of the retained composites, repeated factor discard and ordered-factorization normalization are unchanged.

At each telescoping replacement of one prime variable m in the composites, n is the product of the other variables and we impose
    1_(mn≡1 mod M) = phi(M)^(-1) Σ_(lambda mod M) lambda(m)lambda(n).
Each character kills nonunits by zero extension; the identity is exact everywhere. One-sided Type II accommodates the twist lambda(m) on its prime-minus-rough coefficient and lambda(n) on the arbitrary rough coefficient. To justify directly from the primary source (rather than assuming a stronger statement than printed): thm:type-II's determinant and minor moment steps use only bounded coefficients, interval support and roughness. The final major step uses maj:long-coefficient, which proves
    H_m^(-1) Σ alpha_m chi(m)m^(it) ≪_A L^(-A)
uniformly for every Dirichlet chi of fixed-log-power modulus and all |t|<=2 X L^B. Twisting alpha by the fixed lambda simply replaces chi by lambda chi, still within this hypothesis after enlarging the fixed modulus exponent; the conjugate version follows identically. The arbitrary beta bound is unchanged under lambda(n). Thus the proof of one-sided Type II carries over exactly for fixed lambda twists. This is also the coefficient-transfer interface explicitly extracted in the companion "Primitive roots for every admissible integer base", source build/sections/08-type-ii.tex lem:marked-coefficient-transfer; its 12-construction.tex con:type-ii lemma uses the same finite-character decomposition of the fixed progression.

All smooth/separation/truncation estimates of the original composite replacement are unaffected by multipliers of modulus <=1. Telescoping every slot gives precisely the proxy sum of the source ext:proxy-replacement with the extra restriction M|u (where u+1 is now the product of proxies). No special Chebotarev condition is inserted.

## 4. Two-sided proxy cancellation with a fixed predecessor divisor

This is the key issue. In 06-correlations.tex thm:two-sided, replace the centered core
    F_x(w) = Wcal(w)(f_x(w)−C_x)
by
    F_{x,M}(w) = 1_(M|w) Wcal(w)(f_x(w)−C_x).
The theorem remains valid with the SAME arbitrary invariant second core G(w+1).

(a) Graph transfer and stripping: the modified core is bounded by the same constant on dyads and is multiplicatively invariant under every active prime p, since p∤M and M|pw iff M|w. Thus physical vector sup/norm estimates, graph transference, collision errors and all harmonic normalization arguments are unchanged. In every stripped comparison correlation, the first endpoint remains F_{x,M}(w) after common group labels are removed; no dependence of the indicator on removed labels arises. Large-shift multiplier/minor arc Parseval depends only on endpoint squared norms, so unchanged.

(b) Low-time comparison major arcs. At labels cor:U-form and cor:low-main-term, original first endpoint is a smooth factor times (f_x(w)−C_x) times H_marks(w). Our version additionally includes 1_(M|w). In each tuple term put w=l n, then expand H_marks(n) into the finite divisor model d'|n. All l,d' are coprime M and k (k≤L^C is major-arc denominator; these primes are much larger). Thus at w=l d' v the added restriction is simply M|v. Sum over v modulo K1=lcm(k,M) rather than k. The complete residue average is now
    (1/K1) Σ_(a mod K1, M|a) e(h l d' a/k).
Multiplication by the unit l d' modulo K1 permutes its M-divisible residues; therefore this average is independent of l,d'. The main integral factor still depends on l only through 1/l, exactly as in the source, and is cancelled by the subtracted constant times C_x. The additional fixed modulus M in the bounded-variation errors does not change the log-saving estimates. The truncated divisor model errors are still bounded in absolute value by the original errors because the extra indicator is ≤1.

(c) High-time comparison major arcs. In the tuple term the source extracts one small prime p_s and one long prime p_l, writing w=p_s p_l u. Both extracted primes are coprime M, so M|w iff M|u, and the residual coefficient in cor:u-coefficient just acquires 1_(M|u). Its divisor moment and normalized coefficient bounds are unchanged. In the constant term w=p_s n likewise M|w iff M|n. The extraction identity cor:extract-small is preserved because the indicator is invariant under removal of p_s; no marked label dependence is introduced. Rational phase separation can keep this indicator in the residual class restriction; equivalently enlarge the modulus to lcm(k,M), still a fixed log power. The long-prime estimate, arbitrary coefficient mean-square, small-prime exceptional times and sparse Gram estimates all have the same hypotheses; the extra 0/1 restriction decreases the squared coefficient bounds. In the constant truncated model n=d'v, the condition M|n becomes M|v because d' coprime M, and the old residue class mod k becomes one (or no) residue class mod lcm(k,M). This enlarged fixed-log-power modulus is allowed in the elementary and high-frequency log-phase estimates (cor:constant-medium, cor:constant-high). Model errors remain diminished by the bounded indicator. Thus the same arbitrary log-power saving holds on major arcs and all comparison correlations. This proves the modified thm:two-sided in full, using its exact source proof rather than an unproved invariance extension.

Returning to the proxy extraction in 07-extraction, its allocation, mark expansions and coefficient bounds involve the second-side product v=u+1. The extra M|u is simply carried by the first invariant centered endpoint: after all allocation steps source cor:correlation-to-use (label ext:correlation-to-use in file) appears with the indicator 1_(M|u). Every absolute discarded mass is bounded by the original because the indicator is nonnegative ≤1. Invoke the modified two-sided theorem just proved. Therefore restricted composite contributions are o(x/L) exactly as original, and presieve subtraction leaves the same small bound for weighted primes in the AP.

## 5. Mark removal and full law

The source's mean-square mark removal uses Z_b(u) nonnegative, whose independent divisor-model expectation is O(C_K/b). Add M|u in both progression remainder and final upper sieve, omitting sieve primes dividing M as in sections 2–3. Its main term is reduced by fixed 1/phi(M) and its errors unchanged, so the upper bound for prime mean-square error remains O_M(C_K/b) after normalization by x/L. The second Cauchy factor is bounded by restricted prime count, at most the unrestricted PNT bound anyway. Thus the final limsup tends to zero by the identical order: fix h then gamma,K; take finitely many arrays b; let x→∞; then b→∞ and h→∞. The constants in surviving sieve error may depend M but not h,K. This proves (I).

The original 08-poisson-dirichlet proof now applies conditionally: PNT in a fixed reduced AP gives #{x<p<=2x:p≡1 mod M}∼x/(phi(M)L), and small endpoint strips have the corresponding upper bound. The square-factor exceptions are bounded by the same all-integer count o(x/L), hence also o of this fixed positive-density prime class. Interior factorial measures, size-biased density of total mass one, and sorting are identical. This proves the fixed-one progression PD law and its Dickman consequence.

## 6. Nonabelian palette consequence and limits

Let K/Q fixed Galois including zeta_m if needed; E=K^commutator its maximal abelian subfield. By Kronecker-Weber choose a fixed M with E⊂Q(zeta_M). Within primes q≡1 mod M, complete splitting in K has relative density 1/[K:E]: the compositum K Q(zeta_M) over Q(zeta_M) has degree [K:E], since K∩Q(zeta_M)=E (intersection is abelian over Q and contains E). Chebotarev in the compositum gives exactly this ratio to the ordinary fixed-AP density. By the just-proved conditional PD law, the relative fraction with nonsmooth predecessor P^+(q−1)>Q^theta, for theta>1/2, tends to −log theta. Indeed Dickman rho(1/theta)=1+log theta on this range. Remove every nonsmooth prime from the split count, leaving fraction at least
    1/[K:E] + log theta + o(1)
of the AP prime population. If D'=[K:E]>1 and theta>exp(−1/D'), this is fixed positive, giving t≫Q/log Q many split smooth palette primes in every large dyad. This replaces the full degree D by the commutator order in the explicit PD-based nonabelian palette. For a Galois group with commutator size 2, for example, theta may approach e^(−1/2) and the earlier quadratic-character density-one kernel exponent approaches sqrt(e), rather than exp(1/[K:Q]). The specialized cubic and general character consequences likewise substitute e^(−1/D') for the earlier e^(−1/D).

The proof still does NOT give arbitrary small theta in nonabelian fields. It conditions only on an abelian congruence, not on the nonabelian Frobenius class itself. The source's Type I initial rough mass is not established with a Frobenius norm-count or class weight; finite character expansions available for M|u do not furnish such a weight. Thus arbitrary split smooth-prime supply in fixed nonabelian fields and unrestricted actual squareowner exclusion remain open here. No fixed-shift squarefree-infinitude claim.
