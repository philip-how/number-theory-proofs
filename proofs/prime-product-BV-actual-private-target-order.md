# Critical inherited private-native rank: product-prime BV and height window

1 January 2027. Direct fixed +3 continuation of [all-proper-subproduct inherited native critical rank](all-proper-subproduct-inherited-native-critical-rank.md). The remaining private-native inheritance band is f~X^j up to logarithms when old subproduct length j≤residual length b. We obtain unconditional low-private-rank exclusion and, if b>2j, a genuine modular prime-product average estimate that sharply narrows the critical log and height window. No abc, native sparsity or global repeat cap; the central residual case remains open.

Fix k=j+b≥2, distinct primes in (X,LX], L>1 fixed, M∼(L−1)X/logX. Sample unordered k-prime products n. For inherited common-native p² at old proper subproduct m of j factors and new n=mℓ, write d=ord_p(2), D=d (native), g=gcd(m,d), t=ω(g)≥1, f=d/g=ord_p(−3), a=j−t, m=g v. The actual old phase v is one class mod f; the inherited residual ℓ≡1 mod f. The intrinsic p determines f and g uniquely. The linked previous theorem (unconditional) eliminates j>b and, for j≤b, restricts density-one inherited sources to
    X^j/(logX)^k < f ≤ O(X^j(logX)^k).                     (C)
Here and below we may discard every previously proved exceptional row bank.

## 1. Unconditional low-private-gcd exclusion within (C)

Since d=g f≤O(X^(t+j)(logX)^k), rank-two supporting-prime inventory gives total candidate primes
    O((X^(j+t)(logX)^k)^(3/2))
(the unsimplified log-price saving is not needed). For every p in (C), g fixed, and numerical v has length O(X^(j−t)), which is strictly smaller than f for t≥1. Thus at most one old m per p. Residual ℓ integer spacing gives O(1+X^b/f)=O(X^(b−j)(logX)^k) possibilities because b≥j. Total affected rows at most
    O(X^(b+j/2+3t/2) (logX)^(5k/2)).
Relative to total ≍M^k this tends zero whenever 3t<j. Hence the critical native inherited band for any such low private gcd rank is entirely removed UNCONDITIONALLY. The rank-two logmass inventory applies to these actual p because 2 and −3 lie in the same cyclic subgroup (and even modulo p² here). This does not affect full-private or t≥j/3 critical branches.

## 2. Uniform averaged modular distribution for products of b balanced primes

Let P be the interval prime set, b≥2 fixed. For modulus f let M_f=# {s∈P:(s,f)=1}, and R_b(f) count ORDERED b-tuples of primes from P (allow repetitions for this upper-counting application) whose product is 1 mod f. Fix κ>0 and Q≤X^(b/2−κ). Then for every fixed A>0,
    Σ_{f≤Q} |R_b(f)−M_f^b/φ(f)| ≪_{A,b,κ,L} M^b/(logX)^A.       (BV)
This follows directly from primitive character large sieve and Siegel–Walfisz, not an unproved modular prime-product distribution input.

Proof. Character orthogonality gives the nonprincipal remainder bounded by
    (1/φ(f)) Σ_{χ mod f, χ≠χ0} |S_f(χ)|^b,
where S_f(χ)=Σ_{s∈P}χ(s), characters vanish at nonunits. For a character induced by primitive χ* of conductor q|f, the corresponding interval sum S_q(χ*) differs only at balanced primes dividing f but not q. Since f≤X^(b/2−κ), there are O_b(1) such primes. Thus |S_f(χ)|^b≪_b |S_q(χ*)|^b+1. The +1 contributes O_b(Q), negligible against M^b/log^A. Nonprincipal characters have nontrivial conductor. Sum over conductor q, using φ(qh)≥φ(q)φ(h) and elementary Σ_{h≤T}1/φ(h)≪log(2T):
    Σ_{f≤Q}|error| ≪ Q + log(2Q) Σ_{1<q≤Q} φ(q)^(−1) Σ_{χ* modq} |S_q(χ*)|^b.       (3)

Small q≤(logX)^B (B fixed large to choose later) are handled by standard Siegel–Walfisz: nonprincipal χ* then have |S_q|≪_{B,C} X/log^C X for every fixed C (subtract two endpoint sums); choosing C large covers their total log cost.

