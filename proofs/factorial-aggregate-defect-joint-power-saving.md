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


## 6. Five-contact direct pseudodivision strengthens the power saving

The four-contact argument above can be improved by one more physical contact and direct division in the five tested digit coordinates, rather than forming a single elimination hypersurface. This gives a stronger exponent, still only for algebraic graph nonconcentration.

**Stronger theorem.** In the notation and nonverticality assumptions of the preceding theorem, suppose \(0\le \xi<1/20\), \(m\le p^\xi\). For every fixed
\[
                0<\delta<\frac{1-20\xi}{21}
\]
the occupied count on all \(0\le n<p\) is \(O_{D,\xi,\delta}(p^{1-\delta})\). For fixed \(m\), or uniformly subpower menus, this is \(O(p^{20/21+\epsilon})\) for every fixed \(\epsilon>0\) (with dependence on the indicated parameters). There is a local version: choose \(\lambda\) with
\[
 \tfrac52(\delta+\xi)<\lambda<
           \min\{(1-2\delta)/7,(1-\delta)/8\}.
 \tag{20}
\]
On every interval of \(N\) physical rows in \([0,p)\) with
\[
                   N\ge p^{\,1+5\delta+5\xi-2\lambda+\epsilon}
 \tag{21}
\]
the count is \(O_{D,\xi,\delta,\lambda,\epsilon}(N/p^\delta+1)\). Removing vertical factors by section 5 gives the same bound for arbitrary nonzero tests of the stated fixed degree: its ordinary contribution in an interval of length \(N\) is \(O_D(N^{2/3}m^{2/3}+m)\), absorbed under (21) since \(\lambda<1/8\) and hence \(N\ge p^{3\delta+2\xi+\epsilon'}\) for some fixed \(\epsilon'>0\) (the full range \(N=p\) works as well). These bounds are for a joint actual-residue test, not a fixed-shift squarefree-infinitude theorem.

### 6.1 Five physical transforms and exceptional \(T\)-values

Fix five distinct row offsets
\[
  0=s_0<s_1<s_2<s_3<s_4\le H,\qquad
  n_i=j+s_i-1,\quad 1\le j\le p-s_4.
\]
Here \(H=\lfloor p^\delta\rfloor\). Fix a graph label at each row, permitting repeated labels, and write \(F_i\) for it for \(0\le i\le4\). Write \(X=X_{j-1}\) and \(U_i=V_{j+s_i-1}\) for their physical ordinary initial residue and actual digit coordinates. Let \(W=q_p(j)\). The preceding aggregate transform gives
\[
        X_{j+s_i-1}=P_{s_i}(j)X,\qquad
        C_{s_i}(j)=P_{s_i}(j)(U_i-U_0)-jP_{s_i}'(j)W.
 \tag{22}
\]
For \(s_i=0\) use \(P_0=1,C_0=0\); for \(s_i=1\), \(P_1(T)=T,C_1=0\) and (22) says \(W=U_i-U_0\). All the \(P_{s_i}(j)\) are units.

The graph equations at these rows are
\[
       L_i(T,X,U_i)=F_i(T+s_i-1,P_{s_i}(T)X,U_i)=0
 \tag{23}
\]
with \(T=j\). They are polynomials in their respective variables \(U_i\) separately, with coefficients in \(\mathbb F_p[T,X]\). Their degrees in \(U_i,X\) are at most \(D\), and in \(T\) at most \(O_D(H)\).

We first remove at most \(O_D(1)\) starts for which one specialized univariate graph polynomial is identically zero. Write
\[
                 F_i(T,X,V)=\sum_{l=0}^D f_{i,l}(T,X)V^l
\]
with absent coefficients zero. The gcd-one hypothesis over \(\mathbb F_p(T)[X]\) supplies
\[
          \sum_l A_{i,l}(T,X)f_{i,l}(T,X)=g_i(T)\ne0
 \tag{24}
\]
with \(A_{i,l}\in\mathbb F_p[T,X]\) and \(\deg g_i=O_D(1)\), uniformly. For clarity, over \(\mathbb F_p(T)\) a Bezout identity expressing 1 exists with \(X\)-degrees at most \(D\): choose one nonzero coefficient; if nonconstant, reduce the other coefficients' multipliers modulo it, then solve for its own multiplier by division. This is possible since the images of the others generate the unit ideal in the quotient. If the chosen coefficient is a unit, use its reciprocal. These bounded-degree linear equations have matrix size bounded solely by \(D\) and entries of \(T\)-degree at most \(D\). Solving with a nonzero pivot minor and clearing it gives (24). At a physical start for which all the coefficients of one \(L_i(j,X,V)\) vanish at the physical \(X\), (24), evaluated at \(T=j+s_i-1\) and \(X=P_{s_i}(j)X\), forces \(g_i(j+s_i-1)=0\). Each \(g_i\) has at most \(O_D(1)\) roots, and each shifted physical argument is injective modulo \(p\). This proves the exceptional-start bound.

At every remaining graph quintuple, each specialized polynomial \(L_i(j,X,V)\) is nonzero and vanishes at \(V=U_i\). Its actual degree \(b_i\) is therefore in \([1,D]\). Take all possible degree profiles \(\boldsymbol b=(b_0,\ldots,b_4)\), at most \(D^5\), omitting a profile whenever an indicated leading coefficient is the zero polynomial. For each profile define the truncated test
\[
 L_{i,b_i}(T,X,U_i)=
       \sum_{l\le b_i} f_{i,l}(T+s_i-1,P_{s_i}(T)X)U_i^l
\]
with leading coefficient \(g_{i,b_i}(T,X)\). At a physical quintuple of its actual profile, these five truncated tests vanish, and all their indicated leading coefficients are nonzero at the physical \(T,X\). No condition on the globally leading coefficient of the original test is imposed. This is why degree profiles handle even arbitrary specialization degree drops.

### 6.2 A common auxiliary polynomial for all profiles

Let \(r\) be the number of positive gaps \(s_i\ge2\). If \(s_1\ge2\), \(r=4\). If \(s_1=1\), \(r=3\) and the substitution \(W=U_1-U_0\) in (22) is exact, so we use no separate \(W\) coordinate. For the selected positive gaps let \(Y=(Y_1,\ldots,Y_r)\) denote their formal aggregate defect variables \(C_s\), and let \(Q,\mathcal D\) be precisely the common denominator and differential operator from the preceding aggregate construction. Thus \(\deg Q\le H\), the independent private residue property holds for all \(r\le4\), and the numerator of \(Q R_s\) has \(T\)-degree \(\le\deg Q-1\) and \(Z\)-degree \(\le H\).

Put \(d=\lfloor p^\lambda\rfloor\) with (20), and choose
\[
    C=Hd,\qquad A=\lceil K_D H^2d^3\rceil,\qquad
    J=\lfloor \kappa_D H d^3\rfloor
\]
where \(K_D\ge1\) is a fixed sufficiently large constant and \(\kappa_D>0\) a fixed sufficiently small constant depending only on \(D\). Take the auxiliary polynomial \(\Phi(T,Z,Y)\) over \(\mathbb F_p\) with separate \(T,Z\)-degrees at most \(A,C\) and total \(Y\)-degree at most \(d\). The number of its free coefficients is
\[
 (A+1)(C+1)\binom{d+r}{r}\gg_r A H d^{r+1}.
 \tag{25}
\]
For \(0\le \ell<J\), form \(B_\ell=Q^\ell\mathcal D^\ell\Phi\). By the preceding recurrence, \(B_\ell\) has degree in \(T,Z\) at most \(A+H\ell,C+H\ell\), and total \(Y\)-degree at most \(d\). Set \(Z=T\) and make the formal substitution
\[
              Y_s=P_s(T)(U_s-U_0)-T P_s'(T)W,
 \tag{26}
\]
with \(W=U_1-U_0\) substituted if \(s_1=1\). Call the resulting polynomial \(B_\ell^*(T,X,U_0,\ldots,U_4,W)\), with no \(W\) in the second case. In either case the total degree in the digit unknowns \(U_i,W\) is at most \(d\), the \(X\)-degree is zero, and the \(T\)-degree is at most \(A+C+2H\ell+Hd\) because every coefficient in (26) has \(T\)-degree at most \(H\).

For each profile, pseudodivide \(B_\ell^*\) successively in the five variables \(U_i\) by the corresponding \(L_{i,b_i}\). Use a fixed descending loop from exponent \(d\) to \(b_i\): writing \(g=g_{i,b_i}\), each step at current exponent \(e\ge b_i\) replaces the working polynomial \(B\) by
\[
             gB-\bigl[U_i^e\bigr]B\ U_i^{e-b_i} L_{i,b_i}.
 \tag{27}
\]
This is linear in the original coefficients of \(\Phi\), whether or not the coefficient being removed vanishes. It lowers degree in that \(U_i\) below \(e\), and increases \(T,X\)-degrees by at most \(O_D(H),D\) respectively, but does not increase total \(U_i,W\)-degree: extraction of the coefficient removes degree \(e\) and the replacement factor has \(U_i\)-degree at most \(e\). Because each divisor has coefficients depending *only* on \(T,X\), already reduced \(U_j\)-degrees for \(j\ne i\) never increase. Each variable needs at most \(d\) such rounds, so at the end the remainder \(R_{\boldsymbol b,\ell}\) has \(T\)-degree at most
\[
             A+C+2H J+O_D(Hd)=O_D(A),
\]
\(X\)-degree \(O_D(d)\), separate \(U_i\)-degrees strictly less than \(b_i\le D\), and \(W\)-degree at most \(d\) in the case it is present. Consequently the number of its possible monomials is \(O_D(A d^2)\) if \(r=4\), and \(O_D(A d)\) if \(r=3\). These are both \(O_D(A d^{r-2})\). Requiring \(R_{\boldsymbol b,\ell}\equiv0\) imposes at most this many homogeneous linear conditions per derivative/profile.

Over all \(\ell\) and the at most \(D^5\) profiles, the total number of conditions is
\[
            O_D(J A d^{r-2})=O_D(\kappa_D A H d^{r+1}).
\]
Choose \(\kappa_D\) small enough that this is strictly smaller than the number (25); for large \(p\), \(J\) is positive. There is therefore a nonzero solution \(\Phi\).

### 6.3 Nonvanishing and multiplicity

The differential injection lemma from the preceding aggregate proof (its residue-vector argument works for any fixed \(r\), with dimension \(\binom{d+r}{r}\)) applies to this \(\Phi\) over \(K=\mathbb F_p(Z)\). Indeed the sufficient condition is
\[
 \binom{d+r}{r}\left(A+H\binom{d+r}{r}\right)
       =O_D(H^2d^7+Hd^8)<p,
\]
using \(r\le4\), \(2\delta+7\lambda<1\) and \(\delta+8\lambda<1\) from (20). Thus \(\phi(z)=\Phi(z,z^p,C_{s_1}(z),\ldots,C_{s_4}(z))\), with only the nonzero aggregates included, is a nonzero polynomial. The aggregate reduction polynomials have degree at most \(pH\). Its degree is at most
\[
               A+pC+pHd\le3pHd
\]
for large \(p\), since \(A/(pHd)\ll_D Hd^2/p=o(1)\).

At a nonexceptional physical graph quintuple, take its actual degree profile \(\boldsymbol b\). Each pseudodivision identity has the form \(g_i^{M_i}\) times the incoming working polynomial, equal to its outgoing remainder modulo the corresponding truncated test. At the actual quintuple the test is zero and the leading coefficient \(g_i\) is nonzero. Applying this through the five steps shows that the final zero remainder forces the original \(B_\ell^*(j,X,U,W)\) to vanish, for every \(\ell<J\). Substitution (22) and (26) therefore gives \(B_\ell\) evaluated at \(z=j\) zero. The common denominator \(Q(j)\) is nonzero by the physical span. By the chain rule over \(\mathbb F_p\), with derivative of \(z^p\) zero, this is exactly the vanishing of the first \(J\) ordinary derivatives of \(\phi(z)\) at \(j\). Since \(J<p\), the factorials up to \(J-1\) are units and the root has multiplicity at least \(J\).

It follows that, uniformly in the offsets and labels, the number of starts for this quintuple is at most
\[
          O_D(1)+\deg(\phi)/J=O_D(p/d^2+1).
 \tag{28}
\]
The first summand accounts for (24)'s exceptional starts. No exclusion of generic transversal roots or assumption about the statistical behavior of the Fermat digits has been used.

### 6.4 Deletion and balance

There are at most \(H^4m^5\) ordered offset-and-label tuples. Since \(\delta+2\lambda<1\), in particular \(p/d^2\to\infty\). Delete the first occupied row of every actual quintuple of span at most \(H\). By (28) the number deleted is
\[
          O_D(H^4m^5p/d^2)=o(p/H)
\]
under \(2\lambda>5\delta+5\xi\). Every block of \(H+1\) consecutive physical rows of the remaining occupied set contains at most four rows, because five such rows would form one of the deleted original quintuples. Counting blocks gives \(O(p/H+1)\) and hence the asserted power saving.

The strict inequalities (20) are feasible: \(21\delta+20\xi<1\) is precisely the inequality obtained from the lower bound \(\tfrac52(\delta+\xi)\) and upper \((1-\delta)/8\), and it also implies \(2\delta+7\cdot\tfrac52(\delta+\xi)<1\). For a local interval, the same global deletion cost is \(o(N/H)\) when (21) holds, and the surviving spacing bound is \(O(N/H+1)\). This proves the local result. In particular, for a fixed menu every physical interval of length at least \(p^\theta\) for a fixed \(\theta>3/4\) has some fixed positive power saving, by choosing \(\delta\) sufficiently small and \(\lambda\) sufficiently close to its permitted upper endpoint.

The gain arises because the direct substitution makes the five graph coordinates independently pseudodivisible: the remainder has only two unrestricted variables \(X,W\), or one \(X\) if \(s_1=1\). Thus each derivative costs order \(d^2\) rather than order \(d^{r-1}\) coefficient dimension; no bounded-degree global quantifier elimination is needed for this strengthened theorem. The estimate remains an upper bound on occupancies of prescribed graphs over one prime, not a lower-bound theorem for the existence of actual square witnesses or a solution of fixed-shift squarefree infinitude.


### 6.5 Stronger concentration bound for horizontal Fermat-digit tests

When the polynomials are independent of the ordinary residue coordinate, the same direct reduction leaves no free \(X\)-coordinate. Let \(F_i(T,V)\ne0\) be any polynomials of total degree at most \(D\) (pure \(T\)-polynomials are allowed). For \(m\le p^\xi\), \(0\le\xi<1/12\), and
\[
               0<\delta<\frac{1-12\xi}{14},
 \tag{29}
\]
the number of physical rows with at least one \(F_i(n,V_n)=0\) is \(O_{D,\xi,\delta}(p^{1-\delta})\). This extends the [fixed digit-menu result](factorial-aggregate-frobenius-defect-digit-bounds.md) to moving bounded-degree polynomial graphs in the index and digit; the exponent for the earlier constant-digit tests is not improved. In particular fixed or uniformly subpower menus give \(O(p^{13/14+\epsilon})\) for every fixed \(\epsilon>0\). The corresponding local bound \(O_{D,\xi,\delta,\lambda,\epsilon}(N/p^\delta+1)\) holds on every physical interval of length \(N\) with
\[
  N\ge p^{1+4\delta+4\xi-2\lambda+\epsilon},\qquad
             2(\delta+\xi)<\lambda<(1-2\delta)/6 .
 \tag{30}
\]
Pure \(T\)-labels account for at most \(Dm\) physical rows globally and may be removed initially. Under these parameters this count is absorbed by the bounds both globally and locally.

For the remaining labels, which have positive \(V\)-degree, fix four contacts at \(0=s_0<s_1<s_2<s_3\le H\). Introduce actual \(U_i=V_{j+s_i-1}\) and \(W=q_p(j)\) as above. The four tests now have shape \(L_i(T,U_i)=F_i(T+s_i-1,U_i)\), with no \(X\) dependency. If at an actual start one of these specialized univariate polynomials is identically zero, any one of its nonzero coefficient polynomials in \(T\) must vanish there, so altogether there are \(O_D(1)\) exceptional starts per offset and label tuple. At all other actual contact starts the degree profiles \((b_0,\ldots,b_3)\), \(1\le b_i\le D\), are realized by truncated tests with a nonzero indicated leading coefficient. Thus we use at most \(D^4\) profiles exactly as above, and divide by each profile's four univariate tests independently.

Take \(r=3\) aggregate variables if \(s_1\ge2\), while if \(s_1=1\) take \(r=2\), substituting \(W=U_1-U_0\) as before. With the same choices \(A=\lceil K_DH^2d^3\rceil\), \(C=Hd\), \(J=\lfloor\kappa_DHd^3\rfloor\), substitute (26) and descend by the linear fixed pseudodivision loops (27). Every remainder has degree \(O_D(A)\) in \(T\) and constant-bounded separate degrees in all \(U_i\); it has degree at most \(d\) in \(W\) only if \(r=3\). No \(X\)-variable is present. The corresponding coefficient counts are \(O_D(A d)\) and \(O_D(A)\), respectively, i.e. \(O_D(A d^{r-2})\) in both cases. The unknown count and total constraint comparison are exactly (25) and the following argument, now with \(r=2,3\), so \(\Phi\ne0\) exists.

The injection threshold is at worst \(O_D(H^2d^6+Hd^6)<p\), by \(2\delta+6\lambda<1\). Multiplicity at each nonexceptional actual four-contact start and evaluation degree at most \(3pHd\) are unchanged, giving \(O_D(p/d^2+1)\) starts per offset and label tuple. The total deletion bound is now \(O_D(H^3 m^4 p/d^2)=o(p/H)\) if \(2\lambda>4\delta+4\xi\); at most three occupied rows remain in each block of \(H+1\). Feasibility of these two strict exponent inequalities is precisely \(14\delta+12\xi<1\). The local condition (30) similarly makes the same global deletion count \(o(N/H)\). In particular fixed horizontal menus have a positive power saving on physical intervals of length at least \(p^\theta\) for any fixed \(\theta>2/3\). These are direct bounds on the actual factorial Fermat digit, with no assumption that its ordinary residue is constant. For a specific square contact the known ordinary-residue fibre bound is still stronger.
## 7. Anisotropic growing degrees

The fixed-degree hypothesis can be relaxed with explicit degree costs. In this statement \(m\le p^\xi\) as before. For each arbitrary nonzero tested polynomial \(F_i(T,X,V)=\sum_j f_{i,j}(T,X)V^j\), assume
\[
                 \deg_V F_i\le B\le p^{\kappa_V},
           \qquad \deg_{T,X} f_{i,j}\le D\le p^{\kappa_T},
 \tag{31}
\]
where the latter is total degree in \(T,X\), \(B,D\ge1\) are positive integers, and \(\kappa_V,\kappa_T\ge0\) are fixed. Constant multiplicative factors in these degree bounds are harmless under the strict inequalities below.

**Growing joint menu.** Put \(\rho=\kappa_T+5\kappa_V\). For all fixed positive \(\delta\) with
\[
                        21\delta+20\xi+4\rho<1,
 \tag{32}
\]
the occupied count of these actual joint tests is \(O(p^{1-\delta})\), with constant depending only on the fixed exponent parameters. More precisely choose
\[
 \frac{5\delta+5\xi+\rho}{2}<\lambda<
              \min\{(1-2\delta)/7,(1-\delta)/8\}.
\]
These choices exist under (32). The same local bound \(O(N/p^\delta+1)\) holds when
\[
                      N\ge p^{1+5\delta+5\xi+\rho-2\lambda+\epsilon}.
 \tag{33}
\]
For equal degree bounds \(B,D\le p^\kappa\), (32) becomes \(21\delta+20\xi+24\kappa<1\). For a fixed \(V\)-degree bound \(B=O(1)\), including rational graphs, it becomes \(21\delta+20\xi+4\kappa_T<1\). In particular subpower degrees preserve the fixed-degree exponent (choose small positive degree exponents inside the strict margin).

We first make the ordinary vertical bound of section 5 explicit in degree. For \(m\) nonzero ordinary tests \(G_i(T,X)\) of degree at most \(D\), and a physical interval of length \(N\) with \(N/(D^4m^2)\to\infty\), that bound is
\[
                O(D^{4/3}m^{2/3}N^{2/3}+Dm).
 \tag{34}
\]
Indeed after removing \(X\)-powers, pure \(T\)-tests cost at most \(Dm\). For a pair of positive-\(X\)-degree tests at offset \(s>4D\), the private-pole argument of section 5 gives a nonzero resultant. Its degree in \(T\) is \(O(D^2(s+1))\), since there are at most \(2D\) Sylvester rows and coefficient \(T\)-degrees at most \(D(s+1)\). Summing \(4D<s\le H_0\) over pair labels gives \(O(D^2 H_0^2m^2)\) marked starts. After deleting them each block of \(H_0+1\) consecutive rows has at most \(4D+1\) remaining occupied rows. Thus the local count is \(O(DN/H_0+D+D^2H_0^2m^2+Dm)\). Choosing \(H_0\) of order \((N/(Dm^2))^{1/3}\), which exceeds \(4D\) for large parameters by the size hypothesis, proves (34). All constants here are absolute.

Apply (34) to the actual ordinary zero sets of the original leading \(V\)-coefficient of each test, together with the pure \(V\)-degree-zero tests. This removes every possible leading coefficient specialization failure; in particular no nonverticality or gcd-one assumption is needed. In the local range (33), this excluded contribution is \(o(N/p^\delta)\): indeed
\[
 1+5\delta+5\xi+\rho-2\lambda
  >\tfrac34+\tfrac{21}4\delta+5\xi+\rho
  >4\kappa_T+2\xi+3\delta ,
\]
where the last inequality follows from \(\rho\ge\kappa_T\) and \(\kappa_T<1/4\) implied by (32). Thus \(N\) exceeds \(D^4m^2p^{3\delta}\) by a fixed positive power under the stated hypotheses, and also \(Dm=o(N/p^\delta)\). The same absorption holds for the global range \(N=p\) directly from (32).

Now every retained actual graph contact is at a positive \(V\)-degree test with nonzero specialized original leading coefficient. Apply the five-contact direct reduction of section 6 with precisely these original degrees, that is, a single profile per label tuple. Set \(H=\lfloor p^\delta\rfloor,d=\lfloor p^\lambda\rfloor\), take the universal choices \(A=\lceil100H^2d^3\rceil,C=Hd\), and now take
\[
                         J=\left\lfloor \frac{c_0 H d^3}{D B^5}\right\rfloor
\]
for a sufficiently small absolute \(c_0>0\). The exponent inequalities imply \(D=o(Hd^2)\), because \(2\lambda>\rho\ge\kappa_T\), and \(J\to\infty\), because \(\delta+3\lambda-\rho>0\). Upon direct substitution and the five fixed pseudodivision loops, the \(T\)-degree of a remainder is at most \(A+C+2HJ+Hd+5dD(H+1)=O(A)\). Each loop adds \(X\)-degree at most \(dD\), giving \(O(Dd)\) altogether. The number of possible \(U_i\)-monomials is at most \(B^5\), and \(W\)-degree at most \(d\) if \(s_1\ge2\), with \(W=U_1-U_0\) instead when \(s_1=1\). Hence the per-derivative constraint count is
\[
                         O(D B^5 A d^{r-2}),\qquad r=3,4.
\]
There is now no multiplication by a number of degree profiles. The total constraint count is \(O(c_0 A H d^{r+1})\), strictly below the previous number of unknowns for small enough absolute \(c_0\). The differential injection and evaluation degree checks are exactly the same, since \(A,C\) have not changed and \(J\) has only decreased. In particular \(J<p\). At every retained contact start the original leading coefficients are units, so all the first \(J\) derivatives vanish. Each offset-and-label tuple has \(O(D B^5 p/d^2)\) retained starts by the multiplicity bound.

There are \(O(H^4m^5)\) tuples, giving a total deletion bound \(O(H^4m^5 D B^5 p/d^2)\). This is \(o(p/H)\) since \(2\lambda>5\delta+5\xi+\rho\), and it is \(o(N/H)\) under (33). The same spacing argument completes the proof after re-inserting the excluded ordinary tests counted in (34).

**Growing horizontal menu.** For polynomials \(F_i(T,V)\) independent of \(X\), retain the coefficient degree bounds \(D\le p^{\kappa_T},B\le p^{\kappa_V}\), put \(\rho_h=4\kappa_V\), and suppose
\[
                  14\delta+12\xi+3\rho_h<1,\qquad
                       3\kappa_T-\delta<1.
 \tag{35}
\]
Then the occupied count is again \(O(p^{1-\delta})\); the local \(O(N/p^\delta+1)\) bound holds for
\[
 N\ge p^{1+4\delta+4\xi+\rho_h-2\lambda+\epsilon},\quad
 \max\left\{\frac{4\delta+4\xi+\rho_h}{2},
                 \frac{\kappa_T-\delta}{2}\right\}
                   <\lambda<(1-2\delta)/6.
 \tag{36}
\]
These choices exist by (35). In particular for equal growth exponents \(\kappa_T=\kappa_V=\kappa\), the principal bound is \(14\delta+12\xi+12\kappa<1\) (which also implies the second condition). For bounded \(V\)-degree, it suffices that \(14\delta+12\xi<1\), together with the independent \(T\)-degree restriction in (35). For instance \(D\le p^{1/3}\) with bounded \(V\)-degree still allows the same fixed-menu exponent \(13/14+\epsilon\). This is a growing polynomial-graph result, not an assertion of a new fixed ordinary-residue bound.

To prove this, discard all pure \(T\)-tests and the roots of the leading \(V\)-coefficients of the other tests, at cost \(O(Dm)\) rows. This is absorbed by the local/global target counts: the lower size exponent in (36) exceeds \(2/3+14\delta/3+4\xi+\rho_h>\kappa_T+\xi+\delta\), by the second inequality of (35). Apply the four-contact direct substitution with the original degrees and use no \(X\)-coordinate. Again \(D=o(Hd^2)\) follows from \(\lambda>(\kappa_T-\delta)/2\). Keep \(A=\lceil100H^2d^3\rceil,C=Hd\), and choose \(J=\lfloor c_0 H d^3/B^4\rfloor\), which tends to infinity. The four independent pseudodivisors leave at most \(B^4\) monomials in the \(U_i\)'s and degree at most \(d\) in \(W\) only for \(r=3\); degree in \(T\) remains \(O(A)\). Thus the per-derivative constraint count is \(O(B^4 A d^{r-2})\) with no extra \(D\)-factor. The total constraint, injection, and multiplicity arguments are unchanged, giving \(O(B^4p/d^2)\) starts per retained tuple. Summing \(H^3m^4\) tuples and deleting gives the stated global and local estimates by (36).

All these growing-degree conclusions follow from the same direct algebraic reduction with explicit dimension bookkeeping. They are concentration bounds for actual wild digit graphs at one prime, not a cross-prime squarefreeness theorem.

The explicit degree costs, including the vertical exceptional-row absorption, were independently audited. No fixed-shift closure is claimed.
