# First-depth native wild divisor signatures have polynomially many active indices

31 December 2026. AI-assisted partial theorem for actual base-two native owners. Extends the previously checked first-nonvanishing-depth frequency result in [dyadic-native-wild-divisor-spectrum.md](dyadic-native-wild-divisor-spectrum.md) by bounding the *number of active lower cyclotomic indices*, not merely their totient weight or maximum rank. Exact unconditional statement, arbitrary owner height and arbitrary composite rank. No singleton exclusion or fixed-shift squarefree-infinitude conclusion.

## Theorem

Fix an integer r>=3 and a genuine odd prime p satisfying ord_p(2)=2r. Put h=v_p(2^r+1)>=1, eta=4 mod p of order r, and for 1<=d<r define

    C_d=log_p(Phi_d(4))/p mod p^h in Z/p^h Z,

where log_p is the principal-unit p-adic logarithm, zero on the Teichmueller part. Let

    S={d: 2<=d<r, d does not divide r, C_d !=0 mod p^h},
    J=|S|, E_r=(r-1)^2/(5r-9).

All logarithms in the entropy bounds below are natural. Then

    log E_r <= 2 sum_{d in S} (log d+1)/d
              <= (log(J+1))^2+2 log(J+1).             (1)

In particular, for large r,

    J >= exp(sqrt(1+log E_r)-1)-1
      = (e^(-1)+o(1)) exp(sqrt(log r)).                  (2)

The same signatures satisfy a quantitative residual support constraint for every positive integer j:

    2 sum_{d in S, d∤j} (log d+1)/d
        >= log E_r - log min(j,r-1),                    (3)

and hence the sum of 1/d over this residual support is at least the positive part of the RHS divided by 2(log r+1).

A stronger growing-rank consequence follows by discarding all active d up to any real D>=2:

    2 sum_{d in S, d>D} (log d+1)/d
       >= log E_r - (log D)^2 - 2 log D.                (4)

In particular, for each fixed 0<lambda<1, take D=exp(lambda sqrt(log r)). Uniformly for every actual p as above,

    sum_{d in S, d>D} 1/d >= (1-lambda^2)/2-o(1),       (5)
    #{d in S:d>D} >= ((1-lambda^2)/2-o(1)) D.           (6)

Thus the active signatures are not only numerous but necessarily spread substantially above a growing lower cutoff. For comparison, the previous first-depth frequency estimate F_h>(r-5)/2 only constrained totient weight and allowed a single active index of sufficiently large d. The present theorem excludes any bounded, polylogarithmically sparse, and even exp((1-epsilon)sqrt(log r))-sparse first-depth signature profile, irrespective of p height.

## 1. Exact actual first-depth discrepancy

Write a=4. Since ord_p(2)=2r, ord_p(a)=r, p>2r, and v_p(a^r-1)=h because 2^r-1 is a p-unit. It follows that v_p(log_p a)=h: log_p(a^r)=r log_p a, and the principal-unit logarithm preserves the valuation of a^r-1. Put c=log_p(a)/p^h mod p, which is nonzero. Also a^r-1 ≡ r c p^h mod p^(h+1).

For every 1<=z<r, a^z-1 is a p-unit. Its cyclotomic product involves only d|z with d<r, so its normalized logarithm modulo p^h is the sum of the C_d over these divisors. Comparing the actual integer powers yields

    a^(r-z)-1 = -a^(-z)(a^z-1)
                    [1+(a^r-1)/(1-a^z)].

The bracket is a principal unit with correction of valuation h. Taking p-adic logs, dividing by p, and reducing modulo p^h therefore gives the discrepancy

    Delta(z) = sum_{d<r} C_d (1_{d|r-z}-1_{d|z})

in p^(h-1)(Z/p^h Z), and its quotient in F_p is exactly

    delta(z)=Delta(z)/p^(h-1)
            = -c [ z + r/(eta^z-1) ].                  (7)

