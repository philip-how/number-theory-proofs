# Rank-prime Newton faces and cross-rank Wieferich graph restrictions

*AI-assisted unconditional partial result. This adds independent exact local constraints at the **rank prime itself**, rather than at the exterior owner prime, and a direct small-residue rank exclusion for arbitrarily high actual residual indices. It does not exclude general primitive square owners.*

Fix a dyadic color \(s\), \(C=2^{s+1}\), \(F(X)=X^{2^s}+1\). At an odd prime rank \(r\) let an actual primitive factor \(p\) have \(\operatorname{ord}_p(2)=Cr\). Put
\[
     k=(p-1)/(Cr),\qquad
     h_r=v_r(2^{r-1}-1),\qquad j_r=1+v_r(k).
\]
These are the actual local depths at the rank \(r\); \(r\) is a base-two Wieferich prime exactly when \(h_r\ge2\). If the exterior prime \(p\) is repeated, its independent native depth is \(h_p=v_p(F(2^r))\ge2\). The distinction \(h_r\ne h_p\) in general is important, and no relation between them is assumed.

## 1. Two-variable exact Newton condition at the rank prime

For a fixed nonzero integer polynomial \(P(T,X,Y)\) expand at the rank-boundary point \((0,2,1)\):
\[
               P(T,2+U,1+V)=\sum_{a,b,c} c_{abc}T^a U^b V^c .
\tag{1}
\]
For every sufficiently large actual contact \(P(r,2^r,p)=0\), define the rank-local weight
\[
                         \nu_{abc}=a+h_r b+j_r c
                     \quad(c_{abc}\ne0).
\tag{2}
\]
The minimum over nonzero coefficients must be attained at least twice. Moreover if \(\nu\) is this minimum, define the genuine rank-local units
\[
                   u_r=\frac{2^r-2}{r^{h_r}},\qquad
                   v_r=\frac{p-1}{r^{j_r}}=
                                \frac{Ck}{r^{v_r(k)}} .
\]
Then the nonzero residual polynomial in \(U,V\) forced at the minimum satisfies
\[
                    \sum_{\nu_{abc}=\nu} c_{abc} u_r^b v_r^c
                            \equiv0\pmod r .
\tag{3}
\]
It is nonzero even modulo \(r\) for all sufficiently large \(r\): all its coefficients are rank units and two tied indices with the same \(b,c\) have the same \(a\).

Indeed, for every odd prime rank \(r\), \(v_r(2^r-2)=h_r\) and \(v_r(p-1)=1+v_r(k)\) because \(r\nmid C\). The finite set of nonzero coefficients in (1) are units at every sufficiently large prime \(r\). Thus the valuation of each actual summand in (1) is **exactly** (2). Their sum vanishes by the graph relation. Unique minimum valuation is impossible, and division by \(r^\nu\) and reduction gives (3). This is independent of whether the owner \(p\) itself is Wieferich.

Consequences for any fixed graph:
- If \(P(0,2,1)\ne0\), only finitely many actual primitive rank contacts are possible.
- If \(P(T,2,1)\ne0\), let \(a_0=\operatorname{ord}_T P(T,2,1)\). Then any sufficiently large actual contact has \(h_r\le a_0\) or \(j_r\le a_0\), since otherwise the term of weight \(a_0\) at \(b=c=0\) is uniquely minimal. In particular for \(a_0=1\), a genuine rank-Wieferich parent \(r\) can have a child primitive factor on this graph only with \(r\nmid k\); rank \(r\) Wieferich and \(r\mid k\) cannot occur together.
- For every fixed graph the pair \((h_r,j_r)\) must lie on the finite union of affine lines
\[
 (b-b')h_r+(c-c')j_r=a'-a
\tag{4}
\]
from distinct support indices in (1) with \((b,c)\ne(b',c')\); one pair must give a minimum tie, not just any tie. If the support has no such pair, all sufficiently large actual ranks are excluded. This gives restrictions on the rank's native W depth and the r-adic exponent of even very large true residual indices.

