# Exact census of factorial collisions modulo prime squares through \(10^6\)

This is finite computational evidence related to shifted-factorial square divisors, not a proof of squarefree infinitude. For each prime \(p\le10^6\), compute the residues \(n!\bmod p^2\) for \(2\le n<p\). Let \(U_p\) count unordered pairs of distinct indices with equal residues.

The [standalone C++ census](../checks/factorial-p2-collision-census.cpp) uses exact unsigned 64-bit multiplication (all intermediate values are \(<10^{18}\)), a hash table with equality-tested probing, and linked lists to count all pairs within each fibre. A separate JavaScript implementation agreed on all aggregate counts up to 30,000. The extended run completed on December 21, 2026. The per-prime pair counts and the pair file were cross-checked.

| Prime range | Primes | Factorial indices | Unordered collisions |
|---|---:|---:|---:|
| ≤30,000 | 3,245 | 45,669,374 | 1,532 |
| 30,001–100,000 | 6,347 | 408,707,979 | 3,245 |
| 100,001–300,000 | 16,405 | 3,255,077,767 | 8,142 |
| 300,001–500,000 | 15,541 | 6,204,697,999 | 7,731 |
| 500,001–700,000 | 15,005 | 8,996,020,107 | 7,444 |
| 700,001–1,000,000 | 21,955 | 18,640,071,801 | 10,946 |
| **Total** | **78,498** | **37,550,245,027** | **39,040** |

Exactly one fibre of size three occurs: \(p=107\), residue \(6237\), at indices \(23,42,72\). No larger fibre occurs. Counts of primes with \(U_p=0,1,2,3,4,5,6\) are respectively \(47846,23574,5938,990,132,16,2\); none exceeds six. The counts of collision lags \((j-i)/p\) in successive tenth-width bins are \(7370,6708,6051,4917,4237,3583,2694,1933,1168,379\).

A purely descriptive independent-uniform-unit model gives expected total
\[
 \sum_{p\le10^6}\frac{\binom{p-2}{2}}{p(p-1)}
 =39243.9985004\ldots ,
\]
close to the observed total. This is not a justified probabilistic model for deterministic factorials and does not establish an asymptotic.

## Why the collision count matters, and what it cannot prove

Put \(C_p=2U_p\) (ordered off-diagonal collision excess). For a fixed nonzero shift \(c\), the number \(M_p\) of indices with \(p^2\mid n!+c,\ 2\le n<p\) satisfies \(M_p(M_p-1)\le C_p\), hence \(M_p\le1+\sqrt{C_p}\). Thus on a dyadic prime band \((P,2P]\),
\[
 \sum_{P<p\le2P}M_p\le \pi(2P)-\pi(P)+
 \sqrt{(\pi(2P)-\pi(P))\sum_{P<p\le2P}C_p}.
\]
In particular an unconditional estimate \(\sum C_p=o(P\log P)\) in every such band would give \(o(P)\) fixed-target square hits there, enough for a density-one exclusion for prime owners in any fixed linear-size band relative to \(n\). The finite data suggest much smaller collision counts, but this very strong asymptotic has not been proved. Even perfect injectivity leaves one possible target hit per prime and does not suffice for all superlinear prime heights.

## Reproducibility

Compile with `g++ -O3 -std=c++17 factorial-p2-collision-census.cpp -o census`. The scan writes `stats.csv` and `pairs.csv`. To reproduce the split run, run `./census 300000`, rename the two outputs, then `./census 1000000 300001`. The SHA-256 values of the resulting CSVs are:

- first stats: `d4c6f2930c4e3c19fb99f0f13585fbfa78061618def7810b9b6ea27fa454c558`
- second stats: `7c930e42e7b601f22b5ada543c036acff693d5ffcfa151fd90df110b09bf3af5`
- first pairs: `066e09a355f4f8c13e82a451d4834fa344a32bab89d5c208a3a214e0c165329d`
- second pairs: `dd5dc1884adc0b22508f703bb405a1ca6a072c09ae88009a49a8ab789f0359f1`

## Adjacent triple collisions: an exact resultant constraint

