# The only singular transfer for squarefree factorial shifts

*AI-assisted proof note. This classifies exceptional transfer polynomials and rules out many pairs of actual square contacts, not isolated square divisors.*

Write \(P_h(T)=\prod_{i=1}^h(T+i)\). For nonzero signed squarefree integers \(c,d\), the polynomial \(cP_h(T)-d\) is separable over \(\mathbb Q\) for every \(h\ge1\) **except exactly \(h=4,d=-c\)**. In that case its two double roots come from
\[
                    P_4(T)+1=(T^2+5T+5)^2.
\]
In particular the finite set of possible mixed-shift critical exceptions in the [earlier harmonic-label bound](factorial-average-residue-multiplicity-resultants.md) reduces to one lag and one shift relation throughout the squarefree shift menu.

## Critical values of the consecutive product

All critical points are real and simple, one in each gap between consecutive roots. The critical absolute values strictly increase outward on either side of the central region. Indeed the critical point \(x\) of an inner gap on the right can be translated by \(1\) into the next outer gap, where
\[
                 |P_h(x+1)|/|P_h(x)|=|(x+h+1)/(x+1)|>1.
\]
The maximum in the outer gap is at least this larger value. The left half follows by reflection. For odd \(h\) reflected critical values have opposite signs, so all critical values are distinct. For even \(h\) only the reflected pair can share a noncentral value.

