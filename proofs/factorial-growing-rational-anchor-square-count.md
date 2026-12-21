# Factorial square divisors near growing families of rational anchors

*AI-assisted proof note. The result rules out square divisors in the specified bands on a density-one set of factorial indices. Prime squares elsewhere, including isolated intermediate prime squares, are not controlled.*

Let \(X\ge 3\), \(2\le D<X\), \(1\le H\le X/2\), and \(1\le B<X/2\). Count rows \(X\le n\le 2X\) for which there are an integer shift \(0<|c|\le B\), a prime \(p>n\), and a reduced fraction \(0<a/b<1\), \(b\le D\), such that
\[
                 |n-ap/b|\le H,\qquad p^2\mid n!+c .
\]
The number of these rows is
\[
 O\!\left(
 \frac{X D^2\log(2D)}{\log X}+
 \frac{B^2D^2H^2\{H\log(2DH)+\log(2B)\}}{\log X}
 \right).                                                     \tag{1}
\]
In particular, take \(D=o(\sqrt{\log X/\log\log X})\), \(B\le X^\beta\) and \(H=X^\nu\) with \(\beta\ge0,\ \nu>0,\ 2\beta+3\nu<1\). On all but \(o(X)\) rows in this dyad every band is free of such square divisors, simultaneously for all the shifts. No splitting condition is imposed on the prime. For a fixed shift the same statement over all large rows follows by summing dyads, with the cutoffs evaluated at the lower end of each dyad. The restriction \(p>n\) is essential for arbitrary shifts that may themselves contain a prime square.

## Rational critical points of consecutive products

Write \(P_h(T)=\prod_{i=1}^h(T+i)\) for \(h\ge1\). The only rational critical point of \(P_h\) is \(-(h+1)/2\) when \(h\) is even; for odd \(h\) there is none.

To see this, consider coprime integers \(r,b\), with \(b>0\), and \(u_i=r+bi\). At a root of \(P_h\) its derivative is nonzero. Elsewhere the critical point condition is \(\sum_i 1/u_i=0\). If \(b\) is odd, the largest \(2\)-adic valuation among the \(u_i\) occurs only once: if two indices of maximal valuation \(v\) occur, the index obtained by adding \(2^v\) to the first lies strictly between them and has larger valuation. Thus the reciprocal sum has a unique term of least valuation.

If \(b\) has an odd prime divisor \(q\), or \(4\mid b\) and \(q=2\), then the reciprocal sum in fact has \(q\)-adic valuation \(v_q(h)\). For any unit \(R\bmod q\), and \(s\ge0\), one has
\[
                 \sum_{i=1}^{q^s}\frac1{R+bi}\equiv\frac{q^s}{R}
                                                   \pmod{q^{s+1}} .
\]
The case \(s=0\) is immediate. At the inductive step group \(i=j+kq^{s-1}\) with \(1\le j\le q^{s-1}\) and \(0\le k<q\). The first-order expansion of the reciprocal in \(bkq^{s-1}\) is exact modulo \(q^{s+1}\) because the squared increment is divisible by \(q^{s+1}\). Summing the linear term gives zero modulo \(q^{s+1}\), since \(q\mid\sum_{k=0}^{q-1}k\) for odd \(q\), or since \(v_2(b)\ge2\) otherwise. The constant term is \(q\) times the sum from the previous step. Now write \(h=mq^s\) with \(q\nmid m\). Apply the congruence in successive blocks of length \(q^s\); the initial value \(R\) is congruent to \(r\bmod q\) in each block, giving the stated valuation. This covers every even \(b\ne2\). Finally for \(b=2\), the \(u_i\)'s are consecutive signed odd numbers. Cancel equal and opposite terms in the reciprocal sum. The remaining terms, if any, all have the same sign. Complete cancellation occurs exactly in the symmetric progression, namely \(h\) even and \(r=-(h+1)\). This proves the classification.

## Counting transferred pairs

