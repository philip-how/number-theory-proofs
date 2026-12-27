# Uniform unbounded archimedean house of integral branch separators at an actual native square owner

*AI-assisted proof, 27 December 2026.* This is a valuation-sensitive method barrier, not an exclusion of the owner. The house means max_{sigma:L→C}|sigma gamma|.

Let p be an actual native square owner, ord_p2=m=2N, p=1+m t, h=v_p(2^N+1)>=2. In L=Q(theta), theta^p=2, the maximal order O has index p over Lambda=Z[theta], and omega=(theta-2)^(p-1)/p supplies a generator of O/Lambda. As in the [pure-radical normalization](dyadic-radical-squarefree-ideal-normalization.md) and [integral trace-lattice calculation](dyadic-native-square-owner-integral-trace-lattice.md), the two p-prime branches P1,P2 both reduce theta to2, with omega residues 0,-1 respectively. Hence an integral element has distinct residues at those two primes if and only if it lies outside Lambda. This holds for all actual h>=2, not only h=2.

For gamma∈O outside Lambda, write gamma=sum_{k=0}^{p-1} a_k theta^k. Reducing coefficients modulo integers gives a_k ≡ j 2^(p-1-k)/p mod Z for some j∈{1,...,p-1}, by binomial expansion of omega modulo p. Under all p embeddings, discrete Fourier Parseval gives
sum_sigma |sigma gamma|² = p sum_{k=0}^{p-1}|a_k|² 2^(2k/p).
Thus house(gamma)² >= sum_k |a_k|² 2^(2k/p).

Write H=<2> in F_p^× (size m) and let c(x) denote the centered integer representative in (-p/2,p/2) of a residue x. The first p-1 coefficients repeat the multiplicative coset jH exactly t times, so at minimum
house(gamma)² >= t p^(-2) sum_{x∈jH} c(x)².
Since -1∈H, the coset is symmetric, and m distinct nonzero centered residues have squares sum at least 2 sum_{i=1}^{m/2} i² = m(m+1)(m+2)/12. This gives the earlier exact bound
house(gamma)² >= (p-1)(m+1)(m+2)/(12p²).

## Uniform doubling improvement (no relative-height constraint)

Put K=ceil(log_2 p). In the cyclic doubling orbit of any coset jH, every consecutive block of K centered residues contains a large residue of absolute value >=p/4. Otherwise each doubling before the block ends has no centered wrap, so the absolute values double successively from a nonzero integer, making the last at least 2^(K-1)>=p/2, a contradiction. Counting blocks cyclically gives at least m/K large residues, and thus sum c(x)² >= m p²/(16K). The resulting house bound is >=sqrt((p-1)/(16K)), already uniformly unbounded as p→infinity.

For a sharper constant, partition the cyclic orbit into blocks ending at consecutive large residues. Every block length ell<=K. Each earlier residue in that block is small and doubles exactly until the terminal residue, so the normalized squared sum of the block is at least
(1/16) sum_{u=0}^{ell-1}4^(-u) = (1/12)(1-4^(-ell)).
The function (1-4^(-x))/x is decreasing for x>0 (differentiate; exponential exceeds its tangent). Summing the blocks, with total length m, yields
sum_{x∈jH} c(x)²/p² >= m(1-4^(-K))/(12K).
Hence the exact uniform improvement
house(gamma) >= sqrt((p-1)(1-4^(-K))/(12K)).
No restriction on p versus m is needed. In particular every integral branch separator at any sequence of actual native W primes with p→infinity must have unbounded house. This covers exponential-height owners as well as polynomial-height ones.

An optional exact factor strengthens all these estimates: since coefficients repeat their fractional modulo-one patterns every m, retain the archimedean weights over the t repeats and drop only the within-block weight >=1. Replace t in any preceding lower bound by
G_t=sum_{u=0}^{t-1}2^(2um/p) = (2^(2(p-1)/p)-1)/(2^(2m/p)-1) >= t.
For t→infinity the ratio G_t/t tends to 3/(2 log 2), improving the constants. This works regardless of which integer shifts were chosen in individual coefficients.

## Elementary equidistribution enhancement when m is large

One can also obtain a stronger estimate in the range m / sqrt(p)→infinity, by standard Gauss sums alone. Define g(x)=c(x)^2/p² on F_p and use normalized additive Fourier coefficients. Its mean is (p²-1)/(12 p²), since sum centered squares over all residues is p(p²-1)/12. The Fourier coefficients away zero have sum of absolute values O(1), uniformly in p: the cyclic second difference of g equals 2/p² away from the wrap near ±(p-1)/2, with O(1/p) at the O(1) exceptional locations, so its total absolute sum is O(1/p); thus |g_hat(r)| |e^(2πir/p)-1|²=O(1/p²), and using min(r,p-r) gives |g_hat(r)|=O(1/min(r,p-r)^2).

For every nonzero additive frequency the character expansion of the multiplicative coset jH yields |sum_{x∈jH} e^(2πirx/p)|<=sqrt(p)+1 by the ordinary Gauss sum modulus sqrt(p) for nontrivial multiplicative characters (the trivial complete sum is -1). Hence
sum_{x∈jH} g(x)= m(p²-1)/(12p²)+O(sqrt(p))
uniformly in j. In particular if m/sqrt(p)→infinity, then the sum equals (1/12+o(1))m and house(gamma)>=sqrt((1/12-o(1))(p-1)). This applies when p<=m^(2-epsilon) for any fixed epsilon>0, strengthening the elementary distinct-residue bound in that range.

## Scope

These lower bounds concern integral elements separating the two actual p-branches, regardless of whether the branch ideals are principal. The polynomial f=1+theta^N itself has bounded house, but lies in Lambda and vanishes at both branches, so no contradiction. Standard extraction from the pure radical normalization uses a large-house element omega+1 to select the ramified branch, consistent with the barrier. Norm constraints alone do not imply bounded house of a generator of a prime ideal (units can distort conjugates), so this does not exclude the owner or assert its branch nonprincipal. A further argument would have to force an integral separator of uniformly bounded house (or otherwise violate the sharp lower bound) from the singleton assumption; none established.
