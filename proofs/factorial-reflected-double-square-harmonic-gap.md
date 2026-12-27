# Harmonic-gap exclusion for actual double-square reflected primes of fixed factorial shifts

*AI-assisted partial proof, 27 Dec 2026. Unconditional arithmetic restriction on genuine factorial prime contacts and residual factors. Does not exclude unrestricted singleton square owners or solve fixed-shift squarefree infinitude.*

Fix s in {+1,-1}, and set w_s=0 for s=+1 and w_s=1 for s=-1. For odd integers n≥3 write S_n=n!+s>1 and H_n=sum_{j=1}^n 1/j.

For any prime q>n+1 dividing S_n, the reflected row r_q(n)=q−1−n is positive and odd. The signed endpoint is e_s(q)=q−1 if s=+1, and q−2 if s=−1. Wilson's theorem gives prime contacts (divisibility, not necessarily exact valuation one) q|r_q(n)!+s and q|e_s(q)!+s. Say q is doubly square at n if the two actual congruences q²|r_q(n)!+s and q²|e_s(q)!+s both hold.

For each selected odd n, choose any nonempty set G_n of distinct doubly-square primes q at n. Put

    T_n=prod_{q in G_n} q,        R_n=S_n/T_n,
    E_n=sum_{q in G_n} 1/q + |H_n−w_s|/S_n.

No assumption is made that q occurs exactly once in S_n, that R_n is squarefree, or that R_n has few prime factors. All prime factors of S_n exceed n; in particular R_n is odd.

## Theorem 1: exact rational approximation and harmonic-gap bound

For every selected n there is an integer a_n such that

    H_n−w_s−a_n/R_n
       = sum_{q in G_n} 1/q + s(H_n−w_s)/S_n.        (1)

Thus the absolute approximation error is at most E_n. If n<m are distinct odd selected rows, and D_{n,m}=den(H_m−H_n) is the reduced positive denominator of the harmonic tail, then

    D_{n,m} lcm(R_n,R_m) (E_n+E_m) >= 1.              (2)

With h=m−n,

    D_{n,m} <= binom(m,h) lcm(1,...,h),
    log D_{n,m} <= h log(em/h)+O(h).                  (3)

### Proof of (1)

Fix q in G_n, put U=S_n/q, and W_q=((q−1)!+1)/q. Since n is odd, Wilson reflection gives

    (q−1)! ≡ −r_q(n)! n! (1−q H_n) mod q².

All denominators of H_n are prime to q. Since n!=−s+qU and s²=1, inversion yields

    r_q(n)! ≡ −s+q(sW_q−sH_n−U) mod q².

The reflected square therefore implies U≡s(W_q−H_n) mod q. The signed endpoint square implies W_q≡w_s mod q, directly for plus and from (q−2)!≡1+q(1−W_q) mod q² for minus. Hence

    R_n T_n/q ≡ −s(H_n−w_s) mod q.                    (4)

This includes q²|S_n. Put L=lcm(1,...,n) and H=H_n−w_s. For each q∈G_n, q∤L; CRT in (4) gives the integer

    k = [ L R_n sum_{q in G_n}(T_n/q) + s L H ] / T_n.

Reducing the numerator mod any q, only the indicated q-term in the sum survives, so integrality is exact. As L|n! and R_n T_n≡s mod L, reducing k T_n modulo L gives k T_n≡s L H, hence k≡R_n L H mod L (all factors of T_n,R_n exceed n). Thus

    R_n sum_{q in G_n}1/q + sH/T_n − R_n H
                     = k/L−R_n H ∈ Z.

Write this integer as −a_n and divide by R_n. Rearranging proves (1).

### Proof of (2)–(3)

The harmonic tail H_m−H_n has negative 2-adic valuation: an interval between distinct odd indices contains an even integer, and the maximum 2-adic valuation among consecutive positive integers is uniquely attained. Indeed if two attained v, a multiple of 2^(v+1) would lie strictly between. The reciprocals therefore have a unique smallest valuation, which is negative.

