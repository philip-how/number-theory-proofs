# Actual square hits with large smooth divisors or large tame phase gcd

*AI-assisted proof note, December 2026. Unrestricted intermediate and isolated large square witnesses are not excluded.*

For \(p\ge5\) let \(t_p=\operatorname{ord}_p(2)\), \(u_p=\operatorname{ord}_p(-3)\). For a supporting prime (one dividing some \(2^n+3\)), the tame phase is a single class \(n\equiv a_p\bmod t_p\), and its phase gcd is
\[
 g_p=\gcd(a_p,t_p)=t_p/u_p .
\]
An ordinary square phase, when present, has period \(p t_p\); any nonordinary square is a supporting common-Wieferich square and has period \(t_p\). The following counts are for actual factors or squares, not just admissible local phases.

## A smooth large divisor of the tame order

Let \(\mathcal D\) be a menu of positive integers \(d\ge D\) and write \(R_b=\sum_{d\in\mathcal D}d^{-b}\). Count incidences on \(X<n\le2X\) and \(p\le P\) for which some \(d\in\mathcal D\) divides \(t_p\); the same bounds apply if it divides \(u_p\), since \(u_p\mid t_p\) on support. For first powers or nonordinary squares, the count is
\[
 O(PX R_2+P R_1).
\tag{1}
\]
For ordinary squares the count is
\[
 O(X R_2\log(2P)+P R_1).
\tag{2}
\]
Indeed \(p\equiv1\bmod d\) gives at most \(P/d\) integers \(p>1\), and each has at most \(X/d+1\) hits at first depth. For (2), in a dyadic prime block \(Y<p\le2Y\), at most \(2Y/d\) integers can occur and each contributes at most \(X/(Yd)+1\) rows. Summing the dyadic bounds gives (2). Overcounting incidences with several menu divisors is harmless.

For fixed \(A>0\) let \(y=(\log X)^A\), \(D=X^\delta\), \(\delta>0\), and \(\sigma=\max(0,1-1/A)\). If the menu consists of \(y\)-smooth \(d\ge D\), for \(b=1,2\) and any fixed small \(\eta>0\) with \(\sigma+\eta<b\), Rankin's argument gives
\[
 R_b\le D^{-b+\sigma+\eta}\prod_{\ell\le y}(1-\ell^{-\sigma-\eta})^{-1}
       =D^{-b+\sigma+\eta}X^{o(1)} .
\]
For the product bound, \(A(1-\sigma-\eta)<1\), so even summing \(m^{-\sigma-\eta}\) over integers \(m\le y\) contributes \(o(\log X)\). Thus for any fixed \(\epsilon>0\) the applicable incidence counts save a power of \(X\) over \(X\) at these prime cutoffs:
\[
\begin{array}{ll}
 P\le X^{1+\delta(1-\sigma)-\epsilon} &\text{for ordinary squares},\\
 P\le X^{\min(\delta(2-\sigma),\,1+\delta(1-\sigma))-\epsilon}
       &\text{for all prime factors, hence also all squares}.
\end{array}
\tag{3}
\]
In particular, for \(A=1\), \(D=X^{1-\epsilon/3}\), \(0<\epsilon<1\), almost every actual row has **no factor \(p\le X^{2-\epsilon}\)** with such a smooth large divisor of \(t_p\) or \(u_p\). The power saving also implies relative density-one clearance on prime exponent rows. This is a restriction on a **divisor of the order**, complementary to the [small smooth affine cofactor restriction](plus-three-affine-smooth-cofactor-exclusion.md).

There is a companion reciprocal-order bound without any height restriction on a fixed phase. If a supporting \(p\) has \(d\mid u_p\), \(d\ge p^{1/2+\epsilon}\), and \(d\) is \((\log p)\)-smooth, then the series of \(1/u_p\) over all such primes converges. On \(P<p\le2P\), this follows from \(O(P\sum_{d\ge P^{1/2+\epsilon}}d^{-2})=P^{-2\epsilon+o(1)}\) in that menu. With \(d\mid t_p\) the same proves convergence for \(1/t_p\). For any fixed nonempty set of \(s\) primes, restricting \(d\) to their monoid improves the threshold to
\[
 d\ge\sqrt p\,(\log p)^{(s-1)/2}(\log\log p)^{1/2+\epsilon}.
\]
In a dyadic \(d\)-interval the monoid contains \(O((\log d)^{s-1})\) integers, by fixing all but one prime exponent. For \(d\le P^{3/4}\) use Brun–Titchmarsh to gain \(1/\log P\) on the progression count (the ratio \(d/\varphi(d)\) is bounded in the fixed monoid). The dyadic \(p\)-block then contributes \(O(1/(\log P(\log\log P)^{1+2\epsilon}))\); for \(d>P^{3/4}\) the elementary count gives a power saving. Both are summable over \(p\)-blocks.

## Large tame phase gcd and nonunit prime-exponent rows

