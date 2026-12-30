# Actual dyadic square-product separation by exact 2-adic Taylor valuation

AI-assisted proof note, 30 December 2026. This note gives exact coefficient and tail valuations, a uniform mask-size bound, and the comparison to previous normalized squareclass work. It addresses genuine square relations, not the absence of square factors in individual rows.

## 1. Statement

Fix an odd nonzero integer c. Let r≥1 and distinct integers 0=h_1<h_2<···<h_r≤H (for r=1, H may be zero). Let n≥3 with 2^n>|c| and write

\[
 P=\prod_{i=1}^r (2^{n+h_i}+c),\qquad m=\lceil r/2\rceil.
\]

There is a constant K_c>0, independent of n,r,H and the offsets, such that P is not a square provided

\[
 mH+K_c r+2<n, \tag{1}
\]

and either r is even or c is a positive integer square. For odd r and c≠1 mod8, no size hypothesis is needed: P≡c^r≡c mod8 is not a square. Thus (1) excludes all nonempty square masks for every fixed odd c≡3,5,7 mod8, and also for odd positive square c. For arbitrary odd c, it excludes all even-weight square masks, irrespective of the parity of the sum of exponents n+h_i.

The constant K_c may be taken sufficiently large of size O(1+log_2(2|c|)); no optimization of its additive value is necessary. For each fixed r the bound is uniform for the indicated linear-size span H<n/m−O_c(r/m), not just bounded offsets. At block scale this yields full rank on every consecutive block [N,N+H] with H≤(√2−ε)√N for fixed ε>0 and large N in the two full-independence classes of c just stated. For every other odd c the rank is at least H (i.e. at most one relation among the H+1 labels). The even-shift reduction is given in §4.

## 2. Unique exact 2-adic valuation of every coefficient

Assume r even or c a positive square, so the signed integer constant C_0=c^{r/2} is well defined (when c<0 and r even use that signed integer; when c is a positive square write C_0=(√c)^r). It is odd and C_0²=c^r. Work in Q_2 with the power series

\[
 F(T)=\prod_{i=1}^r\left(1+\frac{2^{h_i}}c T\right)^{1/2}
      =\sum_{j\ge0} s_j T^j,
\]

where each factor is its binomial expansion at 0 with constant 1. Then F(2^n) converges in Q_2 because n≥3, and C_0² F(2^n)²=P.

For j≥0, write s_2(j) for the number of ones in the binary expansion (s_2(0)=0). For j>0 the exact binomial coefficient valuation is

\[
 v_2\binom{1/2}{j}=-j-v_2(j!)=-2j+s_2(j).
\]

All numerator factors of the falling factorial are odd. Also \(\binom{1/2}{j}=(-1)^{j-1}\operatorname{Cat}_{j-1}/2^{2j-1}\) for j≥1, where the Catalan numerator is integral; hence the only denominators are powers of 2 and divide 2^(2j). For j=0 both valuation and denominator assertions are immediate.

Expand s_j over allocations k_1+···+k_r=j, k_i≥0. The valuation of a corresponding term is exactly

\[
 -2j+\sum_i s_2(k_i)+\sum_i h_i k_i
\]

because c is odd. Binary carries give ∑s_2(k_i)≥s_2(j). There is precisely one allocation with all degree concentrated at the unique h_1=0; it achieves valuation −2j+s_2(j). Every other allocation has some positive k_i at h_i≥1 and hence strictly larger valuation. The unique minimum cannot cancel. We therefore have the exact identity, for every j≥0,

\[
                v_2(s_j)=-2j+s_2(j). \tag{2}
\]

Also s_j has denominator dividing 2^(2j)|c|^j, since each term has that denominator bound.

It follows that for n−2>s_2(m+1)−1, the tail after degree m in F(2^n) is nonzero and has exact valuation

\[
 v_2\left(F(2^n)-\sum_{j=0}^m s_j2^{jn}\right)
                =(m+1)(n-2)+s_2(m+1). \tag{3}
\]

Indeed the value of the jth omitted term is j(n−2)+s_2(j); for j≥m+2 this exceeds the first omitted valuation by at least n−2+1−s_2(m+1)>0. The convergent tail has a unique lowest term, hence (3). Under (1) the condition n−2>s_2(m+1)−1 holds automatically on increasing K_c if necessary: n≫r whereas s_2(m+1)≤m+1≤r+1, including the finite small cases.

