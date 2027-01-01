# Actual opposite repeated owner carry: all fixed depths and density-zero corridor

January 1, 2027. Let F=n!/|c| for fixed nonzero integer c, s=±1, n large. Let P>1 be odd, P²|F+s. Suppose an opposite integer q>1 dividing F−s satisfies q≡χ (mod P), χ=±1. Assume q^h|F−s for fixed h≥2. Then q is odd; q=kP+χ, k a positive even integer (the k=0 possibilities are invalid positive divisors). Writing v=(F−s)/q^h, we have v=bP−2sχ^h with positive odd b. Positivity of v and its parity exclude b≤0 once P>2.

Expanding modulo P² gives
q^h v ≡ −2s+P(χ^h b−2s h χ^{2h−1} k) (mod P²).
Hence L=(b−2s h χ^{h+1}k)/P is an odd nonzero integer. In particular b+2hk≥P. If k≥2P^{1/h}, k^h b≥2^hP; otherwise b≥P−4hP^{1/h}, and k^h≥2^h. Since q^h v=(kP+χ)^h(bP−2sχ^h)=(1+O_h(1/P)) k^h b P^{h+1}, uniformly, we obtain

F−s≥(2^h−o(1))P^{h+2}.

This is a pointwise elementary bound, independent of primality of P. In particular repeated opposite q at depth two forces P^4≤(1/4+o(1))F.

## Polynomial-loss catalogue

For fixed ε>0 further assume P^{h+2}≥F/n^ε. Then P is exponentially large in n and k^h b=O_h(P n^ε). The possibility k≥P/(4h) contradicts this inequality since h≥2; thus b≥P/2, k^h=O(n^ε). Consequently b−2s h χ^{h+1}k>0, L is positive odd, and k^h L=O(n^ε). The exact equation is

F=(kP+χ)^h (L P²+2s h χ^{h+1}kP−2sχ^h)+s.

For n∈[X,2X], there are O(X^ε) coefficient pairs (k,L): sum O(X^ε/k^h) over k≥1. For each fixed pair, multiplying the displayed polynomial by |c| gives an integral polynomial of fixed degree h+2 and height X^{O_{h,c,ε}(1)} evaluating to n!. The [uniform fibre lemma](factorial-polynomial-fibre-uniform-moving-height.md) bounds each such fibre by O(log^4 X), even for reducible polynomials with repeated factors. Therefore the number of n admitting these actual opposite repeated owners at height P^{h+2}≥F/n^ε is O_{c,h,ε}(X^ε log^4 X). This is density zero for every fixed 0<ε<1. No claim of absence of original P² alone.

## Pointwise polylogarithmic corridor for h=2

The polynomial becomes
F=Lk²P⁴+2χk(L+2s k²)P³+(L+6s k²)P²−s.
Write G(P) for this polynomial. Under P⁴≥F/(log n)^B the same elementary argument gives k²L≪(log n)^B, so G has polylogarithmic coefficient heights. Its reciprocal polynomial, normalized by w=χ/(kP), is
w⁴−6w²−4w−sλ(w+1)^2=0, λ=L/k²>0.
After t=w+1 it is t⁴−4t³−sλt²+4t−1=0. This quartic has at most one distinct rational root. Indeed, if t,u are distinct rational roots, they are nonzero and satisfy R(t)=R(u)=sλ where R(t)=t²−1/t²−4t+4/t. With v=tu, W=t+u, the difference divided by t−u gives W(v²+1)=4v(v+1). Hence z=(t−u)(v²+1)/2 satisfies z²=−v(v⁴−4v³−6v²−4v+1). Substituting U=v+1/v, V=z(v+1)/v² gives V²=−(U+2)(U²−4U−8); x=−U−2 yields the elliptic curve V²=x³+8x²+4x. 

For completeness the curve has rank zero by standard rational 2-isogeny descent: its isogenous curve is y²=x(x²−16x+48). The first curve's image under x-mod-squares is contained in ±1,±2, includes −2 via (−2,4), and excludes 2 since N²=2u⁴+8u²v²+2v⁴ for coprime u,v is impossible mod4 when one even and mod16 when both odd. Thus −1 also excluded. The isogenous curve's image is contained in 1,2,3,6 because x≥0 and squarefree divisors of 48, contains 3 via its 2-torsion at zero, excludes 2 via N²=2u⁴−16u²v²+24v⁴: mod4 when u odd, mod16 when u even and v odd. Thus 6 excluded. Both images have order2 and the 2-isogeny descent rank formula gives rank0. Reduction at good primes 5 and 7 each has four points, bounding torsion order by4 (using the coprime residue characteristics), and (−2,4) has order4 by the doubling formula. Hence x=0 or −2 for affine rational points. If x=−2 then U=0 impossible for rational v; if x=0 then v=−1, W=0, hence t,u=±1 and R=0, contrary to λ>0. No two distinct rational roots.

