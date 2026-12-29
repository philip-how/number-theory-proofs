# Anchor-containing companion rays and exact bounded-index p-power towers

AI-assisted partial proof, 29 December 2026. Extends [actual periodic companion rays](fermat-actual-companion-ray-transfer.md) from ranks coprime to the anchor order to ranks containing it. The p-power tower yields a genuine fixed-width wild index band for actual primitive factors at every height, with infinite nested descendants. These are not square-owner exclusions.

## 1. Mixed-rank transfer including the native anchor

Fix even B≥2, odd p with even order N=ord_p B>2, h=v_p(B^N−1)≥1, η=B modp, c=log_p B/p^h modp≠0, L(x)=log_p(x/p^{v_p(x)})/p. Let m=NM where M is odd, coprime to Np, and q is an odd prime coprime to mp with L(q) nonzero mod p^h. In the initial case M=1 assume ord_q B≠N; in the recursive case M>1 assume ord_q B=m. Put v=v_p L(q)<h, s=v+1, f=ord_N(q)<p, D=ord_p(q^f). Define

    G(j)=Σ_{a|m} μ(m/a)L(B^(a q^j)−1).

Exact Möbius factorization gives E_j=G(j)−G(j−1)=L(Φ_(m q^j)(B)) for j≥1. For sufficiently large j any nonnative prime factor of Φ_(m q^j)(B) other than q must divide m and have order containing q^j, impossible once q^j exceeds the largest prime factor of m. In the initial case q is not a factor at all for large j, since ord_q B≠N. In the recursive case it occurs at exact valuation one by LTE. (All these cyclotomic factors are odd.) Thus if E_j differs modulo p^s from ε L(q), with ε=0 for M=1 and ε=1 for M>1, some actual native prime q' of rank m q^j has nonzero L(q') modulo p^s.

For each a|m and j≥0 with N∤a, B^(a q^j)−1 is a p-unit, and the same exponent shift calculation as before gives

 L(B^(a q^(j+f))−1)−L(B^(a q^j)−1)
    ≡p^(h−1)c a q^j(q^f−1)η^(a q^j)/(η^(a q^j)−1) mod p^h.

For N|a, put U=B^a−1 of exact valuation h (p∤a). For a positive p-unit integer t,

 ( (1+U)^t−1 )/(tU) ≡ 1+(t−1)U/2 mod p^(h+1),

by the ordinary binomial expansion (t is a p-unit). Thus

 L(B^(a q^j)−1) ≡ L(B^a−1)+j L(q)+p^(h−1)c a(q^j−1)/2 mod p^h.

Summing over a|m, the coefficient of j L(q) is Σ_{N|a|m}μ(m/a)=1_{M=1}, by gcd(N,M)=1. Consequently E_j modulo p^h is periodic of period fD (the linear j term becomes constant after differencing); modulo p^s with s<h its period is f. The exact length-f block sum is

 G(j+f)−G(j) ≡ f·1_(M=1) L(q)+p^(h−1)c q^j(q^f−1) A_j mod p^h,

where
 A_j = Σ_(a|m,N∤a) μ(m/a)a η^(a q^j)/(η^(a q^j)−1)
           + (1/2)Σ_(a|m,N|a) μ(m/a)a
depends only on j mod f.

The successful periodic set of j is J={j≥1:E_j≠ε L(q) mod p^s}. A length-f block missing J has sum f ε L(q). Since 1_(M=1)−ε is either +1 or −1, f<p and L(q) has exact depth s−1, this is impossible if s<h or D=1. At s=h and D>1, comparison gives a nonzero scalar target for c q^j(q^f−1)A_j modulo p. On starts j=t f, A_j constant and q^j has D distinct values per period, so at most one block in D can miss J. Thus the same lower density ≥1/(2f) holds; every length-f block succeeds if s<h or D=1. For every sufficiently large j∈J the extracted actual q' is native, has v_p L(q')≤v, and satisfies q'≡1 mod m q^j.

