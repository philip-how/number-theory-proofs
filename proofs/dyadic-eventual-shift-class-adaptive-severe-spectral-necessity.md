# Shift-class-adaptive severe spectral necessity at nonreal height .46

1 January 2027. Strengthens the published fixed-shift severe spectral obstruction by using the sharper weighted Brun–Titchmarsh integral and the actual 2-adic compatibility ratios of distinct shift classes. Concerns the opposite eventual-squarefree question, not finding a fixed shift with infinitely many squarefree values. Uses Ogarko Proposition 7.1 as a cited theorem, finite Kummer/Chebotarev, and the previously established signed asymmetric smoothing; no new analytic conjecture is assumed in the necessity direction.

Let c>0 be hypothetical eventually good, meaning every sufficiently large 2^n+c is squarefree. Necessarily 4∤c, and for c even divide by 2 to reduce to an odd c0; c0=1 is ruled out by p=3. Define E(β*)={ell odd prime: L_ell has a nontrivial zero β+iγ with β>β*, 0<|γ|≤.46}, where L_ell is the entire nonabelian factor of K_ell=Q(ζ_ell,2^(1/ell)).
Then the reciprocal sum over E(β*) must diverge for each applicable row:
- arbitrary odd reduced c0: β*=.50123;
- nonsquare c0: β*=.50305;
- fourth-power c0: β*=.50355;
- squarefree c0: β*=.50575.

More precisely, in every sufficiently large (X,11X), for every sufficiently large fixed Z, the severe indices Z<ell<(11X)^α with β>β*, .3/log X<|γ|≤.46 have reciprocal sum >m/20, where the positive m and corresponding α are given below. Conversely convergence rules out the corresponding shift class and, for each fixed member of that class whose local density bound applies, forces ≫_c X/log X distinct active ordinary recurrent-square primes in each sufficiently large fixed-ratio interval. For the squarefree class, if c0 is not divisible by 3·5·11, it is excluded from eventual goodness immediately by one of these fixed ordinary primes (no quantitative recurrent-prime claim for such a c0 from this particular row). This is a substantial horizontal weakening for restricted shift classes at the same small fixed nonreal height.

## 1. Class-dependent finite Kummer density

Use the complete proof of the finite compatibility ratio in dyadic-eventual-squarefree-ordinary-residual-tail.md, §§2.2–2.4. For odd c0=d^h with d not perfect power, d0 its squarefree kernel, put D=∏_{q≥3 prime}(1−q/(q³−1)) and λ=∏_{q|d0}(-q/(q³−q−1)). The finite tests through any fixed Z including all factors of d0 have limiting natural compatible density as H→∞ bounded below by D times the corresponding ratio, since the odd finite product ≥D. In particular:
- arbitrary c0 odd >1 ratio≥855/1288;
- h odd (nonsquare) ratio≥879/1288;
- 4|h ratio≥11/16;
- h=1 (squarefree) ratio≥(159−47|λ|)/224.

If c0 is eventually good it must be divisible by each of 3,5,11. Indeed 2 has full multiplicative order modulo each (respectively 2,4,10) and is ordinary there (2^(p−1) not 1 mod p², namely 4 mod9, 16 mod25, 56 mod121). If c0 is a unit mod any such p, −c0 belongs to the generated subgroup and ordinary lift gives recurrent p². In the squarefree case d=c0 so d0 contains 3,5,11, giving |λ|≤(3/23)(5/119)(11/1319). All other factors have absolute value <1. Outside this necessary divisibility, c0 is not good irrespective of spectral assumptions.

The certified product calculation in dyadic-eventual-spectral-refined-arithmetic-density.md gives D>.8063405 and (855/1288)D>.5352648. Define exact lower density numbers B by .5352648 for the arbitrary class, .8063405·879/1288 for nonsquare, .8063405·11/16 for fourth power, and .8063405·(159−47·(3/23)(5/119)(11/1319))/224 for squarefree with the required divisibility. These are strict lower bounds for the finite compatibility density if H is sufficiently large after fixing Z.

## 2. Weighted large-index loss with exact parameter margin

Ogarko arXiv:2612.36233v2 Proposition 7.1 and the previous profile F give I=1728/385, R/I<.5254231. For each fixed α∈(0,1/2), the weighted loss from deleting all primes with residual-index prime ell≥p^α is at most I·2log((1−α)/α) times the scale plus o(scale), using the sharpened BT argument in the appendix of dyadic-eventual-squarefree-finite-power-ray-classification.md: keep the denominator (1−u) for u=log ell/log scale, integrate 2du/(u(1−u)) from α to 1/2, and delete the remaining larger ell by the small-order product bound. This holds uniformly for the fixed α in each row and does not assume any distribution of Wieferich primes beyond the cited Ogarko profile.

