# A necessary width law for a Fermat Wieferich cover

## A Gaussian lower envelope forced by failure

Fix a squarefree Fermat seed A+1 with A=2^(2^s), and for odd u let W_s(u) be the product of distinct true base-2 Wieferich primes p with p²|A^u+1. The hypothesis below is failure of squarefree infinitude in this individual color. Global failure for 2^n+1 implies the hypothesis for every squarefree seed, but failure in one color does not imply global failure. Suppose A^u+1 is squarefree for only finitely many odd u. For every sufficiently large odd prime r, squarefreeness at u=r fails, and any repeated prime is nonseed, primitive of exact order 2^(s+1)r for base 2, and a true W prime by LTE. Choose one p_r, all distinct for different r. Whenever r|u, p_r²|A^u+1, so log W_s(u)≥Σ_{large r|u}log p_r. This is an actual whole-cover consequence, not ambient prime-density reasoning.

Uniform two-linear-form Brun/Selberg sieve gives #r∈[R,2R] with r and kr+1 prime ≪(k/φ(k)) R/log²R for 1≤k≤O(log R), with k odd irrelevant except the finite prime 2. The singular factor is bounded by O(k/φ(k)); Σ_{k≤K}k/φ(k)≪K follows from the standard divisor expansion. Let E be the primes r for which some p≡1 mod r satisfies p≤r log r/(loglog r)^3. Then #E∩[R,2R]≪R/[log R(loglog R)^3], so Σ_{r∈E}(loglog r)/r converges. Outside E the witness gives log p_r≥log r+loglog r−3log_3 r. Inside E, simply use log p_r≥log r. For all odd u this yields
log W_s(u)−log u ≥ Σ_{r|u}loglog r−3Σ_{r|u}log_3 r−Z(u),
with small ranks treated by fixed constants and E_X Z=O_s(1) for u uniform odd ≤X. Namely Z can include log(u/rad u), the omitted finitely many prime-rank terms, and Σ_{r|u,r∈E}loglog r; the first has bounded mean by prime-power sum, and the last by reciprocal summability. On the other hand E_X Σ_{r|u}max(log_3 r,0)=O(L log L), L=loglog X. Thus every such whole cover implies the density-one bound W_s(u)≥u exp((1/2−o(1))(loglog u)^2).

More precisely, normalized Σ loglog r over r|u has Gaussian limit with center (1/2)L² and scale L^(3/2)/sqrt(3). A short proof: truncate at Y=X^(1/L²), whose omitted positive contribution has mean O(L log L) by Mertens. The weight function w(r)=loglog r has first two Bernoulli sums Σ_{r≤Y}w(r)/r=(1/2)L²+O(L log L) and Σ w(r)^2(1/r−1/r²)=(1/3)L³+O(L²log L), by prime harmonic summation. Fixed moments of centered truncated sum match independent Bernoulli model after normalization, since each finite tuple has distinct product ≤Y^k, odd-u divisibility probability is 1/d+O(1/X), and cumulative error bounded by O_k(X^(k/L²−1)poly(L)). The independent array has Gaussian moments by cumulants (max individual normalized weight O(L^−1/2), all fixed higher cumulants vanish), hence moments method. Therefore for every fixed t,
limsup P_X[(log W_s(u)−log u−L²/2)/(L^(3/2)/sqrt3)≤t]≤Φ(t).
Use one-sided inequality and move threshold by an arbitrarily small positive δ before limiting. All penalties are o_P(L^1.5). For J failed squarefree colors, same rank primes supply distinct witnesses in each (different exact dyadic orders), so replace log W_s by sum of log W over colors and all center/scale terms by J times. Valid contrapositive: enough actual rows with below-envelope wild width force squarefree infinitude; the width is not known to violate the envelope. One may also read off the necessary prime-rank weighted inequality Σ_(r≤X) log(p_r)/r≥log X+(1/2)L²−O(L log L).

## Conditional stronger tame sieve under Dedekind GRH

