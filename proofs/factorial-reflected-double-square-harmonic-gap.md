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