But a_m/R_m−a_n/R_n has an odd denominator, so it cannot equal H_m−H_n. Their nonzero difference has denominator dividing D_{n,m} lcm(R_n,R_m). Taking absolute values and using (1) proves (2), including integer approximants and any shared denominator factors.

The harmonic denominator divides lcm(n+1,...,m). For any prime ell, let a=max_{n<j<=m}v_ell(j), b=floor(log_ell h). Each term of the prime-power valuation formula for binom(m,h) is nonnegative. For b<k<=a, the interval contains a multiple of ell^k but floor(h/ell^k)=0, so the term is at least one. Therefore v_ell binom(m,h)>=max(0,a−b). Multiplication by lcm(1,...,h) supplies valuation b. This proves the divisibility lcm(n+1,...,m)|binom(m,h)lcm(1,...,h), and hence (3), using binom(m,h)<=(em/h)^h and Chebyshev's log lcm bound.

## Corollary 2: uniform row separation for the actual prime-support profile

Let X<=n<m<=2X be odd selected rows, h=m−n, R_i<=i^beta for fixed beta>=0, every selected q>=Y>=2X+3. Since S_i<=(2X)!+1, the number of selected primes is O(X log X/log Y). Also S_i>=Y. Thus

    E_i << X log X/(Y log Y) + log X/Y << X/Y.

From (2)–(3), for an absolute positive constant C_0,

    h log(2eX/h)+C_0 h
        >= log Y − (2 beta+1) log X − O_beta(1).      (5)

For Y>=exp(eta X) with fixed eta>0 this requires macroscopic separation h>>_eta X (because u log(2e/u)+C_0 u tends to 0 as u→0+). For log Y/X→∞ at most one qualifying odd row lies in each dyad eventually.

For fixed A>1, select only q>=n^A and require R_n<=n^beta. For any fixed positive integer h such that A>2 beta+h+1, no two qualifying odd rows in [X,2X] have gap ≤h for all sufficiently large X, by (5) with Y=X^A. Hence at most 1+floor(X/(h+1)) qualify. If the threshold A=A(X) tends to infinity (beta fixed), choose arbitrarily large fixed h to get o(X) qualifying rows.

A complementary quantitative statement for consecutive odd rows without a residual upper bound: if both have nonempty G_i with all q>=i^A, A>3, then (2) with m=n+2 and D_{n,n+2}=(n+1)(n+2) gives

    lcm(R_n,R_(n+2)) >>_A n^(A−3).                    (6)

In particular at least one residual exceeds a fixed positive multiple of n^((A−3)/2). This is a constraint on actual cofactor products, not a counterpart to the ordinary prime-support size theorem.

## Corollary 3: impossible eventual profile for genuine fixed unit shifts

For any beta>=0 and A>2 beta+3, the following profile cannot hold at every sufficiently large n for either fixed s=+1 or s=−1:

- the full repeated-prime part P_n=prod_{v_q(S_n)>=2} q^{v_q(S_n)} satisfies P_n<=n^beta;
- every valuation-one prime of S_n is greater than n^A.

For s=−1 the profile cannot even hold at every sufficiently large odd n. For s=+1 the proof requires all sufficiently large indices, because the plus endpoint q−1 is even.

Indeed under the eventual profile take any odd large n. Let G_n consist of every valuation-one prime of S_n. The set is nonempty, since otherwise S_n=P_n<=n^beta contradicts factorial growth. For every q∈G_n, q>n^A, and both signed endpoint e and reflected row r are large. Since q/r→1 uniformly for q>n^A and q/e→1, we have q<=r^A and q<=e^A for sufficiently large n. Wilson gives prime divisibility on both rows; in the minus case both rows are odd. By the assumed valuation-one lower bound on outputs, neither can have exact valuation one, so both have square depth. Hence G_n is genuinely a doubly-square set and R_n=P_n<=n^beta. With h=2, Corollary 2 admits at most roughly X/3 integer rows in the dyad, whereas all odd input rows (roughly X/2) qualify, contradiction.

