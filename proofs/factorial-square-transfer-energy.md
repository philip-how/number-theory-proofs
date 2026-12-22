# Square-depth factorial transfer collisions: an off-reflection criterion and finite census

AI-assisted proof note, 22 December 2026. Let \(p\) be an odd prime and use valid integer starts \(0\le x<x+k<p\) for
\[
 P_k(x)=\prod_{j=1}^{k}(x+j).
\]
(The start \(x=0\) is permitted.) All congruences at square depth are modulo \(p^2\). These statements concern equal ratios of actual factorials. They do not control the appearance of a single prescribed factorial residue modulo \(p^2\).

## 1. A sufficient off-reflection energy criterion

Define
\[
 T_p^{\rm off}=\sum_{k=1}^{p-1}
 \#\{0\le x<y,\ y+k<p: P_k(x)\equiv P_k(y)\pmod{p^2},\
                         x+y+k+1\ne p\}.
\]
If \(m_p\) denotes the number of distinct factorial residues \(0!,1!,\ldots,(p-1)!\bmod p^2\), then
\[
 m_p\gg\frac{p}{1+\sqrt{T_p^{\rm off}/p}}.                       \tag{1}
\]
Indeed, let \(S_h\) be the starts with \(P_h(x)\equiv1\bmod p^2\), and \(J=\sum_h |S_h|\) the total number of unordered equal-factorial pairs. Distinct \(x,x+k\in S_h\) satisfy
\[
 P_h(x+k)P_k(x)=P_h(x)P_k(x+h),
\]
so \(P_k(x)=P_k(x+h)\bmod p^2\). For given \(k\), this assigns the pair injectively to the transfer collision \((x,x+h)\). If it lands on the reflection line, then \(x+k=p-h-1-x\), so each start in \(S_h\) has at most one such partner. All reflection pairs therefore account for at most \(J/2\). Consequently
\[
 \sum_h\binom{|S_h|}{2}\le T_p^{\rm off}+J/2,\qquad
 J^2/(2p)\le T_p^{\rm off}+J.
\]
Solving gives \(J\ll p+\sqrt{p T_p^{\rm off}}\); the factorial multiplicity sum of squares is \(p+2J\), which proves (1) by Cauchy–Schwarz.

For a precise sufficient condition for divergence of the [factorial-image series](factorial-image-inverse-gap-criterion.md), put \(H(X)=\sum_{p\le X}1/p\). It suffices to prove
\[
 \sum_{p\le X}T_p^{\rm off}/p^2=O(H(X)^3).                     \tag{2}
\]
To see this, group primes in blocks in which the cumulative reciprocal sum doubles from \(H\) to \(2H\); endpoint discretization has negligible effect. Each block has reciprocal weight \(\asymp H\), and by (2) the weighted mean of \(T_p^{\rm off}/p\) is \(O(H^2)\). Markov's inequality leaves a fixed positive fraction of the reciprocal weight where \(T_p^{\rm off}/p\ll H^2\). There (1) gives \(m_p/p\gg 1/H\). Thus every sufficiently large block contributes \(\gg1\) to \(\sum m_p/p^2\), proving divergence. In particular a uniform bound \(T_p^{\rm off}=O(p(\log\log p)^2)\), or a comparable dyadic mean bound, suffices.

Condition (2) is **not proved here**. The advantage of the criterion is that every reflected transfer can be discarded entirely, rather than estimating harmonic collisions on those lines. It relates to the internal all-good shift criterion; it is not itself a fixed-shift squarefree-infinitude proof.

## 2. An unconditional one-label energy estimate

