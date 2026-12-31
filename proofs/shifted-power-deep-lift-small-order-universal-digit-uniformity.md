# Universal individual radix digit uniformity at deep principal lifts

This combines the [stationary-lift Fourier bound](shifted-power-actual-owner-lift-fourier-discrepancy.md) with a refinement for short tame orders. The large-tame-order case uses the classical Bourgain–Chang incomplete exponential sum result (already cited for dyadic square cofactors elsewhere in the repository); the new feature is unconditional uniformity in the tame order at sufficiently deep principal lifts, with a much shorter power threshold.

Fix a≥2,c≠0,e≥2, an actual moving odd prime p∤ac with p^e|a^n+c, and w=v_p(a^(p−1)−1). Assume e>2w, and set r=e−w, ρ=e/2−w>0. For every fixed ε>0, on every interval of N consecutive radix-prefix indices contained in [j0,n] with N≥p^(ρ+ε), the empirical phases of the actual integer cofactor U=(a^n+c)/p^e approach Lebesgue with power-saving discrepancy
 O_(a,c,e,ε)(p^−δ)
for some δ>0 depending only on e,ε. The assertion is uniform over the tame order d=ord_p(a) and the interval start, provided F_j0=a^j0/c_a is integral (where c_a is the fixed part of |c| supported on primes dividing a). Consequently individual radix word distributions are uniform in total variation even for words of length b≤δ' log_a p with a fixed sufficiently small δ'>0.

For example at any actual ordinary cubic owner (w=1,e=3), ρ=1/2. Thus for p≤n^(2−τ) and fixed τ>0, every prefix interval of length n^(1−τ/4) or longer has power-saving uniformity, without any tame-order hypothesis, including exterior p>n. This concerns the genuine single cofactor, not an auxiliary portfolio. In general e>2w may allow owner heights p≈n^(1/ρ−margin). No owner-count or squarefree-infinitude conclusion is made.

## 1. Short tame order: sharpened sparse-support completion

For each unit frequency 1≤h<p, the stationary-lift proof considered A=a^d, u=log(A)/p^w a p-adic unit, and g(t)=(A^t−1)/p^w. Within each tame class j=b+dt, 0≤b<d, the normalized complete twisted sums are
 S_b(k)=Σ_(t mod p^r) e_(p^r)(h a^b g(t)−kt).
As r>w, their exact Taylor calculation established |S_b(k)|≤p^(e/2), together with its derivative-stationarity congruence modulo p^(w+m), m=floor((r−w)/2). In particular the support satisfies the stronger condition
 k≡h a^b u mod p^w,
not just modulo p. This applies for p≥5; moving p guarantees it eventually. Each supported k is a unit; complete unweighted sums vanish because k=0 is off support.

For an arbitrary interval of N consecutive orbit exponents, let L_b be the number of t positions in its bth tame class, so Σ_b L_b=N exactly. Remove complete periods modulo p^r (zero sum). The residual interval has normalized Fourier coefficient bounded by
 min(L_b/p^r, C/||k||_(p^r))
for k≠0. Over a single residue class modulo p^w, the sum of these weights is
 O(L_b/p^r + log p/p^w).
Indeed the at most two closest terms to the endpoints 0,p^r cost ≤L_b/p^r each, and every remaining term has nearest-endpoint integer distance at least j p^w for some j≥1, with at most two per such step. Summing the resulting harmonic series gives O(log p/p^w), uniformly in the residue and in L_b. If L_b=0, the contribution is zero, which also satisfies this bound.

Fourier completion and the complete sum bound therefore yield uniformly for unit h
 |Σ_(j in interval) e_(p^e)(h a^j)| / N
 ≪ p^(e/2−r) + p^(e/2−w) d log p/N
 = p^(-ρ) + p^ρ d log p/N.
