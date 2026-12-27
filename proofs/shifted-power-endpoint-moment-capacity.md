# Exact arithmetic capacity of short endpoint predictors at ordinary shifted-power prime-power contacts

AI-assisted unconditional partial result, 27 December 2026. At a genuine ordinary contact \(p^e\mid 2^n+c\), we compute the exact possible match locus of a short remainder predictor and a sharp weighted coefficient budget for its endpoint congruence. For depth two the optimum is explicit in the ordinary high-prime regime. At higher depths it is a finite signed moment extrapolation problem with discrete and continuous sharp bounds. The conclusion concerns congruence and prediction capacity at actual contacts, not their existence, and does not exclude unrestricted singleton square owners.

## 1. Actual endpoint and exact match locus

Fix \(c>0\), an odd prime \(p\nmid c\) ordinary to base 2, \(d=\operatorname{ord}_p2\), \(U=2^d=1+p\beta\) with \(p\nmid\beta\), and an actual contact
\[
                    p^e\mid 2^n+c,\qquad n=kd+r,\quad
                        k\ge1,\quad 0\le r<d,\quad e\ge2 .
\]
Modulo the genuine square or higher-power denominator,
\[
                         2^r\equiv -cU^{-k}\pmod {p^e}.       \tag{1}
\]
Write \(R_i=2^i R_0\bmod p^e\), canonical nonzero remainders with initial numerator coprime to \(p\). In particular the actual quotient \((2^n+c)/p^e\) has the canonical reciprocal prefix with \(R_0=1\), discarding the bounded final correction as in the earlier proofs. Consider rational coefficients in the localized integer ring \(\mathbb Z_{(p)}=\{a/b\in\mathbb Q:p\nmid b\}\), and an actual affine prediction at some indices \(i\),
\[
 R_{i+r}=C+\sum_{j=0}^L\sum_{h=0}^H a_{h,j}R_{i+jd+h},
                   \qquad C,a_{h,j}\in\mathbb Z_{(p)}.        \tag{2}
\]
Only indices for which all needed remainder positions are valid are considered. Let
\[
 P(T)=\sum_{j,h}a_{h,j}T^{h+jd},\quad
 w_j=\sum_h2^ha_{h,j},\quad
 B=2^r-P(2),\quad \nu=\min(e,v_p(B)).
\]
With the convention \(v_p(0)=+\infty\), (2) implies the exact congruence
\[
                                  B R_i\equiv C\pmod {p^e}.   \tag{3}
\]
The possible match positions are thus arithmetically constrained:

- If \(\nu=e\), (3) requires \(C\equiv0\bmod p^e\), with no restriction on \(i\) from this congruence alone.
- If \(\nu<e\), (3) can hold only if \(v_p(C)=\nu\), and after dividing by \(p^\nu\) uniquely specifies a unit remainder \(R_i\bmod p^{e-\nu}\). Ordinariness and LTE give \(\operatorname{ord}_{p^s}2=d p^{s-1}\). Thus the indices satisfying (3) are either empty or exactly one residue class modulo \(d p^{e-\nu-1}\). In particular any interval of \(W\) consecutive positions contains at most \(\lceil W/(d p^{e-\nu-1})\rceil\) actual equality matches in (2).