For a moving polynomial with total coefficient height \(A\ge2\) and degrees \(D_T,D_X,D_Y\), the same statements hold outside primes dividing some nonzero coefficient in (1). The logarithmic 1-norm of the shifted polynomial is bounded by
\[
 O\!\left(\log A+D_X+D_Y+
            \log((D_T+1)(D_X+1)(D_Y+1))\right)
\]
because each term expands with integer coefficient mass at most \(3^{D_X}2^{D_Y}\). Multiplying this log bound by the number of coefficient locations and dividing by \(\log R\) bounds the number of possibly nonunit rank primes in a dyad. In particular moving polynomial degree and logarithmic height budgets \(R^{o(1)}\) cause at most \(R^{o(1)}\) additional bad rank primes per polynomial.

## 2. Small-residue elimination, regardless of exterior prime height

There is a quantitative direct use of the rank-boundary method even when the true index \(k\) is arbitrarily large. Fix an integer \(H\ge1\) and examine the actual graph polynomial after the formal substitution
\[
                        P(T,2+T^H U,1+C T K).
\]
It is a nonzero integer polynomial, since over \(\mathbb Q(T)\) the substitution in the last two variables is invertible. Let \(m\) be its smallest \(T\)-exponent, and \(G_H(U,K)\) the corresponding nonzero coefficient polynomial.

Suppose this leading coefficient is independent of \(U\), i.e. \(G_H(U,K)=G(K)\in\mathbb Z[K]\) nonzero. Then for **every actual prime-rank contact with \(h_r\ge H\)** we have the exact congruence
\[
                                   G(k)\equiv0\pmod r .
\tag{5}
\]
Indeed set \(U=(2^r-2)/r^H\), an integer under \(h_r\ge H\), \(K=k\), and \(T=r\). The substituted polynomial vanishes identically at these actual integer values. Divide by \(r^m\) and reduce modulo \(r\); no exceptional-coefficient deletion is needed for (5).

Fix \(0\le\alpha<1\), and let \(z\in[0,r-1]\) be the least residue of the actual \(k\) modulo \(r\). Then the rank count in \(R<r\le2R\) for contacts with \(h_r\ge H\), \(z\le R^\alpha\) and **\(G(z)\ne0\)** is \(O_G(R^\alpha+1)\), so their rank reciprocals are summable. To see this, (5) gives \(r\mid G(z)\); for each fixed such \(z\), a nonzero integer \(G(z)\) has magnitude at most a fixed power of \(R\) and therefore has only \(O_G(1)\) prime factors above \(R\). Sum the at most \(R^\alpha+1\) possible residues. There is no bound at all on the height of the actual exterior \(p\) or full \(k\).

Consequently on relative density-one prime ranks with \(h_r\ge H\), every graph owner must either have least index residue exceeding \(R^\alpha\), or that residue must be one of the finitely many exact nonnegative integer roots of \(G\). If \(G\) has no such roots, the small-residue range is entirely cleared of actual graph contacts. An example at a genuine rank-Wieferich parent (\(H=2\)) is a graph having \(P(0,2,1)=0\) and \((P_T,P_Y)(0,2,1)\ne(0,0)\): its leading coefficient is
\[
                    G(K)=P_T(0,2,1)+C P_Y(0,2,1) K.
\]
It gives an explicit simple congruence on the true residual index of any actual child, at either ordinary or Wieferich child primes. When this linear polynomial is nonzero constant, every such actual sufficiently large rank is impossible.

This argument is uniform over moving menus: if shifted degree and logarithmic coefficient heights are \(R^{o(1)}\), after the substitution with fixed \(H,C\) the same bounds hold for the leading coefficient \(G\). For \(z\le R^\alpha\), \(\log(2|G(z)|)\le R^{o(1)}\) whenever \(G(z)\ne0\); hence the number of dyadic prime divisors is at most \(R^{o(1)}\). A menu of \(R^{\gamma+o(1)}\) graphs has total \(R^{\alpha+\gamma+o(1)}\) bad ranks. Thus \(\alpha+\gamma<1\) gives power-saving direct small-residue elimination, despite potentially unbounded or exponentially large full indices. Exact integer-root residues are explicitly excepted.

## 3. Simultaneous rank and owner Newton constraints for all long arithmetic-program outputs

