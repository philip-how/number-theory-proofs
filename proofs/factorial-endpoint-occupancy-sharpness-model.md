# A sharp occupancy model for the factorial endpoint relaxation

*AI-assisted proof note, 19 December 2026. This is a sharpness result for an abstract one-block incidence model. It does not produce any additional divisibility witnesses of factorials.*

The [integer occupancy aperture](factorial-integer-occupancy-endpoint-aperture.md) gives the normalized per-block bound \(y\le(9t^2/2)^{1/3}+o(1)\), with \(I=yB\sqrt X\), \(M=(2t+o(1))X^{3/4}\) available labels, and \(B\asymp X^{1/4}\sqrt{\log X}\) buckets. The inputs are a pair-overlap cap \(v\) at bucket separation \(v\), a per-bucket capacity \((1+o(1))\sqrt X\), and for depth \(e\) no repeats of one label at distance \(2v\le e\). The construction below shows that these inputs alone cannot reduce the leading incidence bound at fixed depth, even with uniqueness of physical rows \(n=p-1-s\) if the labels are actual distinct primes. An improvement must use arithmetic beyond these per-block data, or a constraint between blocks.

## A stationary process saturating the short-distance pair cap

Let the consecutive gaps \(g_j\) be a two-sided stationary Markov chain, with invariant density \(2x\) on \(0<x<1\), and transition from \(x\) uniform on \([1-x,1]\). This is reversible: the joint density of successive gaps is the constant 2 on \(x+y\ge1\) in the unit square. Thus consecutive gaps sum to at least 1, and the mean gap is \(2/3\). Put a point at zero and points on either side at its partial gap sums. Make this a stationary point process on the line by taking the gap containing zero with length bias and choosing a uniform location inside that gap. Equivalently, for a stationary sequence of gaps, take product measure in the location variable \(u\in[0,g_0)\), normalized by \(\mathbb E g_0=2/3\). Translation moves \(u\) and shifts the sequence when it crosses a gap boundary; this preserves the measure.

The intensity is \(3/2\). For a forward displacement \(z>0\), the ordered pair intensity per unit length is
\[
                          \frac32\sum_{m\ge1} f_m(z),
\]
where \(f_m\) is the density of the sum of the first \(m\) stationary gaps. For a verification of the formula, integrate over the origin location in its gap and sum over each possible left point of a tested ordered pair. Reindex the stationary gap chain at that left point; the location intervals then partition the real line, and the displacement becomes the sum of the next \(m\) gaps. The normalization gives \(1/\mathbb E g_0\).

We claim \(\sum_m f_m(z)\le2z\) for almost every \(z>0\), with equality at \(0<z<1\). The latter follows since a pair of gaps already sums to at least one, while one gap has density \(2z\). For \(m\ge2\), condition on the first \(m-1\) gaps: the last conditional density is at most \(1/g_{m-1}\), of unconditional expectation 2. Hence \(f_m(z)\le2\). Write \(z=k+u\), integer \(k\ge1\), \(0<u<1\). Only \(m=k+1,\ldots,2k+1\) can occur, because every gap is at most one and the consecutive gap-pair bound gives a sum at least \(\lfloor m/2\rfloor\). For the final possibility \(m=2k+1\), the very first gap must be at most \(u\) (group the remaining gaps in pairs). The conditional argument therefore gives
\[
          f_{2k+1}(k+u)\le
                   \mathbb E[\,1/g_{2k};\,g_1\le u\,]\le 2u^2.
\]
For the last inequality note that the transition reverses stochastic order, so \(x\mapsto\mathbb E[1/g_{2k}\mid g_1=x]\) is increasing, as there are \(2k-1\) transitions of a decreasing function. Its mean conditional on \(g_1\le u\) is at most its overall mean 2; the event has probability \(u^2\). The other \(k\) densities contribute at most \(2k\), proving the claim. The ordered pair intensity is thus at most \(3z\) for all positive displacements almost everywhere.

## From the process to a discrete block

Fix \(0<t<\sqrt2/3\), let \(L=X^{1/4}\), take \(B\asymp L\sqrt{\log X}\), and take \(M=(2t+o(1))L^3\) distinct labels. Set \(W=(3M)^{1/3}\). At each label independently, use a copy of the point process with spatial scale \(W\) and record the occupied unit bins among the \(B\) buckets. To leave room for deterministic rounding of all constraints, independently deactivate each label with probability \(\delta=(\log X)^{-1/10}\).

