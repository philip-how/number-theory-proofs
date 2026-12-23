# Exact full-factorial principal-unit relation lattice for simultaneous actual cofactors

AI-assisted proof note, 23 December 2026. Elementary exact congruences and polynomial-module reduction; no abc or square-owner distribution theorem for the lattice results. These are restrictions on products of actual owner–cofactor pairs, not an exclusion of arbitrary isolated square owners. Neither remaining fixed-shift case of Erdős #1102 is solved.

## 1. Statement

Take distinct fixed nonzero signed integers \(c_1,\ldots,c_h\). Put
\[
 L=\operatorname{lcm}(|c_1|,\ldots,|c_h|),\quad F=n!/L,\quad d_i=L/c_i,\quad R_i=(n!+c_i)/c_i=1+d_iF .
\]
For sufficiently large \(n\), \(F\) is an integer multiple of \(4\). The \(d_i\) are distinct nonzero signed integers with \(\gcd_i|d_i|=1\). All \(R_i\) are nonzero units modulo every power of \(F\). Rational congruences at a modulus are understood through denominators prime to that modulus.

If a genuine exterior square owner \(p_i^2\mid n!+c_i\), \(p_i>n\), is chosen, set \(s_i=\operatorname{sgn}(c_i)\) and \(Q_i=(n!+c_i)/(|c_i|p_i^2)\). Then \(Q_i\) is a positive integer and **exactly** \(R_i=s_i p_i^2 Q_i\). More generally one can remove any actual exterior divisor in place of \(p_i^2\), or leave the owner factor equal to 1. All the lattice statements below concern the exact paired product of the owner and quotient factors, not quotient factors in isolation.

For integer \(t\ge1\) define the full-rank lattice
\[
 \Lambda_t(F)=\{a\in\mathbb Z^h:\ \prod_i R_i^{a_i}\equiv1\pmod{F^t}\}.
\]
Let \(\lambda_1\le\cdots\le\lambda_h\) denote its successive minima in the sup norm (the smallest radius containing \(j\) linearly independent lattice vectors). Define
\[
 f_i(X)=\log(1+d_iX)/X\in\mathbb Q[[X]],\qquad
 \mathcal K_t=\left\{A\in\mathbb Q[X]^h:\sum_i A_i(X) f_i(X)\equiv0\pmod{X^{t-1}}\right\}.
\]
Here \(t=1\) means the unrestricted polynomial module.

**Theorem.** There is a polynomial basis \(B_1,\ldots,B_h\) of \(\mathcal K_t\) with linearly independent leading coefficient vectors. If \(\mu_1\le\cdots\le\mu_h\) are its sorted column degrees (maximum degree of the coordinates), then
\[
 \sum_j\mu_j=t-1,\qquad
 \boxed{\lambda_j(\Lambda_t(F))\asymp_{\mathbf d,t} F^{\mu_j}\quad(1\le j\le h).}\tag{1}
\]
The degree profile consists of finite rational-linear-algebra invariants depending on the fixed shift menu and depth only; all constants are independent of \(n\). More precisely an explicitly calculable fixed positive integer \(K\) makes the evaluated columns \(K B_j(F)\) actual relation vectors generating a sublattice of \(\Lambda_t(F)\) of index exactly \(K^h\) for every sufficiently large \(n\).

The smallest exponent \(\mu_1\) equals the least polynomial degree \(r\ge0\) for which a nonzero polynomial vector satisfies
\[
 \sum_i A_i(X)\log(1+d_i X)=O(X^t).
\]
In particular,
\[
 \left\lfloor\frac{t}{h+1}\right\rfloor\le \mu_1\le
 \left\lfloor\frac{t-1}{h}\right\rfloor.\tag{2}
\]
For \(1\le t\le h+1\) the spectrum is explicit: \(h-t+1\) zero degrees and \(t-1\) degrees equal to one. Thus exceeding the first \(h\) exact formal moment cancellations has actual shortest-relation cost comparable to the entire \(F\). The module algorithm determines all larger depth spectra exactly.

## 2. Full prime-power congruence lifting, including 2

Write \(b_q=v_q(F)\) for each prime factor \(q\mid F\). The \(q\)-adic logarithm converges and is additive on \(1+q^{b_q}\mathbb Z_q\). Because \(b_2\ge2\), it is isometric there: \(v_q(\log G)=v_q(G-1)\) for \(G\ne1\). Indeed when \(v=v_q(G-1)\ge1\) for odd \(q\) or \(v\ge2\) for \(q=2\), each higher log term has valuation \(mv-v_q(m)>v\) for \(m\ge2\). Additivity holds by the formal logarithm identity on convergent series and includes inversion for negative exponents.

