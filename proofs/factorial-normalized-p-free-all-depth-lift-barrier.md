# All-depth normalized factorial lift and reflection barrier for unpaired actual square owners

31 December 2026. This identifies exact higher-depth lift indices; it is a structural transfer, not a bound on physical first-block contacts.

Fix p≥5 prime, 0≤n<p. For nonnegative integer k define
    G_n(k)=(-1)^k ∏_{1≤a≤kp+n, p∤a} a.
Then G_n(0)=n!, and G_n(k)≡n! mod p. Put D_n=H_n−W_p mod p. For every integer j≥0 and k≥0 we have the congruence
    G_n(k+p^j)/G_n(k) ≡ 1+p^(j+1) D_n mod p^(j+2).       (1)
The case j=0 is the previously proved exact block expansion. To verify it for j≥1, write B_i=∏_{a=1}^{p−1}(ip+a). Each -B_i∈1+pZ_p, and the p-adic logarithm converges:
    log(-B_i)=log(-(p−1)!)
          + Σ_{r≥1} (-1)^(r+1) p^r i^r H_{p−1}^{(r)}/r,
where H_{p−1}^{(r)}=Σ_{a=1}^{p−1}a^(−r) in Z_p. The complete-block contribution to the ratio in (1) is the product of -B_i over i=k,...,k+p^j−1. The constant term contributes p^j log(-(p−1)!)≡−p^(j+1)W_p mod p^(j+2). All nonconstant terms vanish modulo p^(j+2) after summation. For r=1, H_{p−1} is divisible by p, and the sum of p^j consecutive i is divisible by p^j since p is odd. For r=2,3, H_{p−1}^{(r)}≡0 mod p because p−1∤r, and v_p(p^r/r)≥2. For r≥4, r−v_p(r)≥3. For every r≥1 the sum of i^r over p^j consecutive integers is divisible by p^(j−1): reduce to a full residue system modulo p^j, and induct using i=a+b p^(j−1), summing over b=0,...,p−1 (the linear term is divisible by p^j and higher terms vanish mod p^j for j≥2). These bounds establish the asserted vanishing, including convergence for r→∞. Exponentiating the complete-block log gives 1−p^(j+1)W_p mod p^(j+2). The partial-block ratio is
    ∏_{a=1}^n (a+kp+p^(j+1))/(a+kp)
       ≡1+p^(j+1)H_n mod p^(j+2),
proving (1).

If D_n≠0 (nonstationary ordinary contact), (1) implies the exact metric identity for distinct nonnegative k,l,
    v_p(G_n(k)−G_n(l))=1+v_p(k−l).                      (2)
Indeed take j=v_p(k−l), telescope increments p^j and reduce the product modulo p^(j+2); the number of increments is not divisible by p, and D_n is a unit. Interchanging k,l if needed is harmless. Thus G_n extends by continuity from integers to a p-adic isometry up to the factor p, from Z_p onto the residue class n!+pZ_p: at every h≥1 it defines a bijection from k mod p^(h−1) onto the lifts of n! mod p to p^h (periodicity and injection follow from (1),(2), then count). For every fixed integer unit c with ordinary n!≡−c mod p and D_n≠0, there is a unique p-adic lift index κ_n∈Z_p with G_n(κ_n)=−c. Exact valuation identity gives
    v_p(n!+c)=1+v_p(κ_n),
with the convention infinity at zero (ordinary factorial values nonzero for large n). Thus the square owner condition is precisely κ_n≡0 mod p, and higher powers require successively more initial zero p-adic digits. This is an exact parametrization, not a probabilistic model for κ_n.

## All-depth reflection

Let h≥1, s=p−1−n, and take 0≤k<p^(h−1); put k'=p^(h−1)−1−k. The two physical normalized arguments m=kp+n and m'=k'p+s satisfy m+m'=p^h−1. The product of all units in [1,p^h−1] is −1 modulo p^h (odd p, pair inverse units). The factors after m' correspond under a↦p^h−a to the p-units at most m, whose number m−floor(m/p)=n+k(p−1) has parity n. Therefore
    G_n(k)G_s(k') ≡ (−1)^(n+1) mod p^h,
because k+k'=p^(h−1)−1 is even. Taking compatible depth lifts yields the exact p-adic reflection identity
    G_n(k)G_s(−1−k)=(−1)^(n+1).
At the reflected ordinary contact s, the target is (−1)^n/c when the original target is −c; D_s=D_n because H_s=H_n mod p. For a nonstationary contact, its unique normalized root index is consequently κ_s=−1−κ_n. A physical original square owner (κ_n≡0 mod p) therefore gives reflected κ_s≡−1, never zero: it transfers to the last normalized block, not a second actual square owner. For c=±1 this is the same or opposite signed fixed target depending on parity. For more general c the reflected target is a rational p-unit inverse, and the isometry still holds.

These all-depth statements show the precise limitation: normalized block lifting is completely deterministic and bijective for each unpaired ordinary contact, but it gives no distribution of the distinguished residue κ_n mod p as p,n vary. The original first-block incidence is exactly the event that this residue is zero. No uncontrolled assumption on its distribution is made.