Consider two hits in a fixed band \((p,a,b)\), with lower and upper rows \(n,n+h\) and corresponding shifts \(c,d\). Since \(p>n+h\), the transfer relation is \(cP_h(n)\equiv d\bmod p^2\). Set \(r=bn-ap\),
\[
    F(R)=\prod_{i=1}^h(R+bi),\qquad
    A=cF(r)-db^h,\qquad C=cF'(r).
\]
Taylor expansion modulo \(p^2\) gives \(A+apC\equiv0\bmod p^2\). Because \(p>b\) and \((a,b)=1\), \(r/b\) is reduced. If \(A\ne0\), charge the pair to \(p\mid A\); if \(A=0\) and \(C\ne0\), charge it to \(p\mid C\). The sole possible uncharged pairs have \(b=2,\ r=-(h+1)\), hence \(n+(n+h)=p-1\). They form a matching: at fixed \(p\) there is at most one shift per row because \(2B<p^2\), and reflection gives at most one partner. If the menu consists only of squarefree shifts, even these pairs are charged: at such a center \(v_2(F(r)/2^h)=-h\) with even \(h\ge2\), so \(F(r)/2^h\) cannot equal the ratio \(d/c\).

Each possible label \((b,r,h,c,d)\), with \(|r|\le bH,\ 1\le h\le2H\), has either a nonzero marker just described or no charge. The log of the absolute nonzero marker, with argument at least 2, is \(O(H\log(2DH)+\log(2B))\), by bounding each factor by \(3bH\) and counting the \(h\) derivative terms. It admits at most this bound divided by \(\log X\) distinct prime divisors \(p>X\). For any such \(p\) the numerator \(a\in[1,b-1]\) is determined by \(ap\equiv-r\bmod b\); then \(n\) is determined as well. Thus the number of charged pairs is bounded by the second term of (1), using \(O(B^2D^2H^2)\) labels.

If a band has \(k\) hits, it has at least \(\binom{k}{2}-\lfloor k/2\rfloor\) charged pairs, so its hit count is at most two plus its number of charged pairs. For squarefree shifts this baseline can be reduced to one. For each \(a/b\), the primes under consideration satisfy \(X<p\le b(2X+H)/a\); their number is \(O(Xb/(a\log X))\) by the elementary upper bound for the prime counting function. Sum over the numerators and denominators to get the first term of (1). Counting each row only once can only lower the count, completing the proof.

## Pointwise window at every prime

Let \(L=\log p/\log\log p\), fix \(\alpha\ge0\) and \(K>0\), and suppose \(b\le (\log p)^\alpha\), \(0<|c|,|d|\le p^{o(1)}\), and both hits lie in \(|n-ap/b|\le KL\). (One can also allow fixed denominators when \(\alpha=0\).) Then, for each fixed \(\epsilon>0\), all sufficiently large \(p\) have no such pair with gap
\[
                  1\le h\le ((1+\alpha)^{-1}-\epsilon)L ,
\]
except possibly the mirrored pair for \(b=2\). Indeed, the same factor and derivative estimates make \(|A|,|aC|<p\): the height from the \(h\) factors contributes at most \(h((1+\alpha+o(1))\log\log p)\) to the logarithm, and the shift contributes \(o(\log p)\). The congruence first gives \(A=0\) and then \(C=0\), reducing to the classification above. Consequently a band of radius less than half the gap bound contains at most one hit for \(b\ge3\), uniformly over subpolynomial shift menus. The midpoint has a [separate reconstruction theorem](factorial-mixed-shift-midpoint-reconstruction.md). Neither the pointwise nor the averaged statement covers a prime whose slope is outside the bands.

## First-power exclusion and optimized widths

The same growing families of anchors can be screened for **prime divisibility**, rather than just square divisibility, in the following cases: a single fixed nonzero shift, or a variable menu of signed \(k\)-free shifts for a fixed \(k\ge 2\). Here \(k\)-free means that no \(k\)th prime power divides the absolute shift. In the first case use \(k=1\) in the estimates below. Assume \(2B<X\) as before, so at each row and prime \(p>X\) at most one shift can give a hit.

For \(1\le J\) an integer, the number of rows in \([X,2X]\) with a first-power hit satisfying the other hypotheses of (1) is
\[
 O_k\!\left(
 \frac{XD^2\log(2D)}{\log X}\left(1+\frac HJ\right)
 +\frac{B^2D^2 H J}{\log X}
       \{J\log(2DH)+\log(2B)\}
 \right).                                                     \tag{2}
\]
For a fixed shift there is only one possible ordered shift pair, so its \(B^2\) factor can be replaced by 1. Formula (2) also holds for square hits in the unrestricted signed menu of (1), with an absolute implied constant. For example, let \(B\le X^\beta\) for fixed \(0\le\beta<1/2\), and let
\[
 D=o\!\left(\sqrt{\log X/\log\log X}\right),\qquad
 H=o\!\left( \frac{(X/B^2)^{1/3}(\log X)^{2/3}}
                      {D^2(\log(2D))^{2/3}}\right).
\]
Then (2) is \(o(X)\). The corresponding fixed-denominator logarithmic width at first power was already obtained in the [fixed-slope note](factorial-polynomial-width-prime-gaps.md); the point here is the growing denominator family and uniform variable menus.

