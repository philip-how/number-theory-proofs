# Sharp radical bounds for signed splits with moving factorial shifts

*AI-assisted proof note, using the independently checked [SharpHigherABC](https://math.mit.edu/~drew/abc/) and [truncated Vojta](https://math.mit.edu/~drew/vojta/) inequalities. The proof below is not itself formalized.*

Let \(F=\log(n!)\). For two nonzero rational numbers let \(\operatorname{rad}_{\cup}(u,v)\) be the product of the primes occurring in the numerator or denominator of either; for integers this is \(\operatorname{rad}(uv)\). A split \(u+v=n!+c\) with nonzero integer shift is called trivial when \(\{u,v\}=\{n!,c\}\).

Fix \(C>0\) and suppose \(0<|c|\le e^{Cn}\), allowing \(c\) to move. For nontrivial signed splits into nonzero **integers**, uniformly as \(n\to\infty\),
\[
 \frac{\log\operatorname{rad}(uv)}{\log(n!)}\ \ge\ \rho(C)-o(1),
 \qquad
 \rho(C)=
 \begin{cases}
 1,&C<\log 2,\\
 1/2,&\log 2\le C<\log 3,\\
 1/3,&C\ge\log 3.
 \end{cases}                                                               \tag{1}
\]
The bound is sharp inside each interval: the two lower exponents have examples just above the indicated shift-height transition. There is no sign or size restriction on the summands.

There are two useful strengthenings. First, for every fixed \(\varepsilon>0\) the inequality with \(\rho(C)-\varepsilon\) holds for **rational** splits when \(\log\operatorname{den}(u)\le \lambda F\), for some fixed \(\lambda>0\) depending on \(C,\varepsilon\). Second, for any fixed \(\delta>2/3\), there are \(\kappa,\lambda>0\) such that even for \(0<|c|\le(n!)^\kappa\) and rational summands with \(\log\operatorname{den}(u)\le\lambda F\), the condition \(\operatorname{rad}_{\cup}(u,v)\le(n!)^{1-\delta}\) forces the trivial split for large \(n\). Here \(\operatorname{den}\) is the reduced positive denominator. These strengthen the [fixed-shift theorem](factorial-two-term-radical-rigidity.md). They do not settle squarefree infinitude for any fixed shift.

## 1. A fixed curve despite the moving shift

Fix a hypothetical radical deficit \(\log\operatorname{rad}_{\cup}(u,v)\le(1-\delta)F\). Apply checked SharpHigherABC to \((n!,c,-u,-v)\) over \(\mathbb Q\). The projective height is at least \(h(n!/c)\ge F-\log|c|\), and its log radical is at most \((1-\delta)F+O(n)+\log|c|\). With a small fixed exponent allowance, all large proposed violations lie on one fixed homogeneous exceptional equation \(P(n!,c,-u)=0\), provided \(\log|c|\le\kappa F\) for sufficiently small \(\kappa\) in terms of \(\delta\). Unlike the affine plane curve with \(c\) as a parameter, the rescaled curve
\[
                 P(X,1,-Y)=0,\qquad X=n!/c,\qquad Y=u/c
\]
is **fixed**. The dehomogenization is a nonzero polynomial by homogeneity. The choice of \(P\) can be made with a fixed radical margin before further shrinking \(\kappa\) or the denominator allowance \(\lambda\).

Work on the smooth projective normalization of each geometrically irreducible component over \(\mathbb Q\), discarding the finitely many rational intersection and singular points and components with constant \(X\). Off this finite set the rational point lifts rationally. Mark the union \(D\) of zeros and poles of \(X\) and poles of \(Y\). Outside fixed bad primes, reduction meets \(D\) only if \(X\) is not a unit or \(Y\) is not integral: spread the coordinate maps and the boundary over a fixed proper model. Consequently
\[
       N_D^{(1)}\ \le\ O(n)+2\log|c|+\log\operatorname{den}(u).
\]
If \(\deg(K_C+D)>0\), the fixed-curve truncated Vojta inequality gives \(h(X)\ll_P n+\log|c|+\log\operatorname{den}(u)\). In fact \(K_C+D\) dominates a small positive multiple of \(X^*\mathcal O(1)\) up to bounded height; choose a smaller error allowance, and omit the finite exceptional closed set. This contradicts \(h(X)\ge F-\log|c|\) for sufficiently small \(\kappa,\lambda\). All constants are from the fixed components.

Thus only a genus-zero component with two marks can occur. There is at least one zero and one pole of \(X\); they must now be the unique zero and unique pole, both rational. With a parameter \(T\) sending them to zero and infinity,
\[
        X=\lambda_0 T^m,\qquad Y=A(T),\qquad v/c=B(T),\qquad
        A(T)+B(T)=1+\lambda_0 T^m,                                          \tag{2}
\]
where \(m\ge1\), \(\lambda_0\in\mathbb Q^\times\) and \(A,B\) are fixed rational Laurent polynomials. The specialized \(T\) is rational. We do not need to discard negative exponents.

## 2. The shift pays for the factorial's power-free part

At any sufficiently large good prime \(p>\sqrt n\), let \(j=\lfloor n/p\rfloor=v_p(n!)\). From \(n!/c=\lambda_0 T^m\), outside the fixed support of \(\lambda_0\),
\[
                         v_p(c)\equiv j\pmod m.
\]
Since \(c\) is an integer, binning \(p\) in each fixed interval \((n/(j+1),n/j]\) and using the prime number theorem yields
\[
                   \log|c|\ge (\log m-o(1))n .
\]
Indeed the limiting lower bound is \(\sum_{j\ge1}(j\bmod m)/(j(j+1))=\log m\) by summation by parts. The finitely many possible \(m\) come from the fixed exceptional curve. In particular \(\log|c|\le Cn\) implies \(m\le\lfloor e^C\rfloor\) for all sufficiently large \(n\).

## 3. Distinct roots and a four-term function-field bound

Let \(k\) be the number of distinct nonzero roots of \(A(T)B(T)\) in (2). Apply the checked truncated Vojta inequality on the parameter line over a fixed splitting field of these roots, with marks \(0,\infty\) and these \(k\) roots. The log canonical degree is \(k\). Away from fixed bad primes, contacts with \(0,\infty\) come only from \(n!c\) by (2). A contact with any other marked root forces a nonunit in \(Y=A(T)\) or \(v/c=B(T)\), and therefore is counted by \(c,u,v\). Thus for any fixed arbitrarily small \(\eta>0\), and all large \(n\),
\[
 (k-\eta)h(T)\le \log\operatorname{rad}_{\cup}(u,v)+\log|c|+O(n),\qquad
 h(T)\ge (F-\log|c|)/m-O(1).                                                 \tag{3}
\]
The field is fixed for each component; its constant root discriminant and the finitely many bad primes are absorbed. The exceptional set on the parameter line is finite, and does not recur at arbitrarily large \(X\). If \(k=0\), both Laurent polynomials are monomials, and (2) makes the split trivial.

In every nontrivial case we have the stronger inequality \(m\le3k\). Here is a short function-field proof. Work over \(\mathbb C(T)\) and put \(D_T=T\,d/dT\). If \(A,B,1\) are linearly dependent over \(\mathbb C\), (2) makes each an affine polynomial in \(T^m\). Unless the split is trivial, at least one has both terms nonzero and hence has \(m\) distinct nonzero roots. Otherwise, form the nonzero Wronskian with columns \(f,D_T f,D_T^2 f\) for \(f=A,B,1\) (or its transpose). By (2) the Wronskian from \(A,B,\lambda_0 T^m\) is the same up to sign. Normalize each by the product of its three functions. In either normalized determinant the first row or column is \(1\), the logarithmic derivatives have at most simple poles at the marked nonzero roots, and the second derivative quotients have at most double poles. Both normalized determinants are regular at \(0,\infty\) because \(D_T\) preserves order there. All their poles thus have total degree at most \(3k\). Their ratio is, up to sign, \(\lambda_0 T^m\). Since both are regular at zero, one has a zero of order at least \(m\) there; its zero degree equals its pole degree, hence \(m\le3k\).

For \(\log|c|\le Cn\), (3) yields \(\log\operatorname{rad}_{\cup}(u,v)\ge(k/m-o(1))F\), taking the allowance sufficiently small for each requested error. Nontriviality gives \(k\ge1\) and \(k/m\ge1/3\); the degree bound of Section 2 now gives (1). For \(\log|c|\le\kappa F\), (3) and \(k\ge m/3\) instead give
\[
 \log\operatorname{rad}_{\cup}(u,v)
 \ \ge\ \left(\frac{1-\kappa}{3}-\kappa-\eta-o(1)\right)F .
\]
When \(\delta>2/3\), choose \(\kappa,\lambda,\eta\) sufficiently small, also meeting the fixed-curve restrictions, to contradict the assumed deficit. This proves the power-height strengthening.

## 4. Sharp examples

For a fixed \(m=2\) or \(3\), write \(n!=a b^m\) with \(a=k_m(n!)\) the \(m\)-power-free part. Its log is \((\log m+o(1))n\), and \(\log b=(1/m+o(1))F\), by the same valuation bins as above. Choose \(c=a\).

* For \(m=2\), take \(u=a(b+1)^2\), \(v=-2ab\).
* For \(m=3\), take \(u=a(b+1)^3\), \(v=-3ab(b+1)\).

Both are nontrivial signed integer splits with \(\log\operatorname{rad}(uv)\le(1/m+o(1))F\), since the only primes outside the factorial and fixed constants come from \(b+1\). This attains the exponents \(1/2\) and \(1/3\) above the respective shift-height transitions. For the first range, positive splits \(u=n!+c-1,v=1\) with a fixed \(c\ne0,1\) give the matching upper exponent \(1\). No claim of an exact boundary at \(C=\log 2\) or \(C=\log 3\) is made for the constructions.
