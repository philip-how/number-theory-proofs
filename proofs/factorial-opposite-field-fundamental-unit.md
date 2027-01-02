# Fundamental opposite factorial Pell unit, uniformly under large divisor normalization

2 January 2027. This extends the earlier even-normalization [centered Pell theorem](factorial-centered-pell-primitivity.md) unconditionally to odd normalized factorial quotients, gives an unrestricted-parity bounded-index result in Section 6, and derives explicit cofactor separation. The odd-prime-root argument recovers the earlier even case; no claim of novelty is made for that case. The results use prime mass in fixed progressions, Brun–Titchmarsh, and quadratic units, and do not exclude an isolated square factor.

## 1. Statement

Fix any ε in (0,1/4). For every sufficiently large n and every positive integer divisor c of n! satisfying

    log c <= (1/4−ε) log(n!),

put F=n!/c and K=Q(sqrt(F²−1)). Then the actual norm-one unit

    E=F+sqrt(F²−1)

is the fundamental positive unit of the full ring of integers of K. There are no norm-minus-one units. In particular the regulator is exactly log E=log(2F)+O(F^(−2)). This applies to every fixed normalization c for all sufficiently large n.

## 2. Uniform elementary factorial log mass

For a set of primes P, write W_n(P)=sum_(p≤n,p∈P) v_p(n!) log p, and L=log(n!). By Legendre,

    n/p−1 <= v_p(n!) <= n/(p−1).

Consequently for every P, uniformly,

    W_n(P)=n sum_(p≤n,p∈P) log p/p + O(n).

Indeed the error from floors is ≤θ(n)=O(n); the upper correction n sum_p log p/[p(p−1)] is O(n). For any fixed reduced residue class modulo q, the PNT in arithmetic progressions and partial summation give mass (1/φ(q)+o(1)) L, since L∼nlog n. Dividing n! by c removes at most log c of mass from any prime set. A single prime p, even varying with n, carries at most n log p/(p−1)=O(n).

We also need the following uniform upper bound for odd primes ℓ tending to infinity:

    W_n({p : p≡±1 mod 4ℓ})=o(L),                   (1)

uniformly over all such sequences ℓ=ℓ(n)→∞. Here is a direct proof. Set q=4ℓ. For p≤q² in these two classes, the trivial sum over positive integers kq±1 with k≥1 gives

    sum log p/p = O((log q)²/q).

For p≥q², the Brun–Titchmarsh inequality π(t;q,a)≤2t/(φ(q) log(t/q)) yields by partial summation

    sum_(q²≤p≤n, p≡a mod q) log p/p = O((1/φ(q)) log n),

because log(t/q)≥(1/2)log t there. If q²>n this range is empty; if q>n the first sum bound still applies. Combining both estimates gives (1): φ(q)=2(ℓ−1), so both terms are o(log n) for ℓ→∞. All constants are absolute. For fixed ℓ the corresponding mass is (1/(ℓ−1)+o(1))L.

## 3. No proper norm-one power, even in the full ring of integers

Since F>1, F²−1 is nonsquare. E is an algebraic integer of norm one. Suppose it is a proper power of a positive norm-one unit. Taking a prime divisor ℓ of its index gives E=η^ℓ with η>1 an algebraic integer of norm one in K. Its trace k=η+η^(−1) is an integer ≥3; put C_j(k)=η^j+η^(−j), so C_0=2, C_1=k, C_(j+1)=k C_j−C_(j−1). In particular

    C_ℓ(k)=2F,                log k ≤ (log(2F))/ℓ+log 2.       (2)

The bound follows from η=(F+sqrt(F²−1))^(1/ℓ)<(2F)^(1/ℓ).

First let ℓ≥3 be odd. The recurrence gives C_ℓ(k)=k P_ℓ(k) for an even integer polynomial P_ℓ, with P_ℓ(0)=(−1)^((ℓ−1)/2)ℓ (e.g. C_j(k)=2T_j(k/2)). For an odd prime p≠ℓ with p|F but p∤k, choose a root α of Z²−kZ+1 over F_(p²). The recurrence gives

    α^ℓ+α^(−ℓ)=0, hence α^(2ℓ)=−1.

