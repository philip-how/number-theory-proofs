# Squarefree shift menus: triple contacts without resonant-gap losses

*AI-assisted proof note. All contacts below involve actual factorials. A triple exclusion does not rule out isolated prime-square divisors; in particular it does not settle the fixed-translate part of Erdős #1102.*

For a set \(E\) of positive squarefree integers, call it a divisibility antichain if neither of two distinct members divides the other. In particular the squarefree members of \([A,2A)\) form such an antichain, as does any set of distinct primes.

## 1. Fixed menus: a sharp span cutoff

Fix a finite \(E\) of positive squarefree integers, and an integer \(e\ge2\). For all sufficiently large primes \(p\), there are no three distinct physical rows \(0\le n_1<n_2<n_3<p\) with
\[
 p^e\mid n_i!+c_i,\qquad c_i\in E,
\]
and with total span \(H=n_3-n_1\) satisfying, for any fixed \(\varepsilon>0\),
\[
 H\le \sqrt{\frac{8e\log p}{L}}
 \left(1+\frac{\log L-\log(32e)+3-\varepsilon}{2L}\right),
 \qquad L=\log\log p. \tag{1}
\]
For a divisibility antichain the same theorem holds at every depth \(e\ge1\). In particular \(E=\{2,3\}\) admits coefficient \(4\) (with any fixed strict slack) in \(\sqrt{\log p/\log\log p}\) units at square depth, across both shifts pooled together, at every row location. The lower-order correction in (1) is the same as in the [signed-unit result](factorial-triple-contact-clusters.md), but the present menu need not consist of unit ratios.

Here and below the root comparison and valuation charging refine the [adaptive arbitrary-menu proof](factorial-adaptive-moving-shift-menus.md). The new input is that squarefreeness of the labels forces every common factor to be monic, and that a divisibility antichain removes common factors altogether.

### Transfer polynomials

Write \(a=n_2-n_1,\ b=n_3-n_2,\ w=n_2\) and
\[
 P_a(T)=\prod_{i=0}^{a-1}(T-i),\qquad
 Q_b(T)=\prod_{j=1}^{b}(T+j).
\]
The two contact equations are \(P_a(w)=c_2/c_1\) and \(Q_b(w)=c_3/c_2\) modulo \(p^e\). Clearing the reduced denominators gives primitive integer polynomials \(F,G\). Throughout, \(p>\max E\), so these denominators are units. The same transfers hold if all factorials in a window belong to \(tE\) modulo \(p^e\) for any unit \(t\) constant on that window.

Let \(D\) be the primitive common divisor of \(F,G\) of positive leading coefficient (take \(D=1\) if coprime). By Gauss's lemma its leading coefficient divides both reduced denominators. No prime can divide both: a prime in the first denominator must divide \(c_1\) and not \(c_2\), whereas a prime in the second denominator must divide \(c_2\) and not \(c_3\), since all the labels are squarefree. Thus \(D\) is monic.

In particular a common complex root \(z\) would be integral over \(\mathbb Z\), and the rational values \(P_a(z),Q_b(z)\) would be integers. Hence
\[
 c_1\mid c_2\mid c_3. \tag{2}
\]
For a divisibility antichain this forces all three labels equal. A monic polynomial \(\prod_{i=1}^m(T-u_i)-1\) with distinct integer \(u_i\) is irreducible: if it had a monic integer factor \(A\) of positive degree at most \(m/2\), each \(A(u_i)\) would be \(1\) or \(-1\). Thus \(A^2-1\) has all \(m\) roots, forcing equality with the product in the degree-equality case and impossibility in the smaller-degree case. The equality would give \(AB=A^2-2\), which is impossible for nonconstant \(A\). Therefore \(P_a-1,Q_b-1\) are irreducible, and they cannot coincide: unequal degrees or the opposite root-center sums distinguish them when the degree is at least two; for degree one their roots are \(1,0\). This proves coprimality for **all** gaps in antichains, not just sufficiently long ones.

