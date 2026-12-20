# Pooling constant and alternating shifts widens a factorial square-divisor gap

*AI-assisted proof note. The result excludes square divisors only in a band just above the factorial row. It does not give a fully squarefree value.*

Fix an integer \(|c|\ge2\) and put
\[
 f_0(n)=c,\qquad f_1(n)=c(-1)^n,\qquad
 G_*(n)^2\bigl(\log G_*(n)-3/2\bigr)=2n(\log n-1),
\]
where \(G_*(n)\) is the large positive solution, so \(G_*(n)\sim2\sqrt n\). For every fixed
\[
                  K<\frac29\,384^{1/4}=0.9837172619\ldots
\]
and all sufficiently large \(X\), at least a constant times \(X^{3/4}\log X\) rows \(n\le X\) have this property: **one of the two tested values has no prime-square divisor** \(p^2\) with
\[
                  n<p\le n+G_*(n)+K n^{1/4}\log n .
\]
Thus at least one of \(n!+c,n!-c\) is clear in that band on those rows. On even rows the two tested values coincide. Neither simultaneous clearance nor clearance for a preselected constant shift is claimed.

## The pooled triple budget

Use the complement, signed transfer, and moving box of the [full-parity endpoint theorem](factorial-full-parity-resultant-aperture.md), with square depth and both families. In an aperture the complements \(s=p-1-n\) are positive and \(\asymp\sqrt p\). At gaps \(a,b\), put \(Z=s-p\). Then the pair of transfer equations is
\[
 P_a(Z)=\epsilon_a,\qquad P_b(Z+a)=\epsilon_b,\qquad
 P_h(Z)=\prod_{j=1}^h(Z+j),
\]
modulo \(p^2\). In family 0 one has \(\epsilon_h=(-1)^h\); in family 1 one has \(\epsilon_h=1\). Discard the \(o(1)\) normalized incidence contribution of gaps below four exactly as in the full-parity proof. The ordered resultant is then nonzero and has log height at most \(ab\log(a+b+2)\).

The formal reflection \(Z\mapsto-1-a-b-Z\) interchanges the blocks and multiplies the corresponding target signs by their gap parities. It therefore pairs family 0 of order \((a,b)\) with family 1 of order \((b,a)\), and conversely. For any fixed prime the original evaluation residues are \(s\asymp\sqrt p\) whereas the reflected residues are \(p-1-s-a-b\) near \(p-\sqrt p\). They are disjoint; within either list the physical starts are distinct. Thus the Vandermonde evaluation in the existing proof charges the *sum* of both lists to one resultant, with two units of valuation per evaluation. The possible equality of tested values at an even row does not identify a low evaluation residue with a reflected high residue.

For both gaps even one may simply keep the two existing separate within-family pools; they already halve the ordered budget. For a gap pair with at least one odd gap, use the new cross-family pools. The two classes \((0,a,b)\leftrightarrow(1,b,a)\) and \((1,a,b)\leftrightarrow(0,b,a)\) are counted once each. Equal gaps form a negligible diagonal of the homogeneous gap sum (or can be paired directly across families). Therefore the average of the two families has reflection factor \(1/2\) across the entire gap sum, instead of the single-family factor \(7/8\). The triangular box weight and the endpoint exposure upper bound depend only on \(a+b\), so this pooling remains valid in the [logarithmically weighted endpoint average](factorial-logarithmic-resultant-averaging.md), without changing the averaging measure.

## Converting the pooled average to clean rows

Keep the fixed-depth normalization \(L_Y=Y^{1/4}\), \(H_Y=L_Y\log Y\). In the average of the two normalized cumulative incidence profiles the available-prime term remains \(2t/w\): apply it separately and average. The arithmetic triple term is now at most
\[
                 \frac{B(\gamma)}{1920}\,w^4 ,
\]
where \(B(\gamma)\) is the logarithmic averaging factor in the earlier note, tending to \((4/5)^4\) as \(\gamma\downarrow0\). This replaces \(7B(\gamma)/7680\) in the single-family argument. Equivalently, the factor \(1/4\) from the resultant height at scale \(Y^{1/4}\), the factor \(1/2\) from square depth, the pooled reflection factor \(1/2\), and the integral \(1/120\) give \(1/1920\). Apply the inverse-profile integration to the **averaged** incidence profile. For a profile upper bound \(2t/w+Cw^4\), its integrated inverse up to unit capacity is \(D=\tfrac89 C^{-1/4}/5^{5/4}\). Letting \(\gamma\) decrease gives
\[
             D\longrightarrow
             \frac89\,\frac{(1920/(4/5)^4)^{1/4}}{5^{5/4}}
             =\frac29\,384^{1/4}.
\]

Both families have nonvanishing Wilson markers and the same normalized marker capacities and capacity excess \(K\) over the row mass, since \(|c|\ge2\). That part of the existing argument is linear and applies to the average. With fixed \(\gamma>0\) small enough that \(D>K\), it yields an endpoint \(Y\in[\gamma X,X]\) at which the average number of clean rows in the two families is at least \((D-K-o(1))Y^{3/4}\log Y\). The union of the two sets of clean rows has at least that size. Hence it is \(\gg X^{3/4}\log X\), as claimed. The improvement comes from sharing the odd-gap resultants across the two tests, not from an estimate excluding unpaired square divisors outside the band.


