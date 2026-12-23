# All-height low-contact factorial owners and an effective exceptional Pell screen

*AI-assisted partial result, 23 December 2026. No priority claim.* We combine the exact external rational abc theorem independently checked by Andrew Sutherland with actual factorial divisibility. For a sparse fixed prime family, the effective upper height permits all-height clearance of actual exterior owners having few contacts, even when the contact counts depend on the chosen row interval. It also removes the constant high-band loss for unrestricted contact counts in the previous support theorem. This gives a new screen for the exceptional neighboring negative-Pell core \(2\). It does not prove a fixed shift is squarefree infinitely often.

Throughout, \(c\ne0\) and \(r\ge2\) are fixed integers. A physical contact is a pair \((n,p)\) with \(n\ge1\), prime \(p>n\), \(n!+c\ne0\), and \(p^r\mid n!+c\). A singleton here refers to a prime occurring in just one of the considered physical rows, not to a row having just one square divisor. All logs are natural. The conditions are on actual contacts, not a model for factorial residues.

## 1. The effective actual upper height

Let
\[
 \Delta(n,c)=\sum_{q>n}(v_q(n!+c)-1)_+\log q.
\]
The checked rational abc statement of Alpöge–Anonymous–Claude, [exact Lean statement](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean), [independent verification, row 2](https://math.mit.edu/~drew/alpoge-anon-claude/), gives
\[
 \Delta(n,c)\le (12\log2+o(1))\frac{n\log n}{\log\log n}.
 \tag{1}
\]
This is equation (5) of [the radical-deficit proof note](factorial-radical-deficit-checked-abc.md), with the positive-shift specialization [formalized from the exact rational abc hypothesis](../formal/FactorialRadicalDeficit/FactorialRadicalDeficit.lean). For clarity, the dependency is the statement with exponent increment \(1/(j+1)\) and constant \(K_j=2^{2^{2^{12j+90}}}\). For the reduced triple's logarithmic height \(X_0\sim n\log n\), choose
\[
 j=\left\lfloor\frac{\log_2(\log_2(\sqrt{X_0}/\log2))-90}{12}\right\rfloor.
\]
Then \(\log K_j\le\sqrt{X_0}\), \(j=\log\log X_0/(12\log2)+O(1)\), and the loss in the logarithmic radical inequality is at most \((12\log2+o(1))X_0/\log\log X_0\). The primes through \(n\) contribute at most \(\vartheta(n)=O(n)\). Reduction's gcd with the fixed shift costs \(O_c(1)\), yielding (1), also for a negative fixed nonzero shift.

Each physical contact counts at least \((r-1)\log p\) in (1). Consequently all physical contacts through \(X\), apart from finitely many fixed initial rows, have
\[
 \log p\le U_X=(12\log2+o(1))\frac{X\log X}{(r-1)\log\log X}.
 \tag{2}
\]
Here and below the upper bound may be chosen with a positive \(o(1)\) term, by the uniform tail of (1) and eventual increase of its scale. Classical abc by itself, with no explicit constants, still gives \(U_X=o(X\log X)\).

## 2. The all-height low-contact theorem

For any fixed prime family \(\mathcal B\), put
\[
 W_{\mathcal B}(u)=\#\{p\in\mathcal B:\log p\le u\},\qquad
 L_1=\limsup_{u\to\infty}W_{\mathcal B}(u)\log u/u .
\]
Allow any selection of physical contacts with \(n\le X,\ p\in\mathcal B\). The selection may depend on \(X\). If every selected prime occurs in at most \(M_X\) selected pairs, their covered row count \(R(X)\) satisfies
\[
 R(X)\le M_X W_{\mathcal B}(U_X)+O_c(1).
 \tag{3}
\]
This is direct counting of physical pairs at the actual upper height (2), not a probabilistic occupancy approximation. In particular:

* If \(L_1<\infty\) and \(M_X=M\) is fixed, then
\[
 R(X)\le\left(\frac{12\log2}{r-1}M L_1+o(1)\right)
          \frac{X}{\log\log X}.
 \tag{4}
\]
For any \(M_X=o(\log\log X)\) the covered rows are \(o(X)\). These conclusions include any row interval through \(X\), with contacts counted only in that interval; no global bound over all \(n<p\) is needed.
* More generally, if the allowed multiplicity is bounded by a fixed function \(m(p)=o(\log\log\log p)\), finite primes may be omitted at \(O(1)\) contact cost from the physical condition \(n<p\). For the remaining primes use \(m(p)\le\epsilon\log\log\log p\le\epsilon\log\log U_X\). Applying (3) with this uniform bound and letting \(\epsilon\downarrow0\) gives \(o(X)\) covered rows when \(L_1<\infty\).
* If \(L_*=\limsup_{u\to\infty}W_{\mathcal B}(u)\log u/(u\log\log u)<\infty\) and \(M_X=M\) is constant, then
\[
 \limsup_{X\to\infty}R(X)/X
 \le\min\left(1,\frac{12\log2}{r-1}M L_*\right).
 \tag{5}
\]
Indeed \(W_{\mathcal B}(U_X)\le(L_*+o(1))U_X\log\log U_X/\log U_X\), and \(\log U_X\sim\log X,\ \log\log U_X\sim\log\log X\).

The constant-multiplicity density-zero statement in the first item requires only the nonquantitative classical abc bound when \(W_{\mathcal B}(u)=O(u/\log u)\): \(U_X=o(X\log X)\) implies \(U_X/\log U_X=o(X)\) (split into \(U_X\le\sqrt X\), and the complementary case). The exact rate (1) supplies the growing multiplicity and enlarged-support conclusions.

In particular, take as the selection **every** pair whose prime occurs in at most \(M_X\) physical rows through \(X\), or in the chosen row interval. Then (3) directly bounds those rows admitting any such low-contact owner, even if they also have other, unrestricted owners. Distinct actual prime assignments also give a matching obstruction: if at least \(\delta X\) rows have any \(\mathcal B\)-owner, assign each row one such actual prime arbitrarily. For fixed \(\kappa>0\), at least
\[
 \left(\delta-\frac{12\log2}{r-1}\kappa L_1-o(1)\right)X
\]
assigned rows must use primes assigned to more than \(\kappa\log\log X\) rows, since the other selected pairs obey (3). This is a many-to-one reuse requirement, not an exclusion of those repeated primes.

## 3. Exceptional negative Pell core and prime divisibility sequences

Write \(D_-(p)=\operatorname{sf}(p^2-1)\), the core for the **positive** Pell equation, and \(D_+(p)=\operatorname{sf}(p^2+1)\), the core for the **negative** Pell equation, where \(\operatorname{sf}\) denotes the squarefree part.

For \(D_+(p)=2\), all positive coordinates are
\[
 p+y\sqrt2=(1+\sqrt2)^j,\quad j\ge1\ \text{odd}.
\]
Write \(x_j\) for the rational coordinate. If \(j=dk\) with \(d,k>1\) odd, expansion of \((x_d+y_d\sqrt2)^k\) shows \(x_d\mid x_j\): every term contributing to the rational coordinate has an even power of \(\sqrt2\), hence an odd positive power of \(x_d\). Since \(1<x_d<x_j\), a prime coordinate cannot have composite odd index. The index 1 has \(x_1=1\). For the remaining odd prime indices, \(\log x_j=j\log(1+\sqrt2)+O(1)\). Thus
\[
 W_{\mathcal B}(u)\le
 \left(\frac{1}{\log(1+\sqrt2)}+o(1)\right)\frac{u}{\log u},
 \qquad \mathcal B=\{p:D_+(p)=2\}.
 \tag{6}
\]
The index classification is already in [the Pell-coordinate support note](factorial-pell-coordinate-critical-support.md), Section 1; that note excluded \(2\) from its general neighboring parity-core density argument. The new consequence is all-height density-zero clearance for any actual low-contact family of these exceptional prime coordinates, with the rate in (4) and \(L_1\le1/\log(1+\sqrt2)\).

More generally, suppose a fixed sequence \(a_j\) of positive integers is strictly increasing eventually, \(a_j>1\) eventually, \(a_d\mid a_j\) whenever \(d\mid j\), and \(\log a_j=\lambda j+O(1)\), with \(\lambda>0\). For a composite \(j\) sufficiently large, its largest proper divisor \(d\ge\sqrt j\) has \(1<a_d<a_j\). Thus a prime-valued term has prime index apart from finitely many exceptions. The prime values form a family with \(L_1\le1/\lambda\) by the prime number theorem. The all-height conclusion applies to actual low-contact Mersenne-prime owners (\(a_j=2^j-1\)) and Fibonacci-prime owners (use \(a_j=F_j\), starting at \(j\ge3\) for strict increase; the divisibility property holds for all positive indices). No claim about infinitude of either family's prime values is required.

## 4. Enlarged neighboring parity-core cutoffs

For bounded contact multiplicity \(M\), (5) permits larger parity cores than the previous singleton threshold. For a fixed function tending to zero in the ratio indicated, the following families are cleared on density-one rows:
\[
 D_-(p)\le o\left(\frac{\log p\log\log\log p}{\log\log p}\right),
 \qquad
 2<D_+(p)\le o\left(\frac{\log p\log\log\log p}{\sqrt{\log\log p}}\right).
 \tag{7}
\]
The assertion is specifically about actual owners with at most \(M\) contacts in the retained interval or prefix.

To verify the count, fix \(K>0\). The functions \(g_a(u)=K u\log\log u/(\log u)^a\) increase eventually. In the positive-Pell case \(D_-\le g_1(\log p)\), the prime coordinates at each \(D\) occur at doubling indices, and the descending \(i\)-th eligible prime of a given \(D\) below \(e^u\) has log at most \(u/2^i\). Thus this layer has at most \((6/\pi^2+o(1))g_1(u/2^i)\) possible squarefree positive cores for each fixed \(i\). Normalized by \(u\log\log u/\log u\), the terms for \(i\le(\log_2u)/2\) are bounded by \(O_K(2^{-i})\), and the sum of larger layers down to a fixed lower log-height cutoff is \(O_K(\sqrt u\log\log u)=o(u\log\log u/\log u)\). The identical argument of equation (2.1) in the prior Pell note, now with the extra slowly varying factor, yields
\[
 W_{\mathcal B}(u)\le(12K/\pi^2+o(1))u\log\log u/\log u.
\]
In the negative-Pell case \(2<D_+\le g_{1/2}(\log p)\), each eligible core has at most one prime coordinate, and the eligible squarefree cores up to \(Z\) are at most \((2 B_{\rm LR}/\pi^2+o(1)) Z/\sqrt{\log Z}\), by the squarefree sum-of-two-squares count in equation (3.1) of that note (\(B_{\rm LR}\) is the Landau–Ramanujan constant). Substituting \(Z=g_{1/2}(u)\), \(\log Z\sim\log u\), gives
\[
 W_{\mathcal B}(u)\le(2 B_{\rm LR} K/\pi^2+o(1))u\log\log u/\log u.
\]
Both counts have \(L_*=O(K)\); for each \(K>0\), eventually the little-o families in (7) lie in the corresponding fixed-coefficient family. Apply (5) and then take \(K\downarrow0\). For fixed \(K\), (5) itself gives explicit positive-density coefficients depending on \(M,r,K\). These are unrestricted square parts of the two Pell neighbors, not smooth-neighbor conditions.

## 5. Unrestricted-contact high-band improvement

Keep \(L_1<\infty\), with no bound on how often a prime in \(\mathcal B\) is an actual owner. Fix \(K\ge0\). The upper natural density of rows having a physical contact with \(p\in\mathcal B\) and
\[
 \log p\ge n\exp(-K\sqrt{\log n})
 \tag{8}
\]
is at most
\[
 \boxed{\min(1,K^2 L_1/(2r)).}
 \tag{9}
\]
This replaces \( (C_E+K^2/2)L_1/r\) from the [prior actual support-density theorem, Section 13](factorial-actual-square-owner-support-density.md#13-prefix-triangular-independence-including-the-initial-factorial-and-an-explicit-extreme-height-coefficient), where \(C_E=\sum_{j\ge1}(2^j-1)^{-1}\). The improvement uses actual effective height, not a new independence claim.

To prove it, put \(v=\log X\), \(T=Xv/r\), and retain the good rows of the triangular theorem after deleting \(n<X/v\). The common deletions cost \(o(X)\). Every contributing physical prime has
\[
 u_0=Xe^{-K\sqrt v}/v\le u=\log p\le U_X,
\]
by (8), eventual monotonicity, and (2). The triangular theorem's pointwise count (H4) applies unchanged, because its hypotheses concern actual contacts and its original allowed interval contained this smaller interval. Uniformly on the retained range its count is
\[
 J_p\le(1+o(1))\frac{X}{ru}\bigl(\log(T/u)+C_1\bigr)
           + O_r(\sqrt{Xv/u}),
 \tag{10}
\]
with fixed \(C_1>0\). If \(U_X<u_0\), the retained range is empty. Otherwise \(\log u\sim v\) uniformly and \(U_X/T=O(1/\log v)\). For any \(\epsilon>0\), apply \(W_{\mathcal B}(u)\le(L_1+\epsilon)u/\log u\) throughout the range. Stieltjes summation against \(u^{-1/2}\) bounds the sum of the square-root errors in (10) by
\[
 O_r((L_1+\epsilon)\sqrt{Xv}\sqrt{U_X}/v)
   =O_r((L_1+\epsilon)X/\sqrt{\log v})=o(X).
\]
For the main term use the decreasing positive weight \(u^{-1}(\log(T/u)+C_1)\). The upper Stieltjes boundary term before multiplication by \(X/r\) is \(O_r((L_1+\epsilon)(\log(T/U_X)+1)/v)=o(1)\); the lower one may be dropped for an upper bound. The remaining integral is at most
\[
 (1+o(1))\frac{L_1+\epsilon}{v}
    \int_{u_0}^{U_X}\bigl(\log(T/u)+C_1+1\bigr)\frac{du}{u}
 \le (L_1+\epsilon)(K^2/2+o(1)),
\]
because \(\log(T/u_0)=K\sqrt v+2\log v-\log r\), and the upper end in the integration can only decrease the square difference. Endpoint conventions can be handled by starting just below \(u_0\). These bounds and then \(\epsilon\downarrow0\) yield (9). The entire upper high-band independent-subset layer, which previously contributed \(C_E\), is absent from the actual effective range.

There is also the same weighted-liminf improvement as in the previous support theorem. Define \(w=\log\log p\) and
\[
 L_1^{\rm av}=\liminf_{V\to\infty}
 \frac{\sum_{p\in\mathcal B,\ 1<w\le V} e^{-w}}{\log V}.
\]
If finite, then the upper natural density of rows avoiding all the specified high-band owners is at least \(\max(0,1-K^2 L_1^{\rm av}/(2r))\). Indeed use the realizing subsequence and average bad prefix proportions with \(dv/v\) over \([\exp(\sqrt{\log V}),V/2]\), as before. Contributing \(w\)'s satisfy \(v=w+O_{K,r}(\sqrt w+\log w)\) and \(v\le w+K\sqrt w+O_{K,r}(\log w)\); the common excluded-row and small-prefix proportion is uniformly \(o(1)\). The cap (2) gives \(x=re^w/(e^v v)\le C_r/\log v=O_r(1/\log w)\). The normalized main term of (10) is at most \((1+o(1))e^{-w}(v-w+\log v-\log r+C_1)/r\). Integrating its nonnegative actual-range value with \(dv/v\) gives \((K^2/2+o(1))e^{-w}/r\), by integrating \((v-w)_++O_{K,r}(\log w)\) up to \(K\sqrt w+O_{K,r}(\log w)\) and dividing by \((1+o(1))w\). The square-root error contributes at most
\[
 O_r(e^{-w/2})\int_{v\ge b(w)} e^{-v/2}v^{-1/2}\,dv
       =O_r(e^{-w}/\sqrt{\log w}),
\]
where \(b+\log b=w+\log(r\log w/C'_r)\) for a large fixed positive \(C'_r\). This follows by evaluating the exponential tail with the denominator bounded below by \(\sqrt b\), and the actual cap makes \(v\ge b(w)\). Sum on the realizing subsequence where \(\sum e^{-w}=O(\log V)\); all errors are uniform because the contributing \(w\)'s grow uniformly. Dividing by the \((1+o(1))\log V\) averaging measure gives the asserted liminf bad-proportion bound. It does not assume \(L_1<\infty\) for this averaged version.

In particular, at \(K=0\) all actual \(\mathcal B\)-owners with \(\log p\ge n\) are excluded on density-one rows, including primes of arbitrary contact multiplicity. More generally density-one holds for any fixed lower cutoff \(n\exp(-o(\sqrt{\log n}))\), by inclusion for every fixed \(K>0\) and then \(K\downarrow0\). For the exceptional negative core \(D_+=2\), substitute (6) and \(r=2\) into (9): the upper density contributed by that family in (8) is at most \(K^2/[4\log(1+\sqrt2)]\), in particular positive lower avoidance density whenever \(K<2\sqrt{\log(1+\sqrt2)}\).

These conclusions give two complementary restrictions on a potential obstruction from this prime family: low-contact owners are sparse at all actual heights, and sufficiently high owners are sparse regardless of their contact count. They do not bound the multi-contact intermediate heights, or the unrestricted prime family. Thus neither a fixed-shift squarefree infinitude theorem nor the resolution of Erdős #1102 follows.
