# Unconditional squarefree factorial windows at prime shifts

*AI-assisted proof note. The shift is fixed across each window but may vary with the window length. The result does not assert eventual squarefreeness for any one fixed shift.*

## An unconditional prime-parameter sieve

Fix \(B\ge1\), \(C>0\), and a function \(g(p)\to0\) on the primes. There are absolute constants \(\eta,\kappa>0\), sufficiently small, with the following property. Let \(I\subset[X,2X]\) be an interval of length at least \(X\exp(-\kappa\sqrt{\log X})\), and \(S\) a set of at most \(C\log X\) integer offsets with
\[
   0<Bt+a\le X^{5+\eta}\quad(t\in I,\ a\in S).
\]
Let \(u_p\) count reduced residues \(r\bmod p^2\) for which \(Br+a\equiv0\bmod p^2\) for at least one \(a\in S\). Assume \(u_p<\varphi(p^2)\) for every \(p\), and \(u_p/\varphi(p^2)\le g(p)\) for \(p\le\log X\). Then uniformly under these conditions the number of primes \(q\in I\) for which all \(Bq+a\) are squarefree is
\[
 (1+o(1))\,\prod_p\left(1-\frac{u_p}{\varphi(p^2)}\right)\int_I\frac{dt}{\log t}.
 \tag{1}
\]
No Riemann hypothesis is used. The additional bound on local multiplicities is the tradeoff compared with the [longer range of the GRH-based prime-parameter theorem](squarefree-translation-windows-at-primes.md).

### Small and medium moduli

Write \(L=\log X\), choose sufficiently small absolute constants \(a_0,b_0>0\), put \(y=a_0\sqrt L,\ z=L,\ W=\exp(b_0\sqrt L)\), and let \(\sigma=\max\{(\log L)^{-1},\sup_{p>y} g(p)\}\). Take even \(K\asymp\sigma^{1/4}\sqrt L/\log L\), so \(K\log L=o(\sqrt L)\). By the classical prime number theorem for arithmetic progressions with its possible real-zero term ([Montgomery–Vaughan, Corollaries 11.17 and 11.20](https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/15.0_pp_358_396_Primes_in_arithmetic_progressions_II.pdf), and the Landau–Page theorem), for moduli at most \(\exp(c_0\sqrt L)\) the per-class error is \(O(X\exp(-c_1\sqrt L))\), after taking the difference of the endpoint formulas. A single possible primitive real conductor \(D_*\) supplies the exceptional term, only for moduli divisible by \(D_*\). The constants \(c_0,c_1\) are absolute; they may be decreased to make the uniqueness statement uniform in both endpoints.

If present, omit the largest prime \(p_*\) of \(D_*\) from the initial sieve. Along any unbounded sequence of \(X\) on which an exceptional conductor is present, \(p_*\to\infty\): if \(p_*\) were bounded, the conductor would range over a finite set because its odd part is squarefree and its power of two is bounded, and no fixed such real \(L\)-function has a zero at 1. Put \(Q=\prod_{p\le y,\ p\ne p_*}p^2\), and count intersections between surviving small-prime classes and at most \(K+1\) bad events at primes \(y<p\le z\), \(p\ne p_*\). Each modulus is \(Qd^2\), with \(d\le z^{K+1}\). The logarithm of both the maximum modulus and the total number of progression counts is at most \((2a_0+o(1))\sqrt L\): for the latter use \(Q(1+|S|z)^{K+2}\), since primes in this range eventually do not divide \(B\). Hence the sum of the errors is power-small in \(\exp(\sqrt L)\) when compared with the main term. No exceptional term occurs at these moduli.