Use one integer \(D=(2t)!\) simultaneously at every prime. If \(m\le2t\), then \(D/m\) is integral. If \(m>2t\) and \(k\ge m\), then \((k-t)b_q\ge m-t>m/2\ge v_q(m)\). Consequently a term of degree \(k\ge t\), denominator \(m\le k\), and an integral numerator, multiplied by \(D\) and evaluated at \(F\), has valuation at least \(t b_q\). This clears the entire infinite logarithmic tail, including primes dividing the Taylor denominators.

If \(A\in\mathcal K_t\) and \(E\) is an integer clearing all its polynomial coefficients, the series \(\sum_i E A_i(X)\log(1+d_iX)\) vanishes through degree \(t-1\). A coefficient of degree \(k\) is a sum of integer multiples of \((-1)^{m-1}d_i^m/m\), \(m\le k\). Tail clearance gives
\[
 \sum_i DE A_i(F)\log(1+d_iF)\equiv0\pmod{q^{t b_q}}
\]
at every \(q\mid F\). Isometry applied to the unit product then proves \(DE A(F)\in\Lambda_t(F)\). The assertion is also trivial if that product is exactly 1.

Conversely, for any integral \(a\in\Lambda_t(F)\), the logarithm of its unit product vanishes modulo each \(q^{t b_q}\). Subtract the cleared tail and divide by \(F\). Writing \(M_m(a)=\sum_i a_i d_i^m\), recombine the divisibilities at all \(q\mid F\) to get the exact **integer** congruence
\[
 \boxed{F^{t-1}\mid
 \sum_{m=1}^{t-1}(-1)^{m-1}(D/m)F^{m-1} M_m(a).}\tag{3}
\]
There is no loss even at 2 or the factors of \(D\).

## 3. Exact lattice index

At each \(q\mid F\), the principal-unit kernel of reduction modulo \(q^{b_q}\) from modulus \(q^{t b_q}\) has order \(q^{(t-1)b_q}\). Because \(\gcd_i|d_i|=1\), choose \(i\) with \(q\nmid d_i\). The exact valuation \(v_q(R_i-1)=b_q\) and elementary lifting-the-exponent for odd \(q\), or for \(q=2,\ b_q\ge2\), give \(R_i\) order \(q^{(t-1)b_q}\) there. Hence the subgroup generated by all \(R_i\) projects surjectively to this kernel. The local orders are powers of distinct primes. The order of the global generated subgroup divides their product and is divisible by each local order, so it equals the product. The first isomorphism theorem and CRT now give
\[
 [\mathbb Z^h:\Lambda_t(F)]=F^{t-1}.\tag{4}
\]
No ordinary multiplicative independence assumption was used.

## 4. Reduced polynomial basis, bounded evaluation index, and minima

For \(t\ge2\), \(f_1\) has nonzero constant \(d_1\), so it is invertible modulo \(X^{t-1}\). Choose the polynomial \(g_i\) of degree below \(t-1\) representing \(f_i/f_1\) there for \(2\le i\le h\). Then \(\mathcal K_t\) consists exactly of vectors satisfying
\[
 A_1+\sum_{i\ge2}g_i A_i\equiv0\bmod X^{t-1}.
\]
An explicit module basis is \(X^{t-1}e_1\), and \(e_i-g_i e_1\) for \(2\le i\le h\). Its determinant is \(X^{t-1}\). For \(t=1\) use the standard coordinate basis.

Here is a terminating elementary reduction. If the current leading coefficient vectors \(\ell_i\) of basis columns \(B_i\) are dependent over \(\mathbb Q\), choose a nonzero relation \(\sum_i\gamma_i\ell_i=0\). Pick a nonzero \(\gamma_j\) with maximum column degree among the indices with nonzero coefficient, and replace \(B_j\) by
\[
 B_j+\sum_{i\ne j,\,\gamma_i\ne0}
       (\gamma_i/\gamma_j)X^{\deg B_j-\deg B_i}B_i .
\]
This invertible polynomial column operation preserves the determinant. It cancels the leading coefficient of \(B_j\), and the new column is nonzero by independence of the basis. Thus the sum of the nonnegative column degrees strictly decreases. At termination the leading vectors are independent, so the determinant degree equals the sum of the column degrees by its nonzero top coefficient. The determinant is still \(X^{t-1}\), up to sign if columns were subsequently sorted. This proves \(\sum_j\mu_j=t-1\).