## Unit shifts and the common corrected baseline

For \(c=1\) or \(c=-1\) the same two-regime theorem holds after replacing \(G_*\) with the common corrected baseline \(G_0\). To define it, let \(\Theta_i(x)\) be the sum of \(\log p\) over all available square-owner incidences in the zero Wilson-marker buckets of family \(i\), on rows at most \(x\). As in the [full-parity zero-bucket correction](factorial-full-parity-resultant-aperture.md#3-correction-for-vanishing-markers), put
\[
 \overline\Theta_i(x)=\int_0^1\Theta_i(x+t\sqrt x)\,dt,\qquad
 2F(G_0(x))=x(\log x-1)-\frac{\overline\Theta_0(x)+\overline\Theta_1(x)}2,
 \quad F(S)=\tfrac14 S^2(\log S-3/2).
\]
The smoothed mean majorizes the actual average zero-bucket charge. It is \(O(x)\), nondecreasing, and has derivative \(O(1)\) almost everywhere by the same short-interval bound as in the single-family proof. Hence \(G_0(x)\sim2\sqrt x\), with \(G_0'(x)\sim x^{-1/2}\) almost everywhere as before. Zero buckets are not in the large-complement aperture used for the triple budget. Only the **mean** capacity excess was used, so the common correction of the mean suffices; it need not majorize each family's charge separately. This gives the same coefficient \(K\) relative to \(G_0\), not relative to the uncorrected \(G_*\) for the unit shifts.

## A fourth contact strengthens the pooled bound

The coefficient \(0.9837172619\ldots\) can be replaced by
\[
     \frac29\,384^{1/4}(1-\varepsilon_0)^{-1/4}
       =0.9914354604\ldots ,
 \qquad
 \varepsilon_0=120\left(\frac{\delta^3}{18}
                     -\frac{\delta^4}{6}
                     +\frac{11\delta^5}{324}\right),\quad \delta=\frac4{15}.
\]
Use the [optimized physical-width averaging](factorial-logarithmic-resultant-averaging.md#exact-optimum-when-the-box-width-may-depend-on-the-endpoint), with the same width for both regimes and all endpoints within a normalized \(t\)-piece. The pooled reflection proof supplies the same coefficient times \(\iint ab\,g(a,b)\,da\,db\) for every symmetric nonnegative gap shape \(g\) used in the [fourth-contact defect argument](factorial-fourth-contact-defect-aperture.md), not just the triangular box weight: the reflection reverses the two gaps and the endpoint/exposure prefactor is common. This includes the auxiliary shape reaching just beyond one box width.

For each regime separately, follow a core triple to its next physical contact and charge its skipped triple and singleton/empty box lengths exactly as in that argument. Keep the regimes distinguished in these mappings, so their injectivity and multiplicity bounds hold before averaging. Average the defect inequalities and only then apply the pooled arithmetic caps to \(f\), \(h\), and \(w-f\). The guaranteed saving is \(\varepsilon_0\) times the pooled triple budget. This multiplies its coefficient by \(1-\varepsilon_0\), with no change to the available-prime term or to the common capacity budget. The inverse-profile integral therefore increases by \((1-\varepsilon_0)^{-1/4}\), giving the displayed coefficient with the same clearance and baseline conventions.

### Counting both short-gap orientations

A small further gain is available by orienting each consecutive triple in **each** direction in which the first gap is short, rather than only toward the larger gap. Put \(\delta=m=7/24\), \(\eta(a)=m(\delta-a)_+\), and \(w(a,b)=(1-a-b)_+\). The core weight is now
\[
 F(a,b)=\min(w(a,b),\eta(a))+\min(w(a,b),\eta(b)).
\]
Here \(F\le w\): when both gaps are short, \(w\ge1-2\delta>2m\delta\); otherwise at most one summand contributes. For both orientations the mapped nonconsecutive triples still have distinct point-index patterns \((1,2)\) and \((2,1)\), and the singleton and empty-box charges have multiplicity at most two, as before.

In the auxiliary inequality replace the available skip weight by \(g_-=(w(a,u)-F(a,u))_+\). If \(a,u\le\delta\), this is at least \(1-2\delta-2m\delta>m\delta\ge\eta(a)\). Thus the auxiliary recovery shape is zero there, including any newly allowed \(u<a\); off that region its formula agrees with the old one. The recovery integral is unchanged for this choice of \(\eta\). The core integral gains \(2\int_{0<b<a\le\delta}ab\eta(a)\,db\,da=\int_0^\delta a^3\eta(a)\,da\) under the common symmetric pooled cap. Adding this to the defect computation gives an absolute gain
\[
 m\left(\frac{\delta^3}{6}-\frac{\delta^4}{3}+\frac{\delta^5}{10}\right)
 +m^2\left(-\frac{\delta^4}{2}+\frac{2\delta^5}{15}\right)
 +\frac{m^3\delta^5}{15}.
\]
After multiplying by \(120\) the fractional gain is \(0.03404836294\ldots\), so the limiting aperture coefficient improves to \(0.9922736223\ldots\). The same two-regime coverage and baseline conventions apply.
