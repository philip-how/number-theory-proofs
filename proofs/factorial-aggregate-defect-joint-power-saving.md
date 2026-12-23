# Polynomial nonconcentration of the joint actual factorial residue and Fermat digit

*AI-assisted partial result, 23 December 2026. This strengthens the earlier [joint algebraic-graph logarithmic bound](factorial-joint-residue-algebraic-graph.md) by using an aggregate Frobenius-defect polynomial for each whole gap product. It controls the actual wild digit jointly with the ordinary residue, without statistical independence assumptions. It does not establish squarefree infinitude for a fixed factorial shift.*

Let \(p\) be an odd prime and let \(q_p(a)=(a^{p-1}-1)/p\bmod p\) for integer units. For \(0\le n<p\), put
\[
          X_n=n!\bmod p,\qquad V_n=q_p(n!).
\]
Fix \(D\ge1\). For \(1\le i\le m\) let \(F_i(T,X,V)\in\mathbb F_p[T,X,V]\) be nonzero polynomials of total degree at most \(D\), of positive degree in \(V\), whose coefficients as polynomials in \(V\) have gcd one up to a unit in \(\mathbb F_p(T)[X]\). This is the nonverticality condition of the previous logarithmic theorem, and includes reduced rational graphs \(V=A(T,X)/B(T,X)\) on their defined points.

**Theorem.** Fix \(0\le\xi<1/24\) and assume \(m\le p^\xi\). For every fixed
\[
                   0<\delta<\frac{1-24\xi}{25}
\]
uniformly in the label menu and the polynomials,
\[
 \boxed{\displaystyle
      \#\{0\le n<p:F_i(n,X_n,V_n)=0\text{ for some }i\}
                     \ll_{D,\xi,\delta} p^{1-\delta}.}
 \tag{1}
\]
For a fixed menu this gives \(O_{D,m,\varepsilon}(p^{24/25+\varepsilon})\), and the same holds for uniformly subpower menus for each fixed \(\varepsilon>0\) once the subpower bound applies.

There is also a local version: choose \(\lambda\) so that
\[
       4\delta+4\xi<\lambda<
                   \min\{(1-2\delta)/5,(1-\delta)/6\}.
 \tag{2}
\]
On every interval of \(N\) consecutive physical rows in \([0,p)\), where
\(N\ge p^{1+4\delta+4\xi-\lambda+\varepsilon}\) for fixed \(\varepsilon>0\), the occupied count is \(O_{D,\xi,\delta,\lambda,\varepsilon}(N/p^\delta+1)\). If this lower condition on \(N\) is nonempty, it gives a polynomially shorter interval version. Neither coordinate can be replaced by an arbitrary artificial lift of the ordinary factorial residue.

## 1. An aggregate Frobenius defect and its derivative

For a positive integer \(s<p\), define the integer polynomial
\[
 P_s(T)=\prod_{a=0}^{s-1}(T+a),\qquad
 C_s(T)=\frac{P_s(T)^p-P_s(T^p)}{p}\in\mathbb Z[T].
 \tag{3}
\]
Integrality follows from the characteristic-\(p\) Frobenius identity for the reduction of \(P_s\). Write \(P_0=1,C_0=0\). In particular \(P_1=T,C_1=0\). For a physical integer \(j\) with all factors \(j,j+1,\ldots,j+s-1\) units,
\[
      P_s(j) q_p(P_s(j))
         = C_s(j)+jP_s'(j)q_p(j)\pmod p .
 \tag{4}
\]
Indeed \(j^p=j+p j q_p(j)\pmod{p^2}\); insert this in \(P_s(j^p)\) using its integral Taylor expansion and subtract \(P_s(j)\) from the numerator of (3).