There is a structural restriction on triples with short gaps, valid even for arbitrary signs. For positive integers \(h,j\) and \(s,t\in\{-1,1\}\), the two polynomials
\[
 F(T)=\prod_{a=1}^h(T+a)-s,\qquad
 G(T)=\prod_{b=1}^j(T+h+b)-t
\]
have no common complex root. To prove this, set \(w=T+h\). If both products have absolute value one, some factor of each has absolute value at most one; thus \(w\) lies in disks of radius one about integers \(k\in[0,h-1]\) and \(-l\) with \(1\le l\le j\). The only possibility is \(k=0,l=1\): if \(k+l\ge3\) the disks are disjoint, and if \(k+l=2\) they are tangent at an integer at which one product is zero. Hence \(|w|\le1,\ |w+1|\le1,\ -1\le\Re w\le0\). The other factors give
\[
 |w|\le 1/(h-1)!,\qquad |w+1|\le1/(j-1)!.
\]
For \(h,j\ge3\) the triangle inequality forces equality throughout, possible only \(h=j=3,\ w=-1/2\), where the products do not have magnitude one. If \(h=1\) then \(w=\pm1\), impossible (outside the lens or a zero in the other block); \(j=1\) is symmetric. If \(h=2\) and \(s=-1\), the roots of \(w(w-1)=-1\) lie outside the lens. For \(s=1\), the only possible root is \(w=(1-\sqrt5)/2\); the absolute products \(\prod_{l=1}^j(w+l)\) are strictly increasing from \(j=1\), with \(j=2\) less than 1 and \(j=3\) greater than 1 (direct substitution), and so can never equal one. Reflecting \(w\mapsto-1-w\) handles \(j=2\). This proves coprimality.

Their integer resultant \(R_{h,j,s,t}\) is therefore nonzero, with
\[
 \log |R_{h,j,s,t}|\le hj\log(h+j+2)
\]
by the same root disks for each polynomial separately and the product formula for the resultant.

Now suppose \(p\) is prime and \(x,x+h,x+h+j\in[2,p-1]\) are three indices with factorial residues equal up to signs modulo \(p^2\); then \(F(x),G(x)\equiv0\bmod p^2\) for appropriate signs. In fact if there are \(k\) such distinct \(x\bmod p\) for fixed \(h,j,s,t\), then \(v_p(R_{h,j,s,t})\ge2k\). Indeed over \(\mathbb Z_p\) the Sylvester determinant is the determinant of the linear map \((U,V)\mapsto UF+VG\) to coefficient vectors of degree less than \(h+j\), with the usual degree bounds on \(U,V\). Evaluating at the distinct \(x\)'s gives a surjection onto \(\mathbb Z_p^k\): the Vandermonde minor on monomials \(1,T,\ldots,T^{k-1}\) is a unit. Here \(k\le\min(h,j)\) by the monic degrees modulo \(p\). The Sylvester image has all these evaluations divisible by \(p^2\), so its index is at least \(p^{2k}\).

Consequently the total number of signed triple collisions with first gap at most \(H\), second gap at most \(J\), and primes \(P<p\le2P\) is
\[
 \ll H^2J^2\,\frac{\log(H+J+2)}{\log P}.
\]
This follows by summing the logarithmic resultant heights over both gaps and the four sign pairs. In particular for \(H=J\le P^{1/4-\varepsilon}\) it is \(o(P)\) for every fixed \(\varepsilon>0\). This is an exact restriction on clusters of shared prime-square divisibility, not a bound on isolated fixed-target owners. Independent AI check passed.


## A nonrandom signed-collision component at lag four

The independent-unit heuristic in the unsigned census must **not** be extrapolated to opposite-residue collisions. There is an elementary deterministic component. The identity
\[
 (n+1)(n+2)(n+3)(n+4)+1=(n^2+5n+5)^2
\]
implies that for every \(p>11\),
\[
 (n+4)!\equiv -n!\pmod{p^2},\quad 2\le n\le p-5
 \ \Longleftrightarrow\ n^2+5n+5\equiv0\pmod p.
\]
For primes \(p\equiv1,4\bmod5\) there are exactly two such indices; otherwise none. The discriminant is 5, and the outside residue classes \(0,1,-1,-2,-3,-4\) cannot be roots for \(p>11\), by direct evaluation. The two roots have sum \(p-5\) and the signed pairs are disjoint (difference four between roots would force \(p\mid11\)). Furthermore \(0<n^2+5n+5<p^2\) on this physical index range, so the transfer factor has exact square valuation even when the prime-square opposite collision holds.

