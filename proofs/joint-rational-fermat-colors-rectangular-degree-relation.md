# Uniform individual-degree bound for input-dependent algebraic Fermat-color relations
2 January 2027. This supersedes the weighted monomial division bound for moving input-dependent polynomial degree. It avoids all denominator clearing within the target relation and gives a better uniform estimate. Underlying independently audited input is the rational divisor-rank differential-pivot nonvanishing theorem (and the same applies to the forest finite-log version). No claim of generic fixed-shift high-owner exclusion.

Fix k>=2 independent rational functions as in the [rational divisor-rank theorem](joint-fermat-quotients-rational-divisor-rank.md), with each numerator/denominator degree <=d, and a fixed input Fermat color. Let R(X,Y_1,...,Y_k) be any nonzero polynomial over F_p of partial degrees D_X>=0 in X and D_i>=1 in Y_i. These degrees and all coefficients may vary with p. Set G=(∏_i D_i)^(1/k). Then among all admissible units a mod p² in the fixed input color coset, the relation
    R(x,G_1(x),...,G_k(x))=0,    x=a mod p,
has at most
    O_(k,d)(min(p, D_X sqrt(p)+G p^(1−1/(2k))))
solutions. Here G_i are the output color rational functions with target colors omitted. In particular any relation of total degree at most D has O_(k,d)(min(p,D p^(1−1/(2k)))) solutions, including arbitrary dependence on the input residue. If some Y_i is absent, just drop those coordinates and use the theorem for the remaining k'; every subset of the original independent divisor columns remains independent. If no color is present, the bound is simply min(D_X,p). For one remaining color the analogous bound is
    O_d(min(p, D_X p^(1/3)+D_1 p^(2/3))).

The proof only uses rectangular polynomial dimensions and the injectivity of multiplication by one nonzero polynomial. In particular R need not be squarefree, irreducible, nonsingular, or a fixed polynomial as p varies.

## 1. Rectangular constraint lemma
In the reference differential argument allow arbitrary individual Y_i degree cutoffs C_i<p. This leaves the rectangular monomial space derivative-stable, with dimension R_0=∏ C_i. The same pivot argument, including distinct residues and ratios of minors, proves nonzero specialization of a nonzero ansatz P(X,t,Y) of degrees X<A,t<B,Y_i<C_i whenever
    A R_0+(m+1)R_0²/2<p,
where m is the fixed degree of the X denominator clearer. Let D be the differential operator of the reference and q(X)q_t(t) the same denominator clearer. For any j, the polynomial
    P_j(X,Y)=((q(X)q_t(t))D)^j P(X,X,Y)
has individual Y_i degrees still <C_i and X-degree <M_j=A+B+C_0 j with a fixed C_0 depending only on k,d.

Consider the vector space V_j of all polynomials with precisely these rectangular degree bounds. Its dimension is M_j R_0. Impose that P_j belong to the ideal (R) in F_p[X,Y]. This is a linear homogeneous condition on the ansatz coefficients, requiring at most codim(V_j∩(R) in V_j) equations. If M_j>D_X and C_i>D_i, all products
    R(X,Y) T(X,Y),     deg_X T<M_j−D_X,     deg_Yi T<C_i−D_i
lie inside V_j∩(R), by separate degree addition. Multiplication by nonzero R is injective in the polynomial domain. Hence the codimension is at most
    M_j R_0 − (M_j−D_X) ∏_i (C_i−D_i)
    <= M_j R_0 (D_X/M_j + Σ_i D_i/C_i).
The inequality follows from 1−∏(1−u_i)<=Σu_i for u_i in [0,1]. In particular it is immaterial whether these products exhaust the subspace, and no polynomial division, monomial order, or specialization of a target denominator is required.

Impose this condition for every j<E. The number of linear equations is at most
    O_(k,d)(E R_0 [D_X+(A+B+E) Σ_i D_i/C_i]).
