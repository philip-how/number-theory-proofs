# Moving-support large repeated divisors and bounded rational-unit sums

**Scope.** AI-assisted mathematical deduction, reviewed by separate proof-checking passes. Uses the named effective Subspace Theorem as input. No priority claim; neither fixed-shift case of Erdős #1102 is settled.

## Theorem and named input

Let M range through positive integers tending to infinity, H=log M. Fix a nonconstant f∈Q[X] with f(0)≠0 and simple complex roots, a fixed positive integer k, fixed rational a_1,...,a_k, and fixed C>0. Suppose f(M) is a nonzero integer and

    A≥2, A² | f(M),  A=Σ_{i=1}^k a_i u_i,
    u_i∈Q^*,  h(u_i)≤CH.                              (1)

There may be a different finite set S=S_M of rational primes for each row; require every prime divisor of M and every rational unit u_i to be supported on S, and

    Σ_{p∈S} log p=o(H).                               (2)

The u_i and their complete prime support may vary arbitrarily. Under the named effective Subspace Theorem below, necessarily log A=o(H), uniformly in this sense: no sequence meeting (1)-(2) can have log A≥ηH for any fixed η>0.

In particular take M=n!, H∼n log n, f(X)=X+c, c fixed nonzero. The natural union of all primes ≤n costs O(n)=o(H). Thus no repeated divisor A of n!+c of size exp(ηn log n) can be represented by a fixed bounded number of terms each a rational n-smooth unit of log height O(n log n), even with additional moving prime supports of total log radical o(n log n). The same pointwise conclusion applies to M=b^n, arbitrary fixed nonzero shifts, and arbitrary sparsely supported moving units, not only a fixed set of bases. Arbitrary A (not necessarily prime) is allowed.

This deduction uses the exact announced and independently Lean-check-reported EffectiveSubspace.Statement of Alpöge–Anonymous–Claude: primary statement https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean lines 19–36, 46–62; project verification https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/ . We use the rational-field case. If a nonzero r-coordinate rational vector x, r≥2, with a list of R rational forms of maximum affine coefficient height h_L, and independent local frames at infinity and a finite prime set T, satisfies normalized local product ≤ exp(−(r+1/(t+1))h(x)) and

    B(r,R,1,t)(1+h_L+Σ_{p∈T}log p)<h(x),

then some nonzero rational linear relation y·x=0 has projective height h(y)≤4^r(r+1)^2(1+h_L). Here B is the explicit constant in line 47; critically for fixed r,R,t it is a constant independent of T, and relation height is independent of T. The named theorem is an input, not an independent Lean verification of this proof. All following estimates are deductions. This is not a fixed-shift squarefree-infinitude theorem.

## 1. Moving small-radical place sets cannot carry linear mass of f(M)

For any moving T containing the prime support of M with Σ_{p∈T}log p=o(H), we claim

    Σ_{p∈T} max(0,v_p(f(M))) log p=o(H).                (3)

Indeed with d=deg f≥1, consider the vector x=(1,M,...,M^d) of projective height dH. At infinity take coordinate forms. At each finite prime in T use forms L_f, X_1,...,X_d, where L_f evaluates to f(M). The forms are independent because f(0)≠0. Replacing X_0=1 by f(M) multiplies the coordinate product by |f(M)|_p. The combined normalized coordinate-only product at infinity and T is exp(−(d+1)dH), by product formula for all M^j and since every prime of M is included. Thus if the mass in (3) is ≥εH along infinitely many rows, the modified product is exp(−(d+1)dH−εH+O_f(1)); the negative f(M) valuations, if any, are bounded by fixed denominators. Choose a fixed t sufficiently large. With fixed forms, moving T cost o(H) and h(x)=dH, the named theorem yields a nonzero polynomial of degree at most d, coefficients in a bounded projective-height rational set, vanishing at M. Normalize each coefficient vector to primitive integers. There are finitely many, hence all its roots cannot include unbounded M. This proves (3).

