# Local native-bank growth versus reciprocal-rank summability

This strengthens the earlier [quadratic native growth](shifted-power-unbounded-contact-quadratic-native-growth.md) and [shortest relation divergence](shifted-power-shortest-relation-divergence.md) results in a different direction. Those results exclude prescribed **global** sparse counting bounds, or force divergent inverse-square logheight/shortest-vector mass. Here a reciprocal-rank summability alternative forces lower growth on **every sufficiently large height scale**, including arbitrarily irregular actual banks. No global bank-count bound is assumed.

Fix even \(a\ge2\), odd \(b\) with \(|b|>1\), \(\gcd(a,b)=1\). Let \(S=\{p\text{ odd}:p\nmid ab,\ b\in\langle a\bmod p\rangle\}\), \(d_p=\operatorname{ord}_p(a)\). Let \(E\subset S\) be the primes with unbounded individual contact depths in \(a^n-b\), and suppose E is finite. For \(p\in S\setminus E\), the exact tame contact valuation is \(s_b=v_p(b^{p-1}-1)<s_a=v_p(a^{p-1}-1)\); thus they are actual native base-a Wieferich primes. Put
\[
A(t)=\#\{p\in S\setminus E:\log p\le t\}.
\]
In particular finite recurring depth-e owner support, for any fixed e≥2, implies this finite-E premise.

**Theorem.** Under finite E:
1. If \(\sum_{p\in S\setminus E}1/d_p<\infty\), then for some absolute finite \(K>0\),
\[
 A(t)\gg_{a,b,E,\text{rank sum}} t^{3/2}/(\log t)^K
 \qquad\text{for every sufficiently large }t.
 \tag{1}
\]
In particular \(\liminf\log A(t)/\log t\ge3/2\). Thus an actual bank with logarithmic lower-count scales is incompatible with finite E plus rank summability, even if there is no uniform global upper bound.
2. If \(\sum_{p\in S\setminus E}\log\log(3d_p)/d_p<\infty\), then for every \(\beta<2\),
\[
A(t)/t^\beta\longrightarrow\infty.
\tag{2}
\]
3. If \(\sum_{p\in S\setminus E}\log(2d_p)/d_p<\infty\), then for every \(\epsilon>0\),
\[
A(t)\big/\left(t^2/(\log t)^{1+\epsilon}\right)\longrightarrow\infty.
\tag{3}
\]
The conclusions can equivalently be stated as unconditional disjunctions under finite E: either the respective rank series diverges or the indicated lower growth holds. They give strictly stronger information on lower-count scales when rank summability is independently known. None of these rank series is asserted convergent for a general fixed shift.

## 1. The actual two-dimensional grid

Use the same actual-grid construction and deterministic prime-line sieve from the preceding quadratic-growth proof and shortest-vector proof, with all constants fixed independently of the parameter T. For clarity restate the ingredients.

Stabilize the finitely many E-primes' valuations once in the values \(F_{n,r}=a^n-b^r\) by choosing fixed positive exponent residue classes \(n\equiv n_0\bmod H_n\), \(r\equiv r_0\bmod H_r\) from one nonzero value at a sufficiently large odd prime \(r_0>\max E\). Use orders of a,b modulo \(p^{v_p(F_{n_0,r_0})+1}\) for p∈E; the r-class is reduced because \(r_0\) exceeds all prime factors of these orders. Empty E permits moduli 1. For large T set \(U=\lfloor T/3\rfloor\), and use actual rows \(1\le n\le U\) in the first progression and \(r\in(T/2,T]\) prime in the second. This is \(\gg_{a,b,E}T^2/\log T\) grid rows by PNT in a fixed reduced class. Every pair \((n,r)\) has coprime coordinates, since \(1\le n<r\). F is nonzero, odd and coprime ab.

