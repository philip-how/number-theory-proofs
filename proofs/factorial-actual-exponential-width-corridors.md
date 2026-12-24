# Exponential-width corridors for true superpolynomial shifted-factorial owners

AI-assisted partial result, 24 December 2026. The determinant, root/pole argument, exact finite criterion and general-height asymptotic optimization were independently audited in a separate mathematical reasoning pass. This is internal AI-assisted checking, not human peer review or a Lean formalization. This is a deterministic restriction on actual exterior divisors, even isolated ones. It excludes most rows from any one stated wide prime corridor; it does not cover all possible owner heights or all prime centers simultaneously.

## Finite theorem

Fix an integer \(c\ne0\). Let \(A,L,P,H,r\) be integers, \(A\ge2\), \(L\ge1\), \(r\ge1\), \(P>\max(A+L,|c|)\), \(0\le H\le P\), and suppose \(M=A!>3|c|\). Set
\[
 T=A+L,\qquad \Delta=r\log P-L\log T-\log2.
\]
Consider the actual row/owner pairs \((n,p)\) with
\[
 A\le n\le T,\quad P\le p\le P+H,\quad p\text{ prime},\quad
 p^r\mid n!+c.
\]
Assume \(\Delta>0\). If \(\Delta>\log M\), there are no pairs. Otherwise suppose an integer \(I\ge r\) satisfies
\[
 (I+1)\Delta>
   r\log M+I(I+1)\log(H+1)+\log((2I+2)!).
\tag{1}
\]
Then the number of distinct rows admitting at least one such owner is at most
\[
 \boxed{\quad 4I+1+
 \frac{2I\log(H+1)+(r+1)\log2}{\log(A+1)}.\quad}
\tag{2}
\]
The conclusion is uniform, even when the prime interval is selected after examining all actual ownership data. The proof also works with arbitrary positive integer divisors \(p\) coprime to \(c\), not necessarily prime.

### Authentic congruence and distinct owner coordinates

Choose one owner for each hit row. Our hypotheses guarantee \(p\nmid c\); for the arbitrary integer divisor extension assume \(\gcd(p,c)=1\). Write
\[
 x=p-P\in[0,H]\cap\mathbb Z,\qquad
 q=\frac{n!+c}{p^r}\in\mathbb Z_{>0}.
\]
These are actual positive cofactors, and
\[
 (P+x)^r q\equiv c\pmod M,\qquad
 1\le q\le\frac{2M T^L}{P^r}=M e^{-\Delta}.
\tag{3}
\]
In particular the case \(\Delta>\log M\) is impossible. Two distinct chosen rows cannot use the same owner: for \(n<m\), the two actual congruences and the \(p\)-unit \(c\) would give
\[
 p^r\mid \prod_{j=n+1}^{m}j-1,
\]
a positive integer strictly below \(T^L<P^r\le p^r\). Thus the coordinates \(x\) for the selected rows are distinct, without any restriction on repeated-owner graphs elsewhere.

### A forced real rational graph

Apply the elementary determinant-column idea from [Uniform prime-power rational-curve nonconcentration](factorial-prime-power-rational-curve-nonconcentration.md), now with the full factorial modulus \(M\) instead of a prime power. The evaluated integer matrix has \(2I+2\) columns
\[
 1,x,\ldots,x^I,\qquad q,xq,\ldots,x^I q.
\]
In any square minor on \(2I+2\) selected rows, replace the column \(x^i q\), for \(r\le i\le I\), with the column
\[
 x^{i-r}\bigl((P+x)^rq-c\bigr).
\]
Because the polynomial \((P+x)^r\) is monic of degree \(r\), this is a single integral triangular change of basis with determinant one. All these \(I-r+1\) columns are divisible by \(M\), so the original determinant is divisible by \(M^{I-r+1}\). On the other hand its absolute value is at most
\[
 (2I+2)!\,(H+1)^{I(I+1)}(M e^{-\Delta})^{I+1}.
\]
Condition (1) says that this is strictly below \(M^{I-r+1}\). Every such minor vanishes (if fewer rows, rank is already smaller). Thus there exist real polynomials \(a(x),b(x)\), of degrees at most \(I\), not both zero, such that every selected row satisfies
\[
                         a(x)q+b(x)=0.
\tag{4}
\]
This low-degree relation is forced by the actual congruences: it is not an auxiliary hypothesis on the owners' cofactors. We do not need coefficient height bounds here.

