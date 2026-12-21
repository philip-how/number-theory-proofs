# Almost linear rank of simultaneous splitting tests at actual factorial square owners

*Unconditional AI-assisted proof note on fixed shifted factorials. This constructs explicit independent quadratic fields in which an actual owner must split (apart from a small exceptional subfamily); it does not show that no such owner exists.*

Fix a nonzero integer \(c\), and let \(n\to\infty\). There is a family of positive integer radicands, depending on \(n,c\) but **not** on the candidate prime, whose squareclasses have rank
\[
 r\ge (1-o(1))\frac{n}{8\log n}.
\]
For every actual prime-square owner \(p>n\), \(p^2\mid n!+c\), the prime \(p\) splits in at least \(r-O(n^{2/3})\) of a single fixed independent subfamily of size \(r\). Consequently it splits completely in a multiquadratic subextension of degree \(2^{(1-o(1))n/(8\log n)}\). This holds at **all prime heights**. It is a complementary structure result to the [auxiliary cofactor rank theorem](factorial-superlinear-cofactor-rank.md); no small-conductor basis or exclusion of the first square contact is claimed.

## 1. A near-upper-index prime pool

Take all primes \(q_i\) in \([3n/4,7n/8]\), with \(1\le i\le k\), numbered in decreasing order. Thus \(k=(1/8+o(1))n/\log n\), by the prime number theorem. Define thresholds \(u_i=n-q_i+1\) increasing with \(i\). For index \(j\) use \(m_j=q_j\), \(B_j=m_j!\), \(A_j=n!/B_j\). At prime \(q_i\) we have
\[
 (v_{q_i}(A_j), v_{q_i}(B_j))=
  \begin{cases}(0,1)&i\ge j,\\(1,0)&i<j.\end{cases}
 \tag{1}
\]
Indeed \(v_{q_i}(n!)=1\) and \(q_i\le q_j\) exactly when \(i\ge j\). Equivalently the prime enters the consecutive product of length \(h\) ending at \(n\) just at its own threshold \(u_i\).

## 2. Triangular rank without knowing an owner

Let \(T=\lfloor n/2\rfloor\). For each integer \(1\le t\le T\) define
\[
 C_j(t)=B_j(A_j+t)(tB_j-c).
\]
For all sufficiently large \(n\) these are positive. Consider the \(k\times k\) valuation-parity matrix \(M(t)\) with entries \(v_{q_i}(C_j(t))\bmod 2\), in \(\mathbb F_2\). Let \(L\) be the unit lower-triangular matrix all of whose entries at \(i\ge j\) are 1 and all of whose other entries are 0.

For \(i\ge j\), equation (1) gives \(v_{q_i}(B_j)=1\), \(q_i\nmid A_j\). The last factor \(tB_j-c\) is a \(q_i\)-unit, since \(q_i>|c|\). Hence \(M(t)_{ij}=1\) unless \(A_j+t\equiv0\bmod q_i\). This can happen for at most one \(t\) in the menu because \(T<q_i\). For \(i<j\), \(q_i\mid A_j\), \(q_i\nmid B_j\); here \(A_j+t\) is a unit, and \(M(t)_{ij}=0\) unless \(tB_j-c\equiv0\bmod q_i\), again for at most one \(t\). Thus every position \((i,j)\) differs from its desired entry for at most one menu value. Summing Hamming errors over all \(t\) gives at most \(k^2\); select a single \(t=t(n,c)\) with at most \(k^2/T=O(k/\log n)\) errors. This choice has no dependency on \(p\).

Over \(\mathbb F_2\), changing a single matrix entry is a rank-one perturbation. Since \(L\) has rank \(k\),
\[
 \operatorname{rank}M(t)\ge k-k^2/T=(1-o(1))k.
\]
Choose a linearly independent set of \(r\) columns. Their rational squareclasses are independent since their images under valuation parity at the primes \(q_i\) are independent. These yield a fixed multiquadratic extension of degree \(2^r\).

## 3. Specialization at an actual square owner

If \(p^2\mid n!+c\) and \(p>n\), we have \(B_j A_j\equiv-c\bmod p^2\). Thus
\[
 C_j(t)=(n!+tB_j)(tB_j-c)
       \equiv (tB_j-c)^2\pmod {p^2}.
 \tag{2}
\]
Whenever \(p\nmid tB_j-c\), this is a nonzero square modulo \(p\), so \(p\) splits in \(\mathbb Q(\sqrt{C_j(t)})\). The exceptional indices \(j\) lie in the factorial fibre \(q_j!\equiv c/t\bmod p\). There are \(O(n^{2/3})\) of them, uniformly in the size of \(p>n\). Here is the elementary gap argument: if a target unit has \(M\) hits among physical rows in an interval of length at most \(n\), and \(M\ge4\), at least \(M/2-1\) consecutive hit gaps are at most \(2n/M\). For gap \(d\), the earlier row \(m\) obeys \(\prod_{a=1}^d(m+a)-1\equiv0\bmod p\), a monic degree-\(d\) polynomial, so there are at most \(d\) possible starts modulo \(p\). The physical starts are distinct modulo \(p\). Summing over short gaps gives \(M\ll(1+n/M)^2\), hence \(M=O(n^{2/3})\) (bounded \(M\) is harmless). This is the usual factorial-fibre bound applied below the base prime.

