# A positive lower density of base-3 non-Wieferich primes

*AI-assisted proof note.* Let \(\mathcal O_3\) be the primes \(p>3\) with \(3^{p-1}\not\equiv1\bmod p^2\). Then
\[
 \liminf_{Y\to\infty}\frac{\#\{p\le Y:p\in\mathcal O_3\}}{\pi(Y)}
       \ \ge\ \frac{3-2\log3}{37}
       \ =\ 0.0216966330\ldots .
 \tag{1}
\]
The proof is unconditional. It adapts [Bachmann's determinant method](https://arxiv.org/html/2612.09531v1) with different row and column sets. This does not improve the available bound for the union of base-2 and base-3 non-Wieferich primes, or settle Erdős #1102.

## 1. The rational matrix and its two boundary corrections

Take complete triples of positive indices up to \(n\), omitting a sufficiently large **fixed** initial segment, and ignore bounded endpoint changes. Retain classes \(0,1\bmod3\) as rows and \(0,2\bmod3\) as columns. This gives a square matrix \(M\) of size \(2n/3+O(1)\).

For \(0<z<1\) define
\[
 F_{a,k}(z)=
  \sum_{\substack{z<i<z+a\\i\equiv a\ (3)}}(i-z)^{-k}
 +\sum_{\substack{z-a<i<z\\i\equiv -a\ (3)}}(z-i)^{-k},
 \qquad J_k(a)=F_{a,k}(3/4)-F_{a,k}(1/2).
\]
The parent matrix \(K\) has entries
\[
 K_{aa}=J_2(a),\qquad
 K_{ab}=-2a\,\frac{J_1(a)-J_1(b)}{a^2-b^2}\quad(a\ne b),
\]
and \(M\) is the indicated submatrix. Write
\(E_a(t)=(t+a)^{-1}-(t-a)^{-1}\) and
\(O_{a,k}(t)=(t+a)^{-k}-(-1)^k(t-a)^{-k}\), with \(O_a=O_{a,1}\).
These are the entries obtained by replacing \(O_{a,k}\) in the partial fraction expansion of \(E_aO_b\) by \(J_k(a)\).

For \(p>n\), put \(S_p=\{p/2<t<3p/4:t\equiv0\bmod3\}\), \(|S_p|=p/12+O(1)\), and let \(H_{r,k}\) sum \(j^{-k}\) in the same open interval with \(j\equiv r\bmod3\). When the endpoints and the physical terms for \(a\) are \(p\)-units, shifting \(t+a\) and \(t-a\) yields
\[
 \sum_{t\in S_p} O_{a,k}(t)
   \equiv J_k(a)+H_{a,k}-(-1)^kH_{-a,k}\pmod p.           \tag{2}
\]
At the lower endpoint write \(p=6Q+\varepsilon\), \(\varepsilon=\pm1\), center \(3Q\); at the upper write \(p=4Q+\varepsilon\), center \(3Q\). Substitution \(j=3Q+\varepsilon i\) in the boundary sums gives the two rational endpoints; if \(\varepsilon=-1\) it swaps the sides and residue signs together. The formula works also when translated intervals cross 0 or \(p\) numerically, provided their actual terms in the appropriate classes are units. One is subtracting oriented interval sums.

For distinct nonalias indices, the first-order bulk difference has only two possible values: the bulk for class zero is \(2H_{0,1}\) and for either nonzero class it is \(H_{1,1}+H_{2,1}\). Their difference is
\[
 3H_{0,1}-\sum_r H_{r,1}
 = H_{\lfloor p/4\rfloor}-H_{\lfloor p/6\rfloor}
   -H_{\lfloor3p/4\rfloor}+H_{\lfloor p/2\rfloor}
 =\tfrac32 q_p(3).
\]
Here \(H_j=\sum_{i\le j}1/i\bmod p\). Reflection gives the equality of the quarter and three-quarter sums, and mapping the odd \(i<p/3\) to \((p-i)/2\) gives \(H_{\lfloor p/6\rfloor}=H_{\lfloor p/2\rfloor}+H_{\lfloor p/3\rfloor}\). Finally the usual Lerch formula gives
\(q_p(3)=-(H_{\lfloor p/3\rfloor}+H_{\lfloor2p/3\rfloor})/3=-2H_{\lfloor p/3\rfloor}/3\).
It follows directly by taking Fermat quotients in the reduced multiplication permutation \(3i\bmod p\), then counting crossed thresholds \(p/3,2p/3\).

On the diagonal, the order-two bulk correction in (2) is \(H_{a,2}-H_{-a,2}\). This is **zero** on common row/column indices, which all have class zero. Thus on \(q_p(3)=0\) the safe nonalias part of \(M\) equals the Gram-type matrix \(\sum_{t\in S_p}E_a(t)O_b(t)\) modulo \(p\). No condition on \(q_p(2)\) is used.

## 2. Real nonsingularity

The real similarity \(D^{-1/2}KD^{1/2}\), \(D=\operatorname{diag}(a)\), is symmetric and has off-diagonal entries
\[
 -W_{ab}\frac{J_1(a)-J_1(b)}{a-b},\qquad
 W_{ab}=\frac{2\sqrt{ab}}{a+b}.
\]
The matrix \(W\) is Gram for the unit vectors \(\sqrt{2a}e^{-at}\) in \(L^2(t>0)\), so its Schur multiplication is contractive. The discrete convolution with \(1/j\), \(j\ne0\), has \(\ell^2\) norm at most \(\pi\) by its Fourier series. These facts bound the divided-difference commutators uniformly in operator norm. Replacing \(J_1,J_2\) by their class limits \(j_r,z_r\) therefore costs \(o(1)\) in operator norm as the fixed initial cutoff increases. Indeed within a class the difference at step 3 is the difference, at \(z=3/4,1/2\), of \((a+z)^{-k}+(a+3-z)^{-k}\); by differentiation its absolute value is at most \((a+1/2)^{-3}\) for \(k=1\) and \(3(a+1/2)^{-4}\) for \(k=2\). Similarly one may replace \(W_{ab}\) by \(W_{3i,3j}\) for indices in groups \(3i,3i+1,3i+2\): the Gram vectors change by \(O(1/a)\), and the norm of a cross Gram Schur multiplier is bounded by the product of the supremum norms of its two vector families.

In this limiting model put \(A=j_1-j_0\), \(B=j_2-j_0\), \(\Delta=j_1-j_2\). Direct evaluation at \(a=1,2,3\) gives \(J_1(a)=2,2/15,-28/45\); the above decrements give \(A<2.69\), \(0<B<0.821\), \(\Delta>1.34\). For the zero class \(z_0<-2\), since \(J_2(3)<-2\) and subsequent decrements are negative. In group bases, multiply the zero row block by \(-1\) and the class-one row block by \(B/A\). Its real quadratic form has zero-block coefficient \(-z_0\). The other diagonal block has symmetric part of gap at least \((B/A)\Delta(1-\pi^2/24)\): its diagonal before the factor \(B/A\) is \(\Delta\), and the symmetrized off-diagonal magnitude is at most \(\Delta/(9(i-j)^2-1)\). The mixed quadratic term is a matrix of entries in absolute value bounded by
\[
       B\big/|(3(i-j)-1)(3(i-j)-2)|.
\]
Its norm is at most \(1.36 B\), by summing the scalar kernel (terms \(i-j=0,1\) contribute 1, the remaining two tails are bounded by ordinary reciprocal-square sums). Since
\(1.36^2 A B<4(-z_0)\Delta(1-\pi^2/24)\),
the quadratic form is uniformly coercive. This proves a lower singular-value bound for the real submatrix in the limiting model. The small operator-norm error above preserves it for sufficiently large fixed initial cutoff. In particular \(M\) is nonsingular. Its entries are uniformly bounded over the reals, so \(\log|\det M|\le O(n\log n)\).

## 3. The high-prime ranks and their clearing cost

For \(p>n\), put \(r=p\bmod3\). The case \(r=-1\) reduces to the transpose of the following \(r=1\) argument: \(K^{\mathsf T}=D^{-1}KD\) and all those diagonal factors are \(p\)-units. The pole bookkeeping used below follows from the two endpoint numerators \(2i-1\) and \(4i-3\). A lower \(p\)-pole occurs for \(a>p/2\) in classes 0 and \(r\), contributing \((pJ_1,p^2J_2)=(-2,-4)\). The upper \(p\)-pole occurs for \(a>p/4\) in class \(r\), contributing \((4,16)\); the upper \(3p\)-pole occurs for \(a>3p/4\) in class 0, contributing \((4/3,16/9)\). There are no other endpoint poles for \(a<p\). Signs here are upper minus lower.

For \(p>2n\) only the upper \(p\)-pole can occur, on one side of the submatrix. Scale its rows by \(p\) if \(r=1\), or its columns if \(r=-1\). There are no aliases \(a+b=p\). A scaled row reduces to \(4(O_b(-a))_b\), at the node \(t=p-a\in S_p\); the transposed statement holds for columns. Thus on \(q_p(3)=0\) the cleared rank is at most \(p/12+O(1)\). The logarithmic clearing cost above \(2n\) is
\[
  n^2\int_2^4(1-u/4)/3\,du+o(n^2)=n^2/6+o(n^2).
\]

For \(n<p<2n\) orient aliases as \(a<p/2,\ b=p-a\), so \(p-n\le a<p/2\). Only aliases between classes 0 and \(r\) occur across the row/column sets. Again take \(r=1\).

- Low \(a\) of class zero, high \(b\) of class one: scale the row \(b\) by \(p^2\). It reduces to an isolated nonzero entry at column \(a\); all its other entries have at most a simple pole. This costs at most one rank on removing it and its column.
- Low \(a\) of class one with \(a\le p/4\), high \(b\) of class zero: scale column \(b\) by \(p^2\) and row \(b\) by \(p\). The column reduces to an isolated nonzero entry at row \(a\) (the high index has \(pJ_1=-2/3\)). After deleting this row and column, the remaining scaled row \(b\) costs at most one rank, for a total of two.
- Low \(a\) of class one with \(a>p/4\), high \(b\) of class zero: scale rows \(a,b\) and column \(b\) by \(p\), and charge one rank for this column. In the remaining unscaled columns the two rows reduce to \(4O_c(-a)\) and \(2O_c(-a)\), hence already lie in the Gram row space for the node \(t=b\in S_p\).
- Outside these aliases an upper-pole row is scaled by \(p\) and reduces to its existing Gram node. No other double pole is present. The untouched rows and columns at the end have no aliases or diagonal bulk correction, so (2) applies. The isolated rows or columns in the first two cases have no other reduced entries, and their deletion creates no Schur correction.

Consequently, with \(L=n-p/2\), \(L_0=(n-3p/4)_+\), the rank is at most \(p/12+(2L+L_0)/3+O(1)\) on \(q_p(3)=0\). The clearing cost per prime exponent is \(5L/3+(3p/4-n)_+/3+O(1)\): the \(r/0\) aliases have costs two or three, and the extra unmatched upper-pole rows count \((3p/4-n)_+/3+O(1)\). Its integral is \(17/36\) in units \(n^2\). The high-prime normalized nullity profile is therefore at least
\[
 w(u)=
 \begin{cases}
 u/2-1/3&1<u<4/3,\\
 u/4&4/3\le u<2,\\
 2/3-u/12&2\le u<8,\\
 0&\text{otherwise}.
 \end{cases}
\]
It has integral \(13/36+3/2=67/36\). Endpoint or initial deletions cost only bounded corrections per prime throughout.

## 4. Low-prime imbalance and a cheaper top strip

For \(p\le\sqrt{4n}\) sufficiently large powers of \(p\) in all rows and columns cost \(o(n^2)\) together; for instance take \(p^{2\lceil\log_p(4n)\rceil}\) in each row and column. For \(\sqrt{4n}<p\le n\) scaling all rows and columns by \(p\) suffices. Even if \(p\mid a-b,a+b\), the numerator \(-2a\) cancels one of these factors. The baseline low cost here is \(4n^2/3+o(n^2)\).

With these uniform scalers the matrix is block diagonal modulo \(p\) on the residue pairs \(\{x,-x\}\). Indeed off-block differences have a unit denominator and \(J_1\) has at most a simple pole. In any residue block the rectangular row and column counts differ by the number of indices of class 1 minus the number of class 2. The total nullity of the square matrix is at least half the sum of the absolute block imbalances. To evaluate it, put \(u=p/n\), \(1/u=j+\delta\) with \(j\) integral and \(0\le\delta<1\), \(y=x/p\in(0,1/2)\). A block contains plus positions \(ip+x\) for \(0\le i\le\lfloor j+\delta-y\rfloor\) and minus positions \(ip-x\) for \(1\le i\le\lfloor j+\delta+y\rfloor\). The possible upper-limit pairs are \((j-1,j),(j,j),(j,j+1)\). Averaging the absolute class imbalance over \(x\bmod3\) gives, in that order,
\[
 (4/3,4/3,4/3),\quad (4/3,2/3,0),\quad(0,2/3,4/3)
\]
for \(j\equiv1,2,0\bmod3\), respectively; the values are unchanged for \(p\equiv-1\bmod3\). These are immediate residue counts using the values \(0,1,-1\) at classes \(0,1,2\). Summing over \(x\) gives normalized nullity
\(u/3\), \(u(1-\delta)/3\), \(u\delta/3\) respectively, up to harmless endpoint errors on each fixed scaled interval. Integrating the profile over \(u\in(0,1)\) gives \((2-\log3)/6\). In fact the three integral summands over \(1/(j+1)<u<1/j\) are respectively
\[
 \frac{j^{-2}-(j+1)^{-2}}6,\qquad
 \frac1{6j^2(j+1)},\qquad
 \frac1{6j(j+1)^2}.
\]
In groups of three the square terms telescope to 1 before division by 6, and the remaining harmonic sum is \(1-\log3\). Taking finitely many scaled intervals and then increasing their number justifies the use of this integral with the prime number theorem.

On \(2n/3<p<n\) one can instead save more by **cheaper clearing**, and use no nullity in that strip. Except for bounded endpoints and the zero residue, each block consists of \(x,p-x\), and optionally \(p+x\) if \(x\le n-p\). Here \(0<x<p/2\). For \(p\equiv1\bmod3\) use the following sufficient scaler exponents, rows and columns in the natural order of these positions but omitting indices outside their required classes:
\[
\begin{array}{c|c|c|c}
 &x\bmod3&\text{row exponents}&\text{column exponents}\\\hline
 \text{pair}&0&(0,2)&(0)\\
 \text{pair}&1&(1,1)&(1)\\
 \text{pair}&2&()&(0,0)\\\hline
 \text{triple}&0&(0,1,1)&(1)\\
 \text{triple}&1,\ x<p/4&(1,2)&(1,0)\\
 \text{triple}&1,\ x>p/4&(1,1)&(1,1)\\
 \text{triple}&2&(2)&(0,0,1)
\end{array}
\]
To verify the table, the pole labels are the lower pole at \(a>p/2\) in classes 0 and \(r\), the upper poles at \(a>p/4,3p/4,5p/4\) in classes \(r,0,-r\), respectively. Each pole index on either side has scale at least one. Within a block a nondiagonal entry requires combined exponents at least two if either endpoint is a pole, at least one otherwise, and a pole diagonal at least two. Outside the block the denominator of a divided difference is a unit, so the individual pole scalings suffice. This checks all entries. For \(p\equiv-1\bmod3\) transpose as before at nonzero residues; the zero block may be scaled separately at bounded cost. The average saving compared with uniform scaling is one per pair and \(2/3\) per triple. There are \(3p/2-n+O(1)\) pairs and \(n-p+O(1)\) triples, so the integrated clearing saving is
\(\int_{2/3}^1(5u/6-1/3)\,du=13/108\).
The uniform-scaler nullity surrendered in that strip is only
\(\int_{2/3}^1u/3\,du=5/54\).
Thus the net low improvement over the earlier uniform calculation is \(1/36\).

## 5. Density extraction

Multiply the chosen diagonal scalers over primes; this gives an integer matrix with nonzero determinant. Its logarithmic height is bounded above by the real height plus all clearing costs. At a prime, rank deficiency of the reduced integral matrix gives at least that valuation of the determinant. The high Wieferich profile has integral \(67/36\), the baseline total clearing integral is \(71/36\), and the low row/column contribution just proved is \((2-\log3)/6+1/36\) net of its extra clearing saving. After subtracting the trivial allocation for base-3 Wieferich primes this yields
\[
 \sum_{p\in\mathcal O_3} w(p/n)\log p
   \ge \bigl(\delta+o(1)\bigr)n,\qquad
 \delta=\tfrac14-\tfrac16\log3>0.
\]
All sums over fixed scaled intervals here use the prime number theorem.

For the natural-density bound, start at \(n\sim Y/8\) and use the weighted inequality at the smaller scales obtained by dividing by 4 or 6, with weights \(3/4\) and \(1/4\) at each step. Use a fixed finite number of levels first. The corresponding weight functions satisfy
\[
    V_0(u)=w(u),\qquad
    V_{j+1}(u)=w(u)+\tfrac34 V_j(4u)+\tfrac14 V_j(6u).
\]
Every \(V_j\) is bounded by \(1/2\). For \(u<1\) this follows inductively since \(w(u)=0\) and the two coefficients add to one. For \(u\ge1\) no grandchildren can contribute, so only \(w(u)+\tfrac34w(4u)+\tfrac14w(6u)\) is needed. That expression rises to \(1/2\) on \([1,4/3]\), equals \(1/2\) on \([4/3,2]\), and never exceeds \(1/2\) after \(2\). Rounding the scale lengths changes the bound by \(o(1)\) for each fixed number of levels: away from \(u=1\) the weights are continuous piecewise linear, and at a crossing of \(u=1\) the branch of the explicit upper bound on the active side still applies.

At each level the weighted lengths shrink by \((3/4)/4+(1/4)/6=11/48\), so their total after increasing the level bound is asymptotic to \(48n/37=6Y/37\). Summing the weighted inequalities, bounding \(\log p\) by \(\log Y\), and applying the prime number theorem gives \((12/37)\delta\), exactly (1). The same weighted inequality also gives lower reciprocal-prime density at least \(\delta/(67/36)\) by integration and partial summation.

As a check on the rational clearing and high-prime rank calculations, direct exact arithmetic tested 156 medium-scale, 102 high-scale, and 40 low-scale parameter choices, subtracting the displayed first-order correction to test the ideal high-prime Gram profile. No numerical test is needed for the proof.

This density pertains only to the Fermat quotient of base 3. It does not control the exact-rank support of the remaining common Wieferich primes.