If \(a=0\), distinct \(x\) give at most \(I\) selected rows; if \(b=0\), positivity of \(q\) gives the same bound. Otherwise discard every selected coordinate \(x\) with distance strictly below one from any complex root of \(a\) or \(b\). Each root removes at most two integers in the real interval \([0,H]\), so at most \(4I\) rows are discarded. At remaining rows \(q=-b(x)/a(x)>0\); for two remaining coordinates \(x,x'\), each root \(z\) of either polynomial satisfies
\[
 |x-z|\le |x'-z|+H\le(H+1)|x'-z|,
]
because \(|x'-z|\ge1\), and similarly interchanging the two. Factoring both polynomials over \(\mathbb C\) and canceling their leading coefficients therefore yields
\[
                      q(x)/q(x')\le(H+1)^{2I}.
\tag{5}
\]
This ratio bound is independent of the height of the rational graph.

If there are \(s\ge1\) remaining rows, the earliest and latest, \(n<m\) unless \(s=1\), satisfy \(m-n\ge s-1\). For any such pair, by \(M>3|c|\) and \(P+H\le2P\),
\[
 \frac{q_m}{q_n}=\frac{m!+c}{n!+c}\left(\frac{p_n}{p_m}\right)^r
 \ge 2^{-(r+1)}(A+1)^{m-n}.
\tag{6}
\]
The same inequality with \(m=n\) is harmless when \(s=1\). Combining (5),(6) and restoring the discarded coordinates proves (2); if no rows remain, (2) is immediate.

## Exponential-width superpolynomial corridors

Fix \(r\ge1\), \(1/2<\beta<1\), \(\lambda>0\), \(0<\rho<r\lambda\). As \(A\to\infty\), let \(L=\lfloor\rho A^\beta\rfloor\) and take *arbitrary* prime interval centers satisfying
\[
 \log P=(\lambda+o(1))A^\beta\log A,qquad
 \log(H+1)=(\kappa+o(1))A^{2\beta-1}\log A,
\tag{7}
\]
with fixed \(\kappa\ge0\). Write \(D=r\lambda-\rho>0\). Then \(\Delta=(D+o(1))A^\beta\log A>0\), and the other size/coprimality conditions hold for all large \(A\). For any fixed \(s>0\) satisfying
\[
                        sD>r+s^2\kappa,
\tag{8}
\]
take \(I=\lceil s A^{1-\beta}\rceil\). All terms in condition (1) have leading scale \(A\log A\), except the determinant factorial term \(O(I\log I)=o(A\log A)\). Their leading coefficients are respectively \(sD,r,s^2\kappa\), so (8) verifies (1) strictly. The actual hit count \(K_A\) satisfies by (2)
\[
                     \limsup_{A\to\infty}\frac{K_A}{A^\beta}\le 2s\kappa.
\]
For \(0<\kappa<D^2/(4r)\), take the infimum over all strict choices in (8) to obtain
\[
 \boxed{\qquad
 \limsup_{A\to\infty}\frac{K_A}{A^\beta}
 \le D-\sqrt{D^2-4r\kappa}.
 \qquad}
\tag{9}
\]
At \(\kappa=0\), take any \(s>r/D\) to obtain \(K_A=o(A^\beta)=o(L)\). Thus **all but \(o(L)\) rows in each actual row window of length \(\rho A^\beta\) have no exterior depth-\(r\) owner in a prime interval of absolute width**
\[
              H\le\exp(o(A^{2\beta-1}\log A))
\]
**at any center of height \(\exp((\lambda+o(1))A^\beta\log A)\).** The case of a bounded or polynomial width is included, but the genuinely exponential widths are much larger than polynomial-width corridors controlled by prime counts alone. This is an absolute additive width, not a multiplicative relative window in prime height.

For an explicit positive-clear-proportion window with nonzero leading exponential width, choose \(\rho=r\lambda/3\) and \(\kappa<r\lambda^2/12\). Now \(D=2r\lambda/3\), \(D^2-4r\kappa>\rho^2\), and the bound (9) is strictly less than \(\rho\). Consequently a positive fraction of the actual rows in that window have no such owner throughout the interval in (7). At square depth \(r=2\) the sufficient constant is \(\kappa<\lambda^2/6\) at row length \((2\lambda/3)A^\beta\).

For comparison the [previous arbitrary-height geometric corridor bound](factorial-exterior-cover-variation.md) uses the supply of primes in short intervals, together with repeated-owner incidence estimates; its high-owner improvement with pair separation gives clear rows in polynomial-width corridors. The present proof neither requires many contacts to the same owner nor estimates prime density: it forces a low-degree rational graph from the congruence modulo \(A!\) and combines that graph with the exponential growth of distinct true factorial values. It is unconditional and already applies at depth one. Many centers or widely scattered owner heights could still support a complete bad-row cover; hence no unrestricted singleton exclusion or fixed-shift squarefree infinitude follows.

## General super-square-root logarithmic heights and uniformly higher centers

The same estimates only need a *lower* bound on the interval center. In the finite theorem, its actual \(\Delta\) is increasing in \(P\), while the bound (2) and determinant criterion's right-hand side are independent of \(P\). Thus all the following statements are uniform over every center at least the specified threshold, with no upper bound: if actual \(\Delta>\log M\) the corridor is empty by (3); otherwise any lower positive \(\Delta\) verifying (1) also verifies it for the actual center.

In particular all power-height conclusions (7)–(9) require only \(\log P\ge(\lambda+o(1))A^\beta\log A\), using this deterministic lower-threshold expression to form \(D\). They admit the following convenient general scale version, for any function \(\Psi=\Psi(A)>0\) with
\[
 \sqrt A\log A=o(\Psi),\qquad \Psi=o(A\log A).
\]
Fix \(r\ge1\), \(0<\rho<r\), \(\kappa\ge0\), take
\[
 \log P\ge\Psi,\qquad
 L=(\rho+o(1))\frac{\Psi}{\log A},\qquad
 \log(H+1)=(\kappa+o(1))\frac{\Psi^2}{A\log A}.
\]
All centers, including adaptive ones, are allowed. Set \(D_0=r-\rho\). The lower threshold for \(\Delta\) is \((D_0+o(1))\Psi\), since \(L=o(A)\); also \(H\le P\) eventually as \(\Psi=o(A\log A)\). If \(sD_0>r+s^2\kappa\) for a fixed \(s>0\), choose \(I=\lceil s A\log A/\Psi\rceil\). The three leading coefficients in the determinant criterion (1) on the scale \(A\log A\) are again \(sD_0,r,s^2\kappa\), and \(\log((2I+2)!)=o(A\log A)\). Moreover \(I=o(\Psi/\log A)\) by the lower growth assumption on \(\Psi\), so (2) gives a hit-count coefficient at most \(2s\kappa\) after division by \(\Psi/\log A\). Consequently, for \(0\le\kappa<D_0^2/(4r)\),
\[
 \limsup\frac{K_A}{\Psi/\log A}\le
 D_0-\sqrt{D_0^2-4r\kappa},
\]
where for \(\kappa=0\) take any \(s>r/D_0\). This recovers the earlier power-height formulation by setting \(\Psi=\lambda A^\beta\log A\) and rescaling the two constants.

In particular \(\rho=r/3\) and \(\kappa<r/12\) ensure a positive clear fraction at every such center. Hence if every row in this window has a chosen owner of depth \(r\) and height at least \(\exp(\Psi)\), their prime-coordinate span must exceed any fixed width \(H=\lfloor\exp(\kappa\Psi^2/(A\log A))\rfloor\) with \(0<\kappa<r/12\), for all sufficiently large \(A\): otherwise the interval with lower endpoint the minimum chosen owner contradicts the uniform clear-fraction conclusion. This is only a high-owner cover restriction, not a prohibition of widely scattered or lower-height singleton owners.