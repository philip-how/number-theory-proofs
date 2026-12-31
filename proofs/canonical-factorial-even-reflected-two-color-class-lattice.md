# Even-factorial reflection: two-color joint α/β primary class relation lattice

31 Dec 2026. AI-assisted research note, checked in a separate proof review; no priority or peer-review claim. Sequel to the [complete α-primary class-lattice theorem](canonical-factorial-all-support-primary-class-lattice.md). Let n be even and sufficiently large, c=±1, \(P_n(T)=\prod_{i=1}^n(T+i)\), \(G_n=P_n+c\), E=Q(α) with G_n(α)=0 of degree n, natural order O=Z[α], \(F=|n!+c|\). Set β=α+n+1. The reflection gives a true two-color global class lattice, rather than merely another local owner description. No inference of fixed-shift squarefree infinitude.

## 1. Two disjoint principal primary decompositions

For even n, \(G_n(-n-1-T)=G_n(T)\), so reflection induces an automorphism \(\iota:E\to E\), α↦−β, preserving O and of order two. Thus β has absolute norm F. For each rational prime p|F depth h=v_p(F), define invertible α-primary \(A_p=(\alpha,p^h)\) as in the previous theorem, and reflected \(B_p=(\beta,p^h)=\iota(A_p)\). Both norms are p^h, and
\[
 \alpha O=\prod_{p\mid F}A_p,\qquad \beta O=\prod_{p\mid F}B_p.
\]
For every p∤n+1, the primary ideals A_p and B_p have disjoint local support: modulo p the roots T=0 and T=−n−1 are distinct, even when both are singular. Hensel factorization separates the two corresponding monic primary components; A_p is α times its component and unit on the remaining components, and B_p is β times its component and unit elsewhere. On those respective components, quotient by α or β is \(\mathbf Z_p/(p^h)\), exactly by the α-primary theorem (or conjugation). All actual p exceed n, so the only possible overlap is p=n+1 if prime. In the main theorem assume \(n+1\nmid F\) (equivalently no such p); this always holds for c=−1, or any even n with n+1 composite. A shared ordinary p=n+1 of depth 1 is included separately in §4.

## 2. Exact two-color positive relations in a linear box

List all actual factors p_i of F, depths h_i, ideals A_i,B_i. Fix τ∈(0,1/12). For sufficiently large n, any two nonnegative exponent vectors k,l with \(k_i,l_i\le\tau n\), not both all zero, satisfy
\[
 \left(\prod_i A_i^{k_i}B_i^{l_i}\right)\text{ principal}
 \quad\Longleftrightarrow\quad
 k_i=s,\ l_i=t\quad\hbox{for all }i,\quad s,t\in\mathbf Z_{\ge0}.
\]
Thus there are exactly the two known principal full-color relations, with no simple-root assumption, depth cap, or factor-height cap.

Proof: suppose J is principal, norm
\[
 N=\prod_i p_i^{h_i(k_i+l_i)}>1,
 \quad \log N\le2\tau n\log F\le(2\tau+o(1))n^2\log n.
\]
Let B_A=∏_{k_i>0}p_i^{h_i}, B_B=∏_{l_i>0}p_i^{h_i}. The respective local divisibility of any polynomial generator g(α) gives \(B_A\mid g(0)\) and \(B_B\mid g(-n-1)\), by evaluation modulo α on the forward component, and modulo β on the reflected component. (In either case the quotient is \(\mathbf Z_p/(p^h)\).) Further
\[
 \log B_A+\log B_B\ge \log N/(\tau n).
\]
Hence at least one of the two B's has logarithm ≥log N/(2τn).

Choose fixed σ with \(2\tau<\sigma<1/6\) and fixed small η with \(2\tau<1-4\sigma-\eta\). The explicit fixed-σ normal form gives a same-canonical-unit generator g(α) of degree d≤(4σ+η+o(1))n, all g(-i) nonzero, and \(\prod_i|g(-i)|=(1+o(1))N\), since house after reduction is exp((.5+3σ+o(1))nlogn). Root-distance product gives \(d=O(\log N/(n\log n))\) uniformly. Its weighted coefficient bound is
\[
 \log (|[T^j]g| n^j)\le\frac{\log N+o(1)}{n-d}+O(d)
\]
for every nonzero coefficient. In fact this bound derives from elementary symmetric functions and has absolute O(d); for d=0 the exact constant case. Thus either endpoint evaluation, if nonzero, satisfies
\[
 \log |g(0)|,\ \log |g(-n-1)|
 \le\frac{\log N+o(1)}{n-d}+O(d)
 \le \left(\frac1{1-4\sigma-\eta}+o(1)\right)\frac{\log N}{n}.
\]
For the second endpoint sum over at most d+1 coefficients weighted by \((1+1/n)^j\le e^{d/n}\), costing only O(d) (d=0 immediate); uniform O(d)=o(logN/n). Since N>n, numerator o(1) negligible. This is strictly less than logN/(2τn), so the endpoint corresponding to the larger B must vanish. If g(0)=0, then α divides the generator in O, hence J⊂α O. By disjoint supports this requires every forward exponent k_i≥1 (at its component \(A_i^{k_i}\) cannot be contained in the proper α ideal if k_i=0, irrespective of B_i powers). Divide by αO, subtract one from all k_i. If g(−n−1)=0, similarly β divides generator and every l_i≥1, then subtract a full reflected layer. Each residual remains integral principal, obeys all bounds, and if nonzero has smaller norm. The comparison is uniform for every residual; iterate until a unit ideal remains. Therefore every original k_i equals number s of forward layers, and every l_i equals number t of reflected layers. Converse from §1.

