# Balanced dyadic exponent products with ordinary squares absent

*AI-assisted proof note, 16 December 2026. The large primitive Wieferich squares are not excluded.*

For each fixed \(B\ge2\) there are arbitrarily large \(R\) and sets \(\mathcal R\) of at least \(R^\delta\) distinct primes in \([R,2R)\), with a fixed \(\delta>0\), having the following properties. For **every** product \(n\) of \(B\) distinct primes in \(\mathcal R\), and for every fixed \(s\ge0\):

1. \(2^n-1\) has no ordinary prime-square divisor of any size. The same holds for \(2^{2^s n}+1\) if the fixed Fermat seed \(2^{2^s}+1\) is squarefree.
2. At **every** nontrivial odd-rank limb \(d\mid n\), the primitive prime divisors of order \(d\) for the minus sign, or \(2^{s+1}d\) for the plus sign, exceed
\[
 c_B\, d\log d\,\frac{\log_2 d\,\log_4 d}{(\log_3 d)^2}.
\]
In particular any remaining square divisor belongs to a Wieferich prime above its own limb's cutoff.

There are at least a fixed positive power of \(R^B\) distinct such exponent rows in \([R^B,(2R)^B)\). The proof does not assume a count or distribution theorem for Wieferich primes.

## Simultaneous prime-factor gaps

Take the simultaneous finite-menu cover for powers \(1,\ldots,B\) in the [prime-rank gap proof](dyadic-prime-rank-rankin-gaps.md). Let \(u\bmod M\) be its reduced CRT class **before** adding any large auxiliary prime; \(\log M=O_B(y)\), and for every \(j\le B\) and every multiplier \(k\le L\) some forcing prime in \(M\) divides \(1+2u^j k\). Here
\[
 L\asymp_B y\log y\,\frac{\log_3 y}{(\log_2 y)^2}.
\]
Vary the large auxiliary prime \(Q\in(e^y,2e^y]\) while keeping this same class. Linnik supplies primes \(r\equiv u\bmod M,\ r\equiv1\bmod Q\) with \(e^y<r\le e^{C_B y}\). A given \(r\) works for at most \(O_B(1)\) choices of \(Q\), because all such primes divide \(r-1\). Thus there are \(\gg_B e^y/y\) primes in the same main class. Partition into \(O_B(y)\) dyadic size intervals; one has \(\gg_B e^y/y^2\) of the primes. Use it as \(\mathcal R\). Now \(\log R\asymp_B y\).

For a divisor \(d>1\) of one of the prescribed products, if \(d\) has \(j\) prime factors then \(d\equiv u^j\bmod M\). All \(2dk+1\), \(1\le k\le L\), are therefore composite by the original forcing primes, which are polynomial in \(y\) and smaller than the targets. A primitive prime of order \(d\) or \(2^{s+1}d\) must be \(1\bmod2d\), so it exceeds \(2dL\). Since \(B\) is fixed, \(\log d\asymp_B y\), giving the stated bound.

## Excluding every ordinary square

Call an odd prime \(p\) ordinary if its base-2 order modulo \(p^2\) is \(p\) times its order modulo \(p\). First consider \(2^n-1\), with \(n\) odd. If \(p^2\) divides it and \(p\) is ordinary then the exact order \(d=\operatorname{ord}_p(2)\) is an odd divisor of \(n\) and \(p d\mid n\). In particular \(p\) is a factor of \(n\) and \(d\mid n/p\). The same conclusions hold for the odd rank \(d\) at a square dividing \(2^{2^s n}+1\): its ordinary lifted order would be \(p\,2^{s+1}d\), which can give the plus sign only if \(pd\mid n\).

If \(d>1\), it contains one of the prime factors of \(n\), so \(d\ge R\). But \(p\equiv1\bmod 2d\) would then give \(p\ge2R+1\), impossible since every prime factor of \(n\) is below \(2R\). The minus case \(d=1\) is impossible because no prime divides \(2-1\). For the plus sign \(d=1\) is a fixed seed prime, whereas a square would require that prime to divide \(n\) or be squared already in the seed. For large \(R\) and squarefree seed neither occurs.

This argument in fact allows repetitions among the factors of \(n\) as long as the total multiplicity does not exceed the menu size: the ordinary lifting condition still forces \(p\mid n\), and any nontrivial rank \(d\) still has a prime factor at least \(R\). We took distinct primes to count many distinct squarefree exponent rows. The size estimate follows from \(\binom{|\mathcal R|}{B}\). It remains possible that every resulting value has a larger Wieferich square.

## A larger ordinary-safe hierarchy and stratified Wieferich criterion

There is a separate ordinary-safe family with order \(X(\log_2 X)^{B-1}/\log X\) rows in \([X/2,X]\), without requiring the factors to be balanced. It does not have the simultaneous superlinear factor gaps above. On this family the height bound from abc gives a distinct sparsity criterion for the unresolved Wieferich witnesses at **composite** ranks.

Fix \(0<\alpha_1<\beta_1<\cdots<\alpha_{B-1}<\beta_{B-1}<1\). Choose earlier primes \(r_i\) in the bands \(\log r_i\in[(\log X)^{\alpha_i},(\log X)^{\beta_i}]\), with product \(m\), and then a largest prime \(q\in[X/(2m),X/m]\). Each earlier band has reciprocal prime mass \(\asymp\log_2 X\), and \(m=X^{o(1)}\).