Let z=(1−α)/α−1. For 0<z<1, use 2log((1−α)/α)<2(z−z²/2+z³/3). Define
 m=B−.5254231−2(z−z²/2+z³/3).
The following are exact rational comparisons (decimal lower bounds rounded down):
| class | β* | α | m > | β* + α(1+2(β*−.501)^2) < |
| arbitrary | .50123 | .4987699 | .0000008798 | .999999953 |
| nonsquare | .50305 | .49694 | .0003864 | .999994177 |
| fourth power | .50355 | .49643 | .0003754 | .999986457 |
| squarefree containing 3·5·11 | .50575 | .49419 | .0004446 | .999962301 |

For reproducibility, these are rational expressions only: e.g. in arbitrary row m=3275149364278281572849/3722390785730822792970000000; spectral exponent=49999997638492771/50000000000000000. In nonsquare, fourth-power and squarefree rows the respective exact margins are 10906616954085905363/28225373851898320000000, 7350032191557389613/19574651496113120000000, 5470812761710955621191837/12302511180714346646880000000. All strictly positive.

Take n=floor(11X/12) in the profile, support [12/11,12], max F=4/5. As in previous proof bounded endpoint rounding and log(12n)/logX→1, so the surviving compatible ordinary count exceeds 5m X/logX for all sufficiently large X (exact conversion constant (11/12) I (5/4)=36/7>5). Every survivor has all residual-index factors below p^α.

## 3. Same signed low-height spectral estimates, moderate contribution removed

The published signed asymmetric smoothing and endpoint-band lemma (dyadic-eventual-spectral-endpoint-band-removal.md) bounds complete-splitting prime counts uniformly for α≤.4989:
- real zeros and nonreal pairs at |γ|≤.3/logX contribute nonpositively;
- β≤.501 summed costs o(X);
- |γ|≥.46, positive cyclotomic terms, contour and high errors cost X b(Z)+o(X), b(Z)→0.
All remain valid upon restricting to the smaller α of each row. For intermediate .501<β≤β*, x=β−.501 lies in [0,.00475]. The displayed asymmetric cumulant K has K''(x)=.2+Σλ_i u_i² exp(u_i x), Σλ_i u_i²=3.650986226, max u_i=5.5. Using exp(t)≤1/(1−t) for 0≤t<1, K''(x)≤.2+3.650986226/(1−5.5·.00475)<4 exactly. Hence Re K(x+iγ)≤K(x)≤2x². The normalized field contribution from all such moderate zeros is
 O(X^β* (1+log ell)^(3/2) ell^{2(β*−.501)^2}),
by the same standard fixed-height zero count and exact nonabelian multiplicity cancellation. Sum even over all integer ell≤(11X)^α. The exponent in the final column of the table is strictly <1, so this entire contribution is o(X) without a zero-density or simple-zero assumption.

Thus the union of split primes in fields Z<ell<(11X)^α that contain no severe nonreal zero with .3/log X<|γ|≤.46 costs <m X/log X for any sufficiently large fixed Z and then X sufficiently large. Under eventual goodness each finite-compatible ordinary survivor must split in some medium field: otherwise every residual-index prime factor is tested with its actual full depth, making the prime active and ordinary-lift recurrent. Consequently >4m X/log X distinct survivors must split in the severe fields. Each field costs ≤50 X/(ell log X) distinct primes by BT, so the reciprocal sum is >4m/50>m/20. Since Z can be arbitrarily large, divergence follows.

Conversely if the reciprocal sum of E(β*) converges, choose Z also making the exceptional field union <m X/logX. More than 3m X/logX ordinary compatible primes remain genuinely active on each sufficiently large interval. The argument applies to every fixed applicable c0; in squarefree class the bound B uses the necessary divisibility as described. This proves claims, with no changes to the existing signed phase proof and no assumption on real zeros or high zeros.

## Scope

