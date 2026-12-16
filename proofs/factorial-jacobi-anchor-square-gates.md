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