Take \(E\) clearing all reduced basis coefficients and \(K=DE\). Section 2 proves that each \(K B_j(F)\in\Lambda_t(F)\). The evaluated determinant has absolute value \(K^h F^{t-1}\), so all these vectors are independent and (4) proves their exact sublattice index \(K^h\). Their sup norms are at most \(C F^{\mu_j}\) for a fixed \(C\). In the sorted order they give \(\lambda_j\le C F^{\mu_j}\).

For the reverse bound choose successively independent vectors of \(\Lambda_t(F)\) with norms \(\le\lambda_j\) in increasing order of radii: at radius \(\lambda_j\) the available span has dimension at least \(j\). Their determinant is a nonzero integer multiple of the full lattice index (4). Hadamard therefore gives
\(\prod_j\lambda_j\ge h^{-h/2}F^{t-1}\).
Divide this lower bound by the upper bounds for the other minima and use the sum of degrees to get
\(\lambda_j\ge h^{-h/2}C^{-(h-1)}F^{\mu_j}\).
This proves (1).

Finally the basis has predictable degree: the degree of any nonzero \(\sum_i C_i(X)B_i(X)\), for polynomial \(C_i\), equals \(\max_i(\deg C_i+\mu_i)\), with zero \(C_i\) omitted. The leading vectors of the terms at that maximal degree cannot cancel. Thus the rank over \(\mathbb Q(X)\) of the polynomial relation vectors of degrees at most \(r\) equals the number of basis degrees \(\le r\). This proves invariance of the spectrum and the characterization of \(\mu_1\).

## 5. Bounds and low-depth spectrum

A nonzero vector of polynomials \(A_i\) with degrees at most \(r\) gives an analytic function \(H(X)=\sum_i A_i(X)\log(1+d_iX)\) near zero. Differentiate \(r+1\) times. Every term becomes rational with only possible pole \(-1/d_i\) of order at most \(r+1\). If \(A_i\ne0\), expand it in powers \((X+1/d_i)^j\), \(0\le j\le r\). Differentiating each such monomial times its logarithm \(r+1\) times gives a nonzero pole of distinct order \(r+1-j\). At least one pole remains at that point; the distinct \(d_i\) have distinct poles. Hence \(H^{(r+1)}\ne0\). At infinity every differentiated term is \(O(1/X)\), so the numerator over the common denominator \(\prod_i(1+d_iX)^{r+1}\) is nonzero of degree at most \(h(r+1)-1\). As the denominator is nonzero at zero, if \(H\) has vanishing order \(k\ge r+1\), then \(k-r-1\le h(r+1)-1\); if \(k<r+1\) the conclusion is trivial. Thus \(k\le(h+1)(r+1)-1\).

There is no nonzero combination of degree \(r\) with order \(\ge t\) when \(t\ge(h+1)(r+1)\), proving the lower bound of (2). For the upper bound, there are \(h(r+1)\) unknown coefficients and at most \(t-1\) homogeneous linear conditions. At \(r=\lfloor(t-1)/h\rfloor\) the unknown count is strictly larger, so a nonzero solution exists.

When \(t-1\le h\), the degree-zero relation space consists of the \(t-1\) moment conditions \(\sum_i a_i d_i^m=0,\ 1\le m\le t-1\). Its dimension is \(h-t+1\), by the rectangular Vandermonde matrix for distinct nonzero \(d_i\). By predictable degree, exactly that many basis degrees are zero. The remaining \(t-1\) positive integer degrees all equal one by their sum. This includes \(t=1\).

## 6. Explicit growing-menu screening and ordinary global independence

For a moving menu of distinct nonzero signed integers \(d_i\) with gcd 1, suppose \(F\) is a positive multiple of 4 and let \(B=\max(1,\max|d_i|)\). Let \(A\ge1\) bound all absolute integer weights. If \(t\ge2\) and
\[
             (2t)!\, h A B^{t-1}< F/4,\tag{5}
\]
the integer in (3) has absolute value less than \(F^{t-1}\), since all its coefficients have absolute value below \(F/4\). It is zero. Successively reducing modulo \(F\) and dividing by \(F\) forces every coefficient to vanish. Hence
\[
 \prod_i R_i^{a_i}\equiv1\bmod F^t
 \quad\Longleftrightarrow\quad M_1(a)=\cdots=M_{t-1}(a)=0.\tag{6}
\]
For sufficiency, the integer formal series \(\prod (1+d_i X)^{a_i}\), also for negative exponents, has logarithm vanishing to order \(t\); it is therefore \(1\bmod X^t\) as a formal series. Evaluating at \(F\) in each local ring gives the congruence with no multiplier.

