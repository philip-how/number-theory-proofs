# Uniform all-degenerate normalized factorial Weierstrass degree and depth measure

This is an extension of the analytic normalized block lift in repository proof factorial-tame-harmonic-gamma-blocks.md (16 Dec). That note already gives the restricted analytic interpolation, nonstationary isometry, quadratic critical disk and next cubic polynomial. The new claim below bounds the full Weierstrass degree and all high-depth lift measures without any nondegeneracy assumption. It concerns normalized block indices, not the actual first block incidence.

Let p≥5 be prime, 0≤n<p, and c∈Z_p^× an ordinary target n!≡−c mod p. Let G_n(k)=(-1)^k∏_{a≤kp+n,p∤a}a on integers k≥0, extended to Z_p as in the earlier note; L_n(k)=log(G_n(k)/n!). Define the positive integer

    ell = min(n,p−1−n), when 1≤n≤p−2,
          p−1, when n=0 or n=p−1;

and put

    V= floor(2 + (2 psi(ell)+log 2)/log p),

where psi(m)=log lcm(1,...,m). For sufficiently large p, uniformly in the row and target, there exist integers 1≤a≤V, 0≤d≤a, such that the analytic function

    f(k)=log(G_n(k)/(−c))

factors as p^a U(k) W(k), where U∈Z_p⟨k⟩ is a unit with U(k)∈Z_p^× for all k∈Z_p, and W∈Z_p[k] is monic of degree d. Consequently there are at most d exact p-adic normalized roots. For every h>a, if d>0 then the uniform Haar measure of {k:v_p(G_n(k)+c)≥h} is at most

    min(1, d p^(−ceil((h−a)/d))).

If d=0, there are no normalized roots or lifts beyond depth a. In particular, at depth V+1 every row and ordinary target has normalized lift measure at most V/p≪1/log p (uniformly even for all highly degenerate stationary contacts). More locally V=2+O(ell/log p). This does not estimate whether physical k=0 belongs to the lift set.

## Exact oddness and an unconditional nonzero even coefficient

All-depth reflection, obtained by pairing p-units in [1,p^h−1], says

    G_n(k) G_s(−1−k)=(−1)^(n+1),    s=p−1−n.

