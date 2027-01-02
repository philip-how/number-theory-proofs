# Uniform growing-color asymmetric limb resultants: one-shot sparse cancellation

2 January 2027. AI-assisted unconditional refinement of the all-color signed dyadic limb resultant. The earlier proof holds for fixed s; this companion makes the constants explicit in arbitrary growing colors n=2^s r, including s depending without restriction on the odd prime r. It is still a sparse-expression obstruction, not a general squarefree theorem.

Retain the notation N=2^n+ε, n=2^s r, r odd prime, and the fixed *integer* limb decomposition:
* For plus ε=+1, one limb N unless s=1, in which case the two Sophie factors 2^r±2^((r+1)/2)+1.
* For minus ε=−1, 2^r−1 and plus factors 2^(2^j r)+1, 0≤j<s, with the j=1 factor replaced by the two Sophie factors if present.

All are pairwise coprime. Here s is not fixed. Let U be a proper actual divisor with nonzero rational sparse representation
    U = [∑_(i≤t_A) a_i 2^{e_i}]/[∑_(j≤t_B) b_j 2^{f_j}],
with integer |a_i|,|b_j|≤H, H≥2, integral exponents |e_i|,|f_j|≤Cn for fixed C>0, and positive term counts t_A,t_B, t=t_A+t_B. Choose any particular integer limb Q with
    L=log_2 gcd(U,Q)>0,    R=log_2(Q/gcd(U,Q))>0,
    Z_A=ceil(8n/L), Z_B=ceil(8n/R),
    M_*=Z_A^(t_A−1) Z_B^(t_B−1), J=ceil(2C+2).
Then either M_*≥r, or the following bound holds, with no further color-dependent constants:
    M_* [log_2(tH)+4J G_*] ≥ 3 min(L,R)/4,               (1)
where G_*=1 for the plus sign and G_*=min(2^s,M_*) for the minus sign. All logarithms and subdivisions are exact as specified. For fixed s this recovers the prior branch-relative power bounds, with the M_*≥r regime absorbed into a constant; for arbitrary s the explicit disjunction is necessary.

## 1. Relevant prior algebraic factorization (no fixed-s hypothesis)

Assume M_*<r. Use the asymmetric Dirichlet approximation with independent minima for the two sums, yielding 1≤m≤M_*<r, θ=2^(1/m), B=θ^n, K=Q(θ). It constructs two nonzero special polynomials f,g∈O_K[T] of degree≤Jm, one of the form θ^{u_A}P(θ^(−n)T), the other θ^{u_B}R_0(θ^(−n)T), with P,R_0∈Q[S]. Their exact ratio at B is θ^q U for an integer q, and for every embedding of K
    ||f||_1≤tH·2^(2n/(m Z_A)), ||g||_1≤tH·2^(2n/(m Z_B)).
These statements follow by normalizing each minimum exponent to zero, omitting one zero coordinate per side, and shifting the approximation errors by minus the most negative error on that side. All exponent coordinates before approximation lie in [0,2Cn], independent of s.

The scaled-factor irreducibility argument in the all-color limb theorem depends only on m<r, not on s fixed. Specifically F(T)=T^m+ε has a decomposition into monic integral blocks F_i over K, with scaled normalized forms irreducible over Q, and evaluations N_i=F_i(B) pairwise coprime positive integers forming a coarsening of the stated integer limbs. For minus, put g_0=2^min(s,v_2(m)) and first use blocks T^(m/g_0)−1 and T^(2^j m/g_0)+1 for 0≤j<log_2 g_0. Their scaled substitutions are binomials of degrees m'≤m and exponents n'=n m'/m=2^v r. The minus binomial is irreducible by gcd(m/g_0,n/g_0)=1. Each plus binomial is irreducible by the Vahlen–Capelli criterion except n'=2r, 4|m', where exactly two Sophie factors arise. For original plus use the single plus binomial and the same exception. In that exception the scaled rational factors are S^(2l)±2a S^l+2a² with m'=4l, a=2^{−(r+1)/2}. Each is irreducible by norm valuation −r over Q(i) at the prime 1+i and gcd(l,r)=1. Their monic integral transformed blocks are T^(m'/2)±sqrt(2) T^(m'/4)+1. All roots of every block have modulus 1 under every embedding, since they divide T^m+ε. The evaluated exceptional factors are exactly the two fixed Sophie limbs. (The complete proof of these claims is in the all-color limb theorem, §1; the argument just reproduced uses arbitrary s.)

Set g_0=1 for the original plus sign. For either sign there exists one integer h_0≥m/(4g_0) dividing every positive exponent of every block F_i. Without a Sophie split take h_0=m/g_0; with a split of a block of degree m', take gcd(m/g_0,m'/4), which is at least (m/g_0)/4 because m' is a power-of-two multiple of m/g_0. At most one such split is possible for minus, since n'=2r determines a unique j. Thus all F_i(T) belong to K[T^{h_0}] with this common step.

## 2. One-shot cancellation avoids any uncontrolled growth in the number of colors

On each block, a special polynomial is either coprime to that block or divisible by it: evaluate at a root and use irreducibility of the scaled rational block. Dividing exactly by a block preserves the special-polynomial form with rational coefficients, since the block under scaling becomes a rational scalar times its scaled rational polynomial. It also preserves integrality by monic division. Therefore cancel all block factors common to numerator and denominator until neither remaining polynomial shares a common block. This is legitimate even for growing s; the canceled product D(T) is a monic polynomial in K[T^{h_0}] of degree≤Jm. We must not bound the coefficient loss by an unspecified per-division constant raised to a possibly growing number of divisions.

