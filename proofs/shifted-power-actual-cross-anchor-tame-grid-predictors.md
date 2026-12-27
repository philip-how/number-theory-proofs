# Actual fixed positive shift: an obstruction to short cross-anchor tame-grid predictors

AI-assisted unconditional partial result, 27 December 2026. This uses the genuine endpoint contact \(p^2\mid 2^n+c\), rather than just an ordinary denominator, to classify short affine predictors of the shifted tame-residue anchor. It does not exclude unrestricted singleton square owners. The case \(c=3\) is included.

Fix a positive integer \(c\), an odd ordinary prime \(p\nmid c\), \(d=\operatorname{ord}_p2\), \(\beta=(2^d-1)/p\bmod p\ne0\), and an **actual** contact \(p^2\mid 2^n+c\). Write \(n=k d+r\) with \(k\ge1\), \(0\le r<d\). Define genuine canonical remainders \(R_i=2^i R_0\bmod p^2\) with \(R_0\) a unit. The actual quotient \((2^n+c)/p^2\) has these remainders in its canonical reciprocal prefix with \(R_0=1\), discarding the bounded terminal correction as before. An immediate but useful endpoint identity is
\[
 2^r\equiv -c+c k\beta p\pmod{p^2};
 \qquad p^2\mid 2^r-c k(2^d-1)+c.                   \tag{1}
\]
Indeed \(2^{kd}\equiv1+k\beta p\pmod{p^2}\) and \(2^n\equiv-c\), so divide by the unit \(1+k\beta p\) using its exact inverse \(1-k\beta p\). At any phase \(i\) put
\[
 x_i=R_i/p^2,\quad y_i=\{\beta R_i/p\},\quad s_i=p y_i\in[1,p-1].
\]
The latter numerator doubles modulo \(p\) at consecutive phases; across each ordinary tame step
\[
 x_{i+ud}=\{x_i+u y_i\},\qquad y_{i+ud}=y_i.
\]
Thus the normalized actual remainder at anchor \(r\) is exactly
\[
 \frac{R_{i+ud+r}}{p^2}=\{-c(x_i+u y_i)+c k y_i\}.
                                                               \tag{2}
\]

## 1. A short single-grid cross-anchor predictor must be a negative sum of \(c\) actual remainders

Let \(L\ge1\) be an integer, \(p>L+c+1\), \(t\ge\max(4L+1,L+c+2)\), and \(K=\lceil\log_2(pL)\rceil+2\). Among any \(K\) consecutive starting phases, select a good phase \(i\) by [the elementary doubling-escape and circle-net lemma](shifted-power-elementary-linear-tame-grid-rank.md), §§1–2 with slope \(y_i\), parameter \(L\), and \(t\). Suppose an affine rational predictor holds on that selected phase:
\[
 R_{i+ud+r}=C+\sum_{j=0}^L a_j R_{i+(u+j)d},
                       \qquad 0\le u<t,\quad C,a_j\in\mathbb Q .       \tag{3}
\]
All its inputs and outputs are genuine remainders, with the full equation in the canonical window when applied to that actual quotient. Then necessarily
\[
 a_j=-b_j,\qquad b_j\in\mathbb Z_{\ge0},\quad
               \sum_{j=0}^L b_j=c,\quad C\in\mathbb Z ,
 \qquad
 C\equiv p s_i\left(ck+\sum_{j=0}^L j b_j\right)\pmod{p^2}.     \tag{4}
\]

To prove this, use the orbit \(z_u=\{x_i+u y_i\}\), the base sawtooth functions \(F_j(z)=\{z+j y_i\}\), and the target \(G(z)=\{-c z+c k y_i\}\). Equation (3) gives \(G(z_u)=C/p^2+\sum a_j F_j(z_u)\). The base boundaries \(-j y_i\bmod1\) are distinct and each open arc between adjacent base boundaries has length at least \(\min_{1\le q\le L}\|q y_i\|\). The good-phase net lemma therefore supplies a sample in each such arc: no orbit sample of denominator \(p^2\) can equal a boundary of denominator dividing \(p\). No sample can equal a target boundary either, since all target boundaries \(z=k y_i+\ell/c\bmod1\) have denominator dividing \(cp\), with \(p\nmid c\).

