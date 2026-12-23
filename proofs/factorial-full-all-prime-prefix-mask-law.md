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


## Exact repeated-prime valuations, including prime shifts

The full-mask theorem also holds with exact valuations attached: replace each owner pair (n,p) by the triple (n,p,v_p(n!+c)) whenever v_p>=2. In the model take independent p-adic coordinates C_p, with normalized Haar law on Z_p in case (i), conditioned on p² ∤ C_p in case (ii), and on Z_p^* in case (iii). Model valuations v_p(n!+C_p) are finite almost surely for every row, since single p-adic points have Haar measure zero. In all three sampling families the total variation error for the entire repeated-prime valuation mask is O_{A,lambda}((log X)^(-A)) for every fixed A.

Use the new smaller cutoff

Y=exp(log X/(loglog X)^3)

rather than the previous one. The maximal-small-square-part proof of the large-owner tail applies unchanged: its only needed conditions on Y are Y=X^{o(1)} and Y growing faster than all fixed powers of log X. Thus all owners above Y can still be discarded at an arbitrarily high inverse-log error. This is an all-owner tail, so discarding them does not conceal a large prime merely because a different smaller prime already occurs on the row.

Choose r=ceil(C_A loglog X) with C_A large. For actual unrestricted integers the probability that any n∈J and p≤Y has valuation at least r is at most

N sum_{p≤Y}(p^(−r)+1/X) ≪ N (2^(−r)+Y/X).

Indeed each incidence specifies one residue modulo p^r, and the integer reciprocal-rth-power sum is O(2^(−r)). For squarefree shifts this bound costs only a constant by conditioning, and for prime shifts at most O(log X) by restricting the dyad to primes. On the Haar side each such probability is at most 2p^(−r) under any of the three conditional alphabets. Since N=O(log X), choose C_A so that both actual and independent probability of any valuation at least r are O_A((log X)^(-A−2)). This allows us to discard all masks with an overflow at level r.

### Integer valuation marks by the higher CRT modulus

First consider unrestricted integer shifts. Mark p if any tested row has a square owner at p, or if p²|c (the separate latter event will permit squarefree conditioning). The event depends only on c mod p² and involves at most 2p−1 classes as above, so its independent probability is <=2/p and the mean number of marked primes through Y is O(loglog X), with the independent count having a Chernoff tail. For an event prime record the exact residue c mod p^r, and leave all others blank. These residue marks determine the whole truncated exact valuation mask on the event that no valuation reaches r.

Use the usual Bonferroni comparison for masks with at most K_1=O_A(loglog X) event primes; enforce blank primes by truncating inclusion-exclusion at consecutive orders K_2,K_2−1 with K_2=O_A(loglog X). For any one fixed marked mask, in the independent model its probability is a product of exact local mark probabilities and the outside survival product. The independent Bonferroni truncation error is smaller than any fixed inverse power of log X *relatively*, by the elementary bound lambda^(K_2)/K_2! for the outside event mean lambda=O(loglog X), and the survival product lower bound ≫(log X)^(-2) (the quadratic losses sum absolutely). Take the constant in K_2 sufficiently large. The independent probability of having more than K_1 events is O_A((log X)^(-A)) by Chernoff for a sufficiently large K_1.

The arithmetic error may be summed directly over all exact marks: a selected set of at most K_1+K_2 distinct primes specifies at most Y^{r(K_1+K_2)} CRT residue classes across all event marks, each with counting error O(1/X); the number of prime-set/role choices is at most (2Y)^{K_1+K_2}. Thus the aggregate absolute error is X^(−1+o(1)), since r=O_A(loglog X) and log Y=log X/(loglog X)^3. Summing the independent relative remainders gives a small absolute error, and total mass one then handles the discarded high-cardinality masks. This establishes the higher-mark total variation result with arbitrary inverse-log rate. Conditioning on no zero p² marks (absence of p²|c at every p≤Y), an event of model and actual probability bounded below by a fixed positive number, preserves the TV rate. Replacing that condition by true squarefreeness costs O(sum_{p>Y}p^(-2))=O(1/Y) in actual probability, and the model becomes independent p-adic Haar coordinates conditioned on no zero p² classes. Hence the same comparison applies to squarefree shifts. The overflow and all-owner large-prime errors already bounded remove both cutoffs.

### Prime valuation marks by parity-padded square moduli

Here a direct fixed p^r residue mark would not give the weighted Baier–Zhao error bound for all marks. Instead use variable-depth marks with subtraction for the exact-depth-two case. For each p≤Y the actual prime sample and model are units, so a square owner among the tested rows must have n<p. In particular for every e≥2 the number of unit roots of the condition “some tested row has p^e dividing n!+c” modulo p^e is at most p−1. Denote this union of congruences by E_{p,e}. The event “marked prime” is E_{p,2}; its probability in the independent unit model is <=1/p, so the same Bonferroni and Chernoff cardinality parameters work.

