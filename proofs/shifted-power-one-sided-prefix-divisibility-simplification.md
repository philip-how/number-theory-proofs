# Exact one-sided signed owner complexity by elementary prefix divisibility

1 January 2027, 1 January 2027. This simplifies and strengthens the one-sided estimate in the [effective carry-lattice proof](shifted-power-effective-one-sided-owner-signed-complexity.md), removing the polynomial factor in the signed digit count. It is a necessary pointwise restriction, not a general square-owner exclusion.

**Theorem.** Fix integers base B≥2, depth e≥2, nonzero shift c. For positive integers P,T,n with P^e T=B^n+c, let u be the minimum signed B-power weight of P (least number of terms ±B^a, a≥0, repetitions permitted). Then

    log P ≤ C_{B,e,c} e^u log(T+2),
    n ≤ C'_{B,e,c} e^u log(T+2).

These bounds require neither prime P nor coprimality. In particular if T≤exp(n^δ), with fixed 0<δ<1, then u≥((1−δ)log n−O_{B,e,c}(1))/log e. If T≤n^K with fixed K, then u≥(log n−loglog n−O_{B,e,c,K}(1))/log e. More generally u≥(log n−loglog(T+2)−O_{B,e,c}(1))/log e. No growing-height restriction on the original signed exponents is needed.

## Proof

Choose a minimum-weight signed representation and collect it into P=Σ_{i=1}^k d_i B^{a_i}, a_1>...>a_k≥0, d_i nonzero integers, Σ_i |d_i|=u, k≤u. There are no opposite-sign terms of the same exponent (they could be removed). Every |d_i|≤floor((B+1)/2): if |d_i|≥B, replacing B copies by one at the next exponent reduces weight; if floor((B+1)/2)<|d_i|<B, replace the digit by one signed next-exponent term and B−|d_i| copies of the opposite sign at its original exponent. The new weight 1+B−|d_i| is strictly smaller.

The leading exponent satisfies a_1=log_B P+O_B(1). The upper bound P≤C_B B^{a_1} is immediate. For the lower bound when B≥4, the geometric sum of the smaller digits is at most floor((B+1)/2)(B^{a_1}−1)/(B−1), which is a fixed factor <1 of B^{a_1}. This proves P≥c_B B^{a_1}. For B=2, digits are ±1, and opposite adjacent digits are forbidden since ±2^{a}∓2^{a−1}=±2^{a−1} reduces weight. If the next digit at a_1−1 is present it has the same sign as the leading digit, giving magnitude at least 2^{a_1}; if absent, the lower digits have magnitude at most 2^{a_1−1}−1, giving P≥2^{a_1−1}. For B=3, digits have abs≤2. A leading digit of abs2 dominates the smaller digits and gives magnitude at least 3^{a_1}. A leading digit ±1 followed by a digit ∓2 at a_1−1 is impossible, since ±3^{a_1}∓2·3^{a_1−1}=±3^{a_1−1} decreases weight from 3 to 1. In every other case of leading abs1, lower digits of opposite sign have total magnitude at most 3^{a_1−1}+(3^{a_1−1}−1), hence P≥3^{a_1−1}. The case a_1=0 is immediate. These estimates prove the assertion uniformly. The leading sign is positive, since digit abs≤B−1 and the total lower magnitude is at most B^{a_1}−1.

Write A_i=Σ_{j≤i}d_j B^{a_j} for the i-th leading prefix, and put a_{k+1}=0 as a sentinel. Each A_i is positive, since the same leading digit dominates all subsequent terms. Also A_i≪_B B^{a_1}≪_B P, and |P−A_i|≤B^{a_{i+1}+1} by geometric summation (trivially for i=k). The exact integer

    F_i = T A_i^e−B^n

is a multiple of B^min(e a_i,n). If P>|c|+1, this integer is nonzero: otherwise the actual equation gives c=T(P^e−A_i^e), with distinct positive integers P,A_i, whose absolute e-th-power difference is at least P^{e−1}>|c|. (For P small the theorem follows directly from B^n=P^eT−c, changing fixed constants.)

On the other hand,

    |F_i|≤|c|+e T |P−A_i| max(P,A_i)^{e−1}
         ≪_{B,e,c} T P^{e−1} B^{a_{i+1}}.

The leading-exponent bound and the actual equality give ea_i≤ea_1≤e log_B P+O_{B,e}(1)≤n+O_{B,e,c}(1), since T≥1. The lower divisibility bound and the upper estimate therefore give

    e a_i ≤ (e−1)log_B P + log_B T + a_{i+1} + O_{B,e,c}(1).

Define b_i=log_B P−a_i, for all i≤k+1. Then b_1=O_B(1), b_{k+1}=log_B P, and

    b_{i+1} ≤ e b_i + log_B T + O_{B,e,c}(1).

Iterating this recurrence gives log_B P≪_{B,e,c} e^k log(T+2)≤e^u log(T+2), by the finite geometric series. The actual equation implies n= e log_B P+log_B T+O_c(1), proving the second bound as well. These equations directly imply the displayed rates.

## Relation to earlier work

The older repository dyadic-factorial-square-cofactor-digit-bounds.md proves a one-sided cofactor low-bit gap when P is small and a joint two-sided signed bound. The preceding [incidence proof](shifted-power-effective-one-sided-owner-signed-complexity.md) extends that joint bound to arbitrary depth and base with the improved (e+1)^D matrix constant. Its one-sided arbitrary T lemma is now superseded by this simpler prefix proof, which removes all polynomial factors in u. The older qualitative torus theorem for a fixed sparse owner imposes a subexponential owner conclusion even when T is exponential; the new effective theorem does not supersede that qualitative statement at unrestricted T. In particular none of these statements exclude a generic prime-square owner or prove fixed-shift squarefree infinitude.

