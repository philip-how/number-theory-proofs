# A logarithmic saving for factorial Fermat-quotient digits

*AI-assisted proof note. The result concerns the actual factorial below the prime, not a random model or a choice of a lift. It is a restriction on fixed-shift square divisibility, not a squarefreeness theorem.*

For an odd prime \(p\), write \(q(u)=(u^{p-1}-1)/p\bmod p\) on \(p\)-units and \(F(n)=q(n!)\) for \(0\le n<p\). Then
\[
                \max_{\tau\in\mathbb F_p}\#\{0\le n<p:F(n)=\tau\}\ll \frac{p}{\log\log p}.
\]
The proof also gives the same bound for any menu of at most $\exp((\log p)^{0.85})$ target digits, uniformly in its entries, and a local version on long physical intervals. If \(p\nmid c\), every \(p^2\mid n!+c\) with \(n<p\) is captured by the target \(q(c)\). The ordinary constraint \(n!\equiv-c\bmod p\) may give a stronger numerical upper bound for a single shift; the theorem here does not use that constraint.

## 1. Short finite logs and a low-degree independence lemma

Put \(f(X)=\sum_{j=1}^{p-1}X^j/j\in\mathbb F_p[X]\). By expanding \((X-1)^p\bmod p^2\), for physical integers with both arguments units,
\[
                  (X-1)q(X-1)-Xq(X)=f(X).
\]
Consequently for any fixed \(a\ne0\bmod p\), with \(z,z+a\) units,
\[
   (z+a)q(z+a)=zq(z)+a q(a)-a f(-z/a).
\]
Here one can apply the first identity to a residue representative of \(-z/a\bmod p^2\); additivity of \(q\) then gives the identity, independent of that choice.