The combined base and target boundary set has at most \(L+1+c\) points. There are \(\min(t,p)>L+1+c\) distinct orbit samples, so two lie in a single open arc of this combined set. The affine difference
\[
                G(z)-\sum_j a_j F_j(z)-C/p^2
\]
is linear there with slope \(-c-\sum a_j\). Its two zeros force this slope to vanish, so the function is constant on every open arc of the combined arrangement. Now choose one sample in every open base arc, in their cyclic order. Moving from one to the next crosses exactly one base boundary, say that of \(F_j\), whose jump is \(-1\). It also crosses some number \(b_j\ge0\) of target boundaries, all with jump \(+1\) (moving on a continuous lifted real interval, also through the circle wrap). Coincident target and base boundaries are simply counted in both jumps. The difference between the two samples, both zeros, is therefore \(b_j+a_j=0\). Once around the circle, each of the \(c\) target jumps is counted exactly once. This proves the coefficient assertions in (4). The actual remainders are integers, so \(C\) is integer as well. Reduce (3) modulo \(p^2\), using (1) and \(R_{i+(u+j)d}\equiv R_{i+ud}+j p s_i\bmod p^2\); this gives the last congruence in (4).

Consequently a homogeneous predictor (\(C=0\)) of the form (3) is impossible at this good phase, even without an upper bound on \(k\): all the base remainders are positive and every coefficient is nonpositive with negative sum. If instead (3) holds with the **same** \(C,a_j\) at all of \(K+1\) consecutive phases, then it is impossible whenever
\[
                                 0<c(k+L)<p.                 \tag{5}
\]
Indeed choose the good phase among the first \(K\); (4) determines the shared coefficients. The same modular identity in (4) at the next phase, whose numerator \(s\) doubles modulo \(p\), forces \(p\mid ck+\sum j b_j\). This positive integer is at most \(c(k+L)<p\), contradiction. It is enough for the second phase to satisfy the same predictor even on one of its starts. This is an actual endpoint obstruction; generic ordinary reciprocal remainders without the specified shift do not have target identity (2).

## 2. Elementary circle net for all base boundaries of a short dyadic anchor band

We need a slightly stronger elementary net to permit several neighboring ordinary residues \(h+jd\). Let \(m=2^H\), \(H\ge0\), and \(L\ge1\), put
\[
 Q=32m^3(L+1),\quad
 K_*=\lceil\log_2 Q\rceil+\lceil\log_2p\rceil+3,\quad
 t_*=(8m+4)Q+8mL+3.
\]
Assume \(p>Q\). Among \(K_*\) consecutive phases, some \(i\) has the following property: for its slope \(y=y_i\) and every initial intercept \(x\), the first \(t_*\) points \(\{x+u y\}\) have maximal circular gap at most the minimum spacing of the full base boundary set
\[
              \mathcal D(y)=
      \{-j y+\ell/m\bmod1:0\le j\le L,\ 0\le \ell<m\}.       \tag{6}
\]
These \(m(L+1)\) points are distinct because \(p>L\), \(p\) odd and \(m\) a power of two. We give the proof without any exponential-sum input.

First, a rational approximation \(a/q\) in lowest terms with \(0<\delta=|q y-a|<1/2\) gives a net of maximal gap at most \(\delta\) after at most \(\lceil1/\delta\rceil+4q\) orbit samples, from any intercept. Indeed the initial \(q\) points differ from the translated uniform \(q\)-mesh in circular distance at most \(\delta\), since \(|u(y-a/q)|<\delta\) for \(0\le u<q\). Their maximal gap is at most \(1/q+2\delta\). A shift of \(q\) positions translates these points by signed displacement \(\pm\delta\). Thus their translates by \(0,1,\ldots,\lceil1/(q\delta)+2\rceil\) such steps cover each original gap by successive points at distance \(\delta\) in the appropriate circle orientation up to the other endpoint. The enlarged set has maximal gap \(\le\delta\), and fits in the stated number of samples. This is valid also for \(q=1\).

Take the first available slope \(y_0\). If
\[
             \|q y_0\|\ge m/Q\qquad(1\le q\le m L),          \tag{7}
\]
then every gap between distinct points of (6) is at least \(1/Q\): for a difference \(h y_0+\ell/m\) with \(0<|h|\le L\), its circle norm is at least \(\|mh y_0\|/m\); for \(h=0\) and nonzero \(\ell\bmod m\) it is at least \(1/m\). By Dirichlet approximation choose a reduced fraction \(a/q\), \(1\le q\le Q\), with \(0<\delta=|q y_0-a|\le1/Q\) (reducing a fraction can only decrease this error). If
\[
                             \delta\ge\frac{1}{8m(L+q)},      \tag{8}
\]
the preceding \(q\)-step net gives the result at this first phase: its sample budget is at most \(8m(L+q)+4q+1\le t_*\), and its gap \(\le\delta\le1/Q\).

