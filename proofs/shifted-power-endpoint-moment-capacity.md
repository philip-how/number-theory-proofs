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