Repeated rational roots would satisfy R'(t)=0, equivalently t⁴−2t³−2t+1=0, whose only possible rational roots ±1 fail. A repeated nonrational root would force an irreducible monic quadratic squared, incompatible with constant coefficient −1. Thus the quartic is squarefree, with either irreducible degree4, two irreducible quadratics, or linear times irreducible cubic.

For the first two types, the splitting field has bounded degree, its discriminant bounded by a fixed power of coefficient height (standard discriminant and compositum bounds), and a conjugacy class acting with no fixed root: use the derangement lemma for transitive degree4, or an element nontrivial on both quadratic fields. Effective Chebotarev for fixed degree gives a prime ≤n^{1/8} of that class away from bad polynomial primes; apply quantitative Chebotarev at x=n^{1/8} (field discriminant polylogarithmic), classical Siegel bound ensures negligible exceptional contribution uniformly, and delete O(loglog n) polynomial discriminant, denominator, and leading coefficient primes. Such prime divides F, but G(P)=F mod prime gives a root, contradiction.

For linear times irreducible cubic, the cubic splitting group C3 or S3 has derangement density at least 1/3. Apply same effective Chebotarev uniformly for x∈[n^{1/8},n], with exceptional zero negligible by classical Siegel for bounded degree and discriminant polylogarithmic (in S3 the possible exceptional zero comes from the quadratic resolvent; equivalently use Thorner–Zaman's abelian subgroup theorem with H=C3 as in the prior polynomial corridor). Thus derangement primes above n^{1/8} contribute at least (7/24−o(1))log(n!) to the factorial prime-power valuation mass. Explicitly partial summation supplies the lower bound via n/q−O(log n/log q) in Legendre's formula; even just floor(n/q) suffices, giving main (1/3)(1−1/8)n log n, errors O(n). Away from primes dividing the polynomial discriminant, leading coefficient, and factor denominators (total O(loglog n) logmass), these primes force full valuation in the integral linear factor of G(P), whose log absolute value is at most log P+O(loglog n)=(1/4+o(1))log(n!). Contradiction. This proves no opposite repeated q² congruent ±1 for P⁴≥F/(log n)^B, for every fixed B, sufficiently large n (ineffective due to Siegel). 

All arguments concern actual simultaneous owner/divisibility contacts with the stated congruence; they neither force an opposite killer nor exclude unrestricted exterior singleton square owners.

## Ordinary opposite carry, density-zero corridor up to polynomial loss n^(1−δ)

For fixed positive |c| and sign s=±1, set F=n!/|c|. Let odd integer P>1 satisfy P²|F+s, and opposite odd integer q>1 dividing F−s with q≡χ=±1 (mod P). The established exact carry equations (see [cubic carry equations](factorial-high-owner-opposite-carry-cubic-elliptic.md)) give q=kP+χ, (F−s)/q=aP−2sχ, with positive even k, positive odd a, and

Q=(F+s)/P²=ak+χL, L=(a−2s k)/P nonzero odd.

Fix ε>0 and assume P³≥F/n^ε. Since |L|≤(a+2k)/P ≤(5/2)ak/P, we have ak≪Q≪Pn^ε. Further a+2k≥P, so one of a,k≥P/4 and the other O(n^ε), and P is exponentially large. If a is the small variable then H=−sL=(2k−sa)/P>0 odd and the exact equation is

2F=aH P³+s(a²−2χH)P²−2s.

Here aH≤(2ak+a²)/P≪ak/P≪n^ε, since a≪n^ε whereas k≥P/4. If k is the small variable, L>0 odd and

F=kL P³+(2s k²+χL)P²−s.

Likewise kL≤(ka+2k²)/P≪ka/P≪n^ε. Thus for n∈[X,2X], the number of pairs (a,H) or (k,L) is O(X^ε log X), by the elementary divisor sum for positive pairs with product O(X^ε). Both polynomial identities have fixed degree3, integral coefficients of size X^{O(ε)}, and after multiplication by |c| evaluate to 2n! or n!. The [uniform moving-height factorial fibre lemma](factorial-polynomial-fibre-uniform-moving-height.md) gives O(log⁴ X) possible n per pair, uniformly across reducibility/multiplicity. Therefore the number of n in the dyad admitting any such P,q is O_{c,ε}(X^ε log⁵X). In particular this set is density zero for every fixed 0<ε<1.

This is a density result uniform over all simultaneous actual P,q, distinct from the earlier pointwise small absolute ε0 theorem. Does not force an opposite congruent factor or exclude the original P² owner in isolation.


## Simultaneous refinement: Actual opposite bank catalogue simultaneously at all repeated depths

For fixed integer |c|≥1 and sign s=±1, let F=n!/|c|, n large. Suppose odd P>1 and Q'>1 satisfy P²|F+s, (Q')^h|F−s for an arbitrary integer h≥2 (not assumed fixed), Q'≡χ=±1 mod P, and P^{h+2}≥F/n^ε for fixed ε>0. All the primality-free carry identities from the first section apply. Then the number of indices n in [Y,2Y] admitting **any** such h,P,Q' is O_{c,ε}(Y^ε log^7Y). In particular all repeated depths simultaneously are absent in relative density one for every ε<1 in this height corridor.

