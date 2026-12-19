# Sparse factorial equations with moving shifts in every fixed degree

*AI-assisted proof note, unconditional.* Fix \(P\in\mathbb Z[T]\) of degree at least two and \(A>0\). For every \(\epsilon>0\), only \(O_{P,A,\epsilon}(X^\epsilon)\) rows \(X\le n\le2X\) admit
\[
 P(Z)-V=U n!,\qquad Z,V\in\mathbb Z,\quad |V|\le X^A,\quad
 U\ne0\text{ rational of height at most }X^A.
\]
The height of a rational number means the maximum of the absolute reduced numerator and positive denominator. The polynomial is fixed, while the shift and multiplier may vary independently at each row. The result is a sparsity theorem for polynomial–factorial equations; it does not assert squarefree infinitude for a fixed positive shift.

## 1. Reduction by geometric decomposition

If \(P(T)-v\) is geometrically imprimitive, the [normalized Lüroth argument](factorial-sextic-cofactor-owners.md#1-geometrically-imprimitive-case) writes \(P=g\circ h\) with rational polynomials of strictly lower degrees. In particular the rationality does not require an arithmetic factorization hypothesis: normalize \(h\) monic with constant term zero and recover its coefficients from the top coefficients of \(P\); recover \(g\) by leading-term elimination. Take a fixed positive integer \(L\) with \(Z_1=Lh(Z)\) integral for all integral \(Z\), and a fixed positive integer \(M\) with \(g_1(T)=M g(T/L)\) integral. Then \(g_1(Z_1)-MV=MU n!\) has a fixed lower-degree polynomial and polynomial-height data. Induction bounds the rows, irrespective of the number of preimages under \(h\). Thus we need only handle geometric primitivity.

## 2. The primitive cases are exhausted by the available bounds

Degrees two through six are covered directly: complete the square in degree two and use the [moving-square count](factorial-moving-multiplier-near-squares.md); the other four cases are the [cubic](factorial-cubic-cofactor-field-sieve.md), [quartic](factorial-moving-quartic-shifts.md), [quintic](factorial-moving-quintic-shifts.md) and [sextic](factorial-moving-sextic-shifts.md) moving-shift theorems. In degree two, clear the denominators of the moved multiplier, reverse the sign of the scaling if necessary before completing the square, and note that a negative coefficient of \(n!\) cannot yield a square for large \(n\). If the residual vanishes, a prime between \(n/2\) and \(n\) avoiding the polynomial-height multiplier gives valuation one, also impossible.

For a fixed polynomial of degree \(d\ge7\), the generic arithmetic group contains the full normalizer of the infinity \(d\)-cycle. Indeed, after fixed monic normalization the roots have distinct leading labels \(\zeta_d^i s\) in \(\mathbb Q(\zeta_d)((1/s))\), \(s^d=v\). The local Galois action on these labels is the full holomorph \(C_d\rtimes(\mathbb Z/d)^\times\). Geometric primitivity implies arithmetic primitivity, so [Jones's full-cycle classification](https://arxiv.org/abs/1209.5169) applies. The options are precisely the following for our purposes:
* **Contains \(A_d\).** The geometric group, a transitive normal subgroup, is \(A_d\) or \(S_d\). Use the [large-monodromy moving-shift theorem](factorial-large-monodromy-moving-shifts.md), which does not require the actual specialization to have large group.
* **Affine prime degree.** The geometric group is affine and the [prime-affine moving-shift theorem](factorial-moving-septic-and-affine-shifts.md#1-geometric-affine-monodromy-in-prime-degree) applies.
* **Projective.** The Singer normalizer bound \(\varphi(d)\le am\) for \(d=(q^a-1)/(q-1)\), \(q=r^m\), and the exact finite check in the [odd-degree cofactor proof](factorial-odd-degree-cofactor-owners.md#2-generic-primitive-groups) leave only degrees nine and ten in the present range. The extra semilinear regular-cycle case is itself degree nine. These two cases are now covered by the [degree-nine](factorial-moving-degree-nine-shifts.md) and [degree-ten](factorial-moving-degree-ten-shifts.md) theorems, including their residual affine quotient cases.
* **Exceptional simple prime-degree actions.** The three small simple exceptions in Jones's list are even in their prime-degree actions and cannot contain the odd multiplier in the full infinity normalizer.

This exhausts the primitive cases, and induction proves the assertion. The bound concerns the number of rows, not necessarily the number of coefficient tuples at a row.
