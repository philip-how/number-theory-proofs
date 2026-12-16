# Quadratic roots modulo prime squares near short rational approximations

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

Fix a positive integer \(D\). For \(P\) large, let \(B,H\ge1\). The number of primes \(P<p\le2P\) for which some root \(x^2\equiv-D\bmod p^2\) has
\[
 1\le b\le B,\qquad |b x-a p^2|\le P H
\]
for integers \(a,b\), is
\[
 \ll_D B H+H^2.
\]
The bound can be replaced by the trivial prime count when it is larger. A doubled root \(2^j x\) can use the same result with \(B\) replaced by \(2^jB\). The proof depends on the actual square lift, not just the existence of a root modulo \(p\).

## The norm lattice

Exclude the finitely many primes dividing \(2D\) and any bounded norm constants below. The lattice
\[
 \mathcal L_x=\{(r,b)\in\mathbb Z^2:r\equiv b x\bmod p^2\}
\]
has determinant \(p^2\), and every norm \(r^2+D b^2\) is a multiple of \(p^2\). Minkowski in an ellipse gives a nonzero \(z_0=r_0+b_0\sqrt{-D}\) of norm \(k p^2\), with \(1\le k\ll_D1\). Both \(z_0\) and \(\sqrt{-D}z_0\) belong to the lattice; the determinant of their coordinate vectors is \(k p^2\), so their sublattice has index \(k\). Every element \(z=r+b\sqrt{-D}\) can therefore be written \(z=(u+v\sqrt{-D})z_0\) with \(u,v\in k^{-1}\mathbb Z\).

It is enough to consider \(B\le P H\). If \(B>P H\), the asserted bound is larger than \(P\). The given rational approximation yields such a vector with \(r=b x-a p^2\), \(0<b\le B\), \(|r|\le P H\). Since \(|z_0|\asymp_D P\), its coefficients satisfy \(|u|+|v|\ll_D H\), and are not both zero.

## Turning each strip into a primitive lattice count

In \(K=\mathbb Q(\sqrt{-D})\), reduction at one prime \(\mathfrak p\mid p\) sends \(\sqrt{-D}\) to \(-x\bmod p^2\). Thus \((z_0)=\mathfrak p^2\mathfrak a\), with \(\mathfrak a\) an integral ideal of bounded norm \(k\). This remains true when \(D\) is not squarefree: pass to the maximal order, whose index over \(\mathbb Z[\sqrt{-D}]\) is fixed and prime to \(p\). Choose one fixed integral ideal \(\mathfrak t\) in each inverse ideal class. Then \(\mathfrak p\mathfrak t=(\pi)\), \(\operatorname N(\pi)=p\operatorname N(\mathfrak t)\), and \(z_0=\gamma\pi^2\) for one of finitely many \(\gamma\). Indeed \(z_0/\pi^2\) generates the fixed fractional ideal \(\mathfrak a\mathfrak t^{-2}\), and the imaginary quadratic field has finitely many units.

For fixed nonzero \((u,v)\) of size \(s=\max(|u|,|v|)\), the bound on the coefficient of \(\sqrt{-D}\) in \((u+v\sqrt{-D})z_0\) forces \(\arg\pi\) into a bounded number of arcs of width \(O_D(B/(P s))\), or the full circle when this bound is already constant. This follows from \(|(u+v\sqrt{-D})z_0|\asymp_D P s\) and \(\arg z_0=2\arg\pi+\arg\gamma\). In fixed integral coordinates for the maximal order each arc is contained in a centered rectangle or parallelogram of length \(O_D(\sqrt P)\), width \(O_D(B/(\sqrt P s))\), and area \(O_D(B/s)\). In the full-circle case use a centered box of area \(O_D(P)\), which satisfies the same bound.

