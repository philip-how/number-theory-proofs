# An optimized cutoff gives a 33.59221% non-Wieferich density bound

*AI-assisted proof note. This is an unconditional density estimate for base 2; it does not rule out the square witnesses in Erdős #1102.*

Keep all even rows and columns through \(n\) in Bachmann's matrix and the odd ones through \(\alpha n\), now taking \(\alpha=17/20\) rather than \(7/8\). With the [rank-one fourth-digit argument](non-wieferich-density-general-fourth-digit.md), this gives a lower relative natural density of non-Wieferich primes exceeding \(0.3359221\) and a lower relative prime-harmonic density exceeding \(0.4745595\).

## Low primes

Use the [second-digit integral](non-wieferich-density-asymmetric.md) \(G_\alpha=\int_0^1 u\max(d_E(u),d_O(u))\,du\). The [certificate](../code/wieferich-fourth-digit-scan.js), with \(\texttt{--optimized}\), verifies \(G_{17/20}>0.148511\) by midpoint summation on \([1/128,1]\) with \(N=2^{23}\) and subtracting a rigorous quadrature error. In that interval the active affine branches after multiplication by \(u\) are 130-Lipschitz (the active indices of the distance branches are at most 130), so the error is at most \(130/(4N)\). The integer midpoint sum is \(1254101746217320\), in units \(1/(120N^2)\).

For the additional third and fourth digits, the exact same local hypotheses and proof apply on the following full odd-bank bands. Every even survivor is the odd bank shifted by one branch; the auxiliary-prime rank and inequality checks verify every remaining profile, exactly as for \(7/8\). The area contributed **at each of the two digits** is:
 
| Radius | \(p/n\) range | Area per digit |
|---:|---|---:|
| 1 | \(17/30\) to \(2/3\) | \(3/1600\) |
| 3 | \(17/70\) to \(2/7\) | \(821/1232000\) |
| 5 | \(17/110\) to \(2/11\) | \(1487/4787200\) |
| 7 | \(2/17\) to \(17/130\) | \(753/7072000\) |
| 9 | \(2/21\) to \(1/10\) | \(667/27081600\) |
| 11 | \(2/25\) to \(17/210\) | \(1/772800\) |

Their sum per digit is \(B=13904745823/4659118464000\). Outside these bands only the second-digit bound is used.

## High primes and extraction

Write \(m=(1+\alpha)/2=37/40\). The scalers and rank arguments of the [asymmetric determinant](non-wieferich-density-asymmetric.md) apply unchanged with this cutoff. The high-prime scaler integral is
\[
 I_\alpha=\tfrac23+(\alpha-\tfrac12)^2+\tfrac34(\alpha-\tfrac23)^2
                  +\alpha-\tfrac12\alpha^2-\tfrac14=\tfrac{337}{320}.
\]
These are the four elementary integrals of the positive parts for low even poles, low odd gaps and the paired safe indices in that proof. Also
\[
 \int w_\alpha=\tfrac{50}{11}\,m^2-\tfrac12(1-\alpha)^2 .
\]
Indeed replacing \((1-u/2)_++(\alpha-u/2)_+\) by \(2(m-u/2)_+\) gives the symmetric scaled kernel. Their difference is a triangle on \([2\alpha,2]\) of height \((1-\alpha)/2\) and total area \((1-\alpha)^2/2\); the positive-part cutoff does not act there.

The difference \(w_\alpha-o_\alpha\) is still \(m\,v(u/(12m))\), with \(v(t)=11t-1,\ 4t,\ 1-t\) on the three intervals separated by \(1/11,1/7,1/5,1\). To check this, the correction is \(u-1\) on \(1\le u\le3/2\), so the unconditional rank bound is zero there (\(1-m-u/12<0\)). On \([3/2,12m/5]\) the correction is \(u/3\); the unconditional bound switches on at \(u=12m/7<2\alpha\). On \([12m/5,\infty)\) the correction dominates the nonnegative Wieferich rank bound wherever that bound is supported. These observations give the stated three pieces.

After the two additional digits the height inequality therefore uses
\[
 \Delta_\alpha=\int w_\alpha-(1+\alpha+I_\alpha-\log 2-G_\alpha-2B).
\]
Substituting the certified \(G_\alpha\) bound and \(\log 2>0.69314718055\) gives \(\Delta_\alpha>1326725155547367293/727987260000000000\). The unchanged seven-scale capacity uses weighted mass \(10991740069/4665600000\), excess \(1977607639365379/55651152384000000\), and out-of-interval tail \(23897187/511600000\). Multiply \(\Delta_\alpha/(12m^2)\) by the mass and subtract the excess and tail to obtain the exact strict lower bound
\[
 \frac{216192877022049016645023461921675947}{643580342887013851999680000000000000}>0.3359221.
\]
For prime-harmonic density, divide \(\Delta_\alpha\) by \(m^2(50/11-2/35)\) instead, giving \(1326725155547367293/2795697983520000000>0.4745595\). This optimization concerns the global non-Wieferich proportion, not the presence of a Wieferich prime at any prescribed multiplicative order.