Freeze additionally all native primes \(p\in S\setminus E\) of rank \(d_p\le Z\), for a fixed Z chosen later. This is a finite set by \(p\mid a^{d_p}-1\); for r beyond that fixed set the native valuations in the grid are either zero or their exact original depth \(s_b\), because \(r\ne p\). With E stabilized, if no unfrozen native prime divides a grid row, its total S-supported part V is one of finitely many fixed integers. Every other prime factor of F lies outside S, so the coset of b in \(\mathbb F_p^\times/\langle a\rangle\) has exact order r; hence \(p\equiv1\bmod r\). Therefore
\[
V\equiv\pm(a^n-b)\pmod r
\]
when no unfrozen native prime occurs. For almost all grid primes r, \(\operatorname{ord}_r(a)>\sqrt T/(\log T)^2\), by the product of \(a^k-1\) over the excluded small orders. For such r, the finite congruence list for \(a^n\bmod r\) occupies only \(O_{a,b,E,Z}(\sqrt T(\log T)^2)=o(U)\) n values. Thus all but o(grid) rows need an unfrozen native prime, regardless of any sparsity hypothesis. Every prime dividing a grid row has \(\log p\le C_*T\) for a fixed \(C_*>0\) depending on a,b.

## 2. Lattice hit bounds

For each native p use its tame congruence lattice
\[
\Lambda_p=\{(n,r)\in\mathbb Z^2:a^n\equiv b^r\bmod p\},
\]
of determinant \(d_p\) and with projection onto the r-coordinate equal to all integers. Let \(\lambda_p\) be the shortest nonzero norm in the scaled norm \(\max(|n|/U,|r|/T)\). Every actual grid hitter has \(1/T\le\lambda_p\le1\). Packing gives \(O((1+1/\lambda_p)^2)\) hits per p. For \(d_p\le U\), the per-prime-r progression bound gives \(O(T^2/(d_p\log T))\) hits, with no lattice lemma needed.

For \(d_p>U\) and \(\lambda_p<1\), take a shortest primitive lattice vector v and extend it to lattice basis v,w. Its second coordinate \(m=|v_2|\) is positive, since a horizontal lattice vector has norm at least \(d_p/U>1\), and \(\gcd(v_2,w_2)=1\) by projection. Every grid point \(i v+j w\) satisfies
\[
 |j|\le J_0:=2\lambda_p UT/d_p.
\]
Each fixed j gives at most \(O(1/\lambda_p)\) consecutive i candidates. The preceding theorem proved by a uniform elementary Selberg interval sieve: along a reduced line, the prime-r hits are
\[
 O\!\left(\frac{m/\varphi(m)}{\lambda_p\log(1/\lambda_p)}\right)
\tag{4}
\]
for \(\lambda_p\to0\), while a nonreduced line gives at most one prime. If \(J_0\ge(\log T)^{C_0}\) for a sufficiently large absolute \(C_0\), the companion coprime-line index sieve cancels the \(m/\varphi(m)\) factor and gives total hits
\[
 O\!\left(\frac{UT}{d_p\log(1/\lambda_p)}\right).
\tag{5}
\]
If \(J_0<(\log T)^{C_0}\), the raw line bound instead is
\[
 O((\log T)^{C_0}/\lambda_p).
\tag{6}
\]
These exact sieve estimates and their uniformity in \(\lambda_p\to0\) are proved in the earlier quadratic-growth and shortest-vector notes; no new prime distribution premise is introduced here.

The elementary shortest-relation inventory is essential for local counts. For \(1\le q\ll T\), the number of native p for which \(\lambda_p T\le q\) is \(O_{a,b}(q^3)\), without any height-count hypothesis. Indeed their shortest vector gives a nonzero rational relation \(a^i b^{-j}-1\) with \(|i|,|j|\ll q\), whose numerator is a nonzero integer divisible by p (multiplicative independence follows from \(\gcd(a,b)=1\) and \(|b|>1\)). The product of all such nonzero numerators has logarithmic height \(O_{a,b}(q^3)\), and each prime contributes at least \(\log 3\). For grid hitters this count is also at most the local actual bank count \(A(C_*T)\).