Let \(K=\mathbb F_p(Z)\) and regard \(T\) as a separate indeterminate. Under the evaluation \(T=z,\ Z=z^p\) into \(\mathbb F_p(z)\), the derivative of the evaluated reduction \(y_s(z)=C_s(z)\bmod p\) is the evaluation of
\[
        R_s(T,Z)=P_s(Z)\frac{P_s'(T)}{P_s(T)}
                         -\frac{ZP_s'(Z)}{T}.
 \tag{5}
\]
This follows by differentiating the integer polynomial (3) before reduction: \(C_s'=P_s^{p-1}P_s'-T^{p-1}P_s'(T^p)\). The reduction has degree at most \(ps\). In (5), at each private nonzero pole \(-a\) for \(1\le a<s\), the residue is \(P_s(Z)\ne0\) in \(K\). The pole at zero may be shared.

Consequently for any strictly increasing list \(2\le s_1<\cdots<s_r\le H<p\), the residue vectors of \(R_{s_1},\ldots,R_{s_r}\) are independent over \(K\). Select one pole in the initial list \(-1,\ldots,-(s_1-1)\), and one in each subsequent new gap; the residue matrix is triangular up to reversing the column order, with nonzero diagonal. A common denominator \(Q(T)=\prod_{0\le a<s_r}(T+a)\) has degree \(q=s_r\le H\). Every \(QR_{s_i}\) has \(T\)-degree at most \(q-1\) and \(Z\)-degree at most \(H\). The point of (3) is that a whole gap of length \(s\) now uses just **one** scalar defect variable, not \(s-1\) separate finite logs.

## 2. Polynomial auxiliary bound with few aggregate variables

Here \(1\le r\le3\). Suppose \(G(T,Y_1,\ldots,Y_r)\ne0\) has degrees \(\deg_TG\le C_0H\) and \(1\le b=\deg_YG\le b_0\), with fixed \(C_0,b_0\). Take the independent aggregate functions above and set
\[
   d=\lfloor p^\lambda\rfloor,\quad H=\lfloor p^\delta\rfloor,\qquad
   A=\left\lceil100(1+C_0)H^2d^2\right\rceil,\quad C=Hd,\quad
   J=\left\lfloor \frac{Hd^2}{100br}\right\rfloor .
\]
Assume \(\lambda,\delta>0,\ 2\delta+5\lambda<1,\ \delta+6\lambda<1\). For sufficiently large \(p\), uniformly in the gap lengths and \(G\), the number of physical solutions of
\[
                      G(j,y_{s_1}(j),\ldots,y_{s_r}(j))=0
 \tag{6}
\]
is \(O_{C_0,b_0,r}(p/d+H)\).

First we justify the nonvanishing of a low-degree auxiliary polynomial. Put \(N_0=\binom{r+d}{r}\), and \(\mathcal D=\partial_T+\sum_i R_{s_i}\partial_{Y_i}\). The [differential row-space lemma](factorial-fermat-digit-differential-stabilization.md), §1, applies with the common denominator degree \(q\le H\) replacing \(2r\); the only needed properties are independent residue vectors and \(\deg_T(QR_{s_i})\le q-1\). Accordingly, evaluation is injective for polynomials over \(K\) of \(T\)-degree at most \(A\), total \(Y\)-degree at most \(d<p\), if
\[
                           N_0(A+qN_0)<p .
 \tag{7}
\]
For clarity, in the stabilized differential span of a hypothetical evaluated relation \(P\), use the rows \(Q^j\mathcal D^jP\), \(0\le j<t\le N_0\). Their degrees are at most \(A+qj\). A normalized row of smallest leading monomial has rational coefficient numerator/denominator degrees at most \(t(A+q(t-1))<p\) by a single pivot minor. Thus every nonzero denominator evaluates nonzero, as the evaluated \(T\) has degree \(p\) over \(K\). The row is still a relation. Stability forces its derivative under \(\mathcal D\) to be zero. Its highest homogeneous \(Y\)-degree coefficients are constants in \(K\) (a rational function in \(T\) with degrees less than \(p\) and derivative zero is constant). Any positive highest \(Y\)-degree, which is less than \(p\), gives at the next degree a derivative equal to a nonzero constant linear combination of the \(R_{s_i}\). This has a nonzero simple-pole residue, whereas a rational derivative has none. Thus the row is a nonzero element of \(K\), a contradiction. This proves (7). Since \(r\le3\), the stated conditions give
\[
    N_0(A+qN_0)=O_{C_0}(H^2d^5+Hd^6)<p
\]
for large \(p\), and all degree bounds are applicable.

Take an auxiliary polynomial \(\Phi(T,Z,Y)\) over \(\mathbb F_p\) of \(T\)-degree at most \(A\), \(Z\)-degree at most \(C\), and total \(Y\)-degree at most \(d\). There are \((A+1)(C+1)N_0\) coefficients. Put \(B_j=Q^j\mathcal D^j\Phi\) for \(0\le j<J\). The recurrence \(B_{j+1}=Q\mathcal D B_j-jQ'B_j\) gives degree bounds \(A+qj\) in \(T\), \(C+Hj\) in \(Z\), and \(d\) in \(Y\). Setting \(Z=T\) therefore gives \(T\)-degree at most \(A+C+2Hj\).

As in [the algebraic-test pseudodivision argument](factorial-joint-residue-algebraic-graph.md), §1, a constant linear invertible change of the \(Y\)-coordinates makes \(G\) have leading coefficient \(g(T)\ne0\) at \(Y_r^b\), independent of the other \(Y\)'s. To choose the last basis vector, use that the nonzero top homogeneous polynomial of \(Y\)-degree \(b<p\) cannot vanish everywhere on the finite-field grid. Pseudodivide \(B_j(T,T,Y)\) by \(G\) in \(Y_r\) with at most \(d\) fixed rounds; total \(Y\)-degree does not increase, and \(T\)-degree increases by at most \(dC_0H\). The remaining \(T\)-degree is therefore at most \(A+C+2HJ+dC_0H<2A\), and \(Y_r\)-degree is less than \(b\). Require the remainder identically zero. With \(N_1=\binom{r-1+d}{r-1}\), this imposes at most \(3AbN_1\) linear conditions per derivative. Since \(N_0/N_1=1+d/r\) and \(3Jb/[C(1+d/r)]\le3/100\), their total is smaller than the number of unknowns. A nonzero solution \(\Phi\) exists and evaluates to a nonzero polynomial by (7).

At any solution of (6) outside poles and zeros of \(g(T)\), the first \(J\) evaluated derivatives vanish. Powers of \(Q\) and \(g\) are units there, and \(Z=T\) at physical points. As \(J<p\), this forces multiplicity at least \(J\). Evaluation degree is at most \(A+pC+pHd\le3pHd\) for sufficiently large \(p\), and \(J\gg_{b_0,r}Hd^2\). The root count is \(O_{b_0,r}(p/d)\), plus the \(O_{C_0}(H)\) excluded points. This proves (6)'s claimed bound. If \(G\) instead has \(Y\)-degree zero, its root count is at most its nonzero \(T\)-degree.

## 3. Four actual graph contacts eliminate their initial coordinates

Fix a pattern of four distinct rows
\[
     j-1,\quad j+s_1-1,\quad j+s_2-1,\quad j+s_3-1,
 \qquad 1\le s_1<s_2<s_3\le H,\qquad 1\le j\le p-s_3.
\]
Fix a tested label at every row, allowing repetitions. Write \(s_0=0\). Use formal variables \(X,V,W\) for the initial ordinary residue, initial digit, and \(q_p(j)\). By multiplicative additivity of \(q_p\) and (4), the exact transforms at these rows are
\[
        X_{j+s-1}=P_s(j)X,\qquad
        V_{j+s-1}=V+\frac{Y_s(j)+jP_s'(j)W}{P_s(j)},
 \tag{8}
\]
where \(Y_s=C_s\) for positive \(s\), with \(Y_0=Y_1=0\). The second formula for \(s=0\) is simply \(V\); for \(s=1\) it is \(V+W\). Every physical denominator is a unit by the given row range.

Consider these four graph equations after substituting (8) and the correct shifted \(T\)-argument. Treat the \(r\le3\) nonzero aggregate-variable symbols for \(s_i\ge2\) as algebraically independent over \(\mathbb F_p(T)\), with root unknowns \(X,V,W\). These equations have no common zero over the algebraic closure of the resulting rational function field. To check this, the coefficient gcd-one condition on \(F_i\) is preserved by shift in \(T\), scaling \(X\) by the nonzero rational function \(P_s(T)\), and field extension. Thus for any specialized \(X\) the polynomial in its final coordinate is not identically zero, and any final-coordinate root is algebraic over \(\mathbb F_p(T)(X)\).

If \(s_1\ge2\), the first test is one nonzero equation on \(X,V\), giving transcendence degree at most one over \(\mathbb F_p(T)\). Adding \(W\) raises it to at most two. For each of the last three equations, the actual final coordinate in (8) would be algebraic over \(\mathbb F_p(T)(X,V,W)\), hence so would the corresponding \(Y_s\). The three independent aggregate symbols contradict this degree bound. If \(s_1=1\), the second test makes \(W\) algebraic over \(\mathbb F_p(T)(X,V)\), since its final coordinate is \(V+W\). There remain two independent aggregate symbols, but the transcendence degree is now at most one. This is again impossible.

Clear the \(T\)-denominators. In the three unknowns \(X,V,W\), the four equations have degree at most \(D\); coefficients have \(T\)-degree \(O_D(H)\) and total aggregate-symbol degree \(O_D(1)\). Exactly as in the [previous joint-graph proof](factorial-joint-residue-algebraic-graph.md), §2, apply the effective Nullstellensatz (Kollár 1988, degree-two equations may be squared without changing their zeros) over the rational function field in \(T,Y\). It gives an identity \(1=\sum_i J_iG_i\) of unknown-degree bounded solely in terms of \(D\). Expanding in the bounded set of unknown monomials gives a linear system of dimension \(O_D(1)\); solve using a nonzero pivot determinant and clear it. The resulting nonzero numerator \(\Delta(T,Y)\) has \(T\)-degree \(O_D(H)\) and total \(Y\)-degree \(O_D(1)\) (the constant-degree case can be handled directly). At every genuine graph quadruple its evaluation is zero, since the initial values in (8) make all four equations vanish. Thus section 2 with its fixed \(C_0,b_0\) bounds the number of such starts for this pattern and labels by \(O_D(p/d+H)\).

## 4. Parameter balance and physical deletion

Let \(\xi,\delta,\lambda\) satisfy the stated assumptions and (2). The strict inequalities in (2) are feasible: \(25\delta+24\xi<1\) implies both \(4\delta+4\xi<(1-\delta)/6\) and \(4\delta+4\xi<(1-2\delta)/5\). All aggregate lists in section 3 have \(r\le3\). Section 2 applies uniformly to every pattern and label tuple. Since \(Hd<p\), its \(H\) error is dominated by \(p/d\).

There are at most \(H^3m^4\) patterns and label tuples. Delete the first occupied row of every genuine quadruple of span at most \(H\); the total deletion cost is
\[
         O_D\bigl(H^3 m^4 p/d\bigr)
              =o(p/H),
\]
because \(\lambda>4\delta+4\xi\). After deletion, any \(H+1\) consecutive rows contain at most three occupied rows. This proves (1). On a physical interval of \(N\) rows, the same global deletion bound is \(o(N/H)\) under the stated local size condition. The spacing estimate gives \(O(N/H+1)\), proving the local assertion.

The key gain replaces a number of finite-log coordinates growing with the physical gap by a bounded number of aggregate coordinates attached to the actual short products. It is a true power-saving for actual wild algebraic graphs but does not beat the much stronger known ordinary factorial fixed-residue estimates. In particular it cannot alone rule out an isolated prime-square owner for fixed \(c\), even though such a contact lies on a constant joint-residue test.

The derivation of this polynomial saving, including the nonvanishing lemma, generic elimination and parameter balance, was independently checked by a second mathematical reasoning pass. No human peer review or priority claim is implied.


## 5. All bounded-degree tests: an elementary vertical-content bound

The nonverticality hypothesis can in fact be removed from theorem (1), including \(T\)-dependent vertical factors. The reason is that an ordinary algebraic test by itself has a stronger polynomial nonconcentration bound.

**Ordinary algebraic-test lemma.** For a menu of \(m\ge1\) nonzero polynomials \(G_i(T,X)\in\mathbb F_p[T,X]\) of total degree at most \(D\), the number of physical factorial rows in any interval of \(N\) consecutive indices inside \([0,p)\) satisfying at least one \(G_i(n,X_n)=0\) is
\[
                          O_D(N^{2/3}m^{2/3}+m).
 \tag{10}
\]
Remove powers of \(X\) from each polynomial, which does not change the tests on \(X_n\ne0\). Polynomials then independent of \(X\) account for at most \(Dm\) rows. Every remaining polynomial has positive \(X\)-degree and nonzero constant coefficient as a polynomial in \(X\).

For labels \(i,i'\) and a short gap \(s\) with \(4D<s<p\), the polynomials
\[
            G_i(T-1,X),\qquad
            G_{i'}(T+s-1,P_s(T)X)
\]
are coprime over \(\mathbb F_p(T)\). To prove this, assume a common root \(x\) in a finite algebraic extension. A nonzero leading and constant coefficient of each original shifted polynomial in \(X\) gives a list of four nonzero polynomials in \(T\), each of degree at most \(D\). Choose a root \(T=-a\) of \(P_s\) at which all four are nonzero, possible since \(P_s\) has \(s>4D\) distinct roots in \(\mathbb F_p\). At any place of the finite algebraic extension above \(T=-a\), the root \(x\) of the first polynomial must be a unit: if its valuation were positive the unit constant term would be the unique term of minimal valuation, and if negative the unit leading term would be uniquely minimal. The same reasoning forces \(P_s(T)x\), a root of the second original shifted polynomial, to be a unit. But \(P_s\) vanishes at the chosen place and \(x\) is a unit, a contradiction. The nonzero resultant of the two polynomials in \(X\) has \(T\)-degree \(O_D(s+1)\), by the Sylvester determinant. Thus at most \(O_D(s)\) physical starts can give the two indicated ordinary graph hits at that gap.

For a window size \(H<p\) there are \(O_D(m^2H^2)\) such marked starts, summing over both labels and \(4D<s\le H\); delete these starts. Any remaining \(H+1\) consecutive rows contain at most \(4D+1\) occupied rows, because their minimum and maximum could not be separated by more than \(4D\). The bound on an interval of length \(N\) is consequently \(O_D(N/H+1+m^2H^2+m)\). Take \(H\) of order \((N/m^2)^{1/3}\) when this is large enough; otherwise the trivial bound \(N=O_D(N^{2/3}m^{2/3})\) suffices. This proves (10).

Now let the original joint polynomials \(F_i(T,X,V)\) be arbitrary nonzero polynomials of total degree at most \(D\). Factor out their polynomial content with respect to \(V\), choosing the gcd in the UFD \(\mathbb F_p[T,X]\). A \(V\)-independent test is just the ordinary case. The zero set of the content is an ordinary test \(G_i(T,X)=0\) and the positive-\(V\)-degree primitive quotient satisfies the required gcd-one condition in \(\mathbb F_p(T)[X]\), by localization and Gauss's lemma. Both factors have total degree at most \(D\). Apply (10) to the content menu and the preceding joint theorem to the primitive menu. Under \(\xi<1/24,\ \delta<(1-24\xi)/25\) the global ordinary contribution \(O_D(p^{2/3+2\xi/3}+p^\xi)\) is \(o(p^{1-\delta})\). Under the same stated local condition, \(\lambda<1/6\) and \(N\ge p^{1+4\delta+4\xi-\lambda+\varepsilon}\), the ordinary contribution is \(o(N/p^\delta)\) as well (even its global bound suffices). These estimates therefore prove (1) and its local version for all nonzero bounded-degree algebraic tests, with no nonverticality assumption.

The valuation-resultant lemma and the content reduction were independently checked. This is an ordinary moving-graph bound and a generalization of the earlier joint graph theorem, not a new squarefree-infinitude proof.
