# Joint finite-log graph theorem by differential row-space degree gap

1 January 2027. A new general finite-field lemma arising from the native wild palette project. It provides joint root exponents approaching one-half (rather than two-thirds) for independent finite-log constraints. No application excluding the unrestricted actual Wieferich owner is yet asserted.

## 1. Theorem

Fix k≥1, prime p sufficiently large in terms of k, distinct oriented pairs of field elements \((u_i,v_i)\) with \(u_i\ne v_i\), such that the undirected edges \(\{u_i,v_i\}\) form a forest. Let
\[
 f_i(X)=L_p((X-u_i)/(v_i-u_i)),\qquad L_p(X)=\sum_{j=1}^{p-1} X^j/j,
 \quad 1\le i\le k.
\]
Given M≥1 tuples of k arbitrary affine polynomials \((\ell_{j,1}(X),\ldots,\ell_{j,k}(X))\), the number of x∈Fp for which there exists one j with \(f_i(x)=\ell_{j,i}(x)\) simultaneously for every i is
\[
 \ll_k
 \begin{cases}
 (pM)^{(k+1)/(2k+1)}, & 1\le M\le p^{1/(2k)},\\
 p^{1/2}M, & p^{1/(2k)}<M<p^{1/2},\\
 p, & M\ge p^{1/2}.
 \end{cases}                                                   \tag{1}
\]
For M=1 the exponent is \((k+1)/(2k+1)\); two constraints give \(p^{3/5}\), and k grows toward exponent 1/2. For k=1 this gives the preceding single-log graph union theorem (and the middle interval is empty). Uniformity includes arbitrary moving poles and affine target coefficients. In particular a star with common u=0 and distinct nonzero v_i works. A cycle of poles is deliberately excluded: its rational logarithmic residues are dependent.

## 2. Exact differential approximants and residue independence

