# Exact rank-side anticyclotomic order bounds at actual native dyadic square owners

December 30, 2026. An elementary rank-side refinement of [rational Wieferich depth transfer](fermat-native-rank-side-wieferich-depth-transfer.md), complementary to the [mixed anti-rank signature](fermat-mixed-anti-rank-signature.md) and the own-owner local order results. Here the modulus is a power of the *prime rank r*, not a power of the selected owner p. The result uses the full anticyclotomic local quotient, not just its wild first digit. A repeated actual factor of sufficiently small height forces a nontrivial *weighted ordinary-companion aggregate* already in that quotient. It applies uniformly to higher prime-power rank layers, and does not assert that a companion is repeated or that a fixed shift is squarefree infinitely often.

## 1. Native layers with an exact deep rank-side congruence

Fix a positive seed exponent H, and prime r>3 with r∤H(2^H+1). Put w=v_r(2^{r−1}−1)≥1. If H is even use E=Q(i), and if H is odd use E=Q(s) with s²=−2. Assume r splits in E, that is, r≡1 mod4 in the even case or r≡1,3 mod8 in the odd case. We allow arbitrary integers j≥1. Define
```
 M_j = (2^(H r^j)+1)/(2^(H r^(j−1))+1),
 L_j = w+j−1.
```
All rational primes p dividing M_j are odd and have exact r-part r^j in their multiplicative order for 2. For a dyadic H the order is exactly 2H r^j. In fact LTE gives no inherited factor from the preceding row: if p divides the denominator, it could have increased its valuation only when p=r, but r∤2^(H r^a)+1 by Fermat for all a≥0. The order divides 2H r^j but cannot divide 2H r^(j−1), since the odd r-th power of the earlier H r^(j−1) term would equal −1, forcing that term to be −1. Thus its r-part is r^j, and for dyadic H the +1 condition forces the full 2-part 2H.

There are oriented principal elements λ_j with norm 2^(H r^j)+1. For H even take
```
 λ_j = 2^(H r^j/2)+i,
```
and for odd H take ε=(-1)^((r−1)/2), 
```
 λ_j = 1−ε^j 2^((H r^j−1)/2)s.
```
In both cases λ_{j−1} divides λ_j in O_E. For even H this follows from r≡1 mod4: modulo λ_{j−1}, the previous power of 2 is −i, whose rth power is again −i. In the odd case write A_j=2^((H r^j−1)/2). Then (ε^(j−1)A_(j−1)s)^r=ε^j A_j s, since r is odd and s^r=ε 2^((r−1)/2)s. Thus λ_j=1−(ε^(j−1) A_(j−1)s)^r. Put α_j=λ_j/λ_(j−1)∈O_E; its norm is M_j. All q∣M_j are uniquely oriented by α_j: the conjugate λ_j and λ_j have difference a power-of-two times an imaginary root (or sum 2 in the odd case), hence share no odd prime factor. E has class number one. Choosing each generator π_q of norm q according to that orientation, we have the genuine factorization α_j=unit·∏_{q∣M_j} π_q^{e_q}, e_q=v_q(M_j).

Crucially,
```
                  α_j ≡ 1 mod r^{L_j} O_E.             (1)
```
For H even, the difference of the positive power terms in λ_j and λ_(j−1) is divisible by r^{w+j−1} by LTE applied to 2^{r−1}, because their exponent difference is H(r−1)r^{j−1}/2 (an integral exponent and r∤H). For odd H the ratio A_j/A_(j−1) equals (2^((r−1)/2))^{H r^{j−1}}, congruent to (2/r) mod r. Since r splits in Q(s), we have ε(2/r)=(-2/r)=1. The signed ratio ε·2^((r−1)/2) is therefore 1 modulo r, and its square is 2^{r−1}, so its exact r-depth minus 1 is w. Raising this signed ratio to H r^{j−1} (odd, and r∤H) preserves ε and gives valuation w+j−1 by LTE. Hence the signed coefficient difference in λ_j and λ_(j−1) is divisible by r^{L_j}. In both cases the previous λ_(j−1) is a unit at every prime over r because its norm is prime to r. This proves (1) in both split components, not merely at one place of E.