It remains either that (7) fails or that the above approximant has error below (8). In the first case a reduced approximant \(a/q\) with \(q\le mL\), error \(\delta<m/Q\), satisfies \(\delta<1/[8m(L+q)]\) by the definition \(Q=32m^3(L+1)\). Thus in both cases there is a reduced fraction \(a/q\), \(q\le Q<p\), with error
\[
                  0<\delta<\frac{1}{8m(L+q)} .
\]
Double the slope and the rational center until the denominator of the center is odd, \(q_0\le q\); at an even denominator step that denominator halves and its norm error \(\delta\) stays unchanged (the actual signed slope error doubles but is divided by the previous denominator). There are at most \(\lceil\log_2 Q\rceil\) such steps. The reduced rational center now has denominator coprime to \(m\). Continue doubling the slope and center until the norm error \(\delta_0\) first reaches \(1/[8m(L+q_0)]\), so
\[
 \frac{1}{8m(L+q_0)}
       \le\delta_0<\frac{1}{4m(L+q_0)} .                      \tag{9}
\]
The denominator stays odd and unchanged, and this takes at most \(\lceil\log_2 p\rceil+1\) further steps because the initial nonzero norm error is at least \(1/p\). All signed slope errors remain strictly below \(1/2\), so the stated doubling updates are exact modulo the circle endpoint. This selected slope fits among the \(K_*\) phases.

At this slope, write \(y_0'=a_0/q_0+e\pmod1\), \(|e|=\delta_0/q_0\). For a boundary difference \(h y_0'+\ell/m\), \(|h|\le L\), with distinct boundary endpoints, a nonzero rational-center difference has norm at least \(1/(m q_0)\), so its perturbed norm is at least
\[
                  \frac{1/m-L\delta_0}{q_0}\ge\delta_0
\]
by (9). If the rational-center difference is zero, coprimality \(\gcd(m,q_0)=1\) implies \(\ell=0\bmod m\) and \(q_0\mid h\), so \(h\ne0\) and the actual difference has norm \(|h|\delta_0/q_0\ge\delta_0\); there is no wrap of that small error because \(|h e|<1/2\). Thus the minimum base spacing in (6) is at least \(\delta_0\). The \(q_0\)-step net above fits the same sample budget \(t_*\), by the lower bound in (9), and proves the claim.

This lemma gives a linear sample budget for fixed \(H\), with an explicit constant of order \(2^{4H}\), and does not assume a distribution of the actual intercepts.

## 3. Actual cross-anchor prediction from bounded dyadic residue bands

Keep the actual endpoint hypotheses of (1), and use \(m,H,L,Q,K_*,t_*\) from §2. In addition to \(p>Q\), assume \(p>m(L+1)+c\) and \(t_*>m(L+1)+c\) (the latter automatically holds for fixed small \(c\), or use a larger sample budget). Suppose at a phase \(i\) selected by the elementary net of §2,
\[
 R_{i+ud+r}=C+\sum_{j=0}^{L}\sum_{h=0}^{H} a_{h,j} R_{i+(u+j)d+h}
              \quad(0\le u<t_*),\qquad C,a_{h,j}\in\mathbb Q .
                                                               \tag{10}
\]
Coefficients may be zero, so arbitrary subsets of the band are allowed. Then all coefficients and \(C\) are integers and the weighted dyadic aggregates satisfy
\[
 w_j=\sum_{h=0}^{H}2^h a_{h,j}=-b_j,\qquad
 b_j\in\mathbb Z_{\ge0},\qquad \sum_{j=0}^{L}b_j=c,
 \qquad
 C\equiv p s_i\left(ck+\sum_{j=0}^{L}j b_j\right)\pmod{p^2}.    \tag{11}
\]

Indeed at sample points \(z_u=\{x_i+u y_i\}\) the normalized base functions are \(\{2^h(z+j y_i)\}\), with slope \(2^h\) and downward jumps of 1 at exactly the \(2^h\) points \(-j y_i+\ell/2^h\), while the actual target is \(G(z)=\{-c z+c k y_i\}\) as before. Their total combined distinct boundaries are at most \(m(L+1)+c\), less than the distinct sample count \(\min(t_*,p)\). No boundary is sampled, by the same denominator argument (base denominators divide \(mp\), target denominators divide \(cp\), sample denominator is \(p^2\)). Two samples in one combined open arc force the affine difference to have slope zero.