For dyadic conductors R<q≤2R with R≥(logX)^B, put u=floor(b/2), v=b−u, both≥1. The powers S^u and S^v are character sums of integer Dirichlet polynomials A_u,A_v, supported in [1,(LX)^u] and [1,(LX)^v]. Their coefficients count ordered prime products, bounded pointwise by u! or v! by unique factorization, total coefficient sum M^u or M^v; hence squared norm ≪_b M^u or M^v. Cauchy–Schwarz followed by the standard multiplicative primitive large sieve (weight q/φ(q)) gives
    Σ_{R<q≤2R} 1/φ(q) Σ_{χ* modq}|S_q|^b
       ≪_b (1/R) [(X^u+R²)(X^v+R²) M^b]^(1/2).
Relative to M^b this is
    ≪_b (logX)^(b/2) [1/R + X^(−u/2) + X^(−v/2) + R/X^(b/2)]
by expanding the product of the two square-root factors. Since R≤Q≤X^(b/2−κ) and R≥(logX)^B, choose B large depending on A; this is tiny enough after O(logX) bands and the external logQ factor in (3). This proves (BV), including imprimitive moduli and repeated prime factors. The restriction to distinct residual primes and disjoint old factors can only reduce the actual inheritance counts.

## 3. Apply (BV) to the critical inherited native phase when b>2j

If b>2j, the entire critical f band (C) lies within Q=X^j(logX)^k≤X^(b/2−κ) for some fixed κ>0 and large X. For each f in (C) let w_f count actual distinct old (m,p) pairs in this critical private-native band, t fixed or any t≥1. Each p determines g and old v phase, and old v is less than f, so at most one old m for each p. Primitive cyclotomic logheight of Φ_f(−3) controls these p (p² divides it). If additionally restrict log p≥W≥c logX, then
    w_f ≪ φ(f)/W,
    Σ_f w_f ≪ M^j X^j/W.                                 (4)
First inequality: elementary log Φ_f(−3)=φ(f)log3+O(1), actual p² consumes ≥2W. Second inequality: count all old row log masses log(2^m+3)=O_L(X^j), each p consumes ≥2W. No abc or native count.

Actual directed inherited tuples ≤Σ_f w_f R_b(f). By (BV) and max w_f≪X^j(logX)^k/W, total error after replacing R_b with M_f^b/φ(f) is o(M^{j+b}), choosing A arbitrarily large to absorb the fixed log factors. Main bound ≤M^b Σ_f w_f/φ(f).

Elementary # {f:φ(f)≤Z}≪ Z: for f≤Z trivial, and dyadic f~T>Z use bounded mean (f/φ(f))² (expand product over primes, convergent divisor average); Markov gives O(Z²/T) such f, summable. Thus splitting by φ(f) at any Z gives
    Σ_f w_f/φ(f) ≪ (Z + M^j X^j/Z)/W.
Take Z=(M^j X^j)^(1/2) comparable to X^j/(logX)^(j/2). Relative to M^j, the bound is
    O((logX)^(j/2)/W).
Therefore, for ANY fixed w(X)→∞, on density-one balanced target rows there is NO inherited critical private-native source with
    log p ≥ (logX)^(j/2) w(X),      provided b>2j.            (5)
For j=2 this is an actual near-polynomial height restriction p≤X^{w(X)} for any diverging w, or quantitatively relative count O(1/C) for logp≥C logX (fixed large C). For j=1 the elementary p>X gives a stronger complete exclusion already proved. For j≥3 the bound removes super-polylog logarithmic heights beyond the displayed exponent. No native sparsity assumption.

Without a high-p restriction, take W=logX in (4). For any fixed ε>0, f≤X^j/(logX)^(j−1+ε) has main relative O(f-bound/(M^j logX))=o(1) using w_f/φ(f)≤O(1/logX). For f≥X^j/(logX)^(1−ε), total old mass and φ(f)≫f/loglog f give main relative O(loglogX/(logX)^ε)=o(1). Together with (BV) error, density-one inherited private-native critical sources can now only occur in
    X^j/(logX)^(j−1+ε) < f < X^j/(logX)^(1−ε),     b>2j.    (6)