Suppose a witness has \(g_p\ge D=X^\delta\), \(0<\delta\le1\). In a block \(Y<p\le2Y\), it has \(u_p\le2Y/D\), and \(p\) divides \(3^{u_p}-(-1)^{u_p}\). The product of the candidate integers for \(u_p\le2Y/D\) has log size \(O((Y/D)^2)\), so there are \(O((Y/D)^2/\log Y)\) such primes. For an ordinary square count its rows with period \(p t_p\ge pD\). This gives, by dyadic summation,
\[
 O\!\left(\frac{XP/D^3+P^2/D^2}{\log X}\right)
\]
incidences for \(p\le P\). For common-Wieferich squares one can use their tame period \(t_p\ge D\), so the corresponding coarse bound is \(O((1+X/D)(P/D)^2/\log X)\). The union count here uses only primes \(p>D\), so \(\log Y\gg_\delta\log X\).

On a prime exponent \(r\in(X,2X]\), \(g_p>1\) means \(g_p=r\). Thus each such owner is counted for at most one prime row, and \(u_p\le P/X\). For ordinary primes the count is \(O((P/X)^2/\log X)\), hence is \(o(X/\log X)\) through any \(P=o(X^{3/2})\). For common-Wieferich primes the candidate integer \(3^{u_p}-(-1)^{u_p}\) is actually divisible by \(p^2\). The [verified effective abc estimate](plus-three-early-hit-density-criterion.md#ordinary-and-common-wieferich-witnesses) bounds its log radical defect by \(O(u_p/L_3(u_p))\), with a harmless extension at small \(u_p\). Summing the budgets gives \(O((P/X)^2/(\log X\,L_3(P/X)))\) possible owners. In particular almost all prime rows have no common-Wieferich square with nonunit exponent phase and
\[
 p\le X^{3/2} L_3(X)^{1/2-\epsilon}.
\]
Finally, if the target order \(u_p\) is additionally \((\log X)^A\)-smooth, the candidate log budget is \(O((P/X)^{1+\sigma+\eta}X^{o(1)})\) by the same Rankin argument for the number of such \(u_p\). Both ordinary and nonordinary nonunit phases are then negligible through \(P\le X^{1+1/(1+\sigma)-\epsilon}\), taking \(\eta\) sufficiently small. None of these estimates excludes unrestricted unit phases or large nonsmooth target-order witnesses.

For \(A=1\), the last power saving can be sharpened. Put \(L=\log X\) and \(\alpha=\log\log L/\log L\). For \(U\le X\), the \(L\)-smooth count is
\[
 \Psi(U,L)\le U^\alpha\prod_{\ell\le L}(1-\ell^{-\alpha})^{-1}
           \le \exp((1+o(1))\alpha L).
\]
For the last estimate split the product at \(\sqrt L\). Below it, each logarithmic factor is \(O(\log\log L)\); above it, each is \(O((\log L)^{-1/2})\) and there are \(O(L/\log L)\) primes. Both logarithmic contributions are \(o(\alpha L)\). Thus in the smooth-\(u_p\) branch one can take
\[
 P=X^2\exp\!\left(-(1+\epsilon)\frac{\log X\,\log\log\log X}{\log\log X}\right)
\]
and still get relative density-one clearance.

For \(u_p\) from the monoid of a fixed set of \(s\) primes, the \(O((\log U)^{s-1})\) count per dyadic \(u_p\)-interval yields \(\sum_{u_p\le U}u_p\ll U(\log(2U))^{s-1}\), and the checked defect sum has the extra divisor \(L_3(U)\). The ordinary cutoff for such nonunit owners becomes \(P=o(X^2/(\log X)^{s-1})\); the common-Wieferich cutoff becomes \(P=o(X^2 L_3(X)/(\log X)^{s-1})\). In particular, for a single prescribed prime base for \(u_p\), common-Wieferich square witnesses in this class are excluded through \(X^2 L_3(X)^{1-\epsilon}\) on a relative density-one set of prime rows.

For \(u_p\) a power of one fixed prime, one can go further using that \(p\) itself is prime. Write \(p=ru e+1\) with \(e\le P/(Xu)\). The [two-linear-form upper sieve](https://www.ford126.web.illinois.edu/wwwpapers/HR_shift.pdf), as in the proof of its Corollary 3, bounds prime pairs \(r,ru e+1\) with \(X<r\le2X\) by \(O((ue/\varphi(ue))X/\log^2 X)\), uniformly in this range of \(e,u\). This follows from deleting two classes except at primes dividing \(ue\), with the obstruction at 2 allowed to force zero pairs. Since \(\sum_{e\le E}e/\varphi(e)\ll E\) and \(u/\varphi(u)\) is bounded for powers of the fixed prime, the resulting bound per \(u\) is \(O(P/(u\log^2 X))\).

For an ordinary prime combine it with \(O(u/\log X)\) from divisors of \(3^u-(-1)^u\), and sum the minimum over the geometric sequence of \(u\)'s, splitting at \(u=\sqrt{P/\log X}\). The result is \(O(\sqrt P/\log^{3/2}X)\). For common-Wieferich primes the other bound is \(O(u/(\log X\,L_3(u)))\); in the near-quadratic range discard \(u\le\sqrt X\) at cost \(O(\sqrt X/\log X)\), and split the remaining \(u\)'s at \(\sqrt{P L_3(X)/\log X}\). This gives \(O(\sqrt{P/L_3(X)}/\log^{3/2}X+\sqrt X/\log X)\). Consequently the density-one cutoffs in this single-prime-power class improve to \(P=o(X^2\log X)\) for ordinary squares and \(P=o(X^2\log X\,L_3(X))\) for common-Wieferich squares. A sufficiently small fixed multiple of each endpoint gives positive-proportion clearance as well.