If \(h\) is odd, a rational critical value would therefore have a unique algebraic critical point, which must be rational by Galois conjugation. Write it as \(a/b\) in lowest terms with \(b>0\). The rational-root theorem applied to \(P_h'\) gives \(b\mid h\), so \(b\) is odd. The logarithmic derivative would give \(\sum_{i=1}^h(a+bi)^{-1}=0\). But among the nonzero denominators the maximal 2-adic valuation is attained exactly once: if two terms have that same valuation \(t\), their indices differ by a multiple of \(2^{t+1}\), and the intervening index shifted by \(2^t\) has higher valuation. The reciprocal sum has a unique least-valuation term and cannot vanish. This also handles any nonzero rational target at odd gap (for \(h=1\), the polynomial is linear).

If \(h=2m\), write \(z=2T+2m+1\), \(G(u)=\prod_{j=1}^m(u-(2j-1)^2)\), and \(P_{2m}(T)=4^{-m}G(z^2)\). The central critical value has 2-adic valuation \(-2m\), so it cannot be \(d/c\) for signed squarefree \(c,d\). For a noncentral rational critical value \(r\), the coordinate \(u=z^2\) is a rational root of \(G'\): all its algebraic conjugates give the same critical value, and the outward strictness means that the only possible other original critical point is the reflection, which has the same squared coordinate. The case \(m=1\) has no noncentral point.

Write \(u=a/b\) in lowest terms and \(A_j=a-b(2j-1)^2\). The critical equation is \(\sum_j 1/A_j=0\). Any prime dividing \(\prod_j A_j\) must divide at least two of the factors: clear denominators and reduce modulo a prime dividing just one. Also every prime dividing \(b\) is prime to every \(A_j\). Thus in
\[
                         r=\frac{\prod_j A_j}{4^m b^m}
\]
a prime dividing \(b\) would have valuation at most \(-m\), impossible for the ratio of squarefree integers when \(m\ge2\). Hence \(u\) is an integer. If \(u\) is even the 2-adic valuation of \(r\) is \(-2m\); if \(u\equiv3\bmod4\) it is \(-m\). Both are impossible. Otherwise set \(a_0=(u-1)/4\) and \(R_j=a_0-j(j-1)\). Now \(r=\prod_j R_j\) is an integer, and the reciprocal-sum argument shows every prime divisor occurs in at least two \(R_j\). Since an integral ratio of squarefree integers is squarefree, all the \(R_j\) must be \(\pm1\). For \(m\ge3\) their spread is \(m(m-1)\ge6\), impossible. For \(m=2\) the only possibility is \(a_0=1,r=-1\), which gives the stated quartic identity.

### Denominators for unrestricted rational critical values

The same argument shows that the odd numerator of any noncentral rational critical value is powerful: every odd prime in it has valuation at least two. More precisely the denominator \(b\) of the squared coordinate divides \(3\). To see this, let a prime \(\ell\mid b\) have \(t=v_\ell(b)\) and \(v=v_\ell(m)\); \(1\le t\le v\) by the rational-root theorem on \(G'\). For \(k\ge1\) set \(S_k=\sum_{j=1}^m (2j-1)^{2k}\). Full periods modulo \(\ell^v\) show \(v_\ell(S_k)\ge v-1\): a monomial power sum over a complete residue system modulo \(\ell^v\) is divisible by \(\ell^{v-1}\), by induction over \(\ell\) lifts, and expansion gives the same for any integer polynomial. In
\[
                         0=uG'(u)/G(u)=m+\sum_{k\ge1}S_k/u^k
\]
the terms \(k\ge2\) have valuation at least \(v+1\). Since \(S_1=m(4m^2-1)/3\), the first term after \(m\) also has valuation at least \(v+1\) unless \(\ell=3,t=1\). Thus \(b\mid3\); if \(b=3\), the value \(r\) has 3-adic valuation \(-m\).

## Consequence for actual square contacts of mixed shifts

Let \(s=p-1-n\) at a square contact \(p^2\mid n!+c\) with \(p\nmid c\). Use the reflected harmonic label \(H_s=\sum_{j=1}^s j^{-1}\bmod p\). At two square contacts at reflected rows \(s,s+h\) for shifts \(c_1,c_2\), equality of harmonic labels gives
\[
 Q_h(s)\equiv0\pmod{p^2},\qquad Q_h'(s)\equiv0\pmod p,
 \qquad Q_h(T)=c_2P_h(T)-(-1)^h c_1.
\]
Indeed the first congruence follows by dividing the two exact reflected factorial identities with equal labels, and the derivative follows by subtracting the harmonic sums. The shift ratio remains a ratio of signed squarefree integers. In the nonexceptional cases a prime thus divides the nonzero discriminant. More precisely each distinct physical start costs two units of discriminant valuation by the [local Hensel-block argument](factorial-average-residue-multiplicity-resultants.md#two-stationary-contacts-charge-a-discriminant), applicable also when the leading coefficient is a \(p\)-adic unit rather than one.

For \(p\in[Y,2Y]\), restrict to signed squarefree \(0<|c_i|\le B<Y\). The resultant root bound, or the same bound used in the earlier fixed-menu discriminant argument, gives
\[
              \log|\operatorname{disc}(Q_h)|
                       \ll h^2\log(2h)+h\log(2B).
\]
For clarity, after dividing by the leading coefficient the roots have magnitude \(\ll h+B^{1/h}\), since otherwise every factor has magnitude exceeding \(|c_1/c_2|^{1/h}\); the product of squared differences and the leading coefficient factor give this bound. Therefore the total number of nonexceptional equal-label pairs with gap at most \(H<Y\), over all these primes, is
\[
 O\!\left(\frac{B^2[H^3\log(2H)+H^2\log(2B)]}{\log Y}\right).
\]
For fixed \(B\), except at \(o(Y/\log Y)\) primes, each harmonic label occurs at most twice in any physical interval of width \(H=o(Y^{1/3}/(\log Y)^{1/3})\); if twice, the gap is exactly four and the shifts are opposite. Three occurrences would force a nonexceptional gap. If the menu contains no opposite pair, the maximum is one. The same maximum of one applies, even for signed menus, to primes \(p\equiv2,3\bmod5\) outside the exceptional set: the remaining lag-four polynomial requires a root of \(T^2+5T+5\), whose discriminant is \(5\). With growing menus, one sufficient density-one condition is \(B\le Y^\tau,\ H\le Y^\nu,\ 2\tau+3\nu<1\). These are constraints on pairs of actual contacts, not a test for the presence of an isolated one.
