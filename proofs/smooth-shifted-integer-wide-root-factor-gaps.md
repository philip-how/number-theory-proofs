# Wider factor gaps near roots of smooth integers

*AI-assisted proof note. This uses the checked Effective Subspace Theorem and the bounded-height curve parametrization proved [here](smooth-integer-irrational-curve-and-residue-gaps.md). It does not require a congruence condition on the divisor. The gaps are restricted to the stated centers.*

Fix integers \(e,j\ge1\), put \(d=e+j\), and let \(N\to\infty\) run through positive integers with \(\log\operatorname{rad}(N)=o(\log N)\). Write
\[
 N=R U^d,\qquad 0\le v_\ell(R)<d,\qquad x=N^{1/d},\quad \alpha=R^{1/d}.
\]
Let \(T\in\mathbb Z[Z]\) have degree \(<d\), nonzero constant coefficient and moving coefficients of logarithmic height \(o(\log N)\). Assume \(F(Z)=R Z^d+T(Z)\) is squarefree over \(\mathbb Q\). A fixed or subexponentially sized nonzero shift \(T=t\) is an important special case. Let \(\lambda>0\) be any moving algebraic scale of bounded degree and height \(o(\log N)\).

For every fixed \(\rho<e/(e+j)\), eventually no positive integer \(p\) with \(|p-\lambda x|\le x^\rho\) has \(p^e\mid N+T(U)\), **if \(e\ge2\)**. If \(e=1\) the same holds whenever \(\lambda\alpha\) is irrational. Thus square divisors are excluded in widths \(x^{2/3-\epsilon}\) at cube-root centers and \(x^{1/2-\epsilon}\) at fourth-root centers. The statement permits genuine moving shifts such as \(T(U)\) of size \(U^{d-1+o(1)}\); it is not just the small-shift consequence of a radical estimate. It also gives first-power divisor gaps in irrational classes.

## Weighted monomial coordinates

At a putative divisor write \(q=F(U)/p^e\), \(p=\lambda x(1+y)\). Thus \(|y|\le U^{-(1-\rho)+o(1)}\). Put
\[
 w(U^{-1})=\frac{T(U)}{R U^d},
\]
a polynomial in \(U^{-1}\) with zero constant and coefficient heights \(o(\log U)\). Then
\[
 p^a q^b = U^{a+jb}\alpha^{a+jb}\lambda^{a-eb}
             (1+y)^{a-eb}(1+w)^b.
\]

For each nonnegative integer \(k\) take \((a,b)=(k,0)\); for each negative \(k\) take \(b=\lceil -k/e\rceil,\ a=k+eb\). These are nonnegative pairs with distinct \(k=a-eb\). Write \(w_k=a+jb\). Choose a large **fixed** cutoff \(J\) and keep all pairs of weight \(w_k\le J\). If \(m\) is their number and \(S=\sum w_k\), elementary summation gives
\[
 m=(1+e/j)J+O_{e,j}(1),\qquad
 S=\tfrac12(1+e/j)J^2+O_{e,j}(J).
\]
Indeed for negative \(k\), \(w_k=(j/e)|k|+O_{e,j}(1)\), whereas for nonnegative \(k\) the weight is \(k\). Hence \(J\) can be fixed so large that
\[
 (1-\rho)m(m-1)/2>S.
 \tag{1}
\]

Take another large fixed integer \(M\), and use the integer vector with coordinates
\[
 X_{k,l}=p^a q^b U^{J+M-l-w_k},\qquad 0\le l\le M .
\]
The exponents are nonnegative. At finite places dividing \(N\) use coordinate forms. Their product in absolute value contributes at most the factors from the displayed powers of \(U\), since \(p,q\) are integral. No place outside this finite set and infinity can increase the coordinate max norm.

