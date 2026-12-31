# Finite-depth simple factor-slot matching from rank summability alone

This replaces the overly strong global logarithmic bank assumption in the earlier slotwise high-valuation gcd theorem by its actual needed hypothesis. The global \(O(\log X)\) bank trajectory under finite depth-e owner support was already excluded by the [quadratic native growth theorem](shifted-power-unbounded-contact-quadratic-native-growth.md); moreover the new [local rank-sum pressure](local-native-bank-growth-rank-sum-dichotomy.md) excludes even logarithmic lower-count scales in the presence of rank summability. The present assertion uses no bank upper bound whatsoever, so its hypothesis is not excluded by those known growth obstructions.

Fix a finite menu \(\mathcal C\) of odd shifts \(c>1\), and fixed \(e\ge2\). Suppose each designated original shift has only finitely many primes ever reaching depth e. Let F contain these finite owner exceptions and the fixed coefficient/resultant primes. Outside F all actual primes p are W2 and their actual depth in any designated shift they hit is fixed on its tame class, between 1 and e−1 and strictly below \(w_p=v_p(2^{d_p}-1)\), \(d_p=\operatorname{ord}_p2\). Assume only
\[
\sum_{\substack{p\notin F\\p\text{ actual to at least one }c\in\mathcal C}}\frac1{d_p}<\infty.
\tag{1}
\]
No logarithmic or other counting upper bound on the global actual bank is used.

**Theorem.** There exists a function \(\omega(N)\to\infty\), depending on the actual rank tail and the fixed menu, such that for every \(c\in\mathcal C\), on both original and reciprocal rows through exponent N, all but o(N) rows have the following property: every fixed cyclotomic or fourth-power split factor-slot contains at least one actual prime p outside F with \(d_p>N\omega(N)\), and the positive multiplicities of all such primes in that slot have gcd one. At e=3, every such slot therefore contains a valuation-one W2 prime with \(d_p>N\omega(N)\). For higher e, any slot devoid of a high valuation-one prime must have at least two distinct high primes.

Suppose the menu uses just one primitive core d, with any fixed odd menus \(K_\nu\) across its 2-primary layers. Put \(L=\sum_\nu\Lambda(d^{2^\nu},K_\nu)\), as in the verified factor-height packing. Then at e=3, (1) implies the full simple native coefficient
\[
\boxed{\liminf_{X\to\infty} B_1(X)/\log_2 X\ge2L,}
\tag{2}
\]
where \(B_1(X)\) counts distinct actual W2 primes through X outside F with valuation-one occurrence to at least one of these shifts, hence ordinary to the primitive core d. The matching can be chosen in actual factor-slots of height at most X, and with \(d_p/\log_2 X\to\infty\) uniformly across the chosen matches. At arbitrary e the earlier count-versus-multiplicity inequality \(B_1(X)\ge4L\log_2X-B(X)-o(\log X)\) remains true (and may be vacuous because the actual bank B(X) need not be small).

## 1. Tight cofactor proof uses only (1)

Choose a fixed A>1 (sufficiently large for all same-core label-order checks if needed), and first define high primes by \(p\notin F,\ d_p>AN\). For all other, low primes, the proof of the earlier slotwise theorem §1 works verbatim. For p>Z outside F with \(d_p\le AN\) there are at most \(N/d_p+1\le(1+A)N/d_p\) occurrences per side per shift. The sum of these proportion bounds tends to zero as fixed Z grows, by (1). Fixed exceptional p∈F have valuations above J on at most \(N/\operatorname{ord}_{p^J}2+1\) rows, so a fixed large J makes their aggregate exceptional fraction arbitrarily small. On all other rows the full low cofactor divides a fixed integer consisting of primes ≤Z capped at e−1 and fixed F capped at J−1. In particular every slot's low cofactor belongs to a fixed finite set on all but an arbitrarily small proportion of rows.

For each fixed slot polynomial \(G\in\mathbb Z[T]\) (positive degree, simple roots, nonzero constant term), the slot value is \(G(2^m)\) on a fixed subclass, with m growing affinely with the row exponent. For each fixed Q and \(k\ge2\), the equation \(G(2^m)=Qy^k\) has finitely many m by Siegel's theorem on the affine curve \(Qy^k=G(x)\), x inverted: k distinct missing geometric points over x=0 and at least one missing over infinity, with geometric irreducibility from the valuation one at a simple root of G. The S-integrality of x, x^{-1}, y at a fixed S follows directly. These are exactly the hypotheses already checked in the previous slotwise proof.

If a slot has no high prime, its value is a fixed low cofactor and this occurs only finitely often. If the gcd of all its high multiplicities exceeds one, some \(2\le k\le e-1\) divides that gcd, and the slot is a fixed low cofactor Q times a kth power, again only finitely many m for each Q,k. The finitely many possible factor types, cofactor values and k yield only finitely many exceptions outside each arbitrarily small cofactor-tail set. Let the tail fraction tend to zero. Thus the gcd-one statement holds in all but o(N) rows with the initial threshold AN. The row-level low-product total-variation Haar law likewise follows solely from (1), by fixed finite periodic truncations of this same argument, but no squarefree density conclusion from a minimal count is made.

## 2. Superlinear threshold from the reciprocal-rank tail

Put
\[
T(N)=\sum_{p\notin F,\ p\text{ actual},\ d_p>AN}1/d_p\to0.
\]
Choose \(\omega(N)\to\infty\) with \(\omega(N)T(N)\to0\), \(\omega(N)>A\) eventually; for example \(\omega(N)=\min(\sqrt N,T(N)^{-1/2})\) when the tail is positive, and \(\sqrt N\) if it vanishes. Then the number of actual p with
\[
 AN<d_p\le N\omega(N)
\]
is at most \(N\omega(N)T(N)=o(N)\), simply because each contributes at least \(1/(N\omega(N))\) to that tail. Every such p occurs in at most one row per side per shift, hence in only O_\mathcal C(1) slots (coefficient/resultant exceptions are fixed). Remove **every slot** touching any such p, costing only o(N) slots and hence o(N) rows. For every surviving slot, its entire previous high product is unchanged when the cutoff is raised to \(N\omega(N)\). Thus its nonemptiness and valuation gcd-one property are preserved. No pointwise prime-height counting assumption is necessary.

In a single primitive core, the same exact large-order signed ratio and cyclotomic-index separation ensures disjoint primes across all distinct canonical labels and both sides; choose N proportional to \(\log_2X\) and use the \(2L\log_2X+O(1)\) eligible labels. The o(N) exceptional slots remain o(log X), and every good slot at e=3 has a simple high prime. Such a prime is ordinary to its own shift by the native-depth inequality and valuation one, hence to the primitive core by Fermat-quotient linearity in the fixed exponent (large primes do not divide those fixed exponents). This proves (2). At general e use the earlier count of one high prime per good slot, two or more if no valuation one occurs, giving the stated count-versus-multiplicity bound.

For unrelated independent cores the elementary common-divisor bound ensures shared high p have \(\log p\ll\sqrt N\), but (1) alone does not bound their NUMBER or force them all to be at bounded rank. Thus this proof does not assert an additive cross-core simple matching, only the separate per-slot gcd-one conclusion for the whole menu and each single-core coefficient. It also does not assert any general positivity of Haar avoidance or density of fully squarefree rows. No unrestricted fixed-shift squarefree-infinitude or eventual-good contradiction follows.