Starting from any Chen companion q coprime to Np, whose order is not N, the initial case yields actual q' of ranks N q^j. (The Chen labels are coprime to N, and N>2.) In each subsequent recursive step M>1 remains odd and coprime to Np; q' is large and coprime to the current index m as it has that full native order. Moreover f=ord_N(q')=1 since q'≡1 mod m. Thus at least half of all sufficiently large child levels in each recursive ray have a fresh primitive q'' with log depth no larger than its parent, and every sufficiently large level does if the parent depth is <h−1 (or q'≡1 modp). The periodic choices are entirely actual cyclotomic factors; the ancestor congruences in the earlier ray theorem persist. This gives ≫N^(1/8) initial disjoint anchor-containing rays by the Chen bank (take only large coprime q, one per actual label of a fixed sign); distinct q-power exponent rays separate after finite cutoffs.

## 2. A pointwise bounded-width actual p-index band for every p-power child

Now specialize to B=2 and N=2r with r prime≥7, p any actual native owner at height h≥1. For every k≥1, define

    E_k=L(Φ_(N p^k)(2)).

We claim

    v_p E_k = h+k−2.                                     (1)

For a|N, the cyclotomic log is
 E_k=Σ_(a|N)μ(N/a)[L(2^(a p^k)−1)−L(2^(a p^(k−1))−1)].
For a<N the arguments are units, since p≡1 modN. The tame exponent is a, so the difference in the arguments is induced by a p^(k−1)(p−1) times log_p(2), of valuation at least h+k−1; taking the first digit gives

 L(2^(a p^k)−1)−L(2^(a p^(k−1))−1)
   ≡ p^(h+k−2)c (p−1) a η^a/(η^a−1) mod p^(h+k−1).

This follows directly on writing 2^(a p^k)=2^(a p^(k−1))(2^N)^[a p^(k−1)(p−1)/N] and expanding modulo p^(h+k). For a=N put U=2^(N p^(k−1))−1 of exact valuation h+k−1. The normalized p-unit ratio

 ((1+U)^p−1)/(p U) ≡ 1+(p−1)U/2 mod p^(h+k)

because the intermediate binomial coefficients divided by p are integral and the final term U^(p−1)/p has valuation ≥h+k (p>N≥14). Since L(p)=0, this gives the same first digit with a=N term N/2. In particular, using η=2 modp and η^r=−1, the total coefficient is

 A = N/2+Σ_(a|N,a<N) μ(N/a) a η^a/(η^a−1)
   = r + 2/(2−1) − 2·4/(4−1) − r·(−1)/(−2)
   = r/2−2/3 = (3r−4)/6.

This is nonzero modp. Indeed 0<3r−4<2p as p>2r. Equality to p would contradict p≡1 mod2r since r≥7 (it would force r−4≡1 mod2r). Thus E_k≡p^(h+k−2)c(p−1)A mod p^(h+k−1), proving (1).

The prime p is a nonnative factor of Φ_(N p^k)(2) at exact exponent one. Every other prime dividing it is native: any nonnative ℓ would divide N (the only odd possibility r), and its order would contain p^k>r−1. Since L(p)=0, equation (1) forces at least one actual primitive prime q of native rank N p^k with v_p L(q)≤h+k−2. Because q≡1 modN p^k, v_p L(q)=v_p(q−1)−1≥k−1. In particular for every k there is an actual native q in the precise band

       k ≤ v_p(q−1) ≤ k+h−1.                            (2)

For an exact-depth-two square owner this means v_p(q−1) is k or k+1 for at least one actual native factor of every p-power child.

## 3. Every sufficiently large child of the tower keeps the band

Fix k≥1 and m=N p^k M with M odd and coprime to Np. Suppose q is an actual native prime of order m, with v_p L(q)≤h+k−2 (equivalently, band (2), since q≡1 modm). Define G(j), E_j exactly as §1 with this m. Every a with μ(m/a)≠0 has v_p(a)≥k−1. As q≡1 modm, q^j−q^(j−1) is divisible by N p^k. We claim for all j≥1

       E_j≡0 mod p^(h+k−1).                            (3)

If N∤a, the two arguments are units. The quotient of the corresponding powers 2^(a q^j) and 2^(a q^(j−1)) is 2 raised to a(q^j−q^(j−1)), a multiple of N·p^(2k−1); the ratio is 1 modp^(h+2k−1) by LTE. Their minus-one ratios are likewise 1 modp^(h+2k−1), so the L difference is 0 modp^(h+2k−2), hence modp^(h+k−1).

If N|a, write U=2^a−1, v_p U=h+v_p(a)≥h+k−1. For n a positive p-unit integer, write
 V_U(n)=((1+U)^n−1)/(n U)=1+Σ_{j≥1} [(n−1)···(n−j)/(j+1)!]U^j.
The series is convergent p-adically, and the difference quotient of each numerator polynomial at two p-adic integers is integral. For p≥3 and j≥1 we have j·v_p U−v_p((j+1)!)≥v_p U (j=1 clear; j≥2 use v_p((j+1)!)≤j−1). Therefore V_U(n)−V_U(n') is divisible by p^(v_p U+v_p(n−n')), and the V_U are principal units. This implies that
 L(2^(a n)−1)−L(2^(a n')−1)−L(n/n')
has valuation at least v_p U+v_p(n−n')−1. Take n=q^j,n'=q^(j−1); this lower bound is ≥h+2k−2, again sufficient. So the only remaining low term in the Möbius sum is L(q) times Σ_(a|m,N|a)μ(m/a), which is zero because m/N=p^k M>1 with gcd(N,p^k M)=1. This proves (3).

For all sufficiently large j, the nonnative contribution to Φ_(m q^j)(2) is exactly the single factor q at valuation one, as in §1. In particular p is not a divisor because its nonnative ranks are exactly N p^i, not containing q. Equation (3) forces

    Σ_(ℓ native in this layer) v_ℓ(Φ_(m q^j)(2)) L(ℓ) ≡ −L(q) mod p^(h+k−1),

nonzero by the parent band. Some actual primitive ℓ then satisfies v_p L(ℓ)≤v_p L(q), since otherwise the sum would have strictly higher valuation than the RHS. Its exact rank m q^j is divisible by N p^k, so v_p L(ℓ)≥k−1. Hence every sufficiently large child level preserves (2), with the upper valuation bound nonincreasing under descent through descendants.

Combining §§2–3: for every fixed anchor p and every k≥1 there is an actual infinite nested native-rank tree with inherited p^k, each node having an actual primitive prime in the fixed band (2); along every selected path the log-depth is nonincreasing within that finite band. Every sufficiently large child level from every selected node has a fresh such actual primitive prime. In particular one can choose a path with eventual constant exact p-index valuation. These are actual arithmetic constraints at arbitrary heights and on same-family cyclotomic layers, but a fresh primitive factor can itself be ordinary. This gives no generic exclusion of isolated square owners.

## 4. Same bounded-index tower for every fixed even base

The proof of §§2–3 works for every fixed even integer B≥2, with N=2r for all sufficiently large prime r (for example r>3B+1). In §2 replace every power of 2 by B, and η=2 by B modp. The coefficient becomes

    A_N = r + B/(B−1) − 2B²/(B²−1) − r/2
        = r/2 − B/(B+1)
        = [r(B+1)−2B]/[2(B+1)].

The denominator is a p-unit because the exact order N>2 precludes p|B+1. The positive numerator cannot be divisible by p: if it were t p, then 0<t<(B+1)/2 from p>2r, while p≡1 mod2r implies t≡−2B modr. These are incompatible for r>3B+1. Hence the same exact L(Φ_(N p^k)(B)) valuation h+k−2 and primitive band k≤v_p(q−1)≤k+h−1 follow; the Lipschitz argument in §3 uses only B^N≡1 modp^h and B even, so applies without changes. In particular B=2^P, P a fixed power of two, gives the same band for actual primitive ranks 2P r p^k and their nested descendants in each fixed dyadic plus family.
