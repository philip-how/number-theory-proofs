# Signed squarefree factorial transfer resonances

*AI-assisted extension of the [positive-squarefree classification](factorial-squarefree-quadratic-resonance.md), using the same independently kernel-checked Dedekind ERH input and an exact finite residue certificate. It constrains multiple factorial contacts, not isolated prime-square divisors.*

Let \(c_1,c_2,c_3\) be arbitrary nonzero signed integers whose absolute values are squarefree, and \(h,l\ge1\). Put
\[
 P_h(T)=\prod_{i=0}^{h-1}(T-i),\qquad Q_l(T)=\prod_{j=1}^l(T+j).
\]
**Theorem.** Every simultaneous complex root of \(P_h(w)=c_2/c_1,\ Q_l(w)=c_3/c_2\) is an integer \(w\notin[-l,h-1]\), with \(h+l\le3\). Necessarily the signed ratios \(r=P_h(w),s=Q_l(w)\) are integers with squarefree coprime absolute values, so \(|rs|\) is the squarefree product of the \(h+l\) consecutive absolute factors. These conditions describe exactly the possible integer roots: given such a product, choose nonzero \(c_1\) of squarefree magnitude coprime to it and set \(c_2=c_1r,\ c_3=c_2s\). There are no imaginary-quadratic common factors.

The consequences include the sharp ordinary-prime cutoff for all fixed signed squarefree translates (nonzero factorial values), and the absence of a growing short-gap loss at ordinary depth for **arbitrary** growing signed squarefree menus, even with stretched-exponential magnitudes and separately chosen unit targets.

## 1. Algebraic and parity reductions

Clearing reduced denominators makes the common factor monic, exactly as in the positive case: a denominator prime in one of the successive ratios cannot occur in the other since the intervening label has squarefree magnitude. A common root is integral, and both rational products are integers. In particular \(|c_1|\mid |c_2|\mid |c_3|\) and \(|rs|\) is squarefree. Comparing equal absolute products over disjoint blocks by the affine difference of squared distances shows at most one real or two conjugate nonreal roots, and the disjoint real derivative-root intervals exclude repeated common roots. The proofs of those elementary steps do not require signs.

If a real root exists, it is an ordinary integer outside the consecutive center interval; a combined product of four or more consecutive nonzero integer factors on one side of zero is divisible by four, so \(h+l\le3\). It suffices to rule out an imaginary quadratic root \(w=x+iy\), \(y>0\), of \(T^2-tT+D\) with \(t,D\in\mathbb Z\).

As before, \(h,l\ge2\); reduction of the quadratic modulo 2 must be irreducible, since otherwise one root in \(\mathbb F_2\) makes both integer products even. Thus \(t,D\) are odd. The identity \(w(w-1)=1\) in \(\mathbb F_4\) forces \(h,l\) even. We need a different last parity step, because negative products are now permitted.

For a rational product of even length \(h=2m\), pair opposite centers of \(P_h\). The pairs are \(A_i+z w\), where \(A_i=-D+i(h-1-i)\) is odd and \(z=t-h+1\) is even. The \(w\)-coefficient is \(z\) times an integer congruent to \(m\) modulo 2. Hence if \(h=2\bmod4\), rationality forces \(t=h-1\); if \(l=2\bmod4\), that of \(Q_l\) similarly forces \(t=-l-1\). These cannot hold simultaneously. If exactly one length is \(2\bmod4\), apply the same odd-half-length argument to the rational product \(P_h(w)Q_l(w)=P_{h+l}(w+l)\). Its trace is \(t+2l\) and it gives \(t=h-l-1\). This contradicts either single-block center. Thus in the signed setting too
\[
                         4\mid h,\qquad 4\mid l.
\]

## 2. Absolute bound on the gap sum

