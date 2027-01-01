# Supported fixed shifts: linear regulator and quadratic squarefree-kernel barrier

For prime-power bases this kernel cutoff is already contained in the stronger [earlier pointwise kernel theorem](shifted-powers-pointwise-square-kernel.md). The present proof is an alternative supported-shift argument valid for arbitrary fixed integer bases.

1 January 2027. Addendum to the [general shifted-power kernel theorem](shifted-power-squarefree-kernel-regulator-barrier.md). When the fixed shift has no prime factor outside the base, the Pell norm element can be converted exactly to a unit; the refined coefficient term B' in a standard logarithmic-form bound then strengthens sqrt(n) regulator to linear n. For odd shifts of base 2 this specializes to c=±1, not +3.

Fix a>=2 and nonzero fixed signed integer c with rad(|c|)|rad(a). For large n write a^n+c=k z², k squarefree positive. Put tau=n mod2, s=ceil(n/2), x=a^s, D=a^tau k, mu=-a^tau c. Then D is nonsquare for n sufficiently large as proved in the previous note, and the regulator R_D of Q(sqrt D) satisfies
    R_D >>_(a,c) n.
Consequently
    k >>_(a,c) n²/(log n)^2,
and every t²|a^n+c satisfies
    t <<_(a,c) a^(n/2) log n / n.
These are unconditional pointwise assertions. For clarity, the more general previous bound k>>n/log²n holds also for shifts not supported on the base, but the stronger proof here does not apply to +3 of base2.

Proof. Let beta=x+z sqrt D and beta'=mu/beta as before; beta∼2x. Since c and a have the indicated prime support relation and both are fixed, |mu| divides x for all sufficiently large n (uniformly in the two parities). Therefore
    U := beta²/|mu| = (x²+D z²)/|mu| + (2xz/|mu|) sqrt D
is an algebraic integer: the first numerator equals 2x²-mu and is divisible by |mu|; the second coefficient is integral. Its norm is exactly 1 and both real embeddings are positive. As beta grows with n, U>1. Thus U=epsilon^m exactly for m>=1 and epsilon the fundamental totally positive unit of the quadratic field, with L=log epsilon ∈{R_D,2R_D}. There is no separate reduced-element coefficient alpha here.

The identity beta+beta'=2x gives beta/(2x)-1=-mu/(2x beta), nonzero of absolute size O_(a,c)(a^(-n)). Hence for large n beta/(2x) positive near1 and not1, and
    Lambda = m log epsilon - 2s log a + log(|mu|/4)
           = log(beta²/(4x²))
is nonzero with |Lambda|=O_(a,c)(a^(-n)). Also
    m L = log(beta²/|mu|)=2s log a+O_(a,c)(1),
so m=O_(a,c)(n/L).

Apply the refined coefficient logarithmic form estimate, Theorem 2.1 of Yann Bugeaud, Effective simultaneous rational approximation to pairs of real quadratic numbers, Moscow Journal of Combinatorics and Number Theory 9 (2020), 353–360, primary PDF https://msp.org/cnt/2020/9-4/moscow-v9-n4-s.pdf. The theorem reproduces Waldschmidt's version of the Baker–Feldman bound (indexed full volume lines 213–238; parameters checked). In a fixed degree at most2, for real positive algebraic alpha_j, it gives
    log|sum b_j log alpha_j| >= -C prod_j log A_j log B',
where
    log A_j >= max{h(alpha_j),(e/degree)|log alpha_j|,1/degree},
    B' >= 3degree, B' >= max_{j<t} (|b_t|/log A_j+|b_j|/log A_t).
Here order the logarithms with epsilon LAST. If |mu|/4=1, drop that zero logarithm and use t=2; otherwise use t=3. The earlier alpha_j are the FIXED positive rationals a, |mu|/4 with coefficients -2s and 1. Choose their log A_j fixed positive constants depending only on a,c and parity. For the last alpha_t=epsilon take log A_t=C0 L, which indeed dominates h(epsilon)=L/2, |log epsilon| and a fixed constant because L≫1. Thus the product of log A_j is O_(a,c)(L). The refined B' is O_(a,c)(1+n/L), since both m=O(n/L) and 2s=O(n). No independence among a and the fixed rational coefficient is required by the stated nonzero linear-form theorem.

The lower and upper bounds for Lambda combine to give
    n <<_(a,c) L log(2+n/L).
Equivalently n/L <<_(a,c) log(2+n/L), which forces n/L bounded by an effective constant depending only on a,c. This proves R_D >> n, and the regulator upper bound R_D <<_a sqrt(k) log(2k) then gives n² <<_a,c k(log(2k))². If k<=n² replace log(2k) by O(log n); if k>n² the desired bound is immediate. The square divisor bound follows from residual cofactor >=k, as in the general theorem.

The same argument applies whenever beta²/|mu| happens to be a unit by another reason, but support of c on a is only a sufficient condition. For +3 of base2, |mu| has an odd prime factor coprime to x, and this exact-unit reduction cannot be assumed. No claim of novelty on known Pell and shifted-power bounds, nor of squarefree infinitude.