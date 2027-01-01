# Long prime-seed grids: a nearly square-root-logarithmic true contact-period cutoff

1 January 2027. This strengthens the [quantitative gcd and short-prime-grid period cutoff](quantitative-gcd-and-polylog-prime-seed-period.md). The seed axis may be polynomially longer than the auxiliary axis; this lets us avoid multiplying the exception count by the whole interval length. The exact prior quantitative gcd theorem and elementary cyclotomic norm identity are used as inputs. No fixed-shift squarefree-infinitude conclusion is asserted.

Fix multiplicatively independent coprime integers \(a\ge2, |c|>1\), with signed \(c\); take fixed \(0<\delta<1\), \(\epsilon>0\), write \(Y=\lfloor L^{1+\delta}\rfloor\), and use prime seeds \(Y/2<n\le Y\) with ordinary-to-\(a\) auxiliary primes \(L\le\ell\le4L\). For \(L\) large, these ranges are disjoint. For each actual odd source \(q\ne\ell\) dividing \(\Phi_{2\ell}(a^n,c)\), the ratio \(z=-a^n/c\) has exact order \(\ell\) and, because \(n\) is odd, \(z=(-a)^n/c\). A low-residue source has \(v_\ell(q-1)=1\); put \(d=\operatorname{ord}_q(a)=\ell^be\), \(b\in\{0,1\}\), \(\ell\nmid e\). Use the elementary weighted norm congruence from the [mixed-incidence theorem](elementary-cyclotomic-low-residue-mixed-source-theorem.md), in which only these low-residue sources have nonzero summands and the weight multiplying \(v_q(\Phi_{2\ell}(a^n,c))\) is fixed for \(q\). Its right-hand affine-exponential target has the constant-matching bound \(2+\sqrt{2\ell}\) on an interval of at most \(\ell\) consecutive progression indices, provided the progression step is prime to the ordinary auxiliary \(\ell\). These are exact algebraic identities, not a probabilistic model.

Set
\[
 T=\left\lfloor\frac{\sqrt{\log L}}{(\log\log L)^{1/2+\epsilon}}\right\rfloor,
 \qquad \tau=\frac{(\log\log L)^{1/2+\epsilon/2}}{\sqrt{\log L}}.
\]
Then \(\tau T=o(1)\) and \(H=\operatorname{lcm}(1,\ldots,T)\le T^T=L^{o(1)}\). The quantitative Evertse–Ferretti gcd result proved in the companion note gives
\[
 \#\{N:\log\gcd(a^N-1,|c|^{2N}-1)\ge\tau N\}
 \le\exp(O_{a,c}(\tau^{-2}\log(2/\tau)))=L^{o(1)}.
\]
Indeed \(\tau^{-2}\log(2/\tau)=O(\log L/(\log\log L)^\epsilon)\). Discard an auxiliary \(\ell\) if any \(\ell e\), \(1\le e\le T\), belongs to this exceptional set. Each such exceptional integer has at most one prime factor in \([L,4L]\) because \(e\le T<L\). Thus only \(L^{o(1)}\) auxiliaries are discarded, and the inequalities hold uniformly over every retained auxiliary and its small periods.

If \(b=0,e\le T\), the source divides \(a^e-1\), which is smaller than \(L<q\) for sufficiently large \(L\). Thus no such source remains. For \(b=1,e\le T\), one has
\[
 q\mid\gcd(a^{\ell e}-1,|c|^{2\ell e}-1),\qquad q\ge\ell e+1.
\]
The first statement follows because the actual ratio has order \(\ell\), so the order of \(-c\) divides \(\ell e\). The second follows from \(\ell e\mid q-1\). If \(B_{\ell,e}\) counts the distinct possible low-residue primes of exact normalized period \(e\), then \(B_{\ell,e}\le\tau\ell e/\log(\ell+1)\).

## Whole-prefix anomaly bound

We work even on the whole integer prefix \(1\le n\le Y\). For each counted source \(q\), the congruence \((-a^n/c)^\ell=1\bmod q\) is one residue class modulo \(e\), whenever nonempty. On that class, the unwanted residue \(-a^n/c=1\bmod q\) is exactly one subprogression modulo \(\ell e\) if present, the hole. The actual \(\Phi_{2\ell}\) valuation on all other active indices equals the valuation of \(a^{\ell n}+c^\ell\) (with the denominator a \(q\)-unit). Since the source is odd and coprime to \(ac\), all factors divided out are units there.