Set \(v_p=u_p/\varphi(p^2)\), \(P_y=\prod_{p\le y,p\ne p_*}(1-v_p)\) and \(P_{\rm med}=\prod_{y<p\le z,p\ne p_*}(1-v_p)\). The ordinary main terms in upper and lower Bonferroni are \(P_y\int_I dt/\log t\) times the corresponding elementary symmetric sums in the \(v_p\). For \(y<p\le z\) we have \(v_p\le\min(\sigma,C' L/p^2)\), since those primes do not divide \(B\). Split the sum at \(R=\sqrt{L/\sigma}\); the prime number theorem bounds the sum by \(O(\sqrt{\sigma L}/\log L)=o(K)\). The gap between upper and lower estimates is at most \((\sum v_p)^{K+1}/(K+1)!\), which is negligible relative to \(P_{\rm med}\ge\exp(-O(\sum v_p))=\exp(-o(\sqrt L))\). Likewise \(P_y\ge\exp(-O(\pi(y)))=\exp(-o(\sqrt L))\): beyond a fixed prime the local factors satisfy \(v_p\le1/2\), and the finitely many smaller positive factors are bounded below by \(1/\varphi(p^2)\). This proves the asymptotic with only the initial primes imposed. Taking small \(a_0,\kappa\) ensures that all progression errors are \(o(P_yP_{\rm med}\int_I dt/\log t)\).

### Restoring the other local factors

Consider the bad event at one additional prime \(p\le W\), either \(z<p\le W\) or \(p=p_*\le W\). Apply the same even upper Bonferroni argument with this extra event included in every progression. Moduli now grow by at most \(W^2\) and the number of progression counts in the sum over these extra primes grows by at most \((1+|S|W)\) times a fixed constant for primes dividing \(B\). Thus the summed per-class errors are still negligible for small \(b_0\).

The exceptional term that can now appear causes no difficulty even in the alternating bound. One may average the nonnegative upper Bonferroni polynomial, multiplied by the small-prime survivor and extra bad-event indicators, over unit residues of a common multiple of all moduli and \(D_*\). At parameter \(t\) the weighting for the main terms is \(1-\chi_*(r)t^{\beta_*-1}\), which lies in \([0,2]\) by \(0<\beta_*<1\). The projection of \(\chi_*\) to a modulus lacking \(D_*\) is zero, so this precisely reproduces the presence or absence of the exceptional term in each progression estimate. (If no exceptional character exists, use weight \(1\).) The average is at most twice the uniform one. By CRT the latter is at most \((1+o(1))P_y P_{\rm med}v_p\). The sum over \(z<p\le W\) costs \(O(|S|/(z\log z))=o(1)\) relatively. If \(p_*\le z\), then \(v_{p_*}\le g(p_*)=o(1)\), also negligible. This restores all omitted primes up to \(W\).

For \(W<p\le X^{1/4}\), the [Brun–Titchmarsh inequality](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf) applied in the small-prime CRT classes and the bad residues modulo \(p^2\) bounds the aggregate loss by \(O(P_y\,|I|\,|S|/(W\log W\log X))\). Indeed \(\log(|I|/(Qp^2))\gg\log X\). This is negligible despite dropping the medium factors, since \(P_{\rm med}^{-1}=\exp(o(\sqrt L))\). The Euler product factors beyond \(z\) themselves change the product by \(1+o(1)\).

For \(p>X^{1/4}\), use the absolute bound of the [previous prime-window note, “Large square divisors”](squarefree-translation-windows-at-primes.md#large-square-divisors). That part of its argument is unconditional: it first counts integer residues, then applies [Pandey's large-square-divisor estimate](https://arxiv.org/pdf/2401.13981), with \(\eta\) sufficiently small. For each offset work in the interval of length at most \(BX\) containing its actual values in \(I\); subdivision into the permitted shorter intervals gives a power-saving \(O_B(X^{1-c})\) for an absolute \(c>0\), and the elementary intermediate-range cost is also power-small. Summing over \(O(\log X)\) offsets is still negligible compared with the main term in (1). This proves (1).

## Factorial windows and the optimal first row

Let \(B\) be a fixed positive squarefree integer and \(S=\{n!+1,n!-1:m\le n\le H\}\), with \(H!\le X^{5+\eta/2}\) and \(H\ge\max(m,6)\). Uniformly \(u_p\ll_B p\): when \(p\nmid B\), the factorial residue is zero from \(n=2p\) onwards, and \(u_p\le4p-2\); the primes dividing \(B\) are fixed. Since \(|S|=O(\log X)\), the hypotheses of (1) apart from local admissibility hold. The product in (1) is \(\gg_B(\log(2H))^{-4}\) when admissible: below \(H\) use \(v_p\le4/p+O(1/p^2)\) away from a fixed finite set, and above \(H\) use \(u_p\le 2H\) away from the primes of \(B\).

Admissibility has the following exact classification.

- If \(m=1\), no integer \(c\) works for both streams. When \(c\) is even, \(c\) and \(c+2\) at row 1 include a multiple of 4. When \(c\) is odd, \(c+4!-1\) and \(c+4!+1\) do.
- For \(m=2,3,4\), the condition for \(c=Bq\) with prime \(q\) is exactly \(6\mid B\). Row 4 forces \(c\) even, and rows 4, 5 and 6 have residues \(6,3,0\bmod 9\), requiring \(3\mid c\). For sufficiency at \(2\), even \(c\) leaves odd values from row 2 on. At \(3\) pick \(c\equiv3\bmod9\), which works even from row 2 and is attained by a reduced \(q\bmod9\) when \(3\mid B\).
- For \(m\ge5\), the condition is exactly \(2\mid B\). At \(3\) the factorial residues now belong to \(\{3,0\}\), leaving admissible residues both when \(3\mid B\) and when \(3\nmid B\) (for example use \(c\equiv3\) or \(c\equiv2\bmod9\) respectively).

For completeness, at \(p\ge5\) coprime to \(B\), the bound \(4p-2<p(p-1)\) supplies a survivor. At \(p\ge5\) dividing \(B\), rows \(n\ge p\) do not contribute. Each row \(2\le n<p\) can contribute one sign at most and then excludes at most one reduced class \(q\bmod p\). There are only \(p-2\) such rows. Thus no other local restrictions occur.

## Long squarefree prefixes followed by a forced failure

For \(B=1\) and the single stream \(q+n!\), \(1\le n\le H\), at \(2\) use \(q\equiv1\bmod4\); for every odd \(p\), only \(n<p\) can exclude a unit class, so \(u_p\le p-1\). Formula (1) applies, with product \(\gg1/\log(2H)\). Nevertheless every fixed prime \(q\) so obtained necessarily has \(q^2\mid q+q!\) and \(q^2\mid q+(q+1)!\), by Wilson's theorem. Their difference is \(q\cdot q!\), of valuation exactly two, so at least one failure has exact depth two. This does not show infinitely many failures at a fixed \(q\).

### Many prescribed later failures for the same actual shift

Fix \(X\) large. Let \(H!\le X^{5+\eta/2}\), and take \(r=\lfloor d\sqrt{\log X}/\log\log X\rfloor\) for a sufficiently small absolute \(d>0\). There are \(r\) distinct primes \(p_i\in[2\log X,4\log X]\) other than the possible \(p_*\), by the prime number theorem. They exceed \(H\). Choose \(B=\prod_i p_i\) and impose the single reduced class
\[
   q\equiv (B/p_i)^{-1}\pmod{p_i}\quad(1\le i\le r).
\]
Then for \(c=Bq\) we have \(c\equiv p_i\pmod{p_i^2}\). All early rows \(n\le H<p_i\) are automatically clean at \(p_i\), since \(n!\) is a unit there. But \(n=p_i,p_i+1\) then both give a multiple of \(p_i^2\), and at least one of these has exact valuation two, by the previous difference argument. The pairs are disjoint for distinct odd primes.

For the single stream \(c+n!\), all other early-row local conditions remain admissible. At \(2\), choose \(Bq\equiv1\bmod4\). At each other odd prime \(p\nmid B\), only rows \(n<p\) can forbid a reduced class, so \(u_p\le p-1\). The above sieve still gives its asymptotic for \(q\in[X,2X]\), with a factor \(1/\varphi(B)\) for the imposed class and the local product over \(p\nmid B\). Here are the needed uniformity details. The moduli in the CRT/Bonferroni steps gain a factor \(B\), where \(\log B\le(d+o(1))\sqrt L\). The number of classes at each such step does not gain this factor because the reduced class modulo \(B\) is prescribed. The exceptional prime \(p_*\) remains omitted in the core. The aggregate progression error is still negligible relative to the diminished main term for small \(d\), and the Brun–Titchmarsh logarithm remains \(\gg\log X\). In the far square estimate the image interval has length \(BX\) instead of \(O(X)\); this adds at most a factor \(B=X^{o(1)}\) to the Pandey subdivision bound, so the absolute error retains its power saving. The pre-Pandey residue count has exactly the same bound as before since all primes in that range are coprime to \(B\). Also \(BX=X^{1+o(1)}\), so the stipulated height bound still holds. Consequently there are \(X^{1-o(1)}\) choices of prime \(q\), hence of squarefree \(c\), with the entire initial window squarefree and at least \(r\) distinct later exact-depth-two failures. The assertion is finite for each such \(c\).
