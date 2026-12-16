# Sparse factorial congruences near rational positions

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

Let $0<a<e$, $\gcd(a,e)=1$, and $e\ge3$. Fix a nonzero integer $c$. For primes $p\in[P,2P]$ with $p\equiv1\bmod e$, write $n=a(p-1)/e+t$. For each fixed integer $t$,
$$
 \#\{p:p\mid n!+c\}\ll_{e,c,t} P^{1-1/\varphi(e)}.
$$
For $|t|\le T$ altogether, the upper bound is
$$
 \ll_{e,c} P^{1-1/\varphi(e)}(T+1)
     \left(1+\frac{T\log(T+2)}{\log P}\right),
$$
as long as the corridor stays inside $0\le n<p$ and $T=o(P)$. In particular these are a relative density-zero set of splitting primes for $T=o(P^{1/(2\varphi(e))}/\sqrt{\log P})$. This rules out actual prime-square witnesses in the same ranges. A fixed polynomial $c=c(n)\in\mathbb Z[n]$ is allowed in place of a constant, with the implied constants depending on the polynomial. The result gives no exclusion at unrelated rows or for nonsplitting primes at an individual position.

The small denominators have classical formulas in terms of quadratic forms and Jacobi sums; see [Cosgrave and Dilcher](https://johnbcosgrave.com/media/files/02-introduction-gauss-factorials-cosgrave-dilcher.pdf). The point here is a uniform argument for all fixed denominators, including higher cyclotomic degree, using a resultant.

## A Gauss sum at a chosen prime

Put $K=\mathbb Q(\zeta_e)$, $d=[K:\mathbb Q]=\varphi(e)$, $r=(p-1)/e$, $m=ar$. Choose a prime $\mathfrak p$ of $K$ above $p$, and the order-$e$ character $\chi:\mathbb F_p^\times\to\mu_e$ reducing to $x^r$ there. Let
$$
 \tau=\sum_{x=1}^{p-1}\chi(x)^{-a}\zeta_p^x,\qquad A=\tau^e.
$$
An automorphism of $\zeta_p$ fixing $K$ multiplies $\tau$ by an $e$-th root of unity, so $A\in\mathcal O_K$. Every complex conjugate of $A$ has absolute value $p^{e/2}$. Its ideal is therefore supported only over $p$.

Locally let $\lambda=\zeta_p-1$, with valuation $v_\lambda(p)=p-1$. In the expansion of $\tau$ in powers of $\lambda$, the coefficient of $\lambda^j$ reduces to $\sum_{x\in\mathbb F_p^\times}x^{-m}\binom{x}{j}$. This is zero for $j<m$ and equals $-1/m!$ for $j=m$, by summing powers over $\mathbb F_p^\times$. Since $m<p-1$, these lower vanishing coefficients are sufficiently divisible to show $\tau/\lambda^m\equiv-1/m!\bmod\lambda$. Also $\lambda^{p-1}/p\equiv-1\bmod\lambda$ from the cyclotomic product for $p$ and Wilson's theorem. Thus
$$
 v_{\mathfrak p}(A)=a,\qquad A/p^a\equiv(-1)^{e+a}/(m!)^e\bmod\mathfrak p .
$$
At the conjugate primes the valuations $a_g$, indexed by $\operatorname{Gal}(K/\mathbb Q)$, are the least positive residues of $a$ multiplied by units modulo $e$, in the appropriate ordering. In particular $a_{\rm id}=a$, the sum is $de/2$, and they are not all equal (complex conjugation changes $a$ to $e-a$).

The ratio $n!/m!\bmod p$ is a rational $R_t$ depending only on $a/e,t$: replace $m$ by $-a/e\bmod p$ in its product of consecutive factors or their inverses. Its logarithmic height is $O_e((|t|+1)\log(|t|+2))$. On a hit, $m!R_t\equiv-c\bmod p$, so $A/p^a$ is congruent to a prescribed nonzero rational of the same height scale. In the polynomial variant replace $c$ here by $c(t-a/e)$; when that rational is zero the hit is impossible. The rational factors used here are $p$-units in the stated range for sufficiently large $P$, except that a zero reduction of the shift itself simply precludes a hit.

## Balanced generators and the resultant

Choose an integral ideal $\mathfrak a$ from a fixed list of inverse class representatives so that $\mathfrak p\mathfrak a=(\pi)$. Omit the finitely many rational primes in the norms of this list. By the unit lattice one can take $\lvert g(\pi)\rvert\asymp_e p^{1/d}$ at every embedding $g$. Indeed the logarithms have fixed sum, up to the normalization for complex places, and can be translated by a unit into a bounded fundamental region about their mean. Write $\pi=\sum_{j=1}^d x_j\omega_j$ in a fixed integral basis. Then $|x_j|\ll_e P^{1/d}$ and $N(\pi)=pN(\mathfrak a)$.

For each possible exponent pattern and ideal class, the quotient $A/\prod_g g(\pi)^{a_g}$ has a fixed fractional ideal: its ideal is the inverse of $\prod_g g(\mathfrak a)^{a_g}$. Choose a generator when this ideal occurs. The quotient divided by that generator is a unit whose conjugate sizes are bounded above and below, since $\sum_g a_g=de/2$, so only finitely many such units occur. Consequently $A$ is a fixed algebraic factor times that monomial in $g(\pi)$, in each of finitely many cases. The equality $p=N(\pi)/N(\mathfrak a)$ expresses $p^a$ as another such monomial with each exponent $a$.

Reduce the prescribed congruence for $A/p^a$ at $\mathfrak p$, cancelling the common exponent $a$ at the chosen factor $\pi$. All other $g(\pi)$ are units at $\mathfrak p$ and may be cleared and cancelled. This leaves a congruence $B_t(x)\equiv0\bmod\mathfrak p$, where $B_t$ is a difference of two monomials with disjoint supports in the forms $L_g(x)=g(\sum x_j\omega_j)$. The monomials have exponents $(a_g-a)_+$ and $(a-a_g)_+$; they are distinct because the $a_g$ are not all equal. Their coefficients are nonzero and any fixed denominators can be cleared.

The forms $L_g$ are independent coordinates over $\mathbb C$, since the embedding matrix of a field basis is invertible. Hence none of them divides $B_t$, and this holds for all conjugates. Thus $F_t=N(B_t)$, after clearing denominators, and $G=N(\sum x_j\omega_j)=\prod_g L_g(x)$ are coprime polynomials. Necessarily $p\mid F_t(x)$ and $G(x)=pN(\mathfrak a)$.

Eliminate $x_d$ with the nonzero resultant $\mathcal R_t=\operatorname{Res}_{x_d}(F_t,G)$. Both original degrees are bounded just in terms of $e$; resultant coefficient heights reflect those of $R_t$'s input, so at $|x_j|\ll P^{1/d}$ one has
$$
 \log \max(1,|\mathcal R_t(x_1,\ldots,x_{d-1})|)
 \ll_{e,c}\log P+(|t|+1)\log(|t|+2).
$$
For each slice with nonzero value, $p\in[P,2P]$ must divide that integer and hence has $O_{e,c}(1+(|t|+1)\log(|t|+2)/\log P)$ choices. For each such $p$, $G=pN(\mathfrak a)$ is a univariate equation of degree $d$ with nonzero leading coefficient $N(\omega_d)$. The zero slices of $\mathcal R_t$ number $O_e(P^{(d-2)/d})$, by the elementary polynomial zero bound on a grid, and even counting every $x_d$ on those slices costs $O_e(P^{1-1/d})$. The finitely many cases and summation over $t$ give the bounds.

This method uses only the first congruence $p\mid n!+c$. It does not give a distribution result for the second $p$-adic digit at the remaining positions.

## Products of rational anchors in nonsplitting classes

There is also a joint form when $p\equiv b\bmod e$, $\gcd(b,e)=1$. Put $H=\langle b\rangle$ in $(\mathbb Z/e)^\times$, $f=|H|$, and let $K_0=\mathbb Q(\zeta_e)^H$ have degree $D=\varphi(e)/f$. For an orbit representative $a\in\{1,\ldots,e-1\}$, put $a_j=[ab^j]_e$ (least positive representative), $m_j=\lfloor a_jp/e\rfloor$, and $S_a=\sum_{j=0}^{f-1}a_j$. Count with multiplicity if this particular orbit has length less than $f$. If the numbers $S_{ga}$ are not all equal as $g$ varies in $(\mathbb Z/e)^\times/H$, then
$$
 \prod_{j=0}^{f-1}(m_j+t_j)!\equiv c_0\bmod p
$$
for any fixed $c_0\in\mathbb Q^\times$ and fixed offsets $t_j$ occurs for $O_{e,c_0,\mathbf t}(P^{1-1/D})$ primes $p\in[P,2P]$ in the class. For all $|t_j|\le T=o(P)$ the bound is $O_{e,c_0}(P^{1-1/D}(T+1)^f(1+T\log(T+2)/\log P))$. For example, with $e=7$ and $b=2$ or $4$, the orbit $1,2,4$ gives sum $7$, and its other coset gives sum $14$. The product of the three factorials at $\lfloor p/7\rfloor,\lfloor 2p/7\rfloor,\lfloor4p/7\rfloor$ has any specified nonzero rational residue at only $O(\sqrt P)$ such primes, allowing also fixed offsets. This is a **product** result, not a claim about an individual row at a nonsplitting prime.

For the proof take $q=p^f$, let $\chi$ be the order-$e$ Teichmüller character on $\mathbb F_q^\times$ at a chosen prime, and replace $\tau$ by the Gauss sum of $\chi^{-a}$ with additive character $\zeta_p^{\operatorname{Tr}(x)}$. Then $A_a=\tau^e$ is in $\mathbb Q(\zeta_e)$ as above and is invariant under $b$, by the substitution $x\mapsto x^p$ and trace invariance. Thus $A_a\in K_0$, in which $p$ splits completely. By the [Gross–Koblitz formula](https://annals.math.princeton.edu/1979/109-3/p06) its local valuation is $S_a$ and its local unit after division by $p^{S_a}$ is
$$
 (-1)^{e+S_a}\prod_{j=0}^{f-1}\Gamma_p(a_j/e)^e .
$$
Indeed the fractional arguments are $a_j/e$, and the base-$p$ digit sum of $a(q-1)/e$ is $\sum_j m_j=(p-1)S_a/e$ from $p a_j=e m_j+a_{j+1}$. The gamma variables are $a_{j+1}/e\equiv-m_j\bmod p$, so $\Gamma_p(a_{j+1}/e)\equiv1/m_j!\bmod p$. This follows also directly by representing $-m_j$ by $p-m_j$ and using Wilson's theorem in the defining finite product for $\Gamma_p$. The conjugate valuations are exactly $S_{ga}$; the common complex absolute value is $p^{ef/2}$. Shifting an index by $t_j$ replaces its factorial by a rational multiple modulo $p$ of logarithmic height $O_e((|t_j|+1)\log(|t_j|+2))$. The same balanced-generator and stripped-monomial proof, now in $K_0$, gives the result.

More generally, take a product of finitely many such orbit products raised to fixed integer weights $w_a$, where negative weights mean inverses. Replace $A_a$ by $\prod_a A_a^{w_a}$ and the orbit valuations by $\sum_a w_a S_{ga}$. The joint conclusion holds if this sum is nonconstant in $g$. The exponent pattern can now contain negative numbers, but only the differences from the chosen-place exponent are used, and after clearing them the two monomials still have disjoint support. The conjugate absolute values are again all equal, so the finite-unit argument applies unchanged.

For prime-power $e$, restricting the orbit representatives to units gives a simple criterion: when $-1\notin H$, this weighted sum is nonconstant exactly when the weight vector on the quotient is not invariant under multiplication by $-1$. To see this, the profile $g\mapsto S_g$ plus its translate by $-1$ is the constant $ef$; every nontrivial even Fourier coefficient vanishes. For an odd character $\psi$ of the quotient, its Fourier coefficient is proportional to $\sum_{u\in(\mathbb Z/e)^\times}u\overline{\psi(u)}=-e\,L(0,\overline\psi)$, which is nonzero. An odd character modulo a prime power induces an odd primitive character of the same conductor prime, with no extra Euler factors; its value at zero is nonzero by the functional equation and nonvanishing at 1. Fourier convolution now gives the criterion. When $-1\in H$, each individual orbit profile is constant and this proof supplies no exclusion.

## Uniform growing denominators in the split case

Fix an integer polynomial $c$. For a sufficiently small absolute $c_0>0$, set
$$
 E=c_0\sqrt{\frac{\log P}{\log\log P}},
 \qquad T=P^{1/(4E)} .
$$
The number of quadruples $(p,e,a,t)$ with $P\le p\le2P$, $3\le e\le E$, $p\equiv1\bmod e$, $0<a<e$, $(a,e)=1$, and $|t|\le T$ for which $p\mid n!+c(n)$, $n=a(p-1)/e+t$, is $O_c(P\exp(-c_1\log P/E))$ for an absolute $c_1>0$. This bounds actual square hits as well. The main uniform point is to count projected ellipsoids instead of putting all integral coordinates in the same wide box.

**Units, classes, and heights.** In the cyclotomic field of degree $d\le e$, the integral power basis of $\zeta_e$ has embedding entries bounded by one. There are enough units with log coordinates $O(\log e)$ to span the real log hyperplane. For each divisor $f\mid e$ take the units $(1-\zeta_f^j)/(1-\zeta_f)$, $j$ a unit modulo $f$, and their conjugates. They are integral units, and the bound follows from the sine formula. For every nontrivial even character, use the units at its primitive conductor $f$; the corresponding Fourier coefficient of $\log|1-\zeta_f^j|$ is nonzero by the primitive Gauss-sum Fourier calculation and $L(1,\chi)\ne0$. This calculation follows by expanding $-\sum_{m\ge1}r^m\cos(2\pi jm/f)/m$ then letting $r\uparrow1$; a difference of translates has a nonzero coefficient for some $j$. The Galois-stable span therefore contains all nonconstant even eigenspaces. Choose an independent real basis and round the coefficients in the log-unit lattice; the balancing error is $O(e\log e)$ in every embedding.

Minkowski's bound gives inverse class ideals of norm $\exp(O(e\log e))$. There are at most $\exp(O(e\log e))$ of them, by counting all ideals up to that norm at $s=2$ using $\zeta_K(2)\le\zeta(2)^d$. For each valuation pattern and class ideal, there are only $O(d^2)$ correction factors $A/\prod_g g(\pi)^{a_g}$. Their fractional ideal is fixed, and every conjugate has absolute value $N(\mathfrak a)^{-e/2}$ exactly: the equal absolute values of conjugate pairs and $a_g+a_{g\bar{\phantom{g}}}=e$ give $\big|\prod_g g(\pi)^{a_g}\big|=N(\pi)^{e/2}$ at every embedding. Two corrections therefore differ by a root of unity. Counting all exponent vectors and class ideals costs only $\exp(O(e\log e))$. The norm of the correction's denominator ideal clears it at a logarithmic cost $O(e^3\log e)$.

The stripped polynomial $B_t$ has degree $O(e^2)$; $F_t=N(B_t)$ has degree $O(e^3)$ and logarithmic coefficient sum $O_c(e^4\log e+e^2(T+1)\log(e(T+2)))$, by expanding in the embedding forms and using the rational factorial ratios. The norm polynomial $G$ has degree $d$ and logarithmic coefficient sum $O(e\log e)$. Its resultant with $F_t$ has degree $O(e^4)$ in the other coordinates by the Sylvester determinant. At balanced generators its logarithmic value, whenever nonzero, is $O_c(e^7\log e+e^5(T+1)\log(e(T+2))+e^4\log P)$; a cofactors bound on the inverse embedding matrix suffices for this height estimate. Hence only $O_c(e^{O(1)}(T+1))$ primes in the required range can divide a nonzero slice value.

**Projected ellipsoids.** Write $B$ for the real embedding matrix (real and imaginary coordinates of one of each conjugate pair). We have $\lvert\det B\rvert=2^{-d/2}\sqrt{|\operatorname{disc}K|}$ and $\|B\|=O(d)$. Partition the balanced log radii into cells of side one, duplicating each radius for mechanics over real coordinates. There are $\exp(O(e\log e))$ cells: the log coordinates lie within $O(e\log e)$ of the mean, and $p$ ranges only over a dyad. Let $R_i$ be the upper radii in one occupied cell. They satisfy $\prod_i R_i\le P\exp(O(e\log e))$ and $\min_i R_i\ge P^{1/d}\exp(-O(e\log e))$. The corresponding coordinate vectors lie in
$$
 \mathcal E=\sqrt d\, B^{-1}\operatorname{diag}(R_i)\,\mathbb B_2^d .
$$

Allow a unimodular shear $U$ whose norm and inverse norm are polynomial in $e$, and project $U\mathcal E$ onto any $d-1$ coordinate axes. The projected ellipsoid has volume at most $P^{1-1/d}\exp(O(e\log e))$. In fact the volume bound uses the product of the largest $d-1$ radii and
$$
 \bigl\|\bigwedge^{d-1}(U B^{-1})\bigr\|
 =\frac{\|B U^{-1}\|}{|\det B|}
 \ll e^{O(1)}\,2^{d/2};
$$
the orthogonal projection does not enlarge exterior norms. The projected inradius is at least $\sqrt d\,\min_i R_i/\|B U^{-1}\|$, much larger than $\sqrt d$ in this range if $c_0$ is small. Disjoint unit cubes about the projected integral points are thus contained in the twice-dilated projected ellipsoid. This gives the same bound, up to $\exp(O(d))$, on the number of integral projections.

For nonzero resultant slices drop the last coordinate, and use the preceding prime divisor bound on each integral projection. For zero slices, choose a primitive integer direction $v=(1,v_2,\ldots,v_{d-1},0)$ of polynomial size in $e$ at which the top homogeneous part of the nonzero resultant does not vanish. Such a direction exists by the polynomial grid bound after setting the first coordinate to one. A unimodular shear of polynomial size makes this direction the first axis. On each line with the other coordinates fixed, the resultant is a nonzero one-variable polynomial with fixed nonzero leading coefficient, so has at most $O(e^4)$ zeros. The same projected ellipsoid estimate bounds the number of lines.

After counting the cells, classes, patterns, and offsets, the contribution at each $e$ is
$$
 P^{1-1/d}(T+1)^2\exp(O_c(e\log e))\,e^{O_c(1)} .
$$
Now $\log P/d\ge\log P/E$, $2\log T=(\log P)/(2E)$, and, with a small enough $c_0$, the remaining $O(e\log e)$ is below a fixed small fraction of $\log P/E$. Summing over $e,a$ proves the bound. This concerns a growing collection of structured rational corridors, not all rows in the factorial table.

## An individual nonsplit quarter anchor

Let $p\equiv3\bmod8$, $n_0=(p-3)/4$, and fix an integer offset $t$ and nonzero integer shift $c$. For **half of these primes**, in relative density, one has $p\nmid(n_0+t)!+c$ by a quadratic-character obstruction. For instance at $t=0$, $c=1$ cannot hit when $p\equiv3\bmod16$, and $c=-1$ cannot hit when $p\equiv11\bmod16$. Neither of these exclusions says that the other half actually has a hit.

Write $p=8j+3$, $\chi=(\cdot/p)$, $A=\sum_{i\le2j}\chi(i)$, and $S=\sum_{i\le4j+1}\chi(i)$. The even part of $S$ is $-A$ because $\chi(2)=-1$. On the odd part the map $i\mapsto(p-i)/2$ visits exactly $2j+1,\ldots,4j+1$, and $\chi(-2)=1$, so that part is $S-A$. Hence $A=0$, and $\chi(n_0!)=(-1)^j$. With $\gamma_t=(n_0+t)!/n_0!\bmod p$ replaced by its fixed rational value using $n_0\equiv-3/4\bmod p$, a hit requires
$$
 \left(\frac{-c/\gamma_t}{p}\right)=(-1)^{(p-3)/8}.
$$
The quadratic character on the left has conductor with 2-part dividing 8. In each fixed compatible odd congruence class, its value is the same at the two lifts $3,11\bmod16$, whereas the right side changes sign. The prime number theorem in these fixed classes gives the half exclusion.

This proportion even holds uniformly for each $|t|\le C\sqrt{\log P}/\log\log P$ on $P\le p\le2P$, with fixed $C,c$. In this range the conductor of the left character is at most $\exp(O_{C,c}(\sqrt{\log P}))$. On primes $3\bmod8$ the sign on the right equals $\psi(p)/i$ for a character of order four modulo 16 chosen with $\psi(3)=i$. Restricting to that class via characters modulo 8, the imbalance is a linear combination of prime sums of characters of order four: their squares are the same nonprincipal quadratic character. The primitive inducing characters are nonreal, so the classical Dirichlet zero-free region and prime number theorem with the possible exceptional term omitted give $o(P/\log P)$ uniformly in this conductor range. This is an individual-offset estimate, not a simultaneous half for all offsets.

### Why orbit products alone do not isolate a nonsplit value

There is a formal obstruction to turning the nonsplit product theorem into an individual anchor theorem solely by multiplying fixed-denominator Gross–Koblitz formulas and applying reflection and distribution. For fractions whose denominators divide a common $M$, send a formal symbol $[x]$ to the vector $(B_1(\{gx\}))_{g\in(\mathbb Z/M)^\times}$, where $B_1(u)=u-1/2$ for $0<u<1$ and $B_1(0)=0$. This respects reflection and distribution. For distribution, multiplication by a unit $g$ permutes the translates in the sum $\sum_{j=0}^{m-1}[(x+j)/m]$, and the centered Bernoulli identity sends it to the vector of $[x]$; the additional constant fractions $j/m$ in normalized gamma multiplication cancel in pairs. The vectors of all Frobenius orbit sums are invariant under multiplication by the prime residue $p\bmod M$. The vector for one reduced $a/e$, $p\not\equiv1\bmod e$, is not invariant, as its components at $1$ and $p\bmod M$ differ. This only limits deductions from these multiplicative identities; a method using other arithmetic, such as the quarter-anchor character argument, can still give individual exclusions.

### Simultaneous offsets in the nonsplit quarter

For fixed $c\ne0$, let $T\to\infty$ with $T\le c_2\log P/(\log\log P)^2$ for a sufficiently small absolute $c_2>0$. For a relative density $1-o(1)$ of primes $P<p\le2P$, $p\equiv3\bmod8$, the quarter obstruction excludes $(1/2+o(1))T$ of the offsets $1\le t\le T$ on that **same** prime.

In fact $\gamma_t=\prod_{j=1}^t(4j-3)/4^t$. Fix $\epsilon>0$. For $j-i\ge\epsilon T$, the prime number theorem in $1\bmod4$ supplies a prime between $\max(4i-3,2j)$ and $4j-3$ once $T$ is large: the interval has length at least $2\epsilon T-O(1)$ on a scale comparable to $T$. This prime occurs exactly once in $\gamma_j/\gamma_i$. Thus each fixed **odd** squareclass occurs for $o(T)$ of the $\gamma_t$, uniformly in the class. In particular for each prescribed odd class, there are $o(T^2)$ pairs $(i,j)$ with $\gamma_i\gamma_j$ in that class.

Let $Z_p=T^{-1}\sum_{t\le T}(-1)^{(p-3)/8}\chi_p(-c/\gamma_t)$. Its square has cross terms $\chi_p(\gamma_i\gamma_j)$. Restricting to $p\equiv3\bmod8$ uses the four real characters modulo 8. The resulting character conductors are bounded by $Q=\exp(O(T\log(T+2)))$, and only $o(T^2)$ pairs can have a principal character or a character induced by the single possible Landau–Page exceptional character in this range: twisting modulo 8 does not alter the odd squareclass. All other prime sums are $o(P/\log P)$ uniformly. Indeed the usual truncated explicit formula at a fixed sufficiently large power of $\log P$, the classical zero-free region and Landau–Page give the needed logarithmic power saving when $c_2$ is small, since $\log Q=O(c_2\log P/\log\log P)$. Consequently the mean of $Z_p^2$ tends to zero. The proportion of offsets passing the necessary quadratic test is exactly $(1+Z_p)/2$, apart from the finitely small primes that do not occur in the range. This proves the simultaneous statement.

### Nonsplit tenths

For $p\equiv3\bmod8$, $(5/p)=-1$ (that is, $p\equiv3,27\bmod40$), the character sums up to the reduced tenths are all zero. Here is an elementary use of the classical odd-character Fourier expression. Write $S(x)=\sum_{j<px}(j/p)$ at a nonintegral endpoint $px$, and $H=\sqrt p\,L(1,\chi_p)/\pi$; harmless endpoint symmetrization gives the same identities. The Fourier series of the odd character gives
$$
 S(x)=\frac{\sqrt p}{\pi}\sum_{m\ge1}\frac{\chi_p(m)}m(1-\cos(2\pi m x)).
$$
Thus $S(1/2)=3H$ since $\chi_p(2)=-1$, and $S(1/5)+S(2/5)=(5-\chi_p(5))H/2=3H$, by the sum of the two fifth-root cosines. The same series gives $S(x/2)+S((x+1)/2)=S(1/2)-S(x)$. Together with $S(1-x)=S(x)$, this forces $S(1/10)=S(3/10)=0$ and the reflected identities. Hence $\chi_p(\lfloor ap/10\rfloor!)=(-1)^{\lfloor ap/10\rfloor/2}$ for each $a=1,3,7,9$. In both prime classes, $\lfloor3p/10\rfloor\equiv0\bmod4$, excluding the positive shift $+1$ at that raw anchor; reflection excludes the shift $-1$ at the $7/10$ anchor. As with the quarter, fixed offsets are handled by a fixed rational transfer factor. These are necessary-condition exclusions in specified nonsplitting classes, not a distribution theorem for arbitrary nonsplit anchors.

The [averaged higher-character argument](factorial-character-distribution-over-primes.md) gives simultaneous power-residue distribution on wider windows, while the explicit quarter and tenth identities here identify individual excluded classes without such averaging.


## Non-vacuous prime-rich corridors, including growing superlinear centers

Fix a finite menu of nonzero integer shifts. For sufficiently small constants \(c_0,c_2>0\), let
\[
 3\le e\le c_0\sqrt{\log X/\log\log X},\qquad
 0<a<e,\quad \gcd(a,e)=1.
\]
For each such choice there are
\[
 \gg X\exp\!\big(-O((\log X)^{1/4}\log\log X)\big)
\]
distinct indices \(n\), each with a cluster of at least \(c_2\log\log X\) actual consecutive primes in a window of length \(O(\log X)\) above its rational anchor. All the primes of that cluster are \(1\bmod e\), exceed \(n\), and **none** divides \(n!+c\) for any shift in the menu. In particular one may take \(a=1\) and \(e\asymp\sqrt{\log X/\log\log X}\): these are true candidates at primes of size \(n\sqrt{\log n/\log\log n}\), not windows selected to contain no primes.

Apply [Maynard, *Dense clusters of primes in subsets*, Theorem 3.3](https://compositio.nl/Content/prize2018_maynard.pdf) with progression \(1\bmod e\), fixed short-interval constant, and cluster size a small fixed multiple of \(\log\log X\). The exponent in his denominator \((2e)^{\exp(Cm)}\) can be taken at most \((\log X)^{1/4}\). Thus his lower bound gives the displayed number of cluster starts \(p_0\le X\), allowing the factors \(1/\log X\) in the exponential bound. Discard the \(O(X^{9/10})\) starts below \(X^{9/10}\). For each remaining start put \(n=a(p_0-1)/e\). A prime \(p\) in its cluster can be written
\[
 n=a(p-1)/e+t,\qquad t=a(p_0-p)/e \in\mathbb Z,\qquad |t|=O(\log X).
\]
For \(p\in[P,2P]\) in these clusters, \(P\ge X^{9/10}/2\), the uniform split Gauss bound above applies with its smaller safe denominator constant (reduce \(c_0\) if needed); its coordinate tolerance \(P^{1/(4E)}\) exceeds \(O(\log X)\). Summing the bad quadruples in the finitely many shifts and dyadic \(P\)'s costs
\[
 O\bigl(X\exp(-c_3\sqrt{\log X\,\log\log X})\bigr).
\]
Every bad cluster start gives one such quadruple, and for fixed \(p,e,a,t\) the corresponding start is uniquely \(p_0=1+en/a\). The bad bound is negligible against Maynard’s lower bound. The starts map injectively to \(n\) for fixed \(e,a\); \(n<p_0\) as \(a<e\). This proves the actual first-power exclusions and hence also excludes all squared contacts in these prime-rich corridors. Primes unrelated to the chosen cluster are not controlled.