Thus the number of lag-four opposite pairs through primes at most \(P\) is \((1+o(1))\pi(P)\), by the prime number theorem in arithmetic progressions; the independent uniform unit prediction for this *single lag* would only be \(O(\log\log P)\).

The systematic pairs are usually locally isolated. No intermediate index \(n+k\), \(1\le k\le3\), can have residue \(\pm n!\bmod p^2\), since a one- or two-factor subproduct in one of the two pieces would have to be congruent to \(\pm1\), but is strictly between 1 and \(p^2-1\). For a further signed collision outside the pair with additional gap \(h\), the previous coprimality argument gives nonzero resultants against the fixed quadratic \(q(T)=T^2+5T+5\). Specifically these are norms in \(\mathbb Q(\sqrt5)\) of
\[
 \prod_{i=1}^{h}(\alpha+4+i)-s \quad\text{or}\quad
 \prod_{i=0}^{h-1}(\alpha-i)-s,\qquad
 \alpha=(-5+\sqrt5)/2,\quad s=\pm1 .
\]
Their logarithmic absolute values are \(2h\log h-2h+O(\log(h+2))\), by comparing each of the two conjugate products with \(h!\) (the constant shift produces \(O(\log(h+2))\) in the logarithm, and subtraction of the signed unit has negligible effect for large \(h\)); nonzero also follows from the coprimality of adjacent signed-product polynomials proved above. If an outside index has the signed residue, \(p\) must divide the corresponding norm. It follows that for every fixed \(\varepsilon>0\), no outside signed collision within \((1/2-\varepsilon)\log p/\log\log p\) of such a pair is possible for sufficiently large \(p\). Summing the norm heights over \(h\le H\), signs and the two sides gives at most \(O(H^2\log(H+2)/\log P)\) exceptional primes in a dyadic band \((P,2P]\); hence almost all split primes' systematic pairs are isolated through \(H=o(\sqrt{P/\log P})\).

For fixed signed targets there is a further reflection restriction. Write \(W_p=((p-1)!+1)/p\), and \(H_n=\sum_{i=1}^n1/i\bmod p\). Wilson reflection to depth two gives
\[
 n!(p-1-n)!\equiv(-1)^{n+1}(1+p(H_n-W_p))\pmod{p^2},
\]
by expanding the complementary product and using \(H_{p-1-n}=H_n\bmod p\). Reflection maps the lag-four signed pair to the other quadratic-root pair. If \(n!\equiv-c\bmod p^2\) for fixed \(c\ge2\), the reflected pair cannot also hit either target \(\pm c\) at \(p>c^2+1\), since even reduction modulo \(p\) would require \(c^2\equiv\pm1\bmod p\). For \(c=1\) the additional requirement for this reflected target is \(H_n\equiv W_p\bmod p\). This describes exact correlations among the four indices, not an exclusion of a fixed-target hit at the first pair. Independent AI mathematical check passed.


## Actual rows clearing the degenerate lag-four transfer

The special lag-four mechanism can be excluded at infinitely many actual factorial rows simultaneously in both directions, and in one direction on a quantitatively large set. This is a restricted shared-owner exclusion, separate from arbitrary singleton ownership.

Put \(q_+(x)=x^2+5x+5\), \(q_-(x)=x^2-3x+1=q_+(x-4)\). If \(p>n\) owns an opposite-sign square contact between \(n!\) and \((n+4)!\) or between \((n-4)!\) and \(n!\), and both factorial arguments are less than \(p\), then \(p\) must divide respectively \(q_+(n)\) or \(q_-(n)\). (An actual fixed nonzero shift of bounded size with \(p>n\) cannot have a companion argument at least \(p\).) Thus it is enough to find rows where these polynomial values have all prime factors at most \(n\).