These are exact congruence match loci; satisfying (3) need not imply the real integer/rational equality (2). In particular if two actual equality matches have different tame phases modulo \(d\), then subtracting (3) and using that their remainders are distinct modulo \(p\) forces \(\nu=e\), and hence \(P(2)\equiv2^r\) and \(C\equiv0\bmod p^e\). More generally two matching positions \(i,i'\) with \(i'\ne i\) and \(d\mid(i'-i)\) force
\[
          \nu+\min(e,1+v_p((i'-i)/d))\ge e,                 \tag{4}
\]
by LTE on \(2^{i'-i}-1\) (interchange the indices if needed). The corresponding assertion with tame phases distinct uses remainder-difference valuation zero.

Thus a predictor that matches many phases must pay the congruence cost of the actual endpoint in (1). The next sections quantify that cost. We do not assume that an arbitrary contact admits a short predictor.

## 2. No-wrap moment constraints and their integer norm

First take integer aggregate weights \(w_0,\ldots,w_L\). The same statements for rational coefficients in (2) apply after multiplying by a common positive denominator \(\Delta\) that is a unit modulo \(p\), replacing \(w_j\) by \(\Delta w_j\) and \(c\) by \(\Delta c\); the cleared constant is also an integer if its denominator is included. For \(1\le \ell\le e\) the congruence
\[
                    \sum_{j=0}^L w_j U^j\equiv -c U^{-k}
                                                        \pmod {p^\ell}   \tag{5}
\]
is equivalent to \(v_p(B)\ge\ell\) using (1) and the definition of \(P(2)\). Put
\[
 M_t=\sum_{j=0}^L w_j\binom jt+c\binom{-k}t,\qquad
        N=\sum_{j=0}^L|w_j|,\qquad s=\ell-1 .
\]
The ordinary binomial expansions, including the negative integer exponent expanded modulo \(p^\ell\), give
\[
        0\equiv\sum_{t=0}^{s}(p\beta)^t M_t\pmod {p^\ell}.
                                                               \tag{6}
\]
If the integer moments satisfy \(|M_t|<p\) for every \(0\le t\le s\), then (6) forces
\[
                              M_t=0\qquad(0\le t\le s).       \tag{7}
\]
Indeed reduce modulo \(p\) to get \(p\mid M_0\), so it is zero; divide the congruence by \(p\beta\) (a unit times \(p\)) and repeat. A sufficient condition in terms of the weight budget alone is
\[
             N\binom Lt+c\binom{k+t-1}t<p
                               \qquad(0\le t\le s),          \tag{8}
\]
where \(\binom Lt=0\) for \(t>L\). This bounds the moments because \(|\binom{-k}t|=\binom{k+t-1}t\). Without the no-wrap condition one cannot conclude (7): the moments can have cancelling \(p\)-adic carries in (6).

The moment equations (7) are equivalently
\[
        \sum_{j=0}^L w_j f(j)=-c f(-k)
              \qquad\text{for every polynomial \(f\) of degree \(\le s\)}.
                                                               \tag{9}
\]
The binomial polynomials of degrees \(0,\ldots,s\) form a basis. If \(L<s\), (9) is impossible by the polynomial \(\prod_{j=0}^L(T-j)\), which vanishes on every support point but not at \(-k\). In what follows assume \(L\ge s\) and \(L\ge1\). Write \(N_{\mathbb R}(s,k,L,c)\) and \(N_{\mathbb Z}(s,k,L,c)\) for the minimum weight norm in (9), over real and integer weights, respectively. Both minima exist; an integer solution follows from Newton's binomial formula on the nodes \(0,\ldots,s\):
\[
      f(-k)=\sum_{t=0}^s \binom{-k}t
                         \sum_{j=0}^t(-1)^{t-j}\binom tj f(j).
\]
This identity follows by checking the binomial basis, or the usual finite-difference interpolation. It also shows a useful finite integer upper bound on the minimum. For \(s=0\) both minima are \(c\).

## 3. Sharp real norm and uniformly bounded integer gap

For \(s\ge1\) the exact real optimum is the finite discrete node minimum
\[
 N_{\mathbb R}(s,k,L,c)
   = c\min_{0\le j_0<\cdots<j_s\le L}
                    \sum_{\nu=0}^s
                       \left|\prod_{\mu\ne\nu}
                                  \frac{-k-j_\mu}{j_\nu-j_\mu}\right| .
                                                               \tag{10}
\]
Indeed choose a minimum-norm solution of (9) with least possible support. If it has more than \(s+1\) points, take a nonzero kernel vector of the \(s+1\) moment equations supported there. Moving either direction by a small real multiple keeps all signs fixed, so norm varies linearly; minimality forces slope zero. Move in a direction to the first coefficient-zero boundary without changing other signs. This gives another minimum with smaller support, contradiction. If there are fewer than \(s+1\) support points, the polynomial vanishing on them has degree \(\le s\) and does not vanish at \(-k\), again impossible. Thus there are exactly \(s+1\) points and the unique solution on them is the displayed Lagrange interpolation vector with sign reversed and multiplied by \(c\). Minima exist by closedness and bounded norm sublevel compactness in finite dimension. This proves (10) without a duality assumption.

A simple sharp continuous lower bound, also uniform on the discrete grid, is
\[
             N_{\mathbb R}(s,k,L,c)\ge
                      c\, T_s(1+2k/L),                      \tag{11}
\]
where \(T_s\) is the Chebyshev polynomial with \(T_s(\cos\theta)=\cos(s\theta)\). Use (9) with \(f(x)=T_s(1-2x/L)\), of absolute value at most 1 on \([0,L]\). Its value at \(-k\) is positive (e.g. \(T_s(x)=\cosh(s\,\operatorname{arcosh} x)\) for \(x\ge1\), by the polynomial recurrence). The continuous version of the interpolation problem attains exactly (11): choose the extrema
\[
             x_j=\frac L2\bigl(1-\cos(j\pi/s)\bigr),
                             \quad 0\le j\le s .
\]
Their signs in \(f\) alternate \((-1)^j\), and each Lagrange weight at the point \(-k<0\) has sign \((-1)^j\) because it is evaluated to the left of all nodes. Thus (9) has equality in the triangle inequality at these nodes.

For fixed \(s\) and sufficiently large integer \(L\), rounding these extrema to nearest integer nodes (the endpoints already integers) preserves distinctness and changes each Lagrange magnitude by a relative factor \(1+O_s(1/L)\), uniformly for \(k\ge1\). Indeed distinct extrema differ by at least a positive \(s\)-dependent multiple of \(L\); in all numerator factors the endpoint zero contributes the exact unchanged \(k\), and every other extremum is at least a positive \(s\)-dependent multiple of \(L\), so all nontrivial relative factor changes are \(O_s(1/L)\). Formula (10) with these rounded nodes yields
\[
   c T_s(1+2k/L)\ \le N_{\mathbb R}\ \le
                      (1+O_s(1/L))\,c T_s(1+2k/L).           \tag{12}
\]
For the finitely bounded range \(s\le L\le C_s\), the Newton nodes \(0,\ldots,s\) also give \(N_{\mathbb R}\ll_s c(1+k/L)^s\), with constants depending only on \(s\).

There is a **bounded additive integrality gap**, uniform in \(L,k,c\):
\[
                         N_{\mathbb R}\le N_{\mathbb Z}
                                      \le N_{\mathbb R}+O_s(1).          \tag{13}
\]
Here is an explicit construction. Round a real minimizing vector from (10) to nearest integers on its \(s+1\) support nodes. Each residual integer binomial moment of degree \(v\le s\) is \(O_s(L^v)\), independent of \(c,k\). Correct these in increasing degree. At degree zero use a correction at node zero, costing \(O_s(1)\). For degree \(t\ge1\), a signed \(t\)-th finite difference at step \(h\), \(1\le h\le\lfloor L/t\rfloor\), uses integer coefficients \((-1)^{t-j}\binom tj\) on nodes \(j h\), \(0\le j\le t\). It has zero binomial moments of degrees \(<t\), binomial moment of degree \(t\) exactly \(h^t\), and higher binomial moment of degree \(v\le s\) of absolute value \(O_s(L^v)\). This follows from polynomial finite differences (the leading coefficient of \(\binom{x}t\) is \(1/t!\)). Its norm is \(2^t\).

The residual at degree \(t\) is \(O_s(L^t)\) by induction if every previous stage used \(O_s(1)\) such differences. Split its absolute value into \(O_s(1)\) nonnegative integer pieces at most \(\lfloor L/t\rfloor^t\), since \(L\ge s\ge t\) ensures \(\lfloor L/t\rfloor\ge L/(2t)\). By [Hilbert's theorem on Waring's problem (1909)](https://geodesic.mathdoc.fr/item/NGWGMP_1909__1909_58728/), each piece is a sum of at most \(g(t)\) positive integer \(t\)-th powers, for a constant depending only on \(t\) (ignore zero pieces, and \(t=1\) is trivial). Each power's base is at most \(\lfloor L/t\rfloor\). Apply the corresponding finite differences with the chosen residual sign. This corrects the moment exactly, changes no lower moments, and maintains the higher residual bounds. There are only \(s\) stages and each adds \(O_s(1)\) to the norm; the initial rounding also costs \(O_s(1)\). This proves (13). An entirely elementary alternative is to represent each residual in base \(2^t\) using powers \(h^t\) with \(h\) powers of two up to the same step cutoff; the top coefficient remains bounded and all lower digits bounded. It uses \(O_s(\log(3L))\) finite differences and gives \(N_{\mathbb Z}\le N_{\mathbb R}+O_s(\log(3L))\). Higher moments remain \(O_s(L^v)\) since these power-step contributions form a geometric sum.

Combining (12)–(13), for fixed \(s\) with \(L\to\infty\) the integer minimum lies within relative \(1+O_s(1/L)\) and additive \(O_s(1)\) of the continuous bound. In particular for fixed positive \(c,s\), if both \(L\to\infty\) and \(k/L\to\infty\),
\[
                   N_{\mathbb Z}(s,k,L,c)
                           \sim c\,2^{2s-1}(k/L)^s
                                  \qquad (s\ge1),            \tag{14}
\]
using the leading coefficient \(2^{s-1}\) of \(T_s\) (with \(T_1(x)=x\)). Uniformly for \(1\le L\le k\) and \(L\ge s\), also \(N_{\mathbb Z}\ll_s c(k/L)^s\) by the bounded-\(L\) Newton estimate and (12)–(13).

## 4. Exact modular minima, in particular the square case at actual high owners

Define the integer congruence optimum \(\mathcal N_\ell\) as the smallest \(\sum|w_j|\) over all integer weights on \(0,\ldots,L\) satisfying (5); it is not initially restricted to no-wrap weights. The integer exact-moment optimum always satisfies (5), so \(\mathcal N_\ell\le N_{\mathbb Z}\). If \(N_{\mathbb Z}\) itself satisfies the bounds (8), then every hypothetical smaller feasible congruence vector also satisfies those bounds, and §2 forces its exact moments, a contradiction. Hence in this case
\[
                              \mathcal N_\ell=N_{\mathbb Z}.   \tag{15}
\]
For fixed \(c,s=\ell-1\ge1\), actual ordinary contacts with \(s\le L\le k\) and \(k^s=o(p)\) are eventually in this regime uniformly in \(L\): from (13) and the preceding estimates, each left side of (8) at budget \(N_{\mathbb Z}\) is \(O_s(c k^s)=o(p)\). Thus the exact **modular** optimum has the sharply described moment norm, not just a conditional norm lower bound. For \(s=0\) the same conclusion follows at large \(p>2c\) directly.

For depth two, \(s=1\), the exact integer moment optimum has a particularly simple form:
\[
                       N_{\mathbb Z}(1,k,L,c)
                               =c+2\left\lceil\frac{ck}{L}\right\rceil .
                                                               \tag{16}
\]
The two moments are \(\sum_j w_j=-c\) and \(\sum_j j w_j=ck\). If the total positive weight is \(A\), the total negative absolute weight is \(A+c\), and \(ck\le LA\), so \(A\ge\lceil ck/L\rceil\). Attain this with the negative weight \(-(c+A)\) at node zero, \(A-1\) positive units at node \(L\), and the final positive unit at node \(ck-(A-1)L\in[1,L]\) (merge coincident nodes). The integer \(A\ge1\) since \(c,k>0\). This proves (16).

In particular on an actual ordinary square contact in a dyad \(X<n\le2X\) with \(p>X\), \(d\ge8c+4\), and any \(1\le L\le k\), equality (15) is unconditional: the two left sides of (8) at the budget (16) are at most \((4c+2)k\le (8c+4)X/d<p\). Therefore the **exact minimum among all integer modular representations** of the actual anchor,
\[
                \sum_{j=0}^L w_j\,2^{jd}\equiv 2^r\bmod p^2,
\]
is the explicit value (16), at every such contact, independently of how large the unconstrained integer coefficients might have been. This is a pointwise actual-endpoint capacity, not a density estimate.

## 5. Consequences for partial exact matches of short predictors

The congruence budget gives an arithmetic restriction on even a small number of actual equality matches, without the stable recurrence or full-grid hypotheses of the earlier predictor papers. For integer coefficients in (2), write \(V=\sum_{h,j}2^h |a_{h,j}|\) for the weighted coefficient budget; then \(N=\sum|w_j|\le V\). Conversely any integer weight vector \(w\) is afforded as a band predictor coefficient vector with the same weighted norm by taking only \(h=0\). This identifies the exact modular minimum with a budget in this weighted norm; no such equality is asserted for an unweighted band norm, though \(V\le2^H\sum|a_{h,j}|\).

If \(V<\mathcal N_\ell\) (for example the exact budget (16) for an actual high ordinary square owner, or (15) when its hypotheses fit), then \(v_p(2^r-P(2))<\ell\) by definition. By §1 the actual equality matches are either absent or lie in one index class with period at least \(d p^{e-\ell}\). Thus a word of \(W\) consecutive positions can contain at most
\[
                                 \left\lceil
                                  \frac{W}{d p^{e-\ell}}
                                      \right\rceil             \tag{17}
\]
valid matches. In particular a shorter-than-optimal integer square-contact predictor cannot match at two distinct tame phases at all, and if even its depth-one budget \(\mathcal N_1=c\) is too small (for \(p>2c\) as above), it matches at most once over a word shorter than \(pd\). This extends to rational coefficients by clearing a common \(p\)-unit denominator as in §2, with the cleared budget and cleared \(c\).

All assertions are statements about actual canonical remainder equalities and their necessary arithmetic congruences; conversely a congruence-optimal marker need not actually predict even one remainder. Large admissible weighted coefficients, predictors with no such representation, and unrestricted high-complexity singleton prime-square owners remain open. No fixed-shift squarefree infinitude follows from these capacity bounds.

## Exact finite consistency checks

For ordinary \(+3\) square contacts at primes up to 1,000, the tame order, tame anchor, and ordinary lift were computed exactly and each actual row independently confirmed by modular powering. For every admissible \(1\le L\le\min(k,20)\) satisfying the explicit no-wrap bound of §4, the exact minimum weighted norm was computed by breadth-first search in the finite group \(\mathbb Z/p^2\) with signed generators \(\pm U^j\), \(0\le j\le L\), stopping at the actual target \(2^r\bmod p^2\). There were 179 cases at 14 primes, totalling 4,077,436 visited states; every exact distance was \(3+2\lceil3k/L\rceil\), the largest observed norm being 345. These modular distances certify the true integer congruence optimum and do not assume that the corresponding coefficients give remainder equalities.

For higher depths, an additional 16 small synthetic binomial-endpoint cases used ordinary \(U=2^d\bmod p^{s+1}\), \(s=2,3,4\), and targets \(-cU^{-k}\bmod p^{s+1}\) satisfying the no-wrap regime. The exact integer moment optimum was computed by enumerating the free weights and solving the triangular binomial moment system. A separate exact bidirectional breadth-first search with signed generators then gave the same modular optimum in all 16 cases (largest one-sided search 335,137 residues). These are modular endpoint consistency examples, not assertions of fixed-\(+3\) higher-depth contacts with those parameters.

The real node formula, Chebyshev lower bound and rounded moment correction were tested on 500 exact rational/integer cases \(1\le s\le4\), \(s\le L\le14\), \(k\in\{1,2,7,21,100\}\), \(c\in\{1,3\}\). The real minimum was computed by enumerating all node sets and exact Lagrange fractions. All Chebyshev bounds held. Both the elementary binary-power correction and a bounded-power block correction using exact dynamic programming for the small power sums restored every integer moment exactly; the largest observed additive norm cost above the real optimum was 244. These finite corrections are illustrative, not optimized integer minima or a proof of the uniform gap.

Finally the match-locus formula was tested on 14 actual ordinary positive-\(3\) prime/depth contacts at depths two and three, by exact tame and higher lifts. For each, constant monomial affine predictors were constructed to match one selected index and exhibit each truncated \(p\)-valuation of \(B\) from zero through depth \(e\). Across 147 cases and 1,018,917 positions of complete lifted orbits, the exact congruence match set always equaled its predicted single residue class or whole orbit. There were 266,397 congruence matches but only 2,843 actual equality matches, illustrating explicitly why the converse implication from congruence to affine remainder equality is not asserted.

### Quantitative failure of every moment-exact band predictor at an actual ordinary square contact

The exact congruence minimum above still does not guarantee actual affine equality. There is a uniform quantitative distinction even for predictors whose weights satisfy the exact depth-two moment equations, and with no upper bound on their coefficients.

Fix positive integer \(c\), fixed \(H\ge0\), and positive exponents \(B_0,\lambda,\eta\), and consider an actual ordinary square contact on \(X<n\le2X\) with
\[
       X<p\le X^{B_0},\qquad d=\operatorname{ord}_p2\ge X^\lambda ,
       \qquad n=kd+r,\quad k\ge1 .
\]
The actual endpoint identity (1) holds with \(e=2\). Let \(L\ge1\) and take rational predictor coefficients \(a_{h,j}\) with \(0\le h\le H,0\le j\le L\) and weighted aggregates \(w_j=\sum_h 2^h a_{h,j}\). Assume exactly
\[
                       \sum_j w_j=-c,\qquad
                       \sum_j j w_j=ck .                    \tag{18}
\]
There is a constant \(C_0>0\), depending on the fixed parameters, such that, for \(L\le C_0\log X/\log\log X\) and all large \(X\), on every interval \(J\) of consecutive valid starting positions of length at least \(X^\eta\), and for every constant \(C\in\mathbb Q\), the prediction
\[
 R_{i+r}=C+\sum_{j=0}^L\sum_{h=0}^H a_{h,j}R_{i+jd+h}
                                                               \tag{19}
\]
fails at a fraction at least
\[
                       \frac{1}{32\,2^H(L+1)+16c}             \tag{20}
\]
of its starts. Constants and the threshold in \(X\) are uniform in the values of the predictor coefficients and in \(C\). Validity of the positions in the actual canonical word is required as before. This is a finite error-rate statement for genuine remainder predictions, not a distribution theorem for prime-square owners across primes.

**Proof.** Clear all predictor denominators by any positive integer \(\Delta\), and write \(b_{h,j}=\Delta a_{h,j}\in\mathbb Z\). With \(x_i=R_i/p^2,\ y_i=\{\beta R_i/p\}\) as previously, define a torus function
\[
 D(x,y)=\Delta\{-c x+ck y\}
                 -\sum_{h,j}b_{h,j}\{2^h(x+j y)\}.
\]
By the exact moment equations (18), both linear terms in \(x,y\) cancel when fractional parts are written as linear terms minus integer floors. Thus \(D\) is **integer-valued everywhere**, and
\[
 D(x_i,y_i)=\frac{\Delta}{p^2}
               \left(R_{i+r}-\sum_{h,j} a_{h,j}R_{i+jd+h}\right)
\]
by the actual endpoint identity and ordinary tame-step identities. If \(\Delta C/p^2\notin\mathbb Z\), (19) never holds; otherwise it is precisely the indicated atom of \(D(x_i,y_i)\).

We first bound every Haar atom of \(D\) on the two-dimensional unit torus. Put \(m=2^H\) and
\[
                          \varepsilon=\frac1{16 m(L+1)+8c}.
\]
The distinguished target boundary in the \(x\) coordinate at fixed \(y\) is \(x=ky\bmod1\), whose distance from every other target boundary is at least \(1/c\) (when \(c=1\) there are no others). Its distance from every base boundary of type \(h,j\), at \(-j y+\ell/2^h\), is at least \(\varepsilon\) except on a set of \(y\) of measure at most \(2^{h+1}\varepsilon\): indeed proximity would require
\[
                     \|2^h(k+j)y\|<2^h\varepsilon .
\]
The multiplier is a nonzero integer as \(k\ge1\). Summing these exceptional measures over \(h,j\) gives less than \(4m(L+1)\varepsilon\le1/4\). At every remaining \(y\), the two open arcs of length \(\varepsilon\) directly to either side of \(ky\) contain no other boundaries. On each of them \(D\) is constant since both real slopes cancel, and their constants differ by \(\Delta\ne0\) owing to the target sawtooth upward jump. For any specified integer value, therefore, at least one of those two arcs misses it. Haar averaging over \(y\) shows every atom has mass at most \(1-3\varepsilon/4\). This estimate is uniform in all coefficients and their magnitudes.

It remains to compare all atom masses to the actual consecutive-start orbit. We use only the same [Bourgain--Chang prime-power incomplete orbit estimate](shifted-power-actual-cofactor-parity-rigidity.md) as in the earlier parity proof, under the fixed exponent assumptions here. In particular there is a fixed \(\delta>0\) such that for every nontrivial additive coefficient of reduced denominator \(p\) or \(p^2\), its normalized exponential sum along the starts in \(J\) is \(O(X^{-\delta})\), uniformly in the coefficient and initial start. This follows from the stated theorem as previously checked: the prime is a fixed power of the reduced denominator, the ordinary order in each modulus is at least \(d\ge X^\lambda\), the length of \(J\) at least \(X^\eta\), and absorbing the initial power of 2 leaves a unit additive coefficient. We write \(e(t)=\exp(2\pi i t)\).

The relevant integer torus characters are the target \(\chi_*=(-c,ck)\) and the base characters \(\chi_{h,j}=(2^h,2^h j)\). For \(\theta\in[0,1]\), put \(\alpha_*=\theta\Delta,\ \alpha_{h,j}=-\theta b_{h,j}\). Then
\[
           e(\theta D(z))=\prod_\mu e(\alpha_\mu\{\chi_\mu\cdot z\}),
                        \qquad \sum_\mu \alpha_\mu\chi_\mu=0
                                                               \tag{21}
\]
where \(\mu\) runs over all \(S=(H+1)(L+1)+1\) terms (possibly including zero coefficients). The cancellation in (21) is **why no coefficient-size bound is needed** in what follows. Choose nearest integers \(n_\mu\) to \(\alpha_\mu\), let \(\tau_\mu=\alpha_\mu-n_\mu\in[-1/2,1/2]\), and set \(g_\tau(t)=e(\tau\{t\})\). Then
\[
         e(\theta D(z))=e(V\cdot z)\prod_\mu g_{\tau_\mu}(\chi_\mu\cdot z),
          \qquad
           V=\sum_\mu n_\mu\chi_\mu=-\sum_\mu\tau_\mu\chi_\mu\in\mathbb Z^2 .
                                                               \tag{22}
\]
Although individual \(n_\mu\) may be arbitrarily large, the absolute coordinate sizes of \(V\) are bounded by half the sum of the absolute coordinate sizes of the characters. They are respectively \(O_{c,H}(L+1)\) and \(O_{c,H}(k+(L+1)^2)\).

For explicit Fourier smoothing take \(M_0=\lfloor X^\gamma\rfloor\) with a fixed sufficiently small \(0<\gamma<\min(\lambda/4,\delta/8,1/8)\). Convolve each \(g_\tau\) with the normalized circle Fejér kernel of cutoff \(M_0\), giving a polynomial supported on frequencies \(|\nu|\le M_0\), of sup norm at most 1 and Fourier coefficient \(\ell_1\) norm \(O(\log(3M_0))\), uniformly in \(|\tau|\le1/2\). Indeed direct integration of \(e((\tau-\nu)t)\) on \([0,1]\) gives coefficients of magnitude \(O((1+|\nu|)^{-1})\), and the positive normalized kernel only attenuates them. The pointwise error away from the circle boundary has the uniform bound
\[
 \left|g_\tau(t)-(g_\tau*K_{M_0})(t)\right|
 \ll h_0+\mathbf1_{\|t\|\le h_0}+\frac1{M_0h_0},
 \qquad h_0=M_0^{-1/2},
\]
because translations of magnitude at most \(h_0\) have Lipschitz error \(O(h_0)\) unless they wrap, and the kernel's mass at larger translations is \(O(1/(M_0h_0))\).

For Haar measure each nonzero character marginal is uniform. For the actual orbit, each marginal's Fourier modes of nonzero frequency \(|q|\le M_0<p\) give the unit coefficients \(q(-c+ck\beta p)\) or \(q2^h(1+j\beta p)\) modulo \(p^2\). Thus all have the uniform short orbit saving above. A strip \(\|t\|\le h_0\) in any such marginal consequently has empirical measure \(O(h_0+M_0X^{-\delta})\): enlarge it by \(h_0\), convolve its indicator with the same Fejér kernel, use pointwise lower bound \(1-O(1/(M_0h_0))\) on the original strip and compare the finite Fourier mean to its Haar integral. By telescoping the products of functions of modulus at most 1, the total smoothing error for either empirical or Haar average of (22) is
\[
                   O\bigl(S(M_0^{-1/2}+M_0 X^{-\delta})\bigr).
\]

Every mode \((a,b)\) of the smoothed product times its baseline character in (22) has sizes
\[
          |a|\ll_{c,H}(L+1)M_0,\qquad
          |b|\ll_{c,H}(k+(L+1)^2)M_0 .
\]
Since \(k\le2X/d\le2X^{1-\lambda}\) and \(p>X\), both are strictly less than \(p\) in absolute value for all large \(X\) if \(L\le C_0\log X/\log\log X\). Consequently every nonzero pair gives a nontrivial coefficient \(a+b\beta p\) modulo \(p^2\): if \(a\ne0\) it is a unit; if \(a=0\) then \(b\ne0\) and its reduced denominator is \(p\). Haar and empirical means of the zero pair coincide. Apply the uniform short-orbit saving to all other modes and the product bound on Fourier coefficient norms, obtaining
\[
 \left|\mathbb E_J e(\theta D(x_i,y_i))
                      -\int_{\mathbb T^2}e(\theta D)\right|
 \ll S(M_0^{-1/2}+M_0 X^{-\delta})
                   +X^{-\delta}\bigl(C_1\log(3M_0)\bigr)^S .
\]
This bound is independent of \(\theta\), \(\Delta\) and the predictor coefficients. Choosing \(C_0\) sufficiently small in terms of the fixed \(H,\delta\), its right side is \(o((L+1)^{-1})\) uniformly in all the displayed parameters. Both actual and Haar values of \(D\) are integers; multiplying by \(e(-\theta v)\) and integrating over \(0\le\theta\le1\) therefore gives the same bound for the discrepancy of any integer atom \(v\). Combining with the Haar deficit \(3\varepsilon/4\), the actual mismatch is at least \(\varepsilon/2\) for large \(X\), which is (20). This proves the assertion.

In particular this quantitative mismatch conclusion also holds uniformly over all fixed-\(H\), short-band \(p\)-integral rational predictors in the depth-two no-wrap budget regime of (8) after clearing a \(p\)-unit denominator. Indeed a predictor with \(P(2)\not\equiv2^r\bmod p^2\) has at most \(\lceil|J|/d\rceil\) equality matches by the exact arithmetic locus, negligible relative to \(|J|\) here, while one with that congruence has the exact moments (18) and is covered above. This includes the exact modular minimum budget of the preceding theorem in the high ordinary square dyad. None of these statements says that arbitrary genuine owners admit a predictor with such short weighted moments or such coefficients; high-complexity singleton owners and fixed-shift squarefree infinitude remain unrestricted.

### Actual finite-difference obstruction to short complementary representations, with polynomial tap and multiplicity budgets

A related argument gives an actual endpoint obstruction without the long deterministic polynomial-collapse window of the earlier cross-anchor result. Here we use the same incomplete orbit exponential-sum theorem, but allow polynomial rather than logarithmic tap counts in a fixed dyadic band. The reason is that we compare an integer-valued step function directly in a torus of dimension two or three, not a product of Fourier approximations for each of its terms.

Keep the actual ordinary square dyad assumptions \(X<n\le2X\), \(X<p\le X^{B_0}\), \(d\ge X^\lambda\), \(n=kd+r\), \(k\ge1\), and positive fixed \(c,H\) (also permit \(H=0\)). Let \(a\ge2,L\ge0\) be integers. There is a fixed \(\gamma_0>0\), depending on these parameters and on \(\eta>0\), with the following property for all large \(X\) and \(a+L\le X^{\gamma_0}\).

For an arbitrary rational dyadic-band polynomial \(P(T)=\sum_{j=0}^L\sum_{h=0}^H a_{h,j}T^{h+jd}\), of **any coefficient sizes and denominators**, put
\[
                  Z_i=R_{i+r}-P(S)R_i .
\]
On every interval \(J\) of at least \(X^\eta\) consecutive starting positions where the entire finite-difference expression fits the genuine canonical word, the mixed difference
\[
                           (S^d-1)^a Z_i                    \tag{22a}
\]
is nonzero at a fraction at least
\[
               \frac1{32\,2^H(L+a+1)+16c(a+1)}              \tag{22b}
\]
of those starts. No moment condition is required here, in contrast to (18). Positive \(c\) can be a power of 2. The condition \(k\ge1\) (the actual tame grid has reached at least one full tame step) will be used. For large \(X\), the actual relation \(2^r\equiv-c\pmod p\) also forces \(r>H\), since \(c,H\) are fixed.

**Proof.** Let \(\Delta>0\) clear the coefficient denominators and set \(b_{h,j}=\Delta a_{h,j}\in\mathbb Z\). Define \(m=2^H\), and
\[
 F(x,y)=\sum_{v=0}^a (-1)^{a-v}\binom av
       \left[\Delta\{-c x+c(k-v)y\}
                   -\sum_{h,j} b_{h,j}\{2^h(x+(j+v)y)\}\right].
                                                               \tag{23}
\]
By the actual endpoint (1) and the tame-step binomial identities, at \(x_i=R_i/p^2,\ y_i=\{\beta R_i/p\}\) it is precisely \(F(x_i,y_i)=\Delta (S^d-1)^a Z_i/p^2\). For \(a\ge2\), both the sum of the difference coefficients and their first moment in \(v\) vanish. Consequently on expanding fractional parts as linear forms minus integer floors, all linear terms of (23) cancel identically, and \(F\) is integer-valued. It is a step function whose values are constant unless a contributing fractional part wraps. One may combine coincident base characters \(2^h(1,j+v)\) into a single term if desired: there are at most
\[
                   N_b=(H+1)(L+a+1)+(a+1)
\]
characters, so for fixed \(H\) this is \(O_H(L+a+1)\), even when coefficients after differencing are enormous.

There is also a convenient three-dimensional version in independent torus coordinates \(x,y,z\):
\[
 F_3(x,y,z)=\sum_{v=0}^a (-1)^{a-v}\binom av
       \left[\Delta\{-c x-c v y+c z\}
                   -\sum_{h,j} b_{h,j}\{2^h(x+(j+v)y)\}\right].
                                                               \tag{24}
\]
Its linear terms in all three coordinates cancel for the very same reason. It is integer-valued and on the actual orbit with \(z_i=\{k y_i\}\) it equals (23) exactly (since \(ck y_i-c z_i\) is an integer).

**Haar atom deficit in either dimension.** In (23) the distinguished \(v=0\) target boundary is \(x=k y\bmod1\); in (24) it is \(x=z\bmod1\). This boundary is not identically any competing boundary: other \(v\ge1\) target terms have different slope in \(y\), and in (23) all base boundaries have nonpositive \(y\)-slope \(-(j+v)\), whereas \(k>0\). In (24) base boundaries are independent of \(z\). Other boundaries of the same \(v=0\) target term are offset by nonzero multiples of \(1/c\).

Put
\[
                  \varepsilon=
                    \frac1{16m(L+a+1)+8c(a+1)} .
\]
At fixed \(y\) (and \(z\) in dimension 3), every other base or target boundary's circular distance in \(x\) from the distinguished one is at least \(\varepsilon\) outside a set of Haar measure at most \(1/4\) in these transverse coordinates. Indeed each competing target boundary for \(v\ge1\) has distance given by a nonzero integer \(v y\) plus a constant, so its exceptional measure is \(2\varepsilon\). For the base ones it is a nonzero integer \((k+j')y\) plus a constant in dimension 2, and \(z+j'y\) plus a constant in dimension 3; again measure \(2\varepsilon\) apiece. There are \(ac\) such target boundaries and fewer than \(2m(L+a+1)\) base boundaries, after combining the repeated possibilities; the \(v=0\) offsets already separated need no removal. The union bound proves the assertion. On the surviving transverse coordinates the two open arcs of length \(\varepsilon\) to either side of the distinguished boundary contain no other boundary. The function there is constant on each arc, with a nonzero jump from the \(v=0\) target term of magnitude \(\Delta\). Thus any specified atom, in particular zero, misses at least one such arc. In both dimensions its Haar mass is at most \(1-3\varepsilon/4\).

**Empirical comparison in fixed dimension without coefficient growth.** Let \(G\) denote the indicator that the appropriate integer-valued step function \(F\) or \(F_3\) is zero. We compare \(G\)'s actual orbit mean to its Haar mean, smoothing \(G\) itself. Use the same uniform incomplete orbit saving from the preceding quantitative theorem, \(O(X^{-\delta})\) for any nonzero additive coefficient of reduced denominator \(p\) or \(p^2\) on \(J\). Decrease the fixed \(\delta>0\) so that \(\delta<\min(\lambda/4,1/8)\). Choose fixed \(0<\gamma_0<\delta/200\). Put
\[
                M_2=\lfloor X^{\delta/8}\rfloor,\qquad
                M_3=\lfloor X^{\delta/16}\rfloor .
\]
Use (23) and dimension two when \(k\le 2M_3\), normalizing with cutoff \(M_2\) and translation radius \(h_2=M_2^{-3/4}\). For \(k>2M_3\), use (24) and dimension three, with cutoff \(M_3\) and \(h_3=M_3^{-1/2}\).

For each character in the appropriate expression, its individual marginal on the actual orbit has conductor \(p^2\) for all nonzero tested frequencies of size at most the corresponding cutoff: its first coefficient is \(-c\) or a power \(2^h\), a unit modulo \(p\); the second coefficient, with \(k\) included through \(z_i\) in dimension three, only adds a multiple of \(p\) to the additive numerator. Thus the same strip majorant as in the previous theorem bounds an empirical strip \(\|t\|\le b\) in any of these marginals by \(O(b+h_j+M_j X^{-\delta})\) in dimension \(j=2,3\). Haar strips have their exact uniform measure.

Convolve \(G\) with the product normalized Fejér kernel of cutoff \(M_j\) in the chosen fixed dimension. If a translation has all coordinate distances at most \(h_j\), then \(G\) cannot change unless some character's marginal crosses its circle wrap: since the total unwrapped linear form in (23) or (24) is exactly zero, the piecewise integer value does not change at all when none wraps. Such a wrap is confined to a strip around the corresponding marginal's boundary of width at most the character's coordinate 1-norm times \(h_j\). (This reasoning uses real lifts of the small translation and integer characters, so coordinate wraps of the torus do not affect it.) The sum of the strip probabilities, and the product kernel's tail probability \(O(1/(M_j h_j))\), bound the difference between the mean of \(G\) and its smoothed mean, for either empirical or Haar measure.

In dimension two the sum of character sizes is \(O_{c,H}((L+a+1)(k+L+a+1))\). Since \(k\le 2M_3\), the preceding union and tail bounds give smoothing error
\[
 O_{c,H}\left((L+a+1)(M_3+L+a+1)h_2+
                (L+a+1) M_2X^{-\delta}+\frac1{M_2 h_2}\right).
\]
In dimension three the large \(k\) is absent from the character list, so the same expression becomes
\[
 O_{c,H}\left((L+a+1)^2h_3+
                (L+a+1)M_3X^{-\delta}+\frac1{M_3h_3}\right).
\]
Each bound is \(o((L+a+1)^{-1})\) uniformly for \(a+L\le X^{\gamma_0}\), by the deliberately smaller \(\gamma_0\). The harmless single \(h_j\) strip term is absorbed in the character-size sums. No bound on the amplitudes of the integer-valued step function is used, since \(G\) itself is bounded by 1.

The smoothed \(G\) has all Fourier coefficients of magnitude at most 1, with at most \((2M_j+1)^j\) modes. In dimension two each nonzero mode \((A,B)\) has \(|A|,|B|<p\) and gives nontrivial additive coefficient \(A+B\beta p\) mod \(p^2\), of reduced denominator \(p\) or \(p^2\). In dimension three a mode \((A,B,C')\) gives coefficient \(A+(B+kC')\beta p\). Since \(k\le 2X/d\le2X^{1-\lambda}\), we have \(|A|,|B+kC'|<p\) for all tested modes and large \(X\). Moreover \(B+kC'=0\) implies \(B=C'=0\) because \(k>2M_3\) and both \(|B|,|C'|\le M_3\). Thus every nonzero three-dimensional tested mode likewise has a nontrivial coefficient of reduced denominator \(p\) or \(p^2\). In both models exactly the constant mode agrees without error, and the other mode means differ from Haar by \(O(X^{-\delta})\). Hence their total smoothed error is \(O(M_j^j X^{-\delta})\), also \(o((L+a+1)^{-1})\).

Combining the two smoothing estimates with the smoothed comparison, the empirical zero atom differs from its appropriate Haar zero atom by \(o((L+a+1)^{-1})\), uniformly in all coefficients and all allowed \(a,L\). The Haar deficit above retains at least \(\varepsilon/2\), which is exactly (22b). This proves the finite-difference obstruction.

**Actual characteristic consequence.** Suppose some monic rational characteristic \(Q\) annihilates a block of \(W\) consecutive genuine canonical remainders at all its valid recurrence windows. Let \(Q_0\) be its factors supported on roots with \(\lambda^d=1\) (with their full multiplicities), and \(Q_1=Q/Q_0\), so \(\gcd(Q_0,Q_1)=1\). If \(a\ge2\) is at least the largest multiplicity in \(Q_0\) (use \(a=2\) if empty) and \(T^r\equiv P(T)\bmod Q_1\) for a band polynomial as above, then
\[
                       Q\mid (T^d-1)^a(T^r-P(T)).
\]
Its full polynomial degree is at most \(a d+\max(r,H+Ld)\), so by multiplying the valid \(Q\) recurrence it would give identically zero in (22a) on all starts fitting this support in the canonical block. If
\[
                    W\ge \lceil X^\eta\rceil+
                              a d+\max(r,H+Ld),             \tag{25}
\]
there is an interval of at least \(X^\eta\) such consecutive valid starts, contradicting (22b). Thus this short representation of the actual residue anchor on the entire non-tame complement is impossible under the polynomial budget and the near-minimal word width (25). The characteristic need not be cyclotomic or minimal; only actual annihilation of the block matters. In the low stable cyclotomic branch of the earlier Mahler theorem, with compulsory repeated \(\Phi_d\) and \(a=\max_{m|d}b_m\), these are exactly its tame and non-tame complementary factors. The Hermite fiber condition in the earlier complement theorem remains a sufficient algebraic condition that would force the now-prohibited representation. Likewise for a squarefree complement with lcm of indices \(\ell\), an actual congruence \(r\equiv h+jd\bmod\ell\) within the permitted band would force a prohibited monomial representation.

This shorter-window quantitative obstruction is conditional on the polynomial exponent bounds for the prime, tame order, band budget and available consecutive starts. It applies to any positive fixed \(c\) coprime to the prime, including \(c=3\), and supplies no such representation for a generic high-complexity singleton owner. The deterministic large-window theorem in the preceding paper remains useful outside these exponential-sum assumptions. Neither theorem proves fixed-shift squarefree infinitude.

## Exact finite consistency checks for the two further quantitative supplements

For the exact-moment mismatch theorem, 12 exact rational Haar integrations were performed in two dimensions with (H=0,1), (L=2), (c=3), (k=1,3,7), and cleared denominators 1 or 7. Coefficients in selected cases were perturbed by integer moment-kernel vectors of size (10^{100}); with the dyadic band there were also cancellations between coefficients at (h=0,1), preserving the same weighted moment equations. We partitioned the (y) interval by exact intersections of the line boundaries, then integrated each ordered (x) cell using its affine length at the exact midpoint. All atom areas were exact rational numbers and obeyed the Haar deficit bound; the largest Haar atom among these examples was (11/54), and in the huge-coefficient (k=3) cases the largest respective atom masses were (1/15,23/432,1/30). On the actual (+3) canonical prefix at (p=937,d=117,n=395,r=44,k=3), these same huge coefficients yielded integer normalized discrepancies at every valid starting position, with maximum empirical atom counts (14/158) for (H=0), and (16/157) or (8/157) for (H=1). These small examples do not replace the asymptotic exponential-sum proof.

For the arbitrary-coefficient polynomial-difference obstruction, 8 exact rational two-dimensional Haar integrations used (H=0,1), (c=2,3), (a=2,3), (L=1,k=3), cleared denominator 7 and arbitrary coefficients of size up to (10^{60}) (no original moment conditions). The finite-difference character coefficients canceled both linear slopes exactly and all zero atoms obeyed the Haar gap, the largest zero-atom mass being (3/16). Tests included the positive power-of-two shift (c=2). Three-dimensional boundary-isolation geometry was independently tested on six rational transverse grids, each with (241^2) points, (H=0,1,2,c=2,3,L=2,a=3); observed good transverse fractions ranged from approximately 0.853 to 0.899. These are illustrative finite grids, not a substitute for the Haar measure bound.

Actual normalized finite differences were evaluated exactly on (+3) canonical prefixes for (p=937,131,139,307), respectively at rows (n=395,2347,5492,8304), orders (d=117,130,138,102), anchors (r=44,7,110,42). Using (L=1,H=0,1,a=2,3) wherever the width fits, and arbitrary coefficients of size (10^{60}) with denominator 7, there were 14 tested word configurations. Every normalized difference was integer at every valid start, and each word had many nonzero differences. In the especially short (p=937) example, (a=2) and (H=0,1) fit 41 and 40 starting positions; only seven and six, respectively, gave zero differences. In the longer examples the maximum zero fraction was below 0.163. These are exact modular checks on the true word and do not assert that any of the words has a low-rank rational characteristic.

### Half-tame alternating-step obstruction when the ordinary order is even

There is a further exact actual-endpoint variant permitting half the ordinary tame step. This treats the compulsory \(\Phi_d\) modes via \(T^{d/2}+1\), rather than \(T^d-1\), and uses the same quantitative step-function proof as (22a)–(25).

Maintain the actual ordinary square dyad assumptions and let \(d\) be even. Write \(D=d/2\) and \(n=K D+r'\), \(K\ge1,\ 0\le r'<D\). There is an integer \(\gamma\) nonzero modulo \(p\) with
\[
 2^D\equiv-(1+p\gamma)\pmod{p^2}.
\]
Indeed \(2^D\equiv-1\bmod p\) by exact order, and \(v_p(2^D+1)=1\) by ordinariness. The actual endpoint identity at depth two becomes
\[
                   2^{r'}\equiv \sigma c(1-K\gamma p)\pmod{p^2},
                         \qquad \sigma=(-1)^{K+1}.            \tag{26}
\]
The sign is from \(2^n\equiv-c\) and inversion of \(2^{KD}\equiv(-1)^K(1+K\gamma p)\). In particular for large \(X\) under these height/order assumptions, \(r'>H\) for fixed \(c,H\): otherwise \(2^{r'}\equiv\sigma c\bmod p\) forces the exact equality \(2^{r'}=\sigma c\), which is impossible for negative sign, or with positive sign would force \(p\mid K\) by (26); yet \(1\le K\le4X/d<p\). Thus no trivial target monomial lies in the short residue band.

For a rational band polynomial now in the half-step variable,
\[
                   P(T)=\sum_{j=0}^L\sum_{h=0}^H a_{h,j}T^{h+jD},
                   \qquad Z_i=R_{i+r'}-P(S)R_i ,
\]
take any \(a\ge2,L\ge0,\ a+L\le X^{\gamma_0}\), where \(\gamma_0\) is sufficiently small as before. On every consecutive interval \(J\) of length at least \(X^\eta\) of canonical starts fitting the full expression, one has
\[
          (S^D+1)^a Z_i\ne0
      \quad\text{at a fraction at least}\quad
                \frac1{32\,2^H(L+a+1)+16c(a+1)}              \tag{27}
\]
of those starts, uniformly over all rational coefficients.

To prove this, put \(x_i=R_i/p^2,\ y_i=\{\gamma R_i/p\}\), and clear denominators with \(\Delta\) to make \(b_{h,j}=\Delta a_{h,j}\) integers. Across the half-step, \(2^{vD}\equiv(-1)^v(1+v\gamma p)\bmod p^2\). Thus for every relevant index the canonical remainder is a unit modulo \(p\); its normalized fractional part is never zero. The identity \(\{(-1)^v z\}-1/2=(-1)^v(\{z\}-1/2)\) for nonintegral \(z\) gives the exact sign-corrected formulas
\[
 \begin{split}
  (-1)^v (R_{i+vD+r'}/p^2-1/2)
                &=\{\sigma c(x_i+(v-K)y_i)\}-1/2,\\
  (-1)^v (R_{i+(v+j)D+h}/p^2-1/2)
                &=(-1)^j\bigl(\{2^h(x_i+(v+j)y_i)\}-1/2\bigr).
 \end{split}
\]
The first uses (26), and the second the ordinary signed half-step binomial formula followed by multiplication by \(2^h\). Consequently, writing \(C_0=(\Delta-\sum b_{h,j})/2\), one has
\[
 \frac{\Delta}{p^2}(S^D+1)^a Z_i
        =2^a C_0+(-1)^a F_\pm(x_i,y_i),
\]
where
\[
 F_\pm(x,y)=
  \sum_{v=0}^a(-1)^{a-v}\binom av
   \left[\Delta\{\sigma c(x+(v-K)y)\}
       -\sum_{h,j}(-1)^j b_{h,j}\{2^h(x+(v+j)y)\}\right].
                                                               \tag{28}
\]
Indeed in the binomial sum of \(Z_{i+vD}\), its constant baseline contributes \(2^a C_0\); its sign-corrected part contributes the alternating finite difference displayed, with the centered \(-1/2\) constants cancelling. Both the zeroth and first moments in \(v\) vanish for \(a\ge2\), so \(F_\pm\) is integer-valued on the torus, with no unwrapped linear form remaining. Also \(2^a C_0=2^{a-1}(\Delta-\sum b_{h,j})\) is integer. Thus the zero value of the original difference corresponds to one specified integer atom of (28).

The atom proof of (23)–(24) applies verbatim with target characters \((\sigma c,\sigma c(v-K))\), and signed base coefficients \((-1)^j b_{h,j}\). The target \(v=0\) boundary is \(x=K y\bmod1\) (slope \(K>0\)), never identically coincident with any base boundary with slope \(-(v+j)\le0\), or other \(v\ge1\) target boundary. The jump magnitude at that isolated boundary is \(\Delta\). Thus the Haar deficit holds for **any specified atom**, not only zero: on the two isolated arcs the integer values differ. For the empirical comparison the phases \(x_i,y_i\) still evolve by multiplying the actual prime-power remainders by 2 as \(i\) increases, and \(\gamma\ne0\bmod p\), so every bounded-mode conductor argument remains unchanged. In the two-/three-dimensional split use \(K\) in place of \(k\), and third coordinate \(z=K y\bmod1\) in the large case, with target form \(\sigma c(x+v y-z)\). The coefficient bound \(K\le4X/d\le4X^{1-\lambda}\) maintains the strict inequalities \(|A|,|B+KC'|<p\) for the cutoff frequencies, and when \(K>2M_3\) the same nonresonance argument applies. All character counts and size exponents are identical for fixed \(c,H\). Linear cancellation (since \(a\ge2\)) makes direct indicator smoothing valid for any specified atom of (28). Thus the previous empirical-Haar comparison and quantitative deficit prove (27).

The corresponding **half-tame characteristic obstruction** is as follows. If a monic rational characteristic \(Q\) annihilates a block of \(W\) consecutive true canonical remainders, split \(Q_-\) as the product of its factors supported on roots \(\lambda^D=-1\) (with full multiplicities), and \(Q_+=Q/Q_-\). Take \(a\ge2\) at least the largest multiplicity of \(Q_-\). Whenever
\[
                    T^{r'}\equiv P(T)\pmod{Q_+},
\]
the polynomial \((T^D+1)^a(T^{r'}-P(T))\) is a multiple of \(Q\), by the root partition and multiplicities. Hence it gives identically zero in (27) on all valid starts; contradiction if
\[
                     W\ge\lceil X^\eta\rceil+
                                  a D+\max(r',H+L D).         \tag{29}
\]
In particular in the Mahler stable low-rank cyclotomic branch at an ordinary square contact, \(Q_-\) includes the compulsory repeated factor \(\Phi_d\): all primitive \(d\)-th roots have odd primitive exponent when \(d\) is even and hence have \(D\)-th power \(-1\). This uses half the tame step in the repeated-factor width, with a different complementary factor set and corresponding actual anchor \(r'\). For instance it can fit some rows \(d<n<2d\) where the full-step obstruction with \(a=2\) cannot fit at all. It can be applied with the same Hermite representation sufficiency on the \(D\)-power fibers of \(Q_+\), or with a squarefree-complement residue congruence if applicable. It does not assert such a representation for arbitrary high-complexity characteristics, and does not establish fixed-shift squarefreeness.

Exact finite consistency checks of (26)–(28) at actual \(+3\) contacts with even tame orders used
\[
 (p,n,d)=(163,344,162),(83,195,82),(11,33,10),
 (13,46,12),(131,2347,130),(173,3209,172),(1381,7882,1380).
\]
Their actual square contacts and ordinary half-step residues were verified by modular powering. With \(L=1,H=0,1,a=2,3\) wherever the canonical window fit, cleared denominator 7 and arbitrary integer band coefficients of size up to \(10^{50}\), all 28 cases (42,490 valid starts) passed the exact centered alternating identity, including 12 cases with positive target sign \(\sigma\). Every displayed half-step discrepancy happened to be nonzero in these finite examples. In 14 of the cases the half-step window fit although the corresponding full-step expression with the same difference order and band length did not. For instance \(p=163,d=162,n=344\) gives \(D=81,K=4,r'=20\), and for \(a=2,H=0,L=1\) the canonical word has 98 valid half-step starts, whereas the full-step expression needs span at least 486 and cannot fit. Similarly \(p=83,d=82,n=195\) gives 69 valid half-step starts with those parameters. These checks illustrate the exact shorter-window effect, not an assertion about a low-rank characteristic or an asymptotic prevalence of these contacts.