This is the improvement over simply summing by disjoint support modulo p: exploiting sparsity modulo p^w saves a full p^w factor in the second term while normalizing the nearest frequencies by their interval length. If d≤p^(ε/2) and N≥p^(ρ+ε), it gives power saving uniformly for every 1≤h<p. The fixed-frequency cutoff p−1 in Erdős–Turán introduces only a log p factor and 1/p, so interval discrepancy remains a negative power of p (with smaller exponent).

## 2. Large tame order: classical incomplete sums

If d>p^(ε/2), we use Bourgain–Chang, *Exponential sum estimates over subgroups and almost subgroups of Z_q^*, where q is composite with few prime factors*, Corollary 4.5, primary PDF https://math.ucr.edu/~mcc/paper/122%20NewExp.pdf#page=42, conditions (4.18) and bound (4.19). It gives a power-saving complete/incomplete sum over consecutive powers of an element when both its projection order at every prime dividing the modulus and the interval length exceed a fixed power of the modulus, whose number of prime factors counted with multiplicity is bounded.

For precision one can derive the exact arbitrary-interval form needed here directly from their Theorem 4.1 and product sum definition (3.39) in the same primary PDF. Let q=p^e and H=floor(p^α) with 0<α<min(ε/2,ρ+ε)/2. The set V={a^t mod q:0≤t<H} has distinct projections modulo p because H<d. Thus it meets each residue fiber in at most one point, and |V|=q^(α/e+o(1)); for a sufficiently small fixed gamma>0 it satisfies hypothesis (4.1), namely every fiber has <q^(−gamma)|V| elements with gamma less than (log_q|V|)/25. Theorem 4.1 supplies a fixed integer k and power saving in
 H^(−k) Σ_(t1,...,tk in [0,H)) e_q(h a^j a^(t1+...+tk))
uniformly in all integers j and every unit frequency h. The powers a^j are units, so the theorem is being applied to unit frequency h a^j. Averaging these bounded sums over j in the target interval gives the same power saving. For any fixed tuple, shifting the exponent interval by t1+...+tk changes its normalized sum by at most 2kH/N, which is polynomially small by the choice of α and N≥p^(ρ+ε). This proves the original normalized consecutive sum is power-saving too, including intervals longer than the group order. The averaging argument is a direct use of the named classical incomplete-sum machinery, not a new exponential-sum theorem. In particular it matches the spirit of Corollary 4.5 already used in the repository for large tame order at square depth.

Thus all unit frequencies 1≤h<p have a power saving uniformly whether d≤p^(ε/2) or d>p^(ε/2). Erdős–Turán again yields discrepancy O(p^−δ) after shrinking δ.

## 3. Actual cofactor phases and exterior cubic scale

As in the preceding notes, the exact actual prefix congruence yields frac(U/a^j)≡(a^(n−j) mod p^e)/p^e+c_*/(p^e F_j) modulo one. On the chosen consecutive prefix interval the latter perturbation is O_c(1/p^e) because F_j≥1. Reversing the orbit interval and expanding/contracting test arcs transfers the power-saving discrepancy. Summing discrepancies over the a^b radix intervals gives total variation O(a^b p^−δ), which is a power saving after taking δ'<δ.

At ordinary cubic depth w=1, e=3, ρ=1/2. If p≤n^(2−τ), choose any sufficiently small ε>0 so (2−τ)(1/2+ε)<1−τ/4 (for 0<τ<2); then N≥n^(1−τ/4)≥p^(ρ+ε). Thus the theorem covers every such actual moving cubic owner uniformly, exterior or otherwise. Unlike the preceding portfolio result, this concerns the original individual n-digit cofactor. For e=2,w=1 the condition e>2w fails, as expected; the known ordinary square-cofactor lower-word laws at that critical depth use a different small-order bridge.

The only new analytic estimate here is the sharper use of sparse Fourier support modulo p^w for short tame orders, derived from the previously stationary calculation. No unconditional density or existence assertion about actual owners is made.