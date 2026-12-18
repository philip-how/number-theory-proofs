# Exact asymptotics for a greedy ordinary-square-free dyadic support

*AI-assisted proof note related to [Erdős #1102](https://www.erdosproblems.com/1102). This uses the formally checked Cureton–Thorner Dedekind zero-free strip, not full GRH. All the exclusions below concern ordinary squares; exact-order Wieferich squares remain.*

There is a fixed set \(S\) of odd primes, of relative natural prime density one, such that
\[
 \#\{n\le X:\text{every prime factor of }n\text{ lies in }S\}
                       \sim \frac{X}{2\log_2 X},
 \tag{1}
\]
and for every \(n\) so supported, no ordinary prime square divides any \(2^{2^s n}\pm1\), simultaneously for all \(s\ge0\). Here ordinary means base-2 non-Wieferich and \(\log_j\) denotes the \(j\)-fold natural logarithm. This sharpens the [earlier greedy construction](dyadic-greedy-marker-grh.md), which under full Dedekind GRH gave comparability with \(X/\log_2 X\).

There are larger exact constants when one only imposes some of the signs and colors. If only \(2^n+1\) is being screened, the same method gives \(12X/(7\log_2 X)\) asymptotically, as it also does for only \(2^n-1\). To screen both signs on odd \(n\) it gives \(6X/(7\log_2 X)\). These are construction constants, not claimed optimal constants.

## 1. The greedy rule

For odd \(q\) prime, say that \(q\) marks \(p\) if \(p\equiv1\bmod q\) but \(p\) does not split completely in \(\mathbb Q(\zeta_q,2^{1/q})\). This implies \(q\mid\operatorname{ord}_p(2)\). Let \(\mathcal A\subseteq\mathbb Z_{\ge0}\) be any fixed nonempty set, and write \(v(p)=v_2(\operatorname{ord}_p(2))\). In ascending order of odd primes \(p\), place \(p\) in \(Q\) exactly when \(v(p)\in\mathcal A\) and it has no already selected marker \(q\in Q\) up to
\[
 p^{\varepsilon(p)},\qquad
 \varepsilon(p)=(\log_2 p)^{-4}
\]
for sufficiently large \(p\). Any small initial cutoff strictly below \(p\) gives the same conclusions. Put \(S=\{\text{odd primes}\}\setminus Q\).

If \(p\in S\) and \(v(p)\in\mathcal A\), a marker \(q\in Q\) divides \(\operatorname{ord}_p(2)\) but cannot divide any \(2^j n\) for \(n\) supported on \(S\). An ordinary squared prime divisor of \(2^{2^s n}\pm1\) must divide \(n\), by the lift of the order, so must lie in \(S\). As \(n\) is odd, a plus hit needs \(v(p)=s+1\), while a minus hit needs \(v(p)\le s\). Thus the construction screens every plus color with \(s+1\in\mathcal A\), and every minus color with \(\{0,\ldots,s\}\subseteq\mathcal A\). The choice of all valuations gives (1).

## 2. Uniform weighted counts of unmarked primes

The arithmetic input is the zero-free half-plane \(\Re s>31/32\) for number-field Dedekind zeta functions, from [Cureton–Thorner](https://hexagonmath.org/2610.00200v2), with a [pinned Lean development](https://github.com/AxiomMath/DedekindZetaZeroFree/tree/09afbb4ce6570c1615d58509dc197fc9f0956b7d) and [independent checking record](https://palomar-registry.org/entry?id=PALOMAR-2026-10-13-000010&version=2). We use the stated theorem, not a new proof of it. As in the [fixed-strip prime-power order sieve](fermat-prime-power-order-support.md#deductions-from-the-curetonthorner-zero-free-strip), the smoothed explicit formula in a normal field \(L\), divided by its degree, counts rational primes splitting completely with main log weight \(x\int\psi/[L:\mathbb Q]\) and error
\[
 O_\psi\!\left(x^{31/32}\left(1+\frac{\log|\Delta_L|}{[L:\mathbb Q]}\right)
                        +x^{1/2}\log x\right).
 \tag{2}
\]
Here \(\psi(p/x)\) is a smooth fixed-interval test function supported away from zero. The normalized contribution of prime powers and residue degrees at least two is at most the last error; ramified primes in the fields below are supported on the indicated small moduli. Allowing transition width \(u^{-6}\), \(u=\log_2 x\), multiplies the error by only \(u^{O(1)}\): each fixed derivative of a rescaled smooth template grows by a fixed power of \(u\), and integration by parts gives the required Mellin decay.

For odd squarefree \(d\), the condition of a mark at every \(q\mid d\) is the signed sum, over \(a\mid d\), of complete splitting in
\[
 E_{d,a}=\mathbb Q(\zeta_d,2^{1/a})
\]
with coefficient \(\mu(a)\). These are normal of degree \(a\varphi(d)\) by Eisenstein at a prime above the unramified prime 2 in the odd cyclotomic field. Their normalized log discriminants are \(O(\log(2d))\) by the cyclotomic and radical polynomial discriminant bounds. The main density is
\[
       \frac1{\varphi(d)}\sum_{a\mid d}\frac{\mu(a)}{a}=\frac1d .
\]
The same calculation holds with a fixed finite signed condition from the 2-power fields used next, with main term multiplied by that condition's density. These 2-extensions, ramified only at 2, are disjoint from \(E_{d,a}\): their intersection with the latter is in the odd cyclotomic subfield because the radical extension there has odd degree, and the intersection is thus unramified at every finite prime.

Here is the density of the condition \(v(p)\in\mathcal A\). Put \(\rho_j=\operatorname{dens}\{p:v(p)=j\}\). The classes 3, 7 and 5 modulo 8 contribute masses \(1/4\) to \(j=1,0,2\), respectively, by the quadratic character of 2. On \(p\equiv1\bmod8\), with \(s=v_2(p-1)\ge3\), the condition \(t\le v_2((p-1)/\operatorname{ord}_p(2))\) is splitting in
\(\mathbb Q(\zeta_{2^s},2^{1/2^t})\) for \(1\le t\le s\), within the exact-\(s\) class. The field has degree \(2^{s+t-2}\), since the cyclotomic field contains \(\sqrt2\) but not \(2^{1/4}\). Adjoining \(\zeta_{2^{s+1}}\) doubles its degree: the unique possible quadratic radical subfield over the base is obtained with \(2^{1/4}\) and cannot be cyclotomic. Thus exact \(s\) with index valuation at least \(t\) has density \(2^{-(s+t-1)}\). Subtract successive \(t\) for exact values, except when \(t=s\) already. This gives
\[
     \rho_0=\rho_1=7/24,\qquad
     \rho_2=1/3,\qquad
     \rho_j=2^{-j}/3\quad(j\ge3).
\]
Set \(D=\sum_{j\in\mathcal A}\rho_j>0\). For growing accuracy truncate \(s\) at \(\lceil20\log_2^{\rm base}(u)\rceil\), where \(\log_2^{\rm base}\) is the binary logarithm. The finite condition is a signed sum of \(O((\log u)^2)\) split indicators of 2-fields of degree and normalized log discriminant bounded by powers of \(u\). The remaining primes are in the complete splitting condition \(p\equiv1\bmod 2^{\lceil20\log_2^{\rm base}(u)\rceil}\). This tail can be bounded **jointly** with the odd-marker avoidance by the same independence and calculation; its relative loss is \(O(u^{-20})\). No unconditional tail count is required to dominate a possibly small avoidance proportion.

For any \(z=x^{\Theta(u^{-4})}\), apply even and odd Bonferroni truncations at depths about \(u^2\) to the events \(q\) marks \(p\), over \(q\in Q,\ q\le z\). Every modulus \(d\) occurring is at most \(z^{O(u^2)}=x^{o(1)}\), there are \(x^{o(1)}\) possible moduli, and the expanded number of split terms per modulus is \(x^{o(1)}\). Thus (2) has total error \(x^{31/32+o(1)}\) before conversion from log weights. The main-term truncation tail is at most \(\sum_{j>u^2}(u+O(1))^j/j!\), since the sum of reciprocal tested primes is at most \(u+O(1)\). This is negligible even relative to the survival product, which is at least a constant times \(e^{-u}\) by Mertens. Smoothing the band \((x/2,x]\) from above and below and applying the test with an extra factor \(1/(p/x)\) now gives
\[
 \sum_{\substack{x/2<p\le x,\ v(p)\in\mathcal A\\
               \text{no mark among }q\in Q,\ q\le z}}\frac1p
  =\bigl(1+O(u^{-5})\bigr)\frac{D\log 2}{\log x}
         \prod_{\substack{q\in Q\\q\le z}}(1-1/q).
 \tag{3}
\]
In making this conversion, \(\log p/\log x=1+O(1/\log x)\) on the band. The same reasoning without the reciprocal weight gives the corresponding prime-count asymptotic. All constants allow the fixed set \(\mathcal A\).

## 3. Solving the greedy growth equation

Write \(J(x)=\sum_{q\in Q,q\le x}1/q\), \(H(x)=e^{J(x)}\), and
\[
 C_Q=\prod_{q\in Q}(1-1/q)e^{1/q}>0.
\]
On the dyadic band with upper edge \(x\), entrants to \(Q\) are squeezed between the two counts (3) at \(z_\pm=x^{(1/2,\ 2)u^{-4}}\). Since \(z_+<x\), the lower count yields \(\Delta J\gg e^{-J(x)}\Delta u\), where \(\Delta u=\log_2 x-\log_2(x/2)\sim\log 2/\log x\). As \(\Delta J=o(1)\), this gives \(\Delta H\gg\Delta u\) and hence \(H(x)\gg u\) without a separate hereditary ceiling. For \(z_-\) that lower bound gives \(H(z_-)\gg u-4\log u+O(1)\asymp u\). The upper count now yields \(\Delta J\ll\Delta u/u\). Summing those bounds over the band of \(\log_2\)-coordinates from \(z_-\) to \(x\) gives
\[
                      J(x)-J(z_-)=O(\log u/u)=o(1).
\]
Consequently (3) yields \(\Delta J\sim DC_Qe^{-J(x)}\Delta u\), and
\[
                     e^{J(x)}\sim DC_Q\log_2 x .
 \tag{4}
\]
In particular the excluded odd primes have asymptotic count \(\pi(X)/\log_2 X\): this holds in fixed-ratio bands by (3) without weights, then cumulatively by summing the bands.

The indicator of \(S\)-supported integers is nonnegative multiplicative and has prime mean parameter 1, since \(Q\) has relative prime density zero. [Wirsing's mean-value theorem](https://doi.org/10.1007/BF01351892) gives its sum asymptotic to
\[
 e^{-\gamma}\frac{X}{\log X}\prod_{p\le X,\ p\in S}(1-1/p)^{-1}.
\]
Ordinary prime Mertens and (4) make this \(\displaystyle X/(2D\log_2 X)\). The factor \(1/2\) is due to omitting the prime 2; \(C_Q\) cancels. The choices \(\mathcal A=\{0,1\}\), \(\{1\}\) and \(\{0\}\) give the stated constants.

One may force any fixed finite set of odd primes to enter \(Q\) regardless of marking, without changing the asymptotic constant. More generally a forced set whose count in dyadic prime bands is \(o(x/(\log x\log_2 x))\) obeys the same argument: it only adds negligible increments to (3) once \(H\gg u\) and \(\Delta J\ll\Delta u/u\) have been obtained. Thus for squarefree seeds one can prevent any specified finite list of non-seed Wieferich ranks by putting an odd prime divisor of each rank in the forced set. No assertion is made that all the actual Wieferich ranks admit such a sparse hitting set.

### A second-order harmonic term

For the unforced rule, the same estimates also give
\[
 \frac{e^{J(x)}}{D C_Q}=
       u+2(\log u)^2+C_*+o(1),\qquad u=\log_2 x,
 \tag{5}
\]
where \(C_*\) depends on the finite initialization and on the chosen gate. This is a refinement of the harmonic growth, not a second-order assertion about the integer count from Wirsing's qualitative theorem.

Indeed the cutoff at the top of the band has exact \(\log_2\)-coordinate \(v=u-4\log u\). Its variation across the band changes \(\log z\) by \(O(u^{-4})\), hence the reciprocal mass of primes in that cutoff difference is \(O(1/\log z)=O(u^4e^{-u})\) by the prime upper bound on at most two dyadic bands. Thus (3) may use \(J(z)\) at the actual top cutoff with a relative error \(O(u^{-5})\). Put \(h(u)=H(x)/(D C_Q)\). In adjacent dyadic bands the increment equation is
\[
 \Delta h(u)=\frac{h(u)}{h(u-4\log u)}(1+O(u^{-5}))\,\Delta u.
\]
From \(h(u)\sim u\) these increments are uniformly bounded multiples of \(\Delta u\). Hence the ratio is \(1+O(\log u/u)\), yielding \(h(u)=u+O((\log u)^2)\) on summation. Applying that increment bound over the short delay gives \(h(u)-h(v)=4\log u+O((\log u)^2/u)\), with exponentially small mesh errors. Consequently the ratio in the last display equals \(1+4\log u/u+O((\log u)^3/u^2)\). The error is integrable; summing with the exponentially shrinking dyadic-coordinate mesh gives (5).

None of these asymptotics supplies a bound for all the actual Wieferich ranks on the constructed carrier. Therefore they do not prove infinitely many entirely squarefree terms at a fixed shift.

## Reciprocal-summable forced primes

In fact one can force an arbitrary set \(T\) of odd primes with \(\sum_{p\in T}1/p<\infty\), even without a bound on its count in individual bands. The leading constant \(1/(2D)\) for supported integers is unchanged. The second-order formula (5) is not claimed with such forcing.

For this variant let \(Q_0\) be the primes that enter by the intrinsic unmarked gate, tested against the full earlier set \(Q=Q_0\cup T\). The lower bound \(H\gg u\) is unchanged. The upper count gives \(\Delta J\ll\Delta u/u+\Delta J_T\); summability of \(J_T\) gives \(J(x)-J(z_\pm)=o(1)\). It follows that the intrinsic increment is still \((1+o(1))D C_Q H^{-1}\Delta u\). The extra increments first give \(H=O(u)\): use the discrete bound \(\Delta H\ll\Delta u+H\Delta J_T\), and for all sufficiently late bands move the second term's coefficient to the left; its multiplicative corrections have bounded product. The cumulative extra increments are then \(O(\sum_{v\le u} v\,\Delta J_T)=o(u)\) by summability, splitting the sum at a fixed coordinate and then sending that coordinate to infinity. Hence (4) remains valid.

There is a point about burstiness: \(T\) itself need not have natural relative prime density zero. Nevertheless the intrinsically omitted \(Q_0\) does. Apply Wirsing first to the support \(S_0=\{\text{odd primes}\}\setminus Q_0\). With \(F=T\setminus Q_0\), this gives
\[
 A_{S_0}(X)\sim \frac{X}{2D\log_2 X}
                   \left(\prod_{q\in F}(1-1/q)\right)^{-1}.
\]
Deleting \(F\) from this support has relative natural density factor \(\prod_{q\in F}(1-1/q)\). For finite deletions this follows by inclusion–exclusion, since divisibility by any supported \(d\) has relative density \(1/d\). For the infinite tail, among \(q\le X^{1-\eta}\) the count of multiples is at most a constant times \(A_{S_0}(X)/q\), uniformly for fixed \(0<\eta<1/2\). For \(q>X^{1-\eta}\), bound by all primes: on dyadic shells with \(h=\log(X/q)\), each shell has reciprocal prime mass \(O(1/\log X)\), and the factor from \(A_{S_0}(X/q)\) is bounded by \(O(1/(1+\log(1+h)))\) after removing \(X/q\). Summing up to \(h\le\eta\log X\) yields at most \(O((\eta+o(1))X/\log_2 X)\). Let \(\eta\) tend to zero and then the small-prime deletion cutoff tend to infinity. Thus the Euler factors cancel as asserted.