The expected incidence count is \((1-o(1))(3/2)MB/W\). Indeed the mean number of points per bin is \(3/(2W)\), and the difference between point count and occupancy is bounded by the expected pair count in that bin, \(O(W^{-3})\), using the pair intensity. The count per label is \(O(B/W+1)\) because consecutive gap-pairs are at least \(W\), so concentration across independent labels gives this count up to \(1-o(1)\) with high probability. At two distinct bins at distance \(v\ge1\), the ordered pair intensity is at most \(3\) times their displacement divided by \(W^3\). Integration over the two unit bins gives probability of joint occupancy at most \(3v/W^3\), since their mean displacement is \(v\). Thus the overlap count is a sum of independent Bernoulli indicators of mean at most \((1-\delta)v\).

Let \(v_0\) be the greater of \(100\delta^{-2}\log X\) and \(1+e/2\), rounded up, at any depth \(e=o(W)\). For \(v\ge v_0\), Chernoff's inequality and a union bound over \(B^2\) pairs give the cap \(v\) simultaneously with high probability. For distances smaller than \(v_0\), delete every point with a neighbour of its own label within \(v_0+1\) bin units. The expected loss is \(O(MB v_0^2/W^3)=o(MB/W)\), by the pair intensity; this also removes any possible double points in the same bin. The hard-spacing rule is now satisfied, and deletion does not hurt any longer-distance cap. Meanwhile each bucket's mean before pruning is at most \((1+o(1))3M/(2W)\), which for fixed \(t<\sqrt2/3\) is bounded strictly below \(L^2\); another Bernoulli tail bound ensures the bucket capacities, even before pruning.