Indeed, a pair of first-power hits still implies \(p\mid A\). Since \(r\) is coprime to \(b\), \(F(r)\) is also coprime to \(b\). With the same shift at both rows \(A=c(F(r)-b^h)\ne0\). With \(k\)-free shifts a vanishing \(A\) would require \(b^h\mid c\), impossible for \(h\ge k\). In each band sort the hits by row and split into \(k\) sublists by ordinal position modulo \(k\). Each pair of successive hits in a sublist has gap at least \(k\), so is chargeable. There are \(O_k(1+H/J)\) baseline hits and gaps exceeding \(J\) per band, because each list spans at most \(2H\). Short pairs have \(O(B^2D^2 H J)\) possible labels and marker logarithmic height \(O(J\log(2DH)+\log(2B))\), since any actual gap is also at most \(2H\). Count their prime divisors exactly as before. For square hits of arbitrary shifts no splitting is needed, since among adjacent hits in the original sorted list at most one mirrored pair is uncharged: such a pair straddles \((p-1)/2\). The optimized estimates follow by taking \(J\) of order \((X\log(2D)/(B^2\log X))^{1/3}\) and noting it is large enough that \(\log(2B)\ll J\log X\).

For a separate statement about primes, let \(p\in[X,2X]\) and consider all physical rows \(0\le n<p\) in the bands. The same marker argument with \(|r|\le bH\) shows that, outside
\[
 O\!\left(\frac{B^2 D^2 H^2
          \{H\log(2DH)+\log(2B)\}}{\log X}\right)
\]
primes, *every* reduced anchor of denominator at most \(D\) has at most \(k\) first-power hits in its band (at most one for a fixed shift). Indeed \(k+1\) distinct rows would supply a chargeable pair by taking the extreme rows. For square hits of arbitrary shifts the analogous maximum is two, or one away from the denominator \(2\). In particular \(D\le X^\delta,\ B\le X^\beta,\ H\le X^\nu\) with \(2\delta+2\beta+3\nu<1\) allows polynomially many denominators for this prime-by-prime occupancy conclusion. It does not allow the same denominators in the density-one conclusion about rows: a retained hit in each band contributes a separate baseline cost.

### Unrestricted signed menus at first power

For an arbitrary signed menu \(0<|c|\le B<X/2\), the bound (2) at first power holds with its baseline multiplied by
\[
          O\!\left(1+\frac{\log(2B)}{\log(2D+\log(2B))}\right).
\]
This also supplies the first-power statement for every fixed finite menu without an assumption on its exponents.

In fact two hits in the same band belong to the same class if their transfer is an exact rational equality \(cF(r)=db^h\), not merely a congruence. This is an equivalence relation: rational transfer products telescope on ordered rows, and every factor is nonzero. Equivalently the class label is the shift divided by the product of rational steps from any one row of the band. Each class has span \(h\) only if \(b^h\mid c\) and \(F(r)\mid d\); use coprimality with \(b\) again. Sorting the \(h\) absolute values of the progression factors, the \(j\)th is at least \(b(j-1)/2\) for \(j\ge2\) by their spacing before taking absolute values; the first is at least 1. Hence \(|F(r)|\ge (b/2)^{h-1}(h-1)!\). Combining both bounds with \(|c|,|d|\le B\) makes each class contain at most
\[
 L_b=O\!\left(1+\frac{\log(2B)}{\log(2b+\log(2B))}\right)
\]
rows, by Stirling's bound and \(h\log b\le\log B\). Partition the band into \(O(1+H/J)\) cells of span at most \(J\). Within each cell all cross-class pairs are charged. If there are more than \(L_b\) hits, pairs from any one nonempty class to the other classes already account for at least the excess. This replaces the constant baseline with \(L_b\). Finally sum the baseline weights \(b\log(2b)L_b\) for \(b\le D\), using that \(\log(2b)/\log(2b+\log(2B))\) is increasing. The marker bound is unchanged.

### Exact reconstruction of first-power contacts in short bands