If \(h(\log(2h)+\log(2B))=o(\log F)\), (5) with \(t=h+1\) and \(A=F^{1-\epsilon}\) holds for every fixed \(\epsilon>0\). The square \(h\times h\) Vandermonde then excludes every nonzero relation below that weight. Pigeonhole in the full principal-unit kernel (4) of size \(F^h\) gives a nonzero relation of sup norm at most \(F\), since \((F+1)^h>F^h\). For every \(k\le h\), choose the first \(k\) columns of the moment matrix and take the signed cofactors of its last row. These annihilate the first \(k-1\) moments and give a nonzero last moment by the determinant. Their integer heights are \(\exp(O(h^2\log(2B)+h\log(2h)))\), by bounding each entry by \(B^h\) and expanding determinants. Under the stronger condition \(h^2\log(2B)+h\log(2h)=o(\log F)\), these weights satisfy (5) uniformly for \(t=k+1\); thus they realize exact composite-modulus depths \(k\) (congruence modulo \(F^k\) but not \(F^{k+1}\)).

A separate elementary global multiplicative-independence criterion gives nonidentity even for the pigeonhole vectors. Suppose signed integers \(u_i\) have \(X_i=|u_i|>1\) and \(\gcd(X_i,X_j)\le G\) for all distinct \(i,j\). Let \(T=\prod_i u_i^{a_i}\) for a nonzero integral vector, and take \(i\) of maximal absolute coefficient \(A=|a_i|>0\). At any prime \(\ell\), put \(v_j=v_\ell(X_j)\). If some \(v_j\ge v_i\) for \(j\ne i\), the sum of the minima \(\sum_{j\ne i}\min(v_i,v_j)\) is at least \(v_i\). Otherwise all these minima equal \(v_j\), and \(A v_i\le |v_\ell(T)|+A\sum_{j\ne i}v_j\). In both cases
\[
 A\left(v_i-\sum_{j\ne i}\min(v_i,v_j)\right)\le |v_\ell(T)|.
\]
Sum prime log weights, and write \(\mathcal H(T)=\log\max(|\operatorname{num}T|,\operatorname{den}T)\) for the rational logarithmic height in lowest terms. The sum of absolute prime valuations is \(\log|\operatorname{num}T|+\log\operatorname{den}T\le2\mathcal H(T)\). Thus
\[
 2\mathcal H(T)\ge A\left(\log X_i-\sum_{j\ne i}\log\gcd(X_i,X_j)\right)
       \ge A(\log X_i-(h-1)\log G).\tag{7}
\]
If each \(X_i>G^{h-1}\), no nonzero vector gives \(T=\pm1\).

For \(R_i=1+d_iF\), the exact identity \(d_jR_i-d_iR_j=d_j-d_i\) gives \(\gcd(|R_i|,|R_j|)\le|d_i-d_j|\le2B\). Under \(h\log(2B)=o(\log F)\), (7) proves every nonzero vector yields a nonunit rational product of \(R_i\), with \(\mathcal H(T)\ge(1/2-o(1))A\log F\). The same elementary bound applies separately to the actual quotient factors \(Q_i\), since each divides \(|R_i|\) and their gcds divide the same differences. For polynomial-height genuine square owners \(p_i\le n^C\), and any moving shift menu with \(L\mid n!\), \(h\log(2B)=o(\log F)\), and \(\log n=o(\log F)\), each \(\log Q_i=(1-o(1))\log F\) uniformly. The full quotient family therefore has the same unbounded-coefficient height lower bound and exact multiplicative independence. For a fixed shift menu, the earlier [checked rational abc radical-deficit bound](factorial-radical-deficit-checked-abc.md) gives \(\log p_i=o(\log F)\) for every exterior repeated prime and the same conclusion at unrestricted owner heights, conditional only on that explicitly named checked input. No such height equality is asserted for arbitrary moving shifts without uniform control.

The paired lattice is a global exact constraint on all actual owner–quotient products, using the full factorial integer and all powers of it. It is not just a collection of congruences at finitely many small primes. Its structure does not distinguish how each \(R_i\) factors, so it does not exclude unrestricted isolated square factors.

## 7. Exact finite checks