## 3. Proof of (1): local few-line count and rank sum

Assume the unweighted rank series converges. Choose Z large enough **after** the fixed E progressions so that the total low-rank grid hit upper bound
\[
 O\!\left(\frac{T^2}{\log T}\sum_{p\in S\setminus E,\ d_p>Z}1/d_p\right)
\]
is at most one quarter of the fixed grid lower bound. This controls all remaining native p with \(d_p\le U\).

Write \(B_T=A(C_*T)\). For high-rank p with \(\lambda_p\ge T^{-1/8}\), packing bounds all hits by \(O(B_T T^{1/4})\). For high-rank p with \(\lambda_p<T^{-1/8}\) in the many-line case \(J_0\ge(\log T)^{C_0}\), (5) gives
\[
 O\!\left(\frac{T^2}{\log T}\sum_{d_p>U}1/d_p\right)=o(T^2/\log T).
\tag{7}
\]
For the few-line case, split \(q=\lambda_p T\) into dyadic bands \(Q/2<q\le Q\), starting Q≥1. By the preceding inventory and the local count, each band has \(O(\min(B_T,Q^3))\) primes. By (6) each hits at most \(O(T(\log T)^{C_0}/Q)\) rows. Thus all short few-line hits number at most
\[
 O\!\left(T(\log T)^{C_0}
 \sum_{Q=2^j,\ 1\le Q\ll T}
 \frac{\min(B_T,Q^3)}Q\right)
 =O\!\left(T(\log T)^{C_0}\max(1,B_T^{2/3})\right).
\tag{8}
\]
The last inequality splits the dyadic series at \(Q=B_T^{1/3}\): below, the summands grow geometrically as \(Q^2\); above they decline geometrically as \(B_T/Q\). It uses no count at smaller height scales except the independent relation numerator inventory.

Take \(K=\tfrac32(C_0+1)\). If \(B_T\le\eta T^{3/2}/(\log T)^K\) for a sufficiently small fixed \(\eta>0\), the long-vector term is \(o(T^2/\log T)\), and (8) is at most a fixed constant times \(\eta^{2/3}T^2/\log T+o(T^2/\log T)\). With \(\eta\) small and T sufficiently large, (7), (8), the long-vector term, and the low-order quarter account together for less than half the grid rows, contradicting §1. Thus for every sufficiently large real T,
\[
A(C_*T)\gg_{a,b,E,\text{rank sum}}T^{3/2}/(\log T)^K.
\]
Rescale \(t=C_*T\); this establishes (1) on all height scales rather than merely limsup.

## 4. Primitive grid points remove the few-line loss under a stronger rank weight

For \(d_p>U\) and \(\lambda_p<1/2\), no grid hit can occur on the central line \(j=0\). Indeed a central hit has \((n,r)=i v\); its coordinates are coprime, forcing \(|i|=1\), whereas \(r=|v_2|\le\lambda_p T<T/2\) contradicts the grid prime range. Thus any actual hitter in this regime necessarily satisfies \(J_0\ge1\), and the total number of its possible noncentral j indices is \(O(J_0)\), even when \(J_0\) is small.

Use (4) separately on each line without the coprime-index cancellation. With \(f(m)=m/\varphi(m)\ge1\), we obtain
\[
\#\text{grid hits by }p
 \ll J_0\left(\frac{f(m)}{\lambda_p\log(1/\lambda_p)}+1\right)
 \ll\frac{UT}{d_p}\,\frac{f(m)}{\log(1/\lambda_p)}.
\tag{9}
\]
The last step uses \(\lambda_p\log(1/\lambda_p)\le1\). The standard elementary bound \(f(m)\ll\log\log(3m)\) follows, for example, by splitting the Euler factors at \(\log(3m)\) and applying Mertens' upper product bound below the split. Here \(m\le\lambda_p T\le T\), so \(f(m)\ll\log\log(3T)\) uniformly.