Let \(T=\bigcup_i\{u_i,v_i\}\), \(d=|T|\le2k\), and \(Q(X)=\prod_{t\in T}(X-t)\). Direct differentiation in characteristic p yields
\[
 Q f_i'=(X^p-X)P_i,\qquad
 P_i(X)=Q(X)/[(X-u_i)(X-v_i)].
\]
Indeed \(L_p'(Y)=(Y^{p-1}-1)/(Y-1)\), and \((v_i-u_i)^{p-1}=1\). Choose \(x_0\in\mathbb F_p\setminus T\) (p sufficiently large), put \(P_{0i}=(x_0-X)P_i\), \(r_i=P_{0i}/Q\). Then
\[
 Q f_i'-P_{0i}=(X-x_0)^p P_i .
\]
The rational differential \(r_i\,dX\) has simple poles at u_i,v_i, with residues respectively \((x_0-u_i)/(u_i-v_i)\) and \((x_0-v_i)/(v_i-u_i)\), both nonzero. Their residue vectors, indexed by T, are linearly independent over Fp: any linear relation is zero on a forest leaf only if the coefficient on its unique incident edge vanishes; remove this edge, and repeat.

## 3. A general local degree gap from differential linear algebra

Let \(F(X,Y_1,\ldots,Y_k)\ne0\) have degree at most a in X and degree at most b_i in Y_i, with each b_i<p. Define \(n=\prod_i(b_i+1)\), and suppose
\[
 n a + d n(n-1)/2+n < p.                                      \tag{2}
\]
Then
\[
 v_{X-x_0}F(X,f_1(X),\ldots,f_k(X))
 \le n a+d n(n-1)/2+n-1<p.                                    \tag{3}
\]
In particular the specialization is nonzero. The following proof avoids a multivariate resultant or an unproved general multiplicity theorem.

Work in \(K_0=\mathbb F_p(X)\). Let
\[
 D_0=Q\partial_X+\sum_i P_{0i}\partial_{Y_i}.
\]
The K0-vector space of Y-monomials with each degree bounded by b_i has dimension n and is stable under D0. Let \(\ell\le n\) be the length of the first consecutive independent iterates \(F,D_0 F,\ldots,D_0^{\ell-1}F\) over K0, and let U be their span. This span is stable: the next iterate is dependent, and differentiating a linear combination uses the coefficient derivation \(Q\partial_X\) in K0. The X-degree of the jth row is at most \(a+d j\), since the differential coefficients have degree ≤d. Order the Y-monomials by total degree followed by a fixed lexicographic order, descending. Form the reduced row-echelon basis of U and take the row G with last pivot, normalized leading coefficient 1. It has the smallest possible leading monomial in U. Its rational coefficients have numerator and common denominator degree at most
\[
 C=\ell a+d\ell(\ell-1)/2,
\]
by the minor formulas for the inverse pivot matrix: the determinant is bounded by the sum of row degrees; replacements and cofactors have the same upper bound.

Then \(D_0 G=0\). Indeed differentiating its leading coefficient gives zero, each Y derivative lowers the monomial order, and coefficient derivatives do not increase it. A nonzero derivative row would be in U with strictly smaller leading monomial, contradiction.

We claim G is the constant 1. Divide its differential identity by Q. Let g denote its highest total Y-degree. The coefficients of its degree-g monomials have derivative zero, because the Y derivatives lower total degree. The constants of Fp(X) for \(d/dX\) are Fp(X^p) (by expansion in the basis \(1,X,\ldots,X^{p-1}\) over this subfield). Each of the top coefficients has numerator and denominator degree ≤C<p; a rational function in X^p with such degree is constant. Thus these top coefficients \(c_\alpha\) lie in Fp. If g>0, comparing each monomial \(Y^\beta\) of total degree g−1 in the differential equation gives an equality of rational differentials
\[
 d g_\beta+\sum_i(\beta_i+1)c_{\beta+e_i}r_i(X)\,dX=0,
\]
where absent top coefficients are zero. Exact rational differentials have zero residue at every finite pole, regardless of any poles of \(g_\beta\). By forest residue independence, every \((\beta_i+1)c_{\beta+e_i}\) is zero. Every nonconstant top monomial has some positive exponent <p, hence all its coefficients vanish, contradiction. Therefore g=0, and normalization gives G=1.

Clearing the common nonzero determinant expresses a nonzero \(R(X)\in\mathbb F_p[X]\), \(\deg R\le C\), as a polynomial linear combination of \(D_0^j F,\ 0\le j<\ell\). At specialization \(Y_i=f_i(X)\), the chain rule gives
\[
 (D_0^j F)(X,f_1,\ldots,f_k)
 \equiv (Q\,d/dX)^j F(X,f_1,\ldots,f_k)\pmod{(X-x_0)^p}.
\]
This holds inductively since the initial differential error is divisible by \((X-x_0)^p\), and that ideal is stable under differentiation in characteristic p. If \(\nu\) is the valuation of the specialization (allow infinity), the jth evaluated row has valuation at least \(\min(\nu-j,p)\). Polynomial combination implies
\[
 C\ge v_{X-x_0}R\ge\min(\nu-\ell+1,p).
\]
Since \(C<p\), this implies \(\nu\le C+\ell-1\), proving (3) using (2).

Consequently for any nonzero \(\Phi(X,Y_1,\ldots,Y_k,Z)\) with these same X,Y degree bounds,
\[
 \Psi(X)=\Phi(X,f_1(X),\ldots,f_k(X),X^p)\ne0.                  \tag{4}
\]
Expand in \(Z-x_0\); the first nonzero coefficient after specialization has valuation strictly below p by (3), whereas each subsequent power supplies an additional factor \((X-x_0)^p\). It cannot cancel. This is the desired simultaneous mixed-monomial nondegeneracy. It improves the naive iterated-resultant bound proportional to \(a b_1 b_2^2\) in dimension two.

## 4. Joint Stepanov construction

Take \(\Phi\) with degrees \(<A,<B,\ldots,<B,<C_0\) in X,Y1,...,Yk,Z, so there are \(A B^k C_0\) unknowns. Define
\[
 D=Q\partial_X+(Z-X)\sum_i P_i\partial_{Y_i},
\]
where \(\partial_Z=0\). Then \((D^j\Phi)(X,f_i(X),X^p)=(Q\,d/dX)^j\Psi(X)\) exactly. For each of the M target tuples and \(0\le j<J\), impose
\[
 (D^j\Phi)(X,\ell_{s,1}(X),\ldots,\ell_{s,k}(X),X)=0 .
\]
The total degree in X,Z rises by at most \(d j\), each Y-degree never rises, so the homogeneous linear constraint count is at most
\[
 M[J(A+kB+C_0)+d J(J-1)/2].
 \tag{5}
\]
If this is smaller than \(A B^k C_0\) and (2) holds with \(a=A-1,b_i=B-1\), a nonzero \(\Psi\) exists by (4). Its degree is at most \(A+p(kB+C_0)\). Every x outside T satisfying a tuple is a root with multiplicity ≥J when \(J\le p\), by the ordinary derivative induction (Q(x) unit, factorials <p). The count is consequently
\[
 \le d+[A+p(kB+C_0)]/J.
 \tag{6}
\]

Explicit asymptotic parameter choice for fixed k,d: choose small positive constants \(c,b,j_0\) depending only on k such that \(c<1/16,\ d b^{2k}<1/16\), and \(j_0(c+k+1+d/2)<c/8\) (reduce \(j_0\) further if needed). Put
\[
 T_0=\min((pM)^{1/(2k+1)},p^{1/(2k)}),\quad
 B=C_0=\lfloor b T_0\rfloor,\quad
 A=\lfloor c p/B^k\rfloor,\quad
 J=\lfloor j_0 B^{k+1}/M\rfloor.
\]
Use this for \(M<p^{1/2}\), treating bounded small primes by enlarging constants. All parameters then grow with p except possibly J in extreme cases; in fact \(B^{k+1}/M\gg_k p^{1/(2k)}\) uniformly in that range, so J grows too. The useful inequalities are \(B^{2k+1}\le pM,\ B^{2k}\le b^{2k}p,\ B^{k+1}\le p\) taking b≤1, and \(A\ge c p/(2B^k)\) for large p. Thus (2) holds since \(B^k A+d B^{2k}/2+B^k \le c p+d b^{2k}p/2+o(p)<p\). The unknown count is at least \(c p B/2\). In (5), bound the first linear term by \(j_0 c pB\); the remainder of the linear term by \(j_0(k+1) B^{k+2}\le j_0(k+1)pB\); and the quadratic term by \(\tfrac12 d j_0^2 B^{2k+2}/M\le\tfrac12 d j_0^2pB\). The choices make the total strictly below the unknown count. Also \(J\le p\) because \(B^{k+1}/M\le p\). Thus (6) gives \(O_k(pM/B^k)\), exactly (1) in the two stated nontrivial ranges. For \(M\ge\sqrt p\) use trivial p.

## 5. Relevance and remaining gap

For a true native Wieferich owner, all subgroup H powers of 2 are Teichmuller lifts modulo p². The actual identity
\[
 L_p((1-a)/(1-b))=(1-t)W(a/b)+tW(a)-W(b),\quad t=(1-a)/(1-b)
\]
was proved in the companion 10472-byte wild-color theorem. Analogously, for actual four-point lifted cross ratios u, one has \(L_p(t)=(1-t)L(1-u)+tL(u)\): each log on the right is a signed sum of four actual difference colors. Joint cross ratios and their quotients could yield independent finite-log constraints with star or forest poles. The present theorem removes a previous joint-root exponent bottleneck. However a direct beyond-cubic palette consequence from five-point configurations would still require a sufficiently large set of actual cross-ratio pairs (generic-size exponent close to 4 in subgroup order). The published general finite-field rich-Möbius estimate only provides weaker bounds, and no unproved subgroup-specific size estimate is used here. This theorem is a standalone finite-field result, not a closure of the native owner problem.


## Möbius finite-log joint constraints and exact pole-rank limitation

This extends the joint finite-log theorem from affine substitutions with forest poles to arbitrary Möbius substitutions whose entropy residue rows are linearly independent. It also identifies a rank obstruction for the fixed-five-point cross-ratio fiber strategy.

Let \(F(U,V)=((U+V)^p-U^p-V^p)/p\) be the homogeneous integer polynomial of degree p (integer coefficients by the binomial theorem), reduced modulo p. Then \(F(X,1-X)=L_p(X)\) in Fp[X], by the same binomial expansion as in the preceding finite-log notes. For a nonconstant Möbius transformation \(T(X)=A(X)/B(X)\) with affine numerator and denominator over Fp and nonzero determinant, define the polynomial
\[
 G_T(X)=F(A(X),B(X)-A(X)),
\]
of degree at most p. By homogeneity it equals \(B^p L_p(A/B)\) as a rational identity, and for x∈Fp away from B(x)=0 it equals \(B(x)L_p(T(x))\). Thus any affine target \(L_p(T(x))=aT(x)+b\) is equivalent to the affine target \(G_T(x)=aA(x)+bB(x)\).

Direct differentiation of the integer polynomial (before reducing mod p) yields
\[
 G_T'=B'B^{p-1}-A'A^{p-1}-(B'-A')(B-A)^{p-1}.
\]
For a nonconstant affine form \(\ell(X)=s(X-t_\ell)\) one has \(\ell^{p-1}=1+(X^p-X)/(X-t_\ell)\). For constant forms the multiplying derivative is zero. The constant terms therefore cancel, giving
\[
 G_T'(X)=(X^p-X)\sum_{t\in T_0} \frac{v_{T,t}}{X-t},
\]
where \(T_0\) is a common finite pole set, and \(v_{T,t}\) is the sum of B' at \(t_B\), −A' at \(t_A\), and −(B'−A') at \(t_{B-A}\) when those forms are nonconstant. In particular \(\sum_t v_{T,t}=0\) always. All poles come from the preimages of 0,1,∞ under the Möbius map, omitting preimages at infinity.

Take k such transforms and assume their vectors \(v_{T_i,t}\) in Fp raised to the common pole set are independent. With \(Q=\prod_{t\in T_0}(X-t)\), \(P_i=Q\sum_t v_{T_i,t}/(X-t)\), the derivative identities are exactly \(QG_{T_i}'=(X^p-X)P_i\). At any \(x_0\notin T_0\), the approximating differential \(r_i\,dX=(x_0-X)P_i\,dX/Q\) has residue vector \(((x_0-t)v_{T_i,t})_t\), still independent. The previous RREF differential-row-space degree gap and joint auxiliary construction therefore carry over without alteration: they only need independence of these residue rows, polynomial degree of the functions ≤p, and bounded degrees of Q,P_i. Hence the joint root upper bound (1) of the companion forest theorem holds for k independent Möbius log constraints and M moving affine-target tuples, with constants depending on k and the size of the pole union. Exclude the finitely many denominator poles (already in T0).

## Why five-point cross-ratio fibers supply at most two independent constraints

Normalize three distinct projective points to 0,1,∞. Fix the fourth point's cross ratio s∉{0,1,∞}, and vary the fifth cross ratio t. Every nonconstant cross ratio of an ordered quadruple of these five points, as a function of t, is a Möbius transform whose preimages of 0,1,∞ are three distinct elements of \(\{0,1,s,\infty\}\). This follows directly from the cross-ratio definition with three fixed distinct arguments: the variable maps to 0,1 or∞ when it equals one of those fixed arguments. Thus its finite pole set above lies in \(\{0,1,s\}\), and every entropy vector has coordinate sum zero. Their rank is at most 2. This upper bound is attained by \(L_p(t)\) and \(L_p(t/s)\), whose pole pairs \(\{0,1\},\{0,s\}\) give independent rows.

In fact any linear relation among the derivative rows implies that the corresponding linear combination of the G functions has derivative zero and degree ≤p, and hence equals \(aX^p+b\). At Fp points it is affine. Therefore the dependent rows give no additional independent finite-log polynomial approximants beyond a spanning pair. This is an exact algebraic limitation, not just a failure to find more transforms. It explains why the strongest joint degree-gap exponent for a five-point fiber using only cross-ratio finite logs is the k=2 case \(p^{3/5}\). Additional arithmetic or stronger geometry would be needed to obtain an owner exclusion. More marked points give more poles, but their configuration-count lower bounds have not been established strongly enough here.