Let \(L=\log p/\log\log p\), \(b\ll(\log p)^\alpha\) with fixed \(\alpha\ge0\), and \(B\le p^\beta\) with fixed \(0\le\beta<1\). Inside the band \(|n-ap/b|\le KL\) for fixed \(K\), take any subinterval of diameter at most \(((1-\beta)/(1+\alpha)-\epsilon)L\), with fixed \(\epsilon>0\) and positive coefficient. All first-power hits in that subinterval lie in a single exact rational-transfer class. The reason is the same height bound as in the pointwise square theorem: for any pair in the subinterval \(|A|,|aC|<p\), since the \(h\) factors contribute at most \(h((1+\alpha+o(1))\log\log p)\) to the logarithm and the shift contributes at most \(\beta\log p\). Thus \(p\mid A\) forces \(A=0\).

In particular, given one actual hit \((n,c)\), a later row \(n+h\) in the subinterval has a hit if and only if the exact rational \(cF(r)/b^h\) is an allowed integer shift. A lower row can be tested by the inverse rational transfer. This describes only neighbors of a known contact; it does not determine whether there is any contact in the subinterval. For \(b\ge3\), if the known contact has square depth, every other reconstructed contact has valuation exactly one: \(C\ne0\) by the rational critical point classification, \(p\nmid aC\) by its height, and hence the transfer does not lift to square depth.

## Restricting the owner primes to specified progressions

There is a sharper growing-denominator row bound if the set of prime candidates has an additional progression constraint. Fix a constant \(M\). For each denominator \(b\le D\), choose at most \(M\) reduced residue classes modulo \(b\) (they may vary with \(b\) and with the dyad \(X\)). Require \(p\) in a contact at \(a/b\) to belong to the chosen classes for \(b\). Assume \(2\le D\le(\log X)^C\) for a fixed constant \(C\). Then in the fixed-shift, fixed \(k\)-free menu first-power, or unrestricted square-hit versions of the optimized count (2), its upper bound improves to
\[
 O_{k,C,M}\!\left(
 \frac{XD\log(2D)}{\log X}\left(1+\frac HJ\right)
 +\frac{B^2D^2 H J}{\log X}
       \{J\log(2DH)+\log(2B)\}
             \right).                                               \tag{3}
\]
As before for a single fixed shift replace the \(B^2\) factor by one; for a fixed finite menu all its dependence is a constant. The second term can also be bounded by \(O(B^2D^2 H J^2)\) when \(2B<X\), \(H\le X/2\) and \(J\ge1\).

Only the baseline count changes. For fixed \(a/b\), Brun–Titchmarsh in each selected class bounds the number of possible primes \(X<p\le b(2X+H)/a\) by
\[
 \ll_{C,M}\frac{Xb}{a\varphi(b)\log X},
\]
because the upper limit divided by the modulus is at least \(X/D\). The reduced harmonic sum satisfies
\[
 \sum_{\substack{1\le a<b\\(a,b)=1}}\frac1a
 \ll \frac{\varphi(b)}b\log(2b).
\]
For example, inclusion-exclusion and \(\sum_{m\le y}1/m=\log y+\gamma+O(1/y)\) express it as
\[
 \frac{\varphi(b)}b
 \left(\log b+\gamma+\sum_{q\mid b}\frac{\log q}{q-1}\right)
 +O(2^{\omega(b)}/b).
\]
Replacing \(a<b\) by \(a\le b\) does not change this sum for \(b>1\). The prime sum in parentheses is \(O(\log(2b))\), and \(2^{\omega(b)}\le2\varphi(b)\), proving the bound. Summing the Brun–Titchmarsh estimate over \(a,b\) now costs only \(O(XD\log(2D)/\log X)\). The charged pairs are a subset of the earlier ones and the same marker bound remains valid, yielding (3).

In particular, for any fixed \(0\le\beta<1/2\) and \(B\le X^\beta\), take \(J\) of order \((X\log(2D)/(B^2D\log X))^{1/3}\). Then (3) is \(o(X)\) if
\[
 D\log(2D)=o(\log X),\qquad
 H=o\left(\frac{(X/B^2)^{1/3}(\log X)^{2/3}}
                     {D^{4/3}(\log(2D))^{2/3}}\right).
\]
Thus the permitted maximum denominator for such prescribed prime progressions improves to \(D=o(\log X/\log\log X)\), with the stated wider band trade-off. This applies, for example, to the base progressions in the [full directed anchor windows](factorial-general-directed-anchor-windows.md), but requires none of their additional small-prime sign prescriptions.

This is an unconditional density-one exclusion of the specified prime candidates, not every prime in the bands: allowing all reduced classes restores the prior denominator cost. No assertion about unrestricted isolated square owners follows.
