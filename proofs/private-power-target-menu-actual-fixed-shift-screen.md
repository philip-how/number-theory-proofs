# Actual private squareowner screening across fixed-base power shifts

*AI-assisted research note, 1 January 2027; checked by a separate AI pass. Partial result, not fixed-shift squarefree infinitude.*

Fix an odd integer \(C>1\) multiplicatively independent of \(2\), let \(A=-2\), and consider the actual values \(2^r+C^u\) for prime \(X<r\le2X\) and \(1\le u\le R\le X\). Write \(D=\operatorname{ord}_p(A)\), \(E=\operatorname{ord}_p(C)\) for an odd contact prime \(p\nmid2C\). The complementary nonprivate branch \(A\in\langle C\rangle\bmod p\) is treated for ordinary owners in the [primitive-lattice power-menu screen](ordinary-power-menu-primitive-lattice-rank-screen.md). We address the **private branch**, and keep the original base 2 fixed, rather than varying it across the color menu.

## 1. Intrinsic source row and target-power spacing

An actual square contact means \(A^r=C^u\bmod p^2\), since \(r\) is odd. At first depth \(Q=\operatorname{ord}_{\mathbb F_p^\times/\langle C\rangle}(A)\) divides \(r\); in the private branch \(Q=r\). It is exactly the same private/nonprivate distinction as for the powered target: the order of \(A\) modulo \(\langle C^u\rangle\) also divides \(r\), and if it is \(r\) but \(Q=1\), it would divide \([\langle C\rangle:\langle C^u\rangle]\le u<r\), a contradiction. Conversely \(Q=r\) forces that powered-target quotient to be \(r\).

The joint tame group \(\langle A,C\rangle\) has size \(rE\), so \(rE\mid p-1\), \(p>rE\), and \(p\) intrinsically identifies the single possible prime row \(r=Q\), uniformly across the whole menu. Since \(p>r,u\), both exponents are prime to \(p\). The square relation implies the equality of truncated native depths of \(A\) and \(C\), by raising to \(p-1\) and applying LTE. Thus at depth two both are ordinary, or both native. In the former case the order of \(C\bmod p^2\) is \(pE\); in the latter it is \(E\). More generally at actual depth \(h\) its lifted order is \(p^eE\), where \(e=\max(0,h-v_p(C^{p-1}-1))\).

At any fixed \(p,r\), two actual labels \(u,u'\) satisfy \(p^eE\mid u-u'\). Thus the number of actual labels supported by one such prime is at most \(1+R/(p^eE)\), and at most **one** whenever \(e\ge1\), since \(p>X\ge R\).

## 2. All-status inventory and growing menus

Every candidate of target order \(E\) divides \(\Phi_E(C)\); its primitive log mass is at most \(\varphi(E)\log C+O_C(1)\), and \(\log p\ge\log X\). Consequently the number of distinct candidate primes for any given \(E\) is \(O_C(E/\log X)\), including all heights. Summing the preceding incidence bound gives
\[
 \#\{(r,u):\exists\text{ actual private squareowner with }E\le T\}
 \ll_C \frac{T^2+RT}{\log X}.
\]
For ordinary or positive-lift owners, the \(RT\) term is unnecessary. Dividing by the number of labels \(R\pi_X\sim RX/\log X\) gives the following unconditional result: on a relative-density-one set of the actual labels, **no private squareowner at any prime height has \(E\le T\)** whenever \(T=o(\sqrt{RX})\). Here \(1\le R\le X\), so the second term \(T/X=o(1)\) automatically. This includes native squareowners, not just ordinary squareowners.

For comparison, the existing nonprivate ordinary power-menu screen reaches \(E=o((RX)^{2/3})\); these two different rank cutoffs apply to complementary branches.

## 3. Native shared depths and the explicit ABC input

