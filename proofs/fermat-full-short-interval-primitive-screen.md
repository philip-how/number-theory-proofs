# Full universal primitive-prime screens in shorter prime-index intervals

*AI-assisted partial result for Erdős #1102, 23 December 2026. The new point is a direct weighted explicit-formula estimate with the ordinary zero-density exponent and exceptional-zero repulsion. It retains the full anchor family, without removing a prime from the modulus. This suppresses only an initial range of genuine primitive divisors, not arbitrary singleton Wieferich factors.*

Write \(\log_i\) for iterated natural logarithms. Fix a positive integer \(R\), \(\varepsilon>0\). For every sufficiently large \(J\), there are \(\gg J^{1-\delta-\varepsilon}/\log J\) prime integers \(j\in[J,J+J^{1-\delta}]\), \(j\equiv1\pmod R\), such that all integers \(1+ka^j\) with \(a\ge2,k\ge1,1+ka\le T\) are composite, in either range:
\[
\begin{array}{lll}
0\le\delta<1/4,& T=\lfloor c\log J\,\log_2J/\log_3J\rfloor;\qquad &(1)\\
0\le\delta<5/12,& T=\lfloor c(\log J)^{1/3}(\log_2J)^{2/3}/\log_3J\rfloor. &(2)
\end{array}
\]
The positive \(c\) depends on the chosen tolerances and \(R\). This improves the previous full superlogarithmic screen's interval limit \(\delta<5/37\) (and the \(\delta<5/22\) obtainable with the uniform \(12/5\) density exponent alone), and gives a smaller but full screen in still shorter intervals. No exceptional prime is omitted from the anchors. The last section also gives the full superlogarithmic cutoff for all \(\delta<5/12\) throughout arbitrarily large consecutive blocks of indices using classical Landau–Page, and throughout **every** sufficiently large short interval using the named 2026 uniform real-zero exclusion theorem as additional input.

At each selected \(j\), every prime \(p\) having \(r^j\mid p-1\), for any prime \(r\), satisfies \(p-1>(T-1)r^{j-1}\). In particular this applies to every primitive factor of \(\Phi_{2^{s+1} r^j}(2)\), for every \(s\ge0\) and odd prime \(r\), without a menu-size restriction.

## A short-interval weighted estimate

