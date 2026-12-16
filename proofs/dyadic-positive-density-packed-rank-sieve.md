# A packed-rank sieve on actual dyadic primitive-order rows

*AI-assisted proof note, December 2026. This excludes specified low-index witnesses, not all Wieferich squares.*

Fix a dyadic color \(e=s+1\ge1\) whose seed \(F_s=2^{2^s}+1\) is squarefree, and put \(A=2^e\). There is a positive relative natural density of primes \(P\) of this color, with squarefree odd order \(D=\operatorname{ord}_P(2)/A\), for which \(2^{2^sD}+1\) has no ordinary prime-square divisor and no square divisor from any prescribed finite list of Wieferich primes. In addition, these rows have no primitive witness \(q=1+A d k\) at any divisor rank \(1<d\mid D\) in either of the following menus (choose one):
- \(\omega(d)\le B\) and \(k\le K(d)\) for fixed \(B\ge1,\epsilon>0\), where for large \(d\),
\[
 K(d)=\frac{\log d}{(\log\log d)^B(\log\log\log d)^{1+\epsilon}};
\]
- \(\omega(d)\le c\log\log(3d)\) and \(k\le(\log(3d))^\kappa\), with fixed \(0<c<1,\kappa\ge0\) and \(\kappa+c(1-\log c)<1\).

Small-rank cutoffs may be assigned arbitrarily as fixed finite numbers. A primitive witness at rank \(d\) is a prime of order \(Ad\); the following proof actually excludes a rank if **any** prime of the displayed form exists. The selected \(P\) itself is not assumed ordinary.

## 1. Summability of bad ranks

Call a squarefree odd \(d>1\) bad when some \(q=1+A d k\) is prime in the menu. In a dyadic shell \(d\asymp Y\), write \(d=mr\) with \(r\) its largest prime divisor, so \(r\ge Y^{1/B_Y}\), where \(B_Y\) is the cap on \(\omega(d)\) in the shell. For fixed \(m,k\) use the dimension-two Selberg upper-bound sieve on \(r\) and \(1+Akmr\) in an interval of length \(\asymp Y/m\). Its singular factor is \(\ll G(m)G(k)\) with \(G(u)=\prod_{\ell\mid u}(1+C/\ell)\) for an absolute large \(C\) (constants may depend on \(A\)). Indeed all sufficiently large prime moduli not dividing \(Akm\) give exactly two excluded residues. The sieve is uniform: the individual congruence error is bounded by the number of excluded residue classes, and a fixed small power of the interval length as level absorbs the accumulated errors. All counted prime values exceed the corresponding sieve cutoff since \(r\ge Y^{1/B_Y}\) and \(Y/m\asymp r\).

The multiplicative function \(G\) has bounded first and second means; expanding \(G^j(n)\) for \(j=1,2\) over squarefree divisors gives a convergent series of local coefficients divided by the divisor. In particular \(\sum_{k\le K}G(k)\ll K\). Thus the shell count is
\[
 \ll \frac{YK(Y)B_Y^2}{\log^2Y}\,M(Y),\qquad
 M(Y)=\sum_{\substack{m\le 2Y,\ m\ {\rm squarefree}\\\omega(m)\le B_Y-1}}\frac{G(m)}m.
\]
For fixed \(B\), \(M(Y)\ll_B(\log\log Y)^{B-1}\) by the harmonic prime sum. For the growing menu weight by \(c^{\omega(m)}\), and bound its Euler product \(\prod_{\ell\le2Y}(1+cG(\ell)/\ell)\ll(\log Y)^c\). Removing the weight costs at most \(c^{-c\log\log Y+O(1)}\), giving \(M(Y)\ll_c(\log Y)^{c(1-\log c)}\). Converting the shell count to a sum of \(1/\phi(d)\) costs \(O_B(1/Y)\) in the bounded case and \(O(\log\log Y/Y)\) in the growing case. In either case the resulting dyadic series is summable, by the stated menu bounds.

## 2. A uniform tail on source primes

For \(d\le X^{1/3}\) the source primes \(P\le X\) with \(d\mid D\) lie in \(P\equiv1\bmod d\); Brun–Titchmarsh transfers the summable tail for bad \(d\) to an arbitrarily small fraction of \(X/\log X\). For a shell \(d=mr\asymp Y\ge X^{1/3}\), write \(P=1+hmr\) with \(h\ll X/Y=H\). If \(h\ne Ak\), apply the dimension-three upper-bound sieve to
\[
 r,\qquad 1+Akmr,\qquad 1+hmr .
\]
The extra singular factors are \(G(h)G(|Ak-h|)\), as the last two roots collide modulo a prime only if it divides their coefficient difference (up to the already counted factors). Small exceptional primes cost a constant, or give no triples; for large \(Y\) all three primes exceed the sieve cutoff. When the \(h\)-range is at least \(Ak\), Cauchy–Schwarz and the bounded second mean of \(G\) give an average \(h\)-factor \(O(1)\). Otherwise all arguments are \(O(\log X)\), giving the weak uniform bound \((\log\log\log X)^{O(1)}\) by Mertens and the size of the product of distinct prime factors. Harmless constants in the \(h\)-range do not change either bound.

Using \(\log(Y/m)\gg\log X/B_Y\), the off-diagonal contribution per shell is at most
\[
 \ll X K(2X) B_Y^3 M(X)(\log\log\log X)^{O(1)}/\log^3 X .
\]
Its sum over \(O(\log X)\) shells is \(o(X/\log X)\) in either menu. On the diagonal \(h=Ak\), count the pair sieve only; the bound per shell is \(\ll Y K(2X) B_Y^2 M(X)/\log^2 X\), again sufficient after geometrically summing \(Y\le X\). This proves the required uniform tail despite the growing order of the ranks.

## 3. Positive density on the actual rows

Use the [independent odd valuation law for the order, conditional on color](dyadic-squarefree-order-prime-density.md). Impose the following decreasing events on the independent odd valuation coordinates: forbid each bad rank as a divisor of \(D\); forbid squares dividing \(D\); forbid the finitely many actual Wieferich ranks on the prescribed list; and forbid \(q d_q\mid D\) for every ordinary color-\(e\) prime \(q\) of odd order \(d_q\). For the last condition, the ordinary primitive valuation is one, so its exact square-divisibility criterion is \(q d_q\mid D\) by lifting. For the Wieferich list the bad rank cannot be 1 because the seed is squarefree. All the forbidden integers are odd and greater than one.

For any fixed odd integer \(u>1\), the chance of \(u\mid D\) at the fixed color is at most \(1/\phi(u)\), by the cyclotomic condition \(u\mid P-1\) (its odd field is disjoint from the fixed dyadic fields) or directly by the odd valuation law. The ordinary exclusions have summable \(1/\phi(qd_q)\), with uniform prime tail, by the order-count estimate in the linked note; squares have the same property by the elementary squarefree sieve. The bad ranks were handled in §§1–2. Thus by positive association for decreasing events in an independent product, every finite intersection has probability bounded below by the same positive product. The uniform tails transfer the finite distribution to the full intersection and show it has positive natural relative density in the fixed color. For each bounded \(D\), only finitely many \(P\) can arise, because they divide \(2^{2^sD}+1\); the assertion therefore concerns infinitely many actual rows.

Large-index Wieferich squares and those at ranks outside the chosen menu remain possible.