This uses log(1+w)≡w mod p^(h+1) for w∈p^h Z_p, p odd and h>=1. Division of a class in p^(h-1)(Z/p^h Z) by p^(h-1) is well-defined modulo p. If d|r, its two indicators are always equal. Thus only d in S contribute, and delta(z) is a deterministic function of the signs

    W_d(z)=1_{d|r-z}-1_{d|z},  d in S.

This deterministic dependence holds even if individual C_d are not divisible by p^(h-1): whenever two sign vectors agree, their sums agree modulo p^h and hence their quotients agree modulo p. No assumption about the lower digit signatures being individually zero is used.

## 2. Collision bound for the actual discrepancy

For a fixed gap 1<=j<=r-2 and 1<=z<=r-1-j, equality delta(z+j)=delta(z), using c!=0 in (7), gives

    j + r/(eta^j eta^z-1) - r/(eta^z-1)=0.

Writing x=eta^z, multiply the nonzero denominators to obtain

    j eta^j x^2 + [ -j(eta^j+1)+r(1-eta^j) ] x + j =0.

This is a nonzero quadratic over F_p, since j is a positive integer <r<p and eta^j is nonzero. The x=eta^z for the indicated z are distinct. Thus at most two pairs of equal delta values occur at every such gap. If N=r-1 and n_v counts occurrences of a value v∈F_p, we have

    sum_v n_v(n_v-1)/2 <= 2(r-2),
    sum_v n_v^2 <= (r-1)+4(r-2)=5r-9.                  (8)

In particular delta takes at least E_r distinct values by Cauchy-Schwarz. More importantly, for Z uniform over {1,...,r-1}, the collision probability of delta(Z) is at most (5r-9)/(r-1)^2. Its Shannon entropy H is bounded below by its collision entropy:

    H(delta(Z))=-sum_v (n_v/N)log(n_v/N)
      >= -log sum_v (n_v/N)^2 >= log E_r.               (9)

The first inequality is Jensen applied to the concave log with probabilities n_v/N, omitting zeros. This lower bound, unlike cardinality alone, controls the complexity averaged over all physical positions.

## 3. Divisor-sign entropy upper bound

For d in S, d does not divide r, so d cannot divide both z and r-z. Under uniform Z the two signs +1,-1 each have probability q_d=floor((r-1)/d)/(r-1)<=1/d, and the zero sign has probability 1-2q_d. Therefore

    H(W_d(Z))=-2q_d log q_d-(1-2q_d)log(1-2q_d)
       <= 2q_d(log(1/q_d)+1)
       <= 2(log d+1)/d.

Here -(1-u)log(1-u)<=u for 0<=u<=1, with the endpoint convention 0 log0=0, and q(log(1/q)+1) is nondecreasing for 0<q<=1. Since delta(Z) is a function of the sign vector, its entropy is at most the entropy of the vector, which in turn is at most the sum of the individual entropies (chain rule and conditioning reduces entropy). Combine with (9) to prove the first bound in (1). The function (log x+1)/x is nonincreasing for x>=1; for J distinct integers d>=2,

    2 sum_{d in S} (log d+1)/d
        <= 2 sum_{d=2}^{J+1} (log d+1)/d
        <= 2 integral_1^(J+1) (log x+1)/x dx
         = (log(J+1))^2+2 log(J+1).

This is the second bound in (1). Solving the quadratic in log(J+1) for large r proves (2), because log E_r=log r-log5+o(1) and sqrt(1+log E_r)=sqrt(log r)+o(1).

If d|j then W_d(Z) is determined by Z mod j, whose entropy is at most log min(j,r-1). Upper-bound the joint entropy of those components by this quantity and apply the individual upper bound only to the remaining components. Together with (9) this proves (3). Division by 2(log r+1) gives its reciprocal consequence. For example, j=lcm(1,...,floor(theta log r)), 0<theta<1, has log j=(theta+o(1))log r by the prime number theorem; all d<=theta log r divide j, so the active reciprocal mass above theta log r is at least (1-theta)/2-o(1).

