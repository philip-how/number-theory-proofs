# Improved uniform bounds for actual factorial Fermat digits by differential stabilization

AI-assisted proof note. This is an unconditional upper bound for the prescribed square-modulus digit of actual \(n!\), without an assumption about the distribution of the ordinary residue. It improves the earlier \(O(p/\log\log p)\) digit-fibre estimate in [factorial-fermat-digit-logarithmic-saving.md](factorial-fermat-digit-logarithmic-saving.md) by avoiding degree growth from successively eliminating finite-log variables. It does not by itself improve the best fixed-target ordinary-residue bound or exclude a single actual prime-square owner, and it does not solve a fixed-shift case of Erdős #1102.

## Theorem

For \(p\) an odd prime, let \(q_p(u)=(u^{p-1}-1)/p\bmod p\) on \(p\)-adic units and \(F_p(n)=q_p(n!)\) for \(0\le n<p\). Let \(\mathcal T\subseteq\mathbb F_p\) be any nonempty set of \(m\) digits, with \(m\le \exp((\log p)^{9/10})\). Uniformly in \(\mathcal T\),
\[
 \#\{0\le n<p:F_p(n)\in\mathcal T\}
 \ll \frac{p(\log\log p+\log(m+1))}{\log p}.
 \tag{1}
\]
In particular a fixed target, or any fixed polylogarithmic-size menu, has at most \(O(p\log\log p/\log p)\) hits (constant may depend on the fixed logarithmic exponent for a menu). For a growing subexponential menu \(m\le\exp((\log p)^\beta)\), fixed \(0<\beta\le9/10\), the upper bound is \(O_\beta(p/(\log p)^{1-\beta})\). All constants in the displayed uniform form are absolute. The same bound with the \(p\) in the numerator replaced by a physical interval length \(N\) holds on any interval of \(N\) consecutive rows in \([0,p)\), provided \(N\ge p/((\log p)m)^5\). In particular, actual square contacts in any signed shift menu whose digits are in \(\mathcal T\) must lie in these hit sets, since \(p^2\mid n!+c\) implies \(F_p(n)=q_p(c)\) when \(p\nmid c\). This is a necessary condition, not the ordinary-residue condition.

## 1. Differential independence at bounded coefficient degree

