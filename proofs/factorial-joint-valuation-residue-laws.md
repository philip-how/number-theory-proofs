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

## 5. Arbitrary polynomially separated comparable factorial rows

The preceding fixed integer coefficient model is not necessary for positive private residue mass. We give a general subsequence argument requiring only polynomial separation between distinct factorial indices. This is a uniform theorem even when their leading ratios coincide.

**Theorem.** Fix k≥1, m≥2, 0<δ≤1 and fixed constants 0<c_1<c_2. Choose an integer J≥1 with
\[
 J>(m^k-1)/\delta.
\]
There exist ε>0 and N_0 depending only on these fixed parameters and J such that for every N≥N_0, every k-tuple of positive integer indices satisfying c_1N≤n_i≤c_2N and |n_i−n_l|≥N^δ for i≠l, and every residue tuple r∈G=(Z/mZ)^k,
\[
 \sum_{\substack{N^{1/(J+1)}<p\le N^{1/J}\\(v_p(n_i!)\bmod m)_i=r}}
 \frac{\log p}{p-1}\ge\epsilon\log N .
\tag{5}
\]
In particular there are ≫N^{1/(J+1)} primes realizing each tuple on this fixed polynomial band, uniformly. Their actual valuation mass in every factorial n_i! is ≫log(n_i!). Setting m=2 gives abundant private primes in every one of the squarefree factorial kernels; the uniform theorem permits ratios tending to one as long as differences are at least a fixed positive power of N.

**Proof: contradiction subsequence and a finite growth flag.** If (5) fails, choose N→∞, tuples as stated, and a residue tuple r fixed on a subsequence, whose left side is o(log N). Pass to a further subsequence such that n_i/N→λ_i∈[c_1,c_2] for each i. For all vectors h∈Q^k simultaneously, after a diagonal subsequence choose limits
\[
 \beta(h)=\lim_{N\to\infty}\frac{\log(1+|h\cdot n|)}{\log N}\in[0,1].
\]
Here n is the vector of indices. The limits exist by boundedness and countability of Q^k. For h≠0 and t∈Q^×, β(th)=β(h). The triangle inequality gives β(h+h')≤max(β(h),β(h')), with equality if the two β values are unequal: in that case |h·n| dominates |h'·n| by a positive power of N (or vice versa), so cancellation is impossible. Consequently each sublevel set {h:β(h)≤b} is a Q-subspace. There are at most k distinct values of β on nonzero vectors: any strictly increasing finite list of distinct values gives a strictly increasing chain of nonzero subspaces ending in Q^k, each jump increasing the dimension by at least one. If needed add the separate value 0 for the zero vector. Write B for this finite set of possible growth exponents. In particular β(e_i)=1, β(e_i−e_l)≥δ for i≠l, and β(h)<1 implies h·λ=0.

Choose a real u in the open interval (1/(J+1),1/J) excluding the finitely many numbers b/j for b∈B,1≤j≤J and (b−b')/(j−j') for b,b'∈B,1≤j,j'≤J,j≠j'. Choose a smaller nonempty interval [a,b] containing u strictly inside (1/(J+1),1/J) and avoiding all those exceptional numbers. (Here b as upper endpoint is distinct from a growth exponent.) For each j,1≤j≤J put
\[
 L_j=\{h\in\mathbb Z^k:\beta(h)<ju\}.
\]
This is a saturated lattice, since its Q-span is the corresponding sublevel Q-subspace and multiplying an integer vector by a nonzero integer does not change β. Define the connected subtorus
\[
 H_j=\{x\in(\mathbb R/\mathbb Z)^k:h\cdot x=0\bmod1\text{ for every }h\in L_j\}.
\]
Its Haar Fourier coefficient at h is 1 if h∈L_j and 0 otherwise (choose an integral basis of the saturated lattice and extend unimodularly to a basis of Z^k). Because ju<1, every h∈L_j has h·λ=0, so each H_j contains the one-parameter line tλ mod Z^k.