Without using any modulus j, the entropy of active indicators with d<=D is at most 2 integral_1^D (log x+1)/x dx=(log D)^2+2log D. Subtract this from (9) to obtain (4). For D=exp(lambda sqrt(log r)), its RHS is (1-lambda^2-o(1))log r. Since log d+1<=log r+1, division gives (5). Each d>D contributes strictly less than 1/D to the reciprocal sum, giving (6). All constants and error terms are independent of p and h.

## 4. Scope and potential use

The theorem uses exact native owner arithmetic, not arbitrary finite-field phases. It applies at h=1 as well as at repeated h>=2. If all nondivisor signatures at depths <h vanish individually, then each active d counted in (2) has v_p(log_p Phi_d(4)) exactly h (equivalently v_p(Phi_d(4)^(p-1)-1)=h), so the conclusion gives many genuinely exact-depth lower cyclotomic bases. This latter interpretation assumes individual vanishing of their lower digits; without it only the nonzero classes mod p^h are asserted.

For h>=2 it rules out all sparse first-nonzero-depth profiles including the possibility of a bounded number of large-rank signature indices, but arbitrary dense supports remain possible. It does not prove the lower profile vanishes, does not bound native Wieferich prime heights, and does not show any fixed shift has infinitely many squarefree rows. No priority claim.

Independent derivation based on the exact first-depth discrepancy in the prior divisor-spectrum note; entropy inequalities proved above or stated with their elementary standard proofs. The present collision/entropy bound is distinct from the previously published Vandermonde frequency-weight obstruction.

Exact actual sanity check: known p=1093, r=182 (order_1093(2)=364), h=2. Over modulus p^3, compute log_p u by taking w=u^(p-1)-1 mod p^3, then (w-w^2/2)/(p-1) mod p^3; normalize by p and derive C_d by divisor-sum subtraction. Checked all 181 z positions: zero mismatches in (7). There are 174 active nondivisor signature indices; delta takes 167 distinct values, 16 equal unordered pairs total, maximum 2 at any fixed gap. Actual entropy 5.08548809567, lower collision bound 3.59348880492, sign entropy upper bound 32.41256592532. This is an illustrative test of the exact formulas, not evidence substituted for the proof.

## 5. Strong polynomial-scale strengthening via prime-valuation entropy

The preceding subexponential count can be substantially improved because the divisibility indicators at small d have strong dependence. Write N=r-1 and keep Z uniform on {1,...,N}. For a rational prime ell define V_ell=v_ell(Z). Its tails satisfy P(V_ell>=a)=floor(N/ell^a)/N<=ell^(-a), hence E V_ell<=1/(ell-1). Compare its distribution to the geometric probability q_a=(1-1/ell)ell^(-a), a>=0. If p_a are the actual probabilities, Jensen gives sum_{p_a>0} p_a log(q_a/p_a)<=log sum_{p_a>0} q_a<=0. Thus cross-entropy gives

    H(V_ell) <= -log(1-1/ell)+(log ell) E V_ell
             <= -log(1-1/ell)+log ell/(ell-1).          (10)

The same bound holds for v_ell(r-Z), since r-Z is uniform on the same set. The sign vector of all d<=D is a function of the prime valuations of both Z and r-Z at primes ell<=D. Consequently its entropy is bounded by twice the sum of the RHS of (10):

    H((W_d)_(d in S,d<=D))
        <= 2log D+2loglog D+O(1), D>=3,                (11)

with absolute constant. For completeness the two elementary Mertens bounds here can be obtained from log(floor D!)=sum_{ell^a<=D} floor(D/ell^a)log ell: replacing floors costs O(psi(D))=O(D) by classical Chebyshev, and dividing by D and applying Stirling yields sum_{ell<=D}log ell/ell=log D+O(1) after removing the convergent higher-power sum. Then sum log ell/(ell-1)=log D+O(1) by a convergent correction. Partial summation gives sum_{ell<=D}1/ell=loglog D+O(1), and -log(1-1/ell)=1/ell+O(1/ell^2). This proves (11).

