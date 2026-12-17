# Exact lift carries for ordinary squares in \(2^n+3\)

*AI-assisted research note, December 2026. The reduction and the local density transfer are unconditional. The explicit short-frequency estimate identified below is not proved or implied by Dedekind GRH.*

For an odd ordinary prime \(p\ge5\) with \(-3\in\langle 2\bmod p\rangle\), put \(d_p=\operatorname{ord}_p(2)\), let \(a_p\in[0,d_p)\) be the tame logarithm of \(-3\), and write \(q_p(u)=(u^{p-1}-1)/p\bmod p\). Define a single integer \(b_p\in[0,p)\) by
\[
 b_p\equiv \big(q_p(3)/q_p(2)-a_p\big)d_p^{-1}\pmod p.
\]
Here ordinary means \(q_p(2)\ne0\). The least representative of the actual prime-square hit class modulo \(pd_p\) is **exactly** \(a_p+d_pb_p\). Indeed \(n\equiv a_p\bmod d_p\) is the tame congruence. On that class the ratio \((-3)2^{-n}\) is 1 modulo \(p\), and \(q_p(1+pk)\equiv-k\pmod p\). Thus square divisibility is equivalent to \(nq_p(2)=q_p(3)\pmod p\), giving the carry formula. The carry couples the two conditions; separate equidistribution of either of the two logarithms would not suffice.

## A short-frequency target

Every supporting prime has \(d_p\gg(\log p)^2\). In fact the \((m+1)^2\) numbers \(2^i(-3)^j\), \(0\le i,j\le m=\lfloor\log p/(2\log6)\rfloor\), have absolute value at most \(\sqrt p\). They are distinct integers by unique factorization, distinct modulo \(p\) for large \(p\), and all belong to the subgroup.

Put \(P_0=X/\log X\). For \(p\ge P_0\), the period \(pd_p>X\) for all large \(X\). A square hit at \(1\le n\le X\) must be \(n=a_p+d_pb_p\), so \(b_p/p\le X/(pd_p)\). Let \(P=2^iP_0\) range over dyadic bands up to a polynomial bound \(Y\), allowing the final whole band. Choose \(L=o(\log^2 X)\) with \(1+\log(2Y/X)+\log(2L)=o(L)\), and put \(H_P=\max(1,\lceil LP/X\rceil)\). For every early hit in that band,
\[
 H_P b_p/p\ll (L+X/P)/d_p=o(1).
\]
Writing \(S_h(P)=\sum_{P\le p<2P} e(hb_p/p)\) over the ordinary supporting primes and \(N_P=S_0(P)\), the normalized Fejér kernel gives the following upper bound on the number of such hits:
\[
 \frac{\pi^2}{4}\left[
  \frac{N_P}{H_P}
  +\frac{2}{H_P}\Re\sum_{1\le h<H_P}(1-h/H_P) S_h(P)\right].
\]
The kernel is \(H_P^{-2}|\sum_{0\le h<H_P}e(hx)|^2\); for \(|H_Px|\le1/4\) it is at least \(4/\pi^2\). Since each such prime has at most one hit, this also bounds the number of affected rows.

By \(\pi(2P)\ll P/\log X\), summing the first term over bands below \(X/L\) costs \(O(X/(L\log X))\) geometrically. In the remaining bands it costs \(O(X/(L\log X))\) per band, so the total is \(o(X/\log X)\). If \(Y=X(\log X)^B\) for fixed \(B\), one may take \(L=(\log\log X)^{1+\delta}\); the maximum tested frequency is only \(O((\log X)^B(\log\log X)^{1+\delta})\).

A sufficient additional estimate in each band is the **one-sided signed mean bound**
\[
 \frac2{H_P}\Re\sum_{1\le h<H_P}(1-h/H_P)S_h(P)
  \ll \sqrt{P/\log P}\,(\log P)^A
\]
for a fixed \(A\ge0\), uniformly in the range used. This is weaker than assuming the same bound at every frequency, or assuming an average-absolute bound. Summing it over the bands would give \(o(X/\log X)\) affected rows through \(Y\le X^2/(\log X)^{1+2A+\epsilon}\), or \(o(X)\) affected rows through \(Y\le X^2/(\log X)^{2A-1+\epsilon}\), for each fixed \(\epsilon>0\).

Conditionally on the estimate the usual finite periodic sieve would therefore give the exact limiting ordinary-square-free density through those truncations: among primes in the first range, and among integers in the second. For clarity, primes \(p<P_0\) give the finite-screen limit independently of the extra assumption. For prime rows first fix a finite screen at \(U\). Then for \(U<p\le X^\delta,\ 0<\delta<1/2\), use Brun–Titchmarsh on reduced classes modulo \(pd_p\) and convergence of \(\sum 1/\varphi(pd_p)\), handling nonreduced classes by at most one prime row each. For \(X^\delta<p<P_0\), use the rank-two estimate \(\sum_{P<p\le2P}\log p/d_p\ll P^{1/3}\) from the [existing cutoff proof](plus-three-prime-exponent-cutoff.md) and the floor errors \(\pi(P_0)\ll X/\log^2 X\). The integer-row argument uses \(1/(pd_p)\) in place of reciprocal totients. Finally send \(U\) to infinity. These conclusions do not include common Wieferich squares.

## What spacing alone cannot do

Nonzero carry phases \(b_p/p\) have distinct prime denominators and are separated on a fixed band by at least \(1/(4P^2)\). But zero carries all coincide. If there are \(Z\) zero carries among \(N\) candidates, the long-frequency mean square tends to \(N-Z+Z^2\) by direct orthogonality. Grouping coincident phases in the standard large sieve produces the same squared-weight term. Thus even ideal spacing of the nonzero carries gives no bound on \(Z\) by itself, and the spacing scale is far larger in frequency than the short ranges above.

There is an unconditional size restriction: if \(\log p\) exceeds a sufficiently large constant times \(\sqrt X\), then \(d_p>X\) by the pointwise rank-two bound, so **every** early square hit has \(b_p=0\), not merely a small nonzero carry. More generally for \(p>P_0\), \(b_p\ge X^{1/3+\epsilon}\) at a hit implies \(d_p\le X^{2/3-\epsilon}\). Summing the global rank-two marker bound gives a total \(\log p\)-weight \(O(X^{1-3\epsilon/2})\) of such primes: use pairs of exponents in a box of side \(\lfloor\sqrt{X^{2/3-\epsilon}}\rfloor\), and take the product of all nonzero resulting integer differences, of which there are \(O(X^{2/3-\epsilon})\) and whose individual log-heights are \(O(X^{1/3-\epsilon/2})\). Thus these large carries account for \(o(X/\log X)\) rows, through all prime sizes. The unresolved issue is the residual zero and short carries, not spaced large ones.
