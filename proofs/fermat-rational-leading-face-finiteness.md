# Finiteness of fixed rank-dependent exponential graphs with rational simple leading faces

*AI-assisted partial result, unconditional. This removes another class of depth-compatible graphs with genuine rank dependence. The rational-face case is elementary/effective in principle; the constant-number-field face case uses the ineffective Subspace theorem. It does not cover arbitrary algebraic leading coefficients depending on the rank.*

Fix \(s\ge0\), \(d=2^s\), \(C=2d\), \(F(X)=X^d+1\), and a fixed primitive irreducible polynomial \(P(T,X,Y)\in\mathbb Z[T,X,Y]\) with positive degrees in \(X,Y\). Let \(r\) range over large odd prime ranks and let \(p\) be an actual primitive square owner of \(F(2^r)\), so \(p^2\mid F(2^r)\) and \(\operatorname{ord}_p(2)=Cr\). We study solutions
\[
                              P(r,2^r,p)=0 .
\tag{1}
\]

Write \(P(T,X,Y)=\sum_{i,j}a_{ij}(T)X^iY^j\) over its nonzero coefficient pairs. As proved in the [cyclotomic Newton graph screen](fermat-cyclotomic-newton-owner-screens.md), along any infinite solution sequence the growth rate \(\log_2 p/r\) must be within \(O_P(\log r/r)\) of a positive rational slope from the finite set
\[
             \mathcal L=\{(i-i')/(j'-j)>0:
                      a_{ij}a_{i'j'}\ne0,\ j'\ne j\}.
\]
For each such slope write \(\theta=m/e>0\) in lowest terms, \(m,e\) positive integers. For each residue \(0\le t<e\) put \(N=\max_{i,j}(ei+mj)\), and define the face polynomial
\[
  Q_{\theta,t}(T,U,W)
     =U^N P(T,2^t U^{-e},U^{-m}W)
     =\sum_{i,j}2^{ti} a_{ij}(T)\,U^{N-ei-mj}W^j,
  \qquad
  Q_{0,\theta,t}(T,W)=Q_{\theta,t}(T,0,W).
\tag{2}
\]
These are polynomials, and the nonzero face specialization \(Q_{0,\theta,t}\in\mathbb Q[T,W]\) contains exactly the leading Newton-face terms.

**Theorem.** Suppose for every \(\theta\in\mathcal L\) and residue \(t\) whose face can contribute, all nonzero roots of \(Q_{0,\theta,t}(T,W)\) over \(\overline{\mathbb Q(T)}\) are simple, and belong to \(K_{\theta,t}(T)\) for some fixed number field \(K_{\theta,t}\) (the field can depend on the face but not on the rank). Then (1) has only finitely many actual primitive square-owner ranks. No GRH or abc is required.

One may use this face criterion locally: if an infinite solution sequence were to follow any one of these slopes/residue classes whose scaled leading root is simple and lies in a fixed number-field rational function \(K(T)\), that subsequence is impossible. Thus previously excluded slopes from the cyclotomic Newton screen need not be checked. Faces having no nonzero roots are automatically impossible.

If the relevant leading roots already lie in \(\mathbb Q(T)\), the proof below does not need the Subspace theorem: the integer-separation step is elementary with a finite threshold controlled by the fixed graph and its rational branch data. The constant-number-field condition is genuine, and does not cover a general leading algebraic function such as \(\sqrt T\).

## 1. Uniform analytic specialization near a rational-in-rank leading root

Suppose an infinite sequence of actual contacts exists. By the finite slope list choose one \(\theta=m/e\) and then a residue \(t\bmod e\) on an infinite subsequence. Write \(r=e n+t,\ z=2^n,\ u=z^{-1}\), and \(w=p z^{-m}\). The slope approximation gives fixed \(A>0\) with
\[
                             r^{-A}\ll w\ll r^A.
\tag{3}
\]
The actual equation is \(Q_{\theta,t}(r,u,w)=0\). We now suppress the slope and residue subscripts. Since the positive-\(U\) coefficients in \(Q\) are fixed polynomials in \(T,W\), (3) gives
\[
                       |Q_0(r,w)|\ll r^{A_1}/z
\tag{4}
\]
for some fixed \(A_1\).

At large \(r\), the nonzero roots \(w_i(r)\) of \(Q_0(r,W)\) given by the hypothesis are nonzero, distinct and finite; the degree and multiplicities, including the possible zero root, stabilize outside finitely many specializations. Indeed their defining rational functions are fixed, and their nonzero differences and their nonzero derivatives at a simple root are rational functions of \(T\) with coefficients in a fixed number field. Every nonzero such evaluated function is bounded above and below in magnitude by fixed powers of \(r\) for large positive real \(r\), by its leading numerator and denominator terms. In particular the leading coefficient of \(Q_0\) has this bound as well. Factorization and (4) then put \(w\) within \(r^{O(1)}z^{-1/D}\) of one root of \(Q_0(r,W)\), where \(D=\deg_W Q_0\) when positive. If \(D=0\), (4) directly contradicts the polynomial magnitude of this nonzero coefficient. If the close root is zero, its exponentially small distance contradicts the lower bound (3). Thus on a further infinite subsequence a fixed simple nonzero root \(w_0(T)\in K(T)\) is selected, and \(w\) is exponentially close to \(w_0(r)\).

We justify a uniform Taylor expansion at this branch, since an analytic radius depending on \(r\) must not be used without a bound. For sufficiently large \(r\), the derivative \(Q_{0,W}(r,w_0(r))\) is nonzero with magnitude \(\ge r^{-A_2}\) for some fixed \(A_2\). All higher \(W\)-derivatives of \(Q_0(r,W)\) and all relevant coefficients of \(Q(r,U,W)\) are bounded by a fixed power of \(r\) on \(|U|\le1, |W-w_0(r)|\le1\). Choose a large fixed \(B_1>0\). On the circle \(|W-w_0(r)|=\rho=r^{-B_1}\), the first Taylor term of \(Q_0\) dominates its higher terms, giving
\[
                       |Q_0(r,W)|\ge\tfrac12 r^{-A_2}\rho ,
\]
and there is exactly one zero inside, counted with multiplicity (also by the same first-term comparison). Increasing a fixed \(B_2>B_1\) enough, the perturbation \(Q(r,U,W)-Q_0(r,W)\) has magnitude less than this boundary lower bound uniformly for \(|U|\le\eta=r^{-B_2}\). Rouché's theorem gives exactly one root inside that circle for each \(|U|<\eta\), with multiplicity one. It depends holomorphically on \(U\) by the local analytic implicit function theorem and uniqueness throughout the disk. The actual \(w\), already exponentially close to \(w_0(r)\), is that root at \(U=u=1/z\).

At the formal parameter \(T\), \(Q(T,0,w_0(T))=0\) and \(Q_W(T,0,w_0(T))\ne0\) in \(K(T)\). Successive coefficient comparison in the equation \(Q(T,U,\sum b_j(T)U^j)=0\) gives unique formal coefficients \(b_j(T)\in K(T)\), starting with \(b_0=w_0\). Indeed the coefficient at each next order is linear in the next unknown with nonzero multiplier \(Q_W(T,0,w_0)\); all other terms are expressions in previous coefficients over \(K(T)\). At specialization to any sufficiently large \(r\) (avoiding the finitely many poles needed for the first \(m+1\) coefficients) these coincide with the analytic branch coefficients through order \(m\). The branch is bounded by a fixed power of \(r\) on \(|U|\le\eta/2\). Cauchy's estimate and summing the geometric Taylor tail for \(u\ll\eta\) yield
\[
        p=z^m w
           =\sum_{j=0}^{m} b_j(r) z^{m-j}
                           +O(r^{A_3}/z)
\tag{5}
\]
for some fixed \(A_3\). The polynomial-power error is uniform in the chosen infinite subsequence.

## 2. Conversion of the actual integer value into a rational exponential graph

Choose a fixed nonzero \(D(T)\in\mathbb Z[T]\) clearing all rational-function denominators of \(b_0,\ldots,b_m\) over the fixed number field \(K\). Such a rational polynomial denominator exists: write each \(b_j\) as a quotient of polynomials over \(K\), take a common denominator and multiply by its conjugate polynomials in a finite normal closure over \(\mathbb Q\), then by a rational integer clearing all coefficient denominators of the resulting rational denominator. Thus \(D(T)b_j(T)=B_j(T)\in K[T]\). On all sufficiently large \(r\), \(D(r)\ne0\); (5) gives
\[
                       D(r)p=\sum_{j=0}^{m} B_j(r)z^{m-j}
                                   +O(r^{A_4}/z).
\tag{6}
\]

If \(K=\mathbb Q\), multiply the fixed \(D\) by an additional fixed integer so all \(B_j\in\mathbb Z[T]\). The difference in (6) is then an integer tending to zero, and hence exactly zero. This already proves the actual \(p\) lies on a rational function of \(r,z\).

For general fixed \(K\), expand the \(B_j(T)\) in powers of \(T\); by taking real parts of coefficients, (6) gives \(D(r)p\) approximated by a fixed real algebraic linear combination of monomials \(r^a z^i\), where \(0\le i\le m\) and \(a\) belongs to a fixed finite range. Enlarge the monomial list to a rectangle of these exponents, including \(1\); zero coefficients cause no problem. Let the integer vector \(\mathbf v_r\) consist of \(D(r)p\) and all these monomial values. It is primitive because it includes 1. Its sup norm is at most \(r^A z^m\) for fixed \(A\), by (3) and fixed polynomial-degree bounds, and is at least \(z^m\). At the real place take the independent linear forms consisting of the first coordinate minus the stated algebraic linear combination, and all remaining coordinate forms. At the finite prime 2 take all coordinate forms.

By the \(p\)-adic Subspace theorem in the form used in the [fixed exponential algebraic graph finiteness proof](fermat-fixed-exponential-algebraic-graph-finiteness.md), it suffices that the product of these absolute values be at most \(\|\mathbf v_r\|_\infty^{-\epsilon}\). Here its exact estimate is
\[
 \left|D(r)p-\sum b_{a,i}r^a z^i\right|
 \ |D(r)p|_2
       \prod_{a,i}|r^a z^i|_\infty |r^a z^i|_2
       \ll r^{A_5}/z .
\tag{7}
\]
In fact each \(z^i\) is a power of 2 so its two factors cancel exactly; the remaining factors from the powers of \(r\) are at most fixed powers of \(r\), and the first coordinate is an integer so its 2-adic absolute value is at most one. Since \(\log z=n\log2\asymp r\), the polynomial factors are negligible, and (7) is \(\le\|\mathbf v_r\|_\infty^{-\epsilon}\) for any sufficiently small positive fixed \(\epsilon\) (e.g. \(1/(3(m+1))\)) and large \(r\).

The Subspace theorem therefore gives one nonzero rational linear relation between these coordinates on an infinite subsequence. Its coefficient at \(D(r)p\) is nonzero: otherwise it would assert \(\sum_i f_i(r)z^i=0\) on an infinite subsequence, for some not-all-zero rational polynomials \(f_i\). On taking the largest nonzero \(i\), its coefficient is nonzero for all sufficiently large \(r\) and of polynomial magnitude bounded below by a reciprocal fixed power of \(r\); the leading exponential term dominates all smaller terms since \(z=2^{(r-t)/e}\). This is impossible. Hence either by this Subspace argument or by the elementary rational-coefficient argument, on an infinite subsequence there is a fixed rational polynomial \(A(T,Z)\) with
\[
                                p=A(r,z)/D(r).
\tag{8}
\]
The denominator is a fixed nonzero rank polynomial and has polynomial magnitude in \(r\). We are not asserting that the entire formal branch of \(P\) is this rational function, only that the actual integer values equal this fixed rational graph infinitely often.

## 3. Contradiction to the actual square depth on that rank/exponential graph

Clear integer scalar denominators in (8) to obtain \(D,A\) with integer coefficients, \(D\) still a polynomial in rank alone. The actual target along this residue class is
\[
                  F(2^r)=F(2^t z^e)=G(z),
                      \qquad G(Z)=F(2^t Z^e).
\]
It is fixed squarefree with nonzero constant. Factor \(G\) into fixed distinct primitive irreducible factors \(G_i\in\mathbb Z[Z]\), times an integer content. For large actual primes \(p\) exclude the finite pairwise resultant/content primes; \(p^2\mid G(z)\) then forces \(p^2\mid G_i(z)\) for some such factor. From (8), \(p\mid A(r,z)\).

If \(G_i\nmid A(T,Z)\) over \(\mathbb Q(T)[Z]\), its nonzero resultant \(\operatorname{Res}_Z(G_i,A)\in\mathbb Z[T]\) is of fixed degree and at sufficiently large \(r\) has nonzero evaluation of polynomial magnitude. Its resultant identity implies \(p\) divides that integer. This contradicts the exponential lower bound \(p\gg r^{-A} z^m\) from (3) and \(m>0\). If \(G_i\mid A\) over \(\mathbb Q(T)[Z]\), then its primitive nature gives divisibility already in \(\mathbb Z[T,Z]\) by Gauss's lemma over the UFD \(\mathbb Z[T]\). Hence \(p^2\mid A(r,z)=D(r)p\), so \(p\mid D(r)\). This also contradicts the same exponential lower bound and the fixed nonzero denominator's polynomial magnitude. The finite factor list covers all actual solutions, and both cases are impossible on an infinite subsequence.

This proves the theorem for every qualifying leading face. In particular it closes all remaining depth-compatible branches of a fixed rank-dependent graph whenever its nonzero simple Newton-face roots have the specified constant-number-field rationality. The proof could handle further faces under an appropriate uniform rational Puiseux expansion, but it does not furnish one for arbitrary algebraic functions of \(T\) in varying number fields. No conclusion about general high-index primitive Wieferich singletons follows.