Combining (11) with (9) and the individual sign entropy bounds on d>D yields the stronger version of (4):

    2 sum_{d in S,d>D} (log d+1)/d
       >= log E_r - 2log D - 2loglog D - C             (12)

for an absolute constant C and every real D>=3. In particular if D=r^lambda for fixed 0<lambda<1/2, after division by 2(log r+1),

    sum_{d in S,d>r^lambda} 1/d >=(1-2lambda)/2-o(1),
    #{d in S:d>r^lambda} >=((1-2lambda)/2-o(1))r^lambda. (13)

At the near-square-root boundary take D=epsilon sqrt(r)/log r, where epsilon>0 is a sufficiently small absolute constant. Then D>=3 for r large, and 2log D+2loglog D=log r+2log epsilon-2log 2+o(1). Since log E_r=log r-log5+o(1), choose epsilon so the RHS of (12) is >=1 for all sufficiently large r. This proves the uniform polynomial-scale count

    sum_{d in S,d>D}1/d >> 1/log r,
    #{d in S:d>D} >> sqrt(r)/(log r)^2.                 (14)

Thus at least a constant times sqrt(r)/(log r)^2 genuinely active nondivisor signatures have rank d>epsilon sqrt(r)/log r. This strictly improves the total count (2) as well as the tail (5)–(6); no hypothesis on the numerical height of p or on r's primality. All implied constants absolute.

In addition, there are >>sqrt(r)/(log r)^2 distinct actual rational primes q>r^(1/3), q≠p, dividing these lower cyclotomic factors and having log_p(q)/p nonzero mod p^h. For any active d, additivity of the logarithm over the rational prime factorization of Phi_d(4) implies at least one such q, not necessarily primitive. For q odd and order ord_q(4)=e, its occurrences in Phi_d(4) are restricted to d=e or d=e q^a (a>=1), by the standard LTE/cyclotomic factorization. Thus any q<=r^(1/3) can account for at most 1+log r/log2 indices, and all such small q together account for O(r^(1/3) log r)=o(sqrt r/log^2r). No p occurs because d<r. Assign one of the remaining q>r^(1/3) at each surviving active d; each can occur at most 4 times, so the distinct-prime bound follows. This last result says valuation of the p-adic logarithm of each such q is <=h, not necessarily exact h. It does not ensure q's rank is odd or coprime to 2r, so the previous companion-ray transfer cannot be applied to all of these primes without further work.


## Supplement: joint smooth-part entropy gives an unrestricted endpoint exponent exp(−1/2)

31 December 2026. Follow-up to the first-depth entropy proof above. This is an exact unconditional strengthening for arbitrary genuine base-two native rank r, using the same discrepancy and active signature set S, with no additional hypotheses on r,p,h. It does not exclude general square owners or resolve fixed-shift squarefree infinitude.

Put α=exp(−1/2)=0.6065306597... . For a sufficiently small absolute ε>0, let D=ε r^α. Then for all sufficiently large r,

    sum_{d∈S,d>D} 1/d ≫ 1/log r,
    #{d∈S:d>D} ≫ r^α/log r.

In particular there are ≫r^α/log r distinct actual rational primes q>r^β, q≠p, for any fixed β<α, dividing the corresponding lower cyclotomic factors and satisfying log_p(q)/p nonzero mod p^h. The implied constants may depend on β for the prime assignment, but not p or h.

Proof. Write N=r−1 and Z uniform on {1,…,N}. The preceding note proved that the exact first-depth discrepancy δ(Z) is determined by the full signs W_d(Z)=1_{d|r−Z}−1_{d|Z} for d∈S, and that

    H(δ(Z)) ≥ log[(r−1)^2/(5r−9)]
                 = log r−log 5+o(1).

For each d∈S one has H(W_d(Z)) ≤2(log d+1)/d. We improve the joint low-index sign entropy bound, using elementary dependence between divisibility indicators.

