# Exact depth-weighted positive relation monoid and short signed class lattice at actual simple factorial owners

31 Dec 2026. AI-assisted research note, checked in a separate proof review; no priority or peer-review claim. Let \(c=\pm1\), n large, \(P_n(T)=\prod_{j=1}^n(T+j)\), \(G_n=P_n+c\), \(E=\mathbf Q(\alpha)\), \(G_n(\alpha)=0\), \(O=\mathbf Z[\alpha]\). Put \(F=|n!+c|\). All its rational prime divisors exceed n. Select distinct rational prime divisors p_i>n+1 of F at which the canonical root zero is simple (\(H_n\not\equiv0\bmod p_i\)). Let \(h_i=v_{p_i}(F)\) be their actual depths and \(\mathfrak p_i=(p_i,\alpha)\) their invertible degree-one natural-order ideals. The actual p-adic root \(\alpha_{p_i}\in\mathbf Z_{p_i}\) has exactly \(v_{p_i}(\alpha_{p_i})=h_i\), since \(G_n(0)=n!+c\) and the simple positive factor over Zp is linear with other factor constant p-unit. Its local ring is Zp on the positive component.

These are global actual prime-depth restrictions in Pic(O), not maximal-order class restrictions or a proof of squarefree infinitude.

The underlying normal form is established in [the natural-order norm theorem](canonical-factorial-natural-order-small-rough-norm-gap.md) and its [uniform extension](canonical-factorial-natural-order-uniform-signed-class-box.md).

## 1. Principal positive relations: exact only the original full row relation

Fix any constant \(\tau\in(0,1/6)\). For sufficiently large n, consider any nonnegative exponents k_i, not all zero, bounded by
\[
 0\le k_i\le \tau n h_i.
\]
Write \(J=\prod_i\mathfrak p_i^{k_i}\). Then J is principal **if and only if** the selected support includes every rational prime factor of F (all of which must thus have simple canonical root), and \(k_i=s h_i\) for every factor, for a single positive integer s. Extra listed zero exponents cannot occur in a nontrivial relation unless their primes are not actual factors (by assumption all listed primes are actual). There is no need for a polynomial prime-height cap or fixed depth. The hypothesis is normalized by the actual depths.

There is a stronger conclusion at subfactorial total norm: if instead one only assumes \(\log N(J)=o(n^2\log n)\) uniformly along the sequence and \(k_i\le(1-\epsilon)n h_i\) for any fixed ε>0, the same exact classification holds.

### Proof

If J is principal, take a generator γ∈O. Its absolute norm is \(N=N(J)=\prod p_i^{k_i}>1\). In each of the selected degree-one local branches the ideal requires \(p_i^{k_i}\mid g(\alpha_{p_i})\) for every integral polynomial representative g of any generator (units don't change the ideal). Since \(\alpha_{p_i}\equiv0\bmod p_i^{h_i}\), every such g satisfies the stronger actual depth congruence
\[
 p_i^{\min(k_i,h_i)}\mid g(0).
\]
Thus the product B of these truncated powers divides g(0), and
\[
 \log B=\sum_i\min(k_i,h_i)\log p_i
       \ge\frac{\log N}{\tau n}
\]
under the displayed positive-exponent bound, for n large (τn≥1). Under the alternative bound use τ=1−ε.

Now produce a same-ideal reduced g with a small constant coefficient. The existing uniform norm normal form applies here. In the linear-depth box, log N≤τ n log F≤(τ+o(1))n²logn. Choose fixed σ with τ<σ<1/6 and small η>0 with τ<1−4σ−η (possible since τ<1/6). The fixed-σ normalized construction (integer unit balancing, interpolation, integer divided differences, mismatch factor removal) gives a same-unit-orbit g with degree d≤(4σ+η+o(1))n, all g(-j) nonzero, and \(\prod_j|g(-j)|=(1+o(1))N\). The final relative comparison is valid because its house after mismatch removal/reinsertion and final integer-root removal is at most exp((.5+3σ+o(1))nlogn), below exp(nlogn). Since d stays bounded away from n, the root-distance product bound after deleting at most d nearest integer nodes gives
\[
 \log N+o(1)\ge d((n-d)\log n-O(n)),
\]
and hence \(d=O(\log N/(n\log n))\) uniformly (if d=0 trivial). Its coefficient bound is
\[
 \log |g(0)|\le\frac{\log N+o(1)}{n-d}+O(d)
\]
when g(0) nonzero. For d=0 use log|g(0)|=log N/n. Here \(O(d)=o(\log N/n)\) uniformly by the root-distance bound. Also \(N\ge \min p_i>n\), ensuring the o(1) in numerator is negligible. We obtain \(\log|g(0)|\le(1/(1-4\sigma-\eta)+o(1))\log N/n <\log N/(\tau n)\le\log B\). Thus g(0) must vanish, because B is a positive integer divisor of it.

Under the alternative subfactorial log norm, the uniform C=o(n) version gives d=o(n) and \(d=O(\log N/(n\log n))\), with the same coefficient bound, yielding \(\log |g(0)|\le(1+o(1))\log N/n<\log N/((1-\epsilon)n)\). Thus again constant zero. No exact integer norm rounding assumption is used.

Since g(0)=0, g belongs to T·Z[T], so \(g(\alpha)\in\alpha O\), whence the principal ideal J is contained in \(\alpha O\). For any rational prime q dividing F that is omitted from the selected positive support, J localizes to the full O at q while α is a nonunit there (absolute norm divisible q), contradiction. Thus every actual prime factor of F is selected and has simple canonical root. In their positive degree-one branches \(\alpha O=\prod_i\mathfrak p_i^{h_i}\) by comparing the local factors: at p_i only the positive component has α nonunit, with valuation h_i, and at all other rational primes α invertible. Inclusion forces \(k_i\ge h_i\) for every i. Divide by \(\alpha O\); the integral principal residual J' has exponents k_i−h_i≥0. They still satisfy the same normalized bound and logN(J')≤logN(J). If not all zero, the same proof applies. Its estimates are uniform for every residual whose norm >1, so iteration terminates and forces every original k_i equal s h_i for the same integer s. The converse follows directly from the exact α relation. If some actual rational factor has singular canonical root or is p=n+1 (excluded from selected degree-one primes), the theorem simply forbids every nonzero positive relation in this range.