Let \(H=h+l\), \(g=\gcd(h,l)\ge4\), and \(\theta(v)=\arg(w+v)\in(0,\pi)\). The two argument sums are now integer multiples of \(\pi\), not necessarily \(2\pi\). Their strictly positive cross difference is at least \(\pi g\); the bound \(|\theta'|\le1/y\) gives
\[
 \pi g
 \le \sum_{i=0}^{h-1}\sum_{j=1}^l(\theta(-i)-\theta(j))
 \le \frac{hlH}{2y}.
\]
Therefore
\[
 |\Delta|=|t^2-4D|\le \left(\frac{hlH}{\pi g}\right)^2
                  \le \frac{H^6}{256\pi^2}.
 \tag{1}
\]
Use the sharper derivative bound \(y/((|x|-H)^2+y^2)\) for \(|x|\ge H\) and complete the square to get also \(|t|\le2H+hlH/(2\pi g)\).

Since the combined absolute product is squarefree, any field-split prime \(q\le H/2\) is forbidden: an integral \(\mathbb Z_q\) embedding of \(w\) has at least two factors matching its residue among the \(H\) consecutive centers. This argument is independent of the index of the quadratic order.

For \(F=\mathbb Q(w)\), write \(L_F=\log|\operatorname{disc} F|\le6\log H-\log(256\pi^2)\). Use Bach–Sorenson Theorem 5.1 and Table 3, degree-two column, from the [primary paper](https://www.researchgate.net/profile/Jonathan-Sorenson-2/publication/220576951_Explicit_bounds_for_primes_in_residue_classes/links/55100ea70cf2ac2905afbceb/Explicit-bounds-for-primes-in-residue-classes.pdf), under the [independently kernel-checked ERH statement](https://math.mit.edu/~drew/erh/), as in the positive proof. Their split-prime bound is \((4L_F+10)^2\), improved to \((1.881L_F+6.18)^2\) for \(25\le L_F\le100\); below 25 the corresponding table bounds are less than 4100. At \(H=140000\), using \(\log140000<11.85,\ \log(256\pi^2)>7.8\), the first bound is at most \(263.2^2<70000=H/2\); the ratio to \(H\) decreases thereafter. This gives \(H<140000\), hence \(L_F<100\). At \(H=22000\), using \(\log22000<10\), the second bound is at most \((1.881\cdot52.2+6.18)^2<11000\), and the ratio again decreases thereafter. The small-\(L_F\) rows are also impossible in that range. Consequently
\[
                             H<22000. \tag{2}
\]
The rational numerical log comparisons are certified by the accompanying code. This is the only analytic input.

## 3. Exact signed computation

The finite gap sieve is identical to the sign-free part of the positive proof. Swapping \(h,l\) by \(w\mapsto-1-w\) preserves rationality (both lengths even), so take \(h\le l\). For \(q\le\max(h,\lfloor l/3\rfloor)\), any defining quadratic root modulo \(q\) is impossible from coprimality or the squarefree combined product. Rationality modulo inert \(q\) is periodic in each gap modulo \(2q\); use discrete logs in the norm-one group or direct quadratic-ring multiplication as before.

The [exact signed certificate](../checks/factorial-signed-squarefree-quadratic-resonance.js) begins with 7,559,750 gap pairs satisfying the divisibility, order and bound (2), and finds 184 remaining after primes through 151. After primes through 317, the remaining list is precisely the same ten small pairs as in the positive case:
\[
 (4,8),(4,12),(4,20),(4,56),(4,60),(4,80),(4,360),
 (8,52),(12,28),(28,60).
\]
It independently compares several small-prime prefix tables to direct residue products.

For \(h=4\), expanding the two paired factors gives \(w\)-coefficient \((t-3)(t^2-3t+2-2D)\). Hence \(t=3\), or \(2D=(t-1)(t-2)\). The seven trace-3 pairs are eliminated by the same rationality-only residue checks as before, respectively \(q=23,5,7,11,7,13,11\). In the second branch, check the norm relation and local rationality, coprimality and squarefreeness conditions at \(q=7\) for \((4,8)\) and \(q=5\) for each of the other six; no norm/trace residue survives.

The remaining \((12,28),(28,60)\) are excluded by the unchanged exact local tests at \(13,29\). For \((8,52)\) the unchanged trace congruences are
\[
 t\equiv1,1,2,0,10,15\pmod{2,3,5,7,11,17}.
\]
The signed angular trace bound is now \(|t|\le120+3120/\pi<1114\), which still has no trace satisfying these congruences. The verifier returns zero unresolved pairs. These are exact finite modular computations, independently reproduced for the small cases. The paired-factor parity lemma, combined-block parity implication, final ten small-pair residue checks, quantified trace exclusion, and numerical cutoff comparisons are also [kernel-checked in Lean 4.29.0](../formal/SignedSquarefreeResonance/BUILDING.md). The initial gap sieve remains the separate exact JavaScript computation; the analytic input and full classification are not Lean-formalized. This completes the signed theorem.

## 4. Actual fixed signed factorial rows

Let \(n,n+h,n+h+l<p\) be three physical rows with signed squarefree shifts in a fixed finite menu, where all three true values \(n_i!+c_i\) are nonzero. For a common prime owner, their two factorial-transfer congruences have physical argument \(w_{\rm phys}=n+h\). For large \(p\) a coprime transfer pair charges its full prime-power depth to the resultant. In a noncoprime pattern the common factor is linear at a fixed integer root \(w_0\) and \(h+l\le3\), hence only finitely many patterns for a fixed menu. Outside the finitely many exceptional quotient-resultant primes, a physical triple requires \(w_{\rm phys}\equiv w_0\bmod p\).

If \(w_0\) is positive, this forces \(w_{\rm phys}=w_0\) for large \(p\), and the fixed nonzero shifted factorial cannot have arbitrarily large prime divisors. If \(w_0=-a\le-l-1\), it forces \(w_{\rm phys}=p-a\). Set \(j=a+h-1\ge2\). Wilson reflection gives \(n!\equiv(-1)^{j+1}/j!\pmod p\); the first actual hit forces \(p\mid c_1j!-(-1)^j\). This is a fixed nonzero integer since \(j!\ge2\). Thus no large actual ordinary-prime triple can exhibit a rational resonance either. This includes all rows \(n\ge4\) automatically, since zero signed squarefree shifted factorials cannot occur there.

The sharp span cutoff proved for fixed menus in the [earlier note](factorial-squarefree-menu-triple-contacts.md) therefore now applies to every fixed signed squarefree menu, at every fixed depth \(e\ge1\). The coefficient in the leading \(\sqrt{\log p/\log\log p}\) term is \(\sqrt{8e}\), with the same lower-order correction. This conclusion concerns actual fixed signed translates, not all unit-scaled targets (which can have short rational resonances).

There is also a direct bound on actual ordinary negative-root resonances for a growing signed menu of magnitudes \(\le C\le X^\kappa\), fixed \(0<\kappa<1\), with physical rows in \([X,2X]\). If \(w_0=-a\) then \(a=O(C^{1/H})\), \(|c_1|\ll C/a^H\) for \(H=h+l\in\{2,3\}\), since the combined absolute consecutive product has size \(\asymp a^H\). The positive-root case is impossible at such large rows. For each \(a,c_1,h,l\) the negative-root ordinary contact requires \(p\mid c_1(a+h-1)!-(-1)^{a+h-1}\ne0\), and determines the physical rows from \(p\). There are \(O_\kappa(a+1)\) such primes \(p>X\) by logarithmic height. Summing bounds all such linear-root resonant triples by \(O_\kappa(C\log(2C))=o(X)\). The other two labels are determined by the exact two ratios; this bound even allows all squarefree shifts in the stated magnitude range.

## 5. Adaptive ordinary-depth bounds with arbitrary signed label heights

Let \(E\) be any finite set of nonzero signed squarefree labels, \(C=\max |E|\), with no bound on \(C\); let \(J\) count distinct ordered pairs of successive ratios. As in the [adaptive menu argument](factorial-squarefree-menu-triple-contacts.md), choose disjoint row intervals at each prime \(p\ge P_0\), each contained in \([0,p-1]\), and any constant unit target modulo its required \(p\)-power. Count physical hit rows rather than coincident labels, choosing one matching label consistently for each hit. Every chosen label is a \(p\)-unit.

The new classification says all transfer pairs of total span **at least four** are coprime. The previous resultant height and Vandermonde valuation argument therefore fully charges all such triples with no size restriction. If there are \(M\) prime–interval pairs, \(N\) total rows, minimum depth \(d_0\ge1\), and block width \(H\), put
\[
 T_H=\frac{J(H^4\log(2H)+H^3\log(2C))}{d_0\log P_0}.
\]
In each block of width at most \(H\), interlace its hit list into two lists by rank parity, setting aside only the first two per list. Every consecutive triple in a list now has span at least four, and every remaining hit can be charged to a unique such triple. Consequently the total hit count is \(O(M+N/H+T_H)\), with an absolute constant and **no growing short-gap rank loss** at ordinary depth. The weighted version charges the corresponding depths times \(\log p\) as in the earlier note.

If the original intervals have length at most \(H\), the number of short resonant triples in a window of \(m\) hits is at most \(3m\): each start has at most \(\binom32\) choices of two distinct later indices within physical span three. For \(m\ge7\), \(\binom m3-3m\gg m^3\). Use Hölder on the countable long triples to obtain \(O(M+M^{2/3}T_H^{1/3})\); no additive exceptional term is necessary. Thus all adaptive-band consequences of the earlier positive antichain estimates apply to **arbitrary signed squarefree menus**, including the stretched-exponential-height case with \(\log(2C)\le X^\gamma,\ J\le X^\eta,\ \eta+\gamma<1\). Take width \(X^h\) with \(0<h<\min((1-\eta)/4,(1-\eta-\gamma)/3)\), and \(k=o(\log X)\) adaptively selected prime intervals per row packet; even ordinary hits across all labels are absent on density-one rows in these chosen bands.

Neither the signed classification nor its adaptive consequences controls a general isolated owner \(p^2\mid n!+c\). The original fixed-translate question remains open.
