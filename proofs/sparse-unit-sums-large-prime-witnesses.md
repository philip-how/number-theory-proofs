# Large prime factors and sparse sums of units

*Research note for [Erdős #1102](https://www.erdosproblems.com/1102), December 2026. AI-assisted derivation; no priority claim.*

Write $h(a/b)=\log\max(|a|,|b|)$ for the height of a nonzero reduced rational. An $S$-unit is a nonzero rational supported on a fixed finite set of primes $S$, with either sign.

**Theorem.** Fix an integer $b\ge2$, a nonconstant squarefree polynomial $f\in\mathbb Z[X]$ with $f(0)\ne0$, and a finite set of primes $S$ containing the primes dividing $b$. Fix $K,C$ and $\delta>0$. Let $D\ne0$ be a sum of at most $K$ rational $S$-units, each of height at most $Cn$. For all sufficiently large $n$, if a prime $p\notin S$ satisfies
$$
 p\ge e^{\delta n},\qquad p\mid f(b^n),\qquad v_p(D)\ge1,
$$
then
$$
 v_p(D)\ge v_p(f(b^n)).
$$
The threshold is uniform in the summands and $p$, with the stated data fixed. This uses the unconditional, generally ineffective, gcd theorem for $S$-units.

In particular, an exponentially large repeated prime divisor $p$ of $2^n+c$, for fixed $c\ne0$, cannot itself be expressed as a sum of a bounded number of signed powers of two with exponents $O(n)$. The same holds for signed $\{2,3\}$-smooth summands with height $O(n)$. Both statements concern sparse representations of an already large witness; they do not exclude generic square divisors.

## Proof

Use the non-$S$ gcd inequality for coprime polynomials at $S$-unit points from [Levin, *Greatest common divisors and Vojta's conjecture for blowups of algebraic tori*](https://doi.org/10.1007/s00222-018-0831-z), stated explicitly as [Levin–Wang, Theorem 1.13(1)](https://www.degruyterbrill.com/document/doi/10.1515/crelle-2019-0033/html). For any $\epsilon>0$, outside finitely many translates of proper algebraic subgroups, the non-$S$ logarithmic gcd of their values is less than $\epsilon$ times the maximum coordinate height. A common prime $p\notin S$ at positive valuation contributes at least $\log p$.

For a fixed number $k\le K$ of summands, start on the torus with coordinates $X,Y_1,\ldots,Y_k$ at the point $(b^n,y_1,\ldots,y_k)$. The two values are those of $F=f(X)$ and $G=\sum_iY_i$. Run the following descent on the ambient torus and then on translates of smaller tori. At each node, keep only points with $p\mid F,G$ at positive valuation for which the desired inequality has not yet been obtained.

Split any exceptional translate into its connected components and discard components containing no point of the form under study. On a surviving component translate by one fixed point of that form, whose coordinates are rational $S$-units. The underlying subtorus is split; a basis of its character lattice gives coordinates and inverse coordinates by Laurent monomials. In these coordinates, and after an integral change of character basis, $X=X_0z_1^d$ with $d\ge1$, unless $X$ is constant. The constant case allows at most one $n$ and is discarded. The new coordinates of the relevant points are still $S$-units of height $O(n)$, with the constant depending only on the fixed parametrization and initial height bound.

In this coordinate system, $F=f(X_0z_1^d)$ is a squarefree polynomial in $z_1$: every root is nonzero, and its derivative there is nonzero since $f$ is squarefree. Factor it over $\mathbb Q$ as $F_1F_2$, where $F_1$ is the product of the irreducible factors that divide the restricted $G$ in the Laurent ring, with the constant placed in either factor. If $G$ vanishes identically, there are no points with $D\ne0$. Otherwise $F_1,F_2$ are coprime univariate polynomials. Outside a fixed finite set of coefficient denominators and resultant primes, evaluated at an $S$-unit point they have nonnegative valuations and cannot both have positive valuation. If $p$ divides $F_1$ then
$$
 v_p(F)=v_p(F_1)\le v_p(G)
$$
because $G/F_1$ is a Laurent polynomial whose coefficients are $p$-integral and whose monomials are $p$-units. If $p$ instead divides $F_2$, the Laurent polynomials $F_2,G$ are coprime. Clearing Laurent monomials and discarding coordinate factors preserves their valuations outside $S$ and allows the cited polynomial gcd inequality to be applied. Choose $\epsilon$ small enough in terms of the node's fixed height constant that $\epsilon\max_i h(z_i)<\delta n$. Then the common prime of size at least $e^{\delta n}$ forces the point into one of finitely many proper translates. Continue the descent there, always restricting the original $F$ and $G$. For a one-dimensional node the same conclusion follows directly from a fixed Bézout identity for $F_2,G$. The depth is bounded by the initial torus dimension and each node has finitely many children. Thus all fixed exceptional primes and bounded exponents may be discarded uniformly, and only the successful valuation case remains.

## A stronger divisibility conclusion for $2^n+3$

For $b=2$ and $f(X)=X+3$, at every nonconstant node the polynomial $2^{n_0}z_1^d+3$ is irreducible by the Eisenstein criterion at 3, since the chosen point at that node has $X_0=2^{n_0}$. Thus the successful branch is full Laurent divisibility $F\mid G$, not just divisibility by a factor. There are finitely many such nodes. Clearing their quotient coefficient denominators yields a fixed integer $M\ge1$ so that, for $S=\{2,3\}$ and **integer** $D$ as above,
$$
 p\ge e^{\delta n},\quad p\mid(2^n+3),\quad p\mid D
 \quad\Longrightarrow\quad
 2^n+3\mid MD
$$
for all sufficiently large $n$. Indeed the Laurent quotient after clearing the fixed denominator evaluates in $\mathbb Z[1/6]$, and $2^n+3$ is coprime to 6. In particular, if $p^2\mid2^n+3$ and $p$ is exponentially large, neither $p$ nor $(2^n+3)/p$ has a bounded-length representation of this kind. For the latter divisor the conclusion would imply $p\mid M$.

This gives a structural exclusion for a thin class of possible witnesses, not a bound on all large repeated primes.