Choose \(M\) distinct positive lags \(h<p\), with an arbitrary unit target \(u_h\bmod p\) (or modulo \(p^2\)) and an arbitrary interval of at most \(L\le p\) valid starts for each lag. Let \(S_h\) now denote the starts satisfying \(P_h(x)=u_h\) at the chosen precision. Uniformly,
\[
                   \sum_h |S_h|\ll M+(ML)^{4/5}.             \tag{3}
\]
In the unrestricted full range this is \(O(p^{8/5})\) for *arbitrarily lag-dependent targets*. For a single fixed ratio target, the stronger \(O(p^{3/2})\) bound follows by Cauchy–Schwarz from the ordinary factorial collision bound of Garaev, Luca and Shparlinski, [*Exponential Sums and Congruences with Factorials*, Theorem 1](https://arxiv.org/pdf/math/0403424), and holds at square depth by reduction. Thus (3) is a uniform varying-target result, not an improvement of the classical fixed-target bound. It does not improve the stronger graph-based lower bound on the number of different residues modulo \(p^2\). The distinct result for two prescribed labels, with harmonic differences included, is \(O(p^{3/2})\), proved in the [joint-fibre note](factorial-harmonic-joint-fibres.md#a-uniform-two-label-energy-bound-without-averaging-over-primes).

We use an elementary polynomial-field fact. Over the algebraic closure \(K\) of \(\mathbb F_p\), for any distinct \(1\le a<b<p\), the two off-diagonal divided differences
\[
 \frac{P_a(Y)-P_a(X)}{Y-X},\quad
 \frac{P_b(Y)-P_b(X)}{Y-X}
\]
have no common component. If they did, the component's generic coordinates \(x\ne y\) would be transcendental, since the first polynomial is monic in \(Y\) and symmetric up to sign. The subfield \(E=K(P_a(x),P_b(x))\) of \(K(x)\) would have to be proper: otherwise a rational expression recovering \(x\) from these two values also recovers \(y\), contradiction. By Lüroth's theorem \(E=K(Q(x))\). The pole of \(P_a(x)\) on the \(x\)-line is only infinity, so the corresponding place of \(E\) has only infinity above it. Choose the rational generator \(Q\) to have its unique pole at that place; then \(Q(x)\) is polynomial and both \(P_a(x),P_b(x)\) are polynomials in \(Q(x)\). Normalize \(Q\) monic of degree \(d>1\). Its degree divides \(a,b\). In a monic composition \(P_a=A(Q)\) the coefficient of \(x^{a-1}\) comes only from \(Q^{a/d}\) because \(d>1\). It is therefore \((a/d)c\), where \(c=[x^{d-1}]Q\). But the rising product has coefficient \(a(a+1)/2\). This gives \(c/d=(a+1)/2\bmod p\), and the corresponding identity for \(b\) is impossible. Bézout proves that there are \(O(ab)\) off-diagonal pairs solving both equalities, also in the finite field.

Now three distinct starts \(x,x+a,x+b\) in the same \(S_h\), \(1\le a<b\), give precisely these two polynomial equalities at \((x,x+h)\), after using the transfer identity and reducing modulo \(p\). For \(a,b\le K_0\) there are \(O(K_0^4)\) such triples in total across lags. In fact for each \(a,b\) the off-diagonal point determines \(x,h\) uniquely in their physical ranges, even if the targets differ by lag. Partition the allowed intervals separately into bins of at most \(K_0\) consecutive starts; the total bin count \(B\ll ML/K_0\) for \(1\le K_0\le L\). If \(J>4B\), bins containing at least three points contain at least \(J/2\) points, and the number of their triples is \(\gg J^3/B^2\) by convexity. Otherwise \(J\ll B\). Combining,
\[
 J\ll ML/K_0+(ML)^{2/3}K_0^{2/3}.
\]
Choose \(K_0\asymp(ML)^{1/5}\) if \(M\le L^4\), otherwise \(K_0=L\). This proves (3).

## 3. Exact near-reflection and endpoint restrictions at square depth

The only affine components of \(P_k(Y)-P_k(X)\) over the algebraic closure of \(\mathbb F_p\), for \(2\le k\le p-2\), are the diagonal and, for even \(k\), the reflection \(Y=-k-1-X\). Indeed, a nonvertical and nonhorizontal line gives an affine permutation of the \(k\) consecutive roots of \(P_k\). Its slope and intercept are in \(\mathbb F_p\) by considering two distinct roots. For a consecutive cyclic interval \(I\) of length \(k\), \(|I\cap(I+a)|=k-1\) for nonzero \(a\) exactly at \(a=\pm1\) (both \(k\) and its complement have length at least two). An affine permutation preserves these intersections, forcing slope \(\pm1\); the sum of the roots then gives the stated intercepts. The reflection preserves the monic polynomial only for even \(k\). Vertical and horizontal lines cannot be components by monicity.

For a genuine reflected pair \(y=p-k-1-x\), expansion of the \(k\) factors gives
\[
 P_k(y)\equiv(-1)^k P_k(x)
           \left(1-p\sum_{j=1}^k (x+j)^{-1}\right)\pmod{p^2}.
\]
Thus equality at square depth is impossible for odd \(k\), and for even \(k\) it forces \(P_k'(x)=0\bmod p\), at most \(k-1\) starts. More generally within the near-reflection strip \(|x+y+k+1-p|\le S<p\), the total number of square-depth equalities is \(O(k+S^2)\) for each \(k\). For offset \(s=x+y+k+1-p\ne0\), use \(P_k(y)=(-1)^kP_k(x-s)\bmod p\), then telescope the transfer identity. For \(s>0\), writing \(w=x-s\) gives
\[
 P_s(w+k)=(-1)^k P_s(w)\pmod p.
\]
Its degree is at most \(s\), and it is nonzero: for odd \(k\) the leading coefficient is twice that of \(P_s\), while for even \(k\) the degree-\((s-1)\) coefficient is \(sk\not\equiv0\bmod p\). Negative \(s\) follows by reversing the shift. Summing these root bounds and adding the central strip proves the assertion.

At the opposite extreme, write \(k=p-1-t\). For valid starts \(x\in[0,t]\), Wilson's identity gives
\[
 P_k(x)\equiv(-1)^{t-x+1}\binom tx/(t!)\pmod p .
\]
The signed binomials are distinct as ordinary integers except for reflected starts \(y=t-x\) of the same parity. For \(t\le(1-\epsilon)\log p\) with fixed \(\epsilon>0\), their differences have magnitude less than \(p\). In the reflected case, a square-depth equality would require \(H_{x+k}=H_x\bmod p\). Since \(H_{p-1-j}=H_j\bmod p\), this is \(H_y=H_x\bmod p\). The rational difference is nonzero, has denominator dividing \(\operatorname{lcm}(1,\ldots,t)\), and numerator at most \(t\operatorname{lcm}(1,\ldots,t)\). The prime number theorem gives \(\log\operatorname{lcm}(1,\ldots,t)=(1+o(1))t\), so this numerator is less than \(p\) throughout the indicated range for large \(p\). Thus all the longest transfers \(k\ge p-1-(1-\epsilon)\log p\) are injective on their valid starts at square depth.

There is a wider simultaneous endpoint range for almost all primes. For \(p\in[P,2P]\) and every \(t\le T<P\), multiply the nonzero signed binomial differences for all pairs, omitting equalities as integers. Each factor has logarithmic size \(O(t+1)\), and their total logarithmic height for all \(t\le T\) is \(O(T^4)\). For the reflected equalities, multiply instead the nonzero harmonic numerators; their total log height is \(O(T^3)\), since there are \(O(t)\) such pairs per \(t\). A prime with any square-depth collision among the top \(T+1\) transfer lengths must divide one of these fixed integers. Therefore there are \(O(T^4/\log P)\) such primes in \([P,2P]\). In particular, for any fixed \(\delta<1/4\), at density one of primes all transfer lengths \(k=p-1-t\) with \(0\le t\le p^\delta\) are injective at square depth (using \(T=(2P)^\delta\) in the dyadic estimate).

## 4. Small transfer lengths

For \(k=1,2\), no distinct physical starts collide modulo \(p^2\). For \(k=2\) the difference divided by \(y-x\) is \(x+y+3\), a positive integer less than \(2p<p^2\).

For \(k=3\), put \(u=x+2,v=y+2\); then \(P_3(x)=u^3-u\). An equality forces \(u^2+uv+v^2-1\equiv0\bmod p^2\), since \(0<y-x<p\). This expression is between zero and \(3p^2\), so \(u^2+uv+v^2=j p^2+1\), \(j=1,2\). The case \(j=1\) is impossible modulo three for \(p\ne3\). The remaining equation is a norm in the Eisenstein integers, so the divisor bound and unique factorization there give \(O_\epsilon(p^\epsilon)\) such starts for any fixed \(\epsilon>0\).

For \(k=4\), put \(u=2x+5,v=2y+5\), so
\[
 16P_4(x)=(u^2-1)(u^2-9).
\]
Their difference is \((v-u)(v+u)(v^2+u^2-10)\). Since \(p\nmid(v-u)\), if \(p\nmid(v+u)\) then \(p^2\mid v^2+u^2-10\). This last expression is positive, less than \(8p^2\), and divisible by eight since \(u,v\) are odd. It cannot be a multiple of both eight and \(p^2\). Hence \(v+u=2p\), a reflected pair, and \(u^2\equiv5\bmod p\). There are at most two possible starts modulo \(p\) satisfying this. Thus the off-reflection energy has no length-four contribution at all.

These small- and long-length exclusions are rigorous but bound only a tiny proportion of all lengths; a global near-linear estimate (2) remains missing.

## 5. Finite evidence

The exact [Node.js checker](../checks/factorial-square-transfer-energy.cjs) counts all pairs for each length, with reflection counted exactly rather than inferred from signs. The primes below are a small deterministic sample, not a random sample. A second independent calculation matched the rows for primes 251, 509, 1021, 2039, 4093 and 8191. Integer products are below \(p^3<2^{53}\) throughout, so JavaScript integer arithmetic is exact.

| p | All transfers | Reflected | Off-reflection | Actual equal factorial pairs |
|---:|---:|---:|---:|---:|
| 101 | 18 | 8 | 10 | 2 |
| 251 | 64 | 34 | 30 | 1 |
| 503 | 152 | 72 | 80 | 1 |
| 509 | 146 | 64 | 82 | 1 |
| 1009 | 280 | 116 | 164 | 1 |
| 1021 | 270 | 102 | 168 | 1 |
| 2003 | 571 | 269 | 302 | 1 |
| 2039 | 614 | 270 | 344 | 2 |
| 3001 | 835 | 325 | 510 | 2 |
| 4001 | 1122 | 518 | 604 | 1 |
| 4093 | 1164 | 502 | 662 | 1 |
| 5003 | 1525 | 683 | 842 | 2 |
| 7001 | 2115 | 866 | 1249 | 1 |
| 8191 | 2398 | 1102 | 1296 | 1 |
| 10007 | 2973 | 1223 | 1750 | 3 |

The off-reflection ratios are consistent with linear growth near \(p/6\); for independent uniformly random unit labels at each transfer length the total number of candidate unordered pairs divided by \(p(p-1)\) is \((p-2)/6\), before discarding the reflection candidates (whose contribution to this random benchmark is \(O(1)\)). That is merely a reference heuristic, not a bound on these structured products. The finite calculation and criterion (1) identify a concrete next target; they do not prove (2).


### Two further short-length and distribution consequences

The Eisenstein obstruction for length three actually gives \(N_3(p)=0\) on a density-one set of primes. A norm of an Eisenstein integer has even valuation at every rational prime \(q\equiv2\bmod3\). For each auxiliary prime \(q\equiv11,17\bmod24\), the congruence \(2p^2+1=0\bmod q\) has two nonzero roots (since \((-2/q)=1\)); each has a unique lift modulo \(q^2\). Thus the forbidden condition \(v_q(2p^2+1)=1\) occupies \(2(q-1)\) of the \(q(q-1)\) reduced classes modulo \(q^2\). For any finite bank of these auxiliary primes, CRT and the prime number theorem in the resulting fixed progression bound the upper relative prime density allowing a norm by \(\prod_q(1-2/q)\). Letting the finite bank grow makes this product tend to zero by divergence of the reciprocal prime sums in these two progressions. For length four, the exact count of all unordered pairs is \(\mathbf 1_{(5/p)=1}\) for \(p>5\): among the two roots of \(U^2=5\bmod p\) exactly one representative \(0<U<p\) is odd; it cannot equal 1 or 3, so it and \(2p-U\) give precisely the valid reflected pair. There are no off-reflection pairs.

For the general one-label estimate (3), let \(C_h=|S_h|\) in a full start range, with a chosen target per lag. Selecting only the lags with \(C_h\ge t\) gives
\[
 \#\{h:C_h\ge t\}\ll\min(p,p^4/t^5)
\]
for sufficiently large absolute \(t\). Consequently \(\sum_h C_h^j\ll_j p^{1+3j/5}\) for \(1\le j<5\), with \(\ll p^4\log p\) at \(j=5\). The analogous two-label estimate gives tail \(\min(p,p^3/t^4)\) and moments \(O_j(p^{1+j/2})\) for \(1\le j<4\). These are direct consequences of the arbitrary-lag bounds, not a solution of the off-reflection energy conjecture.


### Two-sided truncated criterion

One need not estimate the transfer energy at all lags. For \(1\le H,K\le p\) let \(T_p^{\rm off}(K,H)\) count the rectangles in §1 with both dimensions restricted, i.e. \(k\le K\) and \(h=y-x\le H\), still omitting \(x+y+k+1=p\). Then
\[
 m_p\gg\min\left(H,K,\sqrt{\frac{HKp}{1+T_p^{\rm off}(K,H)}}\right).
\]
To see this, partition the factorial index range into intervals of length at most \(H\). If \(C_H=\sum_{h\le H}|S_h|\) denotes the number of equal-factorial pairs with gap at most \(H\), Cauchy–Schwarz on the at most \(O(m_p p/H)\) bins of same-residue indices gives \(C_H\gg Hp/m_p-p\) (equivalently \(Hp/m_p\ll C_H+p\)). Next partition each \(S_h\), \(h\le H\), into start intervals of length at most \(K\). Across these at most \(O(Hp/K)\) bins, the same argument gives \(\gg K C_H^2/(Hp)-O(C_H)\) close start pairs. The transfer identity injects their nonreflection rectangles into \(T_p^{\rm off}(K,H)\); the omitted reflected pairs number at most \(C_H/2\) by the matching argument in §1. Therefore
\[
 C_H\ll Hp/K+\sqrt{Hp\,T_p^{\rm off}(K,H)/K},
\]
which proves the stated bound.

For \(H=K=\lfloor p/L_X\rfloor\) on the prime dyad \(X<p\le2X\), with \(1\le L_X\ll p\), let \(A_X\) be the dyad mean of \(T_p^{\rm off}(H,H)/p\). Markov's inequality and this bound show that the dyad mean of \(m_p/p\) is
\[
                    \gg 1/(L_X\sqrt{1+A_X}).
\]
Consequently the image series diverges if \(\sum_j (j L_{2^j}\sqrt{1+A_{2^j}})^{-1}=\infty\). For instance \(L_X=\log\log X\) and \(A_X=O((\log\log\log X)^2)\) suffice. This is less demanding spatially than the full criterion, but still requires controlling square-depth isolated rectangles at nearly linear lags. Neither the finite short-transfer results nor the [ordinary good-reduction curve estimate](factorial-short-transfer-good-reduction.md) proves that bound.