The two integral coordinates of \(\pi\) have bounded gcd: its norm is \(p\) times a fixed positive integer, and a common coordinate factor contributes its square to that norm. A centered convex region of area \(A\) has \(O(1+A)\) primitive lattice points. To see this, in each half-open semicircle order the nonzero primitive points by angle. No two have the same ray; each consecutive pair with the origin forms a triangle of area at least \(1/2\), with disjoint interiors. Removing the bounded coordinate gcd keeps a point in a centered region, so the count for \(\pi\) is \(O_D(1+B/s)\). Summing over the coefficient grids of bounded denominator, in shells of \(O_D(s)\) pairs up to \(s\ll_D H\) (with a fixed lower bound on nonzero size), gives \(O_D(BH+H^2)\). Every prime counted has such a generator, so this overcount suffices.

## Application to actual shifted powers

Fix integers \(A\ge2\) and \(c>0\). At an actual square hit \(p^2\mid A^n+c\) away from the primes dividing \(2 A c\), take \(x=A^{n/2},D=c\) for even \(n\), and \(x=A^{(n+1)/2},D=A c\) for odd \(n\). In both cases \(x^2\equiv-D\bmod p^2\) holds. In a band \(P<p\le2P\), the result applies to the genuine hits for which this root has the stated approximation. For example \(B=P^{3/4}\) and \(H=P^{1/8}\) give an \(O_{A,c}(P^{7/8})\) count. If \(p>X\) is non-Wieferich to base \(A\), its order mod \(p^2\) is \(p\operatorname{ord}_p(A)\), so at most one exponent \(n\le X\) can hit that prime. The same count then bounds early rows in the band.

Ordinary rational approximation alone gives no saving over an entire band: its usual guarantee here permits \(B H\asymp P\). No theorem puts all early square hits in the shorter strips. This is a restricted actual square-divisor exclusion, not squarefree infinitude.

## An approximate determinant for bounded or small denominators

