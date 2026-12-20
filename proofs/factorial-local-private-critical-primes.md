# Large private valuation-one primes on most rows of short factorial blocks

*AI-assisted proof note. The proof uses the direct degree-six cyclic simple-prime bound, not the full abc theorem. Large primes of valuation one do not exclude separate prime squares.*

At row-block start \(N\), let \(C=C_N\) be any set of \(s=s_N\ge1\) nonzero integer shifts with magnitude at most \(N\), where \(s=o(N)\). Let
\[
 \alpha=1-\sqrt{1-\tfrac14((3/4)^{1/8}+12^{-1/8})^2}-\tfrac13
       =0.1380135165\ldots .
\]
A prime is private to \((j,c)\) in a row block if it divides \(j!+c\) and divides no other shifted value with row in the block and shift in \(C\).

For every sufficiently large \(N\) along any such menu-size schedule, in the block of \(\lfloor4\sqrt{\alpha/19}\,\sqrt{N/s}\rfloor\) rows starting at \(N\), **more than half the rows have, for every \(c\in C\), a private prime of valuation exactly one exceeding**
\[
                   \frac{0.015}{\sqrt s}\,N^{3/2}\log N .
\]
The primes selected at all these labels are distinct. The explicit more general tradeoff follows below.

In addition, in a block of length \(\lfloor4\sqrt{\alpha/38}\,\sqrt{N/s}\rfloor\), more than half the rows have, for every tested shift, **at least \((\alpha/2)N\log N\) of log weight from private valuation-one primes exceeding \(0.005 N^{3/2}\log N/\sqrt s\)**. The latter is a bound on the product of the large private primes, not just their existence.

## Local tradeoff

Take \(0\le\gamma<\alpha\), \(0<\tau<\sqrt{2(\alpha-\gamma)}\), \(0<b\le1\), and \(k=\lfloor\tau\sqrt{N/s}\rfloor\). If
\[
 0<\Lambda<\tau\left[(\alpha-\gamma)b-\tau^2\!
       \left(\frac b2-\frac{b^2}4+\frac{b^3}{12}\right)\right],
 \tag{1}
\]
then, for sufficiently large \(N\), fewer than \(bk\) rows have any shift whose private valuation-one primes above \(Y=\Lambda N^{3/2}\log N/\sqrt s\) weigh at most \(\gamma N\log N\). When \(\gamma=0\) this is the existence criterion.

The [direct cyclic lower bound](factorial-simple-primes-cyclic-spectral.md) gives at least \((\alpha-o(1))N\log N\) simple-prime log weight at each label, uniformly in this block. For distinct rows \(a<b'\) a common prime divides \(c(a+1)\cdots b'-c'\), a nonzero integer because the factorial ratio exceeds \(N\). Its log size is at most \((b'-a+O(1))\log(N+k)\); at the same row use \(c-c'\). The additive error summed over competitors is \(O(sk\log N)=o(N\log N)\). Summing over all competitors of a row at position \(i\), normalized as \(u=i/k\), its remaining private simple-prime weight is at least
\[
 \left[\alpha-\frac{\tau^2}{2}(u^2+(1-u)^2)-o(1)\right]\,N\log N .
\]
All errors are uniform. If there are at least \(bk\) bad rows, choose \(\lceil bk\rceil\) of them and one offending shift at each. Their private prime sets are disjoint. For each chosen label, after subtracting at most \(\gamma N\log N\) for primes above \(Y\), its remaining private primes are at most \(Y\). The smallest sum of the resulting bounds is obtained from the positions nearest the two edges. The Riemann sum over these positions gives total at least
\[
 \left(\tau\left[(\alpha-\gamma)b-\tau^2(b/2-b^2/4+b^3/12)\right]-o(1)\right)\frac{N^{3/2}\log N}{\sqrt s}.
\]
But the sum over all primes at most \(Y\) is \((1+o(1))Y\), contradicting (1). For \(b=1/2\), the choice \(\tau=4\sqrt{(\alpha-\gamma)/19}\) maximizes the right side of (1), giving \(4(\alpha-\gamma)^{3/2}/(3\sqrt{19})\). This exceeds 0.015 for \(\gamma=0\) and 0.005 for \(\gamma=\alpha/2\).

## Row-dependent menus and large common multipliers

The local result allows a different menu of at most \(s\) nonzero multipliers \(|e|\le N\) in every row, and tests the values \(j!+D e\), where \(D=D_N\ne0\) is any integer common to the block with \(\log(2|D|)=o(N\log N)\). The same constants and block length work. Indeed, the direct simple-prime estimate is uniform in \(D e\) under this size condition. Every prime from that estimate satisfies \(p>j\), and if it divides \(j!+D e\) then it cannot divide \(D\). When estimating the weight shared with a second label, cancel \(D\) from the pairwise divisibility and use the small marker \(R_{ij}e-e'\), or \(e-e'\) at the same row. The nonvanishing and the weight calculation are unchanged. In particular, no large height of \(D\) has to be charged per competitor.

## Uniformity over a moving menu when privacy is not required

Let \(P_1(m)\) denote the largest prime of valuation one, or 1 if no such prime exists. For every fixed \(\lambda>0\), the upper natural density of rows \(n\) with
\[
 \exists c\in\mathbb Z,\quad 0<|c|<n,\qquad
                     P_1(n!+c)\le\lambda n^{3/2}\log n
\]
is at most \(\min(1,9\lambda^2/(8\alpha^3))\). Thus below the critical scale \(n^{3/2}\log n\) by any factor tending to infinity, almost every row has a large valuation-one prime for **each** of its indicated shifts, even though the menu grows with \(n\).

Indeed, select one offending shift at each bad row before applying the [existing random-phase weighted overlap inequality](shifted-factorial-large-exact-once-factors.md#1-unconditional-truncation-estimate). For rows \(a<b'\), the gcd marker is still nonzero: the factorial ratio is at least \(b'\), larger than \(|c_{b'}|\). Its log size is at most \((b'-a+O(1))\log(2X)\) on a dyad, so the proof of that inequality with one class applies. On \([X,(1+\zeta)X]\) take \(Y=\lambda((1+\zeta)X)^{3/2}\log((1+\zeta)X)\), \(q=Y/(X\log X)\), and groups of \(\lceil3q/(2\alpha)\rceil\) bad rows. The prime-union mass per row is at most \((2\alpha/3+o(1))X\log X\). The direct spectral bound is uniform here and supplies at least \((\alpha-o(1))X\log X\). The average overlap cost on an interval of length \(H=\zeta X\) is at most \((1+o(1))H k_g^2\log X/6\), writing \(k_g\) for the group size. Endpoint rounding and the additive \(O(\log X)\) per pair are \(o(H X\log X)\) for fixed \(\zeta,\lambda>0\). Dividing by the remaining per-row mass, then by \(H\), gives upper proportion \(9\lambda^2(1+\zeta)^3/(8\alpha^3)+o(1)\). Cover by geometric intervals and let \(\zeta\downarrow0\). Finally for any target \(Y_n=o(n^{3/2}\log n)\), apply the fixed-\(\lambda\) bound for every \(\lambda>0\).

The row-distance profile is the one used in the [private-factor note](shifted-rows-local-private-exact-once-primes.md). Earlier [critical-scale aggregate bounds](factorial-large-exact-once-prime-tail.md) use the stronger checked radical inequality and give a better constant when that input is included. The group argument here is the same counting principle, with the direct cyclic mass in place of the full abc bound; the position-dependent simultaneous privacy conclusion does not require grouping.