## 3. The divisibility-size contradiction

Suppose P=z² for a positive integer z. Since nonzero squares in Q_2 have exactly two opposite roots, z=ε C_0 F(2^n) in Q_2 for some ε∈{−1,+1}. Let

\[
 T=\epsilon C_0\sum_{j=0}^m s_j2^{jn},\qquad M=2^{2m}|c|^m.
\]

Both Mz and MT are rational integers by the denominator bound; their difference is nonzero by (3), since C_0 is odd. Its exact dyadic valuation is

\[
 v_2(M(z-T))=2m+(m+1)(n-2)+s_2(m+1)
               =(m+1)n-2+s_2(m+1)\ge (m+1)n-1. \tag{4}
\]

On the other hand the real integer z obeys |z|≤(1+|c|)^{r/2} 2^{r(n+H)/2}. Each coefficient s_j has ordinary absolute value at most

\[
 \binom{j+r-1}{r-1}2^{jH}
\]

by the allocation formula and \(|\binom{1/2}{k}|\le1\), |c|≥1. Every omitted factor in the bound is positive; there is no archimedean cancellation assumption. For 0≤j≤m and m≤r, the binomial coefficient is at most 2^(j+r)≤2^(2r), while m+1≤2^r. Thus

\[
 |T|\le |c|^{r/2}2^{3r}2^{m(n+H)}.
\]

Because r/2≤m and M=2^(2m)|c|^m≤2^(2r)|c|^r, these bounds imply, for K_c sufficiently large (e.g. any appropriate absolute multiple of 1+log_2(2|c|)),

\[
 0<|M(z-T)|\le 2^{m(n+H)+K_c r}.
\]

But (1) makes its magnitude strictly less than 2^((m+1)n−1), in contradiction to (4) for a nonzero integer. This proves the claimed even-r or square-c mask exclusion. Taking m=ceil(r/2) rather than floor is important when r is odd and c is square: the real truncation may have degree larger than the real root, but the dyadic valuation of the tail increases accordingly, retaining the same H threshold.

## 4. Full block rank, even shifts and prior overlap

For a block of H+1 consecutive rows [N,N+H], any selected mask has r≤H+1 and its earliest exponent n≥N; use its actual relative offsets (span no greater than H). Then mH≤(H+2)H/2, and K_c r+2≤K_c(H+1)+2. Consequently (1) holds for all such masks when H≤(√2−ε)√N and N is sufficiently large depending on c,ε. If c≡3,5,7 mod8 is odd, every odd mask is already nonsquare by the residue argument, so there are no nonzero relations in the actual parity-kernel squareclasses. If c is a positive odd square, every mask is covered by the 2-adic proof directly. For any remaining odd c, no nonzero even-weight relation exists, so the weight-parity functional on the F_2-linear relation space is injective. The relation space has dimension at most one and the rank is at least the number of rows minus one.

If c is any fixed nonzero even integer, factor out 2^v, v=v_2(c), from each row for n>v, and replace c by the odd shift c_odd and n by n−v. Any even-r product loses a square factor 2^(vr), so the even-weight exclusion and rank-at-least-(K−1) statement transfer unchanged on sufficiently late blocks. If v is odd, every odd-weight product has odd 2-adic valuation (each shifted row has exactly v), so full independence holds without further restriction on c_odd. If v is even, odd-weight squarehood is unaffected by this removed square factor, and full independence transfers in the cases stated for c_odd. No claim is made here that the leftover possible odd relation for a nonsquare odd c≡1 mod8 must occur.

### Honest comparison to existing notes

The earlier [normalized independence proof](exponential-shift-squareclass-independence.md) proves independent *normalized* squareclasses 1+c2^−n at the √(2N) window scale and even-weight comparable linear mask apertures. If a candidate square product has even sum of exponents, normalization does not change its squarehood, so that earlier result already covers such relations. For the particular fixed c=3 (and c=−3), mod3 selects even exponent sum and mod8 disallows odd weight. Thus the earlier single-sign √2 block theorem already gives essentially the same independence/window range there; the present proof is not a stronger resolution on +3 alone. The [general base theorem](exponential-local-power-class-independence.md) gives rank at least K−1 using injectivity of weighted exponent sum. The distinct result here is the actual 2-adic argument, which requires no parity of the weighted exponent sum and yields full actual independence for every odd c≡3,5,7 and every positive odd square c (plus listed even shifts), including shifts not divisible by 3. It also uses an exact nonzero tail for arbitrary selected offsets and gives a uniform explicit mH+O_c(r) aperture without a separate archimedean coefficient asymptotic or polynomial-root identity argument.