We will use a small-degree version of a finite-log independence argument. In the following proof \(z\) is an indeterminate, \(Z=z^p\), \(K=\mathbb F_p(Z)\), and \(T\) is a separate indeterminate over \(K\). Suppose \(y_i(z)=f(b_i(z+\gamma_i))\) are \(r\) finite logs of affine arguments with \(b_i\ne0\). Let \(R_i(T,Z)\in K(T)\) be their derivatives, expressed by replacing \(z^p\) with \(Z\). Since \(f'(X)=(1-X^{p-1})/(1-X)\), these have at most two simple poles, at \(-\gamma_i\) and \(1/b_i-\gamma_i\); their residues are nonzero in \(K\). Assume their residue vectors are independent over \(K\). This holds, for example, if each derivative has a pole not present in any of the others.

On \(K(T,Y_1,\ldots,Y_r)\) let \(\mathcal D=\partial_T+\sum_i R_i(T,Z)\partial_{Y_i}\). First, if a rational function \(U(T,Y_1,\ldots,Y_s)\) with numerator and denominator of degree less than \(p\) in each variable satisfies \(\mathcal D U\in K(T)\), then
\[
                           U=b(T)+\sum_{i=1}^s c_i Y_i,\qquad c_i\in K.
\]
This is proved by induction on \(s\). A pole in the last variable of order \(m<p\) would yield an uncancelled pole of order \(m+1\) in the derivative unless its irreducible polynomial is invariant under the derivation. An invariant irreducible pole factor has a separable root \(\alpha\) over \(K(T,Y_1,\ldots,Y_{s-1})\), because its degree in \(Y_s\) is less than \(p\). Differentiation of the factor gives \(\mathcal D\alpha=R_s\). Its normalized trace is a rational function of the preceding variables with derivative \(R_s\) and with degrees still less than \(p\): the trace is the negative next-to-leading coefficient divided by the leading coefficient and the degree, using a primitive polynomial factor of the denominator. The induction hypothesis and the independent residues make this impossible. Thus \(U\) is polynomial in \(Y_s\). Its leading coefficient has derivative zero, hence is in \(K\) by induction, independence of the residues, and the fact that a rational function of \(T\) of degree less than \(p\) with derivative zero is in \(K\). If the \(Y_s\)-degree is at least two, the coefficient of the next lower degree again gives a primitive of \(R_s\) in the preceding variables, a contradiction. At degree one subtract the constant multiple of \(Y_s\) and apply induction. All coefficient ratios used have the claimed degree bounds: after taking a reduced numerator and denominator over the polynomial ring, absence of poles in \(Y_s\) means that denominator is independent of \(Y_s\). Factors and coefficient ratios retain the original separate bounds.

It follows that evaluation \(T=z,\ Y_i=y_i(z)\) is injective on the polynomials of degree at most \(A\) in \(T\) and at most \(B\) in each \(Y_i\), provided
\[
                       (A+2r+2)(4(B+1))^{2^{r+1}}<p.                 \tag{1}
\]
Indeed the assertion for no \(Y\) variables is the purely inseparable degree \(p\) of \(z\) over \(K\). Otherwise take an irreducible factor \(P\) of a putative relation that vanishes under evaluation. If it involves the last variable, eliminate that variable between \(P\) and \(\mathcal D P\) after clearing the common denominator of the \(R_i\), which has degree at most \(2r\). The latter polynomial has \(T\)-degree at most \(A+2r+1\), and every \(Y\)-degree at most \(B\). By the Sylvester determinant the new resultant has \(T\)-degree at most \(2B(A+2r+1)\) and all other degrees at most \(2B^2\). Thus a nonzero resultant would be a relation in one fewer variable. Iterating the bounds, including the same \(2r+2\) slack for each new \(T\)-degree, stays within (1): doubling-and-squaring the \(Y\)-bound at each step and multiplying the \(T\)-bound by at most four times the preceding \(Y\)-bound plus four costs at most \((4(B+1))^{2^{r+1}}\). If the resultant is identically zero, then \(P\) divides its derivative over the fraction field of the other variables. A separable last-variable root has derivative \(R_r\), so the normalized trace again contradicts the rational-antiderivative assertion. If \(P\) does not involve the last variable, go directly to the lower-dimensional assertion. This argument differentiates the evaluated relation correctly: \(Z=z^p\) has derivative zero.

## 2. A uniform Stepanov bound for one equation

Consider a scalar condition \(\sum_{i=1}^r A_i(T)y_i(T)=W(T)\) on \(T\in\mathbb F_p\), away from poles, with some nonzero \(A_i\in\mathbb F_p[T]\). Suppose that the degrees of the \(A_i\) and the numerator and denominator degrees of \(W\) are all at most \(U/(100(r+1))\), where \(U\) is a growing parameter. Assume (1) for \(A=U^2,B=U\), and \(U^2\ll p\) with \(U\) much larger than \(e^{O(r)}\). Under the residue-independence hypothesis the number of solutions is \(O(e^{C r}p/U)\) for an absolute \(C\).

Choose a polynomial in \(T,Z,Y_1,\ldots,Y_r\) with degrees \(U^2,U,U,\ldots,U\). This gives at least \(U^{r+3}\) unknown coefficients. For \(0\le j<J=\lfloor U^2/(1000(r+1)8^r)\rfloor\), require the \(j\)-th derivative to vanish identically after substituting \(Z=T\) and using the scalar equation to eliminate any \(Y_i\) with nonzero coefficient. To count constraints, write the derivative as \(P_j/Q^j\), using the \(T\)-denominator \(Q\) of the \(R_i\). The recurrence \(P_{j+1}=Q\mathcal D P_j-jQ'P_j\) bounds its \(T,Z\)-degrees by \(U^2+O(rj),U+j\), and total \(Y\)-degree by \(rU\). The numerators \(Q R_i\) have \(Z\)-degree at most one and \(T\)-degree at most \(2r+1\). After substitution and clearing powers of the scalar equation denominators, the \(T\)-degree is \(O(U^2)\) and the number of remaining \(Y\)-monomials is at most \((6U)^{r-1}\) (total degree still at most \(rU\)). Thus fewer than \(U^{r+3}\) linear equations are imposed, using the stated small \(J\). The nonzero auxiliary polynomial remains nonzero after evaluation by (1). It has degree \(O((r+1)pU)\) in \(z\) and vanishes with multiplicity at least \(J<p\) at each solution. Poles and the zeros of the coefficient of the eliminated variable cost \(O(U+r)\) points. This proves the bound. For one log this is the classical type of [Heath-Brown–Mit'kin argument](https://ora.ox.ac.uk/objects/uuid%3A455db511-6d3c-433c-b391-7b7dc22b723c); the independence step above permits several affine logs.

## 3. Short-distance edges and rational dilations

Color \(n\) by \(X\) when \(F(n)=\tau\), and by \(Y\) when \(F(p-1-n)=\tau\). Put \(H_t=\sum_{i=1}^t1/i\bmod p\) and \(D=((p-1)!+1)/p-2\tau\bmod p\). The [Wilson reflection identity](factorial-fermat-digit-dilation-bound.md) shows that double colors cost \(O(p^{2/3})\) positions and adjacent occupied pairs cost \(O(p^{7/8})\). Those assertions already hold uniformly for fixed finite menus of targets. We now handle any fixed distance \(h\ge2\).

An occupied pair at positions \(j-1,j+h-1\), \(1\le j\le p-h\), gives one of four conditions on
\[
                         q(P_h(j)),\qquad P_h(T)=\prod_{a=0}^{h-1}(T+a).
\]
The targets for \(XX,XY,YX,YY\) are, respectively,
\[
            0,\quad D-H_{j+h-1},\quad H_{j-1}-D,\quad H_{j-1}-H_{j+h-1}.
\]
They follow by subtracting the endpoint factorial digits and using reflection for \(Y\). Let \(E_h\) be the physical edge set, considered as a subset of \(\mathbb F_p^\times\). At a fixed finite menu, each type instead has one of boundedly many constants added to the same harmonic expression.

Use dilations by distinct primes \(A,B\in[K/2,K]\), greater than \(h\), with \(K\) a small power of \(p\) chosen below. An intersection of dilated edge sets gives \(A j-Bj'=tp\). On a fixed carry \(t\) the physical possibilities have \(j=j_0+Bv,\ j'=j'_0+Av\), in an interval in \(v\) of length \(O(p/K+1)\). Set \(k=A/B\). We have \(j'\equiv kj\bmod p\) and \(q(j')=q(j)+q(A)-q(B)+t/(Aj)\).

To compare the two edge equations, put \(U_h(T)=\prod_{a=1}^{h-1}(T+a)\). The identity from Section 1 gives
\[
 U_h(j)q(P_h(j))=
       B_h(j)q(j)+C_h(j)+\sum_{a=1}^{h-1}V_a(j)f(-j/a),
\]
where \(B_h=U_h+\sum_{a=1}^{h-1}T U_h/(T+a)\) has degree \(h-1\) and leading coefficient \(h\), \(V_a=-aU_h/(T+a)\), and \(C_h=\sum_{a=1}^{h-1}a q(a)U_h/(T+a)\). Comparing with the equation for \(j'\) eliminates \(q(j)\) after multiplication by \(B_h(kj)\) and \(B_h(j)\). The result has a left side \(G(j)\) that is a polynomial-coefficient linear combination of \(f(-j/a)\), \(f(-kj/a)\), \(1\le a<h\), with all these coefficients nonzero. On the right there is a fixed bounded-degree rational function, and harmonic levels from the two targets with coefficients of degree at most \(2h-2\).

Fix a carry and the two edge types. On the right of the compared equation replace each \(H_{j+h-1}\) by \(H_{j-1}\) plus its length-\(h\) rational increment, and likewise for \(j'\). Thus there are at most two base harmonics, one on either side, with coefficients \(L_1(j),L_2(j)\) of degree at most \(2h-2\), besides a rational function of degree \(O(h)\).

Consider three consecutive hits in \(v\) with total span at most \(L\). Their first coordinates are \(j+\gamma_i\) for \(i=0,1,2\), where \(\gamma_0=0\) and the shifts are \(B\) times their positive offsets in \(v\). Replace each harmonic level by the level at the first hit plus its short rational increment. The two base levels can be eliminated by polynomial weights \(\lambda_i(T)\) annihilating both lists \(L_1(T+\gamma_i)\), \(L_2(T+\gamma_i)\). If both lists vanish, use one hit; if the coefficient pair has a constant ratio, use two hits (take the two opposite crossed coefficients of a nonzero list). Otherwise all the two-by-two minors are nonzero polynomials, so the three signed minors furnish nonzero weights of degree \(O(h)\). To see the minors are nonzero, the contrary would give a nonconstant rational function \(L_1/L_2\), of degree less than \(p\), invariant by a nonzero translation in \(\mathbb F_p\). A finite pole would have an orbit of \(p\) poles; if there is no finite pole, the leading term of the translate of a nonconstant polynomial of degree less than \(p\) changes. Both are contradictions. We obtain
\[
                      \sum_i\lambda_i(j)G(j+\gamma_i)=W(j)
\]
with \(W\) of numerator and denominator degrees \(O(h+KL+1)\): there are at most three short increments of either harmonic, each a sum of \(O(KL)\) reciprocal terms, and all other rational denominators have bounded degree in terms of \(h\).

The left side is a scalar combination, with polynomial coefficients of degree \(O(h)\) not all zero, of at most \(6(h-1)\) affine finite logs. Their derivative poles have common anchor \(-\gamma_i\) within a group and other poles \(-\gamma_i-a\), \(-\gamma_i-a/k\), for \(1\le a<h\). These other poles are all distinct. Within a group the equality \(a/a'=k\) is impossible since \(A,B>h\) are distinct primes. Across groups, offsets differ by at least \(B\ge K/2\), and the pole ranges have width at most \(2h\) because \(A/B\in[1/2,2]\). We take \(K>4h+2\). The comparison remains valid modulo \(p\) when \(O(K^2 L+Kh)<p\), after multiplying out the denominators. Each log has a unique pole and hence the independent residue. The estimate in Section 2 applies to count starts \(j\) for each fixed pair of offsets, including the cases where fewer than three weights are used.

Here are uniform parameters. Let
\[
 H=\lfloor(\log\log p)/100\rfloor,\quad r_*=6H,\quad
 U=\left\lfloor\exp\!\left(\frac{\log p}{100\cdot2^{r_*+1}}\right)\right\rfloor,
 \qquad K=\lfloor U^{1/32}\rfloor,\quad L=\lfloor U^{1/16}\rfloor .
\]
For all sufficiently large \(p\) and all \(2\le h\le H\), these parameters satisfy (1) with \(r\le r_*\) and \(A=U^2,B=U\). The target degree \(O(h+KL+1)\) and coefficient degrees \(O(h)\) are \(o(U/(r_*+1))\), and the no-wrap condition above holds. Also \(\log U\) grows faster than \((\log p)^{0.95}\) and \(r_*=O(\log\log p)\). In each carry and type, at most \(O(p/(KL)+1)\) consecutive triples have span more than \(L\), since the sum of spans is bounded by twice the length of the physical interval in \(v\). Short triples have at most \(L^2\) possible offset patterns, each with \(O(e^{Cr_*}p/U)\) starts. Sum over the \(O(K)\) carries (and the boundedly many types) to get
\[
                 |A E_h\cap B E_h|
            \ll p/L+K+K L^2 e^{Cr_*}p/U .
\]
A menu of size $m_0$ multiplies this bound by at most $m_0^4$, by splitting according to the endpoint labels defining the two edges. There are \(M\asymp K/\log K\) prime dilators in \([K/2,K]\). The first two terms of inclusion-exclusion give
\[
                 M|E_h|\le p+O\!\left(M^2(p/L+K+K L^2 e^{Cr_*}p/U)\right).
\]
Consequently \(|E_h|\ll p U^{-1/40}\) uniformly through \(H\) for one target; all constants are independent of \(\tau\). For menus of the stated size the factor $m_0^4$ is absorbed by weakening the bound to \(O(p U^{-1/50})\), since \(\log U\gg(\log p)^{0.95}\).

Finally delete one endpoint from each occupied pair of distance \(1,\dots,H\). The cost is at most \(O(p^{7/8}+HpU^{-1/40})\), and the remaining occupied positions have spacing at least \(H+1\). If the original target count is \(m\), the occupied union has size at least \(2m-O(p^{2/3})\) by reflection. For the stated menus the double-color and adjacent errors are at most \(p^{2/3+o(1)}\) and \(p^{7/8+o(1)}\) respectively by the earlier bounds; the total deletion cost is still \(O(p\exp(-c(\log p)^{0.95}))\) for a positive absolute \(c\) and large \(p\). For a single target this gives explicitly
\[
               m\le \frac{p}{2(H+1)}+
                      O(p^{7/8}+HpU^{-1/40}).
\]
This proves the stated saving, including for the growing target menus. In particular, simultaneously for all integers \(0<|c|\le \tfrac13\exp((\log p)^{0.85})\), only \(O(p/\log\log p)\) rows below \(p\) survive even the necessary Fermat-quotient test for one of their square divisors. Within an arbitrary physical interval of length \(N\), the same deletion and spacing applied just to \(X\)-colored positions gives \(O(N/\log\log p)\) hits whenever \(N\ge p\exp(-\tfrac12(\log p)^{0.9})\); the global edge deletion cost is \(o(N/\log\log p)\) in that range. These upper bounds do not assert equidistribution and do not rule out isolated square owners.


The [exact arithmetic checker](../code/factorial-finite-log-identities-check.js) verifies 147,467 finite instances of the short-product quotient identities. The asymptotic bound comes from the argument above, not from the finite tests.