In particular for any enlargement of the initial S with total log radical still o(H), the entire outside-S prime-power mass of A in (1) is log A−o(H). This works for A composite with arbitrary prime exponents, not merely prime or squarefree. It is the reason the proof can enlarge S several times without losing a repeated-owner witness.

## 2. Effective large gcd at moving unit points gives a polynomial relation

We prove a useful moving-coefficient lemma. Along a sequence H→∞, take s≥1 fixed variables x_j∈Q^* with h(x_j)=O(H), supported on S with lograd S=o(H), and max_j h(x_j)≥cH for a fixed c>0. Let F,G be nonzero coprime ordinary polynomials in s variables, degrees bounded by fixed d0, whose rational coefficient affine heights are o(H). Assume F(x)≠0. Enlarge S freely by coefficients of bounded finite families also of height o(H). Suppose the outside-S gcd of F(x),G(x) carries log mass ≥ηH for a fixed η>0. Then there exists a nonzero polynomial relation P_H(x)=0 of bounded degree with all coefficients of height o(H).

Here the outside-S gcd means minus the sum of log^- max of the two absolute values outside S. At all such places the evaluated polynomials are integral since denominators are included in S.

Choose D a fixed sufficiently large integer, larger than d0+1. Let V be the span of all polynomials F times monomials of total degree ≤D−degF and G times monomials of degree ≤D−degG. Write m=binom(D+s,s) and r=dim V. Since F,G coprime, the only syzygies (U,V') in this sum express U=GC,V'=−FC. Polynomial total degree is additive under products, giving exactly

    r = binom(D−degF+s,s)+binom(D−degG+s,s)
                          −binom(D−degF−degG+s,s)

for D≥2d0. Thus w=m−r=O_{s,d0}(D^{s−2}) for s≥2; for s=1, w=0. If a polynomial is constant the same formula gives w=0. In particular wD/r→0 as D→∞. Choose D so that r≥2.

Fix one rational basis Q_1,...,Q_r for V chosen from the generating monomial products; its coefficient heights are o(H). Each evaluated coordinate Q_j(x) has outside-S valuation at least min(v_p(F(x)),v_p(G(x))), since monomials are units. Let v=(Q_1(x),...,Q_r(x)). It is nonzero since F∈V and F(x)≠0. Projective height h(v)=O(H) by the ordinary polynomial evaluation height bound. Also for every j the pair F,F X_j belongs to V; express that pair in the fixed basis with coefficient heights o(H), using linear algebra in bounded dimensions. The rational ratio recovers x_j, so h(x_j)≤h(v)+o(H) and h(v)≥(c/2)H eventually. For any of the finitely many orderings of the m monomials choose a row-echelon basis of V with all pivot coefficients normalized to 1 and zero earlier columns in each row. Entries and changes of basis in either direction have height o(H): Cramer's rule gives rational minors of bounded size in input coefficients. Use the changes from v to the ordered bases as a list of forms L. The list has a bounded number of forms, independent of H, and max affine height o(H). Include all numerator and denominator primes of these finite families, still cost o(H). If the gcd hypothesis is maintained after this enlargement (as it is in our application by (3)), we can now argue directly. Alternatively one can leave these additional primes outside S: basis coordinate divisibility uses the original generating-product basis, and the upcoming coefficient height estimates are global, so enlargement for changes of basis is not needed in this lemma.

At each place of S and infinity order the monomials by *decreasing* |x^α|_v. Use the corresponding ordered basis as frame. Evaluation absolute value of each echelon polynomial is bounded by |pivot monomial|_v times the sum of absolute values of coefficients at infinity or maximum coefficient absolute value at a finite place. Across all places the log of these coefficient upper factors is o(H), as the finite list has total coefficient height o(H), with a fixed archimedean term. The product of all monomial absolute values over these places is 1 by the S-unit product formula. Removing at most w monomials per place costs in logarithm at most

    wD Σ_j Σ_v |log|x_j|_v| = 2wD Σ_j h(x_j).

With D fixed large enough, choose 2wD Σ_j h(x_j)≤(rη/4)H uniformly (the height O(H) constants are fixed on this sequence). Outside S, all Q_i evaluate integral and their coordinates have common gcd at least the outside-S gcd of F,G. Hence ∏_{v∉S}||v||_v ≤ exp(−ηH). The normalized product at S and infinity is consequently at most

    exp(−r h(v) − rηH + (rη/4)H + o(H)).

Use a fixed sufficiently large t so h(v)/(t+1)≤rηH/2. The exact named threshold holds for large H since h(v)≫H, h_L=o(H) and Σ_{p∈S}log p=o(H), r,R,t uniformly bounded. It gives a nonzero rational relation of log projective coefficient height o(H) among the coordinates v. Normalize relation coefficients to primitive integers; the resulting linear combination of Q_i is a *nonzero polynomial* because they are a basis, and its coefficient heights are o(H). This proves the lemma, taking a subsequence of constant degrees/basis dimension if necessary. It handles the exceptional relation rather than assuming Zariski density.

## 3. Polynomial relation supplies an approximate character relation

Suppose x_j are rational moving S-units as above, and a nonzero polynomial of bounded degree with rational coefficient affine heights o(H) vanishes. Along a subsequence, there exists a fixed nonzero integer vector ℓ with h(x^ℓ)=o(H).

Indeed pass to constant distinct monomial support (finite possibilities), write a relation Σ_{i=1}^m w_i=0 with w_i=c_i x^{α_i} nonzero, coeff heights o(H), and m≥2. Include the prime supports of c_i, cost o(H). If m=2 we get the conclusion immediately. If h(w_1:...:w_m)/H has liminf zero, pass to a subsequence where it is o(H); every ratio w_i/w_j then has height o(H) (the height of a coordinate pair is at most the full projective height), so h(x^{α_i−α_j})=o(H).

Otherwise pass to a subsequence where h(w_1:...:w_m)≥c'H with c'>0. Let y=(w_1,...,w_{m−1}); last coordinate of the full vector is minus their sum. At finite places its norm equals the max of the first m−1, and at infinity differs by factor ≤m−1, so projective heights differ by O_m(1). At each S place and infinity use m−1 of the m linear forms given by the coordinate terms and their negative sum, omitting a term of maximum local absolute value. Every such frame is independent. By unit product formula, normalized local product is

    exp(−(m−1)h(y)−h(w_1:...:w_m)).

All forms are fixed coefficients 0,±1, and support cost o(H). The named theorem with t=1 applies for large H (the full height≥h(y)); yields a nonzero rational relation of bounded projective height among first m−1 actual terms. Normalize to primitive integers and combine with their c_i, giving a new polynomial relation with strictly fewer distinct monomials and coefficient heights o(H). The one-term case is impossible. Repeat at most the initial bounded m−2 times to reach the previous case, obtaining the claimed fixed nonzero ℓ after passage to a subsequence.

Replace ℓ by its primitive vector ℓ0 by dividing by gcd of coordinates; its height is also o(H). Extend it to an integer unimodular character basis, so after a fixed monomial variable change the first coordinate z_1=x^{ℓ0} is a rational S-unit β_H of height o(H). All transformed variable heights are O(H), and their supports remain S. Substituting z_1=β_H reduces dimension by one, with all resulting coefficient heights still o(H) and Laurent degrees bounded. Importantly β_H need not be fixed: this is an approximate character descent, not an unsupported claim of exact fixed-subtorus membership.

## 4. Carry out dimension descent with repeated-owner valuation separation

Suppose contrary to theorem that log A≥ηH along infinitely many rows. Start with variables x=(M,u_1,...,u_k), and F=f(M), G=Σ a_i u_i. At every stage maintain M=β_H x^v with v a fixed integer vector and h(β_H)=o(H), variables rational S-units of heights O(H), support cost o(H), G a nonzero Laurent polynomial of bounded degree and coefficients of height o(H), and actual G(x)=A. The dimension s is fixed on a subsequence. If it is zero or v=0, h(M)=o(H), impossible. In particular max_j h(x_j)≫H. We may choose unimodular coordinate Z=x^{v0} where v0 is primitive and v=g v0, g≥1, thus F=f(β_H Z^g). This polynomial has simple nonzero roots, because f(0)≠0, f separable and β_H≠0. Over Q factor it into a scalar times distinct irreducibles f_i(Z). They remain irreducible in the full Laurent polynomial ring after a primitive monomial-coordinate change.

All factor coefficients and scalar have height o(H) with degree bounds uniform: clearing a rational polynomial to primitive integer coefficients costs O(o(H)) in bounded degrees; primitive factor heights follow from the elementary fixed-degree Mahler measure coefficient bound. Laurent factors of G may be cleared of coordinate monomials, and quotient coefficients in bounded degree have height o(H) by polynomial division or solving a bounded-size linear system. Therefore write

    G=U_H · (∏ f_i(Z)^{e_i}) · G0(x),

where U_H is a Laurent unit and G0 coprime with F in the Laurent ring. Coefficients of f_i, U_H, G0, and pairwise nonzero resultants of f_i have height o(H). The number of factors, e_i and degrees are bounded. Enlarge S by their numerator/denominator primes and those of the scalar in F and all resultant primes, cost remains o(H). For p∉S all evaluated Laurent polys are integral and all Laurent units p-units. Distinct f_i cannot both vanish mod p, by their nonzero resultant identities.

For any p∉S dividing A, exactly one f_i has positive valuation in F, because A²|F. If e_i≥1 then v_p(A)≥v_p(f_i)=v_p(F)≥2v_p(A), impossible. Thus e_i=0 and G0 carries the full valuation of A. From Section 1, after any such moving enlargement of S,

    N_gcd,S(F(x),G0(x)) ≥ log A−o(H) ≥ (η/2)H.

If G0 is Laurent unit, this is impossible; otherwise clear Laurent monomials independently from F,G0, strip coordinate factors, and apply Section 2 (monomials evaluate to units outside S, and nonzero F value is maintained). Section 3 then reduces the variable dimension, moving coefficient heights remain o(H) and M still has the claimed monomial form. All steps preserve actual values F=f(M), G=A in the maintained representations; the gcd lemma used the auxiliary coprime G0 only to derive a relation, and after character substitution we return to original literal G. Coefficient supports added at each step are finite bounded-size lists of height o(H); their total radical remains o(H). The descent lasts at most k+1 stages. Eventually v=0 or s=0, contradiction since M unbounded with log M=H. Thus no sequence with log A≥ηH exists.

## Scope

This is a large-owner exclusion by arithmetic description complexity, with moving support and arbitrary repeated composite root A. It improves the fixed-support bounded-digit theorem without requiring digit positions be aligned or confined to an algebraic graph of bounded height. The factorial input merely supplies lograd(n!)=O(n), whereas H∼n log n. It does not treat owners with log A=o(H), unbounded representation length k, supports costing a positive proportion of H, or individual contributing units of height superlinear in H. In particular one cannot take u_1=A itself for a large prime A: its support cost would be log A≥ηH. No generic large-owner representation of bounded complexity is known; no fixed-shift closure follows.


## 5. Extension to bounded rational functions, with moving small-height coefficients

The same theorem is valid if the sum in (1) is replaced by **any** ratio G_1(x)/G_2(x) of two rational Laurent polynomials of bounded degrees in a fixed number of given moving S-units, with each coefficient of height o(H), and actual denominator value nonzero. Thus fixed bounded arithmetic expressions in smooth units (including addition, multiplication and division) are covered whenever their input heights and joint support satisfy the hypotheses. The degrees, number of variables and height O(H) bounds on the input units remain fixed.

At every stage of the preceding descent cancel common algebraic factors of G_1,G_2 in the Laurent ring and represent the ratio with coprime numerator and denominator (nonzero evaluated denominator remains, as original denominator was nonzero). Scalar and bounded-degree factors/quotients have coefficient heights o(H), exactly by the bounded-degree factor height and linear algebra arguments above. For the squarefree factors f_i of F, strip ALL common factors from each G_j, leaving G_{j,0} coprime to F; enlarge S by small coefficients and pairwise resultants as above. For p∉S with v_p(A)>0, uniquely f_i carries v_p(F)≥2v_p(A). If f_i does not divide G_1, all stripped numerator factors are p-units, hence v_p(G_{1,0})=v_p(G_1)≥v_p(A) (since G_2 integral outside S). If f_i divides G_1, it cannot divide G_2 as a polynomial, by cancellation, and all stripped denominator factors are units at p; then

    v_p(G_{2,0})=v_p(G_2)
                 =v_p(G_1)−v_p(A)
                 ≥v_p(F)−v_p(A)≥v_p(A).

Thus the outside-S mass log A−o(H) is distributed between the two actual coprime gcds N_gcd,S(F,G_{1,0}) and N_gcd,S(F,G_{2,0}). At least one carries ≥(η/3)H along an infinite subsequence. Sections 2 and 3 apply to that pair, giving dimension reduction; return to the original ratio, not the stripped auxiliary polynomials, after substitution. All cancellations and coefficient-support enlargements cost o(H), and (3) holds at each stage. This completes the same finite-dimensional contradiction. The initial sum theorem is the special case G_2=1. There is no assumption that numerator and denominator have coprime integer evaluations, and attempting to use that stronger assumption would miss the second case above.


## 6. Pointwise radical growth for every small affine neighbor, and actual factorial primes

Fix η>0 and consider actual owners A²|f(M), log A≥ηH through any sequence of M with log rad M=o(H). Let a_M,b_M be nonzero integers of logarithmic heights o(H), with a_M A+b_M≠0. Then

    liminf ( log rad|a_M A+b_M| )/H > 0

uniformly in the sequential sense: no such sequence can make this ratio tend to zero. Indeed if U=a_M A+b_M had log radical o(H), represent A=(U−b_M)/a_M as a bounded rational expression in the single rational unit U with moving coefficients of height o(H). Its input height is O(H) since A²|f(M) bounds log A≤(deg f)H/2+O(1). The union of prime supports of M and U costs o(H), contradicting Section 5. The same applies to any bounded number of small-coefficient affine neighbors, one at a time, and to any nonzero neighbor with b_M=0 where the conclusion is also immediate from the theorem. For each fixed sublinear bound on log|a_M| and log|b_M| (as functions of H), the liminf positive statement implies a uniform positive lower bound over all allowed neighbors and owners for sufficiently large H; otherwise a violating sequence could be chosen.

Consequently for M=n!, c≠0 fixed, and any actual repeated divisor root A≥exp(η n log n), both A−1 and A+1 have radical logarithm ≫_{c,η} n log n for all sufficiently large n. In particular each has a prime divisor ≫_{c,η} n log n, since log rad of an integer all of whose prime divisors are ≤y is at most θ(y)≪y. More generally the same sequential obstruction holds for every nonzero shifted A+j with 0<log(1+|j|)=o(n log n); a blank or zero value is not counted. For M=b^n the corresponding size is ≫_{b,c,η} n, and for a native odd prime owner p with order N dividing p−1, if n is the exponent producing p²|b^n±1 and N≤2n, then log rad((p−1)/N)≫n, because log rad N=O(log n). These are genuine actual-owner restrictions independent of any upper bound on complementary cofactor height or explicit retained-neighbor margin. They do not rule out a generic high isolated owner with large neighbor radical.