By §2 each open arc of (6) has a sample, so choose one per arc and traverse them positively once. At each full base boundary \((j,\ell)\) in (6), the sum of coefficients belonging to downward jumps there must equal the negative of the number of target upward jumps encountered in that transition. Hence
\[
        \sum_{h:\ (m/2^h)\mid \ell} a_{h,j}=-b_{j,\ell}
                            \in\mathbb Z_{\le0}.               \tag{12}
\]
Every \(b_{j,\ell}\) is a nonnegative integer, and the sum over all \(j,\ell\) is \(c\) because each target jump is counted exactly once. There are no coincident boundary positions for different \(j\)'s. For a fixed \(j\), using \(\ell\) of exact \(2\)-valuation \(0,1,\ldots,H-1\), and then \(\ell=0\), successively gives the integer partial sums \(a_{H,j},a_{H,j}+a_{H-1,j},\ldots,\sum_h a_{h,j}\). Their differences show that each individual coefficient is integer. (For \(H=0\) only the \(\ell=0\) case is needed.) Sum (12) over \(\ell\): each \(h\) appears \(2^h\) times, so the weighted aggregate is \(-\sum_\ell b_{j,\ell}\), proving the stated nonpositive integers \(w_j=-b_j\). Unlike in §1, individual coefficients need not be nonpositive. The constant is integer by the original equation. Finally, reduce (10) modulo \(p^2\):
\[
 R_{i+(u+j)d+h}\equiv2^h R_{i+ud}+2^h j p s_i\bmod p^2.
\]
Together with (1), (2), and the weighted aggregates, this is exactly the congruence in (11).

In particular under (5), this **prohibits every homogeneous predictor** (10) at the selected phase, and every common-coefficient affine predictor of this form holding on \(K_*+1\) consecutive starting phases. In the latter case choose the good phase among the first \(K_*\); the same reduction at the next phase doubles \(s_i\bmod p\), so the positive integer \(ck+\sum_j j b_j\le c(k+L)<p\) would have to be divisible by \(p\). All needed remainder positions fit if the predictor on the common-phase rectangle is within a true interval of length at least
\[
                   K_*+1+(t_*-1)d+\max(r,\ H+Ld).
\]
For the homogeneous predictor at a specified good phase only its own sample positions need exist. In actual dyads \(X<n\le2X\), \(p>X\), for fixed positive \(c\) with large \(d\), condition (5) is automatic if \(1\le L\le k\), because \(c(k+L)\le2cn/d\le4cX/d<p\) for \(d\ge4c\). The length and good-phase requirements still matter and are not asserted when the grid does not fit.

This is a coefficient and arithmetic obstruction for genuine cross-anchor predictors on actual ordinary prime squares, with fixed dyadic-band width permitting a linear number of tame-grid taps in the available length. It does not claim that a generic actual cofactor admits such predictors, or control arbitrary high-complexity ordinary singleton owners. The case of small tame-step length has no nontrivial large-grid consequence.

## Exact finite consistency checks

The elementary dyadic-band circle net of §2 was tested by exact modular integer arithmetic at \(H=0,1,2,3\), sample parameters \(L=1,3,4,8\), and primes from 10,007 to 1,000,003. Across 182 initial-slope cases, all exact maximal sample gaps were at most the exact minimum boundary spacing in (6), including 156 cases in which the sample length was shorter than the prime period. The branches comprised 62 direct Dirichlet nets, 69 small-denominator failures of (7), and 51 tiny-Dirichlet errors; the adjustment algorithm performed 43 denominator halvings and 1,042 further doublings, including 485 wraps through the circle endpoint, and the largest selected-phase offset was 14. The net and spacing were computed on the integer grids of denominators \(p\) and \(mp\), respectively.

For the actual affine predictor of §1 there are nontrivial consistent one-phase examples, as the theorem permits. We checked \(c=3\), \(L=2\), \(t=9\) at eight actual contacts with
\[
\begin{array}{r|r|r}
p&n&k=\lfloor n/d\rfloor\\\hline
131&2347&18\\
139&5492&39\\
173&3209&18\\
307&8304&81\\
317&15259&48\\
367&5625&30\\
563&13737&24\\
577&3489&24
\end{array}
\]
using canonical initial remainder \(1\). In each actual prefix there was a good phase on which the sum of the target and the three base remainder columns at taps \(0,d,2d\) was constant \(C\). The coefficient sum and exact congruence (4) hold in each. In every example the next consecutive phase's sum was either nonconstant or a different constant, as asserted under (5). For instance \(p=131,d=130,r=7,k=18,n=2347\) has such a phase at \(i=15\), with \(s_i=44\), giving \(C=36811\); the next phase's three-tap sum plus target is constantly \(39300\), rather than \(36811\). Neither constant is zero.

