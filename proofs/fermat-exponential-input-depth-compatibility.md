# Forced cyclotomic depth compatibility for algebraic owner graphs with an exponential input

*AI-assisted unconditional partial result. This is a square-depth-specific pointwise obstruction for actual owners, and a consequent restriction on low-complexity arithmetic programs that are even allowed to use the exponential input \(2^r\). It does not exclude unrestricted primitive Wieferich squares.*

Fix \(s\ge0\), \(C=2^{s+1}\), \(d=2^s\), and the monic irreducible cyclotomic polynomial
\[
                     F(X)=X^d+1.
\]
On odd prime ranks \(R<r\le2R\) put \(x=2^r\), so the actual plus row is \(F(x)\). Let \(p\) be any prime with \(p^E\mid F(x)\), \(E\ge2\); for a primitive owner its exact order is \(Cr\) and its true residual index is \(k=(p-1)/(Cr)\).

## 1. Depth-incompatible exponential algebraic graphs

Let \(P(T,X,Y)\in\mathbb Z[T,X,Y]\) be primitive irreducible over \(\mathbb Q\), of positive degrees \(D_X,D_Y\) in \(X,Y\). Write \(D_T=\deg_T P\), \(A=\max(2,\max|\operatorname{coeff}P|)\), and use the effective size budget
\[
 H_R=\log A+D_T\log(2R)+
              \log((D_T+1)(D_X+1)(D_Y+1)).
\tag{1}
\]
Write \(P(T,X,Y)=\sum_{j=0}^{D_Y}P_j(T,X)Y^j\), with missing coefficients interpreted as zero. Say that the graph is *depth-\(E\) compatible* if every \(P_j\) for \(0\le j<E\) is divisible by \(F(X)\) in \(\mathbb Q(T)[X]\).

**Theorem.** If \(P\) is not depth-\(E\) compatible and
\[
                        2\exp((1+dD_Y)H_R)<2^R,
\tag{2}
\]
then at most
\[
                         dD_T+(D_T+D_Y)^2
\tag{3}
\]
integer parameters \(r\in(R,2R]\) can admit any actual prime \(p\) of the stated depth with \(P(r,2^r,p)=0\). There is no starting cap on the prime height, no GRH, and no abc hypothesis. The assertion even counts all positive integer parameters in this dyad, not just primes or primitive-order cases.

In particular the size condition holds uniformly if \((1+dD_Y)H_R=o(R)\). Any finite or moving menu of such incompatible graphs is cleared outside the sum of the degree bounds (3). If that sum is \(o(R/\log R)\), this gives relative density-one clearance of actual primitive square owners on prime ranks; a fixed power saving in the sum gives summable exceptional prime-rank reciprocals.

To prove the theorem, let \(j<E\) be the first coefficient index for which \(F\nmid P_j\) over \(\mathbb Q(T)[X]\). Since \(F\) is monic integral, if \(F\mid P_i\) over \(\mathbb Q(T)[X]\) then the polynomial quotient is in \(\mathbb Z[T,X]\) (ordinary division by a monic polynomial has integer polynomial coefficients). Evaluating \(P(r,x,p)=0\) modulo \(p^{j+1}\) therefore gives
\[
                           p^j P_j(r,x)\equiv0\pmod{p^{j+1}}.
\]
In fact each term of index \(i<j\) has valuation at least \(E+i\ge j+1\) since \(p^E\mid F(x)\); each term of index \(i>j\) also has at least \(j+1\) powers of \(p\). Hence \(p\mid P_j(r,x)\).

The resultant \(\mathcal R(T)=\operatorname{Res}_X(F,P_j)\) is a nonzero integer polynomial: \(F\) is irreducible over \(\mathbb Q(T)[X]\) (irreducibility over \(\mathbb Q\) persists under adjoining an independent transcendental). Its Sylvester-matrix resultant identity lies over \(\mathbb Z[T,X]\), so after the specialization at \(r,x\) the two prime contacts imply \(p\mid\mathcal R(r)\), even if a leading coefficient drops under specialization. The product formula for the resultant is especially useful here because all \(d\) roots \(\zeta\) of \(F\) have modulus 1:
\[
 \mathcal R(T)=\prod_{F(\zeta)=0} P_j(T,\zeta),
 \qquad
 \deg_T\mathcal R\le dD_T,\qquad
 |\mathcal R(r)|\le e^{dH_R}.
\tag{4}
\]
The last bound follows directly by bounding each term of \(P_j(r,\zeta)\) by \(A(2R)^{D_T}\) and counting monomials. At most \(dD_T\) integer parameters have \(\mathcal R(r)=0\). For the remaining parameters,
\[
                              p\le e^{dH_R}.
\tag{5}
\]

