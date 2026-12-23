# Full all-prime square-owner laws for actual factorial prefixes of polynomial height

*AI-assisted proof note, independently audited internally, 23 December 2026.* Finite, moving-integer sampling. Neither existence nor nonexistence of an all-good or eventually-good fixed ordinary integer shift is asserted. The following combines earlier finite marked-prime comparison with a new large-square tail removal that even covers rows already containing small squares.

## Main theorem

Put theta_0=1/5−2/90935, lambda_max=theta_0^(-1)=5.00054990376684... . Fix 1≤lambda<lambda_max. Choose any integer N=N(X)≥1 with N!≤X^lambda, so N=O_lambda(log X/loglog X). One may also choose any set J⊆{1,…,N} of rows, including arbitrary prefixes, suffixes or sparse selections. Three sampling models are:

(i) c uniform among positive integers ≤X; (ii) c uniform among squarefree positive integers ≤X; (iii) c uniform among primes in (X,2X].

Define the entire actual square-owner mask

M_J(c)={(n,p): n∈J, p prime, p²|n!+c}.

In (i), compare this with the independent local model whose p-coordinate C_p is uniform modulo p². In (ii), compare with independent C_p uniform among the nonzero classes modulo p². In (iii), compare with independent C_p uniform among the unit classes modulo p². The model's mask uses the same formula p²|n!+C_p.

For every fixed A>0 the total variation distance between the full actual mask and the corresponding full model is O_{A,lambda}((log X)^(-A)), uniformly J,N. In particular the joint law of all square-owner counts, the entire squarefree/bad row pattern, and the least square owner at each failed row is transferred. This claims square divisibility, not the higher valuations at those owners.

In each model let D_{p,J}={−n! mod p²:n∈J}, intersected with the corresponding local alphabet (all residues, nonzero residues, or units). Let m_p=p², p²−1, or phi(p²)=p(p−1), respectively. The actual probability that every tested row is squarefree is

(1+o(1)) prod_p (1−|D_{p,J}|/m_p),               (1)

uniformly over the same row choices, with a relative error O_{A,lambda}((log X)^(-A)) for any fixed A. In particular when N→∞ and J={1,…,N}, the all-prime clean-prefix probability tends exactly to:

(i) prod_p(1−(1+L_p+U_p)/p²),
(ii) prod_p(1−(L_p+U_p)/(p²−1)),
(iii) prod_p(1−L_p/[p(p−1)]),

where L_p=|{1!,…, (p−1)! mod p²}| and U_p=|{0!,…, (p−1)! mod p}|. All products are convergent decreasing limits, possibly zero. Thus conditional on convergence of the corresponding image series, the finite clean-prefix probability has a strictly positive limit; conditional on divergence it tends to zero. For an arbitrary fixed starting row j and N→∞, the same conclusion with the appropriately truncated images from rows n≥j follows by monotonicity. Nothing here estimates the probability that a *single selected ordinary integer* continues passing all later rows. In particular the prime-shift comparison is only for this finite prefix: the prime c itself supplies the internal witness c²|c!+c at a much later row.

## Uniform squarefree interval estimate