On masks with no overflow at r and at most K_1 event primes, use the following marks:
- Blank: no E_{p,2} (imposed by the outside-prime Bonferroni expansion).
- Low mark: maximum owner depth among tested rows is exactly 2, and record the exact residue a mod p² giving the row set. Its event is {c≡a mod p²} minus the intersection of that class with E_{p,3}.
- High mark of depth e, 3<=e<r: maximum owner depth is exactly e, and record c mod p^(e+1). That class determines both the maximum-depth condition and all exact valuations >=2 among the rows.

For each low mark, use its two terms in arithmetic counting and in the independent model alike. The first term is modulo p². Summed over all low marks, there are at most p−1 classes. For the negative term pad the p³ congruences to the square modulus p⁴. All classes in E_{p,3} determine their p² residue and hence at most one low mark a, so across all low negative terms there are at most (p−1)p <= p² classes modulo p⁴. This equals at most the square root of that modulus.

For fixed high depth e≥3, pad modulus p^(e+1) to p^s, with s=2ceil((e+1)/2). Every class belonging to any high mark is in E_{p,e}. Across all exact high marks of this depth the padded classes are disjoint, and there are at most

(p−1)p^(s−e) <= p^(s/2)

of them. This inequality holds because 1+s/2<=e, true for e≥3; for e=3, s=4, and for e=4, s=6, giving equality in the exponent bound in the two smallest cases. Thus every high-mark aggregate class count is also at most the square root of the padded modulus. Blank-event terms E_{p,2} used by the Bonferroni outside subsets have at most p−1 classes modulo p².

After expanding all low differences and the outside Bonferroni sums, each term's aggregate arithmetic classes are modulo q² with q=prod_p p^{h_p}, where h_p=1 for a low positive term or blank-event term, h_p=2 for a low negative term, and h_p=ceil((e+1)/2) for a high mark of depth e. There are at most K=K_1+K_2 contributing primes, with q≤Y^{(r+2)K}=X^{o(1)}. For each fixed q, its factorization determines the contributing primes and their h_p. At each prime there are at most a fixed constant number of possible roles: low positive or blank if h_p=1; low negative or maximum-depth-3 high mark if h_p=2; at most the two possible high depths e=2h_p−2,2h_p−1 if h_p≥3. Therefore across all term roles for a fixed q there are at most C^K choices, for an absolute C. For any one role choice, summing over all local exact marks on marked primes and all event residues on outside primes uses at most prod_p p^{h_p}=q reduced CRT classes by the local aggregate bounds; a class is assigned uniquely to its mark within each role. Signs in the expansions do not affect this absolute error bound.

Apply the unweighted square-modulus Bombieri–Vinogradov bound proved above from Baier–Zhao, Theorem 4. It applies to all positive integer q≤X^{2/9−epsilon}, not only squarefree q. Thus after normalization by the prime dyad count, the total absolute arithmetic error over all exact masks of bounded cardinality and finite depths is at most

C^K / (pi(2X)−pi(X)) * sum_{q≤Y^{(r+2)K}} q E(q),

where E(q) is the maximum absolute prime count discrepancy on a reduced class mod q² in the dyad. Since C^K is a fixed power of log X, the sum bound with a sufficiently large inverse-log exponent makes this O_A((log X)^(-A)). This is precisely why the modulus-square-root padding and the low-depth subtraction are necessary; counting all p^r marks by modulus p^r indiscriminately would not fit this weighted discrepancy estimate.

For the *numerical independent remainder* do not expand low differences: view each specified mark as one exact event in its own independent p-adic coordinate. The ordinary Bonferroni comparison forbidding events at other primes still has uniform relative error O_A((log X)^(-A)) by the survival product and outside mean as before. Summing the numerical errors and the aggregate arithmetic bound, and accounting for the high-cardinality and overflow tails, proves total variation for the independent marked prime law. Since these marks determine every valuation >=2 below the cutoffs, the previous all-owner tail removal and the high valuation estimate finish the unconditional uniform-prime valuation-mask transfer. No higher-than-unit local restriction on the sampled prime beyond unit residue membership for p≤Y was needed.

This extension gives the full law of exact repeated-prime valuation patterns, not a new proof of any prescribed fixed-integer pattern extending to infinitely many factorial rows.


### Starting-point uniformity for integer sampling

Both the full owner-mask and exact repeated-valuation-mask results in the integer and squarefree-integer sampling families hold uniformly if the shift c is instead sampled from any interval of X consecutive positive integers with upper endpoint O(X^lambda), under the same condition N!<=X^lambda. The translated intervals also have height O(X^lambda). Every CRT comparison above has the same rounding error regardless of the starting point, and the higher valuation truncation uses the same interval divisibility bound. To pass from squarefree conditioning at primes <=Y to true squarefree conditioning, use the all-prime tail estimate (3) for c itself (offset zero), rather than the elementary sum of multiples in the initial interval. The probability of the squarefree condition is bounded below uniformly by (2). The total variation and relative survival assertions therefore remain unchanged. This extension does not claim uniform prime sampling in distant intervals: the prime model still uses the dyad (X,2X].
