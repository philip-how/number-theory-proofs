# Exact literal ramified-conductor order and complementary coefficient pressure

2 January 2027. AI-assisted proof note. Continuation of the actual ring-class systole. The old maximal-order/real cofactor capacity estimates do not compute the large conductor kernel of the literal imaginary quadratic order. At every ramified literal prime q≥5 we compute its exact local order, and transfer the actual owner/cofactor relation before any quotient. Pointwise necessary constraints, not arbitrary squareowner rarity.

## 1. Setup and local kernel

Fix c≥1, n large, F=n!/c=D A², N=F+1, K=Q√(−D), O=Z[A√(−D)]. Let f be its conductor in the maximal order O_K (f=A or 2A), and α=1+A√(−D). Every actual rational p|N exceeds n and splits on the oriented ideal 𝔭 dividing α. All these ideals are prime to f. Use the standard exact sequence for orders

    (O_K/f O_K)^× / ((Z/f)^× · O_K^×)
          → Pic(O) → Cl(O_K) → 1,

with the local residue quotient injected as the kernel. For sufficiently large n, D>3 and the units of O_K are ±1, already rational, so the kernel is exactly the product of the independent local quotients at primes dividing f.

For any nontrivial actual oriented integral ideal 𝔟 (positive powers on the α orientations), write its norm B and maximal-order class order k_0. Its extension satisfies 𝔟_K^(k_0)=(γ), with γ=(x+y√(−D))/2 in O_K and x,y integers. Both nonzero? y is certainly nonzero, because a rational generator of a primitive nontrivial ideal would have both p orientations. x=0 also cannot occur, as then its norm would contain D (the denominator 4 does not remove its odd prime factors for large n). We only need y≠0. Norm identity gives

    x²+D y²=4 B^(k_0),    |y|≤2 B^(k_0/2)/√D.

Since γ is prime-to-f and the maximal ideal class becomes principal at exponent k_0, the class of 𝔟^(k_0) in Pic(O) is represented (up to inversion convention) by γ in the local residue quotient. If k is its ring class order, k_0|k and k/k_0 is exactly the order of this kernel element, namely the lcm of all its local orders.

## 2. Exact local order at ramified literal q≥5

Let q≥5 divide D and put a_q=v_q(A)≥0. The local ring of integers of K_q is Z_q[√(−D)], with ramification index two; normalize v_q(q)=1. If a_q=0 there is no conductor factor. If a_q≥1, the local quotient is

    (O_(K,q)/q^a_q)^× / (Z/q^a_q)^×.

For any local unit u, its class is scalar modulo q^a iff u/ū≡1 modulo q^a O_(K,q): the forward direction is immediate, and for the converse use u−ū=2 times its √(−D) component and the coordinate lattice. More carefully, in the basis 1,w with w=√(−D), u−ū=2b w. Membership in q^a O_(K,q) is equivalent to b∈q^a Z_q, since v_q(w)=1/2 and b has integer valuation; q odd ensures no extra factor from 2. Thus exactly the same condition holds for the quotient u/ū−1.

For γ above, δ=γ/γ̄ is a principal local unit with exact depth

    v_q(δ−1)=v_q(y)+1/2.

Since q≥5, this exceeds 1/(q−1) and the local logarithm is an isometry. For every positive integer m,

    v_q(δ^m−1)=v_q(y)+1/2+v_q(m).

Consequently the exact local quotient order of γ is

    q^max(0,a_q−v_q(y)).                                     (1)

For q=3 the boundary v=1/2 can have torsion/cancellation, so it is deliberately omitted; q=2 also omitted. This is a local unit-order computation, not an assumption about q-adic pseudorandomness. As these q are distinct, all these exact q-power orders divide the global kernel order k/k_0 and their product divides it, irrespective of other local factors.

## 3. Exponential lower factor from literal odd-valuation mass

Define the ramified conductor bank

    A_D^*=∏_(q≥5,q|D) q^v_q(A).

Then from (1),

    k/k_0 ≥ ∏_(q≥5,q|D)q^max(0,a_q−v_q(y))
           ≥ A_D^*/|y|
           ≥ A_D^*√D / (2 B^(k_0/2)).                        (2)

