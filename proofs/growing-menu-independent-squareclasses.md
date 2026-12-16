# Independent squareclasses in a growing menu of fixed power shifts

*An AI-assisted consequence of the independently verified effective rational abc theorem. The integer shifts in a row are \(b,b^2,\ldots\); each shift is fixed across its own sequence. This does not give a squarefree term in any of those sequences.*

Fix coprime integers \(a,b\ge2\), and put \(A_{n,j}=a^n+b^j\). There is a set \(G\) of integers of natural density one such that
\[
 \bigl\{[A_{n,j}]\in\mathbb Q^\times/\mathbb Q^{\times2}:
       n\in G,\ 1\le j\le n^{1/3}/(\log n)^2\bigr\}
\]
is linearly independent over \(\mathbb F_2\). Its elements up to index \(X\) number \(\gg X^{4/3}/(\log X)^2\).

In fact for every \(0<\epsilon<1\) there are constants \(c,\lambda>0\) and a set of indices of lower natural density at least \(1-\epsilon\) on which the larger menu \(1\le j\le c n^{1/3}\) already has this independence. On this set each term has a corresponding new prime of valuation one above \(\lambda n^2\). Thus one can obtain \(\gg_\epsilon X^{4/3}\) independent squareclasses. Here “new” means the prime divides no earlier-index term in the growing menu, nor another term at its own index.


There is a separate pair-density result with a much wider menu. Among all pairs \(n\le X,\ j\le n/(\log n)^6\), a proportion \(1-o(1)\) can be selected with mutually independent squareclasses and new valuation-one primes above \(n^3/(\log n)^7\). In a sufficiently thin **linear** cone \(j\le c n\), any prescribed lower fraction \(1-\epsilon\) of pairs can likewise be selected with mutually independent squareclasses and new primes above \(\lambda n^3\). In particular this gives \(\gg X^2\) independent classes, of full quadratic order. These results select cells, not all shifts in each good row.

## 1. The distinguished layer in each cell

Work with \(X\le n\le2X\) and \(1\le j\le J=o(X)\). Let \(q=\gcd(n,j)\) and use the factor
\[
 B_{n,j}=\Phi_{2q}(u,v),\qquad u=a^{n/q},\quad v=b^{j/q}.
\]
This divides \(u^q+v^q=A_{n,j}\). Uniformly in the rectangle, \(u/v\ge\exp(c_{a,b}X/J)\), and the cyclotomic product gives
\[
             \log B_{n,j}=\frac{\varphi(2q)}q\,n\log a+O_{a,b}(1).
\]
For a prime \(p>2J\) dividing \(B_{n,j}\), the ratio \(u/v\bmod p\) has exact order \(2q\). Indeed \(p\nmid ab(2q)\) and the factorization of \(Z^{2q}-1\bmod p\) is separable; membership in the \(2q\)-th cyclotomic factor forces that order.

