# A positive-density theorem for non-Wolstenholme primes

*AI-assisted proof note. This is a separate Bernoulli-number result, not a solution of the fixed-shift questions in Erdős #1102.*

The primes \(p>5\) for which \(p\) does **not** divide the numerator of \(B_{p-3}\) have lower relative natural density greater than **25.375%**, and lower relative prime-harmonic density greater than **35.79%**. We use [Bachmann's Wolstenholme matrix](https://arxiv.org/html/2612.09531v1), extending the rank estimates at primes below its original pole-free range and proving extra divisibility in both prime types. No \(abc\) or Riemann hypothesis is used.


**Application to Latin squares.** Let \(D_{2p}=[\prod_{i,j}x_{ij}]\det(X)^{2p}\) for a \(2p\times2p\) matrix of indeterminates. [Juenemann's Theorem 1.1](https://hexagonmath.org/2612.00719v2) gives \(v_p(D_{2p})=6\) exactly when \(p\ge7\) is non-Wolstenholme (among primes \(p\ge7\)). Consequently, the same lower proportions apply to the primes for which the difference between the even and odd Latin-square counts at order \(2p\) is divisible by \(p^6\) but not by \(p^7\). In particular, these orders satisfy the Alon–Tarsi conjecture.

## Matrix, scaling, and nonvanishing

Call a prime Wolstenholme if \(p\mid\operatorname{num}(B_{p-3})\). For \(1\le a,b\le m\) and \(r,s\in\{1,2\}\), Bachmann uses
\[
 E_{a,r}(t)=(t+a)^{-r}+(-1)^r(t-a)^{-r},\qquad
 O_{b,s}(t)=(t+b)^{-s}-(-1)^s(t-b)^{-s}.
\]
Apply the linear functional \(O_{a,k}\mapsto F_{a,k}(1/3)-F_{a,k}(1/4)\) to the odd partial-fraction expansion of \(E_{a,r}O_{b,s}\), with \(F_{a,k}(x)=\sum_{j=1-a}^{a}|j-x|^{-k}\). This defines \(K_m\). Bachmann's row and column scalers \(L(\max(m+a,4a))^r\) and their column analogues make the integer matrix \(A_m\), and give \(\log|\det A_m|\le (13+o(1))m^2\). The same upper bound applies if the last row and column of order 2 are omitted. Put \(S_p=(p/4,p/3)\cap\mathbb Z\).

We may calibrate at **any** sufficiently large Wolstenholme prime \(q\): put \(D=|S_q|\) and \(m=\lceil D/2\rceil\), omitting the last row and column of order 2 if \(D\) is odd. Here \(q=24m+O(1)\). Bachmann's interval identity, valid at this \(q>6m\), factors the remaining \(D\times D\) matrix into the two evaluation matrices on \(S_q\). Both are invertible: a relation among either the even or odd functions would give \(2D\) distinct zeros on \(S_q\) and its reflection. The common denominator has degree \(2D\), and the numerator has strictly smaller degree. Vanishing of all principal parts would force the relation trivial. Thus the integer determinant for this calibration is nonzero.

## First local rank calculation

Take \(p>24m/23\), ignoring finitely many fixed primes. Since \(p>m\), normalization by \(p^r\) on a scaled row and \(p^s\) on a scaled column replaces Bachmann's factors up to \(p\)-adic units. A node \(a\) is scaled exactly when \(\max(m+a,4a)\ge p\). Unscaled nodes are called safe; they satisfy \(a<p/4\) and \(a<p-m\). On safe nodes the argument of Bachmann's interval identity applies with this smaller maximum index. Thus for a Wolstenholme prime the safe block is a sum of rank-one matrices \(E(t)O(t)^T\) for \(t\in S_p\). The same identity at an arbitrary prime has the cubic correction only in the mixed-order entries at each common node. Indeed \(\sum_{t\in S_p}t^{-3}=5 B_{p-3}\bmod p\), and comparison at infinity cancels the total simple-pole term; even orders cancel by reflection.

For a scaled node \(a\), let \(U^a_k\) be the leading value of \(p^k(F_{a,k}(1/3)-F_{a,k}(1/4))\bmod p\). As \(a/p\) passes through the following intervals it is:
\[
\begin{array}{c|c|c}
\text{type}&a/p&U_k\\
0&(0,1/4)&0\\
I&(1/4,1/3)&-4^k\\
II&(1/3,2/3)&3^k-4^k\\
III&(2/3,3/4)&3^k+(3/2)^k-4^k\\
IV&(3/4,1)&3^k+(3/2)^k-4^k-(4/3)^k .
\end{array}
\]
Indeed the only leading endpoint terms have \(|dj-1|=lp\); at \(d=3\) the possible \(l\)'s are 1 and 2, and at \(d=4\) they are 1 and 3, admitted when \(lp<da\). One sign is admissible in each case. For a single unaliased scaled node its diagonal block is \(D_a=(U^a_{r+s})\). Its links to the safe block factor as the row vector \(-U^a O(a)^T\) and the column vector \(E(a)(U^a)^T\) where \(U^a=(U^a_1,U^a_2)^T\); all other scaled blocks vanish except aliases. These formulas follow by taking the highest pole order \(r\) or \(s\) at the scaled node and evaluating the regular factor there.

At an unaliased type I node, \(D_a=-uu^T\) for \(u=(4,16)^T\). Its rank-one pivot subtracts exactly the \(E(a)O(a)^T\) summand from the safe block. At an unaliased type II node, \(D_a=vv^T-uu^T\) for \(v=(3,9)^T\); the external scalar vanishes since \((v-u)^TD_a^{-1}(v-u)=0\). Types III and IV cannot be unaliased in this range: \(b=p-a\) is another scaled index below \(m\).

The only aliases are \(a+b=p\). For the top-right block of an alias pair, partial fractions give
\[
 F_{rs}=-\sum_{k=1}^r
 \binom{s+r-k-1}{r-k}U^a_k
 +\sum_{k=1}^s\binom{r+s-k-1}{s-k}U^b_k;
\]
the bottom-left block is \(-F^T\). To verify the signs, at \(t=-a\) write \(z=(t+a)/p\). The leading product is \(-(-1)^s z^{-r}(z-1)^{-s}\) after scaling. At 0 this gives the negative coefficients above, and at 1 conversion from the positive pole of \(O_{b,k}\) gives the positive coefficients. The paired column charge is \((U^a,U^b)\) and the row charge is \((-U^a,+U^b)\) relative to \(E(a),O(a)\), by evenness and oddness at \(b\equiv-a\bmod p\).

- A II–II pair has diagonal blocks \(D\) and offdiagonal blocks \(F=\left(\begin{smallmatrix}0&U_2\\-U_2&0\end{smallmatrix}\right)\). The matrices \(D\pm F\) have determinant \(-95\); the symmetric column charge and antisymmetric row charge give zero Schur correction.
- An I–III pair is invertible: the determinant is \(54625/16\). Its Schur correction is a scalar times \(E(a)O(a)^T\), where \(a\) is the lower type-I index, already in \(S_p\). It alters the weight of an existing Gram term, never creates another one.
- A 0–IV pair has block form \(\left(\begin{smallmatrix}0&F\\-F^T&D_b\end{smallmatrix}\right)\) with \(\det F=(U^b_1)^2\ne0\), since \(U^b_1=-5/6\). Its lower-right inverse block is zero, so its external correction vanishes.

Let \(i\) be the number of unaliased type-I nodes. Up to a bounded endpoint error, \(i/m\) equals \(0\) below \(p/m=4/3\), \(3(p/m)/4-1\) on \([4/3,3/2]\), \(p/(12m)\) on \([3/2,3]\), \(1-p/(4m)\) on \([3,4]\), and 0 above. After all unsafe pivots, the remaining Wolstenholme Gram has at most \(|S_p|-i\) terms. The unaliased type-I pivots contribute one rank each, all other unsafe coordinates two per node. Counting gives the Wolstenholme nullity lower bound \(m w(p/m)+O(1)\), where
\[
 w(x)=
 \begin{cases}
  23x/12-2 &24/23\le x\le3/2,\\
  7x/12 &3/2\le x\le3,\\
  2-x/12 &3\le x\le24,\\
  0&\text{otherwise}.
 \end{cases}
\]
For clarity, for \(3m/2<p<3m\) the rank is at most \(|S_p|+2(m-\lfloor p/3\rfloor)\). Between \(4m/3\) and \(3m/2\), add two rank units per I–III pair, of which \(m-2p/3+O(1)\). Below \(4m/3\) every unsafe node belongs to an alias pair and there are \(2m-p+O(1)\) unsafe nodes, giving rank at most \(|S_p|+2(2m-p)+O(1)\). Above \(3m\) the rank is at most \(|S_p|\).

## Divide both null directions before using the rank

The same first-rank bound still holds at Wolstenholme primes after dividing \(p\) out of one row and one column at each of the \(i\) nodes. This is what yields an extra valuation rather than merely a first-digit rank observation.

At an unaliased type-I node let \(t_a=a-p/4\). Its only \(p\)-polar contribution to the \(F\)-functional is \(-(4/p)^k\), exactly the value of the principal part of \(O_{a,k}\) at \(t_a\). In each scaled pair of rows replace the order-2 row by that row minus the unit multiple of the order-1 row which makes its scaled even function vanish at \(t_a\) **exactly**. Do the corresponding operation in the columns with the odd function. The exact coefficient is available since the order-1 scaled value is a unit. Both new directions are divisible by \(p\), and their crossing entry with any other such direction is divisible by \(p^2\): at their own site the full product vanishes, so its \(p\)-polar contribution is the negative of the analytic remainder at \(t_a\). The latter is \(p\)-integral before scaling because the node is unaliased. At any other site the corresponding factor is regular and carries the explicit row or column factor of \(p\). This also handles when both distinguished directions belong to the same node, leaving \(p^2\) from the two scalings. Divide the indicated rows and columns, accounting for \(2i\) powers of \(p\).

Here is the rank check after division. For safe indices and divided directions, partial-fraction coefficients are \(p\)-integral since the nodes involved are not aliased. In a divided direction at \(a\), the representing function has reduced order 1 (its remaining order-2 coefficient is divisible by \(p\)) and still vanishes at \(t_a\) exactly. For \(O_{a,k}\) at \(a\in S_p\), the boundary functional with its one polar term removed equals
\[
 \sum_{t\in S_p}\operatorname{FP}_{t} O_{a,k}
      -(1-(-1)^k)\sum_{t\in S_p}t^{-k}\pmod p ,
\]
where \(\operatorname{FP}_t\) uses the constant term at a pole and ordinary evaluation elsewhere. This is the same shift identity with the singular shifted summand deleted; the analytic term at \(t=a\) is restored in the finite part. By linearity this applies to products. For a divided direction with a pole site \(a\), the omitted polar contribution is minus its analytic remainder at \(t_a\), because the full product vanishes there. Modulo \(p\) this deletes the finite part at that site. Consequently at a Wolstenholme prime the safe-plus-divided block is the Gram sum with each divided direction's evaluation at its own pole set to zero.

The remaining order-1 pivot at each such \(a\) has diagonal leading value \(-16\); its cross entries are the ordinary rank-one evaluation links at \(a\), with zero in its own divided direction, so its Schur complement deletes exactly the indexed Gram summand there. Other unsafe pivots have the same scalar computations as before, now against the regular functions of the safe and divided block, and only I–III pairs can change a term of its existing Gram sum. The residual rank therefore gives the same \(w\) bound after division. At a non-Wolstenholme prime, the only extra bulk correction on the core block is supported on the safe nodes: a third-order pole vanishes in every reduced divided direction and no third-order term at distinct nonaliased core nodes occurs. At other unsafe blocks any such cubic correction is killed by the explicit \(p\)-powers, including aliases (the coefficient pole difference contributes at most \(p^{-(r+s-3)}\) against \(p^{r+s}\)). With \(s_0\) safe nodes the core dimension is \(2s_0+i\), while rank is at most \(|S_p|-i+2s_0\): this allows the entire safe cubic correction. Thus at every prime the further universal defect after division is at least \((2i-|S_p|)_+\). At a Wolstenholme prime the stronger \(w\) bound applies instead.

In an odd calibration only the last order-2 row and column were deleted. All of these transformations are local to one node and fix its order-1 row or column, so the arguments restrict to the corresponding minor with a bounded valuation loss. This accounts for at most \(O(1)\) in the prime-wise bounds.

## Extraction of the two densities

Write \(u(x)=i/m+O(1/m)\), with the piecewise formula above, and \(e(x)=(2u(x)-x/12)_+\) on the support of \(u\), zero otherwise. We have proved bounds \(m(w+2u)(p/m)+O(1)\) on the determinant valuation at Wolstenholme primes and \(m(2u+e)(p/m)+O(1)\) at other primes. Direct integration gives
\[
 \int w=945/46,\qquad \int u=5/12,\qquad
 \int e=81/238,\qquad
 \int(w+2u)-13=578/69.
\]
With \(q=24m+O(1)\) the calibrated Wolstenholme prime, put
\[
 v(t)=
 \begin{cases}
  23t-1&1/23\le t\le1/17,\\
  6t&1/17\le t\le1/7,\\
  1-t&1/7\le t\le1,\\
  0&\text{otherwise}.
 \end{cases}
 \qquad A=289/1656 .
\]
Then \(w(24t)-e(24t)=2v(t)\). The determinant bound and prime number theorem, subtracting the missing contribution at non-Wolstenholme primes, yield
\[
             \frac1q\sum_{\substack{p\le q\\p\ \mathrm{non\!-\!Wolstenholme}}}
                   v(p/q)\log p\ \ge A-o(1).
\]

For natural density let \(\delta\) be the lower density, equivalently the lower limit of the log-weighted ordinary count divided by \(X\). If there are finitely many Wolstenholme primes the claim is trivial. Otherwise the lower limit is attained along Wolstenholme-prime cutoffs: following the last such prime the fraction only increases. Pass to one such sequence \(q\) and a weak limit \(\rho(t)\,dt\) of \(q^{-1}\sum_{p\le q,\ p\ {\rm non-Wolstenholme}}\log p\,\delta_{p/q}\). The prime number theorem gives \(0\le\rho\le1\), \(\int_0^1\rho=\delta\), and the definition of lower density gives \(\int_0^t\rho\ge\delta t\) for every \(t\in[0,1]\). Thus \(\int v\rho\ge A\). Set \(\theta=669/1000,\ x_0=\theta/6\). On \([0,x_0]\), \(v-\theta\) is nonpositive and increasing. Integration by parts using the cumulative lower bound gives
\[
 A\le \delta\left(\theta+\int_0^{x_0}(v-\theta)\,dt\right)
               +\int_0^1(v-\theta)_+\,dt.
\]
Here
\[
 \int_0^{x_0}(v-\theta)\,dt =
  \tfrac12(1/17-1/23)(6/17)-3/289-\theta^2/12,
 \qquad
 \int_0^1(v-\theta)_+\,dt=\tfrac7{12}(6/7-\theta)^2 .
\]
Exact rational substitution gives \(\delta\ge15160944403/61486984629>0.246571\).


### A two-anchor improvement beyond one quarter

The one-anchor rational bound is \(\delta\ge15160944403/61486984629>0.24657\). We next use a second Wolstenholme prime when available. The details of the finite certificate are included to keep the stronger numerical constant checkable.

Suppose we have a preliminary lower bound \(\alpha\) for \(\delta\), and are testing the hypothesis \(\delta\le d\). Use the same subsequence of Wolstenholme cutoffs \(q\) attaining the lower limit and the same limiting density \(\rho\). Fix an interval \([a,b]\subset(0,1)\).
- If there is a Wolstenholme prime \(q'\in[aq,bq]\) along a subsequence, pass to \(q'/q\to s\in[a,b]\). The determinant inequality at \(q'\) gives \(\int_0^1 v(t/s)\rho(t)\,dt\ge As\). Combine this with the inequality at \(q\) using any \(\lambda\ge0\). For \(V(t)=v(t)+\lambda v(t/s)\) and any \(\theta\ge0\) the resulting inequalities require
\[
  0\le d\theta+\int_0^1(V-\theta)_+\,dt
       -\alpha\int_0^1(\theta-\max_{0\le x\le t}V(x))_+\,dt
       -A(1+\lambda s).
\]
Indeed the running-maximum expression is a nonincreasing minorant of the penalty \((\theta-V)_+\), so the cumulative inequality \(\int_0^t\rho\ge\alpha t\) bounds its integral against \(\rho\) from below.
- Otherwise, along a subsequence the entire interval \([aq,bq]\) has only non-Wolstenholme primes. Then \(\rho=1\) almost everywhere on \([a,b]\). Use \(V=v,\lambda=0\), count the exact penalty on \([a,b]\), and count the running-maximum penalty only on \([0,a]\), so the two regions are disjoint:
\[
 0\le d\theta+\int_0^1(v-\theta)_+\,dt
      -\int_a^b(\theta-v)_+\,dt
      -\alpha\int_0^a(\theta-\max_{0\le x\le t}v(x))_+\,dt-A.
\]

The [exact rational certificate](../code/non-wolstenholme-density-two-anchor-check.js) rules out both alternatives in two successive steps:
\[
\begin{array}{c|c|c|c|c}
 \alpha & d & a & b & \text{cells for the first alternative}\\ \hline
 0.24657&0.24950&0.08000&0.14300&6300\\
 0.24950&0.25002&0.08125&0.13975&5850 .
\end{array}
\]
Each cell has width \(10^{-5}\). It integrates the piecewise linear functions exactly at the cell midpoint with a specified rational \((\lambda,\theta)\). For fixed coefficients the entire first-alternative right-hand side is \(7\)-Lipschitz in \(s\) on these intervals: \(\max_t t|v'(t)|=23/17\), the dilation changes the positive-part integral in \(L^1\) by at most \(\lambda(23/17)|\Delta s|\), and the running maximum changes by at most \(\lambda(23/17)|\Delta s|/0.08\) in sup norm. Use \(\lambda\le1.1,\alpha\le1/4\) and the explicit last term \(A\lambda s\). The certificate adds \(7/(2\cdot10^5)\) to every midpoint result; all are still strictly negative. The no-second-anchor alternative is integrated directly and is strictly negative in both steps. This proves the stated lower natural density.


### Iterating forced intervals: a natural density above 25.325%

A failed second-anchor test at **all** points of a compact interval gives more than a single disjunction: it forces that interval to have \(\rho=1\) almost everywhere. Indeed if Wolstenholme primes on that scaled interval occurred along infinitely many of the chosen cutoffs, a further subsequence would have location tending to some \(s\) in the compact interval. The same weak limit then obeys the anchor inequality at \(s\), contradicting the test there. Thus eventually there is no Wolstenholme prime anywhere in that compact scaled interval, and the prime number theorem gives the asserted saturation. This lets us use each newly forced interval to test the next enlargement without changing the weak limit.

Use the already proved \(\alpha=0.25002\) and suppose \(\delta\le d=0.25325\). If \(I=[a,b]\) has been forced, let \(\rho_0=\rho-1_I\). Its cumulative function is at least
\[
 G(t)=\max_{0\le u\le t}\bigl(\alpha u-|I\cap[0,u]|\bigr).
\]
This uses the cumulative lower bound for \(\rho\), then monotonicity of the cumulative function for the nonnegative \(\rho_0\). The derivative of \(G\) is \(\alpha\) before \(a\) and after \(a+(b-a)/\alpha\), and is zero between; for no forced interval take \(G(t)=\alpha t\). Write \(V(t)=v(t)+\lambda v(t/s)\) with \(\lambda\ge0\), or just \(v(t)\) if no second anchor is tested. The anchor inequalities and every \(\theta\ge0\) imply
\[
 0\le d\theta+\int_0^1(V-\theta)_+
           -\int_I(\theta-V)_+
           -\int_0^1(\theta-\max_{0\le u\le t}V(u))_+\,dG(t)
           -A(1+\lambda s).
\]
Here the second penalty is exact on \(I\), and the remaining nonincreasing penalty is integrated against the lower cumulative bound of \(\rho_0\), not of \(\rho\). The formula is also valid without \(I\).

The [exact saturation certificate](../code/non-wolstenholme-natural-saturation-check.js) forces the following nested intervals; the endpoints in the table are divided by \(200000\). At each step only the part added to the preceding interval is tested against a possible second anchor, including its endpoints.
\[
\begin{array}{c|rr}
 &\text{left}&\text{right}\\\hline
 1&20650&21400\\
 2&19800&21800\\
 3&18950&22050\\
 4&18150&22400\\
 5&17500&22550\\
 6&16900&22600\\
 7&16300&22650\\
 8&15650&22700\\
 9&14850&22700\\
 10&13800&22700
\end{array}
\]
The certificate uses exact piecewise-linear integrals on midpoint cells of width \(1/200000\). Holding the two rational test parameters fixed on a cell, the displayed right-hand side is \(10\)-Lipschitz in \(s\) on the tested range. Indeed here \(s\ge0.06\), \(\lambda\le1.1\), and \(t|v'(t)|\le23/17\). The first two integral terms each change by at most \(\lambda(23/17)|\Delta s|\) in \(L^1\); the cumulative penalty changes by at most \(\alpha\lambda(23/17)|\Delta s|/0.06\). Add \(A\lambda|\Delta s|\) to get the asserted bound. The certificate includes the allowance \(10/(2\cdot200000)\), and all tested right-hand sides remain negative. Finally, with \(\lambda=0,\theta=0.692961\), the same exact bound on the tenth forced interval is
\[
                         -185268242906269/2463300000000000000<0,
\]
contradicting even the original anchor. Hence \(\delta>0.25325\). This argument uses no additional assumption on the set of Wolstenholme primes.

### Three-anchor rectangles: natural density above 25.37%

Set \(\alpha=.25325\) using the preceding certificate and suppose the lower density is at most \(\delta=.2537\). Use the same terminal-Wolstenholme limiting profile. For a finite union \(I\) of already forced intervals, the same \(G(t)=\max_{u\le t}(\alpha u-|I\cap[0,u]|)\) is piecewise affine. It has derivative \(\alpha\) in the gaps after the cumulative deficit catches up, and zero elsewhere. In the prefix penalty we may take the running infimum of \((\theta-V)_+\) only over earlier points outside \(I\): the minorant is integrated against the residual mass \(\rho-1_I\), which is supported off \(I\). Endpoints do not affect the integrals.

The single-anchor bound with \(I=[.057,.089]\) is strictly negative, so this interval cannot be all non-Wolstenholme in the limiting profile. In particular, along the same sequence of scales there is a Wolstenholme anchor \(s\) in this interval for all sufficiently large scales. We next test three anchors in the rectangle
\[
(s,t)\in[.057,.089]\times[.1065,.1185].
\]
There cannot be a Wolstenholme pair in it: the rectangle is certified strictly infeasible. If an anchor persisted in the second interval, compactness would supply a simultaneous limiting pair, including endpoints. The second interval is therefore all non-Wolstenholme in the profile. Starting there, thirteen successive two-anchor tests force the entire interval \([.067,.1185]\); the final single-anchor bound is again strictly negative.

To verify a whole cell using its vertices, apply interpolation to the **primal expression** for each feasible \(\rho\), with the same nonnegative anchor multipliers throughout the cell. Write \(z=1/s\) for one coordinate. The kernel \(v(xz)\) is a sum of hinges at \(xz=1/23,1/17,1/7,1\), with coefficients \(23,-17,-7,1\). The positive hinges lie below their vertex chords. For each negative hinge, \(0\le\rho\le1\) bounds the integrated error by the unweighted chord error. For \(c=1/17\) or \(1/7\), the integral \(\int_0^1(xz-c)_+\,dx=z/2-c+c^2/(2z)\) has second derivative \(c^2/z^3\). The benchmark term \(-A/z\) has second derivative \(-2A/z^3\). Thus the error above the chord on \([z_0,z_1]\), per unit multiplier, is at most
\[
\left(\frac{1/17+1/7}{8}+\frac A4\right)\frac{(z_1-z_0)^2}{z_0^3}.
\]
Summing over coordinates proves the rectangle bound. The [exact checker](../code/non-wolstenholme-natural-three-anchor-check.js) verifies 84 strictly negative corrected vertex bounds and both single-anchor contradictions using rational arithmetic. The prime-harmonic bound below uses a different certificate and is unchanged.

The same argument gives a slightly stronger bound of **25.375%**. Now use \(\alpha=.2537\) and \(\delta=.25375\). Single-anchor tests separately force some Wolstenholme support in each of \([.053,.079]\) and \([.061,.092]\). Their respective rectangle tests force all-ordinary intervals \([.1065,.113]\) and \([.113,.1198]\). Start the two-anchor cascade on the union of these adjacent intervals. After fifteen stages it has forced \([.066,.1198]\), where the final single-anchor test is strictly negative. The [second exact checker](../code/non-wolstenholme-natural-overlapping-seeds-check.js) verifies 172 strictly negative corrected vertices, the two required early anchors, and the final contradiction. This step uses the previously certified 25.37% bound, not the numerical result of an unconstrained optimization.

### Logarithmic density by a positive Fourier correction

Write \(L=\log X\), \(k(u)=e^{-u}v(e^{-u})\) for \(u\ge0\), and \(k(u)=0\) for \(u<0\). Its support is \([0,\log23]\), and \(K=\int k=\int v=1152/2737\). At each Wolstenholme prime \(q\), multiply the weighted prime inequality by \((\log q)/q\) and sum through \(X\). In the resulting double sum, each summand at \(p\) non-Wolstenholme and \(q\) Wolstenholme has kernel \(k(\log q-\log p)\), with prime masses \((\log p)/p\) and \((\log q)/q\).

Here is a precise passage to log densities. Fix a small bin width \(h>0\) and replace each log-bin's prime masses by the uniform density on that bin, keeping the two prime types separate. By the prime number theorem the combined bin density tends to 1 as the bin index tends to infinity, for fixed \(h\). Replacing the two bin densities by \(\rho\) and \(1-\rho\), with \(0\le\rho\le1\), thus changes their total mass by \(o_h(L)\) and the double sum by \(o_h(L)\), since \(k\) is bounded with fixed compact support. Moving a prime mass within its own bin changes the kernel by \(O(h)\), with total affected double mass \(O(L)\). Therefore replacement incurs \(O(hL)+o_h(L)\). The initial and final incomplete bins give only a bounded contribution. We may let \(X\to\infty\) first and then \(h\to0\).

Write \(\bar\rho=L^{-1}\int_0^L\rho\) and \(g=\rho-\bar\rho\) on \([0,L]\), extended by zero. The symmetric quadratic kernel \(k(|u|)/2\) has cosine transform \(C(\omega)=\int_0^{\log23}k(u)\cos(\omega u)\,du\). The [rational Fourier certificate](../code/non-wolstenholme-kernel-fourier-check.js) gives
\[
                            C(\omega)\ge-\beta,\qquad \beta=0.07746.
\]
It checks 1,201 grid values on \([0,6]\) by elementary interval estimates and uses \(|C''|\le K(\log23)^2<4.2\) between grid points. Beyond 6, two integrations by parts give \(|C(\omega)|\le(9/4+2/7+2/17)/\omega^2<0.075\). In this estimate the three derivative jumps occur at \(\log7,\log17,\log23\); on the first segment the derivative has one turning point at \(\log4\).

The constant part of the quadratic form contributes \(K\bar\rho^2L+O(1)\); its cross term with \(g\) is \(O(1)\) since \(g\) has integral zero and the kernel sees a boundary only within its fixed support distance. Plancherel bounds the remaining quadratic form below by \(-\beta\int g^2\ge-\beta L\bar\rho(1-\bar\rho)\). On the other hand the linear term obtained by allowing all primes \(q\) once \(p\) has been fixed is at most \(KL\bar\rho\). The summed Wolstenholme inequalities give, along any limit of \(\bar\rho\),
\[
              A(1-\bar\rho)\le (K+\beta)\bar\rho(1-\bar\rho).
\]
If the limit is not 1, divide by \(1-\bar\rho\). The lower relative log-prime-harmonic density is therefore at least \(A/(K+\beta)=0.35018326\ldots\). Partial summation preserves the same lower bound for the reciprocal-prime weights \(1/p\).


#### Improvement from a shifted Fourier correction

The [shifted Fourier certificate](../code/non-wolstenholme-shifted-fourier-check.js) proves
\[
 C(\omega)\ge-\beta+\gamma(2+2\cos(\tau\omega)),
 \qquad \gamma=0.00997,\quad \tau=73/50.
\]
The residual is at least \(0.000015\) at all 1,801 grid nodes from 0 to 9, allowing for rounding (the computed minimum exceeds \(0.0000204\)). The argument uses 400 terms of the atanh series for logarithms and 120 sine/cosine terms, with fixed-point scale \(10^{60}\). The log-series tail is below \(10^{-30}\); all trigonometric arguments have magnitude below 29 and the Taylor tail is below \(30^{240}/240!<10^{-100}\). Even allowing \(120^2 e^{30}\) amplification for rounding in the trigonometric recurrence, the node error is below \(10^{-25}\). The residual second derivative is bounded by \(4.2+2\gamma\tau^2<4.3\), yielding interpolation loss at most \(0.0000134375\). Beyond 9 the earlier integration-by-parts bound gives residual at least \(\beta-4\gamma-2.654/81>0\).

Set \(m=\bar\rho\), \(V=\|g\|_2^2/L\) and \(E=\|g+g(\cdot+\tau)\|_2^2/L\). The Fourier bound gives the quadratic form per unit length at least \(Km^2-\beta V+\gamma E+o(1)\). The lagged product of the nonnegative \(\rho\) with its translate is nonnegative, so expanding \(g=\rho-m1_{[0,L]}\) gives \(\langle g,g(\cdot+\tau)\rangle/L\ge-m^2+O(1/L)\); only fixed-length boundary strips are lost. Thus \(E\ge 2(V-m^2)_+-o(1)\). The function \(-\beta V+2\gamma(V-m^2)_+\) is decreasing, and \(V\le m(1-m)\). The summed prime inequality now gives
\[
 A(1-m)\le (K+\beta)m(1-m)-2\gamma m(1-2m)_+
\]
along any limit of \(m\). For \(0\le m\le 1/2\) divide by \(1-m\). The right side \((K+\beta)m-2\gamma m(1-2m)/(1-m)\) is strictly increasing: the derivative of the subtracted rational factor before \(2\gamma\) is at most 1. The certificate verifies exactly that this expression at \(m=0.35654\) is less than \(A\). This proves the strict **35.654%** lower bound, also for reciprocal-prime weights by partial summation.


#### Four-shift improvement to 35.79%

Define \(J_{k,t}(\omega)=\sum_{h=1}^{k-1}(k-h)\cos(ht\omega)\). A sharper [exact Fourier certificate](../code/non-wolstenholme-four-shift-fourier-check.js) gives
\[
 C(\omega)\ge -B+\sum_i a_iJ_{k_i,t_i}(\omega),\qquad B=0.04996,
\]
with the following rational constants:
\[
 \begin{array}{c|c|r}
 k_i&t_i&a_i\\\hline
 2&55/40&0.01063594\\
 2&56/40&0.00520385\\
 2&62/40&0.00503962\\
 4&29/40&0.00201319\\
 4&30/40&0.00146108
 \end{array}
\]
For \(\omega\ge18\) the earlier \(2.654/\omega^2\) tail estimate proves the bound directly. In \([0,18]\) the residual second derivative is less than \(4.3\) in absolute value: the added contribution is less than \(0.081\). The certificate verifies a margin of at least \(0.000005\) at each point of the mesh of width \(1/400\); the interpolation loss is less than \(0.00000336\). It uses 650 atanh terms for logarithms and 155 Taylor terms for sine and cosine with fixed-point scale \(10^{80}\). All trigonometric arguments have magnitude below 57; the Taylor tail is bounded by \(57^{310}/310!<10^{-94}\), the log truncation by \(10^{-50}\), and the accumulated rounding error even with \(155^2e^{57}\) amplification is below \(10^{-49}\). The combined error is below \(10^{-40}\).

The extra improvement comes from applying positivity to **four translates at once**. For \(x_1,\dots,x_4\in[0,1]\),
\[
                          \sum_{i<j}x_ix_j\ge\sum_i x_i-1.
\]
The difference is affine in each variable separately, so its minimum is attained at a vertex; with \(j\) ones the difference is \(\binom{j}{2}-j+1\ge0\). Apply this pointwise to the four translates \(\rho(\cdot+jt)\), \(0\le j\le3\), taking \(\rho=0\) off the interval. For an individual pair only use nonnegativity. With \(S=\sum_i a_i\binom{k_i}{2}\), \(U=\sum_{k_i=4}a_i\), and \(m=\bar\rho\), Plancherel and the finite boundary contributions give the lower bound for the quadratic form per unit length
\[
           Km^2-Bm(1-m)-Sm^2+U(4m-1)-o(1).
\]
For example, the term from one \(k=4\) kernel is \(\sum_{i<j}\langle g(\cdot+it),g(\cdot+jt)\rangle/L\), which is at least \(4m-1-6m^2-o(1)\). Passing to a limit \(m\le1/2\) in the summed prime inequality and dividing by \(1-m\) gives
\[
                   A\le (K+B)m+\frac{Sm^2-U(4m-1)}{1-m}.
\]
The right side is strictly increasing on \([0,1/2]\), since its derivative is at least \(K+B-12U>0\). Exact rational arithmetic in the certificate shows that the right side at \(m=0.3579\) is strictly less than \(A\). Thus the lower harmonic density exceeds **35.79%**. The same window argument can be applied after translating the log-variable interval: the errors are uniform once the left endpoint and length are sufficiently large, since the double sum sees only fixed-length boundary strips and the log-bin prime number theorem is uniform past a threshold. In particular, for any \(\varepsilon>0\), all sufficiently high prime-log windows of sufficiently large log length have relative \(\log p/p\) density at least \(0.3579-\varepsilon\). The natural density bound is unchanged.

The local calculations may also be compared with the [exact modular certificate](../code/non-wolstenholme-alias-rank-check.js), which evaluates Bachmann's entries directly before performing the null-direction operations.
