# Nearby reflected high-power divisors of shifted factorials

Fix an odd prime $p$ and the reflection $n'=p-1-n$. Say that $n$ starts a reflected pair at depth $e\ge2$ if both $n!+c$ and $n'!+d$ are divisible by $p^e$, with nonzero integer shifts and $p>|cd|+1$. Then necessarily $c,d\in\{1,-1\}$ with $cd=(-1)^{n+1}$.

Two distinct reflected pairs cannot have starting rows at distance at most $e$. If $e$ is odd, distance $e+1$ is also impossible. Here the two orientations of the same reflected pair are not considered distinct. In particular distinct reflected cube pairs cannot start within four rows of one another. These restrictions concern actual divisibility at intermediate primes, but require both reflected hits; they do not exclude isolated prime powers.

## The finite-difference obstruction

Wilson reflection gives the exact identity
$$
 (p-1)!=(-1)^n n!\,n'!\prod_{j=1}^n(1-p/j).
$$
Reduction modulo $p$ gives $cd=(-1)^{n+1}$ because of the size restriction. Reduction modulo $p^e$ then shows that $\prod_{j\le n}(1-p/j)\equiv-(p-1)!\bmod p^e$ at every start. For two starts $n,n+h$, with $n+h\le p-1$, divide these congruences to obtain
$$
 P_h(n-p)\equiv P_h(n)\pmod{p^e},\qquad
 P_h(z)=\prod_{j=1}^h(z+j). \tag{1}
$$
For $h=1$ the difference is $-p$, impossible. For $h\ge2$, put $u_j=(n+j)/p\in(0,1)$. Then $\prod u_j+\prod(1-u_j)<1$, by bounding each product by its first factor. Thus $|P_h(n-p)-P_h(n)|<p^h$. For $h\le e$ the difference in (1) must vanish exactly. It cannot vanish for odd $h$ because the two products have opposite signs. For even $h$, one product increases and the other decreases with $n$, so equality occurs only at $n=(p-h-1)/2$, in which case the two starts are reflections of each other.

For even $h\ge4$ this argument reaches $h=e+1$. Put $t=n-(p-h-1)/2$ and $A_j=(p-h-1)/2+j$. Write $F(t)=\prod_j(A_j+t)$. Now (1) is $F(t)\equiv F(-t)\bmod p^e$. If $t=0$ the two rows are reflections. Otherwise $2t$ is a unit modulo $p$ and the positive integer
$$
 G(t)=\frac{F(t)-F(-t)}{2t}
$$
must be divisible by $p^e$. The $A_j$ have arithmetic mean $p/2$, so Maclaurin's inequality for elementary symmetric sums gives
$$
 G(t)\le \frac{(p/2+|t|)^h-(p/2-|t|)^h}{2|t|}<p^{h-1}.
$$
For the last inequality, the middle expression is an increasing polynomial in $t^2$ for even $h\ge4$, and its value at $|t|=p/2$ is $p^{h-1}$. Since $|t|<p/2$, this is a contradiction whenever $e\ge h-1$.

## A derivative constraint for reflected cubes

For $e\ge3$, divide the difference in (1) by $p$ and center at $z=n-p/2$. Expanding symmetrically shows
$$
 \frac{P_h(z+p/2)-P_h(z-p/2)}p\equiv P'_h(z)\pmod{p^2}.
$$
All the discarded terms contain $p^2$, since the Taylor coefficients have denominators that are powers of two after centering. Thus $P'_h(n-p/2)\equiv0\bmod p^2$. For any fixed gap $h$ this congruence excludes two distinct reflected pairs with $|n-p/2|\le c_h p^{2/(h-1)}$, for sufficiently small $c_h>0$: the cleared integer $2^{h-1}P'_h(n-p/2)$ has absolute value less than $p^2$ and would have to vanish. The only half-integral root is the center $-(h+1)/2$ for even $h$. Indeed away from a pole a root of $P'_h$ makes the sum of the reciprocals of $z+j$ zero. For a strict half-integer $z$ the positive and negative magnitudes on the two sides are consecutive half-integers starting at $1/2$, so their reciprocal sums agree only when there are equally many. The center again corresponds to the same reflected pair. For even $h>2$ one may first factor out this center (a $p$-unit away from reflection), giving the wider window $c_h p^{2/(h-2)}$ by the same size argument.

