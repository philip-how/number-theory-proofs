# Actual cubic cofactor: growing homogeneous-profile exclusion and joint reciprocal-word injectivity

AI-assisted unconditional partial theorem. This uses the fixed cubic field of the [relative genus calculation](dyadic-plus3-relative-genus-exact-halving-rank.md), and is different from the two-coordinate [quadratic norm cofactor](dyadic-plus-three-joint-norm-cofactor-digits.md). It supplies a precise algebraic coefficient obstruction, including growing relation degree and coefficient height, at every actual repeated prime in a broad height range, plus an all-height three-coordinate digit injection. No generic owner exclusion or fixed-shift squarefree-infinitude theorem is claimed.

## 1. Actual coefficient vectors

Let \(n=3k+r\), \(r\in\{0,1,2\}\), \(X=2^{k+r}\), \(B=3\cdot2^{2r}\), \(\beta^3=B\) with \(\beta>0\), \(E=\mathbb Q(\beta)\). Let \(p>3\) be any actual prime with \(p^2\mid 2^n+3\). The norm of \(\alpha=X+\beta\) is \(2^{2r}(2^n+3)\). At \(p\) only the selected degree-one prime \(P\) of \(E\), characterized by \(\beta\equiv-X\bmod P\), can divide \(\alpha\), by the simple-root local factorization. Its valuation on \(\alpha\) is at least two.

The three fixed fields \(E\) have class number one, by the explicit Minkowski argument in the linked genus note. Thus choose \(\rho\) with \((\rho)=P^2\), and change its sign if needed to get norm \(p^2\). Multiplying by powers of a fixed positive norm-one unit of \(E\) balances its magnitudes at all embeddings to \(\asymp p^{2/3}\): arrange its real value in absolute magnitude between \(p^{2/3}\) and a fixed unit ratio times that value, and use the norm for the complex-conjugate magnitudes. The constants are uniform in \(r,p,n\) because there are only three fixed fields. This choice is an actual generator of the oriented ideal, not an arbitrary element of the norm equation.

