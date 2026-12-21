# Exact density criterion for the internal screening of factorial shifts

AI-assisted note, 21 December 2026. Internal prime squares are those sharing their prime with c. This criterion does not handle exterior prime-square owners and does not resolve the convergence at issue.

Let A_p={r! mod p:0≤r<p}, g_p=1+|A_p|, and V(z)=∏_{p≤z}(1−g_p/p²). Let I be the set of positive shifts c which are squarefree and have no p²|n!+c with p|c, at any n≥1. Then:
1. If Σ_p |A_p|/p² diverges, I has zero upper natural density.
2. If that sum converges, V_∞=lim_z V(z)>0, and for every fixed 0<δ≤1/2,
 #{c≤X:c∈I, P⁺(c)≤X^δ} = (ρ(1/δ)V_∞+o(1))X,
 where ρ is Dickman's function. Consequently I has lower natural density at least (1−log 2)V_∞>0, and upper natural density at most V_∞.

For a fixed prime p, the forbidden residue classes modulo p² are 0 (the shift then fails squarefreeness) and p a for a∈A_p. To see this for unit a=c/p, rows n<p are nonmultiples of p in n!; at n=p+r, 0≤r<p, Wilson gives n!/p≡−r! modp; at n≥2p, p²|n! and hence p²∤n!+c. Thus the complete test at p has exactly g_p failures. Since g_p≤p and p≥2, every local factor is positive, and the Euler product is positive exactly when the stated sum converges. CRT alone gives upper density ≤V(z) for every z, proving the divergence implication and the general upper bound.

We provide the simple fixed-modulus distribution of the relevant smooth numbers, to avoid relying on advanced distribution theorems. Fix modulus D and δ>0, set y=X^δ, and assume y exceeds every divisor prime of D. By inclusion–exclusion over distinct primes exceeding y, no integer c≤X can have more than J=floor(1/δ) such divisors. For each ordered increasing tuple of j such primes with product P≤X, the multiples c=P m lying in a prescribed class a mod D are counted by X/(DP)+O(1), since P is a unit. For j≥1 the number of tuples is O_δ(X/log X): order the tuple and sum the count of the last prime using π(X/P')≪_δ X/(P' log X) because X/P'≥y; the remaining reciprocal prime sums ∑_{y<p≤X}1/p are O_δ(1) by Mertens. The empty tuple contributes O(1) rounding. Thus every residue class, including nonunits, contains Ψ(X,y)/D+O_δ(X/log X) y-smooth integers. Here Ψ(X,X^δ)∼ρ(1/δ)X is the classical fixed-parameter Dickman theorem; for δ=1/2, this follows immediately from the same inclusion–exclusion with the unique prime p>sqrt(X) and Mertens, giving Ψ(X,sqrt X)=(1−log 2+o(1))X.

Now fix z. For D=∏_{p≤z}p², the count of y-smooth c passing the tests through z is V(z)Ψ(X,y)+O_{z,δ}(X/log X). For these shifts no new internal witness can come from p>y, because then p∤c. Drop all existing restrictions while upper bounding the loss from z<p≤y. For each p there are at most g_p(X/p²+1) shifts in its forbidden classes. The total loss is bounded by
 X ∑_{p>z} g_p/p² + ∑_{p≤y} g_p
 = X ∑_{p>z} g_p/p² + O(y²/log y).
The last term is o(X) for δ≤1/2 by g_p≤p and Chebyshev. First let X→∞ and then z→∞. If the sum converges, the first tail tends to zero and the upper/lower bounds give the claimed smooth-conditional asymptotic. Setting δ=1/2 proves the unconditional logical equivalence “I has positive lower density if and only if Σ_p |A_p|/p² converges,” but proves neither side of the unresolved analytical alternative.

Any fully all-good squarefree shift lies in I, so the divergence alternative would imply that fully all-good shifts have density zero. The convergence alternative does not imply positive density of fully all-good shifts: an exterior witness p∤c can have p much larger than c, and smoothness does not locally control that tail. For eventual all-good shifts the internally bad rows are already finite, so this obstruction applies only to the all-good problem.


For all-good shifts the first few local tests already force \(\gcd(c,6)=1\) and \(c\equiv1\pmod4\). If \(5\mid c\), then \(c/5\equiv3\pmod5\); if \(7\mid c\), then \(c/7\in\{4,5\}\pmod7\). Here the latter tests use \(A_5=\{1,2,4\}\) and \(A_7=\{1,2,3,6\}\). Only \(p=2,3\) have full unit factorial image: if \(p\ge5\) did, the \(p-1\) factorials \(1!,\ldots,(p-1)!\) would be distinct and have product \(-1\). Pairing \(j\) with \(p-j\) in the formula \(\prod_{j=1}^{p-1}j^{p-j}\) instead gives their product as \((-1)^{h(h+1)/2}h!\), \(h=(p-1)/2\). This would make \(h!=\pm1\bmod p\), duplicating a different index \(1!\) or \((p-1)!\).