If the labels are actual distinct primes and the \(B\) buckets are consecutive complements of one parity, at most \(O(B/\log B)\) primes could produce a given physical row, by [Brun–Titchmarsh](https://doi.org/10.1112/S0025579300004708): the competing primes lie in an interval of length \(2B+O(1)\). Conditional on one incidence, occupancies for other labels are independent, each of probability at most \(3/(2W)\). The expected fraction lost by deleting conflicting rows is thus \(O(B/(W\log B))=o(1)\). Markov's inequality on both deletion losses, along with the concentration and pair caps, gives a deterministic realization with
\[
                      I\ \ge\ (1-o(1))BL^2(9t^2/2)^{1/3}.
\]
This is exactly the integer occupancy leading envelope. The inactive-label thinning and deletions enforce exact caps rather than merely expectation bounds.

For an actual prime aperture, a block of width \(B\) centered at \(tL\log X\) loses only \(O(B\sqrt X)=o(X^{3/4}\log X)\) in the common aperture over all its buckets. A full-size set of prime labels in such a common aperture is available at some endpoint by the same long-interval averaging as the endpoint upper bound: over an endpoint interval of length \(X/\log^2 X\), the function \(Y+S(Y)+1\) differs from a translation by \(o(X^{3/4}\log X)\), and one may take an interior moving interval with length \((2t-o(1))X^{3/4}\log X\) contained in all bucket apertures. Averaging its prime count using the prime number theorem in the long containing interval gives \((2t-o(1))X^{3/4}\) labels at some endpoint. Alternatively the result applies to any given set of that many prime labels in the common aperture. In neither version are the incidences asserted to satisfy the actual Wilson marker divisibilities. This model is sharpness only for the stated per-block relaxation, not for actual shifted factorials or for constraints that couple different blocks.


## Sharpness at every fixed transition spacing

The same relaxation can attain the leading integer-box bound at **every** fixed \(\tau\ge0\), not just at fixed depth. In particular, the still stronger spacing restriction at \(\tau>0\) does not make the pair-cap and occupancy relaxation lose more than the integer box does. A weighted triangle gives the appropriate gap process.

Fix \(0\le\delta<1\), and seek the gap marginal \(C_\delta x\,dx\) on \([\delta,1]\), where \(C_\delta=2/(1-\delta^2)\), with successive gaps summing to at least one. Choose a positive weight \(w(x)\) on \([\delta,1]\) so that
\[
               w(x)V(x)=x,\qquad
             V(x)=\int_{\max(\delta,1-x)}^1 w(z)\,dz .
                    \tag{1}
\]
If \(\delta\ge1/2\), take \(V(x)=C_0=\sqrt{(1-\delta^2)/2}\) and \(w(x)=x/C_0\). If \(0\le\delta<1/2\), set \(P(x)=x(1-x)+\delta^2/2\) and define \(V(x)\) on \((\delta,1-\delta)\) by
\[
              V(1/2)=\sqrt{P(1/2)},\qquad
              \frac{V'(x)}{V(x)}=\frac{1-x}{P(x)} .
\]
Then \(V(x)V(1-x)=P(x)\) by differentiating their logarithms. Put \(C_0=V(1-\delta)\), \(w(x)=x/V(x)\) in the interior, and \(w(x)=x/C_0\) on \([1-\delta,1]\). At the left endpoint \(V(\delta)=P(\delta)/C_0=\int_{1-\delta}^1 z/C_0\,dz\), and in the interior \(V'(x)=w(1-x)\). This verifies (1), with continuous endpoint limits; when \(\delta=0\) simply use \(w=1\). Also \(w(x)\le1/C_0\): in the interior
\[
                   (\log(V(x)/x))'=-\frac{\delta^2}{2xP(x)}\le0,
\]
so \(V(x)/x\ge C_0/(1-\delta)\); the upper segment is immediate. The constant \(C_0\) is the total integral of \(w\).

Use the reversible joint gap density \(C_\delta w(x)w(z)1_{\{x+z\ge1\}}\), whose marginal is the desired one by (1). The transition is \(w(z)/V(x)\) on the truncated interval \(z\ge\max(\delta,1-x)\), so it reverses stochastic order. Its conditional density is bounded by \(w_{\max}/V(x)\), a decreasing function of \(x\) whose stationary mean is
\[
          C_\delta w_{\max}\int_\delta^1 \frac{x}{V(x)}\,dx
                         =C_\delta w_{\max} C_0\le C_\delta .
\]
For a sum of \(m\ge2\) gaps, conditioning on the first \(m-1\) bounds the density by \(C_\delta\). For \(m=2k+1\) and a sum \(k+u\), \(0<u<1\), the first gap must be at most \(u\). The same odd-step monotonicity as before bounds this density by
\[
    C_\delta\,\Pr[g_1\le u]
       = C_\delta\max\left(0,\frac{u^2-\delta^2}{1-\delta^2}\right)
       \le C_\delta u.
\]
It follows that the sum of all forward gap-sum densities is at most \(C_\delta z\) for \(z>0\), and equals it for \(\delta<z<1\). The stationary point intensity is the reciprocal of the mean gap, namely
\[
                         \lambda_\delta=\frac32\,
                               \frac{1-\delta^2}{1-\delta^3}.
\]
Thus the ordered pair intensity is at most \(3z/(1-\delta^3)\).

For the aperture block put \(d_X=e_X/2\) in bucket units, and suppose \(d_X/L\to d=\tau/2\). Use a slightly enlarged minimum physical gap \(d_X'=d_X+V_0+2\), where \(V_0\) is a fixed sufficiently large multiple of \((\log X)^{6/5}\). Choose \(W\) by \(W^3=(d_X')^3+3M\), and apply the above process on spatial scale \(W\) with \(\delta=d_X'/W\). Its pair intensity at physical displacement \(v\) is at most \(3v/(W^3(1-\delta^3))=v/M\), and its intensity is
\[
                       \frac{\lambda_\delta M}{W}
                              =\frac{W^2-(d_X')^2}{2}
\]
after summing the \(M\) labels. Thin the labels independently with probability loss \((\log X)^{-1/10}\) as before. The enlarged gap prevents any pair in bins at distance \(\le V_0\) and enforces the hard spacing even after binning. At all larger distances the same Chernoff argument gives the exact overlap cap. Bucket capacity applies whenever \(\bigl((d^3+6t)^{2/3}-d^2\bigr)/2<1\); above that threshold use only a subset of the labels near the threshold. The physical row de-duplication costs \(o(1)\) of the total just as before. Since \(V_0=o(L)\), the resulting normalized incidence tends to
\[
                 \min\left(1,\frac{(d^3+6t)^{2/3}-d^2}{2}\right),
\]
the exact integer-box envelope. Thus every per-block bound based only on these inputs, including a bound using multiple occupancy stencils, faces this sharp relaxation at all fixed transition spacings. This does not assert that arithmetic realizes the relaxation.
