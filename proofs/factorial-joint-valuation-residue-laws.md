# Joint factorial valuation residue laws for independent and commensurable exponent rays

AI-assisted proof note, 30 December 2026. Extension of the prime-reciprocal argument of Ma Yicen, *Weighted equidistribution of factorial prime valuations in fixed power bands*, arXiv:2609.37460, to joint factorials, including fixed rational ratios. The joint reciprocal-phase method builds on classical prime exponential sums and the extension to boundedly many phases discussed by Matomäki, Radziwiłł, Shao, Tao and Teräväinen in [Singmaster's conjecture in the interior of Pascal's triangle](https://arxiv.org/abs/2106.03335). No priority claim. No fixed-shift squarefree recurrence consequence: these are actual factorial kernels, not kernels of n!+c.

**Setup.** Fix k≥1, d≥1, modulus m≥2, and pairwise distinct nonzero row vectors A_i∈Z^d, 1≤i≤k. Let M(N)∈Z^d and let λ∈R^d have rationally independent coordinates, with M(N)/N→λ. Suppose A_i·λ>0 for every i. Let
\[
 n_i(N)=A_i\cdot M(N)+b_i(N),\qquad |b_i(N)|\ll 1
\]
be positive integers. The bounded offsets may vary arbitrarily. In fact one may take offsets (N^{o(1)}), or (o(N^a)) on the stated fixed band; the proof uses only their perturbation tending uniformly to zero there. This setup includes d=k,A_i independent coordinate vectors with Q-independent positive ratio limits; d=1 and A_i distinct positive integers includes all distinct fixed positive rational ratios after common scaling (with bounded rounding).

For a fixed positive integer J and exponents
\[
 \frac1{J+1}<a<b<\frac1J,
\]
let μ be the probability law on the finite abelian group G=(Z/mZ)^k of the vector
\[
 g(x)_i=\lfloor m\{A_i\cdot x\}\rfloor\pmod m,
 \qquad x\text{ Haar-uniform on }(\mathbb R/\mathbb Z)^d.
\]
Then for every residue vector r∈G,
\[
 \sum_{\substack{N^a<p\le N^b\\ (v_p(n_i!)\bmod m)_i=r}}
 \frac{\log p}{p-1}
 =\big((b-a)\mu^{*J}(r)+o(1)\big)\log N,
\tag{1}
\]
where μ^{*J} is the J-fold convolution. In particular for every i the corresponding actual valuation mass is
\[
 \sum_{\substack{N^a<p\le N^b\\ (v_p(n_l!)\bmod m)_l=r}}v_p(n_i!)\log p
 =\big((b-a)\mu^{*J}(r)+o(1)\big)\log(n_i!).
\tag{2}
\]
Moreover μ^{*J}(r)>0 for every r whenever J≥m^k−1 (any J≥1 if m^k−1=1). Consequently for m=2, writing n_i!=K_i V_i² with K_i squarefree, each K_i has ≫N^a private prime factors absent from every other K_l, for any such J and a,b. All squareclasses K_i in Q×/Q×² are independent for sufficiently large N. More generally for each fixed m every pattern of valuation residues modulo m occurs on ≫N^a primes; hence the classes of n_i! in Q×/Q×^m have full independent product subgroup (a nonzero coefficient vector mod m gives a nonzero valuation at a prime with the corresponding standard-basis residue).

## 1. Joint reciprocal phase estimate

Fix a dyadic interval I⊂[P,2P] cropped to the band (N^a,N^b]. For every sufficiently large N all factorials have exactly J active Legendre terms on this band, since their arguments satisfy n_i~(A_i·λ)N, and both exponent inequalities are strict. Consider all dJ reciprocal coordinates
\[
 x_{l,j}(p)=\{M_l(N)/(m p^j)\},\qquad 1\le l\le d,\quad 1\le j\le J.
\]
For a nonzero fixed integer Fourier vector h=(h_{l,j}), let j_0 be the least j for which the column h_{l,j} is nonzero. The phase is
\[
 f(t)=\sum_{j=1}^J c_j(N)t^{-j},\qquad
 c_j(N)=m^{-1}\sum_l h_{l,j}M_l(N).
\]
The leading coefficient c_{j_0}(N)/N tends to m^{-1}Σ h_{l,j_0}λ_l≠0 by rational independence. Every later coefficient is O(N). For derivative order q fixed, the normalized leading term at t≈P thus has magnitude ≍F, F=N/P^{j_0}, and other terms have relative size O(P^−1). Because a,b strictly inside the band, P≍N^u with a≤u≤b up to a factor 2, and F lies between fixed positive powers of P. Apply Ma's §2 Lemma 2.1 and §3 Type I/II argument, or equivalently the classical Vaughan/derivative decomposition in Matomäki et al., proof of arXiv v1 Proposition 1.12: after fixing the small variable in Type I, derivatives remain dominated by the leading reciprocal term. In a Type II difference f(xl_1)−f(xl_2), the common magnitude parameter becomes F|l_1−l_2|/L, and the ratio of higher-to-leading terms is still O(P^−1), including adjacent l_1,l_2 by the mean value theorem for each inverse-power difference. Remove |l_1−l_2|≤L P^−η/2 where F≥P^η; the remaining parameters are again bounded between fixed positive powers. The exact Vaughan support and Cauchy bounds are those in Ma §3. They give for some τ>0
\[
 \sum_{p\in I}(\log p)e(f(p))=O(P^{1-\tau})
\tag{3}
\]
uniformly for all cropped subintervals I. The fact c_j(N) may vary with N is harmless: the leading ratio limit gives uniform two-sided derivative constants and all higher-to-leading coefficient ratios are bounded. No growing frequency range is needed.

By trigonometric polynomial upper/lower approximations to any fixed Riemann-integrable indicator on the dJ-torus, (3) implies that its logarithmically weighted prime count on every I equals its Haar mean times Σ_{p∈I}log p plus o(P), uniformly. This is exactly the elementary weighted Weyl criterion: approximate from above and below with arbitrarily small integral discrepancy, use (3) on nonconstant frequencies and Chebyshev on the zero coefficient. No PNT in short intervals is needed.

## 2. Valuations and convolution law

For every l,j, putting x_{l,j}={M_l/(m p^j)}, we have
\[
 \lfloor n_i/p^j\rfloor\equiv
 \left\lfloor m\left\{A_i\cdot x_{\bullet,j}+\frac{b_i(N)}{m p^j}\right\}\right\rfloor\pmod m .
\]
This follows from floor(mp) modulo m depending only on {p}, with integer parts of M_l/(m p^j) removed since A_i integral. If the perturbation b_i/(m p^j) is ignored, the residue is exactly g(x_{\bullet,j})_i. The difference matters only within o(1) distance of one of finitely many hyperplanes A_i·x=k/m mod1. These hyperplanes are Haar-null because A_i≠0. To handle possible boundary points rigorously, for each fixed ε'>0 the exceptional prime vectors for sufficiently large N lie inside the fixed ε'-neighborhood of those hyperplanes, whose Haar measure is O(ε'). Riemann approximation and (3) bound their log-prime mass by O(ε'P)+o(P) on any cropped I. Let ε'→0. This gives error o(P) uniformly, even for varying bounded offsets.

The full valuation residue vector is the sum of the contributions j=1,…,J, by Legendre. Under Haar measure on the dJ torus the J blocks are independent, giving the law μ^{*J}. Its indicator is Riemann integrable since discontinuities lie on the finite union of the above hyperplanes. Thus weighted Weyl gives
\[
 \sum_{p\in I}(\log p)\big(\mathbf1_{\text{residue vector}=r}-\mu^{*J}(r)\big)=o(P).
\]
Abel summation with weight 1/(p−1), using the uniform bound for all initial subintervals of I, gives o(1) per dyadic. Sum O(log N) dyadics. The elementary estimate
\[
 \sum_{p\le x}\frac{\log p}{p-1}=\log x+O(1)
\]
follows by summing Legendre's approximation at integer floor x and using Chebyshev and Stirling. This proves (1). For valuation mass use the uniform error |v_p(n_i!)−n_i/(p−1)|≪(log N)/(log p); multiplying by log p and summing all p in the band costs O(N^b log N)=o(N log N), proving (2).

## 3. Full support after enough Legendre levels

The support of μ consists of residue vectors attained on open cells away from the hyperplanes; each cell has positive Haar measure. It contains 0: choose x represented by a sufficiently small positive scalar multiple of λ, so every A_i·x is positive and <1/m. The image vector is identically zero on a neighborhood.

We show that this support generates G. Suppose not. A nontrivial character of G would be trivial on the support. Write that character as exp(2πi Σ_i h_i g_i/m), where some h_i is nonzero modulo m. Among the A_i with h_i≠0, select any proportionality family and within it a row A_i=c_i B of largest multiplier c_i, where B is a primitive integer character. All multipliers in this family are positive after orienting B, since A_i·λ>0; they are distinct by the row-vector hypothesis. Consider the subtorus translated by B·x=1/(m c_i) mod1. At that hyperplane g_i jumps by one when B·x crosses upward. No smaller multiplier in the same active family jumps: its value is m c_j B·x=c_j/c_i∈(0,1). Any larger multiplier in the same family has h_j=0, so its jump is irrelevant. For each nonparallel active row, its jump hyperplanes do not contain the chosen primitive-character translate: their intersection is a proper lower-dimensional subset, because their characters are nonproportional. Thus there exists a point on the chosen translate where no nonparallel active row jumps, by avoiding finitely many such subsets. For d=1 all rows are proportional, so this argument is simply the unique smallest positive jump among active rows.

In sufficiently small neighborhoods on its two sides, the active coordinates other than i remain constant while coordinate i increments by one modulo m. Choose interior points away also from irrelevant jump hyperplanes; both resulting full vectors lie in the support. Their character values differ by exp(2πi h_i/m)≠1, contradiction. Hence no nontrivial character annihilates the support, so the support generates G.

Since G finite, the additive semigroup generated by this support is G (inverses are positive multiples). The directed Cayley graph from 0 using support as increments therefore reaches every group element by a simple path of at most |G|−1 steps; otherwise delete a cycle. As 0 belongs to the support, pad each path with zero increments to any length J≥|G|−1. Every increment has positive μ-probability, giving μ^{*J}(r)>0 for all r.

For any such J and any fixed interior a,b, (1) now gives positive constant times log N in every residue pattern. Each prime p≥N^a contributes at most O(log N/N^a), so there are ≫N^a such primes. Taking pattern e_i for m=2 yields private prime factors for each K_i, proving independence. For arbitrary m and a nonzero coefficient vector l modulo m, select a coordinate i with l_i≠0 and use pattern e_i; the product ∏(n_i!)^{l_i} has valuation l_i modulo m at such p and cannot be an mth power.

## 4. Independent-ratio special case and scope

If d=k and A_i are coordinate unit vectors, g(x) has independent uniform residues under Haar measure, so μ is already uniform and μ^{*J} uniform for every J. The same holds when the rows have rational rank k, by surjectivity of the integer torus homomorphism to the k-torus. In this case patch all fixed interior bands away from reciprocal endpoints and then let the omitted total logarithmic width tend to zero, as in Ma's full-band proof. Thus (1)–(2) extend to every fixed band 0≤a<b≤1, with μ^{*J}(r)=m^(−k) independent of J (outer p beyond min n_i or p between N and n_i have total logarithmic prime weight O(1), since all n_i~constant·N).

The commensurate case may have nonuniform μ^{*J} and needs the convolution law; the preceding support argument supplies private primes even for distinct integer multiples of one underlying n. This does not cover sequences with coincident row vectors and bounded shifts, where factorials differ by a bounded number of factors and joint residue law is generally diagonal on almost all large primes. It also does not prove squarefree recurrence for n!+c. The qualitative squareclass independence of linearly separated factorial indices also follows by a simpler triangular argument using primes between consecutive index sizes. The stronger content here is the private standard-basis residue patterns and the explicit positive logarithmic prime masses for every residue pattern. The relation to existing joint reciprocal phase methods is explicit; no priority claim.