The full dyadic-band assertion was also checked at \(H=1\), \(L=1,2,3\) on 12 actual contacts at primes \(100109,100189,100207,100267,100279\) (with repetitions at different \(L\)). Their exact \(d,r,k\) were obtained by solving the tame discrete logarithm and then the ordinary linear lift modulo \(p^2\); exact modular powering verified each \(2^n+3\equiv0\bmod p^2\), with \(n\) between \(619774922\) and \(2406515414\). All tested contacts had \(3(k+L)<p\) and enough canonical prefix length for the displayed rectangle. At the selected phases the augmented matrix with constant, all \(2(L+1)\) base remainder columns and the actual target remainder column had rank \(2(L+1)+2\) modulo a tested prime (65537 or 1000003). Thus no affine predictor even on that single phase existed in these band examples. All these consistency checks use exact integer modular remainders, not numerical approximations, and are not used in the general proof.

### Removing the compulsory repeated tame factors still does not allow a short dyadic-band representation of the actual anchor

There is an algebraic strengthening when the actual matching block has a stable cyclotomic characteristic. In the setting of (1), assume \(c\) is not a positive power of two. Let \(Q_0,Q_1\) partition a monic cyclotomic polynomial
\[
     Q(T)=\prod_m\Phi_m(T)^{b_m}=Q_0(T)Q_1(T)
\]
into the factors with \(m\mid d\) and \(m\nmid d\), respectively. Write \(s_Q=\deg Q\), assume \(b_d\ge2\), and put \(a=\max_{m\mid d}b_m\ge2\). Suppose a block of \(W\) consecutive genuine canonical remainders is annihilated by \(Q(S)\) at every valid recurrence window, and the \(W-1\) associated true binary bits match a stable sequence whose **exact minimal characteristic** is \(Q\). These are the stable low-rank cyclotomic circumstances in [the Mahler-saturated actual rank theorem](shifted-power-mahler-saturated-local-rank.md), whenever its canonical remainder annihilation and stable matching interval are used.

For integers \(H\ge0,L\ge1\), put
\[
 \begin{split}
 m&=2^H,\qquad M=m(L+1)+c,\qquad
 Q_* =128(a+2)m^2M,\\
 D_*&=32(a+2)(M+m Q_*),\\
 K&=\lceil\log_2 Q_*\rceil+\lceil\log_2p\rceil+3,\qquad
 t=2D_*+(a+6)Q_*+(4c+3)(a-1)+5,\qquad P_0=\max(K,s_Q+1).
 \end{split}
\]
Assume the concrete conditions
\[
 p>Q_*,\qquad 2H<\varphi(d),\qquad
 W\ge P_0+(t-1)d+\max(r,H+Ld).                                \tag{13}
\]
Then **there is no rational dyadic-band polynomial**
\[
         A_*(T)=\sum_{j=0}^{L}\sum_{h=0}^{H} a_{h,j}T^{h+jd}
                  \quad\text{with}\quad Q_1\mid(T^r-A_*(T)).
                                                               \tag{14}
\]
In other words even after removing every compulsory tame-periodic factor, the action of the actual residue anchor \(r\) on the remaining exact characteristic cannot be represented by this short band. Unlike the first cross-anchor statements, we do not assume a predictor on the unmodified bit or remainder words; polynomial discrepancies from all the repeated tame factors are allowed. The size conditions are intentionally explicit, and may be restrictive when the tame grid is short or multiplicities large.

#### 4a. A two-return elementary net with controlled small displacement

Use the proof of §2 with \(Q_*\) in place of \(Q\), and with its adjustment threshold \(1/[8m(L+q)]\) replaced by
\[
                    \delta_*(q)=\frac1{32(a+2)(M+m q)} .
\]
The same proof gives, at some phase among \(K\) consecutive starts, a reduced rational center \(u/q\), \(q\le Q_*<p\), signed approximation error \(\epsilon=q y-u\ne0\) and \(\delta=|\epsilon|\), satisfying
\[
 \frac1{D_*}\le\delta\le\frac1{16(a+2)M},
 \qquad \delta\le1/q,\qquad
 \delta\le\text{minimum spacing of }\mathcal D(y).            \tag{15}
\]
For clarity, the details of the changed constants are as follows. The no-small-denominator case of §2 takes \(\|v y\|\ge m/Q_*\) for \(1\le v\le mL\), so the boundary spacing is at least \(1/Q_*\). Dirichlet supplies a reduced center with \(\delta\le1/Q_*\); if above \(\delta_*(q)\) we keep it. In the other case a small denominator \(q\le mL\) gives \(\delta<m/Q_*\). Since \(M+m q\le (m+1)M\le2mM\) here, this is below \(\delta_*(q)\). A below-threshold Dirichlet or small-denominator approximant can therefore be adjusted by removing the even part of \(q\) via doubling and then doubling until its error first reaches \(\delta_*(q)\), with odd reduced \(q\) fixed during the latter adjustment. The final error is below \(2\delta_*(q)\). The same rational-center separation proof as in §2 works because \(\delta(L+q)\le1/m\), and the case of zero rational-center difference has \(q\mid h\), \(\ell=0\bmod m\) by oddness, with actual nonzero gap at least \(\delta\). All shifts fit \(K\). This proves (15). The \(q\)-step drift net already proved then gives a maximal gap \(\le\delta\) among at most \(D_*+4Q_*+1\) initial sample points from any intercept.