As always, independent parity-kernel classes can occur when every row has a private repeated ordinary prime and varying simple factors. Neither this theorem nor its full-rank case implies a single row is squarefree.

An exact BigInt sanity check tested 79,833 nonempty products in 11-row blocks starting at exponents 200, 201 and 350 for shifts 1, 3, 5, 7, 9, 17, −1, −3, −7, −9, 2, 4 and 6. No square product occurred. This finite check is not a substitute for the proof; it includes shifts in the leftover class where the proof only guarantees rank at least K−1.

## 5. Actual prime-power-base ℓ-class extension, no weighted-exponent selector

Fix a prime ℓ and base B=ℓ^b with b≥1, and a nonzero integer c prime to ℓ. Take distinct selected exponent rows n+h_i, 0=h_1<···<h_r≤H, with mask weights 1≤e_i≤ℓ−1. Put k=∑e_i and m=ceil(k/ℓ). There is a constant K_{B,c,ℓ}, independent of the rows and mask, such that

\[
 mH+K_{B,c,\ell}r<n \tag{5}
\]

excludes an ℓth-power relation among the actual values if k≡0 modulo ℓ or c is a rational ℓth power. If c is not an ℓth power in Q_ℓ, every candidate relation automatically has k≡0 once n is sufficiently large: each local factor 1+B^(n+h_i)/c is an ℓth power by Hensel lifting (v_ℓ of its perturbation exceeds 2v_ℓ(ℓ)), and the nonidentity class of c in Q_ℓ^×/Q_ℓ^{×ℓ} has exact order ℓ. No condition on ∑e_i(n+h_i) modulo ℓ is imposed.

Proof. Suppose P=∏(B^(n+h_i)+c)^{e_i}=z^ℓ. Take n large enough that the factors are positive. In the two constant-root cases, C_0=c^(k/ℓ) means an actual signed integer ℓth root of c^k (if c=d^ℓ with d rational then d is integral). It is an ℓ-adic unit. Set y=B^n and

\[
 F(T)=\prod_i(1+B^{h_i}T/c)^{e_i/\ell}=\sum_{j\ge0}s_jT^j.
\]

For j≥1 the numerator of the falling factorial in binom(e_i/ℓ,j) consists entirely of ℓ-units when written over ℓ^j, so its exact valuation is −j−v_ℓ(j!). At any prime q≠ℓ its valuation is nonnegative, because e_i/ℓ∈Z_q and binomial polynomials take Z_q values (continuity from ordinary nonnegative integer arguments). Hence its denominator divides ℓ^(j+v_ℓ(j!)). These facts hold also j=0. In the allocation formula for s_j, multinomial integrality gives ∑v_ℓ(j_i!)≤v_ℓ(j!), and assigning any positive j_i to h_i>0 adds at least one to the valuation. Therefore the unique lowest-valuation term is the one assigning all degree j to offset0, and

\[
 v_\ell(s_j)=-j-v_\ell(j!),\qquad\text{denominator}(s_j)\mid \ell^{j+v_\ell(j!)}|c|^j .
\]

The series converges at y. The first omitted term j=m+1 uniquely minimizes the valuation of the tail once n≫_ℓ r. Explicitly, the evaluated valuation is j(bn−1)−v_ℓ(j!), and for j>m+1 the extra factorial valuation is at most (j−m−1+s_ℓ(m+1)−1)/(ℓ−1), where s_ℓ is the digit sum, by Legendre's formula. Condition (5) with larger fixed K ensures bn−1−1/(ℓ−1)>(s_ℓ(m+1)−1)/(ℓ−1), since m=O_ℓ(r). Thus the tail is nonzero, exact valuation (m+1)(bn−1)−v_ℓ((m+1)!). All roots constructed here lie in Q_ℓ; for odd ℓ this field contains no nontrivial ℓth root of unity, so z=C_0F(y); for ℓ=2 choose the appropriate sign ε. Write ε=1 for odd ℓ. Put