For j=2 this confines the actual target order to X²/(logX)^(1+o(1)), rather than the original wide logarithmic window. For j≥3 the residual log exponents still range between roughly 1 and j−1. This is a genuine new modular prime-product distribution consequence but does not eliminate the surviving central band.

## 4. General height-adaptive restriction in (C), no product BV needed

For arbitrary j≤b (including b≤2j), the elementary dual-phase bound of the linked previous theorem with logp≥W replaces its logX denominator by W, and elementary total old incidents ≤M^j X^j/W. To eliminate all W≥(logX)^(b+j/2+ε), split at H*=X^j/(logX)^(j/2). For f≤H*, the dual-phase terms after normalization by M^k are dominated by O((logX)^(k−j/2)/W)=o(1); H² term also ≤O((logX)^(k−j)/W) since 2j≤k, and the remaining terms have fixed power saving. For f>H*, each old p gives O(1+X^b/H*) numerical residual products. Relative count with total old bound is
    O(X^(j−b)(logX)^b/W + X^j(logX)^b/(W H*))=o(1),
including j=b. This yields unconditional surviving height restriction
    log p < (logX)^(b+j/2+ε)
for every fixed ε>0 on density-one target rows in all critical j≤b. The BV version (5) sharply improves it when b>2j.

These are actual recurrence restrictions, not exclusions of divisor-new native or ordinary first-hit owners. The surviving balanced inherited critical case t≥j/3, f in the remaining log window, and sufficiently low p height remains open. No fixed-shift squarefree-infinitude.


# Supplement 1: Endpoint product-prime average sharpens actual private target-order cutoffs

1 January 2027. Refines the prime-product BV proof in the preceding argument by retaining the conductor-multiple weight on each dyad. Applies to ACTUAL supporting contacts (tame or common-native square) in all fixed balanced prime-product banks, and improves critical inherited-native recurrence at b=2j. Fully unconditional; no ordinary first-hit or common-native bank closure.

## 1. Endpoint averaged error, uniform in residue

Let P be primes in (X,LX], M~(L−1)X/log X, b≥2 fixed. For modulus f and unit a define
    R_b(f,a)=#{ordered (s_1,...,s_b)∈P^b: ∏s_i≡a modf},
    M_f=#{s∈P:(s,f)=1}.
The preceding character proof works uniformly for max over unit residue a (all nonprincipal terms were bounded absolutely). For 1≤Q≤X^(b/2), it moreover yields
    Σ_{f≤Q} max_{(a,f)=1} |R_b(f,a)−M_f^b/φ(f)|
      ≪_{A,b,L} M^b [ Q (logX)^(b/2)/X^(b/2) + (logX)^(-A) ]           (E)
for any fixed A>0.

To check the endpoint refinement: an imprimitive character of conductor q occurs at multiples f=qh. The associated prime sum differs from primitive at most O_b(1) times because f polynomial in X and only balanced prime divisors can be omitted. Bounding |S_f|^b≪|S_q|^b+1 gives extra total O(Q), negligible. The weight sum over multiples is ≤C log(2Q/q)/φ(q), as φ(qh)≥φ(q)φ(h) and Σ_{h≤T}1/φ(h)≪log(2T). Retain this sharper LOG OF THE RATIO when grouping conductors q~R. Small conductors ≤(logX)^B use SW and cost arbitrary negative log powers after choosing B,C large. For larger dyads, the identical primitive large sieve and Cauchy on powers u=floor(b/2), v=b-u yields relative to M^b
    ≪ (logX)^(b/2)[1/R + X^(−u/2)+X^(−v/2)+R/X^(b/2)].
Multiply by log(2Q/R) and sum all dyads. The 1/R term gives O(logX/(logX)^B) before the prefactor; X^{-u/2},X^{-v/2} terms cost at most O(log²X), harmless. The last term is O(Q/X^(b/2)) with NO additional log, since Σ_{dyadic R≤Q} R log(2Q/R)≪Q by geometric summation. This proves (E). If Q≤(logX)^B entirely, SW already suffices; the extra O(Q) is negligible since b≥2 and Q≤X^(b/2). The proof uses standard SW and primitive multiplicative large sieve only, no distribution assumption beyond square-root modulus. Repeated prime tuples harmless for upper bounds.