### Common factors for arbitrary squarefree menus

Any two simultaneous complex roots \(z,z'\) give equal magnitudes of products on each block of centers. The difference
\[
 |z-u|^2-|z'-u|^2
 =|z|^2-|z'|^2-2u(\operatorname{Re}z-\operatorname{Re}z')
\]
is affine in the real center \(u\). Unless identically zero, equality of the product magnitudes requires its zero to lie in the convex hull of the first block and also in the disjoint convex hull of the second block (a singleton block requires zero at that center). This is impossible. Thus common roots have the same real part and modulus, and are either a single real root or a conjugate nonreal pair. Moreover a repeated common root would be a root of both derivatives, whose real-rooted sets lie in the respective disjoint interiors of the two blocks, by Rolle's theorem. Consequently \(D\) is either 1, a monic linear polynomial, or a monic irreducible imaginary quadratic.

For \(C=\max E\), any common root forces both \(a,b\ll 1+\log(2C)/\log\log(3C)\): distances to the ordered integer centers, sorted by size, have \(j\)-th distance at least \((j-1)/2\) for \(j\ge2\). The smallest distance is at least \(1/2\) (a nonzero integer distance for a rational integral root, or the imaginary part of a root of a monic integral quadratic, whose nonzero discriminant is a negative integer). Multiplying, \((a-1)!/2^a\le C\) and similarly for \(b\). For fixed \(E\) there are therefore only finitely many noncoprime gap and ratio patterns.

Fix one of these patterns. Outside the finitely many primes dividing the nonzero resultant of the complementary polynomials \(F/D,G/D\), a triple requires \(p^e\mid D(w)\). If one quotient is a constant, primitivity makes it a unit and the same conclusion follows directly. For a linear \(D\) this is impossible for large \(p\) at \(0\le w<p\), unless \(D(w)=0\). Then \(w\) and all three indices are fixed, and actual \(n_1!+c_1>0\) excludes sufficiently large \(p\). For a monic imaginary quadratic \(D(T)=T^2+B T+A\), its value is positive and \(<2p^2\) throughout \(0\le w<p\) for large \(p\). If divisible by \(p^2\), it equals \(p^2\), giving
\[
 (2w+B-2p)(2w+B+2p)=\Delta=B^2-4A\ne0.
\]
The second factor grows without bound with \(p\), impossible for fixed \(\Delta\). This eliminates all exceptional gap patterns at square or higher depth on actual factorial rows for sufficiently large \(p\).

### The sharp leading height

For the remaining coprime patterns of fixed menu, put \(B(a,b)=\prod_{i=0}^{a-1}\prod_{j=1}^b(i+j)\). There is a constant depending only on the menu such that
\[
 \log|\operatorname{Res}(F,G)|\le \log B(a,b)+O_E(a+b).
 \tag{3}
\]
To see this, at least one gap grows with the span. On that longer side, for large degree every root is real and within \(1/2\) of its distinct corresponding factorial center: the absolute products at separating half-integers tend uniformly to infinity, so subtracting the bounded ratio preserves alternating signs on those intervals. For example if \(a\) is large, a root \(w_i\) belongs to \((i-1/2,i+1/2)\). All factors of \(Q_b(w_i)\) are positive and their product is at least \(1/2\); hence \(|Q_b(w_i)-c_3/c_2|\le(1+2C)Q_b(w_i)\). The upper product is \(\prod_{j=1}^b(i+j+1/2)\); the total logarithmic correction from these halves is at most \(\frac12\sum_{i,j}1/(i+j)\le(a+b)/2\). Include the two reduced denominator powers (each at most \(C\)); evaluation on the other longer side gives the identical estimate using absolute values. The finitely many smaller gaps are absorbed by the constant.