\[
 T=\epsilon C_0\sum_{j=0}^m s_j y^j,\qquad M=\ell^{m+v_\ell(m!)}|c|^m.
\]

The denominator bound clears the truncated terms. Hence M(z−T) is a nonzero ordinary integer, with exact valuation

\[
 v_\ell(M(z-T))=bn(m+1)-1-v_\ell(m+1). \tag{6}
\]

At the real place |binom(e_i/ℓ,j)|≤1 as e_i/ℓ∈(0,1), so the allocation formula bounds |s_j|≤binom(j+r−1,r−1) B^{jH}. As m≤r and k≤(ℓ−1)r, the real bounds on z and T give

\[
 |M(z-T)|\le B^{m(n+H)+O_{B,c,\ell}(r)}.
\]

The lower bound from (6) is ℓ^{bn(m+1)−1−v_ℓ(m+1)}=B^{n(m+1)−O_{b,ℓ}(log(2r))}. Increasing the constant in (5) yields a contradiction. This proves the mask theorem.

Consequently in any consecutive block [N,N+H] of exponent rows with H≤(sqrt(ℓ/(ℓ−1))−ε)√N, (5) holds for every mask (m≤(ℓ−1)(H+1)/ℓ+1). The actual classes in Q^×/Q^{×ℓ} have full rank if c is a rational ℓth power or c is not a local ℓth power in Q_ℓ. Otherwise the weighted-mask sum k modulo ℓ is injective on the relation space (the k≡0 case excluded), so rank is at least the number of rows minus one. Unlike the previous [prime-ℓ theorem](exponential-local-power-class-independence.md), no weighted-exponent-sum selector is needed here because the base is a pure power of ℓ and the approximation is at the ℓ-adic place.

For c divisible by ℓ strip ℓ^v, v=v_ℓ(c), from the rows: ℓ^(bn−v)+c_0 with c_0 prime to ℓ. For n large, the reduced exponents start at bn−v, offsets b h_i, and the same proof with base ℓ and span bH gives the original asymptotic block bound. If v is not divisible by ℓ, any actual relation requires vk≡0 modulo ℓ from its ℓ-adic valuation, forcing k≡0; the removed factor ℓ^(vk) is then an ℓth power, providing full rank. If ℓ|v the removed factor is always an ℓth power, and the previous local/rational constant-root cases for c_0 apply, with rank at least K−1 in the remaining case. This extension, like the square case, excludes bounded-weight power relations, not individual repeated prime factors.

### Odd ℓ and additional base primes with unique local ℓth roots

The same proof applies for odd ℓ to any fixed base B divisible by ℓ such that ℓ∤p−1 for every other rational prime p|B, and fixed c coprime to B. Write b=v_ℓ(B)≥1. All previous coefficient valuation calculations at ℓ hold with this b; in particular the exact first-tail valuation (6) at ℓ remains unchanged. At every p|B with p≠ℓ, the rational binomial coefficients and c^{-1} are p-integral, so the convergent tail starting at degree m+1 has valuation at least (m+1)n v_p(B). Multiplying by M=ℓ^{m+v_ℓ(m!)}|c|^m does not lower this (indeed M is a p-unit). Since Q_p contains no nontrivial ℓth root of unity when p≠ℓ and ℓ∤p−1, z is the same root C_0 F(B^n) in Q_p, with no choice of an incompatible local root-of-unity multiplier. The nontrivial-root obstruction is also absent in Q_ℓ for odd ℓ. Consequently the very same nonzero rational integer M(z−T) has all these divisibilities simultaneously, and (6) gives

\[
 |M(z-T)|\ge B^{(m+1)n}/\ell^{1+v_\ell(m+1)}.
\]

The archimedean coefficient bound is unchanged with this fixed B, so the same (5), full block-rank cases and rank-at-least-K−1 conclusion hold for c prime to B. For the local-selector case it suffices that c is not an ℓth power in Q_ℓ, by the same Hensel argument there. No assertion is made for additional base primes permitting local nontrivial ℓth roots of unity, nor for removing nontrivial common factors of this more general base and shift. The preceding pure-prime-power-base theorem handles its indicated divisible shifts separately.
