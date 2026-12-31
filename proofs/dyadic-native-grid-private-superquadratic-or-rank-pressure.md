# Actual prime-grid private superquadratic ranks or localized rank pressure

This is an all-height incidence consequence of the finite-unbounded-contact prime-grid construction. It uses a raw primitive lattice estimate, rather than a global sparse native bank count or the previous delicate many-line sieve. It gives genuine private actual grid owners at order exceeding the quadratic scale unless a specified reciprocal-rank weighted mass is present.

Fix even \(a\ge2\), odd \(b\), \(|b|>1\), \(\gcd(a,b)=1\). Let
\[
S=\{p\text{ odd}:p\nmid ab,\ b\in\langle a\bmod p\rangle\},\quad d_p=\operatorname{ord}_p(a)
\]
and suppose the subset E of p with unbounded individual \(p\)-adic contacts in \(a^n-b\) is finite. Every p in \(S\setminus E\) is native to base a with \(s_a(p)>s_b(p)\), where \(s_x=v_p(x^{p-1}-1)\). Actual positive contact depths for the original shift equal \(s_b\).

Use the fixed E-stabilizing exponent progressions from the [prime-grid native growth theorem](shifted-power-unbounded-contact-quadratic-native-growth.md). For large T, write \(U=\lfloor T/3\rfloor\), and let \(\mathcal G_T\) be the actual grid of integer pairs \(1\le n\le U\), \(T/2<r\le T\), r prime, in those fixed progressions, with row integer \(F_{n,r}=a^n-b^r\). Every pair is primitive, and
\[
|\mathcal G_T|\gg_{a,b,E}T^2/\log T.
\]
There is fixed \(C_*\) such that every row prime has \(\log p\le C_*T\).

Define an actual private grid prime at threshold \(D\) to be a p in \(S\setminus E\) which divides at least one such row and satisfies \(d_p>D\).

## Theorems

There are fixed positive constants \(c_0,\eta\) such that for every sufficiently large T and every real \(K\ge2\), at least one of the following statements holds:
\[
\begin{split}
&\#\{\text{actual private grid primes }p:\ d_p>KT^2\}
 \ \ge\eta T^2/\log T,\\
&\sum_{\substack{p\in S\setminus E,\ \log p\le C_*T\\
c_0(\log T)^{2/3}<d_p\le U}}\frac1{d_p}
+K\sum_{\substack{p\in S\setminus E,\ \log p\le C_*T\\
U<d_p\le KT^2}}\frac{\log(2d_p)}{d_p}
\ \ge \eta.
\end{split}\tag{1}
\]
Constants are uniform in K; they depend on a,b,E only. The first branch counts distinct primes, with exactly one grid row per prime.

In particular suppose the weighted rank series converges,
\[
\sum_{p\in S\setminus E}\frac{\log(2d_p)}{d_p}<\infty.
\tag{2}
\]
Then there is a function \(K(T)\to\infty\) such that **all but \(o(|\mathcal G_T|)\)** actual grid rows have at least one native prime p with \(d_p>K(T)T^2\), and these choices are distinct across rows. Consequently on every sufficiently large height scale there are \(\gg T^2/\log T\) distinct native primes with \(\log p\le C_*T\) and superquadratic tame order. On each such p, the actual grid relation \((n,r)\) is primitive and spans every short congruence relation in a box of radius \(cK(T)T\) for a fixed positive c. Its true valuation in \(F_{n,r}\) is \(s_b(p)\), because \(p>d_p>T\ge r\). If the finite-E premise arises from a finite depth-two owner set, these versions can additionally omit the finite depth-two exceptions, giving valuation one and ordinary-to-b status for every matched prime.

This is an incidence conclusion, not just a counting lower bound. Condition (2) is not asserted universally; the unconditional alternative (1) holds without it.

## 1. Growing freeze and actual native contacts in nearly every grid row

This is the growing-freeze step proved in the [localized rank-sum pressure note](local-native-bank-growth-rank-sum-dichotomy.md) and the preceding shortest-vector divergence proof. Stabilize E exactly at the outset by fixed progressions. Freeze all native primes of ranks \(d_p\le Z=\lfloor c_0(\log T)^{2/3}\rfloor\). The native weighted collision inventory bounds
\[
\sum_{\substack{p\in S\setminus E\\d_p\le Z}}s_b(p)\log p\ll_{a,b} Z^{3/2}.
\]
Indeed both a,b are prime-to-p torsion modulo \(p^{s_b(p)}\) and their generated subgroup reduces injectively onto the tame group of size \(d_p\); the elementary \(\sqrt Z\)-monomial box gives the full \(p^{s_b(p)}\)-weighted numerator bound. All frozen primes satisfy \(p\le a^Z<T/2\), so r differs from them and the native valuation in the grid remains exactly \(s_b(p)\) at any hit. Taking \(c_0\) small, the total possible product of frozen S-factors, including stabilized E, is at most \(T^{1/5}\).

Every factor outside S of \(F_{n,r}\) is \(1\bmod r\), since the coset of b in \(\mathbb F_p^\times/\langle a\rangle\) has exact order r. Hence if a grid row has no unfrozen native prime, its S-supported part V is at most \(T^{1/5}\), and \(a^n\equiv b\pm V\bmod r\). For almost every grid prime r, \(\operatorname{ord}_r(a)>\sqrt T/(\log T)^2\), by the elementary small-order numerator product. Thus there are only \(O(T^{7/10}(\log T)^2)=o(U)\) such exceptional n per retained r. Almost every grid row requires at least one actual S\E prime with \(d_p>Z\), without any rank summability/count upper hypothesis.