There is also a positive return lag \(q''\le1/\delta+q\) whose signed displacement is of sign opposite to \(\epsilon\), of nonzero absolute value \(\le\delta\). For \(q>1\), choose \(1\le v<q\) and integer \(b\) with \(u v-b q=-\operatorname{sgn}(\epsilon)\), using coprimality of the reduced center. Then
\[
               v y-b=\frac{v\epsilon-\operatorname{sgn}(\epsilon)}q
\]
has the opposite sign and absolute value at most \(1/q\), since \(v\delta<1\) by (15). Add a nonnegative integer multiple of \(q\) to the lag \(v\) and the same multiple of \(u\) to its center numerator, stopping while the displacement is still of the opposite sign but its absolute value is at most \(\delta\) (if the next would be exactly zero, use the previous one). The resulting lag has the stated bound because each increment changes the error by \(\epsilon\). When \(q=1\), start instead with lag \(v=0\) and center integer \(b=\operatorname{sgn}(\epsilon)\), of opposite error \(-\operatorname{sgn}(\epsilon)\), and do exactly the same addition; the resulting lag is positive since \(\delta<1/2\). Denote the two opposite signed nonzero displacements by \(\epsilon,\eta\).

Finally the combined base and actual target boundary set has at most \(M\) points, so at least one open arc has length at least \(1/M\). From the initial drift net select a sample in that arc with both endpoint distances greater than \((a+2)\delta\); such an inner open arc has length at least \(1/M-2(a+2)\delta>\delta\) by (15). The subsequent samples at that initial index \(u_0+v q\), \(v=0,1,\ldots,a\), and at \(u_0+q''\) all stay strictly in the same combined arc. Their indices are below the displayed \(t\): the first sample is from the first \(D_*+4Q_*+1\), and the added lag is at most \(aQ_*\) or \(D_*+Q_*\); the chosen bound for \(t\) overbounds both. All needed orbit points and complete combined boundaries fit these phase windows by (13).

#### 4b. A finite polynomial discrepancy must be constant at the good phase

Suppose (14) holds, and form the genuine remainder discrepancy
\[
      Z_i=R_{i+r}-\sum_{j,h}a_{h,j}R_{i+jd+h}.
\]
Since \(Q_0\mid(T^d-1)^a\) and \(\gcd(Q_0,Q_1)=1\), the polynomial \((T^d-1)^a(T^r-A_*(T))\) is a multiple of \(Q\). Thus for every one of the first \(P_0\) consecutive phase starts, the discrepancy \(Z_{i+ud}/p^2\), \(0\le u<t\), agrees with a real polynomial in \(u\) of degree at most \(a-1\), by exact finite differences. All valid differences are available by the width (13): at most \((t-1)d+\max(r,H+Ld)\) after the phase start. We write this polynomial as \(P_i(u)\).

Choose the good phase from §4a. On its orbit samples \(z_u=\{x_i+u y_i\}\), the same normalized discrepancy is a sawtooth combination
\[
 F(z_u)=\{-c z_u+c k y_i\}
                 -\sum_{j,h} a_{h,j}\{2^h(z_u+j y_i)\}.
\]
On each combined boundary arc this has the same slope \(S=-c-\sum_{j,h}2^h a_{h,j}\), with possibly different intercepts. In the large arc of §4a, its values at \(u_0+v q\), \(v=0,\ldots,a\), are affine in \(v\) with slope \(S\epsilon\). Since \(P_i\) has degree \(\le a-1\), comparison at those distinct arguments forces \(P_i\) to be globally affine, say with slope \(b\). The two opposite returns staying within that same arc then give
\[
                            b q=S\epsilon,\qquad b q''=S\eta .
\]
Both lags are positive, but \(\epsilon,\eta\ne0\) have opposite signs, so \(b=S=0\). Hence \(P_i\) is constant and the same discrepancy is zero-slope on every combined arc.