An ordinary squared prime must be one of these chosen factors. At \(p=r_i\), the nontrivial odd order must divide the product \(m_{i-1}\) of earlier factors: it divides \(n/p\) and has no prime factor larger than \(p\). Thus a possible \(r_i\) already divides \(2^{m_{i-1}}-1\) or \(2^{2^s m_{i-1}}+1\), as appropriate. Their log sizes are \(O_s(m_{i-1})\), while \(m_{i-1}\) is a subpower of the lower endpoint of the \(i\)-th band. Hence the reciprocal prime mass lost is \(o(1)\), uniformly in the earlier choices. For the final prime \(q\), remove at most \(O_s(m/\log X)\) analogous candidates, negligible against \(\asymp X/(m\log X)\) primes. Fixed seed primes keep their valuation. Summing over the earlier reciprocal masses gives \(\asymp_B X(\log_2 X)^{B-1}/\log X\) distinct rows, with an ordinary-safe fraction tending to one. The argument permits a fixed finite menu of signed colors with squarefree seeds.

For one fixed signed color, let \(W_j(Y)\) count relevant base-2 Wieferich primes through \(Y\) of exact odd rank \(d\) with \(d\) squarefree and exactly \(j\) prime factors. Relevant means that their order has the required 2-adic part for the sign. An actual primitive square at such a rank already divides \(2^d-1\) or \(2^{2^s d}+1\), before extending to a larger row. The [abc bound on repeated prime mass](repeated-prime-mass-30-fold-cover.md) (or directly classical abc on that shifted-power triple) gives \(\log p\le\epsilon d\) for any fixed \(\epsilon>0\) and all sufficiently large \(d\). Different exact ranks require different primes. Therefore the uniform bounds
\[
 W_j(Y)\ll_j\frac{\log Y\,(\log_3Y)^{j-1}}{\log_2Y}\qquad(1\le j\le B)
\]
would imply that almost every hierarchy row is fully squarefree for the chosen color. These prime-count bounds are **not** proved.

Indeed the number of bad exact ranks \(d\le D\) in stratum \(j\) is then \(o(D(\log_2D)^{j-1}/\log D)\): apply the bound at \(Y=\exp(\epsilon D)\), remove the finite initial ranks, and let \(\epsilon\to0\). If a bad subset uses only small bands, its reciprocal mass is \(o((\log_2 X)^j)\) by partial summation. Sum the omitted small factors with their reciprocal weights and the final \(O(X/(m\log X))\) primes to see that such rows are negligible. If the bad subset includes the largest \(q\), fix the omitted small product \(v\); the bad rank lies in \([X/(2v),X/v]\) and uniquely recovers \(q\) and the included small prime factors. Sum the \(o((X/v)(\log_2 X)^{j-1}/\log X)\) bound over the omitted products. This is again negligible. There are finitely many subset types.

If the bounds are uniform only for \(j<B\), the lower limbs are still clean on almost all hierarchy rows. For the top stratum it then suffices that the displayed normalized \(W_B\) have finite liminf: choose the row scale \(X=\log Y/\epsilon\) along a bounded subsequence, and the top-rank exceptions cost \(O(\epsilon)\) relative to the hierarchy count. Sending \(\epsilon\) to zero gives upper relative density one of fully squarefree rows along a subsequence. In particular, if all sufficiently large rows failed in this color despite the lower-stratum bounds, the normalized top-stratum count would have to tend to infinity. This is a composite-rank strengthening of the prime-rank obstruction, not a proof of the required sparsity.

## An infinite hereditary family with a gap at every divisor rank

For any \(0<\kappa<1\), there is also an infinite sequence of odd primes \(r_1<r_2<\cdots\) such that **every squarefree product** \(n\) of primes in this sequence has both of the following properties.

* There are no ordinary prime squares in \(2^n-1\), or in the fixed-seed normalized quotients from \(2^{2^s n}\pm1\) for any \(s\ge0\).
* Every primitive prime of odd rank \(d>1\) with \(d\mid n\) exceeds \(2d\log d(\log_2 d)^\kappa\), for either sign and any \(s\).

This is an infinite hereditary family, but very sparse; it does not give a fully squarefree family.

For the construction let \(Q_{j-1}=\prod_{i<j}r_i\), and choose \(r_j\equiv3\bmod4\) among the prime ranks in the [modern cover](dyadic-prime-rank-rankin-gaps.md). Choose it so large that
\[
 r_j>2^{2Q_{j-1}},\qquad
 L(r_j)\ge Q_{j-1}\log(r_j Q_{j-1})(\log_2(r_j Q_{j-1}))^\kappa ,
\]
where \(L(r)\) is the length of the multiplier gap in \(2rk+1\). Such a choice is possible at every stage: \(Q_{j-1}\) is fixed at that stage and \(L(r)/[\log r(\log_2 r)^\kappa]\to\infty\) on the supplied prime ranks. The prescribed progression is admissible for their cover.

For a nontrivial divisor \(d\) of \(n\), use its largest prime \(r_j\) and write \(d=c r_j\), \(c\mid Q_{j-1}\). A candidate primitive prime \(1+2dk=1+2r_j(ck)\) through the asserted cutoff is composite by the multiplier gap. For an ordinary square the prime \(p\) would be one of the \(r_j\) dividing \(n\) and its odd rank would divide \(Q_{j-1}\), since the order has no prime factor greater than \(p\). Moreover \(r_j\equiv3\bmod4\) bounds the 2-part of its order by 2. It would follow that \(r_j\mid 2^{2Q_{j-1}}-1\), contrary to its choice. At seed primes the normalization removes the fixed factors, and none of the selected \(r_j>3\) can be an imprimitive seed prime (its order would have to be 1 or 2). Thus the claimed ordinary clearance holds for every squarefree product, including products using arbitrarily many stages.
