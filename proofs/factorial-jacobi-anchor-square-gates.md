# Exact square-divisor constraints at factorial thirds, quarters and sixths

*Research note, 16 December 2026. AI-assisted derivation; no priority claim. The classical Gauss, Jacobi and binomial congruences used below are prior work. These restrictions concern specified rational anchors, not all square divisors of a fixed shifted factorial.*

Let \(p\) be an odd prime, \(e\in\{3,4,6\}\) divide \(p-1\), and \(r=(p-1)/e\). Put \(L=r!\), \(W=((p-1)!+1)/p\), \(q_b=(b^{p-1}-1)/p\) for \(p\nmid b\), and \(H_j=\sum_{i=1}^j1/i\bmod p\). For a signed offset \(s\) define the rational transfer
\[
 \gamma_s(x)=\prod_{j=1}^s((x-1)/e+j)\quad(s\ge0),\qquad
 \gamma_s(x)=\left(\prod_{j=s+1}^0((x-1)/e+j)\right)^{-1}\quad(s<0).
\]
Write \(S=\gamma_s'(0)/\gamma_s(0)\). Then \((r+s)!=\gamma_s(p)L\), with \(\gamma_s(p)\equiv\gamma_s(0)(1+pS)\pmod{p^2}\) and \(H_{r+s}\equiv H_r+eS\pmod p\). Assume the transfers are \(p\)-units, as they are for fixed shifts and offsets and large \(p\), and also for the growing offsets specified below.

## A single formula for the three anchors

For \(p\equiv1\bmod6\) use \(4p=A^2+3b^2\), with the trace \(A\equiv1\bmod3\) and \(3\mid b\). For \(p\equiv1\bmod4\) use \(p=a^2+b^2\), \(a\equiv1\bmod4\). Put \(w=W-H_r\). The following table gives an identity at each lower anchor:
\[
 T L^e\equiv \sigma[1+p(C_0-w)]\pmod{p^2}.
 \tag{1}
\]
 
| \(e\) | \(T\) | \(\sigma\) | \(C_0\bmod p\) |
| --- | --- | --- | --- |
| \(3\) | \(A\) | \(1\) | \(A^{-2}\) |
| \(4\) | \(4a^2\) | \(-1\) | \((2a^2)^{-1}\) |
| \(6\) | \(A^4\) | \((-1)^{r+1}\) | \(4A^{-2}\) |

For the first row, let \(B=\binom{2r}{r}\). [Jacobi and Evans–Yeung](https://www.impan.pl/shop/en/publication/transaction/download/product/83968), Theorems 4 and 5, give \(B\equiv-A+p/A\pmod{p^2}\). Wilson reflection gives \(BL^3=r!(2r)!\equiv-1+p(W-H_r)\). Divide by \(B\). For the quarter use the same source's Theorem 2, of Chowla–Dwork–Evans: \(B^2\equiv4a^2+p(4a^2q_2-2)\). Also \(B^2L^4=((2r)!)^2\equiv-1+p(W+2q_2)\). Divide through to obtain the second row.

For the sixth put \(U=(2r)!\), \(M=(3r)!\). The first row already gives \(U^3\equiv A^{-1}[1+p(A^{-2}-W+H_{2r})]\). By Wilson reflection, \(M^2\equiv(-1)^{r+1}[1+p(H_{3r}-W)]\). The odd factors up to \(2r-1\) are \(p-2j\) for \(2r<j\le3r\), in reverse order. Together with the even factors they give
\[
 U^2\equiv(-4)^rLM[1-(p/2)(H_{3r}-H_{2r})]\pmod{p^2}.
\]
Raise to the sixth power and divide by \(M^6\) and \((-4)^{6r}=4^{p-1}\equiv1+2p q_2\). The corrections combine to \(4A^{-2}-W+H_{2r}-2q_2\), which is \(4A^{-2}-w\) by the classical harmonic identity \(H_{r}=H_{2r}-2q_2\) at sixths. Indeed the odd terms of \(H_{2r}\) reflect to the evens \(2j\) with \(2r<j\le3r\), giving \(H_{2r}=\tfrac12 H_r-\tfrac12(H_{3r}-H_{2r})\), and \(H_{3r}=-2q_2\). See the [Lehmer congruences collected in Lemma 2.2](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/2F1F63AD3ADB0C27EB6AA07015493C54/S0004972717000181a.pdf).

The unshifted sixth phase is closely related to [Cosgrave and Dilcher's earlier analysis, §5](https://johnbcosgrave.com/media/files/multiplicative-final.pdf). The use below concerns shifted and reflected rows.

## Exact lower and upper square gates

First assume the actual lower tame divisibility \(p\mid(r+s)!+c\) for a nonzero fixed shift \(c\). In lowest terms set
\[
 d=u/v=-c/\gamma_s(0),\qquad v>0,\qquad
 K=(Tu^e-\sigma v^e)/p,\qquad C=C_0-\sigma K/v^e\bmod p .
\]
The tame equality makes \(K\) integral. If \((r+s)!\equiv-c(1+p\delta)\pmod{p^2}\), substituting in (1) gives \(w=C+eS-e\delta\). Thus the exact lower square gate is
\[
 p^2\mid(r+s)!+c\quad\Longleftrightarrow\quad w=C+eS \pmod p.
 \tag{2}
\]
The original tame equality is required; a trace equation alone need not select the correct root.

For the upper row \(n_+=p-1-(r+s)\), assume actual tame divisibility with shift \(c_+\). Let \(c=(-1)^{r+s+1}/c_+\) in the gate calculations; this is its reciprocal lower shift given by reflection. Wilson reflection gives the upper square condition \(\delta=H_{r+s}-W=-w+eS\). Inserting this into the same identity yields
\[
 p^2\mid n_+!+c_+\quad\Longleftrightarrow\quad
 w=-C/(e-1)+eS \pmod p .
 \tag{3}
\]

## The lower third: only two signed integer shifts in the thickened anchor

For \(p\asymp X\), fixed nonzero integer \(c\), and
\(|s|\le(1/6-\epsilon)\log X/\log\log X\), both \(|u|,v\le X^{1/6-\epsilon+o(1)}\). The tame congruence \(Au^3\equiv v^3\pmod p\) is therefore the integer equality \(Au^3=v^3\), since \(|A|\le2\sqrt p\). It forces \(|u|=1\), and \(v_3(d)=0\) because \(A\equiv1\bmod3\). The transfer gives \(v_3(d)=v_3(c)+s\), so \(s=-v_3(c)\). Writing \(j=v_3(c)\), the rational \(d\) is now the integer
\[
 d=(-1)^{j+1}(c/3^j)\prod_{i=0}^{j-1}(3i+1).
\]
Since \(A=d^{-3}\) is integral and \(A\equiv1\bmod3\), \(d=1\). Thus the only lower possibilities are \((s,c)=(0,-1)\) and \((-1,3)\). Both require \(A=1\) and \(r!\equiv1\bmod p\). Their exact square gates are respectively \(W+\tfrac32q_3=1\) and \(W+\tfrac32q_3=4\). In particular the same prime cannot square-divide both of these actual lower rows. Fixed \(A\) gives at most \(O(\sqrt X)\) candidate primes through \(X\), by the quadratic representation.

## Reflected square witnesses, and a quarter classification

If both a lower and its reflected upper row are square hits for fixed shifts, the two shifts must be related as above for all sufficiently large \(p\). Equations (2) and (3) then force \(C=0\).

- **Thirds.** The trace equation gives \(K=0\) for fixed shifts and offsets, hence \(C=A^{-2}\ne0\bmod p\). There are no such pairs for large \(p\).
- **Quarters.** Tame divisibility gives \(4u^4a^2+v^4=kp\) for a positive bounded integer \(k\), or \((4u^4-k)a^2-kb^2=-v^4\). For fixed \(k\ne4u^4\) this is a generalized Pell equation, a definite equation, or a finite factorization in the square-discriminant case. It supplies \(O_{c,s}(\log X)\) solutions through \(X\). The degenerate case fixes \(b^2=v^4/(4u^4)\). For a mirrored square pair, \(C\equiv(k-2u^4)/v^4\), so \(C=0\) forces the integer equality \(k=2u^4\), and \(2u^4(b^2-a^2)=v^4\) has only finitely many solutions.
- **Sixths.** Set \(Z=A^2u^3\), \(K=(Z^2-\sigma v^6)/p\). If \(C=0\) then \(K\equiv4u^3Z\bmod p\), so \(K=4u^3 Z+jp\) for a bounded integer \(j\). Completing the square gives
\[
 (Z-2u^3p)^2-(4u^6+j)p^2=\sigma v^6.
\]
If the coefficient of \(p^2\) is nonzero, this gives \(O_{c,s}(\log X)\) candidates by the same Pell, definite, or factorization argument. If it vanishes, the first square is fixed; when \(\sigma=1\), the identity \(4p=A^2+3b^2\) then gives \(u^3(A^2-3b^2)=\pm2v^3\), also a fixed nondegenerate Pell-type equation. When \(\sigma=-1\) there is no solution. Thus at fixed shifts and offset at most \(O(\log X)\) primes through \(X\) can give a mirrored pair at sixths.

For an individual tame hit at sixths with fixed offset and shift one already gets \(O(\sqrt X)\) candidate primes in \([X,2X]\): for each trace \(|A|\le2\sqrt{2X}\) the nonzero integer \(A^4u^6-\sigma v^6\) has boundedly many prime divisors in that interval, and if it is zero there are only finitely many fixed possible traces. More uniformly, across \(|s|\le V\) with \(V=o(X^{1/4})\), the transfer numerators and denominators have logarithmic size \(O_c(V\log(2+V))\). Counting the possible trace, then the prime divisors of the nonzero numerator, gives \(O_c(\sqrt X(V+1)(1+V\log(2+V)/\log X))=o(X)\) actual incidences in each of the three anchor families; zero numerators with fixed trace cost the same or less. Reflection handles the upper families. The pointwise classifications and exact lift gates, rather than the width alone, are the useful part here.

These local equations restrict actual candidates but do not bound the prime squares at other positions. In particular they do not prove either fixed-shift property in Erdős #1102.

As an arithmetic check, exact modular arithmetic through (p=2900) verified 613 anchor identities, 310 tame lower lift comparisons, and 34 reflected lift comparisons for small offsets and shifts. These checks are not used in the proofs.

## Asymmetric third windows and sparse quarter contacts

At thirds one can take the positive-offset window twice as wide as the negative-offset window in the preceding classification. For \(p\asymp X\), take
\[
 -(1/6-\epsilon)\frac{\log X}{\log\log X}
 \ \le s\le\
 (1/3-\epsilon)\frac{\log X}{\log\log X}.
\]
For \(s\ge0\), write \(U_s=\prod_{j=1}^s(3j-1)\), so \(\gamma_s(0)=U_s/3^s\). For any fixed nonzero rational lower shift \(c\), the tame numerator, up to fixed denominator clearing, is \(A(-c)^3 3^{3s}-U_s^3\). Its trace term has size \(X^{1/2+o(1)}\) and its other term is \(X^{1-3\epsilon+o(1)}\). Thus the congruence is an integer equality, as it is in the smaller negative-offset window already proved. In either direction \(K=0\) and \(v_3(c)+s=0\) at a contact. An integer lower shift therefore has no new positive-offset contacts; the only lower possibilities are still \((s,c)=(0,-1),(-1,3)\).

For the reflected row \(2r-s\) at integer shift \(c_+\), \(r\) is even and the effective lower shift is \(c=(-1)^{s+1}/c_+\). Hence \(s=v_3(c_+)\ge0\), and the trace is necessarily
\[
 A=\left((-1)^s(c_+/3^s)U_s\right)^3.
\]
These are necessary tame tests; the trace must in particular satisfy \(A\equiv1\bmod3\). A fixed \(c_+\) fixes both \(s\) and \(A\), giving \(O_{c_+}(\sqrt X)\) candidates. Upon actual tame divisibility its exact square gate is \(W-H_r=-A^{-2}/2+3S\). No reflected pair in this asymmetric window can be a square hit on both sides, since such a pair forces \(C=0\) but here \(C=A^{-2}\).

At quarters, fix a nonzero **integer lower shift** and let \(0\le s\le\alpha\log X/\log\log X\) for fixed \(\alpha<1/2\). Across all these offsets, the number of tame contacts with \(p\asymp X\) is
\[
 \ll_{c,\alpha,\epsilon} X^{\max(0,4\alpha-1)+\epsilon}.
\]
In particular it is \(X^{o(1)}\) at and below \(\alpha=1/4\), in the sense of an upper bound \(O_\epsilon(X^\epsilon)\) for each \(\epsilon>0\).

Indeed write \(-c/\gamma_s(0)=u/v\) in lowest terms. Here \(|u|\le |c|4^s=X^{o(1)}\) and \(v\) is odd, with \(v\le \prod_{j=1}^s(4j-1)=X^{\alpha+o(1)}\). A tame contact implies \(4u^4a^2+v^4=k p\), where \(p=a^2+b^2\) and \(k=O(X^{\max(0,4\alpha-1)+o(1)})\). Write \(D_1=4u^4-k\). The case \(D_1=0\) would give \(4u^4 b^2=v^4\), impossible by oddness. Otherwise
\[
 (D_1a)^2-D_1 k\, b^2=-D_1 v^4.
\]
For fixed \(s,k\) this has \(X^{o(1)}\) solutions with \(p\asymp X\), uniformly in these parameters. If \(D_1 k\) is a square, factor the left side; the nonzero right side has polynomially bounded magnitude. Otherwise embed the solution as an algebraic integer in a quadratic field. Its principal ideal divides the ideal of the nonzero rational norm. The number of possible ideals is at most a fixed power of the divisor count of the norm, hence \(X^{o(1)}\) uniformly. Generators of the same ideal differ by a unit. In a real quadratic field the least positive regulator is bounded absolutely away from zero, and the allowable embeddings lie in an interval of ratio \(X^{O(1)}\), using the nonzero norm and the polynomially bounded conjugate. This costs \(O(\log X)\) generators. In an imaginary quadratic field there are at most six. Sum over \(s,k\).

There is also a larger no-pair window at quarters. Suppose both reflected rows at offset \(s\) are actual square hits for fixed integer shifts. Their tame reflection forces both shifts to have absolute value one, and the simultaneous square gate gives \(K\equiv2u^4\bmod p\). For positive offsets \(s\le(1/2-\epsilon)\log X/\log\log X\), the bounds just used make both \(K=(4u^4a^2+v^4)/p\) and \(2u^4\) less than \(p\), so \(K=2u^4\). This would give \(2u^4(b^2-a^2)=v^4\), impossible for odd \(v\). For \(s=-t<0\) with \(t\le(1/4-\epsilon)\log X/\log\log X\), one instead has \(|u|=\prod_{i=0}^{t-1}(4i+1)\) and \(v=4^t\), again making \(K,2u^4<p\). The same equality forces \(|u|=1\) by coprimality, hence \(t=1\). Then \(b^2-a^2=128\) has only finitely many solutions. This excludes every such reflected square pair for sufficiently large \(p\).


## Sharper quarter classification by taking the complementary square root

Let \(p\asymp X\), \(p\equiv1\bmod4\), \(r=(p-1)/4\). In the following asymmetric window there is a sharper tame test than the upper bound above:
\[
 -(1/4-\epsilon)\frac{\log X}{\log\log X}
 \ \le s\le\
 (1/2-\epsilon)\frac{\log X}{\log\log X}.
\]
Let \(c\) be a fixed nonzero rational lower shift, with divisibility understood after clearing its fixed denominator, and put \(u/v=-c/\gamma_s(0)\) in lowest terms, \(v>0\). For any actual tame lower contact, \(p=a^2+b^2\) and \(4a^2u^4\equiv-v^4\bmod p\). Replace \(a^2\) by \(-b^2\). Taking a square root **in the congruence** gives \(2b u^2\equiv\pm v^2\bmod p\), so in this window it forces the integer equality
\[
 2|b|u^2=v^2 .
\]
Indeed for \(s\ge0\), \(u=X^{o(1)}\) and \(v\le X^{1/2-\epsilon+o(1)}\); for \(s<0\), \(u\le X^{1/4-\epsilon+o(1)}\) and \(v=X^{o(1)}\). Thus the sum of the two sides' magnitudes is \(o(p)\). In particular \(|u|=1\), \(v\) is even and \(|b|=v^2/2\).

For a fixed nonzero **integer** lower shift, this excludes every tame contact with \(s\ge0\), since \(v\) is odd. In the negative window the numerator before reduction is, up to sign, \(c\prod_{i=0}^{-s-1}(4i+1)\), and the denominator is \(4^{-s}\). The equality therefore leaves only \(s=-1\), with \(|c|=1\) and \(|b|=8\), or \(|c|=2\) and \(|b|=2\). These are necessary tests, not existence claims. In either special case the number of prime candidates is \(O(\sqrt X)\).

For a fixed integer upper shift at the mirrored quarter, use its fixed reciprocal lower shift \(\pm1/c_+\). On the forward lower side \(v\) even forces \(2s<v_2(c_+)\). On the backward side \(|u|=1\) forces the increasing odd product \(\prod_{i=0}^{-s-1}(4i+1)\) to divide the odd part of \(c_+\). Thus only finitely many offsets and fixed values \(|b|=v^2/2\) can occur in the mirrored window too.

Finally the equality implies \(K=4u^4\) in the quarter gate above, hence \(C=(2a^2)^{-1}+K/v^4=(2b^2)^{-1}\bmod p\). On any lower square contact the centered Wilson–harmonic phase \(W-H_{r+s}\) is \((2b^2)^{-1}\bmod p\), and on its reciprocal upper contact the phase \(W-H_{n_+}\) is \(-(6b^2)^{-1}\bmod p\). In particular no contact in either window is stationary, and no reflected pair has square hits on both sides.


### Two more consequences of the square root

In any logarithmic offset window with fixed exponent \(\alpha\), the quarter congruence is \(kp=v^2\pm2u^2b\). For \(k\ne0\), completing the square gives
\[
 (ka)^2+(kb\mp u^2)^2=k v^2+u^4 .
\]
For each fixed \(s,k\) there are \(X^{o(1)}\) possible \((a,b)\) by the Gaussian divisor bound, since the right-hand side has at most polynomial size (and a zero right-hand side cannot give nonzero \(a\)). For nonnegative \(s\le\alpha\log X/\log\log X\) we have \(|k|\ll X^{2\alpha-1+o(1)}+X^{-1/2+o(1)}\); for negative \(|s|\) in that range \(|k|\ll X^{2\alpha-1/2+o(1)}+X^{-1+o(1)}\). Thus, apart from the finite-offset \(k=0\) family classified above, the counts are \(O_\epsilon(X^{\min(1/2,\max(0,2\alpha-1))+\epsilon})\) and \(O_\epsilon(X^{\min(1/2,\max(0,2\alpha-1/2))+\epsilon})\), respectively. The \(1/2\) cap follows simply by enumerating \(b\) and the prime divisors of the nonzero \(v^2\pm2u^2b\).

The same divisor argument works for polynomial offsets \(|s|\le S=o(X)\). For either thirds or quarters, the nonzero integers tested for divisibility by \(p\) are respectively \(Au^3-v^3\) or \(v^2\pm 2u^2b\); one enumerates only one coordinate \(A\) or \(b\) of size \(O(\sqrt X)\). For each fixed \(s\) and coordinate the magnitude has logarithm \(O_c(\log X+(|s|+1)\log(2+|s|))\), so the number of possible \(p\asymp X\) dividing it is \(O_c(1+(|s|+1)\log(2+|s|)/\log X)\). Zero is possible only for boundedly many offsets and fixed coordinate values, since it implies \(|u|=1\) after reduction; in the forward direction a growing power of \(e\) remains in \(u\), and in the backward direction the growing numerator product, coprime to \(e\), must divide a fixed denominator. These cases cost \(O_c(\sqrt X)\). Hence the total count in either band is
\[
 O_c\!\left(\sqrt X(1+S)+\sqrt X(S+1)^2\frac{\log(2+S)}{\log X}\right).
\]
In particular this gives a power saving for \(|s|\le X^{1/4-\epsilon}\). It provides a quantitative count in those bands; the [two-hit method](factorial-polynomial-width-prime-gaps.md) covers wider rational bands with a weaker density-one error.

## A general Gross–Koblitz anchor identity

The phase mechanism is not specific to the small denominators. Fix coprime integers \(1\le j<d\), let \(p=dm+1\) be prime, and choose the \(p\)-adic embedding of the \(d\)-th roots of unity using the Teichmüller character \(\omega\). For the usual Gauss sum \(G=g(\omega^{-jm})\), set \(U_{p,j}=G^d/p^j\). It belongs to \(\mathbb Q(\zeta_d)\), since the automorphisms acting on the additive \(p\)-th roots multiply \(G\) by \(d\)-th roots of unity. By [Gross–Koblitz](https://annals.math.princeton.edu/1979/109-3/p06),
\[
 U_{p,j}=(-1)^{d+j}\Gamma_p(j/d)^d.
\]
Put \(n=jm+s\) with \(0\le n<p\) and with the transfer factors invertible at \(p\), including their values at zero when viewed as rational functions of \(p\). Let \(u/v\) be the rational target for \((jm)!\) obtained from \(n!\equiv-c\) by replacing those factors by their values at \(p=0\). At every actual square contact,
\[
 U_{p,j}(u/v)^d\equiv\pm\big(1+pj(H_n-W_p)\big)\pmod{p^2}.
\]
Indeed the gamma block ratio, or reflection followed by that ratio at \(1+jm\), gives \(\Gamma_p(j/d)\equiv\pm((jm)!)^{-1}[1+p(j/d)(H_{jm}-W_p)]\). Expanding the signed offset product to first order replaces \(H_{jm}\) by \(H_n\), since \(jm+i=(jp+di-j)/d\). This calculation proves the identity without a conjecture about the distribution of the phase.

For \(j=1\) and even \(d\), \(U_{p,1}\) is integral and may be replaced modulo \(p^2\) at the chosen place by its integer trace from \(\mathbb Q(\zeta_d)\). In fact the Gauss exponent at the embedding indexed by \(t\in(\mathbb Z/d)^\times\) gives valuation \(t-1\) for the corresponding conjugate, by the same formula. All other \(t\) are odd and at least 3, and thus have valuation at least two. Away from \(p\) there is no denominator. The trace is at most \(\varphi(d)p^{d/2-1}\) in modulus. For larger \(j\), integrality and trace replacement should not be assumed in general.

## Sharper sixth bounds at primes \(p\equiv7\bmod12\)

Let \(p\asymp X\), \(r=(p-1)/6\), and let \(c\) be a fixed nonzero integer. Across the forward offsets \(1\le s\le\alpha\log X/\log\log X\), with fixed \(0<\alpha<1/2\), the number of tame contacts \(p\mid(r+s)!+c\) at these primes is
\[
 O_{c,\alpha,\delta}\!\left(X^{\max(0,3\alpha-1)+\delta}\right)\qquad(\delta>0).
\]
In particular the bound is \(O_{c,\alpha,\delta}(X^\delta)\) for every \(\delta>0\) when \(\alpha\le1/3\). It applies to the square contacts as well.

Here \(r\) is odd, so \(\sigma=1\) in (1). Put \(Z=A^2u^3\). The tame condition is \(Z^2=v^6\bmod p\), and hence for some \(\varepsilon=\pm1\) and integer \(k\),
\[
 Z-\varepsilon v^3=kp,\qquad
 (4u^3-k)A^2-3kb^2=4\varepsilon v^3.
\]
In the forward window \(6^s\mid u\), \((6,v)=1\), \(|u|=X^{o(1)}\), and \(v\le X^{\alpha+o(1)}\). Thus \(k=0\) is impossible by coprimality, and \(k=4u^3\) is impossible modulo 3. Also \(|k|\ll X^{\max(0,3\alpha-1)+o(1)}\). For each \(s,\varepsilon,k\) put \(D=4u^3-k\). The equation \((DA)^2-3Dk b^2=4D\varepsilon v^3\) has \(X^{o(1)}\) possible solutions with \(p\asymp X\): for square discriminant use factorization; otherwise use quadratic ideals and units exactly as in the quarter argument above. All sizes are bounded by fixed powers of \(X\) and the norm is nonzero. Summing proves the bound.

There is also a stronger reflected-pair restriction. Suppose both \(r+s\) and \(p-1-r-s\) are square contacts for fixed integer shifts. Wilson reflection first forces their shifts to be reciprocal up to sign, so they have absolute value one for large \(p\). The simultaneous gate \(C=0\) from (2) and (3) gives
\[
 \frac{Z^2-v^6}{p}\equiv4u^3 Z\pmod p.
\]
But the left-hand side is \(k(Z+\varepsilon v^3)\equiv2kZ\), so \(k\equiv2u^3\bmod p\). For fixed \(\eta>0\) this forces the integer equality \(k=2u^3\) throughout the asymmetric window
\[
 -(1/3-\eta)\frac{\log X}{\log\log X}
 \ \le s\le\
 (2/3-\eta)\frac{\log X}{\log\log X}.
\]
Indeed \(|k|\ll |u|^3+v^3/X\), and \(|u|\le X^{1/3-\eta+o(1)}\) on the backward side while \(v\le X^{2/3-\eta+o(1)}\) on the forward side; the complementary quantity is \(X^{o(1)}\) on either side. Substitution gives \(u^3(A^2-3b^2)=2\varepsilon v^3\), so \(|u|=1\). No \(s>0\) satisfies this; for \(s<0\) the numerator contains the product \(1\cdot7\cdot13\cdots(6(-s)-5)\), so only \(s=-1\) is left. In that case \(v=6\), which would require \(16\mid A^2-3b^2\). This is impossible: the identity \(A^2+3b^2=4p\) forces \(A,b\) to have the same parity. If both are odd, \(A^2-3b^2\equiv6\bmod8\). If both are even, their halves have opposite parity because \(p\) is odd, giving valuation exactly two.

At \(s=0\) the equation would force \(A^2-3b^2=-2\) by reduction modulo 3. Then \(A,b\) are both odd and \(p=(A^2+1)/2\equiv1\bmod4\), contradicting \(p\equiv7\bmod12\). Thus no reflected pair in the displayed window can give two square hits for sufficiently large \(p\).

For an individual backward contact with \(|c|=1\) and \(1\le -s\le\alpha\log X/\log\log X\), the same argument counts at most \(O_{\alpha,\delta}(X^{\min(1/2,3\alpha)+\delta})\) candidates. Now \(v=6^{-s}=X^{o(1)}\) and \(|u|=\prod_{i=0}^{-s-1}(6i+1)\le X^{\alpha+o(1)}\), so the quadratic argument counts \(O_{\alpha,\delta}(X^{3\alpha+\delta})\) candidates. Each degeneracy \(k=0\) or \(k=4u^3\) forces \(|u|=1\), leaving \(s=-1\), when \(A^2=216\) or \(3b^2=216\) would be required and neither is possible. Alternatively enumerate \(O(\sqrt X)\) traces \(A\) and the large prime divisors of the nonzero \(A^2u^3\pm v^3\) at each offset, giving the \(1/2\) cap. At \(s=0\) and \(|c|=1\), an individual tame contact requires \(A^2\equiv1\bmod p\), since \(-1\) is not a square modulo \(p\). Then \(A^2=kp+1\), with \(k\in\{0,3\}\) by the trace bound and reduction modulo 3. The case \(k=3\) gives \(p=1+3b^2\), which is either even or \(1\bmod4\). Thus \(|A|=1\) is necessary.

None of these bounds rules out arbitrary intermediate prime-square divisors.

## An explicit eighth-anchor square gate

For \(p\equiv1\bmod8\), put \(r=(p-1)/8\), \(L=r!\), \(w=W-H_r\), and write
\[
 p=a^2+2b^2=c_0^2+d^2.
\]
The signs of the coordinates do not matter here. Formula (1), and hence the shifted and reflected gates (2) and (3), extend to \(e=8\) with
\[
 T=(2a)^4(2c_0)^2,\qquad \sigma=-1,\qquad C_0=a^{-2}+(2c_0^2)^{-1}\pmod p.
\]
In particular the exact square gate at a lower row is \(w=C+8S\), and at its reciprocal upper row it is \(w=-C/7+8S\), with \(K,C,S\) computed using \(e=8\) as before. These tests assume the actual tame contact.

To prove the table entry, work at the chosen \(p\)-adic embedding. Take \(\chi=\omega^{-r}\), with \(\omega\) the Teichmüller character, and \(\phi=\chi^4\). The standard Jacobi identity \(J(\psi,\psi)=\overline{\psi}(4)J(\psi,\phi)\), for \(\psi=\chi,\chi^2\), follows by counting the preimages of \(4x(1-x)\). Inversion in the Jacobi sum gives \(J(\chi^i,\phi)=J(\chi^{4-i},\phi)\), as \(\phi(-1)=1\). Thus \(J_8=J(\chi,\phi)\) is integral in the quadratic subfield of \(\mathbb Q(\zeta_8)\) fixed by \(\zeta_8\mapsto\zeta_8^3\), namely \(\mathbb Q(\sqrt{-2})\). Similarly \(J_4=J(\chi^2,\phi)\) is integral in \(\mathbb Q(i)\). Their norms are \(p\), so their traces can be taken as \(2a,2c_0\). The classical Jacobi-to-Gauss quotient and quadratic Gauss square yield
\[
 \frac{g(\chi)^8}{p}=J_8^4J_4^2,
\]
because the factors \(\overline{\chi}(4)^4\overline{\chi^2}(4)^2\) multiply to 1. By [Gross–Koblitz](https://annals.math.princeton.edu/1979/109-3/p06), the chosen valuations of \(g(\chi^i)\) are \(i/8\) for \(i=1,2,4\), so \(J_8,J_4\) are units at this place. Their conjugates are \(p/J_8,p/J_4\). Consequently \(J_8\equiv2a-p/(2a)\) and \(J_4\equiv2c_0-p/(2c_0)\) modulo \(p^2\). Thus their product of powers is \(T(1-p C_0)\) modulo \(p^2\). The general anchor identity for \(\Gamma_p(1/8)\) above gives \(g(\chi)^8 L^8/p\equiv-(1-pw)\), proving the entry. This specializes classical octic and quartic Jacobi-sum machinery to the shifted tests; no novelty is claimed for the classical ingredients.

For example, every actual tame lower contact \(u/v=-c/\gamma_s(0)\) satisfies \(8a^2du^4\equiv\pm v^4\bmod p\). Indeed \(T u^8\equiv-v^8\), and \(i\) reduces to one of the roots \(\pm c_0/d\) of \(-1\); taking a square root and canceling \(c_0\) gives the displayed condition. If both reflected contacts are square hits, \(C=0\) and a stronger necessary condition is
\[
 (4a^2-2p)\left(2d-\frac{p}{2d}\right)u^4\equiv\pm v^4\pmod {p^2}.
\]
For this lift \(C=0\) implies \(J_8^4J_4^2u^8\equiv-v^8\). Take the square root and multiply by \(-i\). Since the conjugate of \(J_8\) is divisible by \(p\), replace \(J_8^2\) by \(J_8^2+\overline J_8^{\,2}=4a^2-2p\) modulo \(p^2\). Write \(J_4=c_0+di\) with its signed coordinates; \(-iJ_4=d-c_0i\) is a unit of trace \(2d\) and norm \(p\), so it equals \(2d-p/(2d)\) modulo \(p^2\). This proves the reflected condition.

A direct arithmetic check of the anchor identity covered all 295 primes \(p\equiv1\bmod8\) below \(10^4\). These are local tests, not general exclusions of intermediate prime-square divisors.

### Counting actual eighth-anchor mirror pairs

For \(p\asymp X\), fix two integer shifts and let \(l=\log X/\log\log X\). For forward offsets \(0\le s\le\alpha l\) with fixed \(\alpha>0\), the number of actual reflected square pairs is
\[
 O_{\alpha,\delta}\bigl(X^{1/2+\max(0,4\alpha-3/2)+\delta}\bigr)\qquad(\delta>0).
\]
This is \(O_{\alpha,\delta}(X^{1/2+\delta})\) through \(\alpha=3/8\) and a power saving over \(X\) for \(\alpha<1/2\). For backward offsets \(1\le -s\le\alpha l\) the analogous bound is \(O_{\alpha,\delta}(X^{1/2+4\alpha+\delta})\). In the forward range, there are no such pairs when \(\alpha<1/4\) and \(|d|\le X^{1/3-\eta}\), or when \(\alpha<1/4\) and \(|c_0|\le X^{1/4-\eta}\), for any fixed \(\eta>0\) and all sufficiently large \(X\).

To see this, use the preceding reflected congruence, multiply by \(d\), and put \(M=4d^2-p=3d^2-c_0^2\). There is an integer \(K\) such that
\[
 (2a^2-p)M u^4-\varepsilon d v^4=Kp^2,\qquad
 |K|\ll |u|^4+|d|v^4/X^2,\quad \varepsilon=\pm1.
\]
Here \(d\ne0\) and \(\gcd(d,M)=1\), since \(p=c_0^2+d^2\) is prime. Reducing modulo \(M\), using \(p\equiv4d^2\), gives
\[
 M\mid16K d^3+\varepsilon v^4,\qquad
 M\mid256K^2 c_0^6-27 v^8.
\]
The second condition follows by squaring the first and substituting \(3d^2\equiv c_0^2\). Its right-hand side is nonzero because 27 is not a rational square. Thus for fixed \(c_0,s,\varepsilon,K\) there are \(X^{o(1)}\) divisors \(M\) and therefore possibilities for \(d^2\) and \(p\). There are \(O(\sqrt X)\) possible \(c_0\) and \(O(\log X)\) offsets.

Actual reflected pairs have unit shifts for large \(p\), by Wilson. For positive offsets \(|u|=8^s=X^{o(1)}\), \(v=\prod_{j=1}^s(8j-1)\le X^{\alpha+o(1)}\); for negative offsets \(|u|=\prod_{j=0}^{-s-1}(8j+1)\le X^{\alpha+o(1)}\) and \(v=8^{-s}=X^{o(1)}\). Using these bounds for \(K\) gives the two counts. In the small-\(d\) cone \(|M|\asymp X\), but \(16K d^3+\varepsilon v^4\) is odd and \(o(X)\); the first divisibility is impossible. In the small-\(c_0\) cone \(M=3p-4c_0^2\asymp X\). Multiplying the first divisibility by three also gives \(M\mid16K c_0^2d+3\varepsilon v^4\), whose numerator is odd and \(o(X)\) in the claimed window.

Two other forward cones exclude pairs when \(\alpha<1/8\) and either \(|a|\le X^{1/4-\eta}\) or \(|b|\le X^{1/4-\eta}\). Write \(A=2a^2-p=p-4b^2\). If \(a\) is small, reduction modulo \(A\) gives \(A\mid4K a^4+\varepsilon d v^4\). Here \(|A|\asymp X\) and the numerator is \(o(X)\), so it vanishes. Substitution and cancellation give \(M u^4=-K(p+2a^2)\). Hence \(L=K/u^4\) is integral because \(|u|=8^s\) and \(p+2a^2\) is odd. The identity \(4d^2=(1-3L)a^2+2(1-L)b^2\) gives \(L\equiv3\bmod8\), because \(a\) is odd and \(b\) even. But \(-3<L<1\) from \(M=4d^2-p\) and \(0<d^2<p\), a contradiction. If \(b\) is small, reduce instead with \(p\equiv4b^2\bmod A\) to get \(16K b^4+\varepsilon d v^4=0\). This time \(M u^4=K(p+4b^2)\), and the integer \(L\) lies in \((-1,3)\). The equality \(4d^2=(1+L)a^2+2(1+3L)b^2\) implies \(L\equiv-1\bmod8\), again impossible.

These are limited reflected-pair results and do not rule out isolated square contacts.

### First-power singleton bounds in eighth-anchor coordinate cones

Fix a nonzero integer lower shift, take \(p\asymp X\), and let \(0\le s\le\alpha\log X/\log\log X\), with \(\alpha>0\) fixed. In this forward range \(|u|\le |c|8^s=X^{o(1)}\) and \(v\) is odd, \(v\le X^{\alpha+o(1)}\). Every actual tame hit has
\[
 8a^2d u^4-\varepsilon v^4=kp
\]
for integers \(k\ne0\) and \(\varepsilon=\pm1\), with the signed coordinates as above. This also gives a congruence with \(-16b^2d u^4\) in place of \(8a^2d u^4\). In particular for \(\alpha<1/4\), there are no actual contacts if \(\min(a^2,2b^2)|d|\le X^{1-\eta}\) for fixed \(\eta>0\): the required nonzero odd marker then has magnitude \(o(X)\). For \(\alpha<1/8\), the analogous exclusion holds if \(\min(a^4,4b^4)c_0^2\le X^{1-\eta}\), since squaring the tame condition and substituting \(d^2\equiv-c_0^2\) gives the nonzero marker \(64a^4c_0^2 u^8+v^8\) (or the corresponding \(b\) marker).

The counts below apply even to nonzero markers much larger than \(X\). With any fixed \(0\le\beta\le1/2\) and \(\delta>0\), the numbers of actual tame contacts in the forward band are at most
\[
\begin{array}{ll}
 |d|\le X^\beta:&O_{\alpha,\delta,c}(X^{\beta+\max(\beta,4\alpha-1)+\delta}),\\
 \min(|a|,|b|)\le X^\beta:&O_{\alpha,\delta,c}(X^{\beta+\max(0,2\beta-1/2,4\alpha-1)+\delta}),\\
 |c_0|\le X^\beta:&O_{\alpha,\delta,c}(X^{\beta+\max(1/2,4\alpha-1)+\delta}).
\end{array}
\]
In particular every cone with \(\beta<1/2\) gives a power saving over \(X\) when \(\alpha\le3/8\).

For the first count, fix \(s,\varepsilon,d,k\). The equation \((8du^4-k)a^2-2kb^2=\varepsilon v^4\) has both coefficients nonzero by parity. A quadratic norm argument as at sixths bounds its polynomially bounded solutions by \(X^{o(1)}\). The size bound for \(k\) is \(X^{\max(\beta,4\alpha-1)+o(1)}\). For the second count, fix \(s,\varepsilon,a,k\) and complete the Gaussian square:
\[
 (kc_0)^2+(kd-4a^2u^4)^2=16a^4u^8-\varepsilon k v^4.
\]
The right-hand side is nonzero at any actual solution since \(kc_0\ne0\). The Gaussian divisor bound gives \(X^{o(1)}\) solutions. Here \(|k|\ll a^2X^{-1/2+o(1)}+X^{4\alpha-1+o(1)}\); substituting \(-16b^2\) for \(8a^2\) gives the same bound in terms of \(b\).

For the third count, fix \(s,\varepsilon,c_0,k\). Then \(d\mid k c_0^2+\varepsilon v^4\), and a nonzero right-hand side again gives \(X^{o(1)}\) solutions. If it vanishes, \(k\) is odd, \(8a^2u^4=kd\), and substitution into \(a^2+2b^2=c_0^2+d^2\) gives
\[
 (128u^8 a^2-k^2)^2-512u^8k^2 b^2=k^2(k^2-256u^8 c_0^2).
\]
The norm is nonzero by oddness of \(k\), so the quadratic norm count still applies. The unrestricted \(|k|\) bound is \(X^{\max(1/2,4\alpha-1)+o(1)}\). In all three counts the number of offsets is subpolynomial. Unlike the reflected estimates these apply to individual prime divisors, but only at eighths and in the indicated coordinate cones.

One can further improve the first count when \(a^2/p\) is close to a fixed rational angle. Fix \(0<A_0<B_0\), and impose
\[
 |B_0a^2-A_0p|\le X^{1-\eta},\qquad |d|\le X^\beta .
\]
Then the number of actual tame contacts in the same forward band is
\[
 O_{\alpha,\delta,c,A_0,B_0}\bigl(X^{\beta+\max(0,\beta-\eta,4\alpha-1)+\delta}\bigr).
\]
Use \(k'=B_0k-8A_0du^4\), which has size \(O(X^{\beta-\eta+o(1)}+X^{4\alpha-1+o(1)})\) by the angle inequality. Now for fixed \(d,k',s,\varepsilon\) the norm equation is
\[
 (8(B_0-A_0)du^4-k')a^2-2(8A_0du^4+k')b^2=B_0\varepsilon v^4 .
\]
Both coefficients are nonzero, since otherwise \(k=8du^4\) or \(k=0\), respectively, each impossible from the original equation and odd \(v\). The same uniform quadratic norm count proves the estimate. It improves the small-\(d\) count when the angle saves more than the offset numerator costs; it does not assert that all actual angles lie in these bands.

There is also an empty thinner angular band. If \(\alpha<1/4\) and \(|d(B_0a^2-A_0p)|\le X^{1-\eta}\), then the integer
\[
 8du^4(B_0a^2-A_0p)-B_0\varepsilon v^4
\]
is divisible by \(p\) and has magnitude \(o(X)\). It is nonzero whenever \(v_2(B_0)<3+v_2(d)+4v_2(u)\), by the oddness of \(v\). Under this condition the band has no actual tame contact. For instance \(A_0/B_0=1/2\) and \(|a^2-2b^2|\le X^{1/2-\eta}\) excludes individual prime divisors in the stated range, even if none of the quadratic coordinates is small.

## Trace formulas for all dyadic factorial anchors

Let \(e\ge4\) be a power of two, \(p\equiv1\bmod e\), and \(L=((p-1)/e)!\). Use the chosen embedding of cyclotomic roots into \(\mathbb Q_p\) and put \(w=W-H_{(p-1)/e}\). For each power of two \(4\le h\le e\), let \(\psi_h=\omega^{-(p-1)/h}\), \(\phi=\omega^{-(p-1)/2}\),
\[
 J_h=J(\psi_h,\phi),\quad A_h=J_h+\overline J_h,\quad
 T_e=\prod_h A_h^{h/2},\quad C_{0,e}=\sum_h\frac{h}{2A_h^2}.
\]
The bar is complex conjugation on the algebraic number before evaluating at the chosen place. Then the anchor entry in (1) for \(e\) is
\[
 T_e L^e\equiv-\bigl[1+p(C_{0,e}-w)\bigr]\pmod{p^2}.
\]
The \(A_h\) are units at the chosen place. In particular the shifted and reflected formulas (2) and (3) apply verbatim using the local values of \(T_e,C_{0,e}\); \(K=(T_eu^e+v^e)/p\) lies in \(\mathbb Z_p\) at a tame contact. This gives a real-trace representation, not a claim to a new evaluation of the classical Jacobi sums.

For \(h\ge8\), \(J_h\) is fixed by \(\zeta_h\mapsto\zeta_h^{h/2-1}\), using the inversion identity in the eighth-anchor proof. Hence \(A_h\) belongs to \(\mathbb Q(\zeta_{h/2})^+\): the product with complex conjugation is \(\zeta_h\mapsto-\zeta_h\), and complex conjugation itself fixes the trace. Every conjugate of \(A_h\) has magnitude at most \(2\sqrt p\). For instance \(A_{16}\in\mathbb Z[\sqrt2]\), and if \(A_{16}=x+y\sqrt2\) then \(|x|+\sqrt2|y|\le2\sqrt p\).

To prove the formula, the standard duplication identity and Gauss quotient give
\[
 g(\psi_h)^2=\overline{\psi_h}(4)J_h\,g(\psi_{h/2}).
\]
Iterating with powers \(h/2\) and using \(g(\phi)^2=p\), all root-of-unity factors disappear because \(\psi_h(4)^{h/2}=\phi(4)=1\). The result is \(U_e=g(\psi_e)^e/p=\prod_h J_h^{h/2}\). The chosen valuations in [Gross–Koblitz](https://annals.math.princeton.edu/1979/109-3/p06) show each \(J_h\) is a unit; since \(J_h\overline J_h=p\), one has \(J_h\equiv A_h-p/A_h\bmod p^2\). Thus \(U_e\equiv T_e(1-p C_{0,e})\). The general gamma anchor identity above now gives the formula. For classical related evaluations at orders eight and sixteen see [Berndt–Evans](https://mathweb.ucsd.edu/~revans/GaussJacobi1979.pdf).

There is also an accompanying reflected square-root test. Write \(J_4=c_0+di\) in signed coordinates as above, and let \(P_m(A,p)\) be defined by \(P_0=2,\ P_1=A,\ P_m=A P_{m-1}-p P_{m-2}\), so \(P_m(A_h,p)=J_h^m+\overline J_h^{\,m}\). If both reflected rows are actual square hits, the square gates force \(C=0\), equivalently \(U_eu^e\equiv-v^e\bmod p^2\). Taking the square root and multiplying by \(-i\) therefore gives the necessary condition
\[
 \left(2d-\frac{p}{2d}\right)
 \prod_{8\le h\le e,\ h\text{ a power of two}} P_{h/4}(A_h,p)\; u^{e/2}
 \equiv \pm v^{e/2}\pmod {p^2}.
\]
Here \(-iJ_4\equiv2d-p/(2d)\bmod p^2\); for \(h\ge8\) the omitted conjugate power vanishes modulo \(p^2\). This reduces to the explicit eighth condition when \(e=8\). For \(e=16\) it adds the factor \(A_{16}^4-4pA_{16}^2\) modulo \(p^2\). Exact Jacobi-sum arithmetic verified the anchor entry for all 744 pairs \((p,e)\) with \(p\le6000\), \(4\le e\le256\) a power of two dividing \(p-1\). No claim of squarefree infinitude follows.

## Sparse stationary squares in balanced eighth-anchor bands

Call an actual square hit at \(n\) stationary when \(W-H_n=0\bmod p\). Fix a nonzero integer lower shift and \(0\le s\le\alpha\log X/\log\log X\), with \(\alpha<3/8\), at primes \(p\asymp X\). Write \(A=2a^2-p\) and \(M=4d^2-p=3d^2-c_0^2\). If either
\[
 |A|\le X^{1-\eta}\quad\text{or}\quad |M|\le X^{1-\eta}
\]
for fixed \(\eta>0\), there are only \(O_{\alpha,\eta,c,\delta}(X^\delta)\) stationary square contacts for every \(\delta>0\). The same bound applies to actual reflected square pairs for fixed integer shifts in either band. These balances can occur even when the individual coordinates are all of order \(\sqrt X\).

Indeed, for a lower square contact the gate (2) and \(H_{r+s}=H_r+8S\bmod p\) give \(W-H_{r+s}=C\). Thus stationarity, just like a reflected square pair, forces \(C=0\), and the eighth square-root test gives
\[
 A M u^4-\varepsilon d v^4=Kp^2 .
\]
Here \(|u|=X^{o(1)}\), \(v\le X^{\alpha+o(1)}\), and \(|d|=O(\sqrt X)\). Either balance makes the left side \(o(X^2)\), so \(K=0\). Now \((M,d)=1\) implies \(M\mid v^4\). For each offset there are at most \(X^{o(1)}\) possible nonzero \(M\), and for each such \(M\) the nonzero norm equation \(c_0^2-3d^2=-M\) has \(X^{o(1)}\) solutions of the required sizes. This proves the count. In fact \(K=0\) forces \(v_2(d)=4v_2(u)\), because \(A,M,v\) are odd. At \(s=0\) with odd lower shift that is impossible since \(d\) is even. If \(\alpha<1/4\) and \(d^2/p\) stays bounded away from \(1/4\), \(|M|\asymp X>v^4\) rules out the \(K=0\) branch entirely. Nonstationary singletons are not treated by these conclusions.

## A second-digit test at dyadic anchors

Retain the notation \(e,r,T_e,C_{0,e},A_h\) from the all-dyadic formula, now taking the relevant congruences modulo \(p^3\). Write \(H_n^{(2)}=\sum_{j\le n}j^{-2}\), and put \(C_{1,e}=\sum_h h/(2A_h^4)\). On principal units use the truncated logarithm \(\log(1+z)=z-z^2/2\bmod p^3\) for \(z\in p\mathbb Z_p\). At an anchor,
\[
 \log(-T_e L^e)\equiv
 p(H_r-W+C_{0,e})+
 \frac{p^2}{2}\left(\frac{H_r^{(2)}}{e}-W^2+3C_{1,e}\right)\pmod{p^3}.
 \tag{4}
\]
This yields a direct shifted cube test. At an actual tame lower contact \(n=r+s\), set \(G=-T_e(u/v)^e\equiv1\bmod p\) and set \(S_s,Q_s\) to the signed sums of \((ei-1)^{-1},(ei-1)^{-2}\) over the transfer factors in \(\gamma_s\) (negative sign for inverse factors). Then
\[
 e\log\!\left(\frac{n!}{-c}\right)\equiv
 \log(-T_e L^e)-\log G+e\left(pS_s-\frac{p^2}{2}Q_s\right)\pmod{p^3}.
\]
An actual cube hit is equivalent to the right side vanishing modulo \(p^3\). For a reciprocal upper tame contact with \(c=(-1)^{n+1}/c_+\), its cube test instead equates that right side to
\[
 e\left[p(H_n-W)+\frac{p^2}{2}(H_n^{(2)}-W^2)\right]\pmod {p^3}.
\]
This follows by expanding the exact product expression for reflected factorials. All inverses and transfers must be \(p\)-adic units as in the square formulas; in particular \(W=((p-1)!+1)/p\) is taken to the precision required in (4), not just modulo \(p\).

For (4), the defining products of [Morita's gamma function](https://link.springer.com/article/10.1007/s40879-023-00602-7) give, for \(0\le n<p\) and \(t\in\mathbb Z_p\),
\[
 \frac{\Gamma_p(1+n+pt)}{\Gamma_p(1+n)}
 \equiv (1-pW)^t\prod_{j=1}^n(1+pt/j)\pmod{p^3}.
\]
First take a nonnegative integer \(t\) and separate full blocks and a final partial block. Each unsigned full block is congruent to \((p-1)!\) modulo \(p^3\), by \(H_{p-1}\equiv0\bmod p^2\) and \(H_{p-1}^{(2)}\equiv0\bmod p\), and the signs turn it into \(1-pW\). Extend by continuity. Set \(n=r,\ t=-1/e\), and use gamma reflection after raising to even \(e\). This and Gross–Koblitz give \(-U_e L^e\equiv(1-pW)\prod_{j=1}^r(1-p/(ej))^{-e}\). The unit-root equation \(J_h+p/J_h=A_h\) gives \(J_h/A_h\equiv1-p/A_h^2-p^2/A_h^4\bmod p^3\). Hence \(\log(U_e/T_e)\equiv-pC_{0,e}-(3/2)p^2 C_{1,e}\). Subtracting gives (4), and the shifted formula follows by taking the transfer logarithm.

Direct arithmetic compared the second-digit formula at 144 anchors with primes below 900, and compared the shifted identity at 1,278 tame test instances. These higher-lift identities are local and add no squarefree-infinitude conclusion.