Instead do the entire cancellation in one division by D. Write D(T)=D_0(T^{h_0}), D_0 monic. Its degree d_0≤Jm/h_0≤4Jg_0. Every root of D_0 has modulus 1 under every embedding: if D_0(α)=0, any h_0th root ζ of α is a root of D, itself a root of a block of T^m+ε. Repetitions of roots in D_0 cause no issue.

For an embedded field, consider monic polynomial D_0(X)=∏_(i=1)^(d_0)(X−α_i), all |α_i|=1. If d_0=0 the quotient is unchanged. Otherwise the formal expansion
    1/D_0(X)=X^(−d_0)∏_i(1−α_i/X)^(-1)
has coefficient at X^(−d_0−j) bounded in modulus by binom(d_0+j−1,j), by the number of weak compositions of j. For quotient of a monomial X^a with a≥d_0, the polynomial quotient is the nonnegative-power part of this expansion times X^a, so its coefficient l1 norm is at most
    ∑_(j=0)^(a−d_0) binom(d_0+j−1,j)=binom(a,d_0)≤2^a.
If a<d_0 the quotient vanishes. Now write any original monomial T^v as T^b(T^{h_0})^a with 0≤b<h_0, a≤Jm/h_0≤4Jg_0. Its quotient by D(T) is T^b times the corresponding quotient in X=T^{h_0}, giving l1≤2^(4Jg_0). Monic long division is linear, so the same multiplicative bound applies to arbitrary coefficient l1 norms. Thus, after all cancellation, the two actual polynomials f_1,g_1 used in the ratio satisfy uniform coefficient and root evaluation bounds
    ||f_1||_1≤ tH·2^(2n/(m Z_A)+4Jg_0),
    ||g_1||_1≤ tH·2^(2n/(m Z_B)+4Jg_0).
This single bound includes an arbitrary number of repeated common block factors, and costs only O_C(g_0) in logarithmic coefficient height. In particular the PLUS sign cost is O_C(1) uniformly in s.

## 3. Actual divisor transfer and explicit inequality

The chosen actual fixed limb Q divides exactly one evaluated block N_i=F_i(B). Set U_i=gcd(U,N_i), V_i=N_i/U_i, U'=U/U_i, so gcd(U',V_i)=1 and L≤log_2 U_i, R≤log_2 V_i. If f_1 is coprime to F_i, the ratio equality after clearing θ powers shows U_i|f_1(B) in O_K, since θ^m=2 is a unit modulo odd U_i. Use the integral resultant of F_i with f_1 to obtain norm lower bound U_i^[K:Q]. Otherwise f_1=F_i f_2, and g_1 coprime to F_i. The ratio then gives V_i θ^v f_2(B)=θ^(v+q) U' g_1(B) with v,v+q≥0, so V_i|g_1(B), using oddness and gcd(U',V_i)=1. Use the resultant with g_1 for norm lower bound V_i^[K:Q]. Both cases are exactly the prior branch transfer and hold independently of s.

The resultant root products, degree of each F_i at most m, now imply respectively
    L≤2n/Z_A + m[log_2(tH)+4Jg_0]
or
    R≤2n/Z_B + m[log_2(tH)+4Jg_0].
The first terms are at most L/4 and R/4. Use m≤M_* and g_0≤min(2^s,m) for minus, g_0=1 for plus, yielding (1).

## 4. Truly uniform owner/cofactor consequences

Take r→∞ with arbitrary s, including s unbounded. Suppose p^h|N and Q is its unique fixed integer limb. For the genuine cofactor U=N/p^h, suppose the actual owner-limb remainder satisfies log_2(Q/p^h)≥δn for fixed δ>0, and AU is a moving bounded-term signed-power sum with |A|,|a_i|≤H, |e_i|≤Cn. Then t_B=1, Z_A≤ceil(8/δ), and M_*≤ceil(8/δ)^(t_A−1) is a fixed bound independent of n,s,r. Hence the M_*≥r alternative is absent for large r, and (1) gives
    h log p ≪_{C,δ,t_A} log(2H),
uniformly in arbitrary growing s, as the bracket's added g_0 term is bounded by the same fixed M_*.
If p^h∤A, the fractional-digit-run inequality for AU gives n≪_{t_A}(1+log H)(1+h log p); combining yields
    log H ≫_{C,δ,t_A} sqrt(n)
uniformly in s. In particular for PLUS all colors except s=1 (which is a fixed finite exceptional color), the premise log_2(Q/p^h)≥δn is simply that the original cofactor itself is large. This fully removes the fixed-color restriction for the large-cofactor small-multiple obstruction.

For a true owner U=p with p²|N in PLUS, L=log_2 p and R≥c n for some absolute c>0 (including the two Sophie limbs at s=1), and Z_B bounded. For fixed term counts t_A,t_B, if M_*<r, the usual numerator-count bound (log p)^(t_A)≪_{C,t_A,t_B} n^(t_A−1)log(2H) holds uniformly in s. If M_*≥r and t_A≥2, then since M_*≪(n/log p)^(t_A−1) we instead obtain log p≪n/r^(1/(t_A−1)). If t_A=1, M_* is bounded independently of n and s, so this alternative is absent for r→∞ and the strong log p≪log(2H) conclusion holds. The analogous explicit alternative applies to any mixed ratio by (1), without an unstated fixed-color constant.

No universal bound is asserted for large exponents with bounded odd prime r, tiny actual owner-limb remainder, or unstructured sparse complexity. This does not resolve the native Wieferich singleton obstruction or either fixed-shift problem.