For three starting rows $n,n+h,n+h+l$, these derivative constraints give a common root of $P'_h(z)$ and $P'_l(z+h)$ modulo $p^2$. The case $h=1$ or $l=1$ is already excluded. These polynomials are coprime over $\mathbb C$: their derivative roots are real and lie between consecutive roots of their respective linear factors, in disjoint intervals. Their resultant is nonzero and has logarithmic size $O(hl\log(h+l+2))$ by the Sylvester determinant. Distinct starting values modulo $p$ each contribute at least two to its $p$-adic valuation: evaluating the image of the Sylvester map at the common roots gives independent coordinates by Vandermonde, all divisible by $p^2$. This gives a prime-averaged restriction on short clusters of reflected cube hits, not on singleton hits.

## Averaged exclusion for reflected square pairs

For signs $\pm1$ and depth two, it is possible to control reflected pairs across all primes in a wider band than the generic bound for isolated prime divides. For every fixed real $\lambda\ge1$, a density-one set of $n$ has no reflected square pair at any $p>n$ with
$$
 |p-\lambda n|\le w(n),\qquad w(n)=o(n^{1/3}\log n).
$$
For Lebesgue-almost every fixed real $\lambda\ge1$, the same assertion holds with $w(n)=n^{1/2}/[(\log n)^{1/4}(\log\log n)^{1+\epsilon}]$, for every $\epsilon>0$. These statements require a square hit at both $n$ and $p-1-n$; they do not exclude a singleton.

Write $H_n=\sum_{j=1}^n1/j\bmod p$ and $W_p=((p-1)!+1)/p\bmod p$. The Wilson reflection identity in the first section, expanded modulo $p^2$, implies $H_n=W_p$ at a reflected square pair, because the signs force $n!(p-1-n)!\equiv(-1)^{n+1}\bmod p^2$. If two starts are $n,n+h$ for the same prime, both inequalities $n,n+h<p$ hold and
$$
 P_h(n)\equiv\epsilon_0\bmod p,\qquad P'_h(n)\equiv0\bmod p,\qquad
 \epsilon_0\in\{-1,1\}.
$$
The first congruence follows from the two tame signs, and the second from $P'_h(n)/P_h(n)=H_{n+h}-H_n=0\bmod p$.

For $h\ge5$ the polynomial $P_h-\epsilon_0$ is squarefree. All critical points of $P_h$ are real, exactly one between each pair of its consecutive integer roots. At the midpoint of such a gap, with $j$ roots to one side, its absolute value is
$$
 \prod_{i=0}^{j-1}(i+1/2)\prod_{i=0}^{h-j-1}(i+1/2).
$$
The minimum over $j$ is at the most balanced split: replacing a larger count by one less and the smaller count by one more can only decrease the product. This minimum is greater than one at $h=5$ and increases thereafter. The absolute extremum in the gap is at least the midpoint value; in particular no critical point has value $1$ or $-1$.