**Simultaneous Pell construction.** There are infinitely many such rows. Start \(a=17,b=12,n=775\), satisfying
\[
 n=2q_+(a)+a=7q_-(b)+b .
\]
Writing \(U=7(4a+11)\), \(V=14b-20\), this is the Pell-type equation
\[
 U^2-14V^2=-847,\qquad (U,V)=(553,148)\text{ initially}.
\]
Multiply \(U+V\sqrt{14}\) repeatedly by a fixed positive power of the norm-one unit \(15+4\sqrt{14}\) preserving the seed vector modulo \(308\). Such a power exists since the unit's matrix has determinant 1; ten powers already suffice, as iteration of \((U,V)\mapsto(15U+56V,4U+15V)\bmod308\) from \((245,148)\) returns to \((245,148)\) after ten steps. These positive solutions tend to infinity and preserve \(a\equiv17\bmod11\), \(b\equiv12\bmod11\) and the integrality of \(a,b\). The two quadratic definitions of \(n\) remain equal.

At each row we have the exact factorizations
\[
 q_+(n)=q_+(a)\,[2n+2a+11],\qquad
 q_-(n)=q_-(b)\,[7n+7b-20].
\]
Both bracketed factors are divisible by 11 (their initial values are 1595 and 5489, and the congruences persist). The first factor in each product is less than \(n\) by construction. The bracket quotients after division by 11 are asymptotic to \(2n/11\) and \(7n/11\), respectively, and hence also less than \(n\) eventually. Both polynomial values are therefore \(n\)-smooth. The resulting rows satisfy the claimed simultaneous clearance. They grow geometrically, giving at least a constant times \(\log X\) rows up to \(X\), for all sufficiently large \(X\). This construction is wholly independent of any smooth-value heuristic.