There is a stronger bound when the denominator is small and the error is large. Put \(B=P^\beta,\ H=P^\eta\), with \(\beta,\eta\ge0\) and \(\kappa=1-\eta-\beta>0\). The number of primes is
\[
 \ll_{D,\beta,\eta,\epsilon}P^{\,1+\beta-\kappa^2/8+\epsilon}.
\]
In particular, for a bounded set of denominators and every fixed \(\delta>0\), the condition \(|b x-a p^2|\le P^{2-\delta}\) occurs on only \(O(P^{1-\epsilon_\delta})\) primes in the band, for some \(\epsilon_\delta>0\). The argument adapts [Heath-Brown's approximate determinant and reduced boxes](https://doi.org/10.4064/aa155-1-1), but uses degree only one in the second slope. The point of retaining that restriction is that only two families of small monomial weights are available.

Fix the finite ideal data in the previous proof, the denominator \(b\), and the bounded coordinate content of \(\pi\). After clearing fixed denominators, the imaginary-coordinate condition is an equation
\[
 Q_1(A,C)u+Q_2(A,C)v=b_0
\]
with two fixed binary quadratic forms, nonzero fixed right side (for this \(b\) and content), and primitive \((A,C)\) of height \(O(\sqrt P)\) proportional to the coordinates of \(\pi\). The coefficients \((u,v)\) are now integers of height \(O(H)\). Split their common divisor, which divides \(b_0\) and has \(O_\epsilon(P^\epsilon)\) possibilities. This leaves primitive \((u,v)\) and another fixed nonzero right side of size \(O(B)\). The two forms have no simultaneous real projective zero, since they are the two linear coordinate functionals after squaring and multiplying by a nonzero constant.

On a shell \(\max(|u|,|v|)\asymp P^\tau\) (\(0\le\tau\le\eta+O(1/\log P)\)), choose one of finitely many charts such that the first slope \(s\) is bounded, the denominator of \(s\) has size \(\asymp\sqrt P\), and one \(Q_i\) has absolute value \(\asymp P\). In the latter chart the exact equation forces the denominator of the second bounded slope \(t\) to have size \(\asymp P^\tau\): the coefficient of the other coordinate could not cancel the leading term if it were too small. Thus
\[
 t=\frac{R(s)}{Q(s)}+\xi,\qquad |\xi|\ll P^{-w},\qquad w=1+\tau-\beta>0,
\]
where the fixed polynomials \(R,Q\) are bounded on the chart, and \(|Q|\) is bounded away from zero there.

Let \(K=\lfloor2/\kappa\rfloor\), \(m=1-\kappa^2/4\) and \(M=\lceil P^m\rceil\). In an interval of length \(1/M\) for \(s\), form determinants with columns \(s^i,t s^i\), \(0\le i\le K\), and \(2(K+1)\) rows. A nonzero determinant has magnitude at least a constant times \(P^{-(K+1)(K+2\tau)}\), by the rational denominators of \(s,t\). For an upper bound write \(s=s_0+z\), multiply the rows by \(Q(s)\), and substitute \(tQ(s)=R(s)+Q(s)\xi\). Each column is a polynomial in \(z,\xi\) of bounded coefficients and degree at most one in \(\xi\). Expanding gives only distinct monomials \(z^a\xi^b\) with \(b=0,1\). Their weights are \(ma+wb\). The \(2(K+1)\) baseline choices \(0\le a\le K,\ b=0,1\) have sum \((K+1)(mK+w)\). The only possible newcomer among the smallest weights is \(z^{K+1}\): the second outside weight \(m(K+2)\) is at least the second largest baseline weight \(\max(mK,m(K-1)+w)\) since \(3m>w\), and the outside terms with \(b=1\) exceed the largest baseline weight. Thus the loss from the baseline is at most \(\max(w-m,0)\).

Put \(A_1=1-m=\kappa^2/4\). The weight advantage is minimized, up to \(O_K(1/\log P)\), on taking \(\tau=\eta\). Without a weight loss it is at least \((\kappa-A_1K)(K+1)\) up to that error, which is positive. If the loss is positive, it is at least
\[
 \kappa(K+1)-(\eta-\beta)-A_1\big(K(K+1)+1\big)-O_K(1/\log P)>0.
\]
Indeed the first two terms exceed \(1+\kappa+2\beta\), while \(A_1(K(K+1)+1)\le1+\kappa/2+\kappa^2/4\).
Hence all these determinants vanish for large \(P\). A nonzero auxiliary equation \(A_0(s)t+B_0(s)=0\) of degree at most \(K\) in \(s\) holds in the interval. Its integer coefficient height is \(P^{O_K(1)}\), by clearing the original rational rows and taking minors of a maximal independent set of rows.

To count points, remove the common homogeneous factor in \(A_0,B_0\). Its roots specify finitely many primitive first directions and hence \(O_K(1)\) prime norms. If the remaining equation fixes a constant second direction, substitute this direction into the exact equation above. Otherwise the primitive second coordinate pair is given by the two relatively prime homogeneous forms in \((A,C)\), divided by their integer common divisor, with a possible simultaneous sign. That common divisor divides a nonzero integer of height \(P^{O_K(1)}\) by homogeneous resultant identities and primitivity of \((A,C)\); there are \(O_\epsilon(P^\epsilon)\) choices. For each, substitute into the exact equation. The result is a binary form in \((A,C)\) taking a fixed nonzero value, or an identically zero form which has no solutions. The constant second-direction case has the same conclusion.

For the interval starting at \(s_0=k/M\), express \((A,C)\) in a Gauss-reduced basis of the integer lattice given by \((M A-k C,C)\). Write \(r_1\le r_2\) for its reduced lengths. A candidate lies in a box of side bounds \(L_1\asymp\sqrt P/r_1\), \(L_2\asymp\sqrt P/r_2\). The basis change back to \((A,C)\) is integral unimodular with polynomially bounded entries, since \(r_1r_2\asymp M\) and \(r_1\ge1\). A binary form of bounded degree taking a fixed nonzero value has \(O_K(1+L_1)\) points in this box: fix the first coordinate, count roots in the second, and separately count the bounded number of first coordinates at which the resulting polynomial is identically the required constant. This includes the case of a form independent of the second variable. Thus the interval contributes at most \(P^\epsilon O(1+L_1)\).

Only occupied intervals need be counted, for which \(L_1\gg1\). For \(L_1\asymp L\) the first vector comes from integers \(a,q\) with \(q\ne0,\ |q|\ll U=\sqrt P/L\), \(|a-(k/M)q|\ll U/M\). The possibility \(q=0\) is impossible because \(M\gg\sqrt P\). For each \(q\), bounded slopes give \(O(|q|)\) possibilities for \(a\); each ratio \(a/q\) allows \(O(1+U/|q|)\) choices of interval. There are \(O(U^2)\) intervals at this scale. Also \(L_1\gg\sqrt{P/M}\) by the determinant bound on the shortest vector. Summing dyadic \(L\) yields \(O(\sqrt{P M})\). The shells and the earlier content choices cost \(P^\epsilon\); summing \(b\le B\) gives the asserted bound. For a bounded set of denominators take \(\beta=0\), \(\eta=1-\delta\) when \(0<\delta<1\); larger \(\delta\) follows by weakening the error threshold.

Both arguments also apply to \(x^2\equiv D\bmod p^2\) for fixed \(D>0\) nonsquare. In the real quadratic norm lattice choose \(z_0\) by a Euclidean box of side \(O_D(p)\), so its nonzero absolute norm is a bounded positive multiple of \(p^2\). Its two absolute embeddings are each \(\asymp_D p\). The same ideal principalization absorbs the square of a unit into \(\pi^2\), leaving only finitely many unit square classes in \(\gamma\); both embeddings of \(\pi\) are consequently \(\asymp_D\sqrt p\) in absolute value. On these compact projective charts the squaring direction is nonsingular (in embedding coordinates its slope is a square, away from zero and infinity). This gives the same strip bound and the same bounded quadratic slope quotient. The split rational case \(D\) a square is not included.

The determinant gain remains a restriction on an unusually small approximation strip. In particular it does not show that an actual high-order first square hit must lie in any one of those strips.

## Saving the sum over small denominators

The linear auxiliary equation also lets us replace the outer denominator factor \(B\) by \(B^{1/3}\), with two smaller exceptional terms. In the same notation the bound is
\[
 \ll_{D,\beta,\eta,\epsilon}P^\epsilon\bigl(
    B^{1/3}P^{1-\kappa^2/8}+B^2+P^{1-\kappa^2/4}\bigr).
\]
In particular there is a power saving when \(\beta<3\kappa^2/8\).

In the determinant step, keep all denominators \(1\le b\le B\) in each interval and coefficient shell. The slope approximation and rational denominator bounds only used the upper bound \(B\), not a fixed right side. Neither slope needs to be in lowest terms at that step. After obtaining the same linear auxiliary equation, remove the first-slope-only factors as before; they contribute \(O(P^\epsilon M)\) overall. For the remaining relation, choose relatively prime homogeneous forms \(f,g\) of the same degree \(d\) that give the primitive second slope. We can still fix the bounded coordinate content of the first generator. For a primitive first coordinate pair \(X=(A,C)\), let \(q=\gcd(f(X),g(X))>0\). The second integer pair is a nonzero integer multiple of \((f(X),g(X))/q\) up to a fixed convention on the ordering of the coordinates. Thus the original nonzero right side implies
\[
 0<|F(X)/q|\ll_D B,\qquad F=Q_1 f+Q_2 g.
\]
This overcounts primes by counting eligible first generators, so the multiplier need not be enumerated. The number of possible \(q\) is \(P^{o(1)}\) by the same nonzero resultant identity.

Here are the lattice details for \(d\ge1\). For each prime power \(\ell^a\parallel q\), at least one coordinate of \(X\) is a unit in \(\mathbb Z_\ell\). In that chart the two divisibility conditions are on univariate polynomials of degree at most \(d\). A nonzero polynomial's sublevel set \(\{x\in\mathbb Z_\ell:|f(x)|_\ell\le\ell^{-a}\}\) is a union of at most \(\deg(f)\) balls, unless the polynomial is constant, when the set is either empty or the whole chart. To see the ball assertion, work in a finite splitting field, assign each point to a closest root, and choose a farthest such point from that root among the points assigned to it. The distance maximum is attained by discreteness of the value group. Every point in the ball of that radius around the chosen point has distance to each root no larger than the chosen point's distance, by the ultrametric inequality, so the ball is contained in the sublevel set and covers the points assigned to that root. A root at zero distance can be handled by its neighborhood, since the finite-valuation sublevel condition is open and the same closest root can be used locally. Intersecting the two sets, with the two unit charts, requires a bounded number of choices at each \(\ell\). Each choice is a homogeneous linear congruence, for instance \(A\equiv a_0 C\bmod\ell^j\), with the unit requirement omitted only after checking the divisibility as follows.

On such a ball \(f(a_0+\ell^j T,1)\) is divisible by \(\ell^a\) for every integer \(T\), and likewise for \(g\). The Newton finite-difference formula implies that all coefficients are divisible by \(\ell^a\) after multiplying by \(d!\). Homogenization shows that \(d! f\) and \(d!g\), after integral substitution on the full lattice \(A=a_0 C+\ell^j T\), have coefficients divisible by \(\ell^a\), even at vectors where the chart's second coordinate is not a unit. The reversed chart is identical. Intersect the congruence lattices over the prime powers of \(q\). Their number is \(O_{\epsilon,K}(q^\epsilon)\) by the divisor bound. In an integral basis for any resulting sublattice, \(d!F/q\) is an integral binary form of degree \(d+2\).

Use a reduced basis of this sublattice in the same scaled coordinates \((M A-k C,C)\) as before. Its shortest length is no smaller than the original \(r_1\); both reduced coordinates of any candidate have size \(O(L_1)\). A bounded unimodular coordinate change makes the coefficient of the pure second power nonzero, unless the whole form is zero (which yields no hits). For instance, among \(d+3\) distinct integer directions \((1,j)\) at least one avoids the zero set of the form. The pure second coefficient is an integer of modulus at least one. Fixing the first coordinate, the real values of the second variable with polynomial absolute value at most \(O(B)\) lie in the union of \(d+2\) intervals of length \(O_K(B^{1/(d+2)})\): factor over the complex numbers and use the leading coefficient lower bound. Thus each sublattice contributes \(O_K((1+L_1)B^{1/3})\). Summing the intervals gives the indicated main bound.

For a constant second direction, write its fixed primitive integer vector with height \(h\). The first strip argument gives \(O_D(1+B/h)\) generators for this direction, since any actual multiple only narrows the strip. If \(h\ge B\), count \(O(1)\) per interval and shell. If \(h<B\), sum over the \(O(h)\) possible directions at each height globally, giving \(O(B^2)\). This accounts for the two exceptional terms above and completes the bound without enumerating \(b\).

## A subpower-width bound for fixed denominators

Fix the denominator bound \(B\), and fix \(0<a<1/4\). Let \(\kappa=(\log\log P)^{-a}\). In the prime-band strip statement one may take
\[
 |b x-c p^2|\le P^2\exp\!\left(-\frac{\log P}{(\log\log P)^a}\right),
 \qquad 1\le b\le B,
\]
and the count is at most
\[
 \ll_{D,B,a}P\exp\!\left(-c_1\frac{\log P}{(\log\log P)^{2a}}\right)
\]
for an absolute \(c_1>0\) and sufficiently large \(P\) (depending on the indicated fixed inputs). Here \(c\) is any integer.

The degree-one determinant calculation permits this slow variation of its first degree \(K=\lfloor2/\kappa\rfloor\). Indeed the number of summands and the coefficient bounds in the monomial expansion contribute \(\exp(O_D(K^2\log(2K)))\). The weight margin in the displayed proof is \(\gg\kappa\) at \(\eta=1-\kappa,\ \beta=0\), so \(\kappa\log P\) absorbs these constants. A fixed \(B\) changes the archimedean constants only. Use \(M=\lceil P^{1-\kappa^2/4}\rceil\) as before.

The relevant coefficient heights can be bounded after descent to each reduced first box. In an interval with longest side \(L_1\), choose the auxiliary equation anew by minors of the integer rows in the reduced generator coordinates. A change of the first homogeneous variables does not change the evaluation rank; each entry now has magnitude at most \((C L_1)^K O(P)\). Hence the auxiliary coefficient logarithmic height is \(O_D(K^2\log(2 L_1)+K\log P)\). Removing common factors costs only \(O(K+\log K)\) in the log height by the usual coefficient bound in terms of Mahler measure for factors of a polynomial. The nonzero homogeneous resultants used to bound contents have log size \(O_D(K^3\log(2 L_1)+K^2\log P)\) by the determinant bound. Exceptional first slopes contribute only \(O(K)\) points per interval.

Write \(L_1=P^\lambda\) in an occupied dyadic box. The usual uniform divisor bound \(\tau(n)\le\exp(O(\log(3n)/\log\log(9n)))\) bounds the content choices by \(P^{O_D((K^3\lambda+K^2)/\log\log P)}\). For each fixed \(b\), content and interval, the nonzero binary-form level test gives at most \(O(K(1+L_1))\) points. There are \(O(P/L_1^2)\) intervals at this scale, and \(\lambda\ge\kappa^2/8+O(1/\log P)\) from the shortest-vector bound. Since \(K^3/\log\log P=o(1)\) and \(K^2/\log\log P=o(\kappa^2)\), dyadic summation has exponent at most \(1-(1/8-o(1))\kappa^2\). Polynomial factors in \(K\) and \(\log P\) are absorbed. This proves the stated count, for example with \(c_1=1/16\) for large \(P\).

The strip still has a substantially shrinking width. The argument is not an equidistribution theorem for all roots modulo prime squares and does not assume the binary orbit falls into the strip.

## Sparse denominators up to \(PH\)

Let \(\mathcal B\subset[1,PH]\) be any set of positive integer denominators. The number of primes in the band satisfying a strip with \(b\in\mathcal B\) is
\[
 \ll_D H^2\log(2H)\log(2PH)\sum_{b\in\mathcal B}\tau(b).
 \tag{*}
\]
If all the denominators are smooth over one fixed finite set of primes \(S\), the sum of \(\tau(b)\) can be replaced by \(|\mathcal B|\), with a constant depending on \(D,S\). In particular, taking every \(b=2^j\le PH\) costs \(O_D(H^2\log^3(2PH))\) in total. The dense-denominator bound above and this result are complementary.

Use the norm lattice and finite ideal data from the first proof. Since \(b,|r|\le PH\), each root and strip still gives one of \(O_D(H^2)\) pairs \((u,v)\) in a fixed bounded-denominator grid. For each pair and fixed \(\gamma\), the exact second-coordinate equation for \((u+v\sqrt{-D})\gamma\pi^2\), in integral coordinates \(X,Y\) of \(\pi\), has the form
\[
 A X^2+BXY+CY^2=d_0 b,\qquad
 |A|+|B|+|C|\ll_D H,\qquad |X|+|Y|\ll_D\sqrt P.
\]
Here \(d_0\ne0\) is a fixed clearing factor. We may overcount by replacing the grid by its integerized box. The form is nondegenerate indefinite, since taking the imaginary part of a nonzero complex multiple of \(z^2\) has signature \((1,1)\). Its discriminant \(\Delta=B^2-4AC\) is a fixed positive-definite quadratic function of the two integerized coefficient coordinates, up to a positive constant: in real coordinates for \(z\), the discriminant is proportional to the squared modulus of the complex multiplier. The fixed basis change only multiplies it by a nonzero constant. The coordinate gcd \(\gcd(X,Y)\) is bounded from the prime norm as before.

For \(A=0\), factor as \(Y(BX+CY)\). Otherwise set \(Z=2AX+BY\), giving
\[
 Z^2-\Delta Y^2=4A d_0 b.
\]
If \(\Delta\) is square, count factor pairs. Otherwise write \(\Delta=e^2d\) for squarefree \(d>1\) and count principal integral ideals of norm \(|4A d_0 b|\) in \(\mathbb Q(\sqrt d)\) generated by \(Z+eY\sqrt d\). There are at most \(\tau(|4A d_0 b|)\) such ideals. The two embeddings of the generator are of absolute size at most \(C_D H\sqrt P\), and of size at least its reciprocal since the absolute norm is a nonzero integer. A quadratic unit of absolute value greater than one is at least the golden ratio (from the integral trace and norm \(\pm1\)); consequently the interval of embedding sizes gives \(O_D(\log(2PH))\) generators per ideal, uniformly in \(d\). The \(A=0\) case costs at most a fixed multiple of \(\tau(b)\) for each form. For the other forms, each integer \(A\) has \(O_D(H)\) preimages, because \(A\) is a nonzero linear functional of \((u,v)\). The divisor sum \(\sum_{1\le |A|\ll_D H}\tau(|A|)\ll_D H\log(2H)\) proves \((*)\).

For the smooth refinement, at a prime \(\ell\in S\) split in the norm field, let \(k\) be the lesser ideal exponent of the two primes over \(\ell\) in the generator's ideal. Then \(Z+eY\sqrt d\in\ell^k\mathcal O\), so \(\ell^k\) divides both \(2Z\) and \(2eY\). As \(\gcd(Z,Y)\mid 2A\gcd(X,Y)\), the lesser exponent is at most \(O_D(1)+v_\ell(A)+v_\ell(\Delta)\). Thus the local number of allocations of the total exponent is \(O_D(1+v_\ell(A)+v_\ell(\Delta))\), independent of \(v_\ell(b)\). For square \(\Delta\) apply the same argument to the two integer factors \(Z\pm\sqrt\Delta\,Y\). At an inert or ramified prime there is at most one allocation in the ideal count. Away from \(S\), the divisor allowance is bounded by \(O_D(\tau(|A|))\). In the \(A=0\) case use \(\gcd(Y,BX+CY)\mid B\gcd(X,Y)\) to bound allocations by \(O_D(1+v_\ell(B))\).

To average the extra factors, write \(W_S(j)=\prod_{\ell\in S}(1+v_\ell(j))\) for nonzero \(j\). For each fixed \(A\), parametrize its integer line of coefficient pairs by one integer. The discriminant is then a quadratic in that integer, with fixed nonzero leading coefficient and \(\Delta\ll_D H^2\). After completing the square, the condition \(v_\ell(\Delta)\ge j\) gives \(O_{D,\ell}(1)\) classes modulo \(\ell^{\lceil j/2\rceil-O_{D,\ell}(1)}\): a square congruence either has zero target at that precision or has fixed even target valuation \(2t<j\), with unit roots in boundedly many classes at precision \(j-2t\). The fixed leading coefficient costs only bounded powers. Combining the conditions by CRT bounds the line count at levels \((j_\ell)\) by
\[
 O_{D,S}\!\left(H\prod_{\ell\in S}\ell^{-j_\ell/2}+1\right).
\]
Sum over levels, at most \(O_D(\log(2H))\) in each prime. The sum of \(W_S(\Delta)\) is \(O_{D,S}(H)\), because the geometric terms converge and \(\log(2H)^{|S|}\ll_S H\). Finally
\(\sum_{1\le |A|\ll_D H}\tau(|A|)W_S(A)\ll_{D,S}H\log(2H)\) by splitting out the \(S\)-smooth factor and summing its convergent weighted reciprocal series. The \(A=0\) line is bounded by the same elementary average for \(B\) without \(\tau\). This proves the smooth-denominator claim.

For \(H=\sqrt P/(\log P)^{2+\epsilon}\), the dyadic count is \(o(P/\log P)\). Thus for all but \(o(P/\log P)\) primes in the band, every such quadratic root \(x\) stays at centered distance greater than \(PH\) from a multiple of \(p^2\) after **every** doubling \(2^j x\) with \(2^j\le PH\). In binary terms the fraction \(x/p^2\) has no all-equal run of length \(\frac12\log_2 P+(2+\epsilon)\log_2\log P+O(1)\) starting at those positions (with the \(O(1)\) chosen to cover \(P<p\le2P\)). This applies directly to the actual \(2^n+3\) square-hit roots with \(D=3\) or \(6\) as above, but it does not put a general square hit in an excluded strip.