At infinity first apply a triangular transformation in the level \(l\), separately for each \(k\). Let \(c_i\) be the coefficients through degree \(M-l\) of the expansion of \((1+w(Z))^{-b}\) in \(Z\). The transformed entry is \(\sum_{i=0}^{M-l}c_i X_{k,l+i}\), with \(c_0=1\). By the polynomial factor \((1+w)^b\) in the exact expression this equals
\[
 U^{J+M-l}\alpha^{w_k}\lambda^k (1+y)^k
       \left(1+O(U^{-(M-l+1)+o(1)})\right).
\]
After division by the indicated algebraic factors \(\alpha^{w_k}\lambda^k\), mix the \(m\) entries at each level to make their Taylor orders in \(y\) equal to \(h=0,1,\ldots,m-1\). The evaluation matrix \((\binom{k}{h})\) is invertible, because the binomial polynomials have distinct degrees and the \(k\)'s are distinct. The forms are thus linearly independent, have coefficient heights \(o(\log U)\), and their absolute values are bounded by
\[
 U^{J+M-l+o(1)}\left(U^{-(1-\rho)h}+U^{-(M-l+1)}\right).
 \tag{2}
\]
Work in a normal field containing \(\alpha,\lambda\); at each infinite embedding select from the fixed-size list the preimages of the real coefficients, so (2) applies at every infinite embedding. This field has bounded degree and logarithmic discriminant \(o(\log U)\), by the small heights of its defining algebraic generators as in the [root argument](smooth-shifted-integer-divisor-root-windows.md).

## Applying the effective theorem

For all but a bounded number (depending on \(m\)) of the last levels, \(M-l+1\ge(1-\rho)(m-1)\). At each such level the sum of the savings in (2) is \((1-\rho)m(m-1)/2\). The sum of the finite \(U\)-factors cancels the archimedean baseline \(m(J+M-l)\) except for the weight cost \(S\) at each level. The remaining levels cost at most \(S\) each. By (1), taking \(M\) sufficiently large makes the entire product, before dividing by selected max norms, a fixed negative power of \(U\) (raised to the field degree). Since the selected max norms multiply to at least the full relative height, normalization yields the required exponent with a fixed positive saving. The projective height is of order \(\log U\): the coordinates for \(k=0\) at two consecutive levels give ratio \(U\). All coefficient and discriminant heights and the finite log-norm sum are \(o(\log U)\). The [effective theorem](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean) applies, with all dimensions and form-list sizes fixed after \(J,M\) have been chosen.

Normalize one relation coefficient to 1 and take traces. This gives a nonzero rational relation on the coordinates, of coefficient heights \(o(\log U)\). Substitute \(q=F(U)/p^e\) and clear negative powers of \(p\). The result is a **nonzero** rational polynomial equation in \(p,U\), with bounded degree and coefficient heights \(o(\log U)\). Indeed distinct \(k\)'s give distinct powers of \(p\), and for a fixed \(k\) the expression left over is a common power of \(U\) times \(F(U)^b\) times a polynomial in \(U\) with distinct powers indexed by \(l\). A nonzero coefficient vector cannot make all these polynomials identically zero.

## Contradiction

The [bounded-height curve argument](smooth-integer-irrational-curve-and-residue-gaps.md) now gives, upon writing \(U=R_0 V^\ell\) with \(\ell\) bounded, that \(p=P_0(V)\) for a rational polynomial \(P_0\) of degree at most \(\ell\) and coefficient heights \(o(\log U)\). In particular, for an irrational slope \(p/U\to\lambda\alpha\) in the sense \(|p/U-\lambda\alpha|\le U^{-1+\rho+o(1)}\), this is already impossible: the leading rational coefficient of \(P_0\) would have to equal the irrational moving leading coefficient \(\lambda\alpha R_0\), by algebraic height separation.

For \(e\ge2\) no irrationality is needed. Clear the denominators of \(P_0\) to get an integral polynomial \(P_1\) whose value at \(V\) is an integral multiple of \(p\). The polynomial \(F(R_0 Z^\ell)\) is squarefree (the nonzero constant coefficient prevents a new repeated root at zero). Its common factor with \(P_1\) has degree at most \(\ell\). The resultant with the remaining cofactor, as in the [residue-gap argument](smooth-integer-irrational-curve-and-residue-gaps.md), bounds
\[
 \gcd\bigl(|P_1(V)|^e,\ |F(R_0 V^\ell)|\bigr)\le U^{1+o(1)}.
\]
This is incompatible with \(p^e\) dividing the gcd and \(p=U^{1+o(1)}\). No primality of \(p\), p-adic distribution hypothesis, or coprimality of the divisor with the backbone is used.