## 1. Uniform depth reduction

Write Q'=kP+χ with k≥2 even, v=(F−s)/(Q')^h=bP−2sχ^h with b positive odd, and L=(b−2s hχ^{h−1}k)/P odd nonzero. (The parity and carry calculation uses exact modular binomial expansion and does not require bounded h.) We have Rb+2hk≥P with R=1. Since Q'≥2P−1≥1.5P,
    (1.5)^h P^h ≤ (Q')^h ≤ F−s ≤ 2P^{h+2} n^ε.
Taking logs gives h=O_ε(log P+log n). On the other hand, log F~n log n and the lower P-height hypothesis imply
    n log n ≪_ε (log P+log n+1) log P+log n.
Hence log P≫_ε√(n log n), and h=O_ε(log P), in particular h/P→0 uniformly. Thus
    F−s=(1+o(1)) k^h b P^{h+1},
because (1+χ/(kP))^h=1+O(h/P) and bP−2sχ^h=bP(1+O(1/P)). The corridor implies k^h b≪P n^ε with absolute multiplicative constant eventually. The case k≥P/(4h) is impossible, as (P/(4h))^h≥P²/(16h²)≫P n^ε by the above exponential lower P and logarithmic upper h. Consequently b≥P/2, k^h≪n^ε, and h=O_ε(log n) since k≥2. Also hk≪P, so L>0 and k^hL≪n^ε. 

The exact polynomial identity remains
    F=(kP+χ)^h (L P²+2s h χ^{h−1}kP−2sχ^h)+s.
Its degree d=h+2=O_ε(log n). Coefficient heights are polynomial in n with fixed exponent depending only ε: expand the binomial, use 2^h=O(n^ε), k^h, k^hL=O(n^ε), and k and h individually at most polynomial. Multiplication by fixed |c| gives an integral polynomial evaluating to n!. For each h the number of positive pairs (k,L) in dyad is O(Y^ε) uniformly because Σ_{k≥1}k^{−h}≤ζ(2). The total catalogue over h is O_ε(Y^ε log Y).

## 2. Uniform growing-degree bad-prime Gram

The bad-prime Gram proof [the sharp uniform fibre refinement](factorial-polynomial-fibre-uniform-moving-height.md) admits explicit degree dependence. Let integral polynomial P₀ degree d≥2, coefficient and multiplier D₀≠0 heights ≤H₀, U=1+log H₀, and suppose d⁴(U+log d)=o(Y). Then the number of indices n∈[Y,2Y] with P₀(x)=D₀ n! is O(d⁴(log Y)^2), absolute implied constant under the smallness condition.

Indeed write P₀=a∏(T−α)^mα, primitive squarefree part S of degree r with leading coefficient b. Mahler measure M(S)≤M(P₀)≤√(d+1)H₀, and log b≤U+O(log d). The classical Mahler discriminant bound |disc S|≤r^r M(S)^{2r−2} gives log|disc S|=O(d(U+log d)), absolute. In the local label lemma the explicit C_l=v_l(a)+d(v_l(disc S)+d²v_l(b)) is valid unchanged, hence ΣC_l log l=O(d³(U+log d)). If there is only one distinct root then all good prime valuations divisible by d, impossible at some prime in (n/2,n] avoiding a,b,D₀ (weighted bad support O(U+log d)=o(Y), top-interval weighted mass ≫Y). Otherwise every m≤d−1.

At block start M∈[Y,2Y], take w_l=(v_l(M!)−C_l)_+log l, sum W=log(M!)+O(d³(U+log d)). At2 w₂≫Y since d³(U+logd)=o(Y). For each block of length H=floor(cY/(d log Y)) (small absolute c), arch integer differences have
    log|x_i−x_j|≤L₀=log((M+H)!)/d+O(U+log d).
The arch bound follows by comparing integer polynomial leading term with all lower terms once |x|>2d H₀, with absolute constant. Then
    W/d + w₂/[d(d−1)]−L₀
      ≫ Y/d²−O(d²(U+logd))−(H/d)log(2Y)
      ≫ Y/d²
by the assumed d⁴ smallness and small c. Retain the largest 2-label class (lose ≤d), and weighted label Gram gives kW+k(k−1)L₀≥k²(W/d+w₂/[d(d−1)]), so k≪d²logY. Thus total in block ≪d³logY, and O(d logY) blocks cover, proving O(d⁴log²Y). All inequalities use absolute constants uniformly once Y large enough for the stated little-o; no uncontrolled degree-dependent constant.

In the actual carry catalogue d=O(log Y), U=O(log Y), so d⁴(U+log d)=O(log^5Y)=o(Y); each polynomial fibre has O_ε(log^6Y) indices. Multiplication by the catalogue size yields the announced O(Y^ε log^7Y). This concerns actual two-sided congruent bank configurations, simultaneous all depths; no inference of absent unrestricted single owners. Moving arbitrary residues other than ±1 are not included in the growing-h claim.