## 2. Actual private target-order cutoff on balanced k-prime rows

Fix k≥2 and a private gcd stratum t≥1, t<k, of ACTUAL tame contacts p|2^n+3 with n an unordered product of k distinct balanced primes. Put d=ord_p(2), g=gcd(d,n) with t prime factors, f=d/g=ord_p(−3), n=g m, b=k−t. As before p,f determine g uniquely, and m is a product of b remaining primes in one REDUCED residue class modf (gcd(m,f)=1 from actual gcd definition). For each f, all candidates p≥g f+1≥X^t are primitive primes of Φ_f(−3). The uniform size log|Φ_f(−3)|=φ(f)log3+O(1) gives candidate budget O(φ(f)/logX), rather than the earlier f/logX. This argument applies even to depth-one tame contacts; for native squareowners p² divides this primitive value, only improves the constant, and if higher target native depth h known budget divided by h.

For f≤H, use (E) with Q=H≤X^(b/2). Main count ≤M^b Σ_{f≤H} O(φ(f)/logX)/φ(f)=O(M^b H/logX). Error weighted by max candidate count O(H/logX) and using uniform max residue error in (E). Relative to M^k, total bad-row bound is
    O( H (log X)^(t−1)/X^t
       + H² (log X)^(t+b/2−1)/X^(t+b/2)
       + H (log X)^(t−1−A)/X^t ).                      (1)
Hence density-one balanced rows simultaneously avoid all contacts with f≤H in these regimes:
- b>2t (k>3t): take H=o(X^t/(logX)^(t−1)), the second term has fixed power saving. This is a full logarithmic gain over the earlier Selberg phase cutoff o(X^t loglogX/(logX)^(2t−1)).
- b=2t (k=3t): take H=o(X^t/(logX)^(t−1/2)), by the second term; first automatically small. Again stronger than the previous Selberg cutoff for all t≥1. Actual d,p>g H in each nonzero private stratum.
- t=1 and b≥2: independently the uniform two-prime product upper sieve for modulus f≤X (proved in the prior inheritance notes) gives main bound O(M^b H/logX) directly, hence H=o(X) valid in this whole regime, including k=3 where it strengthens the endpoint average by √logX.

These are unconditional ACTUAL depth-one/native rank floors; the earlier ordinary square lifted-period theorem gives substantially higher polynomial rank in that ordinary case, so no ordinary claim is worsened. Finite union over t gives simultaneous density-one row bank.

## 3. Critical inherited-native case at b=2j

For old proper divisor length j≥2, residual b=2j, private common-native critical f as before, p,f,g determine at most one old m because its residual old v length X^(j−t)<f throughout the already proved critical band (discard lower f). Apply (E) to residual ℓ≡1 modf, candidate w_f≤C φ(f)/logX. For critical f≤H, relative inherited count main H log^{j−1}/X^j and error H² log^{2j−1}/X^(2j), as in (1) with t replaced by j. Thus low critical f≤X^j/(logX)^(j−1/2+ε) can be removed entirely for any ε>0, substantially sharpening the earlier f≥X^j/(logX)^k threshold even at this formerly borderline b=2j. For b>2j the stronger previous BV window remains.

There is also an improved height ceiling at b=2j: impose logp≥W and split at H=X^j=X^(b/2). For f≤H weighted BV main and error relative become O(log^j X/W + log^(2j)X/W), by replacing logX candidate denominator with W. For f>H, elementary total old incidents O(M^j X^j/W) and residual integer spacing O(X^b/H+1) give relative O(log^(2j)X/W). Therefore any W=log^(2j)X·w(X), w→∞, eliminates these high-p inherited profiles on density-one rows. The prior no-BV height ceiling exponent b+j/2=2.5j is improved to 2j at the boundary.

These results narrow actual inherited or tame native rank profiles but leave the critical central recurrence band and all arbitrary new squareowner branches possible. No fixed-shift squarefree-infinitude theorem.


# Supplement 2: Critical native inheritance: depth-weighted and balanced-factor order exclusions