**Many outgoing-clear rows (standard smooth-quadratic input).** In fact [Teräväinen, *On the Liouville function at polynomial arguments*, Proposition 2.10](https://preprint.press.jhu.edu/ajm/sites/default/files/AJM-teravainen-FINAL.pdf), adapting Harman, proves that every integral quadratic with positive leading coefficient takes (n)-smooth values on a set of positive lower density (even in fixed progressions). It directly gives such a density of rows for each of the outgoing and incoming directions separately. Intersection is not automatic; the simultaneous construction above addresses that distinction. For completeness an alternative weaker elementary-divisor localization argument gives the following bound using the Dartyge–Martin–Tenenbaum moment estimate: for every fixed \(\beta>\log4-1\), at least \(\gg_\beta X/(\log X)^\beta\) rows \(n\le X\) have \(q_+(n)\) \(n\)-smooth. This is a relative-smoothness version of the polynomial-divisor method of [Dartyge–Martin–Tenenbaum, *Polynomial values free of large prime factors* (2001), equation (2.12)](https://personal.math.ubc.ca/~gerg/papers/downloads/PVFLPF.pdf).

Let \(\rho(d)\) count roots of \(q_+\bmod d\). Its Dirichlet series is \(\zeta(s)L(s,\chi_5)/\zeta(2s)\) by the local root counts (including one root mod 5 and none mod 25). The elementary divisor hyperbola estimate for \(1*\chi_5\) followed by the square-divisor Möbius convolution gives \(\sum_{d\le X}\rho(d)\sim C X\) with \(C>0\), and partial summation gives \(\sum_{d\le Y}\rho(d)/d\ll\log(2Y)\). In particular the root mass over \(X/2<d\le X\) is \(\gg X\).

Discard \(d\) with prime factor \(p>X^{1-\epsilon}\) for small fixed \(0<\epsilon<1/2\). Write \(d=bp\), \(b\le X^\epsilon\), \(p\nmid b\). The root count is at most \(2\rho(b)\), and the prime number theorem upper bound gives total discarded mass
\[
 \ll \frac{X}{\log X}\sum_{b\le X^\epsilon}\frac{\rho(b)}b
 \ll \epsilon X+\frac{X}{\log X}.
\]
Choosing \(\epsilon\) small preserves \(\gg X\) root mass. For each surviving \(d\), the roots \(n\bmod d\) are paired by \(n\mapsto d-5-n\); the few excluded boundary residues have fixed nonzero polynomial values, and a self-pair would force \(d\mid 5\). Take the smaller member \(0<n\le(d-5)/2\) of each pair. Discard \(n<X^{1-\epsilon/2}\); this removes \(o(X)\) incidences because a fixed \(n\) has at most \(\tau(q_+(n))=X^{o(1)}\) divisors. For the remaining incidences every prime dividing \(d\) is less than \(n\), and \(q_+(n)/d\le n/2+O(1)<n\). Thus every row represented among these incidences is \(n\)-smooth.

Let \(T(n)\) count remaining divisors \(d\in(X/2,X]\) for row \(n\). Then \(\sum_{n\le X}T(n)\gg X\) and \(T(n)\le\Delta(q_+(n))\), the Erdős–Hooley divisor concentration function (the interval has logarithmic width less than one). The Dartyge–Martin–Tenenbaum moment bound (2.12) for one irreducible polynomial gives
\[
 \sum_{n\le X}\Delta(q_+(n))^t\ll X(\log X)^{2^t-t-1+o(1)}
 \quad(t\ge1\text{ fixed}).
\]
For \(\beta>\log4-1\), choose \(t>1\) close enough to one that \(2^t-t-1<\beta(t-1)\). The contribution from \(T(n)>(\log X)^\beta\) is then \(o(X)\). Hence at least \(\gg_\beta X/(\log X)^\beta\) distinct rows survive, as claimed. This counts actual factorial rows on which one specific shared-square mechanism cannot occur; it does not prove that their factorial shifts are squarefree.


**Positive density of both-direction clearance for all positive shifts in a growing menu.** There is a set of rows of positive lower natural density on which neither incoming nor outgoing degenerate lag-four opposite-shift square ownership is possible for *any* integer shift \(1\le c\le n^2/2\) at once. In particular this holds jointly for every fixed finite positive menu. This follows by a capacity count, without needing simultaneous smoothness of the two polynomial values on the same row. Each source index \(a\) has at most one prime \(p>a+4\) dividing \(q_+(a)\), since \(q_+(a)<(a+3)^2\). Such an edge between \(a,a+4\) can account for at most one endpoint-target pair with \(p^2\mid n!+c\), \(0<c\le n^2/2\). At a single endpoint the eligible positive targets differ by less than \(p^2\); at opposite endpoints the residues are opposite and two eligible positive targets would have a sum at most \((a^2+(a+4)^2)/2=a^2+4a+8<p^2\), an impossibility. Therefore the number of rows \(n\le X\) having any such edge as an owner for even one eligible positive shift is at most the number of source indices \(a\le X\) with a prime divisor \(p>a+4\) of \(q_+(a)\), up to finitely many small exceptions. Teräväinen's property S for \(q_+\) gives positive lower density of \(a\)-smooth values, and all these sources have no such edge. This proves the claimed positive density of jointly clean rows for this special mechanism. The simultaneous Pell construction directly excludes both directions for either sign, independent of how large the target is.

**Other fixed targets inside either systematic block.** For fixed positive \(c,d\), if one lag-four source endpoint hits the signed target of magnitude \(c\), no interior point of either four-step block can hit a target of magnitude \(d\) for sufficiently large \(p\). Indeed, at a root \(T\) of \(q_+\bmod p\), the successive multiplicative factors \(P_j(T)=\prod_{i=1}^j(T+i)\) have residues
\[
 P_0=1,\quad P_1=P_3=T+1,\quad P_2=-2T-3,\quad P_4=-1.
\]
The two nonconstant expressions satisfy respectively \(z^2+3z+1=0\) and \(z^2-4z-1=0\). An interior hit in the same block would require \(z\equiv\pm d/c\bmod p\), and one in the reflected block would require \(z\equiv\pm cd\bmod p\), by the Wilson reflection formula. Clearing fixed denominators, each congruence is confined to prime divisors of one of finitely many nonzero integer evaluations of these quadratics (their discriminants are nonsquares, hence no rational roots). At reflected endpoints the only fixed positive magnitudes not ruled out by this modulo-\(p\) argument have \(c=d=1\), with the harmonic/Wilson condition at depth two as above. Finally the depths of the two opposite-shift owners cannot both exceed two: if \(p^2\mid n!+c\) and \(p^2\mid(n+4)!-c\), their sum is \(q_+(n)^2 n!\), whose valuation at the physical prime \(p>n+4\) is exactly 2. These statements control the capacity of the degenerate cluster, but do not constrain isolated owners unconnected to it.


## A prime-dependent corridor with density-one fixed-target clearance

We can exclude more than the exact lag-four source on almost all rows: fix \(C\ge1\) and \(\varepsilon>0\). Outside \(o(X)\) rows \(X\le n\le2X\), there is no owner \(p^2\mid n!+c\) for \(c\in\{1,2,3\}\), with \(n<p\le CX\), at distance at most \(p^{1/3-\varepsilon}\) from either physical root \(r\in[2,p-5]\) of \(q_+(r)\equiv0\bmod p\). Here distance is ordinary integer distance, with no wrapping. Although these corridors depend on the prime (not a fixed rational slope), this is still only a restricted singleton exclusion.

Let \(P<p\le2P\) and use width \(H\le P^{1/3-\varepsilon}\) (constant multiples harmless). Consider all fixed-menu hits in the neighborhood of one root \(r\), at indices \(r+a\) for \(|a|\le H,\ 2\le r+a<p\). Two distinct hits \(r+a<r+b\), with targets \(c,d\in\{1,2,3\}\), require
\[
 c\prod_{i=a+1}^{b}(r+i)\equiv d\pmod{p^2}.
 \tag{*}
\]
In the quadratic field let \(\alpha_1=(-5+\sqrt5)/2,\ \alpha_2=(-5-\sqrt5)/2\). The ratios
\[
 \frac{|\alpha_1+i|}{|\alpha_2+i|}
\]
are strictly below 1 for integers \(i\le2\), strictly above 1 for integers \(i\ge3\), and reciprocal for the paired indices \(i,5-i\). Hence the two conjugates of a contiguous product \(\prod_{i=a+1}^{b}(\alpha+i)\) can have equal absolute values only if \(a+b=4\): pair the terms symmetrically as far as possible; if there is an unmatched tail it is entirely on one side of the center and has strictly nonunit ratio. In the symmetric case the product is rational, since each paired factor is
\[
 (\alpha+i)(\alpha+5-i)=i(5-i)-5.
\]
The length-two symmetric product is 1, the length-four product is \(-1\), and longer symmetric products have magnitude at least 5. Therefore the only rational equality with \(d/c>0\) in this menu is the length-two case \(a=1,b=3,c=d\). But there the actual product is \((r+2)(r+3)=q_+(r)+1\) and \(q_+(r)\) has exact valuation one at \(p\); thus (*) is impossible.

In every other case the integer norm
\[
 R_{a,b,c,d}=\operatorname{Norm}_{\mathbb Q(\sqrt5)/\mathbb Q}
       \left(c\prod_{i=a+1}^{b}(\alpha+i)-d\right)
\]
is nonzero, with \(\log|R_{a,b,c,d}|\ll H\log(H+2)\), and (*) implies \(p\mid R_{a,b,c,d}\). Summing the possible prime divisors in the dyadic band over \(O(H^2)\) offset pairs and the fixed menu bounds the total pair contacts by \(O(H^3\log(H+2)/\log P)\) (each prime has at most two roots). Each root neighborhood therefore contributes at most one hit plus its number of pairs. The total number of prime-root-hit incidences is at most
\[
 2(\pi(2P)-\pi(P))+O\!\left(H^3\frac{\log(H+2)}{\log P}\right)=o(P).
\]
There are only a bounded number of dyadic prime bands intersecting \(X<p\le CX\), so the claimed density-one corridor exclusion follows. This uses the quadratic-root transfer algebra at variable roots and differs from a statement solely about the exact degenerate lag-four pairs. The proof has been independently checked within the AI research process.


### All monic quadratic-root corridors, with a stronger logarithmic width

For one fixed positive target \(c\), the density-one corridor exclusion extends to every fixed monic irreducible integer quadratic \(Q(T)=T^2+BT+C_1\), whether real or imaginary. In a linear prime band \(P<p\le2P\), use the ordinary representatives \(0\le r<p\) of its roots modulo \(p\). The number of fixed-target square hits of indices \(2\le n<p\) at distance at most \(H\) from these roots is
\[
 \ll_Q P/\log P + H P^{2/3}/(\log P)^{2/3}
 \qquad(1\le H\le P).
 \tag{**}
\]
In particular \(H=o(P^{1/3}(\log P)^{2/3})\) suffices for density-one clearance of this prime-dependent corridor when \(n,p\) are comparable. A finite union of fixed quadratics has the same conclusion.

Here is the rational-resonance check needed to replace the specific quadratic used above. Suppose \(\alpha_1>\alpha_2\) are real irrational conjugate roots of \(Q\). The squared magnitude difference of \(\alpha_1+i,\alpha_2+i\) is \((\alpha_1-\alpha_2)(2i-B)\); the ratios of magnitudes are reciprocal under \(i\mapsto B-i\). A contiguous product can equal the rational number \(+1\) only if the indices are symmetric around \(B/2\), by pairing all terms possible and noting that any unpaired tail lies on one side. In an odd-length symmetric interval the middle factor has opposite conjugates, ruling out rationality. In an even-length symmetric interval each pair has product \(i(B-i)-C_1\). These are distinct nonzero integers as the pair index varies down one half. For their product to equal \(+1\), all must have magnitude one, so at most two pairs occur; two distinct values \(1,-1\) give product \(-1\), hence only one pair with value \(+1\) is possible. This exceptional adjacent length-two transfer satisfies \(P_2(T)-1=Q(T)\) exactly. For fixed \(Q\), if \(p\mid Q(r)\), \(0\le r<p\), then \(p^2\nmid Q(r)\) for all sufficiently large \(p\): \(Q(r)\ne0\), it is between \(-p^2\) and \(2p^2\), and \(Q(r)=p^2\) would give \((2r+B-2p)(2r+B+2p)=B^2-4C_1\), a nonzero fixed integer with only finitely many factorizations. Thus that exceptional transfer cannot be an actual equal-target square collision. For imaginary conjugate roots, \(|\alpha+i|^2=Q(-i)\) is a positive integer. Product \(+1\) would require every such norm to equal 1, hence at most two factors. One factor is irrational, and two consecutive \(Q(-i)=1\) imply \(Q(T)=(T+i)(T+i+1)+1\), so their product is \(-1\), not \(+1\). There is no resonance in this case.

For the quantitative count, restrict first to pairs of hits in one root neighborhood with lag at most \(L\le O(H)\). The nonzero integer norms above have logarithmic height \(O_Q(L\log(H+2))\) (or use the actual lag \(\ell\) in place of \(L\)). There are \(O(HL)\) offset pairs. Counting their prime divisors as before gives total short pair count \(\ll_Q H L^2\log(H+2)/\log P\). If a neighborhood has \(s\ge M_0\ge2\) hits, at least a constant times \(s\) successive gaps are at most \(L=\lceil8H/M_0\rceil\) since their total span is at most \(2H\). Hence the contribution of all neighborhoods with \(s\ge M_0\) is \(O_Q(H^3/M_0^2)\) for \(2\le M_0\le O(H)\). Smaller neighborhoods contribute \(O(M_0P/\log P)\). Choosing \(M_0\) of order \(\max(2,H(\log P/P)^{1/3})\) gives (**). Bounds for small \(H\) follow directly from the small-neighborhood count or the same pair estimate.

The result remains valid for a slow-growing menu of quadratics: for all irreducible monic \(Q\) with \(|B|,|C_1|\le R=(\log P)^\kappa\), fixed \(0<\kappa<1/2\), the union of root neighborhoods of width \(H\le P^{1/3-\varepsilon}\) contains only \(o(P)\) hits of the same fixed target. To see the uniformity, allow the exceptional resonant length-two pair even when \(Q\) varies (there is at most one such pair per root neighborhood, so it costs a constant and does not affect the short-gap bound for \(s\ge4\)). The remaining integer norms have log height \(O(\ell\log P)\) at offsets of magnitude \(\le P\), uniformly in the stated coefficient range. Thus (**) holds with a universal constant (adjust \(M_0\) to at least four); multiplying by \(O(R^2)\) still gives \(o(P)\) for the stated \(H,\kappa\). More generally \(H=o(P^{1/3}(\log P)^{2/3}/R^2)\) suffices in this menu. These are restrictions around algebraic anchor sets for actual singleton square owners, not a covering of arbitrary intermediate primes.


### General algebraic-root corridors (supersedes the quadratic restriction)

The same count in (**) in fact holds for **any fixed nonconstant integer polynomial \(Q\)**, with a fixed finite menu of nonzero integral target magnitudes (or signed targets). Consequently the density-one conclusion in linear prime bands, with width \(o(P^{1/3}(\log P)^{2/3})\), applies to every finite family of fixed algebraic-root corridors. We give the general argument, which does not require quadratic symmetry.

For each complex root \(\alpha\) of \(Q\), only finitely many integer intervals \([a+1,b]\) can have \(\prod_{i=a+1}^b(\alpha+i)\) equal to one of the finitely many fixed nonzero target ratios. Indeed, intervals containing a zero factor cannot do so. Else the bounded core factors with \(|\alpha+i|<2\) have a fixed positive nonzero minimum product, while all other factors have magnitude at least 2. The length must be bounded, and some factor must have bounded magnitude, hence both offsets are bounded. Remove these finitely many resonant offset pairs from the pair count.

For every other pair, the resultant of \(Q(T)\) and \(c\prod_{i=a+1}^b(T+i)-d\) is a nonzero integer, and has logarithmic height \(\ll_{Q,c,d}(b-a)\log(H+2)\) by its product over the bounded complex roots (including the leading coefficient factor if \(Q\) is not monic). An actual pair of square hits at offsets \(a,b\) from a root \(r\bmod p\) implies \(p\) divides this resultant. Outside finitely many primes dividing the content, each prime has at most \(\deg Q\) roots. Thus the nonresonant short-pair bound remains \(O_{Q,C}(HL^2\log(H+2)/\log P)\). For a neighborhood with at least \(M_0\) hits, take \(M_0\) larger than four times the fixed number of resonant pairs plus four; even after deleting all such pairs a constant fraction of its successive pairs have length at most \(\lceil8H/M_0\rceil\). The preceding threshold argument is unchanged, establishing (**).

There is also a uniform version over all nonconstant integer polynomials of degree at most a fixed \(D\) and coefficient magnitudes at most \(R=(\log P)^\kappa\), \(\kappa<1/(D+1)\). For a root \(\alpha\), Cauchy's bound gives \(|\alpha|=O_D(R)\); any nonzero factor \(|\alpha+i|<1\) is \(\gg_D R^{-O_D(1)}\) by evaluating its defining integer polynomial at \(-i\) (first remove any integer-root factor at \(-i\), whose coefficients remain \(R^{O_D(1)}\)). At most two integers can give such a magnitude. Therefore a resonant interval has length \(O_{D,C}(\log(R+2))\) and touches one of \(O_C(1)\) integers within bounded distance of \(\alpha\); at most \(O_{D,C}((\log(R+2))^2)\) pairs per polynomial are resonant. The nonresonant resultant log heights are uniformly \(O_{D,C}(\ell\log P)\) at lag \(\ell\) and offsets bounded by \(H\le P\). In the threshold count choose \(M_0\) also at least a sufficiently large constant times \((\log(R+2))^2\); this gives uniform per-polynomial bound
\[
 O_{D,C}\!\left(\frac{P(\log(R+2))^2}{\log P}
          +\frac{H P^{2/3}}{(\log P)^{2/3}}\right).
\]
There are \(O_D(R^{D+1})\) polynomials, whose reductions are nonzero since \(R<p\). Hence \(H=P^{1/3-\varepsilon}\) for fixed \(\varepsilon>0\) still gives \(o(P)\) total hits around *all* these algebraic-root corridors at once. This broadens an unconditional actual restricted singleton exclusion; no claim that arbitrary prime-square owners lie in such a corridor.