The [rational-arithmetic checker](../checks/factorial-full-unit-lattice.cjs) implements the explicit triangular basis, exact leading-vector linear dependence, degree reduction, formal coefficient checks, and integral evaluation modulo \(F^t\) by BigInt modular exponentiation, including negative weights. It ran 1,260 exact evaluated-column congruence checks: six distinct gcd-one signed or unsigned menus, \(1\le t\le15\), and four composite values \(F=4,12,120,5040\). All degree sums, formal coefficient checks, and actual-unit congruences passed. For example, with \(\mathbf d=(6,3,2)\), \(t=8\) the computed degrees are \((2,2,3)\); with \(\mathbf d=(6,-6,3,-3,2,-2)\), \(t=13\) all six degrees equal 2. Empirically all six tested menus had only degrees \(\lfloor(t-1)/h\rfloor\) and \(\lceil(t-1)/h\rceil\). No universal balanced-degree claim is made; the finite module algorithm, not the experiments, determines the exact profile in (1).

## 8. Balanced profile through the second complete depth range (all distinct real nonzero directions)

The balanced degree profile can be proved explicitly for \(h+1\le t\le 2h+1\), including signed menus. The argument works for distinct nonzero **real** \(d_i\) at the formal rank step; the lattice application has integer \(d_i\).

Consider the \(2h\) coefficient rows of degrees \(1,\ldots,2h\) of the \(2h\) series
\(\log(1+d_iX)\) and \(X\log(1+d_iX)\), \(1\le i\le h\). We claim the square matrix is nonsingular.

Otherwise take a nonzero left-kernel vector, absorb the alternating signs in the logarithm coefficients, and write it as \(v_0,\ldots,v_{2h-1}\). The columns of the first and second types express respectively that the two polynomials
\[
 P_0(x)=\sum_{k=0}^{2h-1}\frac{v_k}{k+1}x^{k+1},
 \qquad
 P_1(x)=\sum_{k=1}^{2h-1}\frac{v_k}{k}x^k
\]
both vanish at every \(d_i\). Both also vanish at 0. Their differential relation is
\(P_0'(x)=v_0+xP_1'(x)\).
The polynomial \(P_1\) cannot vanish identically: otherwise all \(v_k=0\) for \(k\ge1\), and \(P_0=v_0x\) at any nonzero \(d_i\) forces \(v_0=0\).

Order the \(h+1\) distinct real nodes \(d_i,0\). On each of the \(h\) intervals \(I\) between consecutive nodes, integrate the differential relation and use \(P_0=P_1=0\) at both endpoints. Integration by parts gives
\[
                 \int_I P_1(x)\,dx = v_0 |I|. \tag{8}
\]
If the vector is complex, a nonzero real or imaginary part is a nonzero real kernel vector, since the original matrix is real. So we may use signs. If \(v_0=0\), the nonzero real polynomial \(P_1\) must take both signs on every interval (it cannot vanish identically on a nonempty interval), giving at least one interior zero in every interval besides the \(h+1\) node zeros. This is at least \(2h+1\) distinct zeros. If \(v_0\ne0\), select one point of the sign of \(v_0\) inside each interval using (8). Between two successive selected points there is a node zero. Their signs are equal, so the total multiplicity of zeros between them is even and at least two. The two extreme nodes are further zeros not counted in those gaps. Thus there are at least \(2(h-1)+2=2h\) zeros counted with multiplicity. Both cases contradict \(\deg P_1\le2h-1\). The coefficient matrix is nonsingular.

At \(t=2h+1\), this excludes every nonzero formal relation of degree at most one; every reduced basis degree is at least 2. Their sum is \(2h\), so all \(h\) degrees are exactly 2. For \(h+1\le t\le2h+1\), nesting \(\mathcal K_{2h+1}\subseteq \mathcal K_t\subseteq\mathcal K_{h+1}\) and the predictable-degree rank characterization show that the minimum degree is at least 1 and the maximum at most 2. The sum of degrees now determines all multiplicities: exactly \(t-h-1\) degrees equal 2, and \(2h+1-t\) equal 1. In combination with Section 5, the balanced profile is therefore universal **through \(t=2h+1\)**, and the lattice minima in that whole range are specified by (1). Larger depths still use the exact finite module reduction; no universal closed formula is asserted there.

## 9. Exact balanced profile at every depth for two directions