Remove these exceptional columns from the fixed independent family. At least \(r-O(n^{2/3})\) independent fields remain, and by (2) \(p\) splits in every one of them, hence in their compositum. Since \(n^{2/3}=o(n/\log n)\), this proves the asserted rank. The construction establishes exceptionally many simultaneous necessary quadratic-residue tests for every actual owner, including primes much larger than polynomial height. The fields can have very large discriminants, so this rank alone is not an effective lower bound on the least completely split prime and does not eliminate an isolated owner.

## 4. A simple complementary rank theorem for ordinary transfer fields

The same prime thresholds yield almost linear rank for the ordinary fields \(\mathbb Q(\sqrt{F_h(F_h\pm c)})\), where \(F_h=n!/(n-h)!\) and \(c\) is fixed nonzero. For every \(n\) sufficiently large, at \(h=u_j\) prime \(q_i\) has already entered \(F_h\) exactly once if \(i\le j\), hence both valuation-parity columns for signs \(\pm c\) have entry 1 there. Before its own threshold it cannot divide both neighbors (their difference is \(2c\)), so at least one sign column has entry zero. Take the first sign column at \(h=u_1\); for each \(j\ge2\) choose a sign for which the column at \(u_{j-1}\) has entry zero in row \(q_j\), and subtract that column from its same-sign successor at \(u_j\) (addition in \(\mathbb F_2\)). The resulting columns are zero in all earlier rows and one in their own row, so they are independent. The combined two-sign family has rank at least \(k\) pointwise. For a single sign, one may take the immediate differences at \(h=u_i,u_i-1\). Their diagonal is 1 except at \(i\) with \((n-q_i)!\equiv-c\bmod q_i\), since \((q_i+1)\cdots n\equiv(n-q_i)!\bmod q_i\). Across \(X\le n\le2X\), the standard fibre bound just proved counts at most \(O(X^{5/3}/\log X)\) such bad pairs \((n,q_i)\). By Markov, outside \(o(X)\) endpoints the bad count is \(o(X/\log X)\); the remaining immediate differences are independent triangular columns. Hence either fixed sign alone gives rank \((1-o(1))k\) on density-one upper endpoints. This rank statement is about transfer field geometry and does not imply universal squarefreeness.


## 5. Exact rank using two predetermined choices per threshold

The small rank loss and the ordinary-fibre exception in the fixed-common-\(t\) theorem can both be removed if the field list is allowed a pair of choices at each \(j\). Indeed, Section 2 proves that for any fixed \(j\), at most \(k\) integers \(t\) can be forbidden by the \(k\) parity entries, when \(t\) ranges from 1 through \(k+2<3n/4\). Choose two distinct allowed values \(t_j^{(1)},t_j^{(2)}\) for every column \(j\), before any candidate owner is specified. Both have exactly the desired parity vector \(L_{\cdot j}\). For any actual owner \(p>n\), at most one of these two values can satisfy \(t_j^{(i)}B_j-c\equiv0\bmod p\), since \(p\nmid B_j\) and the two values are distinct modulo \(p\). Choose the other for each \(j\). By (2), the prime splits in all \(k\) chosen fields, and every such choice is independent because the parity projection is exactly \(L\). Thus there is one predetermined list of \(2k\) quadratic fields, paired by threshold, for which every actual owner splits in a subcollection of **exact rank \(k=(1/8+o(1))n/\log n\)**, one from each pair. This strengthens the common-\(t\) conclusion without asserting that the same member of each pair works for every prime. The conductors need not be small.

## 6. Pointwise fixed-sign transfer rank

The fixed-sign transfer field lower bound of Section 4 can also be made pointwise (with an absolute constant loss). Retain every second prime from the ordered near-upper-index pool, so successive thresholds differ by at least four. For a retained prime \(q\), with threshold \(u=n-q+1\),
\[
 F_{u-1}=(q+1)(q+2)F_{u-3}\equiv2F_{u-3}\pmod q .
\]
If \(q\nmid c\), the two products cannot both be congruent to \(-c\bmod q\). Choose the earlier index \(u-1\) or \(u-3\) whose product is not congruent to \(-c\). The corresponding field \(\mathbb Q(\sqrt{F(F+c)})\) has valuation parity zero at \(q\), and the field at threshold \(u\) has parity one. Subtract the two parity vectors. At every retained earlier threshold their coordinates coincide, because its prime has entered both intervals exactly once. The differences are therefore triangular independent vectors. This proves rank \(\gg n/\log n\) for a **single fixed signed shift \(c\)** at every sufficiently large upper endpoint, with interval lengths in \([n/8-3,n/4+1]\). In fact this argument holds simultaneously for all nonzero integers \(|c|<3n/4\). It relies only on the ordinary congruence of two neighboring transfer products, not on a hypothesis about an owner.