Fix C=2^(s+1). For a primitive q at prime rank r, write q=C k r+1 with k=(q−1)/(Cr) its tame index. Then q splits completely in E_k=Q(ζ_(Ck),2^(1/k)): modulo q the field contains all roots of unity needed (q≡1 mod Ck) and 2 is a kth power (2^((q−1)/k)=1). The degree [E_k:Q]≥k φ(Ck)/2: over the cyclotomic field let Kummer Galois subgroup order be d|k; then 2^(d/k) belongs to the cyclotomic field. If k/d>2 this introduces non-Galois Q(2^(1/(k/d))) (Eisenstein and real subfield with nonreal conjugates) into an abelian field, impossible.

Sieve r primality on q∈[CkR,2CkR+1] splitting E_k. For squarefree a coprime to 2k, a|r iff q≡1 mod a, so count via completely split primes of E_k(ζ_a). The fields E_k and Q(ζ_a) have disjoint ramification, hence trivial intersection (no nontrivial extension of Q unramified everywhere); normalized local main term is 1/φ(a). Under Dedekind GRH use effective prime ideal theorem divided by field degree: error O(√(kR) polylog(akR)), since log root discriminant ≪_s log(ak) from polynomial discriminant and cyclotomic compositum bound; prime ideals with residue degree ≥2 and ramified terms are harmless at this scale. This is the standard completely-split case of Lagarias–Odlyzko, see primary theorem and the Hooley field application in Pappalardi §2 [Pappalardi's Hooley-field application](https://seminariomatematico.polito.it/rendiconti/cartaceo/53-4/375.pdf) . Apply conventional dimension-one upper-bound sieve with squarefree moduli restricted to primes not dividing 2k; sieving level z=R^(1/100) and lcm support ≤z² (standard bounded Selberg weights), giving main term ≪_s (CkR/[E_k])/log²R · k/φ(k). Here one logarithm is prime split count and one is product Π(1−1/(ℓ−1)); omitting primes dividing 2k costs O(k/φ(k)). Errors summed over a≤z² and k≤R^δ are O_s(R^(1−c)) for any sufficiently small fixed δ. Since Σ_{k≤K} k/φ(k)^2 ≪ log(2K), this yields
#prime r∈[R,2R] with a primitive q of tame index k≤K ≪_s R log(2K)/log²R + R^(1−c), for K≤R^δ.
Both divisor mean estimates follow from expansion of the multiplicative ratios and convergence of their divisor coefficient /d sums.

Taking K=exp((log R)^(1−ε)) makes the exceptional rank set reciprocal-summable. Under an eventual W-cover, for density-one u the largest prime divisor r can be taken outside those exceptions and with r≥X^η for arbitrarily small fixed η>0 at arbitrarily high probability (Dickman or standard smooth-number tail). The exceptional large rank probability tends zero by summability. Letting η small and ε a little smaller than the target yields W_s(u)≥u exp((log u)^(1−ε_target)) on density-one odd rows. More strongly, polynomial K=R^δ gives exceptional upper dyadic prime-rank proportion O_s(δ). Given target failure fraction ε choose η with smooth-number proportion <ε/2 and then δ small so total reciprocal mass of exceptional rank primes in [X^η,X] is <ε/2 by the bound O_s(δ log(1/η)). On the remaining rows u, one divisor r≥X^η contributes at least δ log r of extra wild width, while all other large prime ranks supply the rad(u) contribution. As log(u/rad u)=O_P(1), GRH gives W_s(u)≥u^(1+c_{s,ε}) on lower density at least 1−ε under a whole cover. None of these conditional statements proves the squarefree row target by itself.


## A quantitative unconditional lower tail

Put \(L=\log\log X\) and fix \(0<\tau<1/2\). Under the same whole-cover hypothesis the fraction of odd \(u\le X\) with \(\log W_s(u)-\log u\le\tau L^2\) is at most
\[
 (\log X)^{-I(\tau)+o(1)},\qquad
 I(\tau)=\sup_{\lambda\ge0}\left(1-\frac{1-e^{-\lambda}}{\lambda}-\lambda\tau\right)>0,
\]
with the quotient interpreted continuously at zero. This is an upper bound on the probability, not an asserted asymptotic rate on both sides.

Here is a direct Chernoff calculation for the additive lower envelope. Truncate \(S=\sum_{r\mid u}\log\log r\) to odd primes \(r\le Y=X^{1/L^2}\), calling the truncated sum \(S_Y\). To bound \(\mathbf E e^{-\lambda S_Y/L}\), expand the product over these primes of \(1-h_r\mathbf1_{r\mid u}\), with \(h_r=1-e^{-\lambda\log\log r/L}\in[0,1]\). Even Bonferroni truncation at \(k=O_\lambda(L)\) gives an upper bound; this weighted version follows by independent thinning with probabilities \(h_r\). Replace each divisibility probability by \(1/d+O(1/X)\), where \(d\) is the product of the selected primes. The counting error is \(X^{-1+o(1)}\) since \(Y^k=X^{o(1)}\). The completed Euler product differs by at most the elementary symmetric tail \(\sum_{j>k}(\sum h_r/r)^j/j!\), exponentially small in \(L\) with arbitrarily large rate by taking the constant in \(k\) large. Prime harmonic summation gives
\[
 \log\mathbf E e^{-\lambda S_Y/L}
 \le -L\int_0^1(1-e^{-\lambda t})\,dt+o(L).
\]
The truncation of the sum to \(Y\) only weakens the lower bound for \(S\).

The penalties in the first section are \(o(L^2)\) off a set of probability \(\exp(-\omega(L))\). For the \(\log_3 r\) penalty, impose \(\omega(u)\le L^{3/2}\) using \(\mathbf E 2^{\omega(u)}\ll e^L\), which follows by expanding over squarefree divisors. For the exceptional ranks, their reciprocal sum is bounded, so the same expansion with weight \(\exp(\tfrac12\log L)\) shows that the chance of more than \(L/\sqrt{\log L}\) exceptional prime divisors is \(\exp(-\omega(L))\). Each one contributes at most \(L\). Finally \(\log(u/\operatorname{rad}u)\) has uniformly bounded positive exponential moments of order \(\nu<1\): its exponential equals \(1*g\) with nonnegative multiplicative \(g\), \(g(p)=0\), and \(\sum_{a\ge2}g(p^a)/p^a=O_\nu(p^{\nu-2})\). Apply Markov at the threshold \(L^{3/2}\). Now Chernoff's inequality with the displayed Euler bound proves the stated estimate, optimizing over fixed \(\lambda\).

## Stronger GRH consequence without a smooth-number estimate

Under the Dedekind GRH assumption used in the small tame-index sieve, for every sufficiently small fixed \(t>0\) one has
\[
 \limsup_{X\to\infty}\mathbf P_{u\ {\rm odd}\le X}
      [\,W_s(u)\le u^{1+t}\,]\ll_s t .
\]
More generally \(W_s(u)\ge u\exp(\log u/f(u))\) on a density-one set for every \(f(u)\to\infty\).

Indeed, for small \(\delta>0\), call a large prime rank \(r\) bad if any actual primitive prime at that rank has tame index \(k\le r^\delta\). Apply the preceding small-index estimate on dyadic intervals with \(K=(2R)^\delta\). The cumulative bad log weight is
\[
 \sum_{\substack{r\le X\\r\ {\rm bad}}}\frac{\log r}{r}
 \ll_s \delta\log X+\log\log X ,
\]
uniformly for \(\delta\) below a sufficiently small fixed constant. This follows by multiplying the dyadic count by \(O(\log R/R)\) and summing. Hence the total \(\log r\) of bad prime divisors of a random odd \(u\) has expectation of this order. Outside a proportion \(O_s(\delta+\log\log X/\log X)\), for \(u\ge\sqrt X\) that bad mass is at most \(\tfrac14\log u\). Apart from the bounded initial ranks and \(\log(u/\operatorname{rad}u)\), the other prime rank divisors have total log mass at least \(\tfrac34\log u\). For each good divisor the actual covering witness satisfies \(p_r\ge r^{1+\delta}\). After the rad loss is charged, the excess \(\log W_s(u)-\log u\) is at least \(\tfrac12\delta\log u\), except where the rad loss exceeds a fixed small multiple of \(\delta\log X\). Its exponential tail was proved above. For fixed \(t\) use \(\delta=4t\). For varying \(f\), replace it by a nondecreasing minorant if necessary and use \(\delta_X=\max(C\log\log X/\log X,4/f(\sqrt X))\), with \(C\) large. The exceptional proportion tends to zero. This still does not establish a contradiction to the whole-cover hypothesis.
