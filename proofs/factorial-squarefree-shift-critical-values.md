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


## Nonzero harmonic differences without a difference-dependent minimum gap

There is also a uniform improvement to the pair bound for nonzero label differences. If the squarefree shift menu has \(0<|c|\le B\), the minimum gap needed for the nonzero-resultant argument can be
\[
                         h_0(B)=O\!\left(1+\frac{\log(2B)}
                                                   {\log\log(3B)}\right),
\]
**independent** of the size of the permitted harmonic differences. The earlier argument compared derivative magnitude against the difference cutoff; here it is the distinctness of the derivative values that matters.

### Distinct derivatives at all roots of a small-level transfer

For \(h\ge2\), put \(D_j=P_h'(-j)=(-1)^{j-1}(j-1)!(h-j)!\), let \(M=\min_j|D_j|\), and put
\[
                   \delta=\frac{1}{C h^2(1+\log h)^2}
\]
for a sufficiently large absolute constant \(C\). If \(0<|r|\le\delta M/4\) is real, all \(h\) roots \(x_j(r)\) of \(P_h-r\) are simple and real with \(|x_j(r)+j|<\delta\); furthermore their derivatives \(P_h'(x_j(r))\) are pairwise distinct.

To prove this, for \(x=-j+u\) write \(P_h(x)=uD_jQ_j(u)\) with \(Q_j(u)=\prod_{i\ne j}(1+u/(i-j))\). On \(|u|\le\delta\),
\[
 Q_j=1+O(\delta(1+\log h)),\qquad
 S_j:=Q_j'/Q_j=\sum_{i\ne j}(i-j+u)^{-1}
       =S_j(0)+O(\delta),\qquad S_j'=O(1).
\]
The endpoint magnitudes and opposite signs ensure one root in each interval, and degree gives exactly one, simple. The derivative there is
\[
                  P_h'(x)=D_j Q_j(u)(1+uS_j(u)).
\]
The absolute values \(|D_j|\), after identifying reflected indices, are separated by a ratio at least \(1+1/h\), by the successive factorial ratios. Thus they cannot coincide after the stated perturbation. For even \(h\) reflected indices have opposite derivative signs, so they cannot coincide either.

It remains to compare reflected indices for odd \(h\). Reflection takes \(x_j(-r)\) to \(x_{h+1-j}(r)\) and preserves the derivative value. An off-center \(j\) has
\[
   |S_j(0)|=\left|\sum_{k=1}^{h-j}1/k-\sum_{k=1}^{j-1}1/k\right|\ge 1/h .
\]
On its whole neighborhood the logarithmic derivative of \(P_h'\) is
\[
          \frac{P_h''}{P_h'}=\frac{2S_j+u(S_j^2+S_j')}{1+uS_j}
                     =2S_j(0)+O(\delta(1+\log h)^2).
\]
It is bounded away from zero there for sufficiently large \(C\), so \(P_h'\) is strictly monotone on the neighborhood. The two roots \(x_j(r)\) and \(x_j(-r)\) are distinct. Their derivative values differ, settling the remaining reflected comparison.

If \(r\) is a ratio of signed squarefree integers, and one of these roots had rational derivative, it would follow from the derivative's uniqueness that the root itself is rational: all its algebraic conjugates would have the same rational level and derivative. But for a reduced rational root \(a/b\) the denominator of \(P_h(a/b)\) is exactly \(b^h\); no prime dividing \(b\) divides any numerator factor \(a+bi\). For \(h\ge2\), the shift ratio therefore forces \(b=1\). At an integer argument, every nonzero product of \(h\) consecutive integers has magnitude at least \(h!\), incompatible with the level bound. We have proved
\[
            \operatorname{Res}(P_h-r,\ P_h'-v)\ne0
                          \qquad\text{for every rational }v
\]
in the stated level regime. Finally, \(\log(\delta M/4)=h\log h-O(h)\) as \(h\to\infty\). For \(|r|\le B\), the level regime consequently holds for all \(h\ge h_0(B)\) with the threshold stated above.

### Uniform pair count and a constant occupancy bound

Suppose the harmonic difference \(H_{s+h}-H_s\) is represented by a nonzero integer \(d\) with \(|d|\le D\) at a pair of genuine contacts. Use the same \(Q_h=c_2P_h-(-1)^h c_1\) as before. The ratio and logarithmic derivative congruences give
\[
              Q_h(s)\equiv0\pmod{p^2},\qquad
              Q_h'(s)-(-1)^h c_1d\equiv0\pmod p .
\]
For \(h\ge h_0(B)\) their resultant is nonzero, by the preceding claim, with log size
\[
                     O(h^2\log(2h)+h\log(2BD)).
\]
Indeed evaluate the second polynomial at the roots of the first, all of which are within \(\delta\) of the consecutive integer roots, and include the leading coefficient factor. Actual distinct physical starts give distinct units of resultant valuation by the original evaluation argument. Summing over the two shifts, over differences in \([-D,D]\setminus\{0\}\), and over the allowed gaps through \(H<Y\), the pair count for \(p\in[Y,2Y]\) is therefore
\[
 O\!\left(\frac{B^2D[H^3\log(2H)+H^2\log(2BD)]}{\log Y}\right).
\]
If the numerator is \(o(Y)\) and the zero-difference exceptional set in the preceding section is also \(o(Y/\log Y)\), then outside the combined exceptional primes every physical window of width \(H\) has only \(O(h_0(B))\) contacts whose harmonic labels lie in any one cyclic arc of diameter \(D\). Any pair separated by at least \(\max(5,h_0(B))\) would otherwise give a forbidden nonzero difference, or a forbidden zero difference with gap other than four. For a fixed shift menu the arc occupancy bound is now **constant** independently of \(D\). This still restricts pairs, not the first contact.


### All increments at one gap are distinct outside a small prime set

There is a complementary statement with no difference cutoff and even for tame (first-power) contacts. For fixed oriented shifts and \(h\ge h_0(B)\), form the polynomial
\[
                R_h(Z)=\operatorname{Res}_T(Q_h(T),Q_h'(T)-Z).
\]
Its \(h\) roots, the derivative values of \(Q_h\) at the roots of \(Q_h\), are pairwise distinct by the preceding proof. Its leading coefficient in \(Z\) is, up to sign, \(c_2^{h-1}\). Bounding the roots via the same derivative evaluations gives
\[
                  \log|\operatorname{disc}R_h|
                            \ll h^3\log(2h)+h^2\log(2B).
\]
Outside the prime divisors of this discriminant, and for \(p>B\), no two distinct roots of \(Q_h\bmod p\) can have the same derivative: both would give the same root of \(R_h\bmod p\) with multiplicity. This follows directly by factoring \(Q_h\) over the algebraic closure of the residue field in the resultant product formula.

Thus, except at
\[
 O\!\left(\frac{B^2[H^4\log(2H)+H^3\log(2B)]}{\log Y}\right)
\]
primes \(p\in[Y,2Y]\), simultaneously for every oriented shift pair and every \(h_0(B)\le h\le H<Y\), the physical pairs of tame contacts at gap \(h\) all have distinct harmonic increments modulo \(p\). A tame contact uses the first-digit Wilson reflection to get \(Q_h(s)=0\bmod p\); its increment is \(P_h'(s)/P_h(s)\), with \(P_h(s)\) a fixed nonzero residue at this gap and shift ratio. Hence equality of increments would give equality of \(Q_h'\) at the two roots. Unlike the previous small-difference result, the increments here may be anywhere in the residue field and vary with the prime.