**Reciprocal phases on the subtori.** Every n_i has exactly J active Legendre terms for p∈(N^a,N^b] and large N. Study the J torus blocks x_{i,j}(p)={n_i/(m p^j)} with fixed nonzero Fourier vector (h_1,…,h_J), each h_j∈Z^k. Its phase is
\[
 f(t)=m^{-1}\sum_{j=1}^J(h_j\cdot n)t^{-j}.
\]
If all h_j∈L_j, each term tends to zero uniformly in the band, indeed by a fixed power margin when h_j≠0 (β(h_j)<j a due choice of band; if β=0 use the bound |h_j·n|≤N^{o(1)}). Hence e(f(p))=1+o(1) uniformly and the logarithmic prime sum of that mode equals the zero-frequency sum plus o(P) on every cropped dyadic interval I⊂[P,2P].

Otherwise at least one β(h_j)−ju>0. Among all nonzero columns there is a unique maximizing j_0, since no crossing occurs anywhere on [a,b]. Its exponent is positive with a fixed margin and exceeds every other exponent by a fixed margin uniformly on this closed band. Thus the normalized magnitude F=|h_{j_0}·n|/(mP^{j_0}) lies between fixed positive powers of P (using β>0 for that column), and all other reciprocal terms have polynomially suppressed ratios uniformly. These ratios remain suppressed for every fixed derivative order, including the Type II difference phase: each inverse-power difference introduces the same distance factor |l_1−l_2|/L up to constants, as in Section 1. The proof of (3) therefore applies with this dominating j_0, even if it is not the least nonzero index. It uses only a unique dominating term and polynomial bounds on frequency magnitude, not least-degree dominance as such. Every such mode contributes O(P^{1−τ}) for some τ>0 depending on the fixed h and the selected band. For columns with β=0, coefficients are at most N^{o(1)} and their smaller exponents also give the required suppression. The bound is uniform over cropped intervals I.

The resulting Fourier averages are precisely those for the product Haar probability on H_1×...×H_J: for each frequency the main term is its Fourier coefficient times Σ_{p∈I}log p, with error o(P), uniformly over I. Apply Riemann-integrable indicator envelopes exactly as before, now relative to this product Haar probability. Each relevant discontinuity x_{i,j}=t/m is Haar-null on H_j, since e_i∉L_j (β(e_i)=1), and a nontrivial coordinate character of a connected torus has uniform circle pushforward. One can make the ambient continuous envelopes by small neighborhoods of the finite discontinuity set, whose measure under the product Haar tends to zero; uniformly approximate the continuous functions by trigonometric polynomials. This proves the indicator asymptotic with no boundary ambiguity.

Write μ_j for the law on G of the vector g(x)_i=floor(m{x_i}) at Haar-random x∈H_j. By Legendre the joint valuation residue tuple has limiting distribution μ_1*...*μ_J, the convolution of these independent block laws. Summing cropped dyadics and Abel summation as in Section 2 gives, along the contradiction subsequence,
\[
 \sum_{\substack{N^a<p\le N^b\\(v_p(n_i!)\bmod m)_i=r}}
 \frac{\log p}{p-1}
 =\big((b-a)(\mu_1*...*\mu_J)(r)+o(1)\big)\log N .
\tag{6}
\]

**Full support even with varying subtori.** Every μ_j has 0 in its support: take x=tλ mod1 with t>0 sufficiently small so all coordinate representatives lie in (0,1/m); the point lies in H_j and an open H_j-neighborhood has the same zero pattern. For each 1≤j≤m^k−1 we have ju<δ by the choice of J. Hence neither e_i nor e_i−e_l belongs to L_j. In the character lattice Z^k/L_j of H_j, all coordinate characters are nonzero and pairwise distinct. They evaluate positively on the linear functional induced by λ, since e_i·λ=λ_i>0 and L_j annihilates λ. Expressing them in a basis identifies H_j with a torus and these characters with integer row vectors satisfying the same sign and distinctness hypotheses as the row vectors A_i of Section 3. The maximal-multiplier jump argument there then proves that the support of μ_j generates G. This does not require the supports for different j to be identical.