Now write \(P(T,X,Y)=\sum_i A_i(T,Y)X^i\). Each integer coefficient evaluation obeys
\[
                     |A_i(r,p)|\le e^{(1+dD_Y)H_R}
\tag{6}
\]
by (1) and (5). Under (2), at \(x=2^r>1+e^{(1+dD_Y)H_R}\) a **nonzero** polynomial in \(X\) of integer coefficients bounded as in (6) cannot vanish: its nonzero leading coefficient has absolute value at least one, and the geometric sum of lower terms divided by its highest power of \(x\) is less than \(e^{(1+dD_Y)H_R}/(x-1)<1\). Thus \(P(r,x,p)=0\) forces
\[
                         A_i(r,p)=0\quad\text{for every }i.
\tag{7}
\]

The \(A_i\) have no nonconstant common factor over \(\mathbb Q[T,Y]\) because \(P\) is irreducible with positive \(X\)-degree. They also have none over \(\mathbb C[T,Y]\). For example, their \(Y\)-polynomial gcd over \(\mathbb Q(T)\) is 1 and its Bézout identity remains valid over \(\mathbb C(T)\), excluding any nonvertical common factor. A common vertical factor \(T-t_0\) would make every rational coefficient of every \(A_i\), viewed as a polynomial in \(Y\), vanish at \(t_0\); if any such polynomial is nonzero, \(t_0\) is algebraic and its minimal rational polynomial would divide all \(A_i\), contradiction. Therefore their common zeros in \(\mathbb C^2\) are finite. More explicitly, take one nonzero \(A_i\), factor it into irreducible complex curve components, and for each component \(G\) choose another \(A_j\) not divisible by \(G\). Bézout bounds their affine common points by \(\deg G\deg A_j\). Summing over those components bounds (7) by \((D_T+D_Y)^2\), since each \(A_i\) has total degree at most \(D_T+D_Y\). A nonzero constant coefficient simply makes (7) impossible. Combining with the resultant exceptions proves (3).

### Forced discriminant contact

For an actual rank-owner pair outside the finite count (3) in a low-complexity irreducible exponential graph, depth compatibility is necessary: its reduction modulo \(F(X)\) must vanish to order at least \(E\) at \(Y=0\). In particular it has \(D_Y\ge E\); otherwise all coefficients would be divisible by \(F\), contradicting irreducibility and positive \(Y\)-degree. Moreover
\[
            F(X)^{E-1}\mid \operatorname{Res}_Y(P,\partial P/\partial Y)
                    \quad\text{in }\mathbb Q(T)[X].
\tag{8}
\]
Indeed in the local DVR of \(\mathbb Q(T)[X]\) at the irreducible \(F\), reduce the Sylvester matrix of the \(Y\)-polynomials modulo \(F\). Both reduced polynomials are divisible by \(Y^{E-1}\), so the Sylvester linear map sending a pair of multiplier polynomials to their combination with \(P,\partial P/\partial Y\) has image in the subspace of polynomials with the first \(E-1\) coefficients zero. Its rank deficiency modulo \(F\) is at least \(E-1\). The determinant is divisible by \(F^{E-1}\) by elementary elimination over that DVR (or Smith normal form), with no degree-stability requirement on reduction. The resultant itself is nonzero because \(P\) is irreducible and primitive as a \(Y\)-polynomial over the fraction field, in characteristic zero. If its leading \(Y\)-coefficient is a unit at \(F\), the same divisibility holds for the discriminant itself. This is a condition of cyclotomic multiple-root contact; without extra normalization hypotheses it need not mean ramification of a unique branch as opposed to a collision of different branches.

In particular a graph whose \(Y\)-resultant is prime to \(F\) is always incompatible at square depth and is eliminated by the theorem. For depth \(E>D_Y\) every such irreducible graph is incompatible.

## 2. Sharper pointwise rational graph version

For rational graphs one can also bound the exceptions by the coefficient rank-degree alone, with no Hilbert irreducibility. Let nonzero \(U,V\in\mathbb Z[T,X]\) be coprime over \(\mathbb Q(T)[X]\), and suppose
\[
                    p=U(r,x)/V(r,x),\qquad V(r,x)\ne0,
                    \qquad p^2\mid F(x).
\tag{9}
\]
Use common degree bounds \(D_T,D_X\) for the two polynomials and maximum coefficient magnitude \(A\ge2\), putting \(H=\log A+D_T\log(2R)+\log((D_T+1)(D_X+1))\). Assume \(H=o(R)\) as the dyads grow (fixed \(d\)).

