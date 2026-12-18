# A positive-density theorem for non-Wolstenholme primes

*AI-assisted proof note. This is a separate Bernoulli-number result, not a solution of the fixed-shift questions in Erdős #1102.*

The primes \(p>5\) for which \(p\) does **not** divide the numerator of \(B_{p-3}\) have lower relative natural density greater than **24.6571%**, and lower relative prime-harmonic density greater than **29.31009%**. We use [Bachmann's Wolstenholme matrix](https://arxiv.org/html/2612.09531v1), extending the rank estimates at primes below its original pole-free range and proving extra divisibility in both prime types. No \(abc\) or Riemann hypothesis is used.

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

For prime-harmonic density, multiply the weighted inequality at each Wolstenholme prime \(q\le X\) by \(\log q/q\) and sum. Interchange the sums and upper-bound the inner sum over \(q\) by the sum over all primes. The prime number theorem on the fixed-ratio range \(p\le q\le23p\) gives
\[
 \sum_{q\ge p} v(p/q)\frac{\log q}{q^2}
                     =\frac{1}{p}\left(\int_0^1v(t)\,dt+o(1)\right).
\]
Writing \(K=\int v =(\int w-\int e)/48\), this gives
\[
 A\sum_{q\le X,\ {\rm Wolstenholme}}\frac{\log q}{q}
       \le K\sum_{p\le X,\ {\rm non-Wolstenholme}}\frac{\log p}{p}
          +o(\log X).
\]
The resulting lower relative log-prime-harmonic density is at least \(A/(A+K)=34391/117335>0.2931009\). Partial summation gives the same lower bound with the more usual reciprocal-prime weights \(1/p\): a liminf bound for the \(\log p/p\) sum preserves its constant against the reciprocal-log kernel.

The local calculations may also be compared with the [exact modular certificate](../code/non-wolstenholme-alias-rank-check.js), which evaluates Bachmann's entries directly before performing the null-direction operations.