This is unconditional and covers arbitrary repeated-prime products rather than a single repeated prime. In particular it extends the existing eventual prime-cofactor exclusion for n!+s=p_n² q_n with polynomial p_n to an arbitrary number of valuation-one primes all above a sufficiently large fixed polynomial height. There is no restriction on the number of simple factors and no ABC input.

A quantitative alternative with no assumption on output factor patterns: fix A>2 beta+h+1. If more than (1/(h+1)+epsilon)X odd rows in arbitrarily large dyads have P_n<=n^beta and every simple prime q>=n^A, at least epsilon X−O(1) of those input rows have at least one ordinary simple q which occurs as a valuation-one prime at one actual signed endpoint or reflected row. Indeed the all-doubly-square input rows are capped by Corollary 2; at any other profile input some q fails a companion square, but prime divisibility is guaranteed. Selecting unbounded input rows produces infinitely many large output rows with an exact-once prime q and ratio q/output index→1. This does not require an eventual profile on the outputs.

## Comparison and limitations

Reflection and endpoint phases are those used in the repo's earlier proof, [Two distinct valuation-one primes via Wilson reflection](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-two-valuation-one-primes-reflection.md#2-endpoint-and-reflected-row). The old height comparison and CRT subset argument require min q to exceed a factor involving L=lcm(1,...,n), of exponential height in n. Here the new step retains the CRT integer modulo L, using the exact factorial congruence R_n T_n ≡ s mod L. It gives the approximation (1), whose error is independent of L and is very small for large polynomial-height q. The unique highest 2-valuation of a true consecutive harmonic tail then excludes harmonic coincidences with odd-denominator rational differences. This is why a sufficiently large fixed polynomial height Y=n^A suffices.

Stewart's 2004 proof of infinitely many small ordinary prime divisors on odd factorial rows also uses Wilson reflection: https://uwaterloo.ca/pure-mathematics/sites/default/files/uploads/documents/10_5486_pmd_2004_3190.pdf, §3. No priority claim for individual classical ingredients.

This does not show that the residual profile holds often, and does not exclude a generic actual singleton owner with simple primes below n^A or larger repeated part. The disjunct "some valuation-one prime <=n^A" is not a squarefree conclusion. Neither fixed-shift squarefree-infinitude case follows.


## Exact harmonic denominator compression (strengthened 27 Dec 2026)

Fix s=±1, w_s=0 for plus and 1 for minus. For odd n>=3 put S_n=n!+s, H=H_n-w_s with H_n=sum_{j<=n}1/j. Every prime factor of S_n is >n, hence H is p-integral at every such p. A prime q|S_n with q>n+1 is doubly square if q² divides both the reflected factorial r!+s, r=q-1-n, and the signed endpoint e!+s, e=q-1 (plus) or q-2 (minus), as in the prior harmonic gap theorem.

### Extension 1: Exact reduced denominator, allowing partial simple-prime sets

Choose any subset G_n of the valuation-one primes of S_n that have double-square companions (possibly empty). Define

    B_n = n! H / S_n - sum_{q in G_n} 1/q,
    C_n = product_{p|S_n, p not in G_n} p^max(v_p(S_n)-v_p(H),0),
    E_n = sum_{q in G_n} 1/q + |H|/S_n.

Then the reduced positive denominator of B_n is exactly C_n, and

    H_n-w_s-B_n = sum_{q in G_n}1/q + s H/S_n.        (E1)