The arbitrary row strengthens the previous .501189 threshold at the same small fixed nonreal height and makes the stronger-huge-height subpolynomial finite-ray theorem from this pass redundant (convergence of the latter's bigger exceptional set would already exclude all G). The substantially stronger thresholds for nonsquare and squarefree shifts follow from their actual 2-adic density advantages. There is no assertion that any exceptional reciprocal sum actually converges. The fixed-shift squarefree-infinitude cases remain open.


## 5. Exact prime-power shift-height compatibility and stronger thresholds

The exact prime-power compatibility calculation strengthens the fourth-power row and yields sharper classes when the perfect-power exponent is divisible by 15.

Write the odd reduction c=d^h>1, d primitive (not a perfect power), d0 its squarefree kernel. At an odd q and exact index depth k≥1, the primitive logarithms of 2,d are independent and uniform modulo q^k, with -1 irrelevant in the q-primary component. Write e=v_q(h). If k≤e compatibility is automatic; for k>e, incompatibility is the sum over 2-log valuation j>e of its probability times the conditional probability that h times the d-log is not divisible by q^j. This is q^(-e)(1−q^(-2(k−e)))/(q+1). In particular the exact loss over the geometric depth masses q^(-k) used in the prior finite Kummer calculation is
 q^(-2e)/(q+1)·(1/(q−1)−1/(q³−1)) = q^(1−2e)/(q³−1).
Thus D(q,e)=1−q^(1−2e)/(q³−1). The exact Legendre correlation for q|d0 is −(1−D(q,e))/D(q,e), because all losses are in the q-th cyclotomic trivial residue class, and the otherwise balanced Legendre signs have mean zero. Put lambda_h equal to the product of these correlations over q|d0. The finite product and correlation formulas of the prior proof apply unchanged with these exact factors. Enlarge the finite set to include all factors of d0 and h. The total odd factor is at least D_h=∏_{q odd prime}D(q,v_q(h))≥D>.8063405, and |lambda_h|≤3/23.

For odd h the prior exact ratio is (159+(28(-1)^u+19)lambda_h)/224 with u=(d0+1)/2 mod2: multiplication by an odd h preserves all valuations of the 2-primary d-log, and the same mod2 parity. For v2(h)=1 the prior ratio (75+5lambda_h)/112 remains exact. For a=v2(h)≥2 we now compute the exact ratio rather than the previous lower bound 11/16.

At p≡3,5 mod8 all pass; p≡7 all fail. For k=v2(p−1)≥3 with mass 2^(-k), log2/2 is uniform modulo 2^(k−1). Write log(-c)=2^(k−1)+2^a h0 t, h0 odd, parity of t specified by L=(d/p) with weighted probabilities (1±lambda_h)/2. For k≤a the failure is 2^(-(k−1)); its sum over 3≤k≤a is 1/24−(2/3)4^(-a) (zero if a=2). At k=a+1, L=−1 cancels the logarithm mod2^k, while L=1 gives failure 2^(-a); weighted loss is (1+lambda_h)4^(-a)/4. At k≥a+2, L=−1 gives valuation a and failure 2^(-a). For L=1 the shifted t is uniformly even, and geometric averaging gives failure 2^(-a)(1−4^(-(k−a−1)))/3. Summing the last range gives (9−5lambda_h)4^(-a)/28. The total two-adic loss from 3/4 is 1/24+(-4+3lambda_h)4^(-a)/42. Therefore the exact compatibility ratio is 17/24+(4−3lambda_h)/(42·4^a), in particular ≥17/24.

When 15|h, the exact odd factors imply D_h≥D·(77/69)·(619/595). For q=3,5 the correlation absolute values are at most 1/77,1/619 respectively; for q≥7 it is at most 7/335. Because d0>1, |lambda_h|≤7/335. For any h divisible by 15 the 2-ratio is ≥(75−5·7/335)/112 (both odd h and a≥2 yield larger lower bounds). For odd h divisible by15 use the stronger lower bound (159−47·7/335)/224.

Apply previous spectral proof with exact B as below, the analytic bound R/I<.5254231, z=(1−alpha)/alpha−1, m=B−.5254231−2(z−z²/2+z³/3). Taylor bound K''≤.2+3.650986226/(1−5.5(β−.501))<M. Direct rational substitution gives:
| class | B | β | α | M | m> | β+α(1+M(β−.501)^2/2)< |
| 4 divides h | .8063405·17/24 | .50565 | .49429 | 4 | .0000526 | .999961376 |
| 15 divides h | .8063405·77/69·619/595·(75−5·7/335)/112 | .5123 | .4875 | 4.2 | .0005488 | .999930723 |
| 15 divides h, h odd | .8063405·77/69·619/595·(159−47·7/335)/224 | .5163 | .4833 | 4.3 | .0012936 | .999843242 |
All decimals in expressions are exact rationals (last two columns rounded conservatively). The moderate sum remains o(X); the previously established error estimates are uniform for smaller fixed alpha. Thus eventual squarefreeness forces reciprocal divergence of severe nonreal field indices with real part β or greater (strict >β in the severe definition), at height ≤.46. Conversely convergence forces positive proportions of distinct active ordinary recurring-square primes for all fixed shifts in the applicable class. This improves the fourth-power threshold of the base note and gives stronger thresholds for high odd perfect power shifts, without claiming any actual such convergence.

Source and scope: same Ogarko Proposition 7.1 and previous finite compatibility/signed smoothing proofs as sections 1–3 above. The estimates are for a fixed actual shift and its exact exponent h, and do not imply the original #1102 target.
