# Prime-square patterns for fixed shifted powers under a one-sided Wieferich condition

*AI-assisted proof note, December 2026. The sparsity hypothesis below is not proved for generic fixed shifts. This note concerns recurring squares, not squarefree infinitude.*

Let \(A\ge2\) and \(c\ne0\) be fixed integers. Ignore primes dividing \(2Ac\). Call a prime a **failed lift prime** if
\[
 A^{p-1}\equiv1\pmod {p^2}
 \quad\hbox{but}\quad
 c^{p-1}\not\equiv1\pmod {p^2},
\]
and it divides at least one positive-exponent value \(A^n+c\). The last condition can be omitted when checking the following sufficient hypothesis:
\[
 \sum_{p\text{ a failed lift prime}}\frac1{\log p}<\infty. \tag{H}
\]
For example, it suffices that the number of base-\(A\) Wieferich primes up to \(Y\) be \(O((\log Y)^{1-\epsilon})\) for some \(\epsilon>0\). Neither hypothesis is established here.

**Theorem.** Under (H), for any fixed finite list of offsets \(h_j\) and any starting progression for \(n\), there is a subprogression on which each \(A^{n+h_j}+c\) has a distinct square-dividing prime. The named primes can be required to exceed any prescribed bound. At prescribed depths \(b_j\ge2\), use the summability hypothesis at the highest depth needed, as defined below. Under the stronger condition \(\sum_{p:\,A^{p-1}\equiv1\bmod p^2}1/\log p<\infty\), all named primes can be ordinary and every prescribed depth can be exact. Statements also apply to a finite menu of pairs \((A,c)\), each with its respective hypothesis.

More precisely, at a given depth \(b\), define the obstruction set \(D_b\) to consist of primes that divide a value modulo \(p\) but for which no exponent satisfies \(A^n\equiv-c\bmod p^b\). For each such prime the relevant hypothesis is just \(\sum_{p\in D_b}1/\log p<\infty\). At depth two, ordinary primes always lift. At a base-\(A\) Wieferich prime the generated group modulo \(p^2\) is the unique lift of its subgroup modulo \(p\) inside the subgroup of order \(p-1\); thus the obstruction set is exactly the failed lift primes defined above.

## Proof

Write \(t_p=\operatorname{ord}_p(A)\). If \(p\) divides some sequence value, all exponents giving a division modulo \(p\) lie in one residue class modulo \(t_p\), and \(t_p\ge\log(p+1)/\log A\), by \(p\mid A^{t_p}-1\). If the summability condition holds for an obstruction set \(D\), then both \(\sum_{p\in D}1/t_p<\infty\) and \(\#(D\cap[2,A^X+|c|])=o(X)\). For the latter, above any fixed \(K\) use \(1/\log p\gg_A1/X\) and let \(K\to\infty\).

Fix a progression \(n\equiv a\bmod M\) and a finite avoidance list. For \(n\le X\), the union over \(p\in D,\ p>K\) of the bad first-depth congruences covers at most
\[
 X\sum_{p\in D,\ p>K}1/t_p+o(X)
\]
exponents. Choose \(K\) large enough that the main coefficient is less than \(1/(2M)\). Therefore a positive proportion of the progression admits no large obstructed prime divisor. All but finitely many of those values nonetheless have a prime divisor \(p>K\) not in the avoidance list. Otherwise \(-A^n/c+(A^n+c)/c=1\) would give infinitely many nonzero solutions of the fixed [rational S-unit equation](https://www.numdam.org/item/CM_1984__53_2_225_0/), with the prime support contained in the fixed primes through \(K\), those dividing \(Ac\), and the avoidance list. This is impossible. If \(D\) is instead the entire base-\(A\) Wieferich set, this reasoning supplies an ordinary prime.

Now suppose \(n_0\equiv a\bmod M\) enforces the previous positions. Apply the previous paragraph to exponents \(n_0+h_j\equiv a+h_j\bmod M\). Choose a supporting prime outside the previously selected primes and not dividing \(M\). A supporting exponent \(u\bmod\operatorname{ord}_{p^{b_j}}A\) reduces to the same class as the sampled exponent modulo \(t_p\); the new period is \(t_p\) times a power of \(p\). Because \(p\nmid M\), its gcd with \(M\) equals \(\gcd(t_p,M)\). Hence \(n_0\equiv u-h_j\bmod\operatorname{ord}_{p^{b_j}}A\) is compatible with the existing progression. This extends the pattern. At an ordinary supporting prime, there is a unique supporting class at every deeper level and there are \(p-1\) extensions of the class at depth \(b_j\) that fail at depth \(b_j+1\). Choosing one of those preserves the tame congruence and makes the requested valuation exact. Induct on the finite list.

In particular, if the sparse-Wieferich hypothesis holds for base 2, actual values \(2^n+3\) have arbitrary long consecutive runs of nonsquarefree terms, using arbitrarily large, distinct ordinary square witnesses. This implication requires no Artin primitive-root density. It is consistent with infinitely many squarefree terms elsewhere.

## A weaker two-part hypothesis

The proof needs only
\[
 \sum_{p\in D_b}\frac1{t_p}<\infty,\qquad
 \liminf_{Y\to\infty}\frac{\#\{p\le Y:p\in D_b\}}{\log Y}=0.
\]
Indeed along a sequence of \(Y\) witnessing the liminf, use \(X=\lfloor\log_A(Y-|c|)\rfloor\) in the count. The threshold \(K\) is still fixed before taking \(X\to\infty\). This version also works for a finite menu with separate subsequences for each pair, since the proof adds only one position at a time. For exact valuations, use the two conditions on the base-\(A\) Wieferich primes that divide at least one sequence value, rather than on \(D_b\).

For multiplicatively independent \(A\) and \(|c|\), there is an elementary bound \(t_p\gg_{A,c}(\log p)^2\) on all these supporting primes. Since the joint subgroup for \(A,-c\) has size \(t_p\), the box of pairs \((i,j)\) with \(0\le i,j\le\lfloor\sqrt{t_p}\rfloor\) (enlarged by one if necessary) has two pairs with equal values of \(A^i(-c)^j\bmod p\). The corresponding integer difference is nonzero by independence, divisible by \(p\), and has log absolute value \(O_{A,c}(\sqrt{t_p}+1)\). Thus the period-summability condition follows from \(\sum_{p\in D_b}(\log p)^{-2}<\infty\), or in particular from an upper count \(O((\log Y)^{2-\eta})\) for any fixed \(\eta>0\). The separate liminf count condition is still required. These are restrictions on the unproved counting hypothesis, not consequences of the order estimate alone.