Indeed n!H is an integer. For q in G_n, put U=S_n/q; it is a unit modulo q. The Wilson expansion and two companion squares give U≡-s H mod q. Since n!≡-s mod q, n!H-U≡0 mod q. Hence n!H/S_n−1/q=(n!H−U)/S_n is q-integral, as are all other terms. Thus B_n has no denominator q. For a prime p|S_n not in G_n, every reciprocal in the sum is p-integral, while v_p(n!H/S_n)=v_p(H)−v_p(S_n), so the negative valuation of the first term, if any, is unchanged. No other denominator primes occur. This gives exact C_n, including the case G_n empty, with no upper-bound approximation of H's numerator. The elementary real identity (E1) is immediate since n!=S_n-s.

For any two distinct odd n<m with such sets, writing D_{n,m}=den(H_m−H_n), the same 2-adic harmonic-tail argument gives

    D_{n,m} lcm(C_n,C_m) (E_n+E_m) >= 1.             (E2)

All C_i are odd, whereas the harmonic tail has even denominator: unique highest 2-adic valuation among consecutive integers gives negative valuation of the reciprocal sum. The nonzero rational difference has denominator dividing the indicated product. In particular for m=n+2 use D_{n,m}=(n+1)(n+2).

This is stronger than merely absorbing 1/p into the residual approximant for a repeated p when p is included in the doubly-square set: it gives the exact denominator at every omitted prime, whether or not its companions are square. If a repeated p has double-square companions, the same Wilson congruence with U=S_n/p divisible by p implies H≡0 mod p. Therefore its effective denominator exponent is at most v_p(S_n)-1, and may be lower if H has greater p-adic divisibility. This exact gain applies to every such repeated prime without adding a reciprocal 1/p to E_n.

### Extension 2: Elimination of all sparse exceptional reflected rows under a genuine eventual simple-factor floor

Assume for some fixed A>2 that every sufficiently large row i has every valuation-one prime >i^A. The minus case may instead assume this only on odd rows. For odd n in [X,2X], every prime p|S_n has p>n+1 (p=n+1 even as n odd). Wilson reflection gives ordinary divisibility at both actual companions. The signed endpoint e=p-1 or p-2 necessarily has p<=e^A at large p, so by the assumption p² divides e!+s. In minus case this endpoint is odd.

The reflected row r=p-1-n is positive odd. If p fails square depth there, either r is bounded (before the profile starts) or p>r^A. For bounded r with nonzero r!+s there are no such p sufficiently large; minus r=1 has r!-1=0, hence square automatically. In the latter case r<p^(1/A). Thus for large X we have p=n+1+r<=4X, because r=o(p); so r<=(4X)^(1/A). For each r with nonzero r!+s, the number of prime factors p>=X of that integer is at most log|r!+s|/log X (take zero when |r!+s|=1). This is O_A(r) uniformly for r<=(4X)^(1/A). Each such pair (p,r) determines n=p-1-r uniquely. Summing yields at most O_A(X^(2/A))=o(X) exceptional odd n. It follows that for all but o(X) odd n in [X,2X], **every prime factor**, repeated or simple, has both actual companions square.

No assumptions on any owner heights or number of small ordinary primes are needed for this exceptional-set count. The reflected ordinary divisibility is crucial: counting the possible exceptional p by the true small factorial r!+s, rather than treating arbitrary p in a near-endpoint interval, removes the issue.

### Extension 3: Stronger eventual fixed-shift profile exclusion with true radical deficit

For beta>=0 and A>2beta+3, it is impossible that the following both hold at every sufficiently large n in a fixed unit shift family:

- true radical deficit D_n=S_n/rad(S_n)<=n^beta;
- every valuation-one prime factor of S_n exceeds n^A.

For s=-1 the two conditions need only hold at every sufficiently large **odd** n. For s=+1 the endpoint argument uses all sufficiently large rows.