For \(h=2\) the balanced profile is universal at **all** depths:
\[
 \mu_1=\left\lfloor\frac{t-1}{2}\right\rfloor,\qquad
 \mu_2=\left\lceil\frac{t-1}{2}\right\rceil.
\]
This also holds for every pair of distinct nonzero real directions at the formal rank step.

Order the three nodes \(\{0,d_1,d_2\}\) as \(a<b<c\), and set \(z=-1/X\). The two logarithms \(\log(1-d_i/z)\) become, by a constant invertible real basis change, the two Cauchy transforms
\[
 f_1(z)=\int_a^b\frac{du}{z-u},\qquad
 f_2(z)=\int_b^c\frac{dv}{z-v}.
\]
Indeed \(-\log(1-d_i/z)=\int_0^{d_i}du/(z-u)\); each consecutive interval is a signed difference of these integrals. Put \(R=f_2/f_1\). The function \(f_1\) does not vanish off \([a,b]\): in the upper and lower half-planes its imaginary part has strict sign, and on the real complement the integrand has constant strict sign. For \(z=x+iy\) with \(y>0\),
\[
 \operatorname{Im}(f_2(z)\overline{f_1(z)})
 =\int_a^b\int_b^c
 \frac{y(u-v)}{|z-u|^2|z-v|^2}\,dv\,du<0.
\]
Hence \(R\) has strictly negative imaginary part in the upper half-plane. It has a real limit \(C=(c-b)/(b-a)\) at infinity. The standard Herglotz representation theorem (in its negative-imaginary-part convention) gives a positive measure supported on \([a,c]\) such that
\[
                    R(z)=C+\int_a^c\frac{d\sigma(x)}{z-x}.
\]
For completeness, one can derive this special representation without invoking that theorem. Write \(f_1=\log((z-a)/(z-b))\) and \(f_2=\log((z-b)/(z-c))\), with the branches fixed by the integrals. The ratio is bounded near \(a,b\), tending respectively to \(0,-1\); its absolute value near \(c\) is \(O(1+|\log|z-c||)\). It is analytic off the slit \([a,c]\) and has the expansion \(R=C+O(1/z)\). Cauchy's integral formula applied around the slit therefore gives
\[
 d\sigma(x)=-\frac{1}{\pi}\operatorname{Im}R(x+i0)\,dx.
\]
The endpoint circles contribute zero by the displayed growth bounds. Positivity follows from the strict upper-half-plane sign and boundary limits. On the open interval \((b,c)\), \(f_1(x)>0\) and \(\operatorname{Im}f_2(x+i0)=-\pi\), so the density there is \(1/f_1(x)>0\). In particular \(\sigma\) is finite and has infinite support.

Suppose now a formal relation of degree at most \(r\ge0\) exists at depth \(t=2r+3\). It means
\[
 \sum_{i=1}^2 A_i(X)\log(1+d_iX)=O(X^{2r+3}),
 \qquad \deg A_i\le r.
\]
Multiply its transformed expression by \(z^r\), using the invertible constant basis change above. This produces polynomials \(P_1,P_2\) of degree at most \(r\), not both zero, with \(P_1f_1+P_2f_2=O(z^{-r-3})\). Since \(f_1=(b-a)/z+O(z^{-2})\),
\[
                     P_1(z)+P_2(z)R(z)=O(z^{-r-2}).
\]
For each \(x\), the difference quotient \((P_2(z)-P_2(x))/(z-x)\) is a polynomial in \(z\). Thus \(P_2(z)R(z)\) splits into a polynomial and \(\int_a^c P_2(x)/(z-x)\,d\sigma(x)\). The latter is \(O(z^{-1})\), so the polynomial part of the preceding equation must vanish. Expanding at infinity forces
\[
                   \int_a^c x^j P_2(x)\,d\sigma(x)=0
                         \qquad(0\le j\le r).
\]
Taking the linear combination with the conjugate coefficients of \(P_2\) yields \(\int |P_2|^2\,d\sigma=0\). Infinite support gives \(P_2=0\), and then \(P_1=0\), a contradiction.

This rules out degree at most \(r\) at \(t=2r+3\); the sum-of-degrees formula forces both degrees to be \(r+1\). At depth 1 both degrees are zero. Nested modules and the predictable-degree rank formula give the intervening two degrees between \(r\) and \(r+1\), with their sum \(2r+1\), at each even depth \(t=2r+2\). The assertion follows. In the integer gcd-one application, the successive minima thus have these exact powers of \(F\) for every fixed depth, even with opposite signs. This is still a relation-lattice result and not an exterior singleton-square exclusion.