If the combined norm instead satisfies \(\log N=o(n^2\log n)\) and \(k_i,l_i\le(1/2-\epsilon)n\), the same proof uses the uniform C=o(n) normal form and \(2\tau=1-2\epsilon\), giving the stronger positive relation classification in that smaller norm regime.

## 3. Full two-color signed strip and class box

For a signed pair of vectors v,w∈Z^r, suppose the fractional ideal \(\prod A_i^{v_i}B_i^{w_i}\) is principal. If both coordinate spreads are ≤τn for fixed τ<1/12, shift each color by independently subtracting its minimum, using the two known principal α/β relations. This gives nonnegative k_i=v_i−min v and l_i=w_i−min w, with zero minimum in both colors and max≤τn. By §2 they must both be identically zero. Hence v and w each constant; all short signed relations are their integer linear combinations of the two principal full-color relations. This statement is about the two-color vector lattice, regardless of maximal-order class group.

Fix v_1=w_1=0 and take each other coordinate 0..floor((1/24−δ)n), fixed δ∈(0,1/24). The difference of any two such vectors has each color spread ≤2(1/24−δ)n <n/12. A principal difference must be separately constant, and the anchor zero forces zero. Thus the complete two-color box injects into Pic(O):
\[
 |\mathrm{Pic}(O)|\ \ge
 \left(1+\lfloor(1/24-\delta)n\rfloor\right)^{2r-2}.
\]
The earlier one-color result has exponent r−1. Neither upper bounds on maximal unit groups nor prime-height bounds are needed.

## 4. Optional shared ordinary endpoint p=n+1 of depth 1

If p_0=n+1 is a prime divisor of F, necessarily c=+1 by Wilson (n even,p odd). Suppose exact h_{p_0}=1. Mod p_0,
\(G_n(T)\equiv\prod_{j\in\mathbf F_{p_0}^\times}(T+j)+1=T^n\).
Thus at this prime the whole order algebra is the single positive component with local radical (p_0,α). Write \(G_n(T)=T^n+a_{n-1}T^{n-1}+\cdots+a_1T+a_0\), with all a_j (j<n) divisible by p_0 and \(a_0=p_0 u\), u∈Z_{p_0}×. In the order at p_0,
\[
 p_0/\alpha=-u^{-1}(\alpha^{n-1}+a_{n-1}\alpha^{n-2}+\cdots+a_1)
\]
is integral and lies in the local radical, because n>1 and each lower coefficient divisible by p_0. Consequently β/α=1+p_0/α is a unit, and the two primary ideals A_{p_0}=B_{p_0}=D are the same (both unit outside p_0). Write the two principal relations as
\[
 \alpha O=D\prod_{p\ne p_0}A_p,\qquad
 \beta O=D\prod_{p\ne p_0}B_p.
\]
The remaining colors are disjoint.

For any nonnegative product \(D^a\prod_{p\ne p_0}A_p^{k_p}B_p^{l_p}\) with every exponent ≤τn, τ<1/12, the same norm comparison applies: the shared support p_0 occurs in both endpoint divisibility constants when a>0, so their combined logarithmic capacity is at least logN/(τn). Dividing by α or β requires positive shared exponent a as well as every corresponding color exponent, by local ideal containment. Subtract one from shared and from that color and iterate. Thus the only such principal products are two full-color powers with shared exponent their sum: \(a=s+t,\ k_i=s,\ l_i=t\).

If r≥2 (at least one nonexceptional factor), fix one nonexceptional coordinate in each color to zero; shared exponent and all other coordinates range independently 0..L, L=floor((1/36−δ)n), fixed δ∈(0,1/36). For difference between two box vectors write shared w∈[−L,L], color v_i,z_i∈[−L,L] with anchors zero. Subtract each color minimum using α/β relations; new color coordinates lie in [0,2L], shared becomes w−min v−min z, at most 3L. If this is negative, invert the entire difference and perform the corresponding shift; then the new shared coordinate is −w+max v+max z≥0, also ≤3L. (Their sum is the sum of color spreads.) Thus one orientation is normalized nonnegative with all exponents ≤3L< n/12. If original difference principal, the normalized product is principal, so each color constant by the preceding shared relation theorem. Undoing minimum shifts forces the original color vectors constant, hence zero by anchors. Shared difference then also zero. The shared-color box therefore injects with \((L+1)^{2r-3}\) classes. For r=1 the whole row support is p_0 only, both α and β primary ideals principal, no nontrivial box needed.

This h=1 addendum does not claim the exceptional shared higher-depth Wilson contacts have equal local α/β ideals; those are excluded in this addendum. The disjoint main theorem applies whenever no exceptional p_0 divides F. Neither case yields an unrestricted fixed-shift owner exclusion.