Using the named externally verified explicit ABC inequality, the [actual private common-native target-depth census](private-common-native-target-depth-explicit-abc-critical-floor.md) proves
\[
 \sum_{q:\operatorname{ord}_q(C)=E}(s_C(q)-1)\log q
 \ll_C E/\log\log(3E),\qquad s_C(q)=v_q(C^{q-1}-1).
\]
No sparsity hypothesis on the Wieferich primes is used. If the actual common native contact extends through depth \(d\ge2\), every qualifying prime has weight at least \((d-1)\log X\). The same per-prime label bound yields
\[
 \#\{(r,u):\text{an actual private owner with native depth}\ge d,\ E\le T\}
 \ll_C\frac{T^2+RT}{(d-1)\log X\log\log(3T)}.
\]
Here the elementary weighted sums over \(E\) are bounded by splitting at \(\sqrt T\). With \(T\) in a fixed polynomial scale, this clears the relative-density-one menu up to \(T=o(\sqrt{(d-1)RX\log\log X})\) provided also \(T=o((d-1)X\log\log X)\). The latter follows from the former for \(R\le X,d\ge2\) (and smaller \(T\) can be enlarged to a polynomial scale). This is a named-input strengthening for the zero-lift native branch. Ordinary owners are governed by Section 2.

## 4. Fixed power shifts, with exact order of limits

Fix \(K>0\) and finitely many labels \(u\le R\), where \(R\) is now fixed before \(X\to\infty\). For \(E\le R\) there are no such private contacts once \(X\) is large enough: the finite collection of integers \(C^E-1\) has no prime divisors \(p>X\). For \(E>R\), each prime supports at most one label, even in the native case. At \(T=K\sqrt X\) the primitive mass bound sharpens the total incidence to
\[
 \limsup_{X\to\infty}\frac{1}{\pi_X}
 \#\{(r,u):1\le u\le R,\ \exists\text{ actual private squareowner},\ E\le K\sqrt X\}
 \le \frac{2\log C}{\pi^2}K^2. \tag{1}
\]
Indeed \(E\le X^{1/2-\delta}\) contributes \(o(X/\log X)\) for fixed \(\delta>0\), while for larger \(E\), \(\log p\ge(3/2-\delta)\log X\). Use \(\sum_{E\le T}\varphi(E)\sim3T^2/\pi^2\), then let \(\delta\downarrow0\). Importantly the right side is independent of the fixed finite menu size \(R\).

Consequently the sum over all fixed positive power shifts \(C^u\) of their **lower** relative dyadic prime-row densities of bad private owners in this critical range is finite, bounded by the same constant. For any finite menu sum the individual lower limits, which is at most the lower limit of the finite sum, and use (1); then increase the finite menu. This does not assert a sum of upper densities. It rules out eventual universal presence of these critical private owners for infinitely many of the fixed shifts. With the named ABC input the same argument yields a bounded sum (constant \(O_C(K^2)\)) of lower densities for native private squareowners with \(E\le K\sqrt{X\log\log X}\).

## 5. Joint fixed-shift consequence with the nonprivate ordinary screen

Take \(C=3\), fixed \(K>0\), and any \(T_0(X)=o(X^{2/3})\). The previous [nonprivate ordinary power-menu theorem](ordinary-power-menu-primitive-lattice-rank-screen.md) verifies \(S_3<0.096520\). Its fixed-menu limit controls ordinary contacts with \(D\le T_0(X)\): since \(D<r\), such contacts have \(Q=1\), and \(E\le uD\). On each finite menu use its finite-head plus tail estimate for the nonprivate bad labels. Separately, (1) controls the private bad labels with \(E\le K\sqrt X\). Add the bad-label bounds **before** taking limits, dividing the private bound by \(R\); it tends to zero when \(R\to\infty\) after \(X\to\infty\). Thus the double lower limit of the good-label fraction is at least \(1-S_3\).

For each fixed \(u\), let \(d_u\) be the upper dyadic relative prime-row density of those rows simultaneously avoiding every ordinary owner with \(D\le T_0(X)\) and every actual private squareowner (either status) with \(E\le K\sqrt X\). It follows that
\[
 \liminf_{R\to\infty}\frac1R\sum_{u\le R}d_u\ge1-S_3.
\]
Since \(0\le d_u\le1\), the lower proportion of fixed integers \(u\) with \(d_u>0.90\) is at least \((1-S_3-0.90)/0.10>0.0348\). Under the named ABC input these same conclusions hold when the private ordinary threshold remains \(K\sqrt X\) and the private native threshold is enlarged to \(K\sqrt{X\log\log X}\), by the fixed-menu weighted bound above.

These are joint actual restrictions on **fixed** positive shifts \(3^u\) of the same base 2, without exchanging the two limits or assuming their good scales align independently. The unrestricted private high target-order branch and the high-rank/nonprivate common-native branches remain open. In particular no wholly squarefree fixed translate follows.
