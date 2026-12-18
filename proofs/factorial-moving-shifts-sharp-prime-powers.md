# Sharp small moving shifts that force genuine factorial prime powers

*AI-assisted proof note. The shifts here move with the row. These constructions do not give any fixed shift infinitely many square divisors.*

Let \(j\ge1\). If \(v_p(c)=j\) and \(p^{j+1}\mid n!+c\), then necessarily
\[
 |c|\ge p^j>\left(\frac n{j+1}\right)^j .
\]
Indeed \(v_p(n!)=j\), so already \(\lfloor n/p\rfloor\le j\). The strict lower bound is asymptotically sharp for each \(j\), with **positive shifts**: every prime \(p>j+1\) gives
\[
 n=(j+1)(p-1),\qquad c=p^j,\qquad p^{j+1}\mid n!+c .
\]
For \(j=1\) this gives a squarefree positive shift \(c=(n+2)/2<n\) on every even row of this form with \(p\ge3\). Conversely if \(c\) is nonzero, squarefree and \(|c|<n\), and \(p\le n\) is a prime with \(p^2\mid n!+c\), then \(v_p(c)=1\) and \(n/2<p\le n\). Necessarily \(c=\pm p\) since \(|c|<n<2p\). Thus the ratio \(1/2\) is the exact limiting threshold for this mechanism.

## Exact valuation and a small menu around the extremal row

For \(1\le r\le j+1\) put
\[
 n_r=(j+1)p-r,\qquad
 c_r=-(-1)^{j+r}\frac{j!}{(r-1)!}\,p^j .
\]
These shifts are integers, and \(p^{j+1}\mid n_r!+c_r\). For fixed \(j\) and all sufficiently large primes \(p\), the valuation is **exactly \(j+1\) for at least \(j\) of these \(j+1\) labels**. More precisely, the only exception possible is a label whose harmonic number satisfies
\[
 W_p\equiv H_{r-1}\pmod p,\qquad
 W_p=\frac{(p-1)!+1}{p},\qquad H_s=\sum_{i=1}^s\frac1i .
\]

To prove this, \(p>j+1\) gives \(v_p(n_r!)=j\). First take \(r=1\) and divide out the \(j\) multiples of \(p\), whose product divided by \(p^j\) is \(j!\). Each of the \(j+1\) full nonmultiple blocks satisfies
\[
 \prod_{i=1}^{p-1}(kp+i)\equiv (p-1)!(1+kpH_{p-1})\equiv(p-1)!\pmod {p^2},
\]
because \(H_{p-1}\equiv0\bmod p\). Thus
\[
 \frac{n_1!}{p^j}\equiv (-1)^{j+1}j!\,[1-(j+1)pW_p]\pmod {p^2}.
\]
To pass to \(n_r\), divide by the final \(r-1\) factors of \(n_1!\). Their product is
\[
 (-1)^{r-1}(r-1)!\,[1-(j+1)pH_{r-1}]\pmod {p^2}.
\]
These factors are units, so taking the inverse gives
\[
 \frac{n_r!}{p^j}
 \equiv (-1)^{j+r}\frac{j!}{(r-1)!}
            [1+(j+1)p(H_{r-1}-W_p)]\pmod {p^2}.
\]
This proves the valuation assertion, since the finitely many rational harmonic numbers \(H_0,\ldots,H_j\) are distinct modulo all sufficiently large primes.

For \(j=1\), the pair \((n,c)=(2p-2,p),(2p-1,-p)\) has at least one exact square divisor for every odd \(p\), because the exceptional residues \(H_1=1,H_0=0\) differ. For each \(j\ge2\) one may use two **positive** shifts, with \(r=j+1\) and \(r=j-1\), to get an exact valuation at one label for all sufficiently large \(p\). Equivalently at least one of these two fixed moving-shift formulas has infinitely many exact hits. The boundary construction \(n=(j+1)(p-1)\) itself always guarantees divisibility, whether or not its valuation is exact.

There is also a uniform growing-\(j\) version: for sufficiently small absolute \(c_0>0\), the harmonic numbers remain pairwise distinct modulo \(p\) whenever \(j\le c_0\log p\). Indeed their differences have a common integer denominator \(\operatorname{lcm}(1,\ldots,j)=\exp(O(j))\), and positive cleared numerators bounded by this denominator times \(H_j=O(1+\log j)\). At this scale the valuation formula still applies and at most one of the \(j+1\) rows fails exactness.

At the **sharp boundary rows** themselves, vary \(j\) and keep \(p\) fixed: \(n=(j+1)(p-1)\), \(c=p^j\). The exceptional test is \(W_p\equiv H_j\bmod p\). For every sufficiently large prime \(p\), at most one depth \(j+1\) in \(1\le j\le c_0\log p\) therefore fails to be exact. It follows also that the sharp boundary formula attains exact valuation for infinitely many primes for **all but at most one** fixed \(j\ge1\): two cofinite exceptions would force two distinct fixed rational harmonic numbers to agree modulo all sufficiently large primes.

Two complementary refinements follow from the same identity.

* **Rigidity near the minimal shift.** Fix \(j\) and \(\epsilon>0\). For \(1\le r\le(1-\epsilon)\log p/\log\log p\), the block formula at \(n=(j+1)p-r\) is still valid modulo \(p\), even when \(r>j+1\). If \(c=\pm p^j\) and \(p^{j+1}\mid n!+c\), it forces \((r-1)!\equiv\pm j!\pmod p\). Both factorials are \(<p/2\) for large \(p\), so the factorials are equal as integers and the sign of \(c\) is fixed by the formula. Thus \(r=j+1\) is the only possibility for \(j\ge2\); for \(j=1\) one has \(r=1,2\) with the signs already given above.
* **A positive exact witness throughout \(2\le j<p-1\).** The two positive labels at \(r=j+1,j-1\) cannot both fail exactness unless \(p\mid2j-1\), by \(H_j-H_{j-2}=(2j-1)/(j(j-1))\). In the indicated range this means \(p=2j-1\). For \(j\ge4\) take the third positive label \(r=j-3\), since \(H_{j-2}-H_{j-4}=(2j-5)/((j-2)(j-3))\not\equiv0\bmod p\) at that exception. The only remaining case \(j=3,p=5\) has \(W_5\equiv0\) and \(H_3\equiv H_1\equiv1\bmod5\), so both positives are exact. This wider statement concerns some positive label, not the sharp boundary label in every case.