The rank-boundary method also combines with the [exponential-input arithmetic-program depth screen](fermat-exponential-input-depth-compatibility.md) and the [exact cyclotomic Newton weights at the owner prime](fermat-cyclotomic-newton-owner-screens.md). In the bounded-operation programs in those notes (arbitrary reuse/division/powers/radicals, inputs \(r,2^r\)), use the long-program budgets
\[
   L\le c_0\log R/\log\log R,\qquad
   B_{\rm bits}\le b_0\log R,\qquad
                  2c_0+b_0\log2<1/2 .
\tag{6}
\]
Their determinant relations have \(R^{o(1)}\) degrees and logarithmic heights, uniformly in the menu, \(R^{2c_0+b_0\log2+o(1)}\) descriptions, and \(R^{o(1)}\) irreducible factors per description. As in that theorem, to treat an actual \(k\)-output we can append the fixed operations for \(1+Crk=p\).

Outside a family of ranks of size \(R^{1/2+2c_0+b_0\log2+o(1)}\) per dyad, every valid program output equal to an actual primitive square owner lies on an irreducible factor \(P\) of its program relation that obeys the rank-boundary Newton tie (2). In addition, **every genuinely \(X\)-dependent such factor must obey the exact owner-prime Newton tie**
\[
          \min_{j:P_j\ne0}(j+h_p e_j)
                   \ \text{attained at least twice},
       \qquad e_j=\operatorname{ord}_{F}(P_j(T,X)),
\tag{7}
\]
where \(P=\sum_j P_j(T,X)Y^j\). There is no fixed bound on \(h_p\) assumed in (7). Rank-only rational branches remain possible under the long-program budget, subject to (2) and the applicable separate graph bounds.

Here are the uniform details beyond the earlier dichotomy. First discard the rank primes dividing a nonzero coefficient of the boundary expansion for any of the program factors, at cost \(R^{2c_0+b_0\log2+o(1)}\) by the estimate in §1 and the same Kronecker bounds for factor heights. Then (2) is exact for every such actual relation. Vertical factors and rank-only nonlinear factors have the previous \(R^{1/2+o(1)}\) per-program cost.

For a positive-\(X\), positive-\(Y\) irreducible factor, we may discard actual contacts with \(p\le\exp(R^{1/2})\) at polynomial-in-degrees cost \(R^{o(1)}\) per factor: coefficients of the polynomial in \(X\) after substituting \(r,p\) have log sizes at most \(D_Y R^{1/2}+R^{o(1)}\log R=o(R)\). Leading domination at \(2^r\) forces their simultaneous vanishing, and their common zero set has cardinality at most their total-degree bound squared by the same gcd and Bézout proof in the depth-compatibility note. This argument does not use the depth of the owner.

For the remaining actual \(p>\exp(R^{1/2})\), write \(P_j=F^{e_j}A_j\) for each nonzero coefficient after factoring out the exact cyclotomic multiplicity over \(\mathbb Q(T)[X]\). Monic division is integral and leaves log height \(R^{o(1)}\): each division by the fixed \(X^d+1\) increases coefficient maximum by at most \(D_X+1\), and there are at most \(D_X\) divisions. Each nonzero resultant \(\operatorname{Res}_X(F,A_j)\) is an integer polynomial of degree \(R^{o(1)}\) and its nonzero value at a rank has log size \(R^{o(1)}\) by the unit-circle root product. Discard the rank roots of all these finitely many resultants; total count per program is \(R^{o(1)}\). The actual huge prime \(p\) cannot divide any such nonzero evaluated resultant, so each \(A_j(r,2^r)\) is a \(p\)-unit and each term of \(P(r,2^r,p)\) has exact valuation \(j+h_p e_j\). Vanishing forces (7), regardless of the size of the true native depth. In particular (7) implies \(h_p\le\deg_Y P\) because tied indices differ by a nonzero multiple of \(h_p\); otherwise the exponential-dependent branch is excluded. This recovers the previous depth-compatibility consequence and strengthens it to exact simultaneous local tie conditions.

All the additional discarded rank sets have total at most \(R^{2c_0+b_0\log2+o(1)}\), inside the claimed power-saving union. Thus on a relative density-one set of prime ranks, any such low-complexity description of an actual square owner from the freely supplied \(r,2^r\) must be compatible with both the actual rank-prime Newton data and its own exterior cyclotomic Newton data. The residue sieve in §2 can be included whenever the resulting moving graph's leading coefficient there is independent of \(U\), with the additional small-residue menu criterion \(\alpha+2c_0+b_0\log2<1\).

These conditions do not prove that all true Wieferich square owners have such descriptions or tie-constrained fixed algebraic relations. The unrestricted singleton obstruction and fixed-shift squarefree infinitude remain open.
