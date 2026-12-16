# Exact cross-rank and cross-anchor reciprocity of Aurifeuilian limbs

*Research note related to [Erdős #1102](https://www.erdosproblems.com/1102), December 2026. AI-assisted derivation; no priority claim.*

Let q be an odd prime, m=q^(j−1), α=1+i, ε=±1, z=εα^m, T=z+bar z=±2^((m+1)/2), X=z bar z=2^m. Write S_q(z)=1+z+…+z^(q−1). The raw limb at level j is L_{ε,j}=Norm S_q(z). For q≠5 this is a genuine primitive limb of exact rank 4q^j (apart from possible unit at early level); when q=5 one limb needs division by 5, so the congruences below describe raw limbs and dividing by 5 modifies their symbols at p≠5. The factorizations live in Z[i]. The product of the two raw norms is `(2^(2mq)+1)/(2^(2m)+1)`, and each raw norm divides its corresponding full limb `Norm(α^(mq)−ε)`. The two full limbs are odd and their difference is a power of 2 up to sign, so they are coprime. If a divisor prime `p≠q` occurs in the quotient, `2^(2m)` has order `2q` modulo `p`: the quotient is the polynomial `1−U+⋯+U^(q−1)` at `U=2^(2m)`, whose value at `U=−1` is `q` and whose product with `U+1` is `U^q+1`. This gives `ord_p(2)=4q^j`. At `p=q`, Fermat's congruence gives `2^(2m)≡4 (mod q)`; the quotient vanishes only for `q=5`, and the extra valuation is exactly one by LTE.

## Whole earlier C4 rows, including every previous W p-power
For i<j put M_ε(i)=Norm(α^(q^i)−ε), the earlier Gaussian-labeled limbs. Then exactly
- if q≡1 mod4, L_{ε,j}≡q mod M_ε(i) and 1 mod M_(−ε)(i);
- if q≡3 mod4, L_{ε,j}≡q X mod M_ε(i) and −X mod M_(−ε)(i).

Proof prime power by prime power: any p^a in the earlier row has p≡1 mod4, so the p^a Gaussian algebra splits (the square roots of −1 lift by Hensel). At m, the two evaluations of α^m have product X and respective squares +1 and −1, because (α^m)^2=(2i)^m and X²=−1 mod p^a. The first evaluation is s=ε precisely when p^a divides M_ε(i): all earlier p-power valuation is in one Gaussian factor, and q^(j−1−i) odd preserves its sign. The other evaluation is sX. Thus the values of εα^m in the two components are (1,X) if earlier sign matches and (−1,−X) otherwise. Evaluate S_q: at +1 it is q, at −1 it is 1, and at either fourth root of exact order 4 it is 1 when q≡1 mod4 and its argument when q≡3 mod4. CRT over prime powers gives the displayed congruences. These are valid modulo the exact previous powers, not merely p.

In particular, for p of exact prior rank 4q^i with i≥1 and q≠5, quadratic reciprocity gives (q/p)=(p/q)=1. Therefore (L_{ε,j}/p)=1 if q≡1 mod4 and (2/p) if q≡3 mod4: X is a primitive fourth root, so its character is (−1)^((p−1)/4)=(2/p), and −1 is a square. Thus a lower primitive p≡5 mod8 forces every later limb at q≡3 mod4 to carry at least one odd-valuation factor that is nonresidue modulo p; even W factors cannot supply that character.

## Two adjacent rank families in the same dyadic block
Modulo X+1=2^m+1, one has z^4=−1 and bar z=−z^(−1)=z³. The ratio formula S_q(z)S_q(bar z) gives L≡+1 if q≡1,3 mod8 and L≡−1 if q≡5,7 mod8: numerator exponents mod8 are {1,3} or {5,7}, and replacing both by inverse exponents contributes z^(−4)=−1. The denominator Norm(1−z)=−T is a power of 2 up to sign, so is a unit. This law applies simultaneously to all prime powers of 2^m+1 (ranks 2q^i and anchor prime 3).

Modulo X−1=2^m−1 one has z^4=−1, bar z=z^(−1) and T²=2. Hence L≡1 for q≡1,7 mod8; for q≡3,5 mod8 the ratio equals (2+T)/(2−T)=3+2T=(1+T)². The denominator is a unit since (2−T)(2+T)=2. Thus the limb is a square simultaneously modulo all odd-order ranks q^i in the earlier minus row, even at their W prime powers. The calculation takes place in the Gaussian algebra over the composite row modulus, and so does not require its rational primes to split.

Additional trivial high anchors: modulo 2^(2^s m)+1 with s≥2, z has order 2^(s+2), as z²=±iX with X of order 2^(s+1). A prime power version has the same exact order. If q≡1 mod 2^(s+2), L≡1 there. If q≡−1 mod 2^(s+2), L≡X^(−1) there (S_q(z)=−z^(−1) on each component), which is quadratic residue at every supporting prime p because such p≡1 mod8 and 2 is QR. Norm(1−z) is a unit for s≥2: if z=1 in a Gaussian residue component then z²=1, incompatible with the exact order. This observation is only for these two q residues.

## Consequence, minimal-cover count, and limitation
Assume a later bad C4 rank has no super-W, exactly one odd-valuation companion on a limb in question (in particular this holds in the minimal 3-prime bad rank). Then that prime r is the sole source of every quadratic signature of L across lower prime ranks, since all even valuations disappear and ordinary valuation is 1. Pick one prior primitive prime from each of the three ranks q^i,2q^i,4q^i, 1≤i<j, as available by Zsigmondy (the small 2·3 exception can be omitted; q≥7 avoids it). Distinct primes give t=3(j−1) independent character specifications for r=1+4q^j h modulo their product M, with M≤2^(4m)−1 and gcd(M,4q^j)=1. For all integer h≤H, expand the upper majorant ∏(1+s_a χ_a(1+4q^j h))/2. The nontrivial products are primitive quadratic characters modulo subproducts of M. Affine translation of h is legal because the slope is invertible; Pólya–Vinogradov bounds each incomplete sum by O(sqrt(subproduct) log M). Consequently compatible h count is at most H/2^t+O(2^(−t)∏(1+sqrt(p_a)) log M). This is a structural cross-rank sparsity result, not the earlier small-residual sieve or any contradiction. A companion can satisfy all these residue conditions, and with multiple odd-valuation factors it is only their combined signature that is forced. No fixed-q rank cover is excluded.

Exact modular audit: 196 same-rank and cross-anchor identities for q∈{3,5,7,11,13,17,19}, j=2,3, both limb signs, and all earlier i including i=0. Verified actual BigInt limb quotients and all congruences exactly. For q=5 the raw limb qualifier is essential.

## Exact transfer of the next square digit between adjacent layers

Let \(e\ge1\), \(a=2^e\), and \(p\) be an odd prime dividing \(a^2+1\). Write \(q_p(x)=(x^{p-1}-1)/p\bmod p\) for a unit \(x\). From \(a^2=-1+pC\) one obtains \(C\equiv2e\,q_p(2)\bmod p\). Applying Fermat quotients to \((1\pm a)^2=\pm2a+pC\) gives the two exact identities
\[
           2q_p(1\pm a)=(1+e\mp e/a)\,q_p(2)\pmod p.
\]
Here \(1\pm a\) are units. The two coefficients cannot vanish simultaneously. In particular if \(p\nmid e\), then \(p^2\mid a^2+1\) exactly when both adjacent bases \(1+a\) and \(1-a\) have zero Fermat quotient at \(p\).

Now suppose the rank is exact: \(\operatorname{ord}_p(2)=4e\), so \(p\equiv1\bmod4e\) and \(p\nmid e\). Write \(p-1=4eh\). If either coefficient vanishes, then \((4h-1)^2+1\equiv0\bmod p\), hence \(p\mid 2e^2+2e+1\) after multiplying by \(e^2\). If \(e\) is even, \(2e^2+2e+1\equiv2e+1\bmod4e\); its quotient by \(p\) would be at least \(2e+1\), impossible since \(p\ge4e+1\). Thus for even \(e\) **either one** of the adjacent zero tests is equivalent to a square in the current exact layer. If \(e\) is odd, the quotient would be \(1\bmod4e\) and less than \(4e+1\), so the only possible exception is the prime \(p=2e^2+2e+1\). That exception occurs: for \(e=7,p=113\) the order is 28, and \(2^{112}\equiv9380\not\equiv1\bmod113^2\), but \(129^{112}\equiv1\bmod113^2\).

This is an exact depth-two compatibility relation, not independent evidence of rarity: the adjacent units are tied algebraically to the current base, and the identities do not eliminate an exact-order Wieferich witness.