If \(F\nmid U\), then \(p\mid U(r,x)\) and \(F(x)\) give \(p\mid\operatorname{Res}_X(F,U)(r)\). If \(F\mid U\), long division by monic \(F\) gives \(U=F U_1\) integrally, hence \(p V(r,x)=F(x)U_1(r,x)\) and \(p^2\mid F(x)\) force \(p\mid V(r,x)\). Since \(F\nmid V\) by the assumed coprimality, \(p\mid\operatorname{Res}_X(F,V)(r)\). In either case this is a nonzero resultant over \(\mathbb Z[T]\) of degree \(\le dD_T\) with magnitude at \(r\) at most \(e^{dH}\) as in (4). Outside its at most \(dD_T\) exceptional integer roots we have \(p\le e^{dH}\).

Let \(u(T),v(T)\) be the leading coefficients in \(X\), and let the corresponding degrees be \(m,n\). Outside their combined at most \(2D_T\) integer roots, actual leading powers are preserved at \(r\). Each evaluated coefficient has magnitude at most \(e^H\), while nonzero leading integer coefficients have magnitude at least one. At \(x=2^r\),
\[
        \frac{U(r,x)}{V(r,x)}
         =\frac{u(r)}{v(r)}x^{m-n}(1+\epsilon_r),
               \qquad |\epsilon_r|\ll e^H/x.
\tag{10}
\]
This follows by the geometric bound for all terms below each leading power and a quotient with denominator relative error below \(1/2\). Absolute values are valid for either sign of the integer coefficients. If \(m>n\), (10) gives \(|p|\gg e^{-H}x>e^{dH}\), contradiction for large \(R\). If \(m<n\), it gives \(|p|\ll e^H/x<1\), also impossible. Thus \(m=n\); (10) bounds \(|p-u(r)/v(r)|\ll e^{2H}/x<e^{-H}\). A nonzero difference between an integer and \(u(r)/v(r)\) has magnitude at least \(1/|v(r)|\ge e^{-H}\). Hence equality is exact.

If \(U/V\) genuinely depends on \(X\) over \(\mathbb Q(T)\), then \(W(T,X)=v(T)U(T,X)-u(T)V(T,X)\) is nonzero. Every tested rank now satisfies \(W(r,x)=0\). Outside the at most \(2D_T\) roots of its nonzero leading \(X\)-coefficient, leading domination forbids this because its evaluated coefficients have magnitudes at most \(2e^{2H}\) and \(x>1+2e^{2H}\). This proves at most
\[
                             (d+4)D_T
\tag{11}
\]
rank exceptions for any such genuinely \(X\)-dependent rational graph, for sufficiently large \(R\) with \(H=o(R)\). There is no restriction on \(D_X\) except through the logarithmic budget \(H\); in particular the resultant's magnitude control uses unit-circle roots and not the value \(X=2^r\). If \(U/V\) is already independent of \(X\), its true rank graph is handled by the previous rational screen. The forced denominator divisibility in the case \(F\mid U\) is where square depth, rather than ordinary primality, is used.

These rational and nonlinear restrictions are substantially stronger than simply insisting that the prime size be small enough for a conventional sieve: the resultant first forces a small prime from any incompatible graph, then the actual exponential input makes a genuine algebraic relation impossible outside a bounded-dimensional coefficient locus.

## 3. Consequence for low-complexity programs with the exponential input freely supplied

The [arithmetic program complexity theorem](fermat-arithmetic-program-complexity-sieve.md) allowed a rank input and bounded operations, radicals and literals. Now even supply **both** \(T=r\) and \(X=2^r\) as free inputs. Let its fixed operation alphabet and constants be as there, with length bound \(L\), literal bit budget \(B\), maximal power/radical exponent \(M\), and \(H_0=\max(3,M)\). Every valid program output on an actual repeated primitive owner still has a monic finite free-algebra construction over \(\mathbb Z[T,X]\) (instead of \(\mathbb Z[T]\)), using the same radical numerator-denominator transformation and determinant regularization. Its nonzero relation \(Q(T,X,Y)\) has \(Y\)-degree \(\le N=M^L\) and \(T,X\)-degrees \(\le N H_0^L\), by the same growth bound on complex branches now with \(\max(B_*,|t|,|x|)\) as base. Coefficient log height is \(O(NH_0^L\log(2B_*))\) by Cauchy's estimate in the unit bidisc. The determinant regularization remains valid at any specialization \((T,X)=(r,2^r)\), including degenerate branches.