It follows that $R_{h,\epsilon_0}=\operatorname{Res}(P_h-\epsilon_0,P'_h)$ is a nonzero integer. Its logarithmic absolute value is $O(h^2\log(2h))$: a root of $P_h-\epsilon_0$ lies within distance one of some negative integer root of $P_h$, hence at distance at most $h+1$ from all the other roots, and the bound follows by evaluating the derivative at all $h$ roots. For a fixed $p$, every distinct starting value modulo $p$ satisfying both congruences contributes at least one to $v_p(R_{h,\epsilon_0})$. One way to see this is to take the determinant of multiplication by $P'_h$ modulo the monic polynomial $P_h-\epsilon_0$. Evaluating the cokernel at distinct common roots modulo $p$ gives a quotient with one copy of $\mathbb F_p$ per root. Summing over gaps $5\le h\le D$, signs, and primes $p>X$, the total number of such short-gap pairs is therefore
$$
 O\left(\frac{D^3\log(2D)}{\log X}\right).
$$

For $X\le n\le2X$, take $w\ge1$ to bound the width of the band on that interval. Each prime is eligible on a row interval of length $O_\lambda(w+1)$. Split its increasing list of starts by their list positions modulo five. Every consecutive gap in a sublist is at least five, so one need not assume that the exceptional small-gap polynomials are squarefree. The first hit in each sublist and the gaps exceeding $D$ give $O_\lambda(1+w/D)$ hits per prime. The others contribute to the preceding short-gap bound. With $D\asymp(wX/\log X)^{1/4}$, the total number of incidences $(n,p)$ is
$$
 O_\lambda\left(\frac{X}{\log X}
       +\left(\frac{wX}{\log X}\right)^{3/4}\right).
$$
This is $o(X)$ at the stated fixed-slope widths, uniformly on dyadic intervals.

For the metric assertion, the same argument on the entire length-$X$ interval gives $O_C(X^{3/2}/(\log X)^{3/4})$ incidences in $n<p\le (2C+1)X$, for fixed $C$. An incidence lies in the band for a set of slopes $\lambda\in[1,C]$ of measure at most $2w/X$. The integral in $\lambda$ of the fraction of exceptional rows is therefore $O_C(w X^{-1/2}/(\log X)^{3/4})$. Take $w=X^{1/2}/[(\log X)^{1/4}(\log\log X)^{1+\epsilon}]$ and sum over dyadic $X$. Tonelli's theorem gives the assertion for almost every slope, first on each compact interval and then for all $\lambda\ge1$. Taking a countable set of positive $\epsilon$ tending to zero gives the stated simultaneous form.

## Pointwise spacing, with one exceptional gap

For every sufficiently large prime $p$, any interval of row length $c\sqrt{\log p/\log\log p}$, for a sufficiently small absolute $c>0$, contains at most two starts of reflected square pairs. If it contains two, their gap is four.

For $h\ge5$ within that length the nonzero resultant above has absolute value less than $p$ and cannot be divisible by $p$. For $h\le4$, the same argument uses fixed nonzero resultants, except when $h=4$ and $\epsilon_0=-1$: direct inspection gives simple roots for the other polynomials, whereas
$$
 P_4(z)+1=(z^2+5z+5)^2.
$$
Thus the two starts can occur at gap four only when $n^2+5n+5\equiv0\bmod p$. In particular $5$ must be a square modulo $p$. Three starts in the short interval would give a gap other than four. No assertion is made that the exceptional gap is realized for infinitely many primes.

## A bound for single hits with a prescribed reflected phase

Fix a real slope $\lambda\ge1$. For each prime $p$ in the ambient range, assign any list of at most $K$ elements of $\mathbb F_p$, the same list for every row at that prime. Count square hits at $n$ for which the reflected factorial satisfies
$$
 q_p((p-1-n)!)\ \text{belongs to the assigned list}.
$$
The previous incidence bound extends to
$$
 O_\lambda\left(\frac{KX}{\log X}
      +\left(\frac{K w X}{\log X}\right)^{3/4}\right)
$$
on $X\le n\le2X$, with $1\le w\le X$ and, for example, $1\le K\le\log X$. Thus even actual singleton square hits are excluded on density-one rows in the prescribed band and phases when $K=o(\log X)$ and $K w=o(X^{1/3}\log X)$. The special phase zero gives the reflected-pair result, because ordinary Wilson reflection already gives $(p-1-n)!\equiv\pm1\pmod p$ at any signed square hit.

In fact the Fermat quotient of the exact Wilson reflection identity gives
$$
 q_p(n!)+q_p((p-1-n)!)=W_p-H_n.
$$
Hence two square hits at the same prime with the same reflected phase still satisfy $H_n=H_{n+h}$ and the tame product condition. Subdivide each prime's list by its reflected phase and then into five sublists as before. This costs only a factor $K$ in first hits and long gaps, not in the bound on short gaps: a given starting row and gap at a prime lies in at most one phase sublist. Optimizing at $D\asymp(K w X/\log X)^{1/4}$ gives the claim. It does not exclude singleton hits with unrestricted reflected phase.

The same conclusion extends to any fixed finite menu $0<|c|\le B$ of shifts, even with $c$ chosen separately at every row. In that case use the list on the **compensated phase** $q_p((p-1-n)!)+q_p(c)$, which equals $W_p-H_n$ at a square hit. For a short repeat at compensated phase equality the polynomial becomes $c_0P_h-c_1$ for the two shifts $c_0,c_1$. Its derivative is $c_0P_h'$. Once the smallest midpoint magnitude from the earlier argument exceeds $B$, the two polynomials are coprime. This holds for every $h\ge L_B$, with $L_B=O(1+\log(2B)/\log\log(3B))$ by Stirling. Split into $L_B$ sublists instead of five. The resultant has logarithmic size $O(h^2\log(2+h+B))$ and at most $O(B^2)$ shift pairs occur. At an authentic hit $p\nmid c_0$, allowing the first polynomial to be made monic over $\mathbb Z_p$ in the valuation argument.

In particular for a fixed number $K$ of phases per prime, if $B\le X^\tau$, $w\le X^\beta$ and $3\beta+2\tau<1$ for fixed $\beta,\tau\ge0$, this gives $o(X)$ incidences uniformly over the growing menu. To see this, choose $D=X^d$ with $\beta<d<(1-2\tau)/3$. The short gaps cost $O(B^2D^3)$, while first hits and long gaps cost $O_{K,\lambda}(L_B(X/\log X)(1+w/D))$. Both are $o(X)$. No assumption is made on the distribution of the phases of unrestricted singleton hits.

## Fixed-gap coincidences away from any prescribed prime band

Let $c,d$ be fixed signed nonzero squarefree integers, $h\ge1$ fixed, and $e\ge2$. On density-one integer rows $n$ there is no prime $p$ with
$$
 p^e\mid n!+c,\qquad p^e\mid(n+h)!+d
$$
in each of the following cases:

- $e=2$ and $h\le4$, except $h=4$ with $d=-c$;
- $e\ge3$ and $h\le e+2$.

One may impose any fixed finite menu of the covered conditions simultaneously. More generally the same conclusion holds whenever, for each irreducible factor $g$ of $F=cP_h-d$ of multiplicity $m_g$,
$$
 \left\lceil e/m_g\right\rceil\ge\max(2,\deg g-2).
$$
This uses the fixed-polynomial large-prime tails, including the unconditional quartic tail in [Proposition 1.4 and the proof of Corollary 1.3 of *Squarefree values of quartics and power-free values of polynomials*](https://github.com/openai/math/tree/main/preprints/Squarefree-values-of-quartics-and-power-free-values-of-polynomials-September-24-2026).

Indeed, for sufficiently large $n$ any witness to the first congruence has $p>n$: for the finitely many primes dividing $c$ its valuation is eventually exactly one, while the other primes at most $n$ do not divide $n!+c$. If $n<p\le n+h$, the second congruence would force $p\mid d$, also impossible for large $n$. Subtraction or direct substitution now gives $p^e\mid cP_h(n)-d$. Factor this polynomial over the rationals, clearing contents and choosing primitive irreducible factors. Outside the fixed set of primes dividing the contents or pairwise resultants, each such witness belongs to just one factor $g$, with
$$
 p^{\lceil e/m_g\rceil}\mid g(n).
$$
For $X<n\le2X$ all these primes exceed $X$. The cited factorwise tail estimate gives $o(X)$ inputs for each fixed irreducible factor of degree at most $k+2$ and required power $k\ge2$; its large-prime inputs, unlike the final positive-density conclusion for squarefree values, do not require local admissibility. The degree-$4$ case at $k=2$ is precisely the new quartic input. A finite union and dyadic summation give the assertion.

Every critical point of $P_h$ is simple, by strict interlacing of its derivative and its $h$ consecutive simple real roots. Hence the multiplicities in $cP_h-d$ are at most two. If $h\le e+2$ and $e\ge3$, the displayed factor criterion follows: a simple factor has degree at most $h$, and a double factor has degree at most $h/2$. At depth two and $h\le4$ it remains to check separability. The exceptional critical value at $h=2$ is $-1/4$, which is not a quotient of signed squarefree integers. At $h=3$ the two critical values of $x^3-x$ after centering are irrational. At $h=4$ use $P_4(n)=(n^2+5n+5)^2-1$; its critical values are $-1$ and $9/16$, and only $-1$ can be a quotient of signed squarefree integers. This accounts for the stated exception.

The factor test can cover longer gaps in specific cases. For instance at $h=6$ put $Q=(2n+7)^2$. Then $64P_6=(Q-1)(Q-9)(Q-25)$, and subtracting $64\cdot5$ gives a factor $Q-5$ and a quadratic cofactor in $Q$. The factors in $n$ have degree at most four and are simple: the cofactor is $Q^2-30Q+101$, with distinct nonzero roots, neither equal to $5$. Thus no same-prime squares in $n!+1$ and $(n+6)!+5$ on density-one rows. These results remove shared witnesses at short fixed gaps; they do not remove isolated square factors.