The first product is an exact divisibility constraint, not merely an asymptotic lower bound. The second uses that the q-powers of |y| counted on the selected subset have product at most |y|.

The previously published factorial valuation-residue-mass theorem (proofs/factorial-valuation-residue-mass-primitive-pell.md, based on Ma Yicen's pointwise odd-valuation mass) gives

    Σ_(q:v_q(F) odd) v_q(F) log q=(1/2+o(1))log F.

Fixed normalization c and deletion of 2,3 change this by O_c(n)=o(log F). Since 2v_q(A)=v_q(F)−1 for q|D and log D=O(n), it follows

    log A_D^*=(1/4+o(1))log F,
    log(A_D^*√D)=(1/4+o(1))log F.

Thus whenever B^(k_0)≤F^(1/2−η) for fixed η>0, the ring class order is at least

    k ≥ k_0 F^(η/2+o(1)).

The alternative is already a large maximal-order norm power B^(k_0)≥F^(1/2−η). This is considerably stronger than merely log F/log B when that maximal-order order is small. For singleton p it applies with B=p; for its full actual complement with possibly many factors B=C=N/p^h it applies with that small C and hence in a different parameter corridor.

## 4. Actual same-field owner/complement transfer, q-primary exact quotient

Let p^h∥N, C=N/p^h>1, write (α)=𝔭^h𝔟, Norm𝔟=C. Let r_0 and r be the class order of 𝔭 in Cl(O_K) and Pic(O), respectively. Write g_0=gcd(r_0,h), k_0=r_0/g_0, and k=r/gcd(r,h), the corresponding complementary class orders. Let γ_p generate 𝔭^(r_0) in O_K, and γ_C generate 𝔟^(k_0), both integral, with their doubled √(−D) coefficients y_p,y_C. Actual ideal multiplication gives, in the SAME field,

    γ_p^(h/g_0) γ_C = ± α^(k_0).

The only units are ±1, and norm compatibility holds. After anti-ratio δ=γ/γ̄, the sign disappears. Let a_q=v_q A for a literal q≥5 dividing D, and write

    L_p=log(γ_p/γ̄_p),   L_C=log(γ_C/γ̄_C),
    L_α=log(α/ᾱ).

All three logarithms are actual local principal-unit logs at the ramified place. Each has exact valuation v_q(y_p)+1/2, v_q(y_C)+1/2, and a_q+1/2 respectively. Thus

    (h/g_0)L_p + L_C = k_0 L_α.                               (3)

If q∤h/g_0 and either v_q(y_p) or v_q(y_C) is below a_q, their smaller term cannot occur only once in (3), since the right side has depth≥a_q+1/2. Hence the two valuations are equal whenever either is below a_q. In particular the exact local conductor q-primary exponent (1) is identical for owner and complement for every such q. More generally if v_q(h/g_0)=u, then the truncated local exponents obey

    max(0,a_q−v_q(y_C))
       = max(0,a_q−v_q(y_p)−u).

This follows by comparing (3) below depth a_q, and holds without assuming q∤k_0. It is also consistent with the global group identity k=r/gcd(r,h), k_0=r_0/gcd(r_0,h), but the local equation identifies actual coefficients prime by prime and does not assume that no other local factor contributes q-primary order.

From (2) for the complement, k/k_0≥A_D^*√D/(2 C^(k_0/2)). As r/r_0=(k/k_0) gcd(r,h)/g_0≥k/k_0, this forces the SAME large literal conductor factor onto the actual singleton p order. In particular if C^(k_0)≤F^(1/2−η), then r/r_0≥F^(η/2+o(1)). The other branch requires the explicit complementary maximal-order norm power itself to be large. No bound forcing one branch to be impossible has been shown.

## Scope

The ramified conductor prime powers are genuinely literal factors already dividing n!, and the exact coefficient and depth laws are pointwise. This is not a capacity tower in an auxiliary field; it is the actual Picard group of the order Z[√(−n!/c)] and the same-field owner/cofactor relation. Nevertheless the order class group has enough possible capacity and neither branch is contradicted for an arbitrary actual isolated squareowner. No Erdős #1102 closure.