For (2), assume the \(\log\log(3d_p)\)-weighted rank series converges; it implies unweighted convergence. Fix \(0\le\beta<2\), and suppose along some unbounded scales \(A(C_*T)\ll T^\beta\). Choose \(\alpha=(2-\beta)/4>0\). Long-vector hits with \(\lambda_p\ge T^{-\alpha}\) cost \(O(T^{\beta+2\alpha})=o(T^2/\log T)\). All shorter high-rank hits, including the few-line cases, satisfy (9) with denominator \(\log(1/\lambda_p)\ge\alpha\log T\), giving total
\[
\ll\frac{T^2}{\log T}\sum_{d_p>U}
\frac{\log\log(3d_p)}{d_p}=o(T^2/\log T).
\]
Indeed \(d_p>U\asymp T\) makes \(\log\log(3T)\ll\log\log(3d_p)\). Together with the same low-rank tail bound after freezing Z this contradicts the grid lower count. Thus no such subsequence can exist. If \(A(t)/t^\beta\) failed to tend to infinity, it would have a bounded subsequence, just excluded after rescaling by \(C_*\). Negative \(\beta\) already follows from the positive cases. This is (2).

For (3), assume the \(\log(2d_p)\)-weighted rank sum converges. Fix \(\epsilon>0\) and suppose along some scales
\[
 B_T=A(C_*T)\ll T^2/(\log T)^{1+\epsilon}.
\]
Choose \(0<B<\epsilon/2\). For \(\lambda_p\ge(\log T)^{-B}\), the packing bound gives total \(O(B_T(\log T)^{2B})=o(T^2/\log T)\). For shorter high-rank hitters, now \(\log(1/\lambda_p)\ge B\log\log T\) and (9) gives \(O(T^2/d_p)\) per p, uniformly. Summing over \(d_p>U\asymp T\) and using the weighted convergence yields
\[
 O\!\left(\frac{T^2}{\log T}\sum_{d_p>U}
 \frac{\log(2d_p)}{d_p}\right)=o(T^2/\log T).
\]
Again contradiction with the fixed grid lower bound after the low-rank tail control. This excludes every bounded subsequence in (3).

**Interpretation.** These are local height-growth lower bounds conditional on particular reciprocal-rank summability, rather than exclusions of a regular global sparse count. In particular a hypothetical eventual-good dyadic shift with an actual bank on logarithmic lower-count scales would necessarily have divergent \(\sum1/d_p\). This obstructs combining even a sparse liminf count with the summable-rank tight finite-cofactor framework. No unconditional convergence of any rank series or contradiction of finite E itself is claimed. The opposite problem of infinitely many completely squarefree terms remains open.


## 5. Unconditional localized alternative at every scale

The preceding conclusions can be strengthened to explicit rank-band pressure without assuming any summability. There exist constants \(c_0,\eta_0,\eta_1>0\) depending on a,b,E and fixed sieve data, and \(C_*>0\) as before, such that for every sufficiently large T, at least one of the following holds:
\[
\begin{split}
 A(C_* T)&\ge\eta_0 T^{3/2}/(\log T)^K,\qquad K=\tfrac32(C_0+1),\\
 \sum_{\substack{p\in S\setminus E,\ \log p\le C_*T\\
 c_0(\log T)^{2/3}<d_p\le 2T^2}}\frac1{d_p}&\ge \eta_1 .
\end{split}\tag{10}
\]
The small fixed \(c_0\) at the lower rank endpoint may be decreased to absorb integer rounding. No summability premise occurs in this scale-by-scale disjunction.