Write the active \(e\)-class as \(n=r+ej\), and put \(s=v_q(a^{\ell e}-1)\ge1\). For two distinct indices \(j,j'\), the difference between their numerator values has exact \(q\)-adic valuation
\[
 v_q(a^{\ell(r+ej)}-a^{\ell(r+ej')})
       =s+v_q(j-j')
\]
by LTE. If any active numerator valuation is less than \(s\), all active valuations equal that value. Otherwise numerator valuations are at least \(s\); the normalized values modulo \(q\) at indices \(j,j'\) differ by a unit whenever \(j-j'\not\equiv0\pmod q\). Thus the values can exceed \(s\) only in one \(j\)-class modulo \(q\), while all other active valuations equal \(s\). The situation with no active indices is harmless, with the contribution identically zero. Hence the weighted low-period source contribution is a constant multiple of the base \(e\)-class indicator apart from the hole and one depth-exception progression modulo \(qe\).

This is the key improvement: each prime causes at most
\[
 2+\frac{Y}{\ell e}+\frac{Y}{qe}\le2+\frac{2Y}{\ell e}
\]
exceptional integer positions, rather than an upper bound independent of \(e\). Count these even with multiplicity over primes. The combined exceptional-position bound over all \(e\le T\) is
\[
 \sum_{e\le T} B_{\ell,e}\left(2+\frac{2Y}{\ell e}\right)
 \ll \frac{\tau T^2 L}{\log L}+\frac{\tau T Y}{\log L}
 =o\left(\frac{Y}{\log Y}\right).
\]
In the last step \(\tau T=o(1)\), \(T L/Y=o(1)\) and \(\log Y\asymp\log L\). No independence between holes or valuation anomalies is assumed.

Away from these exceptional positions, the full small-period contribution is a function periodic modulo \(H\). Split each progression modulo \(H\) in the prefix into successive blocks of at most \(\ell\) progression indices; there are at most \(H+Y/\ell\) blocks in total. As \(H<\ell\), the fixed affine coefficient from the original norm identity is nonzero on each block. The constant-matching bound therefore leaves at most
\[
 (H+Y/\ell)(2+\sqrt{2\ell})=o(Y/\log Y)
\]
integer positions at which the small-period contribution could equal the complete target. Higher residue-depth sources have zero weighted contribution. Consequently, uniformly for every retained ordinary auxiliary, all but \(o(Y/\log Y)\) prime seeds in \((Y/2,Y]\) require a true nonzero weighted low-residue source with normalized base-order period \(e>T\).

## Longer-grid cross-color capacity

For any actual prime \(q\) appearing at two distinct colors \(\ell_i,\ell_j\) (low-residue or not), \((-a)^{n_i-n_j}\bmod q\) has exact order \(\ell_i\ell_j\). Thus both colors divide \(\operatorname{ord}_q(-a)\). Every other occurring color \(\ell_k\), by comparing it with a distinct color, also divides this order; its primary component in the preceding ratio is trivial. Therefore \(\ell_k\mid n_i-n_j\). Four distinct colors would require \(L^2\le\ell_k\ell_{k'}\mid n_i-n_j\), impossible because the distinct seeds have difference of magnitude at most \(Y/2<L^2\). Three distinct colors allow just one seed per color: two seeds at a single color would differ by a multiple of the product of the two others, again impossible. Two distinct colors permit \(O(1+Y/L)\) seeds per color, since same-color differences are divisible by the other color. A prime with just one color and normalized period \(e>T\) supplies only one residue class modulo \(e\).

For a unit class modulo \(e\le\sqrt Y\), Brun–Titchmarsh gives at most \(O(Y/(\varphi(e)\log Y))\) primes in the prefix; a nonunit class contains at most one prime. The elementary bound \(\varphi(e)\gg e/\log\log(3e)\) follows by splitting its prime factors at \(\log e\): Mertens gives \(\prod_{p\le\log e}(1-1/p)^{-1}\ll\log\log e\), while there are at most \(\log e/\log\log e\) larger factors, with inverse product bounded. Thus for \(e>T\), \(1/\varphi(e)\ll\log\log(3T)/T\). For \(e>\sqrt Y\), spacing gives \(O(\sqrt Y)\) seeds. The maximum actual source incidence count across all colors is consequently
\[
 O\left(1+Y/L+\sqrt Y+\frac{Y\log\log(3T)}{T\log Y}\right)
 = O\left(\frac{Y\log\log(3T)}{T\log Y}\right).
\]
Under a positive-density ordinary auxiliary supply (the named verified Ogarko theorem for base 2), the retained color-seed incidences number \(\gg (L/\log L)(Y/\log Y)\). Their actual union thus contains
\[
 \gg \frac{L}{\log L}\cdot\frac{T}{\log\log(3T)}
\]
distinct primes, each at logarithmic height \(O_{a,c}(YL)\). This strengthens the short-grid bound both via a nearly square-root-logarithmic cutoff and improved totient capacity, though the height range is correspondingly enlarged. It supplies no upper bound on unrestricted high-height source banks and does not resolve fixed translating shifts.