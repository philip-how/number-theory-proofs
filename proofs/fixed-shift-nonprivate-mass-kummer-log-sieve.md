# Fixed-shift actual nonprivate mass logarithmic gain via Kummer support and linear sieve

1 January 2027. An unconditional actual fixed-shift cofactor improvement on a suitable fixed prime AP, using the verified finite Kummer-support filter plus an ordinary dimension-two upper-bound Selberg sieve. It improves the previous modular mismatch bound M_r>=r+anchor by an almost-logarithmic factor on density-one prime rows. The scope remains the extreme upper height of genuinely private square owners, not generic mid-sized owners.

Fix odd C>1, actual N_r=2^r+C at odd prime r. Put A=-2 and, for each odd factor p of N_r, define the intrinsic quotient Q_p=ord_(F_p^*/<C>)(A), which is 1 or r. The full nonprivate part M_r is the product of actual full prime powers with Q_p=1. All private factors are 1 mod r. For every fixed epsilon>0 there is a fixed reduced prime progression R (depending on C,epsilon) such that on a relative-density-one subset of its prime rows,

    M_r > r (log r)^(1-epsilon).                            (1)

In particular every actual private divisor p²|2^r+C on these rows satisfies

    p << 2^(r/2) / [sqrt r (log r)^((1-epsilon)/2)].           (2)

All actual nonprivate prime powers are disjoint from the private owner; no assertion for a repeated p itself in the reciprocal part. No native-status hypothesis or uniform growing shift threshold.

## 1. Fixed mismatch progression and arbitrarily thin prime support

Use the fixed modular mismatch AP from the original reciprocal theorem: if q!=3 divides 2+C, choose r=-1 mod ord_q(A) and odd. Then q divides target 2+C but not actual N_r, because A=C modq, ord_q(A)>2 and A^r=A^-1!=A. If 2+C=3^k,k>=2 choose r=5 mod6; N_r=3 mod9 but the target is 0 mod9. These conditions define a fixed reduced progression r=r0 mod L0. In either case

    M_r=2+C mod r, M_r!=2+C,

and for large prime r>2+C necessarily M_r>=r+2+C.

Take the finite Kummer filter from the [growing-power support theorem](growing-power-menu-kummer-support-kernel-density.md): choose a finite set P of large odd primes ell, excluding all prime divisors of L0 and all primes dividing the gcd of valuations of either fixed base 2,C. Let L1=∏ell. Refine r=r0 modL0 by r=1 modL1, still a fixed reduced progression. Consider the extension F=Q(ζ_(L1)) and E=F(2^(1/ell),C^(1/ell):ell∈P). Its Kummer product independence and Chebotarev densities are as established in the cited support theorem. For each ell, a prime p≡1 mod ell has Kummer digit pair w_2,w_C mod ell, and the actual relation 2^r=−C modulo p implies r w_2=w_C (sign disappears since (p−1)/ell is even). With r=1 mod ell the condition w_2=w_C holds. For p not ≡1 mod ell there is no constraint. Thus every actual prime factor p of N_r belongs to a fixed Frobenius set S of density

    delta=∏_(ell∈P)(1−1/ell),

with the finite ramified exceptions added to S. The density may be chosen arbitrarily small, since all excluded ell belong to a fixed finite set and reciprocal prime sum diverges. In particular all prime factors of M_r belong to S, even though M_r need not be squarefree.

## 2. Uniform linear upper sieve: r prime and jr+B supported on S

Let B=2+C be the fixed anchor. For a dyad X<r<=2X, a positive integer j≤J=(log X)^K for any fixed K>0, count prime r such that m=jr+B has every prime factor in S. This count is over all prime rows (no need impose the fixed AP for the upper bound). At each odd prime q≥3, the condition r prime (>X) excludes residue r=0 modulo any q≤z<X. If q∉S and q∤jB, the support condition excludes the second distinct residue r=-B/j modq. For q in S or dividing jB, simply exclude r=0 only. Thus for all q≤z, q odd, the number of forbidden residues is omega(q)=2 in the first case, 1 otherwise, always <q. Ignoring q=2 is harmless.

Here is a direct standard Selberg upper sieve estimate with all uniformity recorded. For the set of interval integers (length X+O(1)), squarefree d supported on the sieving primes has count of simultaneous forbidden residues X omega(d)/d+O(omega(d)), where omega(d)=∏_{q|d}omega(q), by CRT. With z=X^(1/10), the standard Selberg upper bound (weights supported on d<=z) is

    SieveCount <= X/G(z) + O(z²(log z)^6),
    G(z)=∑_(d<=z squarefree, odd) ∏_(q|d)[omega(q)/(q−omega(q))].