Put \(\rho^\#=p^2/\rho\in\mathcal O_E\). Its ideal has zero valuation at \(P\) and valuation exactly two at every other prime over \(p\), since \(p\) is unramified in \(E\). Its embeddings have magnitudes \(\asymp p^{4/3}\) and its norm is \(p^4\). A common fixed denominator \(L=4\) satisfies \(L\mathcal O_E\subset\mathbb Z[\beta]\) in all three fields. Write
\[
 L\rho^\#=C_0+C_1\beta+C_2\beta^2,\quad
 L\alpha/\rho=U_0+U_1\beta+U_2\beta^2
 \qquad(C_i,U_i\in\mathbb Z).
\]
The integrality of the second element follows from \(P^2\mid(\alpha)\). Fixed-field interpolation gives \(|C_i|\ll p^{4/3}\). With \(\mathbf C=(C_0,C_1,C_2)\), \(\mathbf U=(U_0,U_1,U_2)\), and the integer matrix \(S\) of multiplication by \(\beta\) in this ordered power basis, one has the exact relation
\[
 \mathbf U=\frac{X\mathbf C+S\mathbf C}{p^2},\qquad
             S\mathbf C=(B C_2,C_0,C_1).                  \tag{1}
\]
In particular these are coordinates of the genuine cubic cofactor, not a model or modified trace.

Modulo \(p\) the separable cubic algebra is the direct product of its selected degree-one component and the remaining factors of total degree two. The element \(L\rho^\#\) is supported on just the selected component with nonzero value there. Writing \(t=-X\bmod p\), \(t^3=B\), that one-dimensional ideal in the polynomial algebra is spanned by \(\beta^2+t\beta+t^2\) (it annihilates the other roots and has value \(3t^2\ne0\) at the selected one). Thus
\[
                   (C_0,C_1,C_2)\equiv C_2(t^2,t,1)
                       \pmod p,\quad C_2\not\equiv0\pmod p.  \tag{2}
\]
In particular all three \(C_i\) are primes-to-\(p\) integers.

A quantitative nonresonance now follows: there is an absolute \(c_1>0\) such that whenever
\[
             \mathbf h\in\mathbb Z^3\setminus\{0\},
                  \quad\max_i |h_i|<c_1 p^{1/3},
\]
one has
\[
                            \mathbf h\cdot\mathbf C\not\equiv0\pmod p.
                                                               \tag{3}
\]
Indeed otherwise the nonzero element \(h_0\beta^2+h_1\beta+h_2\in\mathcal O_E\) vanishes at the selected root \(t\), so its nonzero integer norm is divisible by \(p\). Its norm absolute value is bounded by a fixed constant times \((\max |h_i|)^3\), strictly less than \(p\) for the indicated small \(c_1\), contradiction. This uses exact arithmetic of the actual selected ideal rather than a distribution hypothesis.

## 2. Growing homogeneous algebraic-profile exclusion

There is a fixed absolute constant \(C_1>1\) with the following property. Let \(D\ge1\), and let \(Q\in\mathbb Z[Z_0,Z_1,Z_2]\) be any nonzero homogeneous polynomial of degree \(D\), not necessarily fixed as the rows vary. Write \(H=\|Q\|_1\) for the sum of the absolute values of its integer coefficients. If
\[
              H<c_1 p^{1/3},\qquad
              H(C_1 p^{4/3})^D<X/2,                         \tag{4}
\]
then the genuine cofactor vector from (1) satisfies
\[
                              Q(\mathbf U)\ne0.
\]

**Proof.** If \(Q(\mathbf U)=0\), homogeneity gives \(Q(X\mathbf C+S\mathbf C)=0\). The univariate integer polynomial
\[
                        Q(Y\mathbf C+S\mathbf C)
\]
has coefficient sum at most \(H(C_1p^{4/3})^D\), by the fixed bound on the \(C_i\) and fixed multiplication matrix. A nonzero integer polynomial with coefficient sum less than \(X/2\) cannot vanish at \(X\ge2\): its dominant leading term has absolute value at least \(X^s\) for degree \(s\ge1\), and all remaining terms together have magnitude at most that coefficient sum times \(X^{s-1}\); a nonzero constant also cannot vanish. Hence this polynomial is identically zero. The vectors \(\mathbf C,S\mathbf C\) are linearly independent over \(\mathbb Q\), since a dependence would assert \(\beta\cdot (L\rho^\#)\) rationally proportional to \(L\rho^\#\), impossible for \(\beta\notin\mathbb Q\). Homogeneity of \(Q\) now shows that \(Q\) vanishes on the entire two-dimensional rational vector space spanned by them. Indeed substituting arbitrary rational combinations with nonzero coefficient of \(S\mathbf C\) gives zero by the polynomial identity, and the remaining direction follows by the leading coefficient.

Therefore the primitive integer linear form \(\ell=\sum h_i Z_i\) cutting out this space divides \(Q\) over \(\mathbb Q\), and in \(\mathbb Z[Z_0,Z_1,Z_2]\) by Gauss's lemma, with \(\mathbf h\ne0\) satisfying \(\mathbf h\cdot\mathbf C=0\). The factor coefficients are bounded particularly simply by multivariate Mahler measure: \(M(\ell)\ge\max|h_i|\) by integrating first in the variable of any one coefficient, using the linear Jensen formula. Every nonzero integer polynomial has Mahler measure at least one, by induction in the number of variables using Jensen's formula on its leading coefficient. Multiplicativity of Mahler measure thus gives
\[
                    \max_i |h_i|\le M(\ell)\le M(Q)\le \|Q\|_1=H .
\]
(The last bound follows from the triangle inequality on the unit torus.) This contradicts (3) and the first inequality of (4). ∎

Consequently, for every fixed degree and coefficient label \(Q\), all sufficiently late owners \(p\to\infty\) with \(\log p=o(n)\) have their actual cubic cofactor outside that homogeneous algebraic profile. More quantitatively a fixed \(Q\) of degree \(D\) is excluded already for \(p\le (2^n)^{1/(4D)-\epsilon}\) for any fixed \(\epsilon>0\) whenever this range is nonempty, since \(X\asymp (2^n)^{1/3}\). Growing relation degrees and heights are covered by (4). Even at \(D=1\) this is exact simultaneous exclusion of all short fixed-coefficient linear relations, not just each chosen relation separately. It does not impose an artificial homogeneous relation on the cofactor of a genuine true singleton.

## 3. Joint three-coordinate reciprocal-word injection at every height

Put \(a_i=|C_i|>0\). Consider the triples
\[
          Z_j=(\{a_0 2^j/p^2\},\{a_1 2^j/p^2\},\{a_2 2^j/p^2\}).
\]
For some fixed absolute \(C_2>1\), every joint binary word of length
\[
                         W=\left\lceil\log_2(C_2 p^{2/3})\right\rceil
                                                               \tag{5}
\]
at these starts is distinct whenever the starts are distinct modulo \(\operatorname{ord}_{p^2}2\). This is a joint three-coordinate injection; it does not assert that any individual coordinate alone has that short injection length.

Suppose the three binary word boxes at starts \(j,k\) coincide. The integer differences \(R_i\) of the least nonnegative residues satisfy \(|R_i|<p^2/2^W\) for all \(i\). Let \(s_i\in\{\pm1\}\) be the corresponding sign of \(C_i\), and set \(\xi=\sum_i s_i R_i\beta^i\in\mathcal O_E\). Its coefficients give
\[
                  \xi\equiv (2^j-2^k)L\rho^\#\pmod{p^2\mathcal O_E}.
\]
At every unselected prime over \(p\) the right-hand side has valuation at least two, so the same holds for \(\xi\). The residue-degree sum of those primes is two; thus \(p^4\mid N_E(\xi)\). On the other hand \(|N_E(\xi)|\ll(p^2/2^W)^3<p^4\) by sufficiently large choice of \(C_2\). Hence \(N_E(\xi)=0\) and \(\xi=0\); its three coordinates vanish because \(1,\beta,\beta^2\) are linearly independent. As each \(C_i\) is a \(p\)-unit, this gives \(2^j\equiv2^k\bmod p^2\), proving the claimed injection.

This transfers to the actual cofactor binary strings up to terminal rounding: (1) makes \(|U_i|\) differ from \(a_i X/p^2\) by \(O(p^{-2/3})<1\) for sufficiently large \(p\), so it is either the floor of that value or its floor plus one. With exactly \(k+r\) leading-zero-padded digits the coordinates fit because \(a_i/p^2=O(p^{-2/3})\). The rounding correction can affect only \(O(\log p)\) final digits, since any consecutive run of \(m\) ones in a reciprocal orbit with denominator \(p^2\) forces a grid fraction within \(2^{-m}\) of one, impossible for \(m>\lceil 2\log_2p\rceil\). These reciprocals never terminate because \(a_i\) are coprime to \(p\). Thus (5) gives a joint injection in the unchanged digit prefixes, with at most \(O(\log p+W)\) terminal word starts excluded. If the period or owner size makes this prefix too short, the assertion is simply vacuous.

In particular on owner regimes with \(p\to\infty,\log p=o(n)\), no fixed homogeneous algebraic profile for the actual cofactor coordinates and no repeated short joint block within one available period can occur. The proof only uses fixed-field norms and exact selected-prime arithmetic. A general squarefree cofactor need not satisfy any such forbidden algebraic profile or repetition condition; no unrestricted square-owner contradiction follows.

## 4. Exact finite true-singleton checks

The structure has been checked on four actual true-singleton rows with the following complete factorizations; trial division through the square root verifies primality of every listed factor.
\[
\begin{array}{c|l}
 n&2^n+3\\\hline
37&5^2\cdot35573\cdot154543\\
38&7^2\cdot5609753203\\
46&13^2\cdot416383101643\\
59&7^2\cdot5531\cdot93251\cdot22809539
\end{array}
\]
In each case an explicit \(\rho=(a+b\beta+d\beta^2)/4\) of norm \(p^2\) is given below, along with the exact vectors in (1). These small-height representatives can be checked directly by the cubic norm formula in the linked genus note; the selected orientation is verified by \(a-bX+dX^2\equiv0\bmod p^2\) (the simple root lifts to \(-X\bmod p^2\)).
\[
\begin{array}{c|r|r|r}
n&(a,b,d)&\mathbf C&\mathbf U\\\hline
37&(4,-4,2)&(28,16,2)&(9176,5244,656)\\
38&(4,4,-1)&(52,8,5)&(17392,2676,1672)\\
46&(-44,20,0)&(484,220,100)&(187696,85316,38780)\\
59&(4,4,0)&(4,-4,4)&(171200,-171196,171196)
\end{array}
\]
The norm of the integral cofactor numerator is exactly \(4^3\,2^{2r}T\) in every case. For example \(C_2\ne0\bmod p\) and the idempotent formula (2) can be directly checked in these four short lists. To check (5) take \(C_2=14\) as its cutoff constant (independent of the coefficient named \(C_2\) earlier), since the cubic norm of a power-basis vector with coefficients at most \(M\) is bounded by \((1+4B+B^2)M^3\le2497M^3<14^3M^3\). Enumeration of least residues throughout each full period gives respectively 20, 21, 156, 21 distinct triples of length \(W=6,6,7,6\), equal to the corresponding periods.

The last row even has \(U_1+U_2=0\), which is compatible with Section 2 because the owner is small: \(p=7\) divides the norm \(N(1+\beta)=49\), so its short direction need not meet the strict nonresonance cutoff in (3). This finite example illustrates why the prime-dependent coefficient threshold is essential and why no general singleton contradiction can be inferred from the algebraic-profile result.


## 5. Sharp actual linear-normal scale and full relation lattice

The exact homogeneous-profile obstruction of Section 2 in fact has a sharper coefficient threshold, because the row's cofactor vector uses the full actual \(p^2\) contact, not just its first reduction.

The selected simple residue root \(t=-X\bmod p\) lifts to the root \(t_2=-X\bmod p^2\), as \(p^2\mid X^3+B\). Hensel product decomposition of \((\mathbb Z/p^2)[Z]/(Z^3-B)\) identifies the selected component with \(\mathbb Z/p^2\). The element \(L\rho^\#\) in Section 1 is zero in all other local components modulo \(p^2\) (their prime-ideal valuations are two and \(p\) is unramified), and a unit in the selected one. The same idempotent computation therefore gives the stronger congruence
\[
       (C_0,C_1,C_2)\equiv C_2(t_2^2,t_2,1)\pmod {p^2},
       \qquad p\nmid C_2 .
\]
For any nonzero integer vector \(\mathbf h\) for which \(\mathbf h\cdot\mathbf C\equiv0\bmod p^2\), the nonzero element \(h_0\beta^2+h_1\beta+h_2\) lies in the selected prime ideal squared. Its nonzero integer norm is divisible by \(p^2\). Thus
\[
         \mathbf h\cdot\mathbf C\equiv0\bmod p^2
               \quad\Longrightarrow\quad
                 \max |h_i|\gg p^{2/3}.                  \tag{6}
\]
In the homogeneous obstruction proof the linear factor satisfies the exact equality \(\mathbf h\cdot\mathbf C=0\). Hence the first inequality of (4) can be improved to \(H<c_2 p^{2/3}\) for sufficiently small fixed \(c_2>0\); the other condition is unchanged. This does not improve a merely modulo-\(p\) nonresonance, but does improve the actual homogeneous-profile theorem.

The improved scale is sharp for a primitive linear relation. Write \(\mathbf h_0\) for a primitive integer vector perpendicular to both \(\mathbf C\) and \(S\mathbf C\). Let \(g_0\) be the positive gcd of the coefficients of \(L^2\rho\) in the power basis \(1,\beta,\beta^2\). These coefficients are integral by the fixed choice of \(L\). Direct multiplication gives
\[
 \mathbf C\times S\mathbf C
   =(C_1^2-C_0C_2,\ B C_2^2-C_0C_1,\ C_0^2-B C_1C_2).
\]
This is the reversed coefficient vector of the cubic adjugate
\(\operatorname{Norm}(\gamma)/\gamma\) for \(\gamma=L p^2/\rho\), hence is the reversed coefficient vector of \(L^2 p^2\rho\). Thus
\[
 \mathbf h_0=\pm\frac{\mathbf C\times S\mathbf C}{p^2 g_0},
                       \qquad \|\mathbf h_0\|\asymp p^{2/3}. \tag{7}
\]
The norm bound follows from the balanced embeddings of \(\rho\) and fixed-basis norm equivalence, and \(g_0\) is bounded independent of \(p\): if a rational prime \(\ell\nmid L\) divided every coefficient of \(L^2\rho\), then \(\ell\) would divide the ideal \((\rho)=P^2\) as a rational ideal, impossible even at \(\ell=p\) because the other primes above \(p\) do not divide \(P^2\). At primes dividing \(L\), the unit valuations of \(\rho\) bound the coefficient gcd by \(L^2\), e.g. if \(2^a\) divided the coefficients then \(\rho\in 2^{a-4}\mathcal O_E\) with \(L=4\). Since \(\mathbf h_0\cdot\mathbf U=0\), the exact linear relation of this size attains the order of the lower bound (6).

There is also a sharp two-scale description of the entire rank-two integer relation lattice
\(\Lambda=\{\mathbf h\in\mathbb Z^3:\mathbf h\cdot\mathbf U=0\}\). If a relation \(\mathbf h'\) is not proportional to \(\mathbf h_0\), then \(\mathbf h'\cdot\mathbf C\ne0\) (otherwise (1) would also force \(\mathbf h'\cdot S\mathbf C=0\)). Therefore
\[
          X\le |X\mathbf h'\cdot\mathbf C|
              =|\mathbf h'\cdot S\mathbf C|
              \ll \|\mathbf h'\|p^{4/3},
               \qquad \|\mathbf h'\|\gg X/p^{4/3}.          \tag{8}
\]
The coefficient gcd of \(\mathbf U\) is bounded absolute: \((X+\beta)/\rho\) is not divisible by a rational odd prime since the local factorization at such a prime has only the selected degree-one prime in its support and at least one other prime (at3 it is a unit). At2 its valuation on every completion is exactly that of \(\beta\), bounded by \(2r/3\) when normalized by \(v_2(2)=1\). Thus the fixed factor \(L=4\) contributes at most a bounded rational coefficient gcd. Moreover \(\|\mathbf U\|\asymp X/p^{2/3}\) by the balanced generator and \(|X+\beta_i|\asymp X\) in every embedding. The determinant of \(\Lambda\) in its real plane is the Euclidean norm of the primitive vector obtained from \(\mathbf U\), hence is \(\asymp X/p^{2/3}\). By Minkowski's successive minima theorem in dimension two, the product of the two successive Euclidean minima is comparable to this determinant. If \(p\le c_3\sqrt X\), with sufficiently small absolute \(c_3>0\), (7)–(8) show the first direction is precisely that of \(\mathbf h_0\), and
\[
                        \lambda_1\asymp p^{2/3},\qquad
                        \lambda_2\asymp X/p^{4/3}.           \tag{9}
\]
In this range the shortest primitive relation therefore encodes the reversed coefficient vector of the actual balanced generator of \(P^2\), up to a fixed rational scaling and sign.

One may check an exact bounded-index companion relation as well. With \(\mathbf g=\mathbf U\times S\mathbf U\), both \(\mathbf g\) and \(\mathbf h_0\) are in \(\Lambda\), and
\[
 \mathbf h_0\times\mathbf g
   =\pm \mathbf U\,\frac{\det(\mathbf C,S\mathbf C,S^2\mathbf C)}{p^4 g_0}
   =\pm \frac{L^3}{g_0}\mathbf U .
\]
The determinant in the middle is the multiplication determinant of \(\gamma=L p^2/\rho\) in the fixed cubic field, exactly \(L^3 p^4\). Hence these two relations span a sublattice of bounded index in \(\Lambda\), since the primitive normal to the lattice is \(\mathbf U/\gcd(\mathbf U)\) and both gcds are bounded. The large companion can thus be reduced modulo the short relation to the second scale of (9), rather than interpreted as a second independent small condition arising from squarefreeness of the norm.

These are sharp actual coefficient geometry constraints, not a generic p-square exclusion. The improved full-depth norm divisibility is attributable to the independent audit's observation.