For any D>sqrt N let A and B' be the D-smooth parts of Z and r−Z: the maximal divisors all of whose prime factors are at most D. Every sign with d≤D is determined by (A,B'). Let E be the event that both Z and r−Z have a prime divisor greater than D. Each number is at most N, so each such large prime divisor is unique. The marginal probability is therefore

    P(P^+(Z)>D) = (1/N) sum_{q prime,D<q≤N} floor(N/q)
                 = log(log N/log D)+O(1/log r),

uniformly for r^.55≤D≤r^.7, by the classical Mertens reciprocal-prime estimate sum_{q≤t} 1/q=loglog t+C+O(1/log t) and the floor error O(π(N)/N)=O(1/log N). This Mertens error also follows by partial summation from the elementary estimate sum_{q≤t} (log q)/q=log t+O(1) derived in the preceding note. Since r−Z has the same distribution, the union bound gives P(E)≥2P(P^+(Z)>D)−1.

Conditional on E, A,B' are each at most N/D, so H(A,B'|E)≤2log(N/D). On E^c the pair is determined by Z and has at most N possible values, so H(A,B'|E^c)≤log N. Including the event bit (entropy at most log 2) gives

    H(A,B') ≤ log N−P(E)(2log D−log N)+log 2.

For fixed 1/2<λ<α and D=r^λ, the marginal is log(1/λ)+o(1)>1/2, and hence P(E)≥2log(1/λ)−1−o(1). The preceding entropy upper bound is thus

    H(A,B') ≤ [1−(2λ−1)(2log(1/λ)−1)+o(1)]log r.

By entropy subadditivity of the high-index signs, comparison with H(δ(Z)) gives

    sum_{d∈S,d>r^λ} 1/d
        ≥ (2λ−1)(2log(1/λ)−1)/2−o(1),

and #{d∈S:d>r^λ}≫_λ r^λ. We can reach the endpoint with one logarithmic loss as follows.

Take D=ε r^α with small absolute ε fixed independently of r. Since log N=log r+o(1), the marginal estimate becomes

    log(log N/log D)+O(1/log r)
       = 1/2 + (−log ε)/(α log r)+O(1/log r),

where the implied constant can be taken absolute in the stated D range: the Mertens errors there are uniformly O(1/log r), and for fixed ε the second-order Taylor error is O_ε(1/log²r)=o(1/logr). Hence for any prescribed fixed large constant T, choosing ε small enough gives P(E)≥T/log r for all sufficiently large r. Also 2log D−log N=(2α−1)log r+O_ε(1). Consequently the entropy deficiency log N−H(A,B') can be forced larger than log 5+2 for all sufficiently large r. The comparison with the actual δ entropy gives high-index total entropy at least 1. Since H(W_d)≤2(log r+1)/d, high-index reciprocal mass is ≫1/log r; every d>D contributes <1/D, so the number of high-index active d is ≫D/log r=≫r^α/log r.

The actual prime extraction is exactly the additive-log/LTE support argument of the preceding note. An active C_d nonzero mod p^h forces at least one actual rational factor q of Φ_d(4) with log_p(q)/p nonzero mod p^h. All such q are odd, and q≠p because d<r=ord_p(4). An odd q occurs only when d=e=ord_q(4) or e q^a (a≥1). Hence q≤r^β can account for only O(r^β log r)=o(r^α/log r) labels for 0<β<α fixed; each remaining q>r^β accounts for O_β(1) labels. Distinct assigned primes therefore retain the endpoint count. The claim for β≤0 follows by taking any fixed β' in (0,α). This does not require the primes to have exact p-adic signature depth, merely nonzero at level p^h.

The reduced-residue separate-sign result uses a corresponding coprime weighted convolution to attain exponent α with a fixed larger polylogarithmic loss; see [the separate companion-ray note](fermat-reduced-residue-entropy-companion-bank.md). No priority claim. 