The [checked effective rational abc theorem](https://github.com/openai/math/blob/0a7d702ba75d/lean/ComparatorChallenges/EffectiveABC.lean), with [independent verification](https://math.mit.edu/~drew/abc/), bounds repeated log mass in each entire \(A_{n,j}\) by \(O_{a,b}(X/L_3(X))\), uniformly throughout these rectangles. Indeed \(a^n,b^j\) are coprime, have fixed prime support, and the larger has log asymptotic to \(n\log a\). The repeated-mass assertion follows by \(v\le2(v-1)\) for \(v\ge2\), and the threshold is calculated in [the effective-abc note](effective-abc-high-square-witnesses.md).

Finally \(q\mid n\), so \(\varphi(2q)/q\ge\varphi(n)/n\). The mean of \(n/\varphi(n)\) is bounded: expand \(\prod_{\ell\mid n}(1+1/(\ell-1))\) as a divisor sum and use convergence of \(\prod_\ell(1+1/(\ell(\ell-1)))\). Thus on all but \(o(X)\) rows, every layer has log mass \(\gg X/\sqrt{L_3(X)}\).

## 2. A prime cannot occupy too many primitive layers

For \(p\nmid ab\), let \(t_p=|\langle a,b\rangle\bmod p|\). Consider the lattice
\[
       \Lambda_p=\{(x,y)\in\mathbb Z^2:a^{2x}b^{-2y}=1\bmod p\}.
\]
Its index is \(t_p/\gcd(t_p,2)\), the order of the square subgroup of \(\langle a,b\rangle\). Whenever \(p>2J\) divides \(B_{n,j}\), the vector \((n,j)\) is a **primitive point of this lattice** on its positive ray: on the primitive integer direction \((n/q,j/q)\) the ratio has order \(2q\), so the smallest positive lattice multiplier is \(q\). Consequently distinct cells in which \(p\) divides the distinguished layer have distinct rays.

Sort those cells by angle around the origin. Triangles with apex at the origin and each consecutive pair of vectors have disjoint interiors and lie inside the rectangle \([0,2X]\times[0,J]\). Each has area at least \(t_p/4\) by the lattice determinant. Thus the number of hits is at most \(1+8XJ/t_p\). This counts distinct prime copies in the distinguished layer; repeated copies were already bounded in §1.

The rank-two marker bound is \(\sum_{p:t_p\le T}\log p\ll_{a,b}T^{3/2}\). Indeed the box of \((a^i b^j)\) for \(0\le i,j\le\lceil\sqrt T\rceil\) gives more than \(T\) residues in a group of order at most \(T\). A collision shows \(p\) divides the nonzero numerator of \(a^h b^k-1\) for a nonzero pair \((h,k)=O(\sqrt T)\); use multiplicative independence and multiply the \(O(T)\) possible numerators of log height \(O_{a,b}(\sqrt T)\). Summation by parts gives
\[
 \sum_{t_p\le T}\frac{\log p}{t_p}\ll\sqrt T,\qquad
 \sum_{p\le Y}\frac{\log p}{t_p}\ll Y^{1/3}.
\]
For the second bound split at \(t_p=Y^{2/3}\) and use Chebyshev above it.

Hence the total log mass in all distinguished layers due to small sizes \(p\le Y\) or small subgroup orders \(t_p\le T\), counting distinct primes only per cell, is
\[
 O_{a,b}\bigl(XJ^2+Y+XJY^{1/3}+T^{3/2}+XJ\sqrt T\bigr).
 \tag{1}
\]
The first term pays for the primes \(p\le 2J\) in all cells, using Chebyshev trivially.

## 3. Two choices of parameters

For the density-one claim use \(J\asymp X^{1/3}/(\log X)^2\), taken large enough to include the menu at all indices of the dyadic block, and
\[
          Y=4 X^2/\log X,\qquad T=3 X^{4/3}/\log X .
\]
The total in (1) is \(O(X^2/\log X)\). By Markov, except on \(o(X)\) rows, the sum of these losses across **all** cells of that row is at most \(X/\sqrt{\log X}\). In each cell it is then negligible relative to the layer mass of §1, as is the valuation-two-and-higher loss. Thus almost all rows put \((1-o(1))\log B_{n,j}\) of every distinguished layer on valuation-one primes \(p>Y\) with \(t_p>T\). The errors are common to the menu.

For the larger menu take \(J=\lfloor c(2X)^{1/3}\rfloor\), \(T=16\cdot 2^{1/3}cX^{4/3}\), and \(Y=4\lambda X^2\). By the bounded mean in §1, outside a fraction at most \(\epsilon/3\) of rows, \(n/\varphi(n)\le K_\epsilon\). The layer log mass is then bounded below by a fixed positive multiple of \(X\). The right hand side of (1) divided by \(X^2\) is
\[
 O_{a,b}(\lambda+c\lambda^{1/3}+c^{3/2})+o(1).
\]
Choose \(c,\lambda\) small enough, in terms of \(a,b,\epsilon\), to bound the exception from Markov by another fraction \(\epsilon/3\) while retaining a fixed fraction of every layer's log mass. The repeated-prime loss from §1 is uniformly negligible. Dyadic summation in both cases gives the asserted sets of indices; the constants in \(Y\) ensure the stated prime cutoff in terms of \(n\).

## 4. No earlier hit and independence

If one of the selected primes for \((n,j)\) divides any \(A_{m,j'}\) in an earlier row or in a different cell in the same row, \((m,j')\) is also a point of \(\Lambda_p\). Thus \(t_p/2\) is a lower bound for the magnitude of any nonzero determinant of these two vectors. But \(m\le n\le2X\), \(j,j'\le J\), so \(|nj'-mj|\le2XJ\), while in both parameter choices \(t_p>T>4XJ\) for large \(X\). The determinant must vanish. The points then lie on the same integer direction. Say \((m,j')=q'(n/q,j/q)\). The exact order \(2q\) of \(u/v\) forces \(q'\) to be an odd positive multiple of \(q\) if \(A_{m,j'}=0\bmod p\), so \(m\le n\) gives \(q'=q\) and the same cell. Therefore the chosen prime is new, and has valuation one in the whole \(A_{n,j}\).

In any finite proposed squareclass relation choose a term with maximal \(n\). Its new prime occurs exactly once in the product and does not divide any other term of that relation. The product is not a square. Counting the terms on the good rows now gives the announced dimensions.


## 5. Pair density in nearly linear and linear menus

If we only request nearly all **cells**, the aggregate error in (1) is compared with \(X^2J\), rather than \(X^2\) as in the simultaneous-row proof. This distinction permits a much wider menu. Count pairs in a dyadic interval throughout; the good subset is defined by the stated index-local cutoffs, so it is the same subset when intervals are combined.

For \(j\le n/(\log n)^6\), take \(J=O(X/(\log X)^6)\) large enough to cover the menu throughout the interval. Choose
\[
 Y=8X^3/(\log X)^7,\qquad T=4X^2/(\log X)^5 .
\]
In (1) each term is \(O(X^2J/\log X)\) or smaller, taking \(J\) of order \(X/(\log X)^6\). Thus all but \(o(XJ)\) cells lose at most \(X/\sqrt{\log X}\) to the two restrictions. Exclude the \(o(X)\) atypical indices from §1, losing only \(o(XJ)\) more cells. The repeated-prime cost is then negligible relative to every remaining layer. This proves the claimed prime cutoff, and also subgroup order \(t_p>n^2/(\log n)^5\). Against any earlier menu cell, \(|nj'-mj|=O(n^2/(\log n)^6)\) (the menu is eventually increasing), so the same lattice and exact-order argument gives a new prime.

For \(j\le cn\), use \(J=\lfloor2cX\rfloor\), \(T=32cX^2\), and \(Y=8\lambda X^3\). For \(c>0\) sufficiently small in terms of \(a,b\), \(u/v\ge\exp((\log a-c\log b)/c)>1\) uniformly. This ensures a uniform \(O_{a,b,c}(1)\) error in the cyclotomic log formula, and \(a^n\) dominates \(b^j\) exponentially for a uniform ABC bound. The right side of (1) is
\[
 O_{a,b}\bigl((c^2+c^{3/2}+\lambda+c\lambda^{1/3})X^3\bigr).
\]
First choose a fixed \(K\) so large that the indices with \(n/\varphi(n)>K\) account for at most an \(\epsilon/3\) fraction of cells, by the bounded mean and \(J\asymp cX\). At every other index each layer has log mass \(\gg_{a,b} X/K\). Then choose \(c\) small and \(\lambda/c\) small. The displayed error divided by \(cX^3\) can be made arbitrarily small, so Markov gives a loss of at most another \(\epsilon/3\) fraction while preserving a fixed positive share of every remaining layer's log mass. Repeated valuations cost only \(O_{a,b}(X/L_3(X))\) per term. This gives selected primes \(p>\lambda n^3\) and \(t_p>8cn^2\). Every earlier cone cell has \(m\le n\) and \(j'\le cm\), so \(|nj'-mj|\le cn^2<t_p/2\). The proof of §4 applies to the entire earlier menu, not merely to the selected good cells. Dyadic summation counts the selected pairs and proves the full quadratic conclusion.

There is an identical minus-sign version for the eventually positive terms \(a^n-b^j\) in these menus. Use \(\Phi_q(u,v)\) in place of \(\Phi_{2q}(u,v)\), with the same lower bound \(\varphi(q)/q\ge\varphi(n)/n\), and the lattice \(a^x b^{-y}=1\bmod p\). Exact order \(q\) now prevents any earlier positive proportional cell. Independence is asserted separately for each sign, not for their union.

This is an independence theorem, not a sieve for isolated square divisors: even a term with many new valuation-one primes could have another prime whose square divides it.