The drift net of §4a hits every open base arc, for the same denominator endpoint reason as §3. The jump comparison (12) therefore applies with this constant discrepancy in place of the predictor's affine constant. It shows all \(a_{h,j}\) are integers and
\[
                 \sum_{h,j}2^ha_{h,j}=-c,\qquad
                 \sum_{h,j}|a_{h,j}|\le2c .                   \tag{16}
\]
For the second assertion take for each \(j\) the cumulative sums \(v_{h,j}=\sum_{h'\ge h}a_{h',j}\) from distinct dyadic valuation-class boundaries in (12) (including \(\ell=0\) for the last class). Each is the negative of a nonnegative target-jump count and all these selected counts sum to at most the total \(c\). Since \(a_{h,j}=v_{h,j}-v_{h+1,j}\) with \(v_{H+1,j}=0\), their absolute values sum to at most twice that selected count. This proves (16).

#### 4c. Constancy propagates to all consecutive phases; the actual shift gives an impossible tame-root polynomial

For adjacent phase starts the true remainder relation \(R_{\ell+1}=2R_\ell-p^2 a_\ell^{\rm bit}\) implies
\[
           Z_{i+1+ud}=2 Z_{i+ud}-p^2 E_{i+ud},
\quad E_{i+ud}=a_{i+ud+r}^{\rm bit}
                       -\sum_{h,j}a_{h,j}a_{i+ud+jd+h}^{\rm bit}.
\]
All \(E\)'s are integers by (16), of absolute value at most \(1+2c\). By the polynomial property for both phases, \(E_{i+ud}\) agrees with a polynomial of degree at most \(a-1\) for \(0\le u<t\). If one of the phases has constant discrepancy, this integer polynomial must be constant too: a nonconstant degree-\(\le a-1\) real polynomial takes each one of the at most \(4c+3\) integer values in this range at most \(a-1\) times, whereas \(t>(4c+3)(a-1)\). Thus both phase discrepancies are constant. The same argument works backward. Starting at the good phase, constancy therefore propagates throughout the \(P_0\) consecutive phases, all using fits guaranteed by (13).

It follows that \(\Delta_d Z_i=0\) for those \(P_0\ge s_Q+1\) consecutive starts. For \(F_*(T)=(T^d-1)(T^r-A_*(T))\), the true remainder relation then gives \(F_*(S)a^{\rm bit}_i=0\) for at least \(s_Q\) consecutive associated stable bit starts, on valid windows. The stable sequence with characteristic \(Q\) has its transformed sequence \(F_*(S)a^{\rm bit}\) annihilated by \(Q\); \(s_Q\) consecutive zeros force it identically zero forward (and backward since \(Q(0)\ne0\)). By the stated minimality of \(Q\), \(Q\mid F_*\).

But \(\Phi_d^2\mid Q\), whereas \(\Phi_d\) occurs only once in \(T^d-1\) over characteristic zero. Thus for every primitive \(d\)-th root \(\zeta\),
\[
        \zeta^r=A_*(\zeta)=A(\zeta),\qquad
      A(T)=\sum_{h=0}^{H}\left(\sum_j a_{h,j}\right)T^h,\qquad A(2)=-c
\]
by (16) and \(\zeta^d=1\). The polynomial \(A\) is rational real and \(|A(\zeta)|=1\). Consequently \(T^H(A(T)A(T^{-1})-1)\) is a rational polynomial of degree at most \(2H<\varphi(d)\) vanishing at \(\zeta\); it must be identically zero. The Laurent identity implies \(A(T)=\pm T^\ell\): if the lowest and highest nonzero coefficient degrees were distinct, their nonzero product would be the sole coefficient at the extreme positive exponent of \(A(T)A(T^{-1})\). The single remaining coefficient has square 1. But then \(A(2)=\pm2^\ell\ne-c\) since positive \(c\) is not a power of 2. This final contradiction proves (14)'s exclusion.

#### 4d. A sufficient algebraic condition that would have forced the prohibited predictor

For clarity this obstruction can be formulated purely as an effective capacity of the complementary spectrum \(Q_1\). Let \(f\) be the maximum number of distinct roots \(\lambda\) of \(Q_1\) in any fiber \(\lambda^d=\xi\), and let \(s_{1,d}\) be the degree of its \(d\)-power characteristic (sum of the maximum multiplicity in each fiber). If \(Q_1=1\), take both counts zero. Whenever \(H+1\ge f\) and \(L+1\ge s_{1,d}\), there exists a rational polynomial \(A_*\) of the band form in (14).