There are A B R_0 unknowns. At any actual root of the target relation R(x,G_i(x))=0 with the reference admissibility conditions, all P_j evaluate to zero, since each is divisible by R as a polynomial. As in the reference, the cleared specialized nonzero numerator then has multiplicity at least E, provided E<p, and degree at most O_(k,d)(A+pB+p max C_i). No new excluded points or target denominators arise.

## 2. Optimized parameters for k>=2
Put τ=p^(1/(2k)) and ρ=D_X/sqrt(p)+G/τ. If ρ is above any sufficiently small fixed positive constant, the claimed O(pρ) bound is trivial from at most p admissible inputs. Thus restrict to ρ below a fixed small constant, to be chosen.

Take
    C_i=floor(c D_i τ/G),    B=max C_i,    A=floor(p/(8 R_0)),
with c>0 sufficiently small depending on k,d. By choosing the triviality threshold for ρ small relative to c, all C_i>D_i and C_i are between fixed positive constants times D_i τ/G. In particular R_0 is between fixed positive multiples of sqrt(p), the upper multiple arbitrarily small via c; therefore A is between fixed positive multiples of sqrt(p), and the pivot nonvanishing condition holds by A R_0<=p/8 and (m+1)R_0²/2<=p/8. Each C_i<=R_0<p, B<=R_0=O(A), and D_X<A by the smallness assumption on ρ. Also
    Σ D_i/C_i = O_k(G/τ)
with an implied constant depending on c.

Take E=floor(ε B/ρ), where ε>0 is sufficiently small depending only on k,d and c. We need E<=A. Because D_max<=G^k (each D_i>=1) and ρ>=G/τ,
    B/ρ <= c D_max τ²/G²
          <= c G^(k−2) τ²
          <= c τ^k = c sqrt(p),
where G<=τ by the imposed smallness of ρ. Thus E<=A for small ε and E<p. After further reducing the triviality threshold for ρ, E is bounded below by a fixed positive multiple of B/ρ: in fact ε B/ρ>=2 since B>=1 and ρ small. The ratio of the constraint count in section 1 to A B R_0 is at most
    O_(k,d)(E/B · [D_X/A+ΣD_i/C_i]) = O_(k,d)(ε)
since A+B+E=O(A) and the bracket is O(ρ). Choose ε small to obtain a nonzero ansatz. The reference nonvanishing and multiplicity bound now give
    #roots << (A+pB)/E << pρ
because max C_i=B, A<=p and E≫B/ρ. Combining with the trivial range proves the stated uniform partial-degree estimate.

## 3. Single remaining color
Take C=B=floor(c p^(1/3)), A=floor(p/(8C)), and ρ=D_X/p^(2/3)+D_1/p^(1/3). Proceed only for ρ below a sufficiently small fixed constant as above so C>D_1,A>D_X. The pivot quadratic term is now O(C²)=o(p). Choose E=floor(ε B/ρ), which is <=A for sufficiently small ε since D_1>=1 gives B/ρ<=c p^(2/3). The same rectangular constraint count, multiplicity and nonvanishing give O_d(pρ), exactly D_X p^(1/3)+D_1 p^(2/3). If the target relation has D_X=0, sharper finite-menu variants may be available; this is the uniform input-dependent estimate.

## 4. Direct scope and relation to earlier results
This result handles any input-dependent polynomial relation of growing degree. For uniform degree D=o(p^(1/(2k))) in all variables with k>=2, such a relation captures only a proportion-o(1) of the admissible units in every fixed input color coset. It improves the earlier weighted-division threshold D=o(p^(1/(2(k+2)))) and does so by a simpler linear dimension argument. It also allows much larger X-only degree D_X=o(sqrt(p)) and uneven degrees in different color coordinates provided their geometric mean is o(p^(1/(2k))). For k=1 the corresponding independent thresholds are D_X=o(p^(2/3)) and D_1=o(p^(1/3)). Applied to a bounded-complexity independent forest finite-log map, use its own polynomial degree/clearing bound; the proof is identical.

All claims concern actual arithmetic colors as the input residue ranges across a single p. They do not provide cancellation of the distinguished physical first-lift phase of 2^n+3 across different primes, nor an unconditional squarefree-infinitude proof.