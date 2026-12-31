# Primitive rotation improves moderate actual owner density bounds

Improves moderate structured-coordinate density estimates by using integrality of the actual product, not simply its norm. In particular the rotation exponent drops from 3γ to γ. Also extends the lower owner cutoff to ANY diverging threshold, including in relative density on prime exponents by Brun–Titchmarsh.

Fix positive odd c, depth e≥2, and a parity. Let s²=−d be the fixed imaginary-quadratic model, ρ=u+vs∈Z[s] actual ideal principalization with Nρ=κp, κ in a fixed finite menu, as in the published owner-angle result. At p∈[P,2P], suppose λ=a+bs∈Z[s] nonzero, |λ|≤P^γ, and at least one nonzero coordinate of
ρ barλ=A+Bs
has odd part≤P^β, for fixed γ,β≥0. Then after dividing λ by g=gcd(a,b)>0, both coordinates divide by g, both remain integral, and the condition on the odd part cannot worsen; a nonzero coordinate remains nonzero. For the alternative smooth condition, divisibility also preserves smoothness. Thus one may assume gcd(a,b)=1. Put L=a²+db².

The exact product equations are
A=a u+d b v, B=a v−b u,
u=(aA−dbB)/L, v=(bA+aB)/L.
With A fixed, differences ΔB between two admissible B must satisfy L|dbΔB and L|aΔB. Thus ΔB is a multiple of L/gcd(L,a,db), of size at least L/d since gcd(a,b)=1 and gcd(a,db) divides d (includes a=0 case, which forces |b|=1). With B fixed, ΔA a multiple of L/gcd(L,a,b)=L. Hence in either case the other coordinate lies in at most one progression of modulus≥L/d. Both coordinate sizes are O_c(√(PL)). Therefore the number of possibilities for the other coordinate, when the small/structured one is fixed, is O_c(√P L^(−1/2)+1). For each λ,A,B and κ, the norm equation determines p uniquely. This remains valid if one coordinate is zero; in the nontrivial range γ<1/2, p|L outside fixed exceptional primes would be impossible anyway.

The odd-part-restricted coordinate has O_c(P^β log(2P)) possibilities. Sum over nonzero λ in fixed lattice with L≤P^(2γ):
Σλ L^−1/2 ≪_c P^γ, #λ≪_c P^(2γ).
The first estimate is the dyadic lattice count by |λ|, also for γ=0 fixed radius. Thus
#candidate p ≪ P^β log(2P)(P^(1/2+γ)+P^(2γ)).
When γ<1/2 this yields exponent τ=1/2+β+γ, rather than 1/2+β+3γ. If γ≥1/2 no nontrivial density range follows. The finite menu of κ and both parities only change constants.

For the alternative smooth condition at least one nonzero coordinate has all odd prime factors≤(log P)^B with fixed B>0, its size≤O(P^(1/2+γ)) and the standard Rankin bound gives at most
P^((1/2+γ) max(0,1−1/B)+o(1))
possibilities. Therefore the analogous candidate exponent for γ<1/2 is
τ_B=(1/2+γ)(1+max(0,1−1/B)).
All statements below apply with any fixed exponent τ' strictly greater than the indicated candidate exponent, absorbing logarithms or o(1) in a power P^(τ'−τ). In particular if the indicated exponent τ<1, choose τ'∈(τ,1) sufficiently close to τ; for any fixed η>0 with 1/τ−η>1, ensure (1/τ−η)τ'<1.

## Ordinary actual owners on a wide moderate scale

Let X→∞, Z=Z(X)→∞ arbitrary and Y≤X^(1/τ−η). Consider actual ordinary p (not base-2 Wieferich) with Z<p≤Y satisfying p^e|2^n+c and the structured coordinate condition. There is at most one exponent residue class modulo M=p^(e−1) ord_p(2), because p∤c and the powers of 2 form a cyclic subgroup modulo p^e; ordinary assumption gives the exact order p^(e−1)ord_p(2) by LTE. In particular M≥p^(e−1). Each such p has at most X/M+1 hits in n≤X, and the candidate count in a dyadic band [P,2P] is O(P^τ'). Summing bands intersecting [Z,Y] gives
#bad integer rows ≪ X Z^(τ'−e+1)+Y^τ',
which is o(X), since τ'<1≤e−1 and Y^τ'≤X^(1−δ) for fixed δ>0. Thus density-one rows avoid these owners throughout a range from ANY diverging cutoff Z up to X^(1/τ−η). In particular no need to assume p>X.

For prime exponent rows n≤X, split at P0=X^(1/(2e)). Large p≥P0 satisfy the same trivial period bound:
#bad large-owner rows ≪ X P0^(τ'−e+1)+Y^τ'=O(X^(1−δ_1))
for some δ_1>0, hence o(X/log X). For p<P0, period M≤p^e≤X^(1/2), so log(X/M)≥(1/2)log X. If the occupied residue is non-reduced modulo M, at most one prime exponent can lie in it (it is a fixed prime divisor of M). Otherwise Brun–Titchmarsh gives at most 2X/[φ(M) log(X/M)]≪ X loglog(3M)/(M log X) using the standard φ(M) lower bound. Since M≤p^e and M≥p^(e−1), the total over one dyadic p band is
≪ P^τ' + (X/log X) P^(τ'−e+1) loglog(3P).
Sum these bands from Z up to P0; first contribution O(P0^τ')=o(X/logX), and the remaining dyadic tail converges to zero relative to X/log X as Z→∞ because τ'−e+1<0. Hence o(X/log X) bad prime rows; by PNT relative density one among prime exponents.

This is a genuine wider intermediate-scale exclusion for ordinary actual owners with small odd-coordinate part or smooth coordinate. For bounded rotation γ=0 and subpower odd part it includes any Z→∞ up to Y=X^(2−η). For nonzero γ the improvement over earlier τ has strict quantitative gain. It still excludes only a structured coordinate population: elementary Dirichlet approximations for arbitrary directions at size P^γ usually give |A|≪P^(1/2−γ), exactly the neutral β+γ=1/2 threshold, so this estimate does not establish unconditional absence of arbitrary singleton owners. Wieferich primes require separate handling.