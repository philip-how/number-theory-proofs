# Uniform Stepanov bound for the inverse cyclotomic-symbol finite-log polynomial

31 December 2026. AI-assisted partial result. This establishes the degree gap left open in the prior inverse-convolution finite-log checkpoint. It gives a new unconditional **finite-field root theorem** for arbitrary sparse error coefficients, and therefore a near-total actual full-pole requirement at sparsely contaminated cyclotomic-symbol blocks under hypothetical eventual squarefreeness. It does not exclude an unrestricted mixed or singleton error bank or solve either fixed-shift squarefree question.

## 1. Standalone finite-field theorem

Let \(p\ge5\) be prime, let \(\lambda\in\mathbb F_p^\times\), \(u\in\mathbb F_p\), and let \(E_t\in\mathbb F_p\) (\(t\in\mathbb F_p\)) satisfy \(\sum_t E_t=0\). Define
\[
 L_p(X)=\sum_{j=1}^{p-1}\frac{X^j}{j},\qquad
 f(X)=u+\lambda X+\sum_{t\ne0} t E_t L_p(X/t).
\]
Put \(d=1+\#\{t\ne0:E_t\ne0\}\). With an absolute numerical constant (1000 suffices for the choices below),
\[
 \boxed{\#\{x\in\mathbb F_p:f(x)=0\}\le1000\,d^{1/3}p^{2/3}.}       \tag{1}
\]
If all \(E_t=0\), the sharper count is exactly one, since \(f=u+\lambda X\). The support may vary with \(p\), and the coefficients \(u,\lambda,E_t\) are unrestricted subject to the displayed hypotheses; in particular the result is uniform for moving error patterns. This is nontrivial asymptotically when \(d=o(p)\). The proof below supplies the requisite mixed-monomial nondegeneracy directly using a logarithmic residue and a bivariate resultant, rather than assuming an extension of the classical single finite-log estimate.

For context only, D. R. Heath-Brown, *Heilbronn's Exponential Sum and Transcendence Theory*, [primary manuscript](https://ora.ox.ac.uk/objects/uuid%3A588049e1-2c7e-459c-a637-1e2c46dd0c94/files/m9bce7db900880b619ff55a6883c372a1), Lemmas 2–3, describes the classical derivative method and sharp low-degree nondegeneracy for one truncated logarithm. We do not invoke its nondegeneracy lemma for our more general polynomial.

Assume \(E\ne0\). Because its sum is zero, at least one nonzero \(t\) has \(E_t\ne0\). Write \(\mathcal T=\{t\ne0:E_t\ne0\}\). Differentiating the finite logarithms gives the **exact polynomial identity**
\[
 Q(X)f'(X)=\lambda Q(X)+(X^p-X)P(X),\qquad
 Q(X)=X\prod_{t\in\mathcal T}(X-t),\quad
 P(X)=\sum_{t\in\mathcal T}tE_t\prod_{\substack{v\in\mathcal T\\v\ne t}}(X-v).
                                                                    \tag{2}
\]
Here \(\deg Q=d,\ \deg P\le d-2\). Indeed (the derivative is evaluated at \(X/t\), before the chain rule) \(L_p'(X/t)=t(X^{p-1}-1)/(X-t)\) in \(\mathbb F_p(X)\). No formal logarithmic series beyond the polynomial is needed.

## 2. Local degree-gap lemma via a logarithmic residue

Suppose \(d<p\). Choose a rational point \(x_0\in\mathbb F_p\setminus(\{0\}\cup\mathcal T)\); one exists since the excluded set has cardinality \(d\). Let
\[
 P_0(X)=\lambda Q(X)+(x_0-X)P(X),\qquad r(X)=P_0(X)/Q(X).
\]
Then \(\deg P_0\le d\), \(Q(x_0)\ne0\), and by (2)
\[
 Qf'-P_0=(X^p-x_0)P=(X-x_0)^pP.                                 \tag{3}
\]
At each \(t\in\mathcal T\), the rational differential \(r(X)dX\) has a simple pole with nonzero residue
\[
 \operatorname{Res}_{X=t}(r(X)dX)=E_t(x_0-t)\ne0.
\]
Indeed \(P/Q=\sum_{v\in\mathcal T}v E_v/[X(X-v)]\); the term at \(v=t\) has residue \(E_t\), and \(x_0-t\ne0\).

**Local lemma.** If \(F(X,Y)\in\mathbb F_p[X,Y]\) is nonzero with bidegrees \(a,b\), \(b<p\), and
\[
                 2ab+db+a+b < p-1,                              \tag{4}
\]
then \(F(X,f(X))\) is not identically zero and
\[
                    v_{X-x_0}F(X,f(X))\le2ab+db+a+b <p.          \tag{5}
\]

First consider an irreducible factor \(F_i(X,Y)\) of \(F\) that depends on \(Y\), of bidegrees \(a_i,b_i\), \(1\le b_i<p\). It is primitive as a polynomial over \(\mathbb F_p[X]\), so remains irreducible over \(\mathbb F_p(X)\), and is separable there: its \(Y\)-derivative is nonzero since its positive degree is less than \(p\). Put
\[
             G_i=Q\,\partial_X F_i +P_0\,\partial_Y F_i.
\]
Then \(F_i,G_i\) are relatively prime over \(\mathbb F_p(X)[Y]\). Otherwise \(F_i\mid G_i\) there (including the case \(G_i=0\)). In the finite separable function field \(\mathcal K=\mathbb F_p(X,y)\) with \(F_i(X,y)=0\), differentiating the defining relation gives \(dy=-(F_{i,X}/F_{i,Y})\,dX\). The asserted divisibility would imply \(dy=r(X)dX\). But at a place above any of the simple logarithmic poles \(t\), its ramification index satisfies \(1\le e\le b_i<p\). Pullback of the rational differential has residue \(eE_t(x_0-t)\ne0\) there. Indeed in a local parameter \(\pi\), \(X-t=\pi^e v\) with \(v\) a unit, and \(dX/(X-t)=e\,d\pi/\pi+dv/v\); the latter term and pullbacks of terms regular at \(t\) have zero residue. An exact differential \(dy\) has zero residue at every place, as is immediate termwise in a Laurent series in the local parameter over the finite residue field (the equal-characteristic complete field has residue-field coefficients). This contradiction proves coprimality. This argument is precisely why a nonzero logarithmic residue, not just a generic purely inseparable degree test, suffices for our mixed-polynomial nondegeneracy.

The Sylvester resultant \(\mathcal R_i(X)=\operatorname{Res}_Y(F_i,G_i)\) is thus nonzero. Its degree in \(X\) satisfies
\[
 \deg_X\mathcal R_i\le b_i(a_i+d)+b_i a_i=2a_ib_i+db_i,             \tag{6}
\]
since \(\deg_Y G_i\le b_i,\ \deg_X G_i\le a_i+d\). The degree bound follows termwise from the determinant, and the resultant belongs to the \(\mathbb F_p[X,Y]\)-ideal generated by \(F_i,G_i\) using the Sylvester adjugate. If \(G_i\) has degree zero in \(Y\) the same bound and identity hold; it cannot vanish identically by the coprimality proof.

Write \(\nu=v_{X-x_0}F_i(X,f(X))\), allowing \(\nu=\infty\) for an identically zero specialization. By (3),
\[
 G_i(X,f(X))=Q(X)\frac{d}{dX}F_i(X,f(X))
             +(P_0-Qf')F_{i,Y}(X,f(X)).
\]
The second term has valuation at least \(p\), so the resultant identity implies
\[
 v_{X-x_0}\mathcal R_i\ge\min(\nu-1,p-1)
\]
when \(\nu\ge1\), including \(\nu=\infty\). As \(\deg\mathcal R_i<p-1\) by (4),(6), this first excludes \(\nu\ge p\) and then gives \(\nu\le 2a_i b_i+db_i+1\). For \(\nu=0\) this upper bound is automatic. A factor depending only on \(X\) has local multiplicity at most its \(X\)-degree and is never identically zero.

Factor \(F\) over \(\mathbb F_p[X,Y]\), retaining all factor multiplicities \(m_i\). Bidegrees add, so \(\sum_i m_i a_i=a,\ \sum_i m_i b_i=b\), and \(\sum_i m_i a_i b_i\le ab\). The number of \(Y\)-dependent factors counted with multiplicity is at most \(b\). Summing their bound and the \(X\)-only degree contributions (at most \(a\)) proves (5), including finiteness. No irreducibility or smoothness assumption on \(F\) itself is required.

## 3. Mixed monomial nondegeneracy and the auxiliary polynomial

If \(\Phi(X,Y,Z)\ne0\) has degrees at most \(a,b,c\) in the three variables and (4) holds, then
\[
                         \Phi(X,f(X),X^p)\ne0.                   \tag{7}
\]
Expand in \(Z-x_0\) and let \(F_j(X,Y)\ne0\) be the first nonzero coefficient. Under substitution the \(j\)-term has valuation \(pj+v_{X-x_0}F_j(X,f(X))<p(j+1)\) by the local lemma, while every later term has valuation at least \(p(j+1)\). Hence it cannot cancel. This resolves the mixed-monomial independence obstacle for the full sparse-error polynomial, with explicit degrees. No appeal to degree \([\,\mathbb F_p(X):\mathbb F_p(X^p)\,]=p\) alone is made.

For positive integer sizes \(A,B,C_0,D\), seek an auxiliary polynomial \(\Phi\) with degrees \(<A,<B,<C_0\) in \(X,Y,Z\). Define
\[
 \mathcal D=Q(X)\partial_X +[\lambda Q(X)+(Z-X)P(X)]\partial_Y
\]
(the derivative of \(Z\) is zero). By (2),
\[
 (\mathcal D^h\Phi)(X,f(X),X^p)
     =(Q(X)\tfrac{d}{dX})^h\Psi(X),\quad
 \Psi(X)=\Phi(X,f(X),X^p).                                        \tag{8}
\]
Impose the polynomial identities
\[
                  (\mathcal D^h\Phi)(X,0,X)=0,\qquad 0\le h<D.     \tag{9}
\]
They are homogeneous linear constraints on the \(AB C_0\) coefficients. The total degree in \(X,Z\) initially is at most \(A+C_0-2\). It rises by at most \(d\) at each application of \(\mathcal D\): the \(\partial_X\)-term raises it by at most \(d-1\), and the \(\partial_Y\)-term multiplies by total degree at most \(d\) in \(X,Z\). Setting \(Y=0,Z=X\) cannot increase this bound. Thus the number of constraints in (9) is at most
\[
           D(A+C_0-1)+dD(D-1)/2.                                 \tag{10}
\]
Whenever this is less than \(AB C_0\), linear algebra gives nonzero \(\Phi\). If (4) holds for \(a=A-1,b=B-1\), then \(\Psi\) is indeed nonzero by (7). Its degree satisfies
\[
                      \deg\Psi\le A+p(B+C_0).                    \tag{11}
\]

At a rational root \(x\) of \(f\) with \(Q(x)\ne0\), \(f(x)=0\) and \(x^p=x\). Equations (8),(9) give \((Q\,d/dX)^h\Psi(x)=0\) for \(0\le h<D\). For \(D\le p\), induction on \(h\) implies that all ordinary derivatives through order \(D-1\) vanish at \(x\): the leading term is \(Q(x)^h\Psi^{(h)}(x)\), and lower derivatives vanish. Since \(h!\ne0\bmod p\) for \(h<D\le p\), the multiplicity of the root in \(\Psi\) is at least \(D\). There are at most \(d\) exceptional roots where \(Q=0\). Counting multiplicities using (11) gives
\[
                  \#\{x:f(x)=0\}\le d+(A+p(B+C_0))/D.            \tag{12}
\]

## 4. Explicit uniform parameter choice

If \(d>p/4096\), (1) is immediate from \(\#\{x:f(x)=0\}\le p\le16d^{1/3}p^{2/3}\). Otherwise put
\[
 U=(p/d)^{1/3}\ge16,\quad
 B=C_0=\lfloor U\rfloor,\quad
 A=\lfloor p/(16B)\rfloor,\quad D=\lfloor B^2/64\rfloor .
\]
Then \(16\le B\le U\), \(B\ge U/2\), \(D\ge B^2/128\) and \(D<p\). In the present \(E\ne0\) case \(d\ge2\), so \(p\ge8192\). We have \(B^3\le p/d\) and \(dB/p\le(d/p)^{2/3}\le1/256\). Also \(p/(16B)\ge1\) (indeed much larger), so \(A\ge p/(32B)\) and \(A\le p/(16B)\). The nondegeneracy condition follows from
\[
 2AB+dB+A+B
 \le p/8+p/256+p/(16B)+B <p-1,
\]
using \(B\ge16,\ B\le p^{1/3}\) and \(p\ge8192\). This bound is stronger than needed for bidegrees \(A-1,B-1\).

The unknown count is \(AB^2\ge pB/32\). The constraint count in (10) is at most
\[
 D(A+B)+dD^2/2
 \le pB/1024+B^3/64+dB^4/8192
 \le pB/1024+pB/1024+pB/8192
 < pB/32.
\]
For the middle bound \(B^3/64\le p/64\le pB/1024\) as \(B\ge16\), and \(dB^4\le pB\). Thus (12) applies. With \(D\ge B^2/128\), \(B\ge U/2\), and \(d\le p\),
\[
 d+(A+2pB)/D
 \le d+ 8p/B^3+256p/B
 \le 1000\,d^{1/3}p^{2/3}.
\]
The zero-error case is separately affine. This proves the uniform root theorem with no asymptotic nondegeneracy assumption.

## 5. Consequence for actual cyclotomic-symbol sparse errors

Use a complete auxiliary block over \(\mathbb F_\ell\), ordinary \(\ell\ge5\), with fixed nonzero normalized right target \(\lambda\), as in the companion rational-function theorem (e.g. \(H\) divisible by \(\operatorname{ord}_\ell(2)\)). Group the actual full inverse label coefficients by poles \(a\), denoting their sums \(D_a\) and assigning zero to absent poles. Let \(E_j\) be the actual sum of all normalized mixed and higher-primary source contributions at \(j\), including every actual support pattern. Then
\[
 \lambda-E_j=\sum_{a\ne j} D_a/(j-a)
             =\sum_a D_a(j-a)^{\ell-2}\quad(j\in\mathbb F_\ell),
 \qquad \sum_j E_j=0 .                                           \tag{13}
\]
No independence, generic source model or unverified divisibility is used.

For completeness the exact inversion is as follows. The interpolating error polynomial is \(-\sum_tE_t(X-t)^{\ell-1}\). Comparing coefficients in (13) gives, for every \(F\in\mathbb F_\ell[X]\) of degree at most \(\ell-1\),
\[
 \sum_a D_a F'(a)=\sum_t E_t F(t)+\lambda[X^{\ell-1}]F .
\]
For \(F=X^{j+1}\), \(0\le j\le\ell-2\), the ratio of the binomial coefficients from the two powers is \((\ell-1)/(j+1)\), and the alternating sign gives \(+1/(j+1)\) in the moment identity; at \(j=\ell-2\) the constant target provides the displayed final term. Constants use \(\sum E_t=0\). For \(a\ne0\), use \(F(X)=aL_\ell(X/a)\), with derivative evaluations \(\delta_0-\delta_a\) and leading coefficient \(-a\), where \(\delta_a\) is the indicator at \(a\). Using \(L_\ell(x)=-xL_\ell(1/x)\) for nonzero \(x\), we obtain the exact formula
\[
                     D_a=D_0+\lambda a+\sum_{t\ne0} t E_t L_\ell(a/t)
                     \quad(a\in\mathbb F_\ell).                 \tag{14}
\]
At \(a=0\) it holds directly. This reproduces \(D_a=D_0+\lambda a\) when the error vanishes.

Apply (1) to (14). If the actual sparse-source error has at most \(T\) nonzero positions, the number \(k\) of nonzero grouped full-pole coefficients satisfies
\[
                  k\ge \ell-1000(T+1)^{1/3}\ell^{2/3}.           \tag{15}
\]
If \(T=0\), the exact stronger \(k=\ell-1\) holds. If \(T=o(\ell)\), (15) gives **near-total \((1-o(1))\ell\) distinct full poles**. Every such pole has at least one actual distinct full inverse prime, with the exact ordinary-auxiliary saturation and true valuation-one profile of the companion theorem. This improves the elementary \(2k+T\ge\ell\) bound from the rational matching argument for all sparsely contaminated actual blocks, regardless of the error coefficients or positions. It also applies to moving sparse supports and is not only a two-singleton computation.

The unrestricted all-good hypothesis does not ensure \(T=o(\ell)\). A large mixed-period bank or many higher-primary singletons may contaminate a positive fraction of the positions. Thus the new degree gap eliminates sparse-deficit source profiles but not a general hypothetical native bank; it is not a proof of eventual-squarefree exclusion or fixed-shift squarefree infinitude.