Work in characteristic \(p\), put \(K=\mathbb F_p(Z)\), and use an independent indeterminate \(T\). For \(z\) transcendental over \(\mathbb F_p\), evaluate \(T=z,Z=z^p\), so \(1,T,\ldots,T^{p-1}\) evaluate to a basis over \(K\); in particular any nonzero polynomial in \(K[T]\) of degree less than \(p\) evaluates nontrivially. Let
\[
 f(X)=\sum_{j=1}^{p-1} X^j/j,\qquad
 y_i(z)=f(b_i(z+\gamma_i)),\quad b_i\in\mathbb F_p^\times,\ \gamma_i\in\mathbb F_p.
\]
Under evaluation, the derivative of \(y_i\) is the evaluation of
\[
 R_i(T,Z)=\frac{b_i(T-Z)}{(T+\gamma_i)(1-b_i(T+\gamma_i))}.
\]
Indeed \(f'(X)=(1-X^{p-1})/(1-X)\), and \([b_i(z+\gamma_i)]^{p-1}=(z^p+\gamma_i)/(z+\gamma_i)\). The at most two finite simple poles of \(R_i\) have nonzero residues in \(K\). Assume their residue vectors at the union of all poles are linearly independent over \(K\), for example because each \(R_i\) has a pole unique to it.

For \(r\) such variables let
\[
 \mathcal D=\partial_T+\sum_{i=1}^r R_i\partial_{Y_i},\qquad
 N_0=\binom{r+d}{r}.
\]
The following bounded-degree injectivity lemma is the main change:
\[
 d<p,\qquad N_0(A+2rN_0)<p
 \quad\Longrightarrow\quad
 P\longmapsto P(z,y_1(z),\ldots,y_r(z))
 \text{ is injective}
 \tag{2}
\]
on polynomials in \(K[T,Y_1,\ldots,Y_r]\) of \(T\)-degree at most \(A\) and total \(Y\)-degree at most \(d\).

**Proof.** Suppose a nonzero \(P=P_0\) of these degrees is an evaluated relation. The space \(V\) of polynomials in the \(Y_i\) of total degree at most \(d\), over the field \(K(T)\), has dimension \(N_0\). Put \(P_j=\mathcal D^j P_0\). All their evaluations are zero, because \(\mathcal D\) is ordinary differentiation after evaluation, with \(Z=z^p\) of derivative zero. Take a common denominator \(Q\in K[T]\) for the \(R_i\) formed from their distinct linear pole factors; \(q=\deg Q\le2r\), and \(Q R_i\) is a polynomial of \(T\)-degree at most \(q-1\). The numerators \(B_j=Q^jP_j\) satisfy
\[
 B_{j+1}=Q\mathcal D B_j-j Q'B_j .
\]
It follows that \(\deg_T B_j\le A+2rj\), total \(Y\)-degree at most \(d\).

Let \(t\le N_0\) be the first index for which \(P_t\) belongs to the span of \(P_0,\ldots,P_{t-1}\) (if all \(N_0\) basis vectors are independent, the next belongs automatically). Their span \(W\) over \(K(T)\) is stable under \(\mathcal D\): on differentiating a rational linear combination, all the terms from differentiated vectors stay in the span. Use the \(B_j\), \(0\le j<t\), as a polynomial matrix of rows in the monomial basis of \(V\), ordered by a graded lexicographic order. Choose the normalized echelon row \(P_*\) with least possible leading monomial among nonzero vectors in \(W\). Its leading coefficient is one. Its coefficients, and the row-combination expressing it using the \(B_j\), can be obtained by inverting the nonsingular pivot minor. By the determinant degree bound, each coefficient of \(P_*\) is a ratio of determinants with numerator and denominator degree at most
\[
 t(A+2r(t-1))\le N_0(A+2rN_0)<p .
\]
For the row-combination coefficients the same bound holds by the cofactor formula. In particular every nonzero denominator evaluates nonzero. Since each \(B_j\) evaluates zero, \(P_*\) also evaluates zero.

The leading coefficient of \(P_*\) is constant and the \(Y\)-derivative terms strictly lower any monomial they act on. Therefore \(\mathcal D P_*\), if nonzero, has strictly smaller leading monomial than \(P_*\) and belongs to \(W\), a contradiction. Hence \(\mathcal D P_*=0\).

Every rational function of \(T\) whose reduced numerator and denominator have degrees less than \(p\) and whose derivative is zero belongs to \(K\): if \(a'b-ab'=0\) and \((a,b)=1\), then \(a\mid a'\) and \(b\mid b'\), so both derivatives vanish and their degree bounds force constancy. Apply this to the coefficients in the highest homogeneous \(Y\)-degree \(d_*\) of \(P_*\), since the \(Y\)-derivation lowers degree. If \(d_*>0\), these coefficients are in \(K\), and at least one partial derivative of that top homogeneous polynomial is nonzero because \(d_*<p\). At some monomial of degree \(d_*-1\) the equation \(\mathcal D P_*=0\) would then say that a rational coefficient has derivative equal to a nonzero \(K\)-linear combination of the \(R_i\). Such a combination has a nonzero residue at one of their simple poles by the assumed independence. A rational function's derivative has zero Laurent coefficient at every power \((T-a)^{-1}\), even in characteristic \(p\), so this is impossible. Thus \(d_*=0\) and \(P_*\) is a nonzero constant in \(K\). Its evaluation cannot be zero. This contradiction proves (2). \(\square\)

The important point is that the rational coefficients arise from a single minor in a stabilized differential row space, not a recursive chain of resultants with repeated degree squaring. The bound is polynomial in the finite monomial-space dimension.

## 2. Stepanov bound with a total-degree auxiliary polynomial

Suppose the residues are independent as above, and consider a single scalar equation
\[
 \sum_{i=1}^r A_i(T)y_i(T)=W_0(T)\quad(T\in\mathbb F_p)
 \tag{3}
\]
with not all \(A_i\in\mathbb F_p[T]\) zero and \(W_0\in\mathbb F_p(T)\). Let \(D_0\) bound the degrees of the coefficients and the numerator and denominator degrees of \(W_0\). Choose an integer \(U\ge2\), set
\[
 d=rU,\quad A=d^2,\quad C=d,\quad
 J=\left\lfloor\frac{d^2}{100r}\right\rfloor,\quad
 N_0=\binom{r+d}{r},\quad N_1=\binom{r-1+d}{r-1}.
\]
Assume \(d^2\ge200r\), \(D_0\le d/10\), \(d\ge100\), and (2) at these \(d,A\). Then (3), away from all poles, has \(O(p/U+r+D_0)\) solutions, with an absolute implied constant.

Choose an auxiliary polynomial \(\Phi\in\mathbb F_p[T,Z,Y_1,\ldots,Y_r]\) with \(T\)-degree at most \(A\), \(Z\)-degree at most \(C\), and total \(Y\)-degree at most \(d\). There are \((A+1)(C+1)N_0\) coefficients. Impose that for every \(0\le j<J\) the evaluation of \(\mathcal D^j\Phi\) identically vanishes after setting \(Z=T\) and solving (3) for any variable with a nonzero coefficient. Use \(Q^j\mathcal D^j\Phi\) to clear the differential denominator, with \(Q\) as in the preceding proof (its linear poles are now in \(\mathbb F_p\)). Its \(T\)-degree is at most \(A+2rj\), its \(Z\)-degree at most \(C+j\), and its total \(Y\)-degree at most \(d\), because the numerators \(QR_i\) are of \(Z\)-degree at most one. Setting \(Z=T\) gives \(T\)-degree at most \(A+C+(2r+1)j\). Write \(W_0\) as a quotient with degrees at most \(D_0\); eliminating one \(Y_i\) and clearing the product of this rational denominator and \(A_i\), to power \(d\), adds at most \(2dD_0\) to the degree. The remaining total \(Y\)-degree stays at most \(d\). Consequently the \(T\)-degree is at most \(2A\) under the stated choices. This imposes at most \(3A N_1\) homogeneous linear equations per derivative. But
\[
 N_0/N_1=1+d/r=1+U,\qquad
 3AJN_1< (A+1)(C+1)N_0.
\]
The strict inequality follows from \(3J/(C(1+d/r))\le 3/100\). Thus a nonzero auxiliary polynomial exists, and (2) shows its evaluated polynomial is not zero.

At a solution of (3) that is not a pole or a zero of the chosen eliminated coefficient, all the first \(J\) derivatives of the evaluated polynomial vanish, since \(z^p=z\) at such a finite-field point and the elimination conditions were imposed. We have \(J<p\), so these ordinary derivatives force multiplicity at least \(J\). The degree after evaluation is at most \(A+pC+(p-1)d\le3pd\). Hence the count of these points is at most \(3pd/J\le600p/U\); the removed poles and coefficient zeros cost \(O(r+D_0)\). This proves the assertion. Using total degree is essential for the exact binomial ratio \(N_0/N_1\), so the bound has no exponential-in-\(r\) loss.

## 3. Actual factorial short-distance edges

Two elementary identities, valid for physical arguments with the required units, are
\[
 (X-1)q_p(X-1)-Xq_p(X)=f(X),\qquad
 (j+a)q_p(j+a)=j q_p(j)+a q_p(a)-a f(-j/a).
\]
The first follows by expanding \((X-1)^p-X^p+1\bmod p^2\), using \(\binom pk\equiv p(-1)^{k-1}/k\bmod p^2\); the second follows by applying the first identity to \(X=-j/a\) and using the multiplicative additivity of \(q_p\). Fractions are interpreted as unit residues modulo \(p^2\).

Let \(E_h\) denote the set of physical starting edges \(j\in[1,p-h]\) for which both \(F_p(j-1)\) and \(F_p(j+h-1)\) belong to \(\mathcal T\). Then
\[
 q_p(P_h(j))\in\mathcal T-\mathcal T,\qquad
 P_h(j)=\prod_{a=0}^{h-1}(j+a).
 \tag{4}
\]
For \(h=1\), a prescribed value of \(q_p(j)\) has at most \(p^{1/2+o(1)}\) physical arguments \(1\le j<p\), uniformly in the value. Indeed all products of two arguments lie in one coset of the kernel of \(q_p\) in \((\mathbb Z/p^2)^\times\), which has size \(p-1\) (the principal units map surjectively to \(\mathbb F_p\)). Each product is a positive integer strictly below \(p^2\), and has at most \(p^{o(1)}\) representations by the divisor bound. Consequently
\[
 |E_1|\le m^2 p^{1/2+o(1)}.
 \tag{5}
\]

For \(h\ge2\), put \(U_h(T)=\prod_{a=1}^{h-1}(T+a)\). Summing the short-log identities gives
\[
 U_h(j)q_p(P_h(j))
 =B_h(j)q_p(j)+C_h(j)+\sum_{a=1}^{h-1}V_a(j) f(-j/a),
\]
where
\[
 B_h=U_h+\sum_{a=1}^{h-1}T U_h/(T+a),\quad
 C_h=\sum_{a=1}^{h-1}a q_p(a)U_h/(T+a),\quad
 V_a=-a U_h/(T+a).
\]
The polynomial \(B_h\) has degree \(h-1\) with leading coefficient \(h\), and each \(V_a\) is nonzero of degree \(h-2\).

Choose distinct prime dilators \(A_1,B_1\in[K_1/2,K_1]\), with \(K_1>4h+2\) and \(2K_1h<p\). A point of \(A_1 E_h\cap B_1 E_h\) arises from unique physical \(j,j'\in E_h\) satisfying
\[
 A_1j-B_1j'=tp,\qquad
 j'\equiv k_1 j\bmod p,\quad k_1=A_1/B_1,\qquad
 q_p(j')=q_p(j)+q_p(A_1)-q_p(B_1)+t/(A_1j).
\]
There are \(O(K_1)\) integer carries \(t\). Fix a carry and the two targets from (4), at most \(m^4\) choices for these two targets. Substitute into the two equations for \(q_p(P_h(j)),q_p(P_h(j'))\), and eliminate \(q_p(j)\) by multiplying by \(B_h(k_1j)\), \(B_h(j)\) and subtracting. This gives a scalar equation of the form (3) in the \(r=2(h-1)\) finite logs
\[
      f(-T/a),\quad f(-k_1T/a)\quad(1\le a<h).
\]
Their coefficients are \(B_h(k_1T)V_a(T)\) and \(-B_h(T)V_a(k_1T)\), all nonzero, with degrees at most \(2h-3\); the right side is a rational function of numerator and denominator degrees \(O(h)\) with absolute constants, from the displayed polynomials of degree at most \(h-1\) and the carry denominator \(T\). The other pole of each finite log besides \(0\) is respectively \(-a\) or \(-a/k_1\). All these other poles are nonzero and distinct modulo \(p\): an equality across the two families would give \(a A_1=a' B_1\bmod p\) for positive integers \(a,a'<h\), forcing integer equality by \(2K_1h<p\), contrary to distinct primes \(A_1,B_1>h\). Thus each derivative has a private pole, so the residue vectors are independent as required.

Apply Section 2 with its parameters whenever they are valid for this \(r\), and count all \(j\bmod p\) even if not on the particular physical carry line. The root bound per fixed carry/target choice is \(O(p/U+r)\) because \(D_0=O(h)=O(r)\). Summing gives
\[
 |A_1 E_h\cap B_1 E_h|\ll K_1 m^4(p/U+r).
 \tag{6}
\]
No reflection, harmonic equation or repeated-hit interpolation is necessary for these same-color edges.

## 4. Uniform parameters and deletion

Put \(L=\log p\) and choose
\[
 U=\lceil (L m)^{100}\rceil,\qquad
 H=\left\lfloor\frac{L}{100\log(e(U+1))}\right\rfloor,\qquad
 K_1=\lfloor U^{1/8}\rfloor.
\]
For \(m\le\exp(L^{9/10})\), uniformly \(\log U=o(L)\) and \(H\to\infty\), with \(H\asymp L/(\log L+\log(m+1))\). For every \(2\le h\le H\) one has \(r=2(h-1)\le 2H\), so, with \(d=rU\),
\[
 N_0=\binom{r+d}{r}\le(e(U+1))^r\le p^{1/50}.
\]
Here \(A=d^2=p^{o(1)}\) uniformly; hence \(N_0(A+2rN_0)<p\), \(d<p\) and all parameters of Section 2 are valid for large \(p\). The rational coefficient degrees \(O(h)\) are \(o(d)\), \(K_1>4H+2\), and \(2K_1H<p\).

There are \(M_1\asymp K_1/\log K_1\) prime dilators in \([K_1/2,K_1]\) by the prime number theorem. Their dilated edge sets lie in \(\mathbb F_p\). The first two terms of inclusion-exclusion and (6) give
\[
 |E_h|\ll p/M_1+M_1 K_1m^4(p/U+r)
 \ll p U^{-1/9}\quad(2\le h\le H).
\]
Indeed \(p/M_1\ll p\log K_1/K_1\), \(m^4\le U^{1/25}\), \(M_1K_1m^4\le U^{1/4+1/25}\); the \(r\)-term is negligible since \(rU=p^{o(1)}\ll p\).

Delete one endpoint from each occupied pair of distance at most \(H\). The total deletion cost is at most
\[
 \sum_{h=1}^H |E_h|\ll m^2 p^{1/2+o(1)}+HpU^{-1/9}.
 \tag{7}
\]
The retained occupied rows are spaced by at least \(H+1\), so their number is at most \(p/(H+1)+1\). Since \(m=p^{o(1)}\), \(H\le L\) and \(U\ge L^{100}\), the cost (7) is \(o(p/H)\), proving (1). On a physical interval of length \(N\) use the same global deletion count and replace the spacing bound by \(N/(H+1)+1\). For \(N\ge p/(Lm)^5\), one has \(N\gg p U^{-1/20}\) (rounding changes only an absolute constant). Then \(H^2 U^{-1/9+1/20}=o(1)\), and \(H m^2 p^{1/2+o(1)}=o(N)\), since \(N=p^{1-o(1)}\). So (7) is \(o(N/H)\) and the local assertion follows.

These conclusions concern the actual factorial Fermat digit. They do not assert its equidistribution on a fixed ordinary factorial residue fibre and therefore do not prove the averaged second-digit cancellation that would settle fixed-shift squarefreeness.

## 5. Power-saving fixed-gap bounds and shorter physical intervals

For a fixed \(h\ge2\), the same argument provides a stronger individual edge bound than the uniform growing-gap estimate. Set \(r=2(h-1)\). If \(m\le p^\xi\) with fixed \(0\le \xi<1/(8r)=1/(16(h-1))\), then for every \(\varepsilon>0\)
\[
 |E_h|\ll_{h,\xi,\varepsilon}
 p^{\,1-1/(6r)+(4/3)\xi+\varepsilon}
 =p^{\,1-1/(12(h-1))+(4/3)\xi+\varepsilon}.
 \tag{10}
\]
Indeed choose a small positive \(\eta\), \(U=\lfloor p^{1/(2r)-\eta}\rfloor\), and \(K_1=\lfloor(U/m^4)^{1/3}\rfloor\). For fixed \(r\ge2\), we have \(N_0=O_r(U^r)\), \(A=O_r(U^2)\), and hence
\[
 N_0(A+2rN_0)=O_r(U^{r+2}+U^{2r})<p
\]
for large \(p\); the slack \(\eta>0\) covers also \(r=2\). The restriction on \(\xi\) permits \(\eta\) small enough that \(K_1\) grows by a fixed positive power of \(p\), so all carry/pole conditions hold. Section 2 gives \(O(p/U)\) solutions with its absolute constant. The same inclusion-exclusion as before, now with this \(K_1\), yields
\[
 |E_h|\ll_h p\log K_1/K_1+K_1^2m^4p/U
 \ll_h p(m^4/U)^{1/3}\log p.
\]
Take \(\eta\) sufficiently small and absorb the logarithm into \(\varepsilon\), proving (10). This applies with exponent \(1-1/(12(h-1))+\varepsilon\) for any subpower menu \(m=p^{o(1)}\).

In particular for any fixed \(H_0\ge2\), subpower-size digit menus, and a fixed \(\varepsilon>0\), on every physical interval of length
\[
 N\ge p^{\,1-1/(12(H_0-1))+2\varepsilon}
\]
we have at most \(N/(H_0+1)+o(N)\) occupied factorial-digit rows (uniformly in the interval and in menus subject to the stated subpower bound). This follows by the deletion argument with gaps \(1,\ldots,H_0\), using (5) and (10) with a smaller exponential slack. It extends a fixed amount of the nonconcentration to polynomially short intervals. These are estimates for the wild digit alone; they do not claim an improvement over the corresponding fixed-target ordinary residue hit bound.


## 6. Moving polynomial shifts, including nonsplit unramified cases

There is an extension to actual polynomial-shift digit tests, with the same improved logarithmic scale. Let \(C_1,\ldots,C_m\in\mathbb Z_p[T]\) be nonzero polynomials of degree at most \(D\), with unit leading coefficients, that split over a finite unramified extension of \(\mathbb Q_p\). They may vary with \(p\), may be nonsplit over \(\mathbb Q_p\), and their reduced roots need not be distinct. Fix arbitrary \(\tau_i\in\mathbb F_p\). A row \(0\le n<p\) is occupied if for at least one \(i\), \(C_i(n)\) is a unit and
\[
                 q_p(n!)-q_p(C_i(n))=\tau_i.
\tag{11}
\]
For a fixed \(D\), and \(m\le\exp((\log p)^{9/10})\), the occupied count is
\[
 \ll_D \frac{p(\log\log p+\log(m+1))}{\log p}.
\tag{12}
\]
The corresponding local bound holds with \(p\) in the numerator replaced by a physical interval length \(N\ge p/((\log p)m)^{10}\). In particular \(\tau_i=0\) includes every actual square contact \(p^2\mid n!+C_i(n)\) with these polynomial shifts (a vanishing reduction \(C_i(n)\) cannot be such a contact because \(n!\) is a unit). All fixed rational polynomials after excluding finitely many bad primes satisfy the unramified hypothesis, since their roots lie in a fixed number field. More generally the proof is uniform in \(D\) in the range \(D\le H/2\), with the factor \(D+1\) in the spacing bound below.

The binomial/Frobenius part follows the earlier [rational-function digit note](fermat-quotient-rational-function-fibers.md), while the improved auxiliary bound and the uniform degree ranges here come from Sections 1–2. We record the details to cover moving coefficients and collisions of reduced roots.

Take a common finite unramified splitting extension, write \(\sigma\) for its Frobenius and \(k\) for the finite residue field. For a unit define
\[
 Q(u)=\frac{u^p-\sigma(u)}{p\,\sigma(u)}\bmod p\in k .
\]
This is additive on products, restricts to \(q_p\) on \(\mathbb Q_p\)-units, and for integral \(w\) satisfies
\[
 Q(u+pw)=Q(u)-\overline w^{\,p}/\overline u^{\,p}.
\]
The last identity follows since the \(p\)-th powers agree modulo \(p^2\), while \(\sigma(u+pw)=\sigma(u)+p\sigma(w)\). Roots of the polynomials are integral because their leading coefficients are units.

For a rational function \(R(T)=c\prod_i(T+a_i)^{e_i}\) over this extension, with \(c\) a unit and integral root shifts, group the shifts having the same reduction in \(k\). Pick one representative lift per group, using zero for the zero group. The differing lifts in a group contribute only rational terms by the displayed quotient-shift law, since at a physical point \(j\in\mathbb F_p\) we have \(\overline{j+a}^{\,p}=j+\overline a^{\,p}\). If a nonzero reduction \(a\) is a unit, binomial expansion gives the numerical identity
\[
 (j+\bar a^{\,p})Q(j+a)
 =j q_p(j)+\bar a^{\,p} Q(a)-\bar a^{\,p} f(-j/\bar a).
\tag{13}
\]
Indeed the middle binomial terms of \((j+a)^p\), divided by \(p\) and reduced, have sum \(-\bar a^{\,p} f(-j/\bar a)\). The zero representative contributes \(q_p(j)\). It follows, using the net integer exponents \(e_a\) of the reduced root groups, that
\[
 Q(R(j))=S(j)q_p(j)+T_0(j)+\sum_{\bar a\ne0,\ e_a\ne0} T_a(j) f(-j/\bar a),
\quad
 S(T)=e_0+\sum_{\bar a\ne0,\ e_a\ne0}e_a\frac{T}{T+\bar a^{\,p}},
\tag{14}
\]
where \(T_a(T)=-e_a\bar a^{\,p}/(T+\bar a^{\,p})\), and the rational correction \(T_0\) has denominator dividing the product of the distinct linear group denominators (including \(T\) for a zero group). All degrees are \(O(s)\) with an absolute constant, where \(s\) is the number of original root positions counted with multiplicity; this remains true if a group has net exponent zero and its finite log disappears, since its lift differences still contribute at most a simple rational pole. These expressions are used only at physical unit arguments with \(j\ne0\).

Sections 1–2 hold verbatim over a finite coefficient field \(k\): take \(K=k(Z)\), use the inseparable degree \(p\) of \(z\) over \(k(z^p)\), and for \(b,\gamma\in k\) express the affine-log derivative using
\[
 [b(z+\gamma)]^{p-1}
       =b^{p-1}(z^p+\gamma^p)/(z+\gamma).
\]
Its numerator is still linear in \(T,Z\) over the product of the two linear pole factors and the residues at both poles are nonzero in \(k(Z)\). All determinant, coefficient and differential arguments are the same. At the physical points \(T\in\mathbb F_p\) the evaluation \(Z=T\) is still valid. This extension does not require any bound on the size of \(k\).

If two occupied rows are \(j-1,j+h-1\), with selected labels \(a,b\), their difference condition becomes
\[
 q_p(R_{h,a,b}(j))=\tau_b-\tau_a,\qquad
 R_{h,a,b}(T)=\left(\prod_{i=0}^{h-1}(T+i)\right)\frac{C_a(T-1)}{C_b(T+h-1)} .
\tag{15}
\]
The physical arguments \(1\le j\le p-h\) have all relevant factors units. Take \(D<h\le H\). The reduced rational function is nonconstant because its degree at infinity is \(h+\deg C_a-\deg C_b>0\) (the unit leading coefficients preserve these degrees and cancellation does not change their difference). It has at most \(s=h+2D\) original root positions counted with multiplicity, and all net exponents have absolute value less than \(p\) for our parameters. Use (14) for this one rational function.

If at least one nonzero reduced group has nonzero exponent, \(S\) is not identically zero, since it has a distinct simple pole with nonzero residue at each such conjugated root. Take dilators from the integers in \([K_1/2,K_1]\) avoiding ratios of any two nonzero reduced root shifts with nonzero exponents. Such a set of size \(\gg K_1/(s+1)^2\) exists: the graph connecting two integers for a prohibited ratio modulo \(p\) has degree \(O(s^2)\), since for each ratio lying in \(\mathbb F_p\) and each integer in the interval there is at most one matching integer, and ratios outside \(\mathbb F_p\) cannot match. A greedy independent set suffices. This works for arbitrary reduced root positions without a bound on their heights.

For distinct selected integers \(A_1,B_1\), the same physical carry relation as in Section 3 applies (coprimality of the integers is unnecessary). Compare (14) at \(j,j'\), using (15) with its one fixed target and eliminating \(q_p(j)\) by the two factors \(S(j)\) and \(S((A_1/B_1)j)\). After clearing rational denominators the equation is a scalar linear combination of at most \(r=2s\) finite logs with nonzero coefficients, and coefficient and rational target degrees \(O(s)\) with absolute constants. The other poles besides zero are \(-\bar a\) and \(-\bar a B_1/A_1\); they are all distinct by the dilator ratio choice, so the residue vectors are independent. Section 2 bounds each fixed-carry intersection by \(O(p/U)\) using the parameters below, and there are \(O(K_1)\) carries. Inclusion-exclusion of the dilated target set yields
\[
 \#\{j:\text{one fixed test (15)}\}
 \ll p(s+1)^2/K_1+pK_1^2/U .
\tag{16}
\]

If no nonzero group has nonzero net exponent, nonconstancy means \(e_0\ne0\bmod p\); (14) becomes the scalar rational test \(q_p(j)=W_1(j)\) of rational degree \(O(s)\), possibly with nontrivial lift corrections. Use additive translates of the physical target set instead of dilations. Two distinct translates of difference \(a\in\{1,\ldots,p-1\}\) give \(j'=j+a-tp\), \(t\in\{0,1\}\). For the nonzero physical arguments, the identity
\[
 (j+a)q_p(j')=j q_p(j)+a q_p(a)-a f(-j/a)+t
\]
from Section 3 and the quotient-shift law reduces both tests to one finite log equaling a rational function of degree \(O(s)\). Section 2 at \(r=1\) gives \(O(p/U)\) intersection points for each of the two carries; excluded poles cost \(O(s)\), which is absorbed. Using \(\lfloor U^{1/2}\rfloor\) translates, inclusion-exclusion bounds this target set by \(O(p/U^{1/2})\). This also covers the case \(R\) is a genuine monomial.

For the parameter choice use \(L=\log p\), \(U=\lceil(Lm)^{200}\rceil\), \(H=\lfloor L/(200\log(e(U+1)))\rfloor\), and \(K_1=\lfloor U^{1/8}\rfloor\). For fixed \(D\) (or \(D\le H/2\)) one has \(s\le2H\), \(r\le4H\) for large \(p\). Thus \(N_0\le(e(U+1))^r\le p^{1/50}\), \(A=(rU)^2=p^{o(1)}\), and the differential injectivity and total-degree Stepanov conditions all hold uniformly, including \(D_0=O(s)=o(rU)\) in the nonzero-root case or \(D_0=O(s)=o(U)\) in the one-log case. The finite discarded pole counts are absorbed in \(p/U\). Since \((s+1)^2=O(L^2)\) and \(m^2\le U^{1/100}\), summing (16) over the at most \(m^2\) pairs of labels shows that the occupied edge set of a fixed gap \(D<h\le H\) has size \(O(p U^{-1/12})\), uniformly.

Delete one endpoint for every such edge, at cost \(O(HpU^{-1/12})\). In every block of \(H+1\) consecutive positions, remaining occupied positions have diameter at most \(D\) and hence number at most \(D+1\). This proves (12), with factor \(D+1\) in the uniform \(D\)-range. The same global deletion count is \(o(N/H)\) for \(N\ge p U^{-1/20}\asymp p/(Lm)^{10}\), since \(H^2 U^{-1/12+1/20}=o(1)\), giving the local assertion. As before the ordinary residue condition is separate and not imposed: even these moving-polynomial digit restrictions do not exclude an arbitrary actual square owner.


## 7. Explicit leading constant by taking the union of short-gap starts

This sharpens Section 4's implied constant without changing its actual-digit-only scope.

Let \(L=\log p\) and a digit menu have size \(1\le m\le\exp(L^{9/10})\). Set
\[
 B=5\log L+4\log(m+1),\qquad
 H=\left\lfloor\frac{L}{4(B+12\log\log L)}\right\rfloor,
\quad
 U=\left\lceil H^5 m^4(\log(H+2))^6\right\rceil,
\quad
 K_1=\left\lfloor(U/(H^2m^4))^{1/3}\right\rfloor.
\]
All these parameters tend to infinity uniformly, \(H\le L\), and \(K_1\asymp H(\log H)^2\). For any \(2\le h,h'\le H\), compare an edge of gap \(h\) at physical start \(j\) and an edge of gap \(h'\) at start \(j'\), with distinct prime dilators \(A_1,B_1\in[K_1/2,K_1]\) and \(A_1j-B_1j'=tp\). Use the two respective short-product equations from Section 3 of the public note. Eliminating the \(q_p(j)\) term with the two respective \(B_h(j), B_{h'}((A_1/B_1)j)\) gives a scalar equation in \(r=h+h'-2\le2H\) affine logs
\[
 f(-j/a)\ (1\le a<h),\qquad f(-A_1j/(B_1a'))\ (1\le a'<h').
\]
All their coefficients are nonzero (each is a product of one nonzero \(B\)-polynomial and one nonzero \(V\)-polynomial) with degrees \(O(h+h')\), and the rational target degree is \(O(h+h')\). The private poles are distinct by \(A_1,B_1>H\), \(2K_1H<p\), exactly as before.

Use the total-degree Stepanov bound with total \(Y\)-degree \(d=rU\), \(A=d^2\), \(Z\)-degree \(d\). The monomial-space dimension \(N_0\le(e(U+1))^r\) obeys the injectivity inequality \(N_0(A+2rN_0)<p\). Indeed \(\log(e(U+1))\le B+8\log\log L\) for all sufficiently large \(p\), so
\[
 2\log N_0\le 4H\log(e(U+1))
 \le L\frac{B+8\log\log L}{B+12\log\log L}.
\]
The gap to \(L\) is \(\gg L\log\log L/(B+\log\log L)\gg L^{1/10}\log\log L\), dominates \(\log(2r)\), and \(\log A=o(L)\); therefore both terms in the injectivity inequality are negligible compared to \(p\). Also \(d^2\ge200r\), \(D_0=O(r)=o(d)\), so all total-degree parameters hold. The one-equation root bound gives \(O(p/U)\) per fixed carry and two target differences, uniformly.

Instead of summing all edge sets for deletion, take their union \(E=\bigcup_{h=2}^H E_h\), where \(E_h\) is the physical start set. A point in \(A_1E\cap B_1E\) belongs to a pair of such gap sets, one for each dilator. There are \(O(H^2)\) gap pairs, \(O(m^4)\) target-difference choices, and \(O(K_1)\) carries. Thus
\[
 |A_1E\cap B_1E|\ll K_1 H^2m^4 p/U.
\]
There are \(\asymp K_1/\log K_1\) prime dilators, and inclusion-exclusion gives
\[
 |E|\ll p\log K_1/K_1+pK_1^2 H^2m^4/U
      =O\bigl(p/(H\log H)\bigr).
\]
The h=1 bound \(|E_1|\le m^2p^{1/2+o(1)}=o(p/H)\) is unchanged. Delete the occupied preceding row \(j-1\) for every \(j\in E\cup E_1\). All remaining occupied rows have spacing at least \(H+1\), and the deletion cost is only \(o(p/H)\). Their count is therefore \((1+o(1))p/H\). Rewriting the choice of \(H\) gives the uniform explicit leading-coefficient bound
\[
 \#\{n<p:q_p(n!)\in\mathcal T\}
 \le (1+o(1))\frac{p\,[20\log\log p+16\log(m+1)]}{\log p}.
\]
The \(o(1)\) is uniform in the stated subexponential menu range, since \(H\gg L^{1/10}\) and \(B\ge5\log L\). In particular fixed or subpolylog menus have limsup leading coefficient at most 20. This proof uses no reflection and counts only same-color starts. It does not claim sharpness of the coefficient or an ordinary-residue improvement.