The analytic inputs are the ordinary log-free zero-density bound, the exceptional-zero repulsion, and the Vinogradov–Korobov region stated in the primary paper of Thorner and Zaman, [arXiv:2108.10878v2](https://arxiv.org/pdf/2108.10878), (2.1), (2.3), (2.4). Write \(N_q(\sigma,U)\) for the number of nontrivial zeros of all characters mod \(q\), real part at least \(\sigma\), ordinate magnitude at most \(U\), counted with multiplicity. For every fixed \(\zeta>0\),
\[
N_q(\sigma,U)\ll_\zeta(qU)^{A(1-\sigma)},\qquad A=12/5+\zeta.\tag{3}
\]
For \(\sigma\ge4/5\) we also use Jutila’s sharper fixed-modulus estimate [On Linnik’s constant, Math. Scand. 41 (1977), 45–62, Theorem 1, (1.7)](https://journals.msp.org/mscand/article/download/1943/1942/1974):
\[
 N_q(\sigma,U)\ll_\zeta(qU)^{A_1(1-\sigma)},\qquad A_1=2+\zeta,\quad 4/5\le\sigma\le1.\tag{3a}
\]
There is at most one simple exceptional real zero \(\beta_1\) in the usual narrow region. Write \(\nu=\min\{1,(1-\beta_1)\log(qU)\}\) if it exists, and \(\nu=1\) otherwise. Jutila's repulsion, as quoted in Thorner and Zaman (2.3), says, for \(\sigma>5/6\), that there are no nonexceptional zeros with real part at least \(\sigma\) and ordinate magnitude at most \(U\) if
\[
 \nu<\tfrac18(6\sigma-5)(qU)^{-(2+\zeta)(1-\sigma)/(6\sigma-5)}.\tag{4}
\]
Thorner and Zaman (1.2) with exponent \(1/2\), and (2.4), give respectively the effective lower bound \(\nu\gg q^{-1/2}\) and a zero-free gap for nonexceptional zeros up to height \(U\),
\[
 \omega_V\ge \frac{c_V}{\log q+(\log U)^{2/3}(\log^+\log U)^{1/3}},\tag{5}
\]
with absolute \(c_V>0\).

Fix \(x\to\infty\), \(h\asymp x^{1-\delta}\), \(h\le x/2\). Take a nonzero nonnegative smooth function \(f\le1\) compactly supported in \((-1,0)\). Put \(w(u)=f((u-x)/h)\) and \(W(s)=\int_0^\infty w(u)u^{s-1}\,du\). Then \(W(1)=c_f h\), \(c_f>0\), and repeated integration by parts in \(\log u\) gives uniformly for \(-1/2\le\Re s\le2\) and any fixed \(m\ge0\)
\[
 |W(s)|\ll_{f,m}h x^{\Re s-1}(1+|\Im s|h/x)^{-m}.\tag{6}
\]
Define \(U=x^{\delta+\theta}\), with fixed sufficiently small \(\theta>0\).

The smoothed explicit formula for a reduced class \(a\pmod q\), with the exceptional term (if present) kept separate, gives
\[
\sum_{n\equiv a\ (q)}\Lambda(n)w(n)
=\frac{W(1)}{\varphi(q)}\lambda_w
+O\left(\frac{h}{\varphi(q)} S + (\log x)^2\right),\tag{7}
\]
where
\[
\lambda_w=1-\chi_1(a)W(\beta_1)/W(1)
\quad\text{(or 1 if no exceptional zero)},\qquad
 S=\sum_{\substack{\chi\bmod q,\rho\ne\beta_1}} x^{\Re\rho-1}(1+|\Im\rho|h/x)^{-m}.
\]
Constants may depend on the fixed bump and sufficiently large fixed \(m\). To see (7), Mellin-invert the absolutely convergent logarithmic derivative on \(\Re s=2\) for each primitive inducing character, then move to \(\Re s=-1/2\). The pole at 1 for the principal character contributes \(W(1)\), and each nontrivial zero contributes \(-W(\rho)\). Trivial zeros at zero contribute \(O(h/x)\). On the new vertical line the functional equation bounds the logarithmic derivative by \(O(\log(q(|t|+2)))\), since the reflected line is \(\Re s=3/2\); its integral is \(O(x^{-1/2}\log(qx))\) by (6). Horizontal sides vanish along heights separated from zeros, by the standard logarithmic derivative bound off the zeros and rapid Mellin decay. The sum over imprimitive Euler-factor corrections (removed prime powers dividing \(q\)) is at most \(O((\log q)\log x)\) per character, hence the displayed error after averaging and \(q\le x\). The prime power terms with exponent at least 2 can subsequently be discarded at cost \(O(\sqrt{x}\log x)\), even without the progressions restriction.

Because \(u\) in the support lies in \([x/2,x]\), \(\lambda_w\gg\min\{1,(1-\beta_1)\log x\}\). Indeed when \(\chi_1(a)=1\) it is the weighted mean of \(1-u^{\beta_1-1}\); when the sign is negative it is at least one. In our ranges \(\log(qU)<\log x\), so \(\lambda_w\gg\nu\gg q^{-1/2}\). These lower bounds are effective.

Suppose first \(q\le x^\eta\) for small fixed \(\eta>0\), and set \(b=\delta+\theta+\eta\), \(B=1-Ab>0\). For any common zero-free gap \(\omega\) for the nonexceptional zeros with \(|\gamma|\le U\), integration of (3) gives
\[
 \sum_{\substack{\chi\bmod q,\rho\ne\beta_1\\|\gamma|\le U}}x^{\Re\rho-1}
 \ll_{A,B} e^{-B\omega\log x}.\tag{8}
\]
Indeed integrate \(x^{\sigma-1}N_q(\sigma,U)\) against \(\log x\) from 0 to \(1-\omega\) and add \(x^{-1}N_q(0,U)\). The tail \(|\gamma|>U\) in \(S\) is \(O(x^{-2})\) upon taking \(m\) sufficiently large depending on \(\theta,A,b\): dyadic blocks have at most \(O((q2^{v+1}U)^A)\) zeros by (3), while \(1+2^vUh/x\gg 2^vx^\theta\). This proves (8) also for \(S\), with an added \(O(x^{-2})\).

### Superlogarithmic modulus scale: why the full interval exponent improves to \(1/4\)

Assume \(\delta<1/4\). Choose \(\theta,\zeta>0\) very small, and then small \(u_*\in(0,1/6)\), so that for some \(\tau\in(0,1)\) and all sufficiently small \(\eta>0\) one has, with \(B_1=1-A_1 b\),
\[
 \frac{(1-\tau)B_1(1-6u_*)}{(2+\zeta)b}>1.\tag{9}
\]
This is possible since the limiting strict inequality is \((1-2\delta)/(2\delta)>1\) for positive \(\delta<1/4\); for \(\delta=0\) choose any sufficiently small positive \(b\). Notice \(B=1-Ab>0\) still holds.

Refine (8) by splitting the zeros at \(\sigma_0=1-u_*>4/5\). For those with \(\Re\rho<\sigma_0\), integrate (3) only up to \(\sigma_0\); their contribution is \(O_{A,B}(e^{-Bu_*\log x})\). For those with \(\Re\rho\ge\sigma_0\), use (3a) and integrate from \(\sigma_0\) up to \(1-\omega\), adding the lower endpoint term \(x^{\sigma_0-1}N_q(\sigma_0,U)\); this is \(O_{A_1,B_1}(e^{-B_1\omega\log x})\). If \(\omega>u_*\) the latter sum is empty. Including the same tail as in (8), we obtain
\[
 S\ll e^{-B_1\omega\log x}+e^{-Bu_*\log x}+O(x^{-2}).\tag{8a}
\]
Choose \(\eta\) small enough that \(Bu_*>\eta/2\); division of the second and third terms by \(\nu\gg x^{-\eta/2}\) then gives \(o(1)\).

If an exceptional zero exists, a nonexceptional zero of gap \(u=1-\Re\rho\le u_*\) forces, by the contrapositive of (4),
\[
 \log(1/\nu)\le \log(8/(1-6u_*))+\frac{(2+\zeta)u}{1-6u_*}\log(qU).
\]
Let \(\nu_\zeta>0\) be the sufficiently small fixed threshold for the repulsion estimate in the proof of Thorner–Zaman (2.2). Set \(C_*=\max\{\log(8/(1-6u_*)),\log(1/\nu_\zeta)\}\), \(c_*=(1-6u_*)/(2+\zeta)\). If \(\nu>\nu_\zeta\), the following bound is zero and no repulsion is needed. Thus every nonexceptional zero has gap at least
\[
 \omega_R=\frac{c_*(\log(1/\nu)-C_*)_+}{\log(qU)}.\tag{10}
\]
Indeed (10) follows directly for gaps at most \(u_*\); for larger gaps the bound still holds upon choosing \(\eta\) small enough, since \(\log(1/\nu)\le\tfrac12\eta\log x+O(1)\) and \(\log(qU)\ge(\delta+\theta)\log x\). When there is no exceptional zero set \(\omega_R=0\), \(\nu=1\).

For all sufficiently large \(x\), (5) implies \(\omega_V\log x\ge c_V/(2\eta)\). Take \(\omega=\max(\omega_V,\omega_R)\) in (8a), and bound this maximum below by \(\tau\omega_V+(1-\tau)\omega_R\). Since \(\log(qU)\le b\log x\), writing \(s=(1-\tau)B_1 c_*/b>1\) by (9) yields
\[
 \frac S\nu\ll_{f,A,A_1,B,B_1,u_*,\tau}
 e^{-B_1\tau c_V/(2\eta)} e^{s C_*}\nu^{s-1}+o(1)
 \ll e^{-c/\eta}+o(1).\tag{11}
\]
For the first inequality use \(e^{-s(\log(1/\nu)-C_*)_+}\le e^{s C_*}\nu^s\). All fixed parameters precede choosing \(\eta\); the constants in (8a) can be taken uniform for sufficiently small \(\eta\), as \(B,B_1\) are bounded below and the tail exponent \(m\) can be fixed using a common maximum \(b\). Choose \(\eta\) so small that the error (11) in (7) is at most half the lower main term, and \(1-\delta-3\eta/2>1/2\). This proves, after removing prime powers and dividing by \(\log x\), the lower bound
\[
 \gg \frac{h}{q^{3/2}\log x}\ge \frac{x^{1-\delta-3\eta/2}}{O(\log x)}
\]
for primes in the chosen reduced class. The argument only needs a positive uniform lower bound, not an asymptotic with vanishing relative error for the largest allowed power-size modulus.

### Smaller modulus scale: the full exponent \(5/12\)

Assume \(\delta<5/12\), and choose fixed sufficiently small \(\theta,\zeta\) with \((12/5+\zeta)(\delta+\theta)<1\). Take
\[
 \log q\le \kappa\frac{(\log x)^{1/3}}{(\log\log x)^{1/3}}=: \kappa Z
\]
with sufficiently small fixed \(\kappa>0\). Now a positive fixed \(B\) is available in (8) as \(\log q=o(\log x)\). Region (5) gives \(\omega_V\log x\gg Z\) uniformly. With \(\lambda_w\gg q^{-1/2}\ge\exp(-\kappa Z/2)\), (8) gives \(S/\lambda_w=o(1)\) by choosing \(\kappa\) below the constant in the exponential. The prime-power and other errors in (7) are negligible, as the main is at least \(h q^{-3/2}\asymp x^{1-\delta-o(1)}\), with \(1-\delta>7/12>1/2\). The resulting class prime count is \(\gg h/(q^{3/2}\log x)=x^{1-\delta-o(1)}/\log x\).

## Conversion to full universal primitive-factor screens

Use the elementary lcm estimate of [the preceding universal prime-layer screen](fermat-universal-prime-layer-screening.md):
\[
 L(T)=\mathrm{lcm}_{q\le T,\ q\text{ prime}}(q-1),\qquad
 \log L(T)\ll T\log\log T/\log T.
\]
Set the progression modulus \(D=\mathrm{lcm}(R,L(T))\). In range (1), choosing \(c\) sufficiently small ensures \(D\le J^\eta\) with the analytically required \(\eta\) and \(3\eta/2<\varepsilon\). In range (2), because \(\log T\sim\tfrac13\log\log J\), the same lcm bound gives \(\log D\ll c(\log J)^{1/3}/(\log\log J)^{1/3}\); choose \(c\) sufficiently small for the second analytic range. Apply the reduced class \(1\pmod D\) with \(x=J+J^{1-\delta}\), \(h=J^{1-\delta}\) (indeed \(h\le x/2\)).

Every selected prime \(j>1\) has the universal property: choose any prime \(q\mid1+ka\) for an anchor \(1+ka\le T\); then \(q\nmid a\), \(j\equiv1\pmod{q-1}\), and \(q\mid1+ka^j\), strictly below the latter integer. Therefore prime candidates \(p=1+kr^j\) have \(1+kr>T\), implying \(p-1>(T-1)r^{j-1}\). A genuine primitive divisor of \(\Phi_{2^{s+1}r^j}(2)\) is of precisely this form with \(k\) a positive multiple of \(2^{s+1}\). This completes the claim.

The argument concerns actual prime factors but only excludes an initial envelope. A larger isolated Wieferich prime can still divide a primitive layer to square depth, and inherited square factors of the full plus value are not constrained. Neither remaining fixed-shift case of Erdős #1102 is solved. No claim of priority for the analytic interpolation itself; it is a direct application of the cited classical estimates with explicit parameter choices.

## Full superlog cutoff at the \(5/12\) short-interval threshold

There are two versions of this strengthening. Using only the classical estimates above plus Landau–Page, the full superlogarithmic cutoff of (1) is valid for every \(\delta<5/12\) in arbitrarily long blocks of \(J\)'s. With the explicitly specified 2026 uniform real-zero exclusion theorem as an input, it is valid for every sufficiently large \(J\).

For any fixed \(\delta<5/12\), choose \(\zeta,\theta,\eta>0\) small so \(b=\delta+\theta+\eta\) and \(B=1-(12/5+\zeta)b>0\). As above take \(q\le x^\eta\), \(U=x^{\delta+\theta}\), and make \(\eta\) smaller than all other fixed tolerances. If every zero up to height \(U\) has gap \(\omega\log x\ge c_0/\eta\) with fixed \(c_0>0\), the derivation of (7)–(8) works without splitting out the exceptional contribution: take \(\lambda_w=1\) and include all zeros in \(S\). The zero-sum error satisfies \(S\ll e^{-Bc_0/\eta}+O(x^{-2})\), with constants uniform as \(\eta\to0\). Choose \(\eta>0\) sufficiently small to dominate the error by half the principal term. After discarding prime powers (since \(1-\delta-\eta>1/2\) when \(\eta\) is small), there are \(\gg h/(q\log x)\) primes in every reduced class. Choose \(\eta<\varepsilon\) to obtain the claimed count with superlogarithmic \(T\).

For the classical version, fix a positive absolute \(c_P\) below the Landau–Page constant as stated for example in [Strings of congruent primes in short intervals, Lemma 2.1](https://arxiv.org/pdf/1005.4703). It gives at most one primitive real character of conductor at most \(Q\) with a real zero \(\beta\) satisfying \(1-\beta<c_P/\log Q\). Call a primitive real character of conductor \(Q\ge3\) Page-close if it has a real zero with \(1-\beta<c_P/\log Q\). If there are only finitely many Page-close characters, their zero gaps are bounded below by a positive constant (nonvanishing at \(1\) and isolated zeros); all remaining primitive real characters of conductor \(q'\mid q\) have gaps at least \(c_P/\log q'\ge c_P/(\eta\log x)\). Thus the needed gap holds for every sufficiently large \(x\), with the nonexceptional gaps supplied by (5).

If instead there are infinitely many Page-close characters, their conductors \(Q\) are unbounded. At each such \(Q\), all *other* primitive real characters of conductor at most \(Q\) have real-zero gaps at least \(c_P/\log Q\) by Landau–Page. For
\[
 Q^{1/(3\eta)}\le x\le Q^{1/(2\eta)},\qquad q\le x^\eta\le Q^{1/2}<Q,
\]
the Page-close character of conductor \(Q\) cannot induce any character modulo \(q\). The other real primitive characters inducing characters modulo \(q\) therefore have zero gaps at least \(c_P/(3\eta\log x)\). The nonexceptional gaps from (5) satisfy \(\omega_V\log x\ge c_V/(2\eta)\) at large \(x\), uniformly over \(q\le x^\eta\). Thus the same prime count holds throughout these blocks, with \(c_0=\min(c_P/3,c_V/2)\) or any smaller positive constant. The two cases give arbitrarily large \(X\) such that the full screen works at every \(J\in[X,2X]\): in the infinite case take \(X=Q^{1/(3\eta)}\), since \(x=J+J^{1-\delta}\le4X\le Q^{1/(2\eta)}\) for large \(Q\). For the finite case all sufficiently large \(X\) work. No effectivity for the choice of good blocks is needed or claimed.

The stronger all-\(J\) version uses the recent explicit large-conductor real-zero bound of William D. Banks, [On the OpenAI proof that Landau–Siegel zeros do not exist, Theorem 1.1](https://arxiv.org/pdf/2610.15483), or [Bryce Kerr, A simpler proof that there are no Landau–Siegel zeros, Theorem 1](https://arxiv.org/pdf/2610.21099). These state that every real zero \(0<\beta<1\) of a primitive nonprincipal real Dirichlet character of conductor \(q'\ge3\) obeys \((1-\beta)\log q'\ge c_L>0\) uniformly. The large-conductor assertion alone suffices by the finite small-conductor argument, so no reliance on the separately reported finite zero computations is necessary. Taking this named 2026 theorem as input, the needed uniform real-zero gap is \(c_L/(\eta\log x)\) for every \(q'\mid q\), \(q\le x^\eta\). The nonexceptional zeros are handled by (5). This proves the full superlogarithmic cutoff for every sufficiently large \(J\) for all \(\delta<5/12\), using the stated 2026 result; the arbitrary-block version above does not rely on that recent result.

Both versions concern an initial genuine primitive-divisor envelope and leave larger isolated Wieferich square owners unrestricted.
