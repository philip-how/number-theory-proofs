# Primitive lattice screens for actual shifted powers

*AI-assisted proof note.* This proof handles joint-ordinary primes (at least one of 2,3 is non-Wieferich), not common Wieferich primes. All statements are partial square screens. There is no distribution assumption on labeled wild phases.

Let \(s=-3\), and take pairs of positive odd integers \(m\le H\) and prime exponents \(X<n\le2X\), with \(H\le X/2\). The target is the actual \(2^n+3^m\). Define \(D_p=|\langle2,s\bmod p\rangle|\) and \(U_p=pD_p\) for joint-ordinary \(p>3\).

## Primitive lattice count

The map \((m,n)\mapsto 2^n s^{-m}\bmod p^2\) has image of order \(U_p\): its reduction has order \(D_p\), and joint ordinariness makes the reduction kernel the nontrivial subgroup of order p. Thus the exact square-owner lattice \(\Lambda_p\) in \(\mathbb Z^2\) has determinant \(U_p\). Every selected pair is primitive in \(\mathbb Z^2\) because n is prime and n>m. Uniformly over p, its number of primitive points in the symmetric box \(|m|\le H, |n|\le2X\) is
\[
 O(1+HX/U_p).
\]
For proof, scale the box to a unit square. If its lattice points lie on one line through zero, there are at most two ambient-primitive points on it. Otherwise take the shortest Euclidean vector \(v\) and the spacing \(h\) between parallel lattice lines, with \(|v|h=U_p/(2HX)\). The independent pair in the box forces \(|v|,h\le\sqrt2\). Each of \(O(1/h)\) parallel rows contributes \(O(1/|v|)\) points. This counts the full fixed-target congruence, not merely the wild class, and works even when p<X.

## Joint pools and the growing-menu conclusion

