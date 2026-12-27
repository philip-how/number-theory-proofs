# Spaced-jet Stepanov bound on actual primitive dyadic companion digits

*AI-assisted partial proof, 27 December 2026. Unconditional direct arithmetic at a genuine native Wieferich square owner. It does not exclude the owner of the singular row itself.* 

Let \(p\) be an odd prime, \(H\subset\mathbb F_p^\times\) a subgroup of order \(d\), \(k=(p-1)/d\), and
\[
 L(X)=\sum_{i=1}^{p-1}\frac{X^i}{i}\in\mathbb F_p[X].
\]
For every coset \(aH\), every nonzero polynomial \(G(X,T)\in\mathbb F_p[X,T]\) of \(T\)-degree \(e\ge1\) and \(X\)-degree at most \(M\), consider the points \(x\in aH\setminus\{1\}\) with \(G(x,L(x))=0\). The following estimates are uniform in the coset and the coefficients.

For fixed \(e,M\), their number is \(O_{e,M}((pd)^{1/3})\). More precisely, if \(e\) is fixed, \(p\to\infty\), \(d/\sqrt p\to\infty\) and
\[
 M=o\left(\left(\frac{p^2}{e^2d}\right)^{1/3}\right),
\]
the count is at most
\[
 \left(\frac3{2^{1/3}}+o(1)\right)e^{2/3}(pd)^{1/3}. \tag{1}
\]
Compared with the classical global finite-log zero-bound scale \(p^{2/3}\), the estimate gains a factor of order \((d/p)^{1/3}\), a genuine order saving when the residual index grows. In particular, it gives \(o(d)\) solutions if \(p=o(d^2)\) and \(e,M\) are fixed. The proof is an adaptation of the Heath-Brown / Mit'kin use of Stepanov's method for the finite logarithm (see [Kowalski, *Exponential sums over finite fields*, §6.3](https://people.math.ethz.ch/~kowalski/exponential-sums-elementary.pdf)); the added ingredient is independence of widely spaced jet blocks over the Frobenius field. No claim of literature priority is needed.

## 1. Spaced-jet independence

Let \(A,C\ge1\) be integers with \(AC\le d\). The \(kAC\) functions
\[
       X^{a+bd}L(X)^c,\qquad
       0\le a<A,\quad 0\le b<k,\quad 0\le c<C,
       \tag{2}
\]
are linearly independent over \(\mathbb F_p(X^p)\).

First, the jets through degree \(AC-1\) at 0 of the \(AC\) functions \(X^a L(X)^c\) are independent over \(\mathbb F_p\). Write \(Y=-\log(1-X)\) and \(X=1-\exp(-Y)\), truncated in degrees \(<p\), so the formal coefficients have denominators prime to \(p\). Substitution is an invertible triangular operator on jets, and \(L(X)\) is \(Y\) to this precision. The powers \((1-\exp(-Y))^a\) for \(a<A\) span the exponentials \(\exp(-jY)\), \(0\le j<A\), by a triangular constant transformation with diagonal \((-1)^a\). The resulting functions are \(Y^c\exp(-jY)\).

Their derivative matrix at 0, in derivative orders \(0\le m<AC<p\), has entries
\[
 \left.\frac{d^m}{dY^m}\big(Y^c\exp(-jY)\big)\right|_{Y=0}
 =\left.\left(\frac{d}{dZ}\right)^c Z^m\right|_{Z=-j}.
\]
All factorials below \(AC\) are units. The transposed matrix is the Hermite interpolation map for polynomials of degree \(<AC\), evaluated with derivatives through order \(C-1\) at the \(A\) distinct points \(-j\). Its kernel is zero: a polynomial in the kernel is divisible by \(\prod_{j=0}^{A-1}(Z+j)^C\) of degree \(AC\), since the factorials through \(C-1\) are units. Equivalently its confluent Vandermonde determinant is, up to sign,
\[
    \left(\prod_{c=0}^{C-1}c!\right)^A
       \prod_{0\le i<j<A}(j-i)^{C^2}\ne0 \pmod p .
\]
This proves jet independence.

By a constant invertible change of basis, choose \(AC\) linear combinations having consecutive exact \(X\)-adic valuations \(0,\dots,AC-1\). Multiply by \(X^{bd}\) for \(0\le b<k\). The valuations \(bd+j\) with \(0\le j<AC\le d\) are all different and lie in \([0,kd-1]=[0,p-2]\). Any nonzero coefficient from \(\mathbb F_p(X^p)\) has valuation a multiple of \(p\). Therefore in a purported nontrivial linear relation the smallest term valuation can occur only once, a contradiction. This proves (2), including \(A=1\) or \(C=1\).

## 2. Auxiliary polynomial and derivative constraints

Let \(E,J\ge1\) be integers with \(J<p\). Take a four-index auxiliary polynomial
\[
 \Psi(X)=P(X,X^d,X^p,L(X)),\quad
 P(X,Y,Z,T)=\sum_{\substack{0\le a<A,\ 0\le b<k\\0\le u<E,\ 0\le c<C}}
       \lambda_{abuc} X^aY^b Z^uT^c .
\]
The number of coefficients is \(V=AkEC\). By (2), any nonzero coefficient array produces a nonzero \(\Psi\): the coefficient of each function (2) is a polynomial in \(X^p\), and distinct \(u\) give distinct terms. Its degree is bounded by
\[
       (A-1)+(k-1)d+p(E-1)+(p-1)(C-1)
          \le p(E+C).                                  \tag{3}
\]
Here \(A\le d\).

Use \(D=X(1-X)d/dX\); directly
\(D L=X-X^p,\ D(X^d)=d(1-X)X^d,\ D(X^p)=0\).
Thus \(D^j\Psi\) is the specialization of \(\mathcal D^jP\) for the derivation
\[
 \mathcal D=X(1-X)\partial_X+d(1-X)Y\partial_Y+(X-Z)\partial_T.
\]
The combined degree in \(X,Z\) starts at most \(A+E-2\), increases by at most one per derivative, and the degree in \(T\) never increases. For \(x\in aH\) insert \(Y=a^d\) and \(Z=X\). The resulting polynomial \(P_j(X,T)\) has
\(\deg_X P_j\le A+E-2+j,\ \deg_T P_j\le C-1\).

Write \(G(X,T)=\sum_{i=0}^e g_i(X)T^i\) with \(g_e\ne0\). For any fixed \(j\), use the polynomial pseudoremainder of \(P_j\) modulo \(G\) as a polynomial in \(T\), multiplying by the leading coefficient \(g_e(X)\) on each elimination step. If \(C\le e\), no elimination is needed. Otherwise run exactly \(C-e\) formal elimination steps, even if a top coefficient vanishes, so this operation is linear in the \(\lambda\)'s. Each step increases the \(X\)-degree by at most \(M\); the result \(R_j\) has \(T\)-degree \(<e\), \(X\)-degree at most \(A+E-2+j+CM\), and is congruent to \(g_e^{\max(C-e,0)}P_j\) modulo \(G\). Require \(R_j=0\) identically for \(0\le j<J\).

This requires at most
\[
       eJ(A+E+CM)+\tfrac12eJ(J-1)                       \tag{4}
\]
homogeneous linear conditions on the coefficient array. Whenever this is strictly less than \(AkEC\), a nonzero solution exists. At every \(x\in aH\setminus\{1\}\) with \(G(x,L(x))=0\) and \(g_e(x)\ne0\), it gives \(D^j\Psi(x)=0\) for \(j<J\). Since \(x(1-x)\ne0\), these imply ordinary derivatives of \(\Psi\) of orders \(<J\) vanish, by induction in the triangular identity with leading factor \((X(1-X))^j\). The factorials are units because \(J<p\), so the multiplicity is at least \(J\). There are at most \(M\) excluded roots of the leading coefficient. By (3) the solution count is therefore at most
\[
                     M+\frac{p(E+C)}J .                 \tag{5}
\]
This is an exact variational inequality valid with any positive integral \(A,C,E,J\) satisfying the stated independence and strict inequality constraints.

## 3. Parameter choices and leading constant

Set \(L_0=(e d^2/p)^{1/3}\) and \(N_0=(pL_0/e)^{1/2}\). In the regime of (1), \(L_0\to\infty,\ N_0\to\infty\), and the exact identity \(d=L_0N_0\) holds. Also \(L_0/N_0=(e^2d/p^2)^{1/3}=o(1)\) for fixed \(e\) and \(d\le p-1\); \(M L_0=o(N_0)\) is exactly the stated degree condition. Choose positive constants \(c_0,b_0,j_0\) with
\[
           j_0/c_0+j_0^2/2<b_0 ;
\]
then take \(C=\lfloor c_0 L_0\rfloor,\ A=\lfloor d/C\rfloor,\ E=\lfloor b_0 L_0\rfloor,\ J=\lfloor j_0N_0\rfloor\). For large \(p\), all are positive, \(AC\le d,\ J<p\) since \(N_0\ll_e p^{2/3}\). The variable count satisfies \(AkEC=(1+o(1))p E=(b_0+o(1))e N_0^2\); the floor loss \(C/d=O(1/N_0)=o(1)\). The linear condition bound in (4) is \((j_0/c_0+j_0^2/2+o(1))eN_0^2\), so the strict inequality holds. Formula (5) gives
\[
 (\,(b_0+c_0)/j_0+o(1)\,)eN_0
 =(\,(b_0+c_0)/j_0+o(1)\,)e^{2/3}(pd)^{1/3}.
\]
Here the excluded \(M\) is negligible under its assumed bound. Take \(c_0=2^{1/3},j_0=2^{2/3},b_0=2^{4/3}+\delta\) for an arbitrarily small fixed \(\delta>0\); the strict condition holds. Letting \(\delta\downarrow0\) yields (1) as a uniform limsup, hence the displayed \(o(1)\). These parameters minimize the relaxed coefficient \(c_0/j_0+1/c_0+j_0/2\), giving exactly \(3/2^{1/3}\).

For the coarse \(O_{e,M}\) claim outside that regime, if \(d/\sqrt p\) remains bounded then the trivial count \(d\) is already \(O((pd)^{1/3})\); for any sequence with \(d/\sqrt p\to\infty\), the preceding proof applies for fixed degrees. More explicitly in the latter branch choose \(C=\lceil L_0\rceil\), \(A=\lfloor d/C\rfloor,\ E=C,\ N=(pC/e)^{1/2}\), \(J=\lfloor N/10\rfloor\). For sufficiently large \(p\) with fixed \(e,M\) and \(d>\sqrt p\), \(A,C,CM\le N\), \(C\le d\), \(N\ge20,\ J<p\): the first inequality follows from \(C^3\ge e d^2/p\), the next two from \(C=O_e(p^{1/3})\). Thus \(AkEC\ge(p-1)C/2\ge pC/3\), while (4) is at most \(0.305pC\), and (5) gives \(M+40\sqrt{epC}\le M+40\sqrt{2}\,e^{2/3}(pd)^{1/3}\). The case \(d\le\sqrt p\) is trivial, and the finitely many smaller \(p\) are absorbed in the constant depending on the two fixed degrees.

## 4. Application to true native square owners

For a \(p\)-unit integer \(b\), \(q_p(b)=(b^{p-1}-1)/p\bmod p\) depends only on \(b\bmod p^2\). For \(x\in\mathbb F_p^\times\), let \([x]\) be the unique Teichmüller lift modulo \(p^2\), satisfying \([x]^p=[x]\). If \(x\ne-1\), the binomial expansion and \(\binom p i/p=(-1)^{i-1}/i\bmod p\) give
\[
 (1+[x])^p\equiv1+[x]-pL(-x)\pmod{p^2},\qquad
 F_p(x):=q_p(1+[x])=-L(-x)/(1+x).
\]
If \(p^2\mid2^n+1\) with true primitive order \(d=2n\), LTE gives \(p^2\mid2^{p-1}-1\). For every \(0\le u<d\), the residue of \(2^u\) modulo \(p^2\) is consequently the actual Teichmüller lift of its reduction. Therefore
\[
         q_p(1+2^u)=F_p(2^u\bmod p),\qquad u\ne n,
\]
without introducing any artificial bases or changing the actual owner. For a general polynomial test \(B(x,F_p(x))=0\), of \(F_p\)-degree \(e\ge1\) and \(x\)-degree at most \(M\), replace \(x=-X\) and \(F_p=-T/(1-X)\), and multiply by \((1-X)^e\). The resulting polynomial \(G(X,T)\) is nonzero of \(T\)-degree \(e\), \(X\)-degree at most \(M+e\). The excluded singular point is \(X=1\), exactly the point discarded in the theorem. This applies in any coset of any subgroup of the full order subgroup (also after changing signs). In particular every fixed-degree rational predictor (excluding poles), including every prescribed constant digit, agrees with the true digits at only \(O((pd)^{1/3})\) positions; the leading-coefficient zeros or rational poles contribute only the stated degree.

Thus as \(p=o(d^2)\), *almost every actual companion \(1+2^u\) is non-Wieferich at this prime*; equivalently its Fermat depth is exactly one, independent of the depth \(\ge2\) of the original singular owner. More generally no prescribed list of \(J=o((d^2/p)^{1/3})\) digits or bounded-degree rational rules can match more than \(o(d)\) companions (union bound). The same statement holds on a subgroup coset of order \(d'\gg\sqrt p\), with \(d'\) replacing \(d\).

There is a direct cross-shift implication. Whenever \(q_p(1+2^u)\ne0\), this actual base-two Wieferich prime cannot square-divide *any* \(2^m+1+2^u\): such a divisibility would imply \(2^m\equiv-(1+2^u)\pmod{p^2}\), so additivity of the Fermat quotient and \(q_p(2)=q_p(-1)=0\) would force \(q_p(1+2^u)=0\). This rules out contamination by the specified owner for nearly all the moving companion shifts within the stated height range. It does not give a fixed companion shift avoiding every possible owner.

For a fixed dyadic color \(C_0=2^{s+1}\) and genuinely primitive order \(d=C_0r\) with \(r\) odd prime, take any residue class \(u\bmod C_0\) and write \(u=v+C_0j\). The actual subgroup coset size is \(r\). If \(p\le r^{2-\delta}\) for fixed \(\delta>0\), the fraction of bad companion shifts in this \(r\)-period is \(O_s(r^{-\delta/3})\), uniformly in the chosen residue class \(v\). In any integer interval of \(j\) of length \(T\), the actual number of bad companions modulo the order is at most \(O_s((pr)^{1/3}(1+T/r))\). The singular residue costs at most one additional position per period. This is stronger than merely using the entire order subgroup and needs no information about the location of the zeros. Across any finite list of distinct such prime ranks in the same fixed color, holding \(v\) fixed, the \(j\)-conditions have independent exact uniform frequencies by CRT. This gives simultaneous cross-shift square avoidance at those specified genuine owners, with product lower bound \(\prod_i(1-O_s(r_i^{-\delta/3}))\) once the individual factors are positive. Again it does not address arbitrary unrelated owners or give squarefree infinitude.

## 5. Exact checks and scope

The [exact JavaScript checker](../checks/fermat-spaced-jet-stepanov-check.js) verifies 841 full jet matrices and 841 spaced-jet coefficient matrices, constructs nonzero auxiliaries on all cosets in three small prime/modulus samples (including nonmonic quadratic graphs), and checks 49 ordinary derivative vanishings at the graph roots. It also verifies the Teichmüller companion formula directly over all nonsingular residues at six sample primes. In particular, at the genuine base-two owner \(p=1093,d=364\), the 363 nonsingular actual companion digits have 352 nonzero, 11 zero, and just 9 of those 11 zero-digit positions can give a cross-shift square contact for an exponent in the full order period. The finite checks support the identities and construction; the general estimates follow from the proof, not the finite samples.

The previous [companion-digit Fourier theorem](fermat-primitive-owner-companion-digits.md) supplied an exact profile and a lower bound on the number of nonzero digits of size \(d^2/p\) for small residual index \(k\). This independent method yields nearly all nonzero digits throughout the full \(p=o(d^2)\) height window, with algebraic graph and coset uniformity. The original square owner corresponds to the deliberately excluded singular companion, so both fixed-shift cases of Erdős #1102 remain open.