It follows that the order of α is 4 or 4ℓ. Order 4 would imply k=α+α^−1=0 mod p, excluded. Therefore ord(α)=4ℓ, and since Frobenius fixes or inverts α, p≡±1 mod 4ℓ. (This argument also rules out a repeated-root degeneracy, since α=±1 cannot satisfy α^(2ℓ)=−1 at an odd prime.)

For all other odd primes p≠ℓ that divide F, necessarily p|k; P_ℓ(k) is then a p-unit by its constant term, and hence v_p(k)=v_p(F). Thus

    log k >= log F − W_n({p:p≡±1 mod4ℓ}) − O(n).       (3)

The O(n) accounts for p=2 and ℓ. No equidistribution of Fermat digits or unproved large sieve is used.

Write a=log c/L∈[0,1/4−ε]. For a fixed ℓ≥3, (3) gives

    log k / L >= 1−a−1/(ℓ−1)−o(1),

while (2) gives at most (1−a)/ℓ+o(1). Their difference is

    (1−a)(1−1/ℓ)−1/(ℓ−1).

At ℓ=3 this is at least 2ε/3; for ℓ≥5 it is even larger, as 1−1/ℓ increases and 1/(ℓ−1) decreases. This excludes all bounded odd prime ℓ, uniformly over c (for a fixed bound on ℓ there are finitely many APs). For any unbounded sequence of ℓ use (1), so (3) gives log k/L ≥1−a−o(1)≥3/4+ε−o(1), whereas (2) gives o(1). A hypothetical infinite sequence of counterexamples either has a bounded subsequence of ℓ or one tending to infinity; both alternatives are impossible. This proves the uniform claim for all odd ℓ.

If ℓ=2, the trace k satisfies 2F=k²−2; k even, hence F=2Y²−1. Any odd prime p|F then has (2/p)=1. But the primes with (2/p)=−1 have total original factorial mass (1/2+o(1))L by §2 with q=8. Since log c≤(1/4−ε)L, at least one such prime still divides F. Contradiction. All possible prime roots of the norm-one unit have been excluded.

## 4. Absence of norm-minus-one units

The norm-one unit subgroup has now been shown to be generated by ±E. If the fundamental positive unit η of K had norm −1, its square would be the least positive norm-one unit, hence E=η². Its trace k=η−η^(−1) is integral and satisfies k²=2F−2, so k is even and F=1+2Y². Any odd p|F would then satisfy (−2/p)=1, contradicted by the positive remaining factorial mass at primes with (−2/p)=−1. Hence η has norm +1 and equals E. The regulator assertion follows.

## 5. Actual opposite square-root cofactor separation

For any actual x,y>1 with x²|(F+1), y²|(F−1), put A=(F+1)/x² and B=(F−1)/y². These are positive integers. They cannot be equal: if A=B then A(x²−y²)=2, impossible for x,y>1. Let d=|A−B|>0. The positive norm-one number

    u=(A+B+2sqrt(AB))/d

lies in K since AB x² y²=F²−1; its conjugate is the inverse. It is an algebraic integer if and only if its trace 2(A+B)/d is integral: one direction follows from the integral trace of an algebraic integer, the other from the monic polynomial Z²−[2(A+B)/d]Z+1. If integral, it would be a positive norm-one unit with

    1 < u < E

because (A+B)/d≤(F+1)/4+(F−1)/4=F/2<F, and t+sqrt(t²−1) strictly increases for t>1. Contradiction. Thus

    |A−B| does not divide 2(A+B).                     (4)

In particular A−B cannot equal +2 or −2. The exact nonzero-residue obstruction and gcd gap follow as in the [companion opposite dyadic theorem](dyadic-opposite-square-root-cofactor-gap.md): gcd(x²−1,y²−1) divides A−B−2, which is nonzero, so

    |A−B−2| >= gcd(x²−1,y²−1).

For fixed positive c, every actual exterior prime-square owner of n!±c with p>n is coprime to c and is also an owner of F±1. Thus the theorem applies to arbitrary products of such square-root divisors on the two signed rows simultaneously. Raw cofactors of n!±c have the corresponding forbidden difference ±2c. If F even, A,B are odd and coprime, so (4) rules out in particular every d|4 (where applicable); for F odd the more general exact trace condition handles the parity possibilities.