Starting with reachable set S={0}⊂G, adding any support containing 0 cannot decrease S. If T generates G, 0∈T, and a nonempty S is not all G, then |S+T|>|S|: equality forces S+t=S for every t∈T (translations preserve size), and hence S invariant under all of G, impossible unless S=G. Thus after m^k−1 generating-support steps, the support of their sum is all G. Subsequent supports contain 0, so retain every pattern. Therefore (μ_1*...*μ_J)(r)>0 for every residue tuple r. Each supporting combination has positive probability because the finite support entries do. Formula (6) contradicts the assumed o(log N) mass in the larger band of (5). Compactness/contradiction gives a fixed uniform ε>0 and N_0 as claimed. No explicit numerical value is asserted. This proof works under arbitrary polynomially separated indices; no fixed ratio approximation, rational-independence assumption on λ, or bounded-shift assumption is required.

Finally each prime in the band has reciprocal log weight O(log N/N^{1/(J+1)}), giving the stated count. Legendre replacement v_p(n_i!)=n_i/(p−1)+O(log N/log p), summed to O(N^{1/J}log N), is o(N log N) because J>1 (indeed J> (m^k−1)/δ≥1). Thus actual valuation mass also has uniform positive fraction. This is a statement about n_i!, not n_i!+c.
## 6. Sharper support bound for prime-power moduli

When m is a prime power, m=p^v, the support argument in Sections 3 and 5 can use just k(m−1) generating-support levels, even if their supports vary. Thus the J≥m^k−1 bound of Sections 1–4 can be replaced by J≥k(m−1), and the choice in (5) can be improved to J>k(m−1)/δ. In particular the parity case m=2 permits J>k/δ, rather than an exponential dependence on the number of rows.

Here is a direct finite group algebra proof. Let G=(Z/mZ)^k and let T_1,...,T_L⊂G each contain zero and generate G, with L=k(m−1). Work in the group algebra R=F_p[G], with basis [g] for g∈G, multiplication [g][h]=[g+h], and variables X_i=[e_i]−1 for the standard basis e_i. Then
\[
 R\cong\mathbb F_p[X_1,...,X_k]/(X_1^m,...,X_k^m).
\]
In characteristic p, X_i^m=[m e_i]−1=0; the quotient maps onto the group algebra, both having dimension m^k, so the displayed isomorphism is exact. The augmentation ideal I=(X_1,...,X_k) sends each [g] to 1 under the augmentation map; its linear quotient I/I² is the k-dimensional vector space spanned by X_i. Since each T_j generates G, the reductions of its elements modulo p span F_p^k. The classes [t]−1 modulo I² are exactly the linear forms Σ_i(t_i mod p)X_i, so they also span I/I².

Partition the L levels into k groups of m−1 levels. For each level j assigned to coordinate i, choose a linear combination Q_j of elements [t]−1 with t∈T_j whose class modulo I² is X_i. Such Q_j is supported in T_j (because 0∈T_j). The product of all L such Q_j is exactly
\[
 \prod_{j=1}^L Q_j =\prod_{i=1}^k X_i^{m-1}.
\]
Indeed substituting any term of degree ≥2 from one factor raises the total degree above k(m−1), which vanishes in the truncated polynomial ring. In F_p[Y] we have (Y−1)^(m−1)=1+Y+...+Y^(m−1), because (Y−1)^m=Y^m−1. Thus X_i^(m−1)=Σ_{a=0}^{m−1}[a e_i], and the product is Σ_{g∈G}[g], with every coefficient nonzero. Since the product's support lies in T_1+...+T_L, that sumset is all G. Repeating a common support or adding later supports containing 0 gives the stated convolution consequences. No probability or independence assumption beyond the Haar block law is used in this finite group argument.

## 7. Polynomial-size indices without comparability