For precision the standard optimal weights have lambda_1=1 and absolute lambda_d bounded by ∏_{q|d}(1−omega(q)/q)^−1, from the usual formula
    lambda_d = μ(d) ∏_(q|d)(1−omega(q)/q)^−1 * G_d(z/d)/G(z),
where G_d is the same sum supported coprime to d. Since G_d(z/d)<=G(z), this is O((log z)^2) uniformly by the ordinary Mertens product and omega(q)<=2. Expanding the squared-weight sieve, the total remainder is bounded by (∑_{d<=z} |lambda_d| omega(d))², since omega(lcm(d,e))<=omega(d)omega(e). Finally sum_{d<=z} 2^omega0(d)<<z log z (omega0 distinct prime count, use 2^omega0(d)<=tau(d)), giving stated error. This is the usual elementary Selberg main quadratic form minimization; if desired one can cite any standard Selberg upper-bound sieve theorem with the displayed local progression count/remainder.

We need a uniform lower bound on G(z). Put y=z^(1/8), and normalize the Euler product weights over all subsets of odd primes q≤y proportional to ∏_{q|d} omega(q)/(q−omega(q)). Under this product probability, q belongs with probability omega(q)/q, so expected log d≤2∑_{q<=y} logq/q =2 log y+O(1)<(1/3)log z for large z. Markov gives at least 2/3 of the total product weight on d<=z. Hence

    G(z) >> ∏_(3<=q<=y) (1−omega(q)/q)^−1.

Chebotarev/PNT partial summation for the fixed S of density delta gives, for any fixed theta>0,
    ∑_(q<=y,q∈S) 1/q <=(delta+theta)loglog y+O_(S,theta)(1).
(Adding finite ramified exceptions makes no difference.) All exceptional primes q|jB cost at most one further 1/q each. Uniformly for j≤log^K X we have ∑_{q|jB}1/q=O(logloglog(10X)); indeed the product of the smallest t primes grows exponentially in t, and the usual Mertens prime reciprocal upper bound applies, or use the standard ∏_{q|n}(1−1/q)^−1 << loglog(3n). Therefore, using log(1−ω/q)^−1>=ω/q,

    G(z) >>_(S,theta,B,K) (log X)^(2−delta−theta) / (loglog X)^O(1).

The exact loglog power is irrelevant and can be taken an absolute fixed exponent. Consequently, uniformly in j≤J,

    #{prime r in (X,2X]: all prime factors of jr+B in S}
       << X (loglog X)^O(1)/(log X)^(2−delta−theta) + O(X^(1/5)(log X)^6).

This result does not need an asymptotic for S in residue classes, only its global prime reciprocal estimate; all fields are fixed before X tends to infinity.

## 3. Deduction on actual fixed-shift rows

Choose delta,theta each <epsilon/4, and first consider 0<epsilon<1 (larger follows or is already implied by mismatch). On the fixed refined AP, if M_r<= (2X)(log(2X))^(1−epsilon), then M_r=jr+B with integer j>=1 and j<=O((log X)^(1−epsilon)). Every factor of this jr+B is in S. Summing the uniform sieve bound over these O(log^(1−epsilon) X) possible j gives

    O(X (loglog X)^O(1)/(log X)^(1+epsilon−delta−theta))
       + O(X^(1/5)(log X)^7)
     = o(X/log X).

The fixed refined AP has asymptotic X/(phi(L0 L1)log X) prime rows, so this loss is o(1) relative. Thus almost every actual row has M_r>r(log r)^(1−epsilon), proving (1). If p² is private, then N_r>=p² M_r; applying (1) gives (2) with a harmless fixed constant.

The same argument can use any fixed signed coprime pair with a positive fixed anchor target and a compatible fixed mismatch AP. The main dyadic plus scope is explicit. It also works on a fixed finite set of color shifts C^u by refining their residues and choosing a common finite Kummer field, provided they share compatible mismatch; no arbitrary giant moving target is needed. The result is an actual mass lower bound, not merely a count or entropy of source primes. It does not eliminate isolated ordinary private square owners at p=exp(o(r)) or prove a fixed-shift squarefree value. No novelty priority claim.