This is an unconditional pointwise regulator and cofactor interaction, not a claim that either signed row is squarefree, that the two rows must have any particular owner, or that every cofactor difference is small enough to be excluded. The earlier results on canonical fields Q(sqrt(F(F±1))) are related but do not yield this distinct opposite-field primitivity.

## 6. A stronger variable-index classification for arbitrary large factorial divisors

The same residue argument can bound the entire possible unit index, without merely its prime factors. Fix δ>0. Uniformly over all integer divisors F of n! with log F≥δ log(n!), the index m of E=F+sqrt(F²−1) in the positive norm-one units of its quadratic field is bounded in terms of δ. More precisely, for each fixed m≥2 that occurs along arbitrarily large such n,

    limsup log F/log(n!) <= 4m/φ(4m)².                  (5)

In particular when δ is strictly greater than the displayed constant, that index cannot occur for large n. The same claim holds if one merely has a norm-one mth root of E in its ring of integers.

Write E=η^m, k=η+η^(-1)∈Z≥3 as before, and N=4m, d=φ(N)/2. Let Ψ_N(T) be the monic integer minimal polynomial of ζ_N+ζ_N^(-1), of degree d. It divides C_m(T) over Z, because C_m(ζ_N+ζ_N^(-1))=ζ_N^m+ζ_N^(-m)=0. In particular Ψ_N(k)>0 is an actual positive divisor of 2F. Its roots come in pairs ±2cos(2πa/N) (since N divisible by 4, negation comes from another primitive Nth root). For m≥2 we have even d, and each paired product at k≥3 is at least k²−4≥k. Hence

    log Ψ_N(k) >= (d/2) log k >= (d/(2m)) log F,       (6)

using E=η^m and F=(η^m+η^-m)/2<k^m. The primitive root condition is exact also for composite m: the cyclotomic identity Φ_N(Z)=Z^d Ψ_N(Z+Z^-1) shows that for any p not dividing N with p|Ψ_N(k), a root α of Z²−kZ+1 is a root of Φ_N mod p and thus has exact order N. Frobenius fixes or inverts it, so p≡±1 mod N.

To bound the allowed log mass uniformly for m→∞ use the same Brun–Titchmarsh argument as §2 with modulus N=4m (φ(N) now general). The total original factorial mass at p≡±1 mod N is at most

    O(n log²(N)/N + L/φ(N)).                            (7)

The exceptional p|N contribute at most O(n loglog n). Indeed η>1 has trace ≥3, so m≪log F≤L and log N=O(log n); for p≤(log n)² the estimate n sum log p/(p−1)=O(n loglog n) follows from Chebyshev/partial summation. For p>(log n)² use n sum_(p|N) log p/(p−1)≪n log N/(log n)²=O(n/log n). The extra factor 2 in 2F costs only log 2.

If m→∞, each term in (7) and the exceptional mass is o((d/m)L). To see this explicitly use the elementary bound m/φ(m)≪loglog(3m), hence d/m≫1/loglog(3m). Dividing L/φ(N) by (d/m)L gives O(m/φ(N)²)=o(1); dividing n log²N/N by (d/m)L gives O(log²N/(φ(N) log n))=o(1), uniformly even when m≈L. The exceptional ratio is O((loglog n)(loglog(3m))/log n)=o(1). This contradicts (6) for log F≥δL. Thus m must be bounded.

For a fixed m, k→∞ because F→∞. The monicity of Ψ_N and the trace identity sharpen (6) to log Ψ_N(k)=(d/m+o(1))log F. Its p|N mass is O_m(n), and the permitted two APs have total mass (2/φ(N)+o(1))L=(1/d+o(1))L. This gives (5).

For clarity the maximum of 4m/φ(4m)² over all m≥2 is 3/4, at m=3. For odd m this constant is m/φ(m)², whose prime-power factors p^{2−e}/(p−1)² each are ≤3/4 and decrease with e; equality only for p=3,e=1. For m=2^a u even with odd u, the constant is 2^(-a) u/φ(u)²≤1/2. Thus the stronger index theorem recovers the norm-one primitivity at log F>(3/4+ε)L, and for smaller fixed δ it explicitly restricts the finite possible powers. It does not exclude any actual prime square by itself.