The uniform theorem of Section 5 also holds under the broader size assumptions
\[
 N^\alpha\le n_i\le C N,\qquad |n_i-n_l|\ge N^\delta\ (i\ne l)
\]
with any fixed 0<α,δ≤1 and fixed C>0. In this case choose J>L/min(α,δ), where L=m^k−1 in general or L=k(m−1) for prime-power m. The same lower bound (5), prime count, and a positive fraction of the actual valuation mass hold uniformly; no lower bound on the leading ratio n_i/N is needed.

Proof: extract the same β growth flag on a contradiction subsequence, now β(e_i)≥α and β(e_i−e_l)≥δ. Choose an interior band [a,b] avoiding all growth thresholds and crossings as in Section 5. Use all J Legendre terms, with inactive terms omitted or set to zero. For each level j and coordinate i, the strict growth gaps imply: if β(e_i)<ju, then n_i/p^j→0 uniformly on the band, so the corresponding floor term is identically zero; if β(e_i)>ju, it grows by a positive power of N. The lattice L_j and subtorus H_j from Section 5 are still valid, with e_i∈L_j for precisely the inactive coordinates. Thus H_j fixes those coordinates at zero. The joint weighted Weyl proof is unchanged; when applying indicator envelopes, take the residue function to be identically zero in each inactive coordinate and use the usual floor function only on active coordinates. Each active e_i∉L_j, so its discontinuities are still Haar-null. Formula (6) follows exactly as before.