## 2. Individual class orders amplified by actual depth

If there is another rational prime factor of F besides a simple p, the support consisting only of p is incomplete. Thus \(\operatorname{ord}_{\mathrm{Pic}(O)}[\mathfrak p]>\tau n h\) for every fixed τ<1/6, at arbitrary prime height and actual depth h=v_p(F), including h growing with n. This generalizes the earlier fixed-depth simple all-height class bound, and for h=2 gives >n/3−εn.

If h is fixed and \(\log p=o(n\log n)\), then for k≤(1−ε)n h, log p^k=o(n²logn) and the alternative theorem gives order > (1−ε)n h. The nontrivial cofactor condition is automatic in this fixed-depth subfactorial regime. In particular any actual simple exact-depth-two polynomial-height owner has natural class order ≥(2−o(1))n, a factor two improvement on the prior depth-insensitive bound. Pure power rows for fixed polynomial p at any depth are impossible by the preceding LTE argument. At arbitrary pure power support all simple, the exact relation \(\mathfrak p^h=\alpha O\) is of course allowed and all normalized short positive relations are its integer powers.

## 3. Complete short signed relation lattice modulo the full depth vector

Now assume the complete rational prime factorization of F consists of the selected simple exterior primes p_i>n+1 (no singular or omitted factor), and write actual depth vector \(h=(h_i)_{i=1}^r\). Let \(v\in\mathbf Z^r\) be any signed vector for which \(\prod_i\mathfrak p_i^{v_i}\) is principal. Define the normalized spread
\[
 \operatorname{spr}(v)=\max_i(v_i/h_i)-\min_i(v_i/h_i).
\]
For every fixed \(\tau<1/6\), if \(\operatorname{spr}(v)\le\tau n\) then \(v=s h\) for some integer s, for large n. To see this choose integer \(a=\lceil-\min_i(v_i/h_i)\rceil\), allowing negative a. Set \(k=v+a h\), nonnegative integer vector with \(\max_i k_i/h_i<\operatorname{spr}(v)+1\). Since h is the known principal relation, the new product is principal. If k=0 already v=−a h; otherwise choose fixed τ' slightly larger than τ but less than 1/6 and apply §1 to k to get k=s' h. Undo shift. Conversely every integer multiple of h is a principal relation.

Thus the entire class relation lattice, in a full linear-width strip transverse to the known row relation, is exactly \(\mathbf Z h\). This includes mixed signs without clearing denominators (adding the known principal α relation is the key).

In particular for any fixed δ∈(0,1/12), the box
\[
 0\le v_1<h_1,\qquad
 0\le v_i\le\lfloor (1/12-\delta)n h_i\rfloor\ (2\le i\le r)
\]
maps injectively into Pic(O) via ideal classes: the normalized spread of the difference of two vectors is at most \(2(1/12-\delta)n+O(1)<(1/6-\delta)n\), so a principal difference must be integer multiple of h; its first coordinate has absolute value <h_1, so the multiple is zero. Therefore
\[
 |\mathrm{Pic}(O)|\ \ge h_1\prod_{i=2}^r\left(1+\lfloor (1/12-\delta)n h_i\rfloor\right)
\]
for every such all-simple row, with any chosen anchor prime labeled 1. This depth-weighted product box has no polynomial-height bound. It is an actual class inventory restriction, not a contradiction to the possibility of large class groups or an arbitrary singleton square owner.