Use Pandey, [*Squarefree numbers in short intervals: explicit and formalized*](https://arxiv.org/abs/2608.06682). For 0<epsilon≤1/90935, set theta=theta_0+epsilon. For y sufficiently large (explicit threshold in the paper), the count of squarefree integers in [y,y+y^theta] differs from (6/pi²)y^theta by O_epsilon(y^theta y^(−epsilon/10^25)); endpoint convention changes the result by O(1). Choose a fixed lambda' with lambda<lambda'<lambda_max, then epsilon small enough that lambda' theta<1.

As in the existing [uniform factorial late-block law](factorial-squarefree-late-block-moving-shifts.md) proof, uniformly for all intervals of H consecutive positive integers with starting point 0≤u≤H^lambda', the full squarefree count is

sigma H + O(H^(1−eta)), sigma=6/pi²,           (2)

for some fixed eta>0 depending only on lambda'. To verify, discard any portion with start below H^(1/2), of length O(H^(1/2)); tile the rest greedily by consecutive complete intervals of integer length floor(y^theta), based at their starts y. All complete blocks have length ≫H^(theta/2), so total rounding errors are O(H^(1−theta/2)), and their analytic errors total O_epsilon(H^(1−epsilon/(2*10^25))). The final incomplete block costs O(H^(lambda' theta)) (a fixed factor in the interval height can be absorbed in constants or in a slightly larger lambda' still below the threshold). For ordinary truncations near zero the elementary estimate also works. This proves (2) with any sufficiently small fixed eta; assume eta<1/2.

## An unconditional large-square tail lemma beyond the clean-only residual

For intervals I of X consecutive positive integers with every element ≪X^lambda, put

Y=exp(log X/(loglog X)^2).

Then the number of m in I having p²|m for any prime p>Y is

O_lambda(X/Y + X^(1−delta))                       (3)

for some fixed delta>0. In particular this bound includes m already divisible by small prime squares.

First prove the clean-only residual on a generic interval of H consecutive positive integers with height ≪H^lambda', for a cutoff Y that satisfies Y=H^{o(1)}. The indicator for absence of p², p≤Y, equals the Möbius sum over squarefree d composed of these primes with d²|u. Truncate d≤D'=floor(sqrt H). If an omitted squarefree d>D' has d²|u, order its prime factors and take the product just before first crossing D'. This gives e|d with D'/Y<e≤D', e²|u. The number of such exceptional integers u in the interval is at most

sum_{D'/Y<e≤D'} (H/e²+O(1)) = O(HY/D'+D').

The magnitude of each Möbius truncation discrepancy is ≤1+tau(u)=H^{o(1)}, uniformly in polynomial-height intervals, by the classical divisor bound. Thus the total discrepancy is H^{1/2+o(1)}. Averaging the truncated Möbius sum by integer divisibility counting costs O(D') in roundoff; extending the main sum back to the full finite-prime Euler product costs O(H/D'). The count passing the small-square screen is therefore

H prod_{p≤Y}(1−p^(-2)) + O(H^{1/2+o(1)}).

The squarefree count (2) subtracts a subset of this screen. The difference of their main terms is O(H/Y) by the Euler tail. After reducing eta if necessary, the number of u with no square from primes ≤Y but some square from p>Y is therefore O(H/Y+H^(1−eta)).

To handle every m, not only the clean-only subset, let

d(m)=prod_{p≤Y} p^floor(v_p(m)/2).

This is the maximal square root of a square divisor supported only on primes ≤Y; it can have repeated prime factors. Choose small fixed kappa>0 such that lambda/(1−2kappa)<lambda', and put D=floor(X^kappa). If d(m)>D, the same first-crossing argument, now allowing repeated prime factors, produces e|d(m), D/Y<e≤D, and e²|m. Summing counts X/e²+O(1) gives O(XY/D+D)=X^(1−delta_0) for some delta_0>0 since log Y=o(log X).

If d(m)=d≤D, write m=d² u. The interval for u contains H=X/d²+O(1) consecutive positive integers, with H≫X^(1−2kappa), and all its elements ≪X^lambda≪H^lambda' using the strict choice of kappa. Uniformly over d≤D we still have Y=H^{o(1)}. By definition u has no square from p≤Y, and any square from p>Y dividing m still divides u, since p∤d. Therefore, for this fixed d, the clean-only residual bound counts at most O(H/Y+H^(1−eta)) possible u. Dropping the additional exact requirement d(m)=d can only increase the upper bound. Sum over d≤D. Because eta<1/2, the sums of d^(-2) and d^(-2+2eta) are bounded independently of D, giving O(X/Y+X^(1−eta)). Combining the two d ranges proves (3). This proof avoids the potentially erroneous inference that knowing the clean-only residual already controls large owners on rows with small owners.

## Mark transfer and full all-prime extension

Use the marked-mask total variation theorem of [finite marked-prime law](factorial-actual-shift-contact-laws.md), at exactly the cutoff Y above. It applies to actual uniformly sampled positive integers up to X, with squarefree conditioning as in that note. For prime shifts in (X,2X], the previous note's final passage from log-weighted to uniform prime measure gives only O(1/log X) directly. To retain arbitrary inverse-log precision, here rerun that note's Bonferroni argument using the unweighted square-modulus distribution estimate below. For each fixed A, the joint distribution of marks at all p≤Y is within O_A((log X)^(-A)) total variation of the relevant independent local model. Marks record the exact contact residue in B_p={n! mod p²:1≤n<2p}, plus a separate zero mark as relevant. At every prime p, n!≡0 mod p² for n≥2p. Thus the marks determine every ownership pair (n,p) with n∈J,p≤Y, including n≥2p in unconditioned model (i). Conditional squarefree integer shifts never have zero mark; prime shifts are units for all p≤Y once X large. Applying a deterministic mapping cannot increase total variation, giving the truncated ownership-mask comparison. Here is the unweighted refinement for prime shifts. Baier–Zhao, Acta Arithmetica 125.2 (2006), Theorem 4, gives for any fixed epsilon,A>0\n\n sum_{d≤x^(2/9−epsilon)} d max_{a unit mod d²} |psi(x;d²,a)−x/phi(d²)| ≪_{epsilon,A} x/(log x)^A.\n\nSet D_0=Y^(K_1+K_2)=X^{o(1)} for the Bonferroni orders K_1,K_2=O_A(loglog X) in the earlier marked-mask proof. Uniformly for x∈[X,2X] this theorem applies to d≤D_0; replacing psi with the prime-only log-weighted theta costs O(D_0² sqrt X log² X), since the total prime-power weight up to 2X is O(sqrt X log² X). Partial summation with 1/log x now gives, for every A',\n\n sum_{d≤D_0} d max_{a unit mod d²} |pi(2X;d²,a)−pi(X;d²,a)−(Li(2X)−Li(X))/phi(d²)| ≪_{A'} X/(log X)^(A').\n\nIndeed each endpoint error is divided by log X and the integral error has kernel 1/(x log² x); summing the max discrepancies first bounds both. Normalize by the uniform prime count pi(2X)−pi(X)~X/log X, absorbing the principal total discrepancy (d=1). The earlier Bonferroni error summation then uses exactly this unweighted estimate: for each union product d there are at most 2^(K_1+K_2) choices of marked subset, and at most d CRT classes across all exact marks and exclusions. As 2^(K_1+K_2) is a fixed power of log X, choose A' large enough to make the total error O_A((log X)^(-A)). All independent-model truncation and tail estimates are unchanged; this gives the desired arbitrary inverse-log TV rate for uniform prime shifts without losing a power in the weight conversion.

Now for each row n≤N its translated values n!+c lie in an interval of X consecutive integers of height ≪X^lambda (the prime sample interval is (n!+X,n!+2X], also of length X). The estimate (3) gives an unconditional probability O_lambda(Y^(-1)+X^(−delta)) that there is any owner p>Y at this row, even alongside smaller owners. Conditioning on squarefree c costs at most a fixed factor since P(c squarefree)→sigma. Restricting the dyad to primes costs O(log X) since pi(2X)−pi(X)≫X/log X. Union over N=O(log X) rows proves that the probability of *any* omitted owner at any tested row is O_{A,lambda}((log X)^(-A)) for every fixed A in all three actual sampling families.

For the Haar models, at each prime p>Y and each row the ownership probability is at most 1/phi(p²) for any of the alphabets, since it imposes a single specified residue (possibly incompatible). Hence the Haar probability of any omitted owner is at most N sum_{p>Y}1/phi(p²) ≪N/Y, by comparison with the integer reciprocal-square sum. Comparing the actual and Haar masks to their own truncations, then using the truncated TV estimate, proves the full-mask theorem. The mask is almost surely finite for each finite J by the same convergent reciprocal-square sum. This argument controls all square-owner incidences (unlike the clean-only residual) but not exact higher valuations.

## Uniform relative error and clean-prefix product

Independence gives the exact model probability (1), since every local alphabet has independent uniform coordinates. To divide by the model survival probability we give an explicit lower bound. For p≤N, the original row list n=1,…,2p−1 contains at most 2p−2 *distinct* nonzero factorial residues, since both p and p+1 occur and give the same residue modulo p². Therefore in model (ii) the survival factor is >=1−(2p−2)/(p²−1)=(p−1)/(p+1). This gives 1/3 at p=2 and 1/2 at p=3. The product of these bounds over p≤N is ≫(log(2N))^(−2), because (p−1)/(p+1)=(1−1/p)²/(1−1/p²), by Mertens.

In model (i) allow also zero, so at most 2p−1 forbidden classes. For p=2 this costs at most 3/4 of the residues (factor≥1/4); p=3 costs at most 5/9 (factor≥4/9), and for p≥5 use 1−(2p−1)/p²=(1−1/p)². This yields the same ≫log^(−2)(2N) lower bound. In model (iii) only n<p gives unit residues, at most p−1, so local survival ≥1−(p−1)/(p(p−1))=1−1/p (including 1/2 for p=2, 2/3 for p=3), yielding the stronger ≫log^(−1)(2N) bound.

For every model and any p>N, all tested rows have n<p, hence at most N forbidden residues. For N→∞ their total forbidden probability is O(N sum_{p>N}p^(−2))=O(1/log N), by the prime number theorem or Chebyshev plus partial summation. Thus this entire tail product is 1−O(1/log N) once N is large. For bounded N it has a positive uniform lower bound: each individual factor is positive, and the sum of losses is finite. All row subsets J only improve the product. Consequently in all cases the full model survival probability is ≫(log(2N))^(−2). Since N=O(log X), the arbitrarily high inverse-log TV errors are negligible even relative to this probability and give the relative estimate in (1).

With J={1,…,N} increasing to all rows, the sets D_{p,J} increase to exactly the stated local images: unit exterior L_p plus internal U_p by Wilson (and zero only in the unrestricted alphabet). The decreasing infinite products have the asserted limits: for each finite prime set pass to N→∞ first, and all row sets lie within the ultimate factorial images. Each local factor is positive by the preceding inequalities. The limiting product is positive precisely when the sum of forbidden fractions converges, by the convergent quadratic remainder in log(1−x) (here x≪1/p). This is the stated conditional series dichotomy.

## Scope and novelty

The earlier factorial-actual-shift-contact-laws.md theorem explicitly stops at primes ≤Y and leaves the exterior tail unresolved. The earlier [earlier Haar fraction law](squarefree-shift-window-haar-transfer.md) establishes only Wasserstein convergence of empirical fractions, not full mask or rare clean-prefix probabilities. The earlier factorial-squarefree-late-block-moving-shifts.md uses Pandey to remove large-only residuals in a moving clean late block; it does not give the full owner-mask coupling or relative clean-prefix probabilities. The earlier [prior squarefree-prefix counts](factorial-squarefree-prefix-short-interval.md), [prior factorial and dyadic short-shift counts](squarefree-factorial-and-dyadic-prefixes-short-shifts.md), and [prime-prefix counts](factorial-prime-shift-squarefree-prefix.md) already prove the clean-prefix singular-series counts in this polynomial-height range, and some prescribed sparse mixed patterns. The earlier dyadic/factorial-prefix note also uses Pandey's underlying large-square-divisor theorem for the non-explicit exponent below 1/5, rather than its explicit numerical squarefree-count theorem. The earlier [prime-shift exterior banks](factorial-prime-shift-linear-exterior-bank.md) uses division by a known prescribed square bank. The new maximal-small-square-part decomposition works with the explicit numerical height threshold and removes the large tail even when a value has both small and large owners, with *no prescribed small bank*. Combining it with the complete marked-law comparison yields a joint full all-prime ownership-mask total-variation theorem for every row selection, not just individual clean-prefix or planted-pattern counts. The relative prefix/suffix survival formula is a corollary, consistent with and crediting the prior prefix counts. The transfer remains a sequence of sampled finite windows with X→∞; even a positive clean-prefix limit cannot imply that a single fixed translating integer is all-good. Conversely the divergent image-series alternative would force clean-prefix probabilities to zero but does not rule out exceptional fixed shifts; divergence itself is not proved.

References:
- Pandey, Squarefree numbers in short intervals: explicit and formalized, https://arxiv.org/abs/2608.06682
- Baier–Zhao, Bombieri–Vinogradov type theorems for sparse sets of moduli, Acta Arithmetica 125.2 (2006), https://www.impan.pl/shop/en/publication/transaction/download/product/82297
- factorial-actual-shift-contact-laws.md (finite marked-prime law), factorial-squarefree-late-block-moving-shifts.md (uniform interval estimate), squarefree-shift-window-haar-transfer.md (earlier Wasserstein result).