As proved in the [sharp signed span note](factorial-triple-contact-clusters.md), at fixed \(H=a+b\), \(B(a,b)\) is largest at the balanced split, with
\[
 \log B(\lfloor H/2\rfloor,\lceil H/2\rceil)
 =\frac{H^2}{4}(\log H+\log 2-3/2)+O(H\log H).
\]
The integral resultant identity charges \(e\log p\) for a single triple. Inserting the boundary in (1) in the balanced main term gives \(e\log p[1-\varepsilon/L+O((\log L)^2/L^2)]\). The errors in (3) and in the balanced estimate are \(o(\log p/L)\). The balanced product increases with \(H\); the finitely many small spans with nonzero resultants are also excluded for large \(p\). Together with the elimination of exceptional gaps this proves (1).

## 2. Growing menus: weighted triple counts

Let \(X\to\infty\), \(1\le C=\max E\le X^\kappa\) for fixed \(0<\kappa<1\), with \(E\) again a positive squarefree menu, allowed to vary with \(X\). At primes \(p\ge P_0>X\) use disjoint physical row intervals \(I\subset[X,2X]\cap[0,p-1]\) at each prime, each with a constant unit target \(t_{p,I}\) modulo \(p^{d_{p,I}}\). Count hits \(n!\in t_{p,I}E\bmod p^{d_{p,I}}\). Let \(M\) be the number of prime–interval pairs, \(N=\sum |I|\), \(d_0=\min d_{p,I}\), and
\[
 J=\big|\{(c_2/c_1,c_3/c_2):c_i\in E\}\big|.
\]
For every integer \(H\ge1\), if \(d_0\ge2\) (or \(d_0\ge1\) for an antichain), their unweighted hit count is
\[
 O_\kappa\left(M+\frac{N}{H}+T_H\right),
 \qquad T_H=\frac{J(H^4\log(2H)+H^3\log(2C))}{d_0\log P_0}.
 \tag{4}
\]
If every interval has length at most \(H\), the count of **all triples** is \(O_\kappa(T_H)\); hence the total hit count is also
\[
 O_\kappa(M+M^{2/3}T_H^{1/3}). \tag{5}
\]
In particular there is no additive exceptional-pair term from the arbitrary-menu square-depth estimate, and no short-gap rank loss even at ordinary depth in antichains.

To verify the uniform exception removal, the degree bound above is uniform in \(C\). A linear common root is an integer of size \(O(C+1+\log(2C)/\log\log(3C))=o(X)\), so \(D(w)\ne0\) and \(|D(w)|<p^2\). For an imaginary quadratic, both degrees are at least two; the imaginary part is at most \(\sqrt C\) and the roots have size \(O(\sqrt C+1+\log(2C)/\log\log(3C))\), because one factor on either block has modulus at most \(C^{1/a}\le\sqrt C\). In particular \(|\Delta|\le4C\), and \(D(w)=(1+o(1))w^2<2p^2\) uniformly at these physical rows. The difference-of-squares identity above excludes \(D(w)=p^2\) since its second factor is \(\gg X\) while \(4C=o(X)\). Thus always \(v_p(D(w))\le1\). A square-depth triple therefore charges at least \(d_{p,I}-1\ge d_{p,I}/2\) to the resultant of the quotient polynomials. In an antichain the full depth is charged at every depth.