Here is an algebraic proof, including repeated roots. At a fixed nonzero fiber value \(\xi\), take the distinct roots \(\lambda_i\) with multiplicities \(b_i\), and let \(b=\max b_i\). In the local truncated ring \(\mathbb C[S]/(S-\xi)^b\), the branch of \(T\) near \(\lambda_i\) with \(T^d=S\) has Taylor expansion \(\lambda_i(1+(S-\xi)/\xi)^{1/d}\); all roots are nonzero. The first \(f_\xi\) powers of \(T\), \(0,\ldots,f_\xi-1\), evaluated on these branches form a square matrix whose constant matrix at \(S=\xi\) is the Vandermonde on the distinct \(\lambda_i\)'s, hence invertible in the truncated ring. They therefore span any desired vector of Taylor jets, in particular those of \(T^r\); enforcing jets up to the maximum multiplicity suffices for all individual branches. Apply the polynomial Chinese remainder theorem in \(S\) to these solutions at all distinct fiber values, using polynomials of degree less than \(\sum_\xi \max b_i=s_{1,d}\) and zero-padding the h-coefficients as necessary. Substitution \(S=T^d\) gives a complex band polynomial representing \(T^r\bmod Q_1\). Its existence is a consistent linear system with rational coefficients and right-hand side (division remainders modulo the rational polynomial \(Q_1\)), so rational Gaussian elimination gives a rational solution in the same band. This proves the sufficiency.

Thus the exact low-rank characteristic of an actual ordinary positive shift not a power of two cannot simultaneously have small complementary power-fibers and small collapsed complementary dimension in the explicit window regime (13). More generally (14) rules out a special short representation of the actual residue anchor even if the full complementary dimension is larger. These are genuine endpoint-sensitive structural restrictions, beyond a rank bound for an arbitrary rotation. They do not provide such a short representation for a generic characteristic, and do not exclude unrestricted singleton square owners or prove fixed-shift squarefree infinitude.

For example, if the non-tame complement \(Q_1\) is squarefree, let \(\ell\) be the lcm of its cyclotomic indices (use \(\ell=1\) for the empty complement). Under all the same hypotheses (13), there cannot be any \(0\le h\le H,\ 0\le j\le L\) with \(r\equiv h+jd\bmod\ell\). Otherwise the single monomial \(A_*(T)=T^{h+jd}\) agrees with \(T^r\) at every root of \(Q_1\), giving exactly (14) by squarefreeness. This is a concrete \(r\)-dependent congruence restriction even if the complementary spectrum has large dimension. For a repeated complement a congruence of root values alone need not give the needed multiplicities; one must instead verify the proper polynomial division (14), for example by the preceding Hermite construction.

#### Exact consistency checks for the polynomial-discrepancy and algebraic strengthening

The two-return construction of §4a was checked independently in 70 exact rational-slope cases for \(H=0,1,2\), \(L=1,3\), \(a=2,3,4\) at primes \(1{,}000{,}003\) and \(10{,}000{,}019\). These included 30 direct nets, 22 small-denominator and 18 tiny-Dirichlet adjustments, 40 positive and 30 negative first signed return displacements, and 42 cases with total sample length shorter than the prime period. The largest opposite return lag observed was 367,542 and the largest phase offset 15. The exact combined boundary arcs, a sample with the required margin, all \(a+1\) of its same-arc \(q\)-return positions and the opposite return position were verified on integer grids.

For actual canonical \(+3\) contacts at \(p=2000093,2000113,2000143,2000147,2000221\), the tame discrete logarithms and exact ordinary lifts gave row indices
\[
 2016281637435,\quad829698353611,\quad1963178476074,\quad
 3937235101915,\quad3944939111570,
\]
respectively; modular powering verified each contact. For \(H=0,L=1,a=2\) the sample budget is \(t=677140\); all these actual canonical remainder windows fit. In the selected direct-net phase 0 the five columns with entries \(1,u,R_{ud},R_{(u+1)d},R_{ud+r}\) already had full rank 5 modulo 65537 within the first 5 to 23 rows in every example. Thus an affine-in-\(u\) discrepancy predictor is impossible there. These examples do not assert that the binary words have a low-rank stable characteristic.

Finally the complementary fiber-span assertion of §4d was tested independently by exact polynomial arithmetic on 389 small products \(Q_1\) of cyclotomic factors with no index dividing \(d\), including 329 with repeated factors and 152 with collided power fibers, with maximal fiber size 8 and maximal degree 138. For every test the monomials \(T^{h+jd}\), \(0\le h<f,\ 0\le j<s_{1,d}\), reduced modulo \(Q_1\) to a spanning matrix of full rank modulo \(1{,}000{,}003\). This supplies an exact rational spanning certificate in these examples. These finite checks are supplementary, not assumptions in the proof.