By Extension 2, for density-one odd n in [X,2X] every factor has double-square companions. Choose G_n to be the set of every valuation-one prime of S_n. It is nonempty for large n under the deficit bound (if all primes have exponent>=2, S_n<=D_n², impossible by factorial growth). Extension 1 yields C_n<=D_n<=n^beta, because every repeated p has v_p(H)>=1, so its denominator exponent is at most e_p-1. The reciprocal error involves only simple q>=X^A, not the repeated primes at all. Their count is O(X log X/log(X^A))=O_A(X) by size of S_n. Thus E_n<<_A X^(1-A) uniformly for the good rows (the |H|/S_n term is much smaller). There exist consecutive good odd rows n,n+2 in [X,2X] for all sufficiently large X, because the number of bad rows is o(X). From (E2),

    1 <= ((n+1)(n+2)) C_n C_(n+2) (E_n+E_(n+2))
      <<_{A,beta} X^(2beta+3-A) = o(E1),

a contradiction.

For a genuine single depth-two owner p_n², D_n=p_n. If p_n<=n^C, this excludes every eventual profile with all valuation-one primes >n^A when A>2C+3. The earlier harmonic-gap result using full repeated prime-power part P_n=p_n² required A>4C+3. More generally if all repeated primes have depth exactly two, D_n²=P_n. For arbitrary repeated depths, D_n is the precise radical deficit and never larger than the full repeated-prime part.

The statement is actual-factorial and unconditional; it still assumes an eventual superlinear floor on simple prime factors and polynomial radical deficit, so it does not exclude unrestricted singleton owners.

### Extension 4: A broader exact harmonic-deficit version

The same proof works if the first profile condition is replaced on odd inputs by

    product_{p^e || S_n, e>=2} p^max(e-v_p(H_n-w_s),0) <= n^beta,

with the simple-factor floor kept on all output rows as in Extension 2. In fact this exact harmonic-deficit condition implies C_n<=n^beta once the simple primes are selected, so it does not require the repeated prime companions to be square. For this version, Extension 2 is used only to ensure all simple factors have double-square companions on density-one odd rows; for simple q>n^A both companions *automatically* satisfy p<=r^A,e^A for large n, since r/q→1. Hence every sufficiently large odd input has the needed simple prime selection, even without removing exceptional rows. If there are no simple primes, G_n may be empty and identity (E1) is valid, so no nonemptiness assumption is needed. This is strictly a conditional profile exclusion, not a bound on harmonic-deficit sizes for actual n.

The preceding reflection identity supplies the congruences; the additional ingredients are exact prime-by-prime denominator accounting and counting true small reflected factorial factors.


### Extension 5: Quantitative alternative without any profile assumption on the outputs

Fix beta>=0, a positive integer h, A>2beta+h+1, eta>0 and nu>0. Suppose that in an arbitrarily large dyad [X,2X] more than (1/(h+1)+eta)X odd input rows n satisfy both the radical-deficit bound D_n<=n^beta and the valuation-one floor q>=n^A. No assumption on other rows.

An input where every prime factor is doubly square has C_n<=D_n and E_n<<_A X^(1-A) by Extensions 1 and 3. Any two such inputs with positive gap<=h contradict (E2) for all sufficiently large X: their harmonic-tail denominator is at most the product of the at most h integers in that tail, O_h(X^h), and lcm(C_n,C_m)<=O_beta(X^(2beta)). Consequently at most 1+floor(X/(h+1)) of the profile inputs have every factor doubly square. At least eta X-O(E1) profile inputs therefore have an ordinary prime p (simple or repeated in the input) with an exact-once companion at the signed endpoint or reflected row.

Discard all inputs whose chosen nonsquare companion is a reflected row r< Z= sqrt(X)/(log X)^(nu/2). For p=n+1+r>=X, each r with nonzero r!+s yields O(r) choices of p|r!+s, so the discarded inputs number O(Z²)=O(X/(log X)^nu)=o(X), regardless of the profile. For the one zero case r=1,s=-1, a nonsquare companion is impossible. The remaining (eta-o(E1))X triggers each supply an actual output m→infinity and an exact-once prime p satisfying

    p <= C_nu m² (log m)^nu.