The dyadic H case is the single native order 2H r^j. For arbitrary fixed H only the exact r-part is required in what follows.

## 2. The anticyclotomic quotient and a height bound without norm splitting

Choose one of the r-adic embeddings of E, identifying its local field with Q_r. Set
```
 U_L = (Z/r^L Z)^×,            W_E = image in U_L of {u/bar u : u∈O_E^×}.
 A_L = U_L/W_E.
```
Here W_E=μ_4²={±1} in the Gaussian case and W_E={1} in Q(s). This is a natural anticyclotomic quotient of the full E ray class group of modulus r^L O_E: the map from its local unit pair (x,y) is x/y modulo W_E. The image of a global unit under this ratio is precisely in W_E, so the quotient is well-defined; E has class number one. This definition does not require x y=1, nor that the rational norm of a companion split the r^L cyclotomic field.

For any oriented algebraic prime generator π_q with q≠r, write a_q(L) for the class of π_q/barπ_q in A_L. The class is independent of the generator, by definition of W_E. Equation (1) implies the exact weighted relation
```
                ∏_{q∣M_j} a_q(L_j)^{e_q}=1.             (2)
```
The global unit in α_j disappears in the ratio quotient.

Decompose the actual multiplicities e_q=2d_q+ε_q with ε_q∈{0,1}. Set
```
 β = ∏_{q∣M_j} π_q^{d_q},
 B = N_E β = ∏_{q∣M_j} q^{d_q},
 Z = ∏_{q∣M_j} a_q(L_j)^{ε_q} ∈ A_(L_j).
```
Thus B is the positive square root of the maximal square divisor of M_j, and Z uses precisely its actual odd-multiplicity support. If M_j is nonsquarefree then B>1. Let k be the order of Z, a positive integer. From (2), the class of β/barβ raised to 2k is trivial, so at the chosen split r-adic embedding
```
                    (β^k/barβ^k)^2 ∈ W_E mod r^(L_j).
```
Because r odd, roots of x²=1 or x²=−1 in this local unit ring are exactly the reductions of ±1 or ±i in the Gaussian case, respectively (the latter roots exist since r splits in E); in Q(s) only ±1 occur. Write β^k=a+b i or a+b s, a,b∈Z. In the first case its ratio to its conjugate is therefore one of ±1,±i modulo r^(L_j). If the sign is +1 or −1 this implies respectively r^(L_j) divides b or a. If it is +i or −i, subtracting ±i times the conjugate shows respectively r^(L_j) divides a−b or a+b, since 1±i is an r-unit. In Q(s) the ratio ±1 similarly implies an integer coordinate is divisible by r^(L_j), since 2 and s are units. Each indicated integer is NONZERO: an exact zero would say β^k is a global root of unity times its conjugate as an algebraic number. This is impossible because β has nonempty ideal support consisting only of the chosen oriented native primes, disjoint from their conjugates. No primeness assumption on β is needed.

Taking ordinary absolute values and norms gives
```
 B^k ≥ r^(2L_j)/2          if E=Q(i),
 B^k ≥ r^(2L_j)            if E=Q(s).                       (3)
```
Indeed max(|a±b|²)≤2(a²+b²) and coordinate bounds are smaller; for Q(s) the norm is a²+2b². Equivalently, with C_E=2 or 1 respectively, every actual nonsquarefree layer satisfies
```
           ord(Z) ≥ (2L_j log r − log C_E)/log B.           (4)
```
This is an order lower bound for the actual aggregate, without assuming individual companion norms split any cyclotomic extension or requiring independent artin classes. In particular the subgroup generated by those actual odd-depth symbols has order at least the right side, and at least one such actual factor has each prime-power component of the needed aggregate order (A_L is cyclic). We do not infer that a single factor supplies every component if they involve different primes.

## 3. Singleton square owner and consequences