For completeness, the roots of \(F\) lie within \(C^{1/a}\) of their block, those of \(G\) within \(C^{1/b}\), and the leading coefficients are at most \(C\). The same root and coefficient upper bounds hold for their quotients by the monic \(D\). The log of their nonzero resultant is bounded by
\[
 O\big(ab\log(2H)+(a+b)\log(2C)\big)
\]
for \(a+b\le H\), since pairwise distances are at most \(H+C^{1/a}+C^{1/b}\). This works even with small gaps. For fixed gaps, ratio pair, and prime, distinct physical starts give distinct residues of \(w\) modulo \(p\); each start charges its own depth (or half depth) to the resultant valuation. Indeed replace the first \(r\) coefficient rows of the Sylvester map by evaluation at the \(r\) starts. The Vandermonde minor is a unit and leaves an invertible row transformation over \(\mathbb Z_p\). Each such row is divisible by the required power of \(p\), as both quotients vanish to that precision. If a quotient is constant, it is primitive and a unit, so a triple with positive residual depth cannot occur. Sum over all gap pairs with \(a+b\le H\) and the \(J\) ratios: the total log-height charge is \(O(J(H^4\log(2H)+H^3\log(2C)))\). Labels are unique at a hit within a prime–interval pair because \(p>C\), so no physical-row multiplicity is missed. Divide by \(d_0\log P_0/2\) to bound the triple count. Partition each interval into consecutive blocks of at most \(H\) rows, set aside its first two hits, and charge the rest to the previous two hits in the same block. This gives (4). When the original interval length is at most \(H\), its \(m\) hits contribute \(\binom m3\) triples; Hölder gives (5).

## 3. Adaptively selected bands, including first powers

Suppose \(J\le X^\eta\) for fixed \(0\le\eta<1\), and the rows \(X\le n\le2X\) are divided into packets of length \(H\) with \(\log H\asymp\log X\). In each packet, after seeing the data if desired, choose at most \(k=k(X)=o(\log X)\) prime intervals of length \(H\) above \(X\). Deduplicate primes in overlapping bands; use one constant unit target per candidate prime separately in that row packet. Restrict to physical \(n<p\) as before. Choose
\[
 H=o\!\left(X^{(1-\eta)/4}\sqrt{\log X/k}\right)
 \tag{6}
\]
(for \(k\ge1\)). The union of all hit rows is \(o(X)\), at square depth for arbitrary squarefree menus and **even at first-power depth** for antichains. The uniform [prime interval upper sieve](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf) bounds \(M\ll Xk/\log X=o(X)\). Here \(T_H\ll_\kappa X^\eta H^4\); (6) makes \(M^2T_H=o(X^3)\), so apply (5). For the actual shifted factorials simply take \(t=-1\). For example a menu of all squarefree shifts in \([A,2A)\) with \(A\le X^\delta\), fixed \(\delta<1/3\), has \(J=O(X^{3\delta})\) and permits the ordinary-depth conclusion with any fixed packet exponent less than \((1-3\delta)/4\). Smaller sparse antichains may have much larger shift magnitudes as long as \(C\le X^\kappa\) and the ratio-pair budget is as stated.

## 4. Antichains with exponentially large labels

For antichains alone the upper size restriction \(C\le X^\kappa\) in (4) and (5) can be dropped altogether. Count hit rows per prime and interval, not coincident labels; choose one consistent matching label per row if more than one is congruent to the target. Any label in a hit is automatically a \(p\)-unit, since the physical \(n!\) and the target are units. Thus leading coefficients of the charged transfer polynomials are units at each charged prime, even when \(C\ge p\). The no-common-factor proof and the root-height and valuation charge are unchanged, with absolute constants and the \(\log(2C)\) term retained.

For example if \(\log(2C)\le X^\gamma\), \(J\le X^\eta\) with \(\gamma,\eta\ge0\) and \(\gamma+\eta<1\), take packets of length \(H=\lfloor X^h\rfloor\), where
\[
 0<h<\min((1-\eta)/4,\ (1-\eta-\gamma)/3).
\]
With \(k=o(\log X)\) as above, the same density-one ordinary-divisor avoidance holds: \(T_H\ll X^\eta(H^4+H^3X^\gamma/\log X)\), and \(M^2T_H=o(X^3)\) by the two strict inequalities. In particular the genuine test shifts in a sparse squarefree antichain can be stretched-exponentially large, while the candidate prime bands can remain just above the factorial index.

These are bounds on actual selected prime bands and pooled triple contacts, including moving menus. They do not control the unrestricted supply of isolated squares for any one fixed translate.