Write \(N(T)=\#\{p\text{ joint-ordinary}:T\le U_p<2T\}\). Unconditionally \(N(T)\ll T^{3/5}/\log T\): for p∼P, use the rank-two nonzero marker product to bound by \(\min(P,(T/P)^{3/2})/\log P\), and balance at \(P=T^{3/5}\). Dedekind GRH gives \(N(T)\ll T^{9/16}/\log T\) via the existing smoothed Chebotarev and large index prime-divisor argument in [the lifted-order note](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/shifted-powers-rank-two-lifted-order-cutoffs.md). That proof uses the joint group of 2 and −3, so the same pool works with \(U_p=pD_p\), including p ordinary in only the base 3. No variable shift enters either pool. The unconditional pool can also retain the Ford logarithmic saving stated there, since the same exact index \((p-1)/D_p\) is a divisor of p−1.

Fix \(B\), and let \(M\) be an even least common multiple of \(p(p-1)\) for odd primes \(p\le B\) (all prime factors of M are at most B). Take the menu \(m\le H\), \(m\equiv1\bmod M\), of size \(K\sim H/M\) when \(H\to\infty\); take n prime with \(n\equiv-1\bmod M\). Normalize counts by the number of menu pairs, asymptotic to \(KX/(\varphi(M)\log X)\). For \(\sqrt X<U_p\le Y\), dyadic lattice summation gives total hits
\[
 \ll \frac{Y^\beta}{\log Y}+
 HX\sum_{\sqrt X<T\ll Y}\!{}^{\mathrm{dyadic}}\frac{T^{\beta-1}}{\log T},
 \qquad \beta=\frac35\ \text{or}\ \frac9{16}.
\]
The second term is \(o(KX/\log X)\) for fixed M. The first is too if \(Y=o((HX)^{1/\beta})\), \(Y\ge\sqrt X\). In particular with \(H\asymp X\), \(H\le X/2\), the exponent of X in Y can be any number less than \(10/3\) unconditionally or \(32/9\) on Dedekind GRH. With \(H=X^\eta\), \(0<\eta<1\), the shifts \(3^m\) are subexponential in X and the corresponding exponents are \((5/3)(1+\eta)\) and \((16/9)(1+\eta)\). Retaining the unconditional Ford saving allows \(Y=o((HX)^{5/3}(\log X)^\kappa(\log\log X)^\gamma)\) in these polynomial regimes (\(\kappa,\gamma\) as in the cited note).

## Small joint order and local average

The progression avoids all p≤B by \(2^{-1}+3=7/2\) mod p² (2 and 3 are trivial). For fixed joint-ordinary p>B, \(p\nmid M\). Condition \(2^n=s^m\) in the prescribed integer progressions is a single uniform group equation in \(\Gamma_p=\langle2^M,s^M\bmod p^2\rangle\) with target \(2s=-6\). It has proportion zero unless \(-6\in\Gamma_p\), and otherwise integer-pair proportion \(1/|\Gamma_p|\le1/[p\operatorname{ord}_p(-6)]\). Restricting n to prime residues inflates it by at most \((pD_p)/\varphi(pD_p)\); primes dividing both pD_p and M were already excluded by the progression. For fixed p the menu average converges to the uniform m residue distribution as K→∞, and the n counts on the finitely many relevant reduced classes converge by Dirichlet's theorem. The uniform upper bound on the limiting local sum is
\[
 \sum_{p>B}\frac{pD_p/\varphi(pD_p)}{p\operatorname{ord}_p(-6)}=o_B(1).
\]
This uses \(\operatorname{ord}_p(-6)\gg\log p\), a standard totient bound and convergence of the prime sum.

For clarity about exchanging average and prime tail, restrict first to \(U_p\le\sqrt X\), when any individual exponent modulus is at most \(\sqrt X\) and Brun–Titchmarsh bounds normalized prime counts. Set \(d=\operatorname{ord}_p(2)\gg\log p\). At p ordinary for 2, each fixed m has at most one class modulo \(pd\), whose relative density/count is \(O_M(\log\log p/(p\log p))\), summable. If 2 is Wieferich but 3 is ordinary, a hit requires \(p\mid m\) by the Fermat quotient identity and is in one class modulo \(d\) when compatible. The individual bound is \(O_M(\log\log p/\log p)\), but the menu fraction with \(p\mid m\) is at most \(1/p+1/K\) and p≤H. The \(1/p\) part is summable and total rounding error is
\[
 O_M\!\left(K^{-1}\sum_{p\le H}\frac{\log\log p}{\log p}\right)=o(1)
\]
as H→∞ (by the elementary prime counting upper bound and \(H=O_M(K)\)). These same majorants work for exact local densities with no U cutoff. Thus the limiting average local mass is bounded by the displayed \(o_B(1)\). Choose B large first, then let X→∞. For any desired \(\varepsilon>0\), the fraction of menu pairs surviving all joint-ordinary p with \(U_p\le Y\) is at least \(1-\varepsilon\) in liminf for a suitable fixed M. This is an average over a sparse moving menu, not a fixed translate.

## Fixed-target any-constant consequence

Instead take a fixed finite menu \(m=1+M j\), \(0\le j<K\), of positive odd targets. The same small-order analysis gives an average limiting local loss as small as desired by choosing B first then K large (for the 2-Wieferich/3-ordinary rounding term, p≤H still holds, and it tends to zero as K grows). For \(Y=C X^{1/\beta}\), the large-order count divided by menu pairs is at most \(O(C^\beta\varphi(M)/K)+o(1)\), since the \(HX/U\) term is negligible for fixed menu. Thus for any fixed \(C>0\) one fixed positive odd m (may depend on C) has a positive, even arbitrarily close to full, upper relative proportion of prime exponents on a fixed progression clear of every joint-ordinary p with \(U_p\le C n^{1/\beta}\). Multiplying C by \(2^{1/\beta}\) in the dyadic statement accounts for n∈[X,2X]. Unconditionally the analogous arbitrary-constant consequence holds at the Ford-log-enhanced \(n^{5/3}\) endpoint using the refined joint pool.

The theorem says nothing about larger joint orders or common Wieferich primes. It does not prove an individual fixed-translate squarefree-infinitude case or a result for the specific target m=1.

## Density of fixed targets with target-dependent constants

Let \(C_m\ge1\) be any nondecreasing sequence with \(C_m^\beta=o(m)\), and write \(Y_m=C_m(2X)^{1/\beta}\) in the dyadic window (or include the same Ford logarithmic factor as above). For fixed \(M\), let \(\mu_m\) be the sum of the local relative prime-row densities at all joint-ordinary p>B for target \(m\). This is finite: the 2-ordinary summable majorant applies, and 2-Wieferich/3-ordinary p contributing for fixed m all divide m. By the local argument, the limsup of the normalized losses from \(U_p\le\sqrt X\) is at most \(\mu_m\), and
\[
 \limsup_{H\to\infty}\frac{1}{\#\{m\le H:m\equiv1\bmod M\}}\sum_{\substack{m\le H\\m\equiv1\bmod M}}\mu_m = o_B(1)
\]
where equality to an \(o_B(1)\) denotes a quantity bounded by the uniform local-tail estimate above.

For each fixed finite H, let \(b_m(X)\) be the normalized number of square-owner pairs (counting multiplicity, normalized against prime n in the progression) from \(\sqrt X<U_p\le Y_m\). Enlarge all their cutoffs to \(Y_H\), and apply lattice summation to the fixed menu up to H. Since the \(HX/U\) part is \(o(X/\log X)\) for fixed H,
\[
 \sum_{\substack{m\le H\\m\equiv1\bmod M}}\liminf_{X\to\infty}b_m(X)
 \ \le\ \liminf_{X\to\infty}\sum_m b_m(X)
 \ \ll_M C_H^\beta = o(H).
\]
Thus for each fixed \(\delta>0\), the exceptional m with \(\liminf_X b_m(X)>\delta\) have density zero within the progression. For all the other m, taking a subsequence on which \(b_m(X)\) approaches its liminf and using the local limsup shows that clean rows have upper relative proportion at least \(1-\mu_m-\delta\). Given \(\varepsilon>0\), choose B first so the average local mass is \(<\varepsilon^2/4\), and \(\delta=\varepsilon/2\). Markov's inequality then shows that a set of fixed m of lower relative density at least \(1-\varepsilon\) in the chosen m progression has upper clean proportion at least \(1-\varepsilon\) through its own cutoff \(C_m n^{1/\beta}\) (or its Ford-log-enhanced version). This is one fixed target for each such m, with only the multiplicative constant depending on m; it does not improve the power of n at a fixed target.