We replace the positivity argument using λ by a finite-dimensional projection argument, since the original leading ratios may vanish. Choose a fixed rational basis h_s of the low-growth subspace spanned by L_j. Under the fixed Euclidean inner product, the orthogonal projection of n to this subspace has norm O(Σ_s |h_s·n|), since its matrix is fixed and the coordinate Gram matrix invertible. As every β(h_s)<ju by definition, this norm is O(N^(ju−ε_j)) for some ε_j>0 along the subsequence (if the subspace is zero the projection is zero). Every active n_i, however, is at least N^(ju+ε'_j) for some ε'_j>0, by the strict inequality β(e_i)>ju. Thus the vector y obtained by subtracting the low-growth projection has strictly positive coordinates at every active index and exactly zero coordinates at inactive indices (since e_i∈L_j in that case). It is orthogonal to L_j. The line t y modulo the standard integer lattice is in H_j, and a sufficiently small positive t makes every active coordinate lie in (0,1/m). Therefore zero is in the support of μ_j, including the completely inactive case.

For each of the first L levels we have ju<min(α,δ), so all coordinates are active and their characters in Z^k/L_j are nonzero and pairwise distinct. The positive vector y defines a functional on this quotient taking every coordinate character to a strictly positive value, providing exactly the orientation condition for the maximal-multiplier hyperplane jump argument of Section 3. Consequently each of the first L supports generates G. The finite-group support growth argument (or Section 6 for prime powers) gives full support after these L levels, retained on adding the other supports containing zero.

This proves the same contradiction to o(log N) prime mass. Uniformity follows by contradiction as before. For actual valuation mass, the Legendre approximation error O(N^(1/J)log N) is now o(n_i log N) uniformly since 1/J<α, whereas n_i≥N^α. Also log(n_i!) is comparable with n_i log N. This completes the stronger result.

As a Diophantine corollary, for fixed nonzero coefficient classes a_i modulo m, the rational factorial ratio ∏(n_i!)^{a_i} cannot be an mth power for sufficiently large N under these assumptions: use the standard-basis residue pattern of an index whose coefficient is nonzero. The stronger statement is the abundance of such private patterns on a prescribed polynomial prime band, not merely perfect-power exclusion. No result about the squarefree kernel of n!+c is implied.


## 8. Restriction to any fixed reduced prime residue class

The joint residue laws in Sections 1–7 remain valid with primes restricted to a prescribed fixed reduced residue class p≡b mod q. For Sections 1–4, multiply the main term on the right of (1)–(2) by 1/φ(q), retaining o(log N) and o(log(n_i!)) errors respectively. For Sections 5–7, there is a uniform positive ε in the lower bound (5) with this restriction (depending additionally on fixed q,b). The same polynomial prime count and actual valuation mass conclusions hold. Here q≥1 and gcd(b,q)=1, with q=1 interpreted as all primes.

Proof. We need the analogue of the reciprocal exponential-sum estimate (3) on every cropped dyadic subinterval I⊂[P,2P], also for the more general unique-dominating reciprocal phase of Section 5. For a fixed Dirichlet character χ modulo q, extended by zero on nonunits, we claim
\[
 \sum_{p\in I}(\log p)\chi(p)e(f(p))=O(P^{1-\tau})
\]
under exactly the same derivative dominance and polynomial frequency bounds, with constants now allowed to depend on q. To see this apply the same Vaughan decomposition to Λ(n)χ(n)e(f(n)). The completely multiplicative twist χ(ml)=χ(m)χ(l) simply inserts character factors in each convolution variable (and similarly when there are three convolution factors prior to grouping). The coefficient magnitudes in the grouped Type I and Type II sums are thus bounded as before. In Type I, after fixing outer variable m, the inner sum has χ(l) factor and perhaps log l. Remove log l by partial summation as before. Split the interval of l values into the q arithmetic progressions modulo q, where χ(l) is constant on each. For l=qt+b', with fixed residue representative b', the phase becomes f(m(qt+b')); the t-scale is comparable to L/q for inner scale L→∞. At each fixed derivative order d' the derivative with respect to t multiplies the original l-derivative by q^(d'), so the normalized derivative parameter on scale L/q is still comparable to F. Since q is fixed, the polynomial bounds in P, one-sign property, and dominance comparisons required by the derivative estimate persist. The inner arithmetic progression is an integer interval in t, so the fixed-order derivative bound applies uniformly. Summing at most q progressions costs only a fixed factor.

For Type II, both χ(m) and χ(l) are absorbed into the two coefficient sequences (each has modulus at most one), and the Cauchy–Schwarz estimate and difference-phase derivatives are literally the same as without χ. Thus both parts retain a positive fixed power saving, and prime powers cost O(P^(1/2)(log P)^2) as before. This proves the twisted estimate, uniformly over the finitely many χ modulo fixed q. Orthogonality
\[
 \mathbf1_{p\equiv b\bmod q}=\frac1{\varphi(q)}\sum_{\chi\bmod q}\overline{\chi(b)}\chi(p)
\]
for primes coprime to q then proves the restricted estimate for all nonconstant (nonvanishing-phase) Fourier modes. Primes dividing q are not in the reduced class and contribute nothing. For the Fourier modes whose phase tends uniformly to zero (the trivial character on the product subtori in Sections 5–7), the restricted prime sum is simply the AP zero-frequency weighted prime sum plus o(P) by Chebyshev's upper bound.

Therefore the identical Riemann envelope and Abel summation arguments apply, with each Haar mean multiplying the AP prime weight rather than the unrestricted prime weight. The classical PNT in fixed arithmetic progressions gives θ(x;q,b)=x/φ(q)+o(x); partial summation yields
\[
 \sum_{p\le x,\ p\equiv b\bmod q}\frac{\log p}{p-1}
 =\frac1{\varphi(q)}\log x+o(\log x).
\]
For every fixed positive exponent band (N^a,N^b] (the exponent endpoints here are not the residue representative), the corresponding restricted mass is ((b−a)/φ(q)+o(1))log N. At endpoint bands approaching 0 or 1 use the same truncation argument and bound omitted AP mass by the unrestricted Chebyshev/Mertens weight estimate.

In the subsequence proof of the uniform lower bound (5), the selected band and product torus law therefore give the positive leading coefficient (b−a)μ_1*...*μ_J(r)/φ(q), instead of the unrestricted coefficient. This is still strictly positive. The same contradiction proves a uniform fixed ε>0, and the same Legendre error and prime-count conversion finish. No uniformity in moduli q growing with N is asserted.

This permits simultaneously prescribing any factorial valuation pattern and a fixed quadratic nonresidue character constraint on the prime (choose a reduced class modulo its fixed conductor on which the character is −1). The result still concerns primes interacting with actual factorial valuations, not squarefree recurrence of shifted factorials.