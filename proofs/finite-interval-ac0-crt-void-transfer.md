# Transferring a full CRT avoidance probability to subexponential moduli on actual intervals

AI-assisted proof note, 24 December 2026. New finite-interval transfer using a bounded-independence theorem from circuit complexity. The application establishes unconditionally a large set of actual shifted-power rows avoiding an entire specified fixed finite menu of tame phases through a subexponential rank cutoff, even when the actual reciprocal intensity is unbounded (the latter is verified under the named Dedekind ERH). This does not cover unrestricted large prime-square owners or settle either fixed-shift squarefree-infinitude question.

## 1. General finite-interval CRT transfer

For any fixed C>0 and 0<α<1/3, let S→∞ and D→∞ satisfy log D≤(log S)^α. Take any family of at most D^C congruence events E_i={u≡a_i mod b_i}, 2≤b_i≤D, including arbitrary repetitions and residue assignments. Let β be the fraction of residues modulo Q=lcm_i b_i avoiding every event. Then on every actual integer interval of S consecutive integers the fraction β_I avoiding all satisfies

                 |β_I−β|≪_C D^(-1).                              (1)

The modulus Q may far exceed S. No independence of the original events is asserted.

For each prime q|Q set A_q=v_q(Q); q^{A_q}≤D because this is the maximum q-power dividing a single input modulus. Under uniform measure modulo Q the residues r_q= u mod q^{A_q} are mutually independent, and their base-q digits are independent uniform digits in {0,...,q−1}. Under uniform measure on I, a collection of j prime coordinates has total variation distance at most (∏ q^{A_q})/S≤D^j/S from its full-CRT distribution: the count of each residue modulo the indicated product differs from S/product by at most 1.

Lift each base-q digit v to a random real y=(v+V)/q, with fresh independent V uniform on [0,1) for every digit, and record its first K binary bits (the null dyadic endpoints may be given either convention). Take K=ceil((C+5)log_2 D). In the full CRT experiment these bits, grouped or not, are exactly independent fair bits, because uniform v and independent V give uniform y. In the interval experiment any collection of at most r distinct bits involves at most r prime coordinates; by the preceding CRT count and contraction of total variation under randomized maps, its law is D^r/S-close to uniform. This statement includes any repetitions of a prime coordinate across the selected bits. There are N≤D log_2(D) K bits.

The digit equality v=j is equivalent to y in [j/q,(j+1)/q). Replace this interval by the union of K-bit dyadic cells meeting it (an enlarged interval), or by the union of cells contained in it (a contracted interval). The exact and modified digit tests differ only in at most two endpoint cells of length 2^{-K}, under uniform y. Congruence E_i is a conjunction of the specified low base-q digits over q^{v_q(b_i)}||b_i, with at most log_2 D such tests. The enlarged events are pointwise supersets of the true events and contracted events are subsets. Under the full CRT uniform bit experiment the discrepancy in the corresponding avoid-all probability is at most 2D^C log_2 D·2^{-K}=O(D^{-4}log D), by the union bound over every digit test (which needs no joint independence).

Circuit representation: the accepted K-bit integers for each modified digit equality form a single contiguous interval (possibly empty), which is the disjoint union of at most 2K+2 dyadic prefix cylinders by the binary interval decomposition. Each cylinder is a conjunction of bit literals. Distribute the conjunction over the digit tests for one phase event: a DNF with at most (2K+2)^{log_2 D} conjunctions results, since there are at most log_2 D tests. Taking the OR over the entire list, the union of forbidden events is a DNF of at most m=D^C(2K+2)^{log_2 D} clauses. Its complement is a CNF with that many clauses. In particular log m=O_C(log D·loglog D), despite the expansion; the number N of underlying bits has not increased. This is a depth-two representation for either enlarged or contracted events.