Moreover G_{p−1}(k)=−G_0(k+1) by the integer product definitions, hence by analytic continuation. Taking n=0 gives G_0(k)G_0(−k)=1. Since G_0(k)∈1+pZ_p, its logarithm L_0 is odd as an analytic function. The restricted power series identity holds (a nonzero analytic power series cannot vanish on all Z_p; equivalently use Strassmann's theorem). The complete-block contribution to L_n is exactly L_0, so

    L_n(k)=L_0(k)+Σ_{r≥1} (−1)^(r+1) p^r H_n^(r) k^r/r.

Thus its coefficient of k² is exactly −p² H_n^(2)/2, a nonzero rational for every n≥1. Write D=lcm(1,...,n). The positive integer D² H_n^(2) is less than 2D² because Σ_{a≥1}a^(−2)<2. Since p>n, D is a p-unit, and

    v_p([k²] L_n) = 2+v_p(H_n^(2))
      ≤ floor(2+(2 psi(n)+log2)/log p).

For n=0 use reflection to s=p−1. For all other rows reflect to the smaller positive index ell if necessary: put −c'=(−1)^(n+1)/(−c), an ordinary p-unit target at s. Then f_n(k)=−f_s(−1−k). Affine substitution k→−1−k is an isometric automorphism of the restricted power series algebra with respect to Gauss norm. In addition, after factoring out the Gauss valuation, it preserves the exact degree of the nonzero reduction polynomial modulo p (substitution of nonzero slope cannot lower leading degree). Hence we may prove the asserted bound after using the positive row ell. The Gauss valuation a of f is at most the displayed integer V, and a≥1 by ordinary contact.

## Coefficient-degree bound

We show every coefficient of degree j>a in f has valuation >a. The constant target log changes only degree zero. Write the complete-block series

    L_0(k)=k log(1−pW_p)
       +Σ_{r≥1} ((−1)^(r+1)p^r H_{p−1}^(r)/r) S_r(k),

where S_r(k)=Σ_{i=0}^{k−1}i^r. The exact coefficient of k^j in S_r (1≤j≤r+1) is binom(r,j−1) B_{r+1−j}/j. If r≤p−2, then r and j≤r+1<p are p-units, all involved Bernoulli numbers with index at most r have p-integral denominators by von Staudt–Clausen, and H_{p−1}^(r)≡0 mod p. Thus every coefficient of the r-th complete-block term has valuation at least r+1≥j, for all its degrees j.

If r≥p−1, the crude estimate on all coefficient valuations is

    r−v_p(r)−floor(log_p(r+1))−1
       ≥ r−2floor(log_p(r+1))−1.

For p sufficiently large and r≥p−1 this is at least p−4: at the start r=p−1 it is p−4, then increases within each interval of constant floor log, and at successive jumps the new starting value also increases. The partial-block term of degree r≥p−1 has valuation ≥r−v_p(r)≥p−2. For r<p−1, its coefficient valuation is at least r. The constant-width linear term is of degree 1. Finally V≤2+O(p/log p)<p−4 for sufficiently large p by Chebyshev's bound psi(n)=O(n). Therefore all high-index complete and partial block contributions have valuations >V, and every coefficient of degree j>a from the low-index terms has valuation ≥j>a. The convergence and integral restricted-power-series structure follow from these coefficient estimates, or the previous interpolation lemma.

Hence p^(−a)f has at least one p-unit coefficient and modulo p its polynomial degree d is at most a≤V. The reduction may be a nonzero constant, in which case d=0. By Weierstrass preparation for the single-variable restricted p-adic power series algebra, p^(−a)f factors as an invertible restricted series times a monic degree-d polynomial over Z_p. The unit has nonzero constant reduction and therefore has unit value everywhere on Z_p. This proves the claimed factorization (the ordinary target log is fully included).

## Root and lift count

For f(k)=log(G_n(k)/(−c)) we have v_p(f(k))=v_p(G_n(k)+c) at every k since the argument is always a principal unit. Every algebraic root alpha_i of the monic polynomial W lies in the closed unit disk, as its coefficients are p-integral. Count multiplicity when listing i=1,...,d. For h>a and v_p(W(k))≥h−a, the identity v_p(W(k))=Σ_i v_p(k−alpha_i) forces v_p(k−alpha_i)≥(h−a)/d for some i, including infinite valuation at an exact root. For each fixed i, the set of rational p-adic integers satisfying this ball condition is empty or a single congruence class modulo p^ceil((h−a)/d): any one k_0 in it gives the equivalence by the ultrametric inequality, and differences of rational p-adic integers have integer valuations. Union bound gives the displayed measure. Taking h=V+1 gives a≥1, h>a and d≤V, yielding V/p. Exact roots number at most d by the polynomial factorization. All p-adic measures are over the normalized block coordinate k; no distribution assumption at the actual block k=0 is made.

## Pointwise finite higher-degeneracy prime budget

For each fixed n≥1 and prime p>max(n,3), define the target-independent nonconstant Gauss valuation

    a_n(p)=min_{j≥1} v_p([k^j] L_n).

(The exact k² coefficient shows it is finite.) Put B_n=lcm(1,...,n)^2 H_n^(2), a positive integer less than 2 exp(2 psi(n)). For every exterior p,

    (a_n(p)−2)_+ ≤ v_p(B_n).

Multiplying by log p and summing over all exterior primes (no height cutoff) gives the pointwise budget

    Σ_{p>max(n,3)} (a_n(p)−2)_+ log p
       ≤ log B_n ≤ 2 psi(n)+log 2.

In particular for every h>2, the log mass of primes with a_n(p)≥h is at most (2 psi(n)+log2)/(h−2), and the number of such primes is at most this quantity divided by log(n+1). This concerns the exact factorial row n, regardless of ordinary target or actual-owner occurrence. For an ordinary target having valuation of the constant term below a_n(p), the Gauss-reduced polynomial is a nonzero constant, and there are no normalized roots. Otherwise its full Gauss valuation is a_n(p), and for sufficiently large p its Weierstrass degree is at most a_n(p), by the preceding coefficient argument. Thus if N_p is the maximum number of exact normalized roots over all ordinary p-unit targets (zero if no target is chosen), then for all sufficiently large n

    Σ_{p>n} (N_p−2)_+ log p ≤ 2 psi(n)+log 2.

This bounds the total excess above quadratic normalized branching over all primes for each fixed row, even highly degenerate ones. It is not a bound on the actual depth of k=0: an actual square owner may have valuation larger than a_n(p), and degree one or two already permits a zero of arbitrarily high p-adic depth at a specified coordinate. The first-block obstruction therefore survives.