Analogously, for any fixed \(\beta<2\), if \(A(C_*T)\le T^\beta\) at a sufficiently large scale, then
\[
 \sum_{\substack{p\in S\setminus E,\ \log p\le C_*T\\
 c_0(\log T)^{2/3}<d_p\le 2T^2}}
 \frac{\log\log(3d_p)}{d_p}\ge\eta_{a,b,E,\beta}>0,
\tag{11}
\]
and for any fixed \(\epsilon>0\), if \(A(C_*T)\le T^2/(\log T)^{1+\epsilon}\), then
\[
 \sum_{\substack{p\in S\setminus E,\ \log p\le C_*T\\
 c_0(\log T)^{2/3}<d_p\le2T^2}}
 \frac{\log(2d_p)}{d_p}\ge\eta_{a,b,E,\epsilon}>0.
\tag{12}
\]
A fixed constant multiplying either sparse count threshold is harmless, changing only the sufficiently large scale. These say that whenever the actual native bank is too small at a given height, a definite mass of ranks must already occur in a specific finite band. Along infinitely many sparse scales one can choose disjoint such rank bands by growth of the lower endpoint, giving the corresponding divergence.

**Proof of the growing freeze.** Instead of the fixed Z of §1, take \(Z=\lfloor c_0(\log T)^{2/3}\rfloor\). The weighted rank-two numerator inventory gives
\[
 \sum_{p\in S\setminus E,\ d_p\le Z}s_b(p)\log p\ll_{a,b} Z^{3/2},
\]
since the actual group generated by a and b modulo \(p^{s_b(p)}\) has order \(d_p\), and signed monomial collisions in a box of side \(O(\sqrt Z)\) contribute \(p^{s_b(p)}\) to a nonzero numerator of logheight \(O(\sqrt Z)\). Multiplying the O(Z) possible numerators proves the bound. This is the same weighted collision proof already used in the all-scale native bank notes. All frozen p have \(p\le a^Z<T/2\), so r is different from each, and their native depths in grid rows remain precisely \(s_b(p)\) if they hit. By choosing \(c_0\) sufficiently small, their entire possible product, including stabilized E's fixed contribution, is bounded by \(T^{1/5}\) for every sufficiently large T. If there is no unfrozen native prime, V from §1 is therefore one of at most \(T^{1/5}\) positive integers, giving O(\(T^{1/5}\)) targets for \(a^n\bmod r\). For retained prime r with \(\operatorname{ord}_r(a)>\sqrt T/(\log T)^2\) this accounts for only \(O(T^{7/10}(\log T)^2)=o(U)\) exponent rows. Thus almost every actual grid row still needs an unfrozen native prime with \(d_p>Z\), without any rank summability.

For (10), let \(B_T=A(C_*T)\) be at most the threshold on the first line. The long-vector and few-line parts of §3 give less than a quarter of the grid lower bound for \(\eta_0\) sufficiently small and T large. The low-rank \(Z<d_p\le U\) contribution and many-line \(d_p>U,\lambda_p<T^{-1/8}\) contribution are each bounded by \(O(T^2/\log T)\) times the band sum on the second line: in the many-line case \(J_0\ge(\log T)^{C_0}\) implies \(d_p\le2\lambda_p UT\le2T^2\). All grid owners have logheight ≤\(C_*T\). If the second-line sum were too small, these remaining bounds would also cover less than a quarter of the actual grid, contradiction. Decrease \(c_0\) slightly if necessary so that every unfrozen integer rank \(d_p>Z\) is in the stated band. This proves (10).

For (11), the long-vector term is negligible exactly as in §4 with \(\alpha=(2-\beta)/4\). For every short actual high-rank hitter, noncentrality gives \(J_0\ge1\), again forcing \(d_p\le2\lambda_pUT\le2T^2\). Bound (9), with \(f(m)\ll\log\log(3T)\ll\log\log(3d_p)\), shows that all its contributions together are bounded by \(O_\beta(T^2/\log T)\) times the band sum (11). The low-rank unfrozen contribution has the same upper bound because the weight \(\log\log(3d_p)\) is bounded below by a positive constant for large Z. The growing-freeze necessity then forces (11). Similarly for (12) take the logarithmic long-vector cutoff of §4, so the short hits obey \(O(T^2/d_p)\); as \(d_p>U\asymp T\), this is at most \(O(T^2/\log T)\cdot \log(2d_p)/d_p\). The low-rank contribution is again dominated by the weighted series. This proves (12). 