Use the Bazzi–Razborov theorem ([Razborov, A simple proof of Bazzi's theorem, Theorem 1](https://people.cs.uchicago.edu/~razborov/files/bazzi.pdf), also stated as Theorem 1 in [Mark Braverman, Poly-logarithmic independence fools AC0 circuits](https://www.cs.toronto.edu/~mbraverm/Papers/FoolAC0v7.pdf)): r=O(log²(m/ε)) exact r-wise independence fools m-clause DNF/CNF to additive error ε. The approximate-independence transfer of Alon–Goldreich–Mansour (Theorem 3 in Braverman's paper) states that a (δ,r)-approximation on N bits is within N^rδ in total variation of an exact r-wise independent distribution. Take ε=D^{-1}/2 and r=ceil(O_C((log D)^2(loglog D)^2)). If r≥N we may instead use the direct joint CRT estimate on all the bit coordinates. Otherwise take δ=D^r/S; then

 log(2N^rδ/ε)≤O_C((log D)^3(loglog D)^2)−log S→−∞

by α<1/3, so N^rδ=o(ε). The actual augmented-bit experiment therefore has modified avoidance probabilities within D^{-1} of their full CRT values. Sandwich the true avoidance probability between the enlarged-event and contracted-event avoid probabilities, and use the uniform endpoint discrepancy above. This gives (1) without any estimate on Q itself. Integers in I are the original sample; auxiliary uniform reals are only a proof device, not a change of sampling.

## 2. Full CRT void for a rough prime-form menu

We use the fixed-menu two-form upper sieve from [§29 of the phase note](shifted-primitive-rough-rank-unsaturation.md). For fixed finite positive integer coefficients K, every record has P0-rough rank P0<b≤D with p=Kb+1 prime, and an arbitrary designated residue mod b. Allow a fixed bounded number of records per K,b (e.g. two signs). Put t0=log P0 and

                         R=1+log log D/t0.

Assume P0→∞, D≥P0. We shall use P0 as a small power of log log S below. Write m_g=∑_{records:g|b}1/b, including m_1=λ (total harmonic intensity). For squarefree P0-rough g>1 the elementary sieve, keeping the omission product rather than assuming it tends to 1, gives

                  m_g≪_K R f(g)/g,    f(g)=∏_{q|g}(1−1/q)^(-1). (2)

For completeness write b=gm. The m=1 case costs O_K(1/g). In dyads Y<m≤2Y, Y≥P0/2, sift m of primes through min(P0,Y^ε0) and prime form Kgm+1 through Y^ε0, with fixed small ε0 and level Y^{1/2}. The usual two-form dimension-two upper sieve has local root counts 2 where both forms are sifted and q∤Kg, 1 for singly sifted forms. At a prime q|g the nonzero prime-form root is absent; if both conditions sifted the omitted-root ratio is (q−1)/(q−2)≤(1−1/q)^{-1}(1+O(1/q²)), otherwise it is (1−1/q)^{-1}. Fixed K factors cost a constant, and the product of O(1/q²) corrections is bounded. The CRT error O(Y^{1/2}(1+log Y)^7) is absorbed uniformly in O(Y f(g)/[(log Y)t0]), since Y≥P0/2 and f(g)≥1. Weight 1/m and sum dyads to D: integral log log D/t0 and the m=1 term give (2). Taking g=1 gives λ≪R. In particular m_q≪R/q for primes q>P0.

On uniform CRT coordinates, join distinct records sharing a prime factor of b. This is a dependency graph of residue events. For E_i let ν_i=∑_{j~i}1/b_j. Sum weighted neighborhood mass:

                    ∑_i ν_i/b_i≤∑_{q>P0}m_q²≪R²/P0.             (3)

Suppose R²/P0=o(1). Discard records with ν_i>1/8 into a set A_bad; their total intensity is o(1) by (3). The good records satisfy the asymmetric Lovász local lemma with x_i=2/b_i: x_i<1/2 for large P0, and ∏_{good j~i}(1−x_j)≥exp(−4ν_i)≥exp(−1/2)>1/2, so P(E_i)=1/b_i≤x_i∏(1−x_j). Thus the CRT good-avoid event has probability β_G≥∏(1−x_i)≥exp(−4λ_G).

Use the standard conditional consequence of the asymmetric local lemma: on avoiding all good events, any additional event depending on a specified coordinate set has probability at most its unconditional probability times ∏_{good neighbors}(1−x_j)^{-1}. This follows by ordering those neighbors, bounding the no-neighbor-conditioned denominator by the product of 1−x_j using the usual LLL induction; the additional event is independent of the joint set of good nonneighbors. For a bad record E_i, its conditional probability is ≤(1/b_i)exp(4ν_i^G), where ν_i^G=∑_{good j:gcd(b_i,b_j)>1}1/b_j≤∑_{q|b_i}m_q^G. We control the aggregate inflation even though individual ν_i^G can be large. Expand the product:

 exp(4ν_i^G)−1≤∑_{g|b_i, g>1 squarefree}∏_{q|g}(exp(4m_q^G)−1).

Because R²/P0=o(1), R/P0→0, so each local factor is O(R/q). On multiplying by 1/b_i and summing even over all records, (2) gives an upper bound

 ≪ R [∏_{q>P0}(1+C_K R/[q(q−1)])−1] ≪ R²/P0=o(1).              (4)

The Euler product bound follows by log(1+x)≤x and the elementary sum ∑_{q>P0}1/q²≪1/P0. Hence the union bound of all bad records conditional on good avoidance has cost λ_bad+o(1)=o(1). Consequently the FULL CRT avoid probability is at least (1−o(1))exp(−4λ_G)≥exp(−C_K R). This step uses no ERH, no distribution of actual phases, no rank-local restriction and no CRT-size assumption.

## 3. Actual entire fixed tame menu through exp((log X)^α)

Let X→∞, L=log X, U=log L; choose fixed ε0>0, fixed 0<α<1/3, P0=floor(U^{2+ε0}), t0=log P0, anchor M=lcm(1,...,P0)^2, n=Mu+1∈[X,2X]. The number of consecutive u is S=X/M+O(1)=X^{1-o(1)}. Set D=exp(L^α). To apply (1) choose an arbitrarily slightly larger α'<1/3, since logS∼L and logD≤(logS)^{α'} eventually. Take any fixed finite h,i menus of the preceding phase notes, for c=±3, actual phase records with p=ih b+1, P0-rough P0<b≤D, h=(d,M) and target order b, p>P0. The h menu fixed ensures the compression b is P0-rough eventually. There are at most O_K(D) records. Apply §§1–2 with R=1+loglogD/t0≈α U/[(2+ε0)log U], so R²/P0→0. The CRT void lower bound exp(-C_K R) dominates D^{-1}. The actual interval therefore has at least exp(-C'_K R) proportion of rows avoiding ALL such designated records through D, not a selected sublist. The conclusion is unconditional even for arbitrary assigned phase residues with the same prime-form support.

Under the named Dedekind ERH, this avoidance crosses the reciprocal-sum threshold by unbounded mass. It suffices to include c=−3,h=1,i=2. As in [§28 part 2 and §30](shifted-primitive-rough-rank-unsaturation.md), count primes p=2b+1≡23 mod24 with b P0-rough. The dimension-one lower sieve with level B^σ in dyads B<b≤2B, t=log B≥t0(log t0)^2, gives ≫B/(tt0) uniformly because log B/log P0→∞. The same three-range Hooley argument deletes order-deficient primes q>P0 with o(B/(tt0)): small-q splitting errors and main tail, middle Brun–Titchmarsh loss O(B log t/t²) with t0 log t/t=o(1), large q reduced-order numerator product. Both ord_p(2)=ord_p(3/2)=b hold among the remaining primes; h=1, i=2 are exact and every prime supplies the actual unique phase. Thus the reciprocal intensity of the whole menu is at least a fixed positive multiple of t0^{-1}∫_{t0(log t0)^2}^{log D}dt/t ≍R→∞, by summing full dyads. The previous near-critical result concerned a screen through polynomial X^ρ cutoffs on a much larger anchor; this theorem changes the anchor and gives a much smaller but substantially subexponential horizon D=exp(L^α), which is larger than any exp((log log X)^C). It proves actual all-menu void at unbounded intensity, not avoidance of every tame or square contact at arbitrarily high prime or unbounded residual index.

The full-CRT transfer lesson is separate from the rough-prime menu: for any polynomial-size collection of congruence classes with sufficiently subexponential moduli, the finite-interval void probability can be recovered to error O(D^-1) by a standard AC0 bounded-independence theorem, despite the full lcm being astronomical. No proof of fixed-shift squarefree infinitude is claimed.