1 January 2027. Short refinements to the first argument above. Same fixed +3, old j-prime divisor m, residual b-prime product ℓ, private common-native inherited p, critical f window, and b>2j so unconditional prime-product BV applies. No abc/native count.

## 1. Old actual depth and target-native depth enter separately

In the critical band f≫X^j/(logX)^k, each actual candidate p has unique f=ord_p(−3), g=d/f, and at most one old m (old v product of j−t primes shorter than f). Let W≤log p be a prescribed lower logarithmic height, h_o≤v_p(2^m+3) a prescribed minimum OLD repeat depth, and h_t≤v_p(3^(p−1)−1) a prescribed minimum TARGET native depth. Both h_o,h_t≥2 for inherited common-native repeats. Since p primitive order f of −3 and p∤f, its entire target native valuation occurs in Φ_f(−3): valuation of (−3)^f−1 equals v_p(3^(p−1)−1) by LTE as (p−1)/f coprime p, and other cyclotomic factors absent modp. Thus actual candidate count weights refine (4) of the first argument above to
    w_f ≪ φ(f)/(h_t W),
    Σ w_f ≪ M^j X^j/(h_o W).
The latter counts actual old log mass consumption, not just primitive target mass. Either depth may grow independently; no assumption of equal depths.

As there, apply unconditional product-prime BV for b>2j (critical f≤X^j polylog) with arbitrarily large log saving; max w_f only decreases by imposing additional depth restriction, so weighted error remains o(M^(j+b)). Main relative count is bounded, splitting by φ(f)≤Z and >Z and using #{f:φ(f)≤Z}≪Z, by
    O( Z/(M^j h_t W) + X^j/(Z h_o W) ).
Take Z=(M^j X^j h_t/h_o)^(1/2), giving
    O( (logX)^(j/2) / [ W sqrt(h_o h_t) ] ).             (1)
If Z<1 the first count is zero and the high contribution is even no larger; equivalently one may treat that extreme separately by total old incidence. All bounds uniform for the actual prescribed numerical depth/height cutoffs.

Thus any fixed profiles for which W√(h_o h_t)≫(logX)^(j/2) are absent density-one. In particular for j=2, b>4, the existing p≥g f gives logp≫logX automatically, and either h_o→∞ or h_t→∞ alone makes (1) o(1). So all inherited common-native old actual depths and target native depths are TIGHT: for every growing threshold, density-one balanced target rows have no such critical inherited source beyond it. Quantitatively a fixed depth threshold H costs O(1/√H) when the other depth held≥2. Also high logp/logX tail is O(1/C) at cutoff p>X^C. These restrict deep actual inherited profiles; no claim bounded depth-two generic owners absent.

## 2. Contaminated target order f (balanced primes inside f)

Fix integer r0≥1 and ask only for critical f divisible by at least r0 DISTINCT primes from the balanced interval (X,LX], whether or not they belong to old/target exponent factors. For any H the count of such integers f≤H is
    ≪ H (Σ_{q prime in (X,LX]}1/q)^{r0} ≪ H/(logX)^{r0}
by union over r0-prime products dividing f; if H is too small the count is zero anyway. In the BV main sum, use the unweighted cap w_f≪φ(f)/logX and split f≤H versus f>H. Low main relative bound now
    O(H/(M^j(logX)^(r0+1))),
while high main via total old incidence and φ(f)≫f/loglog f remains
    O(X^j loglogX/(H logX)).
For r0≥j−1 choose H=X^j/√logX: low term O((logX)^(j−r0−3/2))=o(1), high term O(loglogX/√logX)=o(1). BV error negligible as before. Thus all critical inherited private-native sources with f containing at least j−1 balanced prime factors are absent density-one for b>2j. In particular for j=2, b>4, surviving native critical target order f has NO prime factor in (X,LX] whatsoever. This includes exclusion of any overlap between f and a balanced old prime factor, not merely the actual residual primes (which were already coprime to f by ℓ≡1 modf).

Both statements are restricted to the actual inherited critical band; untouched common-native first hits at the new exponent and ordinary squareowners remain possible. No fixed-shift squarefree-infinitude theorem.


AI-assisted research note; internally checked, not externally refereed.
