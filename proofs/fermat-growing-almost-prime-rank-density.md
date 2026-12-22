# Conditional Fermat squarefree laws on growing almost-prime layers

22 December 2026. This sharpens the [previous fixed-layer conditional density law](fermat-squarefree-density-from-wieferich-rank-counts.md) in two ways: the checked rational abc size bound permits a weaker Wieferich-count assumption, and the counting argument handles a growing number of prime factors with a relative error on the good-prime subfamily. The Wieferich counting assumption is not established. Neither fixed-shift case of Erdős #1102 is solved by this result. Independent mathematical reasoning audits passed; no human peer review or priority claim.

Fix squarefree Fermat seed B+1, B=2^(2^s), odd exponent m. Bad rank set R contains all odd d with a Wieferich prime of exact order 2^(s+1)d, d>1 (deduplicate). Let W_s(Y) count such W primes ≤Y. Let G be odd primes not in R; delta_-,delta_+ lower/upper relative natural densities of G, assume delta_->0 for relative estimates; H_G(X)=sum_{q≤X,q∈G}1/q, L=loglog X.

Use the [checked explicit rational abc statement](https://math.mit.edu/~drew/abc-lean/#abc_explicit), with the same optimized threshold as in the [radical-deficit note](factorial-radical-deficit-checked-abc.md): logK_j=2^(2^(12j+89)), exponent 1+1/(j+1). For N=B^d+1, H=logN, choose j=floor((log_2 log_2 sqrt H−89)/12). Then logK_j≤sqrt H, j=(loglog H)/(12log2)+O(1), and log N−log rad(N)≤(12log2+o(1))H/loglog H. Thus any repeated prime at depth e obeys (e−1)log p≤(C_s+o(1)) d/loglog d, C_s=12 (log2)^2 2^s. It follows if W_s(Y)=O(logY log_3Y/log_2Y) then total bad rank count R(t)≪t/logt; if W little-oh then R(t)=o(t/logt). Limsup coefficient C in W scale gives limsup R(t)/(t/logt)≤C C_s. Proof select one provider per rank d≤t; distinct ranks distinct prime providers, every such provider ≤Y=exp((C_s+ε)t/loglogt) for large t, and ratio normalization ~ (C_s+ε)t/logt. Consequences:
- If cofinite prime-rank cover, necessary liminf W_s(Y)/(log Y log_3Y/log_2Y)≥1/C_s; any strict deficit gives positive upper good prime relative density ≥1−C_s liminf; analogous sum across seed colors and common max C for simultaneous.
- For density-zero good prime rank upper proportion, weighted sums of selected primes satisfy liminf Σ_{p≤Y,W prime rank}1/logp /(log_3Y)^2 ≥1/(2C_s), and Σ1/(logp log_3p) /log_3Y ≥1/C_s, by provider bound and prime harmonic summation. These improve the previous [four-log scales](effective-abc-high-square-witnesses.md). If p has depth ≥e, threshold augmented e−1 by radical deficit, and the [earlier saturation analysis](fermat-effective-abc-wieferich-spectrum.md) applies with the new scale M(Y)=log Y · log_3 Y/log_2 Y and time change Y_X(t)=exp(tX/loglog X).
- For Fermat seed indices s variable with no assumption squarefree, if eventually all seeds nonsquarefree distinct exact dyadic order witnesses, same cap applied n=2^s => log p ≤ (12(log2)^2+o(1)) 2^s/log s. Then for S=(log_2 logY)+(log_4Y)/log2−O(1), all s≤S have their selected witness ≤Y. So necessary W_puredyadic(Y)≥(log_2 logY)+(log_4Y)/log2−O(1) (here log_j denotes the j-fold natural logarithm, while log base 2 is written log₂). Strict opposing liminf coefficient in second-order normalization gives infinitely many true squarefree Fermat seeds. No upper W estimate.
- A sufficient natural-density condition is Σ_(p W of color)1/(logp log_3p)<∞, since d≫(logp) log_3p and rank reciprocal sum then converges, ordinary moduli summable; hereditary Harris and truncation.


## The growing-layer law

Let R be the bad-rank set and G the good odd-prime set as above. Suppose R(t)=#\{d≤t:d∈R\} ≪ t/log t, and the lower relative prime density delta_- of G is positive. Write H_G(X)=sum_{q≤X,q∈G}1/q and L=loglog X. Uniformly for integers k≥1 with k=o(√L), the relative proportion of odd m≤X with Ω(m)=k and B^m+1 squarefree lies between

  (delta_-−o(1))[H_G(X)/L]^(k−1)

and

  (delta_++o(1))[H_G(X)/L]^(k−1),

where Ω counts prime factors with multiplicity. In particular if the good prime ranks have relative natural density δ>0 then the proportion is asymptotic to δ [H_G(X)/L]^(k−1). For growing k this has logarithm k(log δ+o(1)); if H_G(X)=δ L+o(L/k), it is asymptotic to δ^k. Under a little-oh Wieferich-count hypothesis on the improved scale above, δ=1; when the bad prime harmonic weight is o(L/k) it gives relative density one even for growing k.

The deliberately relative error on good-prime-supported integers is essential, since the desired proportion may tend to zero. We give the elementary uniform counting proof.

### Restricted good-prime count

Let A_l^G(t) count integers ≤t supported on G with Ω=l. For H(t)=sum_{q≤t,q∈G}1/q ≍ loglog t, the reciprocal multiset weight R_j(t) over integers with j prime factors all in G∩[1,t] is the coefficient of z^j in

  product_{q≤t,q∈G}(1−z/q)^−1 = exp(H(t)z) exp(sum_{a≥2} z^a/a sum_{q≤t,q∈G}q^(−a)).

The latter exponential has nonnegative coefficients and its log is O(z²) for 0≤z≤1/2. Comparing coefficients, R_j(t)≤(H(t)^j/j!) exp(O((j/H(t))²)) for j≤k and j/H(t)≤1/2. The unordered distinct-prime reciprocal mass is at least (H(t)^j/j!)(1−O(j²/H(t)²)) by subtracting pairs of equal primes in the ordered product.

For l≥2 and t in [√X,X], take epsilon=max(L^(-1/4),k/√L), which tends to zero. Choose the l−1 smaller distinct primes at most t^(epsilon/(l−1)); their reciprocal sum differs from H(t) by O(log((l−1)/epsilon)+1) by Mertens. Thus the corresponding unordered reciprocal product sum is (1+o(1))H(t)^(l−1)/(l−1)! uniformly. The product v of all these factors is at most t^epsilon; choose the largest prime r∈[√t,t/v] from G. Its count is at least (delta_-−o(1))t/(v log t) uniformly by the definition of lower relative density, after subtracting the negligible count through √t. This gives the lower bound.

For the upper bound ignore integers m≤t/log²t, negligible compared with t/log t times H(t)^(l−1)/(l−1)! (this factor is ≥1 in our range). Any remaining largest prime r is at least (t/log²t)^(1/l), so for every cofactor v with actual such r the number of choices is O(l t/(v log t)). We show that those v>t^epsilon contribute negligible reciprocal weight even after this factor l. The nonnegative expansion log v=sum_{q^a|v}log q gives

  sum_{Ω(v)=j} (log v)/v = sum_{a=1}^j (sum_{q≤t,q∈G} log q/q^a) R_{j-a}(t).

The term a=1 has prime sum O(log t), and for a≥2 it is bounded. Consequently the sum is O(log t · H(t)^(j−1)/(j−1)!) uniformly for 1≤j≤k; here R_0=1. Markov bounds the v>t^epsilon reciprocal mass for j=l−1 by O(l/(epsilon H(t))) times H(t)^(l−1)/(l−1)!. Its contribution with the largest-prime bound has relative size O(l²/(epsilon H(t)))=o(1). For v≤t^epsilon the count of largest good primes is at most (delta_++o(1))t/((1−epsilon)v log t); summing reciprocal weights proves the upper bound. The case l=1 is just the good-prime count. All error bounds are uniform in 1≤l≤k and √X≤t≤X, since H(t)=H_G(X)+O(1) there and loglog t=L+O(1). Thus

  (delta_-−o(1)) t/log t · H(t)^(l−1)/(l−1)! ≤ A_l^G(t)
  ≤ (delta_++o(1)) t/log t · H(t)^(l−1)/(l−1)!.

The same argument for all odd primes gives the ordinary growing-layer asymptotic with H_odd(X)=L+O(1).

### Delete the actual composite-rank and ordinary-square obstructions

Any wholly squarefree row must be supported on good primes (a bad prime rank dividing m forces an intrinsic Wieferich square). Write H=H_G(X), E=X/log X · H^(k−1)/(k−1)!, and count the remaining nonsquarefree good-supported rows.

For a composite bad rank d|m with j=Ω(d)≥2 and d≤√X, j<k, use the restricted upper count on the quotient v=m/d at t=X/d, l=k−j. It gives O(X/(d log X) H^(k−j−1)/(k−j−1)!). The total reciprocal weight of bad ranks through X is O(L) by partial summation of R(t)≪t/log t. After summing over d and dividing by E, the ratio is at most O(L(k/H)^2)=o(1). The case j=k and d≤√X has at most √X rows, negligible. For d>√X, quotient v≤√X is good-supported with Ω(v)=l≤k−2. Count d by R(X/v)≪X/(v log X); sum over these quotients by the reciprocal multiset bounds R_l, 0≤l≤k−2. The resulting ratio to E is O(k/H)=o(1), by a geometric tail bound on the sum of H^l/l!.

Ordinary squares have forbidden moduli b=pd where p is non-Wieferich of the specified color and odd rank d, including finitely many possible seed primes of rank one. Their total reciprocal sum is finite, and the [all-color contributor-tail estimate](fermat-lte-quantitative-joint-law.md) bounds sum_{p>Y}1/(pd)≪Y^(-1/2). For b≤√X with j=Ω(b)≥1, j<k, the same quotient estimate as above gives relative loss O(k/H)=o(1) because the reciprocal sum of these b is bounded. For j=k, b≤√X itself is the row, negligible. For b>√X, p>X^(1/4), and total loss is O(X^(7/8)) by the reciprocal tail, negligible compared with E≥X/log X. Thus the actual nonsquarefree good-supported rows contribute o(E), answering the relative-error issue even if their proportion among all almost-primes is tiny.

Combine the restricted asymptotic bounds with all-odd growing-layer count, noting H_odd(X)=L+O(1) and k=o(√L). This proves the stated result.

The proof more generally permits a nonconstant bad-rank counting envelope C_*(X)=max(1,sup_{2≤t≤X}R(t)log t/t) provided C_*(X) k²/L=o(1) for k≥2, with delta_->0. The relative losses for composite ranks are multiplied by at most C_*(X), while the other estimates are unchanged.

## Scope

The sharper count implications require additional constraints on genuine Wieferich primes, and the almost-prime formula describes conditional arithmetic densities. No result here proves the required W estimate or settles either fixed-shift squarefree-infinitude case.

## Additional raw support count up to k=o(L)
This does not improve actual-rank deletion threshold without extra assumptions. Let t∈[sqrt X,X], H=H_G(t)≍L, k=o(H), k≥2, l=k−1. Set ε=max(L^-1/4,sqrt(k/H))→0. Weighted log-v identity gives reciprocal mass of v>t^ε ≤O(l/(ε H)) H^l/l!, retaining 1−o(1) in v≤t^ε. Lower choose r≥sqrt t up to t/v, uniquely largest. Main upper for r≥sqrt t uses same v≤t^ε mass, remainder v>t^ε loses O(l/(εH)) times scale since prime count cost≤2. Discard m≤t/log²t as negligible.

For r≤sqrt t use strata α=2^−j, j≥1, r∈[t^(α/2), t^α]. Since m>t/log²t, log v/(α log t)≥1/α−1−O(loglogt/(αlogt))=1/α−1−o(1) uniformly: nonempty strata have α≳1/k from largest prime r≥(t/log²t)^(1/k). All cofactor primes≤t^α. Choose λ=(1/2)log(H/k)→∞, η=λ/(α logt)≤1/4. Tilt reciprocal weight of v by exp(λ logv/(αlogt))=v^η. First prime sum ≤H+O(λe^λ) because q^η−1≤ηe^λ logq and Σ_{q≤t^α}logq/q≪αlogt. Higher sums Σq^(-a(1−η)) bounded uniformly a≥2. Coefficient comparison as before bounds tilted reciprocal l-mass by (1+o(1)) H^l/l!: kλe^λ/H→0 and k/H→0. Markov gives stratum v-mass ≤(1+o(1))H^l/l! exp(−λ(1/α−1−o(1))). Largest-prime counting cost O(1/α) since r≥t^(α/2), and summing over j≥1 is o(1) relative. Therefore raw restricted good-prime layer constants δ_−,δ_+ remain valid uniformly k=o(L). k=1 trivial. This eliminates the extra lower truncation log k cost as well.

## Sharpness of the square-root layer range for a counting-only hypothesis
Take an artificial rank set R, not asserted to be a set of actual Wieferich ranks, consisting of all semiprimes p q of odd primes, including repeats, in same integer-width loglog bucket. p≤q implies q≤p^e. Split p≤z=t^(1/(e+1)): #pairs ≤π(z)π(z^e)≪t/log²t. Otherwise p≤sqrt t and π(t/p)≪t/(p logt), bounded reciprocal sum on [z,sqrt t], so R(t)≪t/logt. All prime ranks good. Avoiding R requires each prime factor in distinct bucket. Number M=L+O(1) buckets, weights w_j=Σ_{p in bucket≤X}1/p, total H. Reciprocal cofactor mass for l=k−1 distinct buckets ≤elementary symmetric e_l(w)≤binom(M,l)(H/M)^l≤H^l/l! exp(−l(l−1)/(2M)) by Maclaurin. Apply raw support proof main upper v≤t^ε plus other v loss o(E), uniform k=o(L), to bound allowed proportion ≤exp(−(k−1)(k−2)/(2M))+o(1). In particular tends zero k≫sqrt L, k=o(L). Hence no extension beyond sqrt L based only on arbitrary R(t)≪t/logt and all prime ranks good; actual W structure might allow more. Parent informed.