Factoring \(Q\) into primitive irreducibles over \(\mathbb Q\) gives degrees of any factor bounded by the corresponding input degrees. A uniform polynomial-factor height estimate follows from the multivariate Kronecker substitution with radix \(1+\max(\deg_T Q,\deg_X Q,\deg_Y Q)\) and the same Mahler bound used in the bivariate case. Here its univariate degree is bounded by a polynomial in the three degrees (at worst a constant times their maximum cubed), sufficient for all budgets below. The number of nonconstant factors is at most the total degree of \(Q\). The program count is unchanged except for one extra free input, which does not change its asymptotic logarithmic bound.

If the desired actual output is \(k\) rather than \(p\), append the arithmetic operations computing \(p=1+C T k\), using the fixed constant \(C\) (or generating it once by fixed additional operations). This costs \(O_s(1)\) additional instructions and a fixed number of literal bits. Strict complexity margins absorb that cost. Thus it is enough to consider a square owner output \(p\).

Take the long-program budgets of Theorem A:
\[
 L\le c\log R/\log\log R,\quad
 B\le b\log R,\quad 2c+b\log2<1/2.
\tag{12}
\]
The program count is \(R^{2c+b\log2+o(1)}\), and all factor degrees, log heights and counts per program are \(R^{o(1)}\). Each irreducible factor after specialization is handled as follows:

* **No \(Y\)-dependence:** a nonzero polynomial in \(T,X\) cannot vanish at \(r,2^r\) outside the zeros of its nonzero leading \(X\)-coefficient, by integer leading domination with these size budgets. Pure \(T\)-factors similarly cost at most their degree in \(T\). Thus at most \(R^{o(1)}\) exceptional ranks per program here.
* **No \(X\)-dependence, \(Y\)-degree at least two:** use the unconditional [effective nonlinear graph theorem](fermat-nonlinear-algebraic-graph-sieve.md), giving \(R^{1/2+o(1)}\) exceptions per program. Rank-only linear factors are not excluded at this long-program budget.
* **Positive \(X,Y\)-degrees, depth-\(E\) incompatible:** the theorem (1)–(3) applies to all these factors, uniformly even for varying actual depth \(E\), giving \(R^{o(1)}\) rank exceptions per program. Indeed \((1+d D_Y)H_R=R^{o(1)}=o(R)\). One can union bound over the incompatible factors at baseline depth two, or retain higher-depth exponents by using the first offending coefficient index in each irreducible factor: the same rank count applies to any actual depth exceeding that index.
* **Positive \(X,Y\)-degrees, depth compatible:** only these exponential-dependent factors remain. They must satisfy the first-\(E\)-coefficient divisibility and resultant contact (8), in particular \(D_Y\ge E\).

Consequently outside a summable-prime-rank exceptional family of size \(R^{1/2+2c+b\log 2+o(1)}\), **every valid short-program representation of an actual square owner from \(r\) and \(2^r\) is either a rank-only rational branch or a genuinely exponential algebraic branch having the cyclotomic multiplicity required by its true depth**. The same applies to its residual index, after the fixed extra operations just noted. No GRH is used in this dichotomy. If the program uses rational operations and powers only, no radicals, its finite free-algebra rank is one and the nonzero determinant relation has \(Y\)-degree at most one. Hence no X-dependent irreducible factor can be depth compatible at square depth; genuine exponential dependence is entirely eliminated outside this exceptional set.

At the shorter GRH budgets of Theorem B, all rank-only rational factors are removed by its rational graph sieve. At the ultra-short unconditional budgets of §4, they are removed effectively even without GRH. To see that the size estimates for the latter still apply, bound a rank-only factor using any nonzero \(X\)-coefficient of \(Q\), a bivariate polynomial in \(T,Y\) divisible by this factor over \(\mathbb Q[T,Y]\) and having coefficient log height at most that of \(Q\). The old bivariate Kronecker bound gives \(O(N^2H_0^L\log(2B_*))\) factor log height, exactly as in the one-input proof, rather than the larger trivariate bound. Thus with rational-only programs at these shorter budgets, **no actual primitive square owner or its residual index can be output at all, even when \(2^r\) is supplied freely**. General programs with radicals still require a depth-compatible branch and remain outside this complete exclusion.

The unresolved alternatives are these genuine depth-compatible exponential algebraic relations and, more generally, entirely unstructured high-index native-depth-two Wieferich primes. No fixed-shift squarefree-infinitude claim is made.