For endpoints p=m+1 or m+2. For reflected outputs m=r>=Z, p=n+1+m<=2X+1+m, and from m>=Z we have X<=m²(log X)^nu and log X<= (2+o(E1))log m, giving the bound. Thus the guaranteed simple prime at an unbounded actual output does not need to be above the high floor at the input; it has at most near-quadratic output height, for any fixed nu>0.

One can also count >=c eta log X distinct outputs in such a dyad, with absolute positive c. At a fixed reflected row m the corresponding p run through the prime interval [m+X+1,m+2X+1], of length X, so by Brun–Titchmarsh there are O(X/log X) possibilities, each determining n. At a fixed endpoint m the prime p is determined; the number of input n in [X,2X] with p|n!+s is O(X^(2/3)), uniformly for p>=X: in the ordered list of ordinary contacts, adjacent gaps >J contribute at most X/J, while gaps j<=J occur at at most j starts, since each start satisfies prod_{i=1}^j(n+i)-1=0 mod p, a nonzero monic polynomial of degree j, and the starts are distinct modulo p (all n<p). Summing and taking J=floor(X^(1/3)) bounds the count by O(X/J+J²+1). Combine both types at any output, O(X/log X) triggers, giving the asserted distinct-output count. The only standard extra input here is the uniform interval prime bound π(y+X)-π(y)<<X/log X, e.g. Brun–Titchmarsh with modulus 1.

This density transfer is a true improvement on the former full-repeated-part profile: the input uses radical deficit, and the output is guaranteed near-quadratic rather than linear because a repeated input prime as well as a huge simple prime can provide the failing companion. It remains a profile implication, not an unconditional lower bound on squarefree factorial rows.

Counting distinct output contacts (m,p) gives at least Ω(η X^(1/3)) contacts: a reflected contact fixes its input n uniquely, and an endpoint contact has O(X^(2/3)) input preimages. If each output row has at most K such factors, this gives Ω(η X^(1/3)/K) distinct output rows; otherwise some row has more than K.

### Extension 6: harmonic numerator cap without an assumed owner-height bound

On any odd input row n where all repeated prime factors have both actual companions square, the reflection congruence implies that every repeated prime divides the reduced numerator of H_n−w_s. All these primes exceed n, so their product divides that numerator. Its absolute value is at most |H_n−w_s| lcm(1,...,n); the prime number theorem gives

    log rad(repeated part) <= (1+o(1))n.

This consequently holds on density-one odd input rows under the eventual simple-factor floor >n^A, A>2, of Extension 2, without supposing any bound on repeated owner heights. If, in addition, all multiplicities are bounded by a fixed integer E, then the true radical deficit satisfies log D_n <= (E−1+o(1))n on those rows. In particular a single depth-two owner p satisfies log p <= (1+o(1))n there.

This gives an unconditional exclusion of another eventual profile: uniformly bounded exponents e<=E in S_n, with every simple factor at least exp((2(E−1)+epsilon)n) for fixed epsilon>0. Indeed the bound implies the required eventual polynomial simple-factor floor; choose consecutive good odd rows n,n+2 as above. For each, C_n<=D_n and E_n is O(log n exp(−(2(E−1)+epsilon)n)) by the size bound on S_n. The product in (E2) is then exp(−epsilon n+o(n)), impossible. For plus the floor must also hold on even output rows, and for minus odd rows suffice. This is still a profile exclusion, not an unconditional upper bound on generic repeated owner heights.

Separately, without any eventual-profile hypothesis, a repeated prime p>exp((1+epsilon)n) on an odd row cannot have both companions square for all sufficiently large n. Otherwise it would divide the same harmonic numerator, which is smaller than p. At least one actual companion therefore has exact valuation one at p. For this high-owner transfer the output index m is asymptotic to p, since it is p−1−n or the signed endpoint.