Suppose M_j=p²Q is an actual isolated depth-two owner with Q squarefree coprime to p. Then B=p, and Z is the weighted aggregate (all weights one) of the ACTUAL exact-once companions. Formula (3) shows in particular
```
 p < r^(2L_j)/C_E
       ⇒ aggregate companion anti-ray class is nontrivial.   (5)
```
Thus some actual ordinary companion has nontrivial anticyclotomic ray image at the split **rank** r, not necessarily at the selected owner p. This is strictly stronger under the relevant anti-triviality hypothesis than using only the rational norm relation to force p≡1 mod r^(L_j): (5) needs no rational norm splitting of the companions at all, and rules out a trivial anti aggregate below the *square* of that rank-side modulus.

For prime multipliers j=1 at a Wieferich rank r (w≥2), every actual singleton p² with p<r^4/C_E forces such an exact-once companion. More quantitatively if p≤r^B for any fixed B>0, its aggregate companion order is at least (2w−log C_E/log r)/B. The same statement at higher native layers j uses L_j=w+j−1, so has growing strength for repeated owners of bounded height relative to r^j.

For a general actual even-depth singleton p^{2d} (all companions exact-once), replace B by p^d in (3)–(4). For multiple repeated owners with odd exponents, the square-root part B and odd-multiplicity part Z still obey (3); an odd-depth factor in Z might itself be repeated, so no exact-once conclusion in that case. These are actual arithmetic exclusions of small anti-aggregate orders, not unconditional exclusion of isolated square owners. The ordinary companions may have arbitrarily large anticyclotomic orders, an alternative not eliminated here. Neither a prime-height cutoff for arbitrary owners nor squarefree infinitude follows.


## 4. Separate wild-order lower bound conditional on the tame order

The height bound also separates tame and wild parts of the same actual aggregate. Let k_0 be the order of Z reduced to A_1, so k_0∣(r−1)/|W_E|. Put x=β/barβ in Q_r^	imes, a unit there. There is a unique global root μ∈W_E matching x^(2k_0) modulo r, since the roots in W_E have distinct residue reductions and k_0 annihilates the tame class. Define
```
 v = v_r(x^(2k_0)/μ−1) ≥1.
```
It is finite because β/barβ is not a root of unity, by its disjoint nonempty ideal supports. At modulus r^v we have (β^{k_0}/barβ^{k_0})²≡μ. The same coordinate proof as in §2, now at depth v, yields
```
 B^k_0 ≥ r^(2v)/C_E,
 v ≤ floor[(k_0 log B+log C_E)/(2 log r)].                  (6)
```
The wild order of Z modulo r^L (L=L_j) is exactly r^{max(0,L−v)}, by principal-unit LTE applied to x^(2k_0)/μ and the fact that k_0 is prime to r. The sign inversion in (2) does not affect the order. Consequently
```
 ord_r-primary(Z) ≥ r^[max(0,L−floor((k_0 log B+log C_E)/(2log r)))].  (7)
```
This can grow even when the elementary combined-order estimate (4) is modest. For a singleton p², if p^{k_0}<r^(2L)/C_E, the actual ordinary aggregate has nontrivial wild part; at least one genuine ordinary companion has an anti principal-unit component of the required order, as the ambient quotient is cyclic. If p^{k_0}<r^4/C_E and L≥2 then v=1, giving the full maximal wild order r^(L−1) and a nonzero first anti Fermat digit. In this particular range, both the repeated owner's own mixed prime-order signature and at least one actual ordinary companion's mixed signature from the cited anti-rank theorem are nonzero: c_E is a unit, e_p=−c_E[Q_r(π_p)−Q_r(barπ_p)] specializes that theorem to the natural class-one E, k_0 is prime to r, and (1) makes the weighted mixed signature sum zero modulo r. Since the owner weight is 2 and r odd, ordinary cancellation is necessary. The signature conclusion is only asserted when the displayed height-and-tame inequality holds; there is no general nonvanishing theorem at an arbitrary square owner.

For example, if the repeated owner's tame anti class square is trivial (equivalently the ordinary aggregate tame class is trivial by (2)), then k_0=1. A singleton p² with p<r^4/C_E at a split Wieferich rank therefore has a nonzero first anti signature in both owner and ordinary companion. The corresponding largest-height statement at high prime-power ranks is (7), not a fixed-height assertion. These restrictions are independent of the companions' rational norm residues and apply even when all ordinary norms split in the full cyclotomic direction.