## 2. Primitive lattice hit count, independent of any sieve

For actual p define \(\Lambda_p=\{(i,j)\in\mathbb Z^2:a^i\equiv b^j\bmod p\}\), of determinant \(d_p\) and projection onto j-coordinate all integers. When \(d_p\le U\), its grid hits are at most \(O(T^2/(d_p\log T))\), simply because for each prime r the allowed n lie in one class modulo \(d_p\).

For \(d_p>U\), consider the scaled norm \(\|(i,j)\|=\max(|i|/U,|j|/T)\), shortest nonzero vector v of norm \(\lambda\), and a lattice basis v,w (v shortest is lattice primitive). A grid point iv+jw satisfies \(|j|\le J_0=2\lambda UT/d_p\) by taking determinant with v, and each fixed j line contains \(O(1+1/\lambda)\) grid points. If \(\lambda<1/2\), there is **no central line hit** j=0: a positive grid point \(iv\) would have coprime coordinates, forcing \(|i|=1\), yet \(|v_2|\le\lambda T<T/2\), which is incompatible with \(r>T/2\). Thus every such actual hitter has \(J_0\ge1\), and there are at most \(O(J_0)\) noncentral line indices. The raw total is then
\[
O(J_0/\lambda)=O(T^2/d_p).
\]
If \(\lambda\ge1/2\), geometric packing gives \(O(1)\) hits per prime. In particular, uniformly for \(U<d_p\le KT^2\) with K≥2,
\[
\boxed{\#\text{grid hits of }p\ll K T^2/d_p.}\tag{3}
\]
The implicit constant is independent of K. This exploits coprime grid pairs but requires no prime-line sieve or distribution beyond the basic grid lower size.

For \(d_p>KT^2\) with \(K\ge2\), two distinct primitive grid pairs could not both lie in \(\Lambda_p\): linearly independent pairs would have nonzero determinant divisible by \(d_p\) but of magnitude at most \(2UT<2T^2\); dependent positive primitive pairs must coincide. Each such prime therefore hits exactly one grid pair whenever it hits any.

## 3. Proof of the rank-pressure alternative and conditional all-height incidence

Using §1, assign nearly all grid rows to the set of unfrozen native prime hits. The total number of rows covered by ranks in \((Z,U]\) is at most
\[
 O(T^2/\log T)\sum_{\substack{\log p\le C_*T\\Z<d_p\le U}}\frac1{d_p}
\]
over native p. Higher ranks \(U<d_p\le KT^2\) cost at most \(O(K T^2\sum 1/d_p)\) by (3), which is at most
\[
O(T^2/\log T)\,K
 \sum_{\substack{\log p\le C_*T\\U<d_p\le KT^2}}\frac{\log(2d_p)}{d_p}
\]
since \(d_p>U\asymp T\). If the displayed band expression in the second branch of (1) is less than a sufficiently small fixed \(\eta\), then these two rank ranges cover fewer than half the actual grid and nearly all rows still need some unfrozen native hit. Thus at least a fixed positive fraction of the grid must have private primes above \(KT^2\), which are all distinct by §2. This proves (1), decreasing \(c_0\) slightly to absorb the floor in Z.

If (2) holds, then \(\sum_{d_p>Z}1/d_p\to0\). Let \(\tau(T)=\sum_{d_p>U}\log(2d_p)/d_p\to0\), and choose \(K(T)\to\infty\) slowly with \(K(T)\tau(T)\to0\), for example \(K(T)=\min(\sqrt T,\tau(T)^{-1/2})\) eventually (take \(\sqrt T\) if \(\tau(T)=0\)). The same estimates now show that **all** ranks \(Z<d_p\le K(T)T^2\) cover only \(o(T^2/\log T)=o(|\mathcal G_T|)\) rows. Almost every actual grid row therefore admits a private p above the growing threshold, and choices are distinct.

Moreover for its actual primitive relation \((n,r)\), any \((i,j)\in\Lambda_p\) with \(\max(|i|,|j|)\le c K(T)T\) has determinant with \((n,r)\) of magnitude at most \(cK(T)T(n+r)<K(T)T^2<d_p\) for a sufficiently small absolute c. The determinant, necessarily divisible by \(d_p\), is zero. Since the actual pair is primitive, this relation is an integer multiple of it. Thus the true primitive grid relation spans a superlinearly growing congruence box. The original finite-depth-two case ensures \(s_b(p)=1\) outside the finite exceptions; since these private primes exceed \(K(T)T^2\), they automatically avoid any fixed finite set for large T. For general finite E, \(p>r\) gives \(s_b(p)\) exactly in \(a^n-b^r\), as the native b-depth does not increase on raising b to this prime exponent r.

## 4. Consequences and scope

Taking K=2 in (1), either a true private quadratic-rank bank occurs at the stated density on that actual grid scale or a definite rank-weighted band mass is unavoidable. If one can exclude the private branch along infinitely many scales, one can select disjoint rank bands by increasing their lower endpoints \(c_0(\log T)^{2/3}\); each then contributes definite mass to \(\sum \log(2d_p)/d_p\), proving its divergence. No such exclusion is known for arbitrary native banks.

This is stronger all-height incidence than a mere sparse-scale count obstruction, and avoids the previous prime-line many/few-line sieve when a logarithmically weighted reciprocal-rank sum is available. It does not prove the weighted sum converges or diverges unconditionally; nor does it exclude arbitrary isolated large ordinary square owners or establish fixed-shift squarefree infinitude.
