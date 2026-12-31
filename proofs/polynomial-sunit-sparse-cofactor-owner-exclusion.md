# Sparse polynomial cofactors exclude subpower actual owners in arbitrary S-unit polynomial sources

Companion to sparse divisor multiples, and extends published dyadic sparse-cofactor torus theorem. This statement needs no restriction on multiplicities of the nonzero roots of the source P. It treats sparse Laurent POLYNOMIAL cofactors, not arbitrary rational denominators.

Fix finite S, nonconstant P∈Q[X], fixed integer e≥2 and a fixed rational Laurent polynomial J(x_1,...,x_k). Consider U→∞ positive S-smooth integers, actual positive integers B,J_* with
P(U)=B^e J_*,   J_*=J(x_1,...,x_k),
where x_i are rational S-units of max h(x_i)=O(log U). Suppose the largest prime factor of B tends to infinity along the sequence. Then no such infinite sequence exists with B=U^{o(1)}.

Moreover, suppose each nonzero root α of P has some prime ideal 𝔭 of K_α=Q(α) above a rational prime outside S at which integer-normalized valuation v_𝔭(α) is nonzero. Define
g_α = gcd of all nonzero |v_𝔭(α)| for such 𝔭 outside S,
κ = min over nonzero roots α of [K_α:Q]/g_α >0.
Then for every fixed δ>0 the same conclusion holds throughout
B≤U^(κ/e−δ).
If P has no nonzero root, it is a monomial and no sequence with moving greatest prime factor of B exists at all.

For fixed powers a^n+c with S the primes of a and source U=a^n, this includes all fixed nonzero signed c and arbitrary indices at subexponential B. The additional hypothesis for the exponential range is that c has some prime factor outside a, with κ inverse of the gcd of such valuations as in prior dyadic result. The proof applies to composite B and arbitrary fixed polynomial sources, including roots over number fields.

## Fixed torus-coset analysis

Assume an infinite sequence. Choose a connected torus coset with infinitely many actual points, after descending from full (U,x_1,...,x_k) torus as below. Translate by a fixed rational S-unit sample point and choose monomial character coordinates y; the heights remain O_T(log U). U is a fixed nonconstant monomial character times C∈Q^* S-unit, hence after a primitive basis U=C T^d with d≥1 and primitive coordinate T, and other independent Laurent coordinates. This is the usual saturated-character lattice inverse monomial parametrization as in the [sparse-multiple theorem](polynomial-sunit-sparse-owner-multiples-torus.md).

The source F=P(C T^d) has a monomial factor times a product of distinct nonunit irreducible univariate Laurent factors F_i(T) with respective multiplicities s_i≥1. Choose factors as ordinary polynomials in T with nonzero constant terms, including fixed rational scalar content in a unit. Each F_i nonconstant of degree q_i≥1. Their absolute values satisfy log|F_i(T)|=(q_i/d)log U+O_T(1) because |T|→∞. All denominators of F_i(T) are uniformly bounded: T is rational S-unit with v_p(T)=(v_p(U)−v_p(C))/d bounded below for every p, and coefficients fixed rationals. After enlarging S by finitely many coefficient/factor primes, the monomial and scalar are local units outside S.

At primes of original S, if v_p(T)→∞ then F_i(T) tends to its nonzero constant term and valuation is bounded; if v_p(T) remains bounded, the source monomial valuations are bounded and the fixed-prime Subspace estimate near a nonzero root of P, from the companion theorem, gives v_p(F)=o(log U) (if large positive valuation, factor P and select a nonzero root, since the U valuation is bounded). All other factor valuations are bounded below by their bounded denominators, so v_p(F_i)=o(log U). This also holds at any finitely many additional primes outside original S. Subsequence separation of bounded and unbounded valuations justifies the uniform little-o (otherwise select one contradictory subsequence). Therefore
log |F_i(T)|_outsideS = (q_i/d)log U+o(log U),
where the left denotes sum of valuations times log p over primes outside enlarged S, which are nonnegative. No cancellation from other factors at S can remove this exponential mass.

If the additional nonzero-root hypothesis holds, choose a root β of F_i, α=C β^d a nonzero root of P. Then K_α⊂Q(β). Every conjugate of β over K_α is a root of X^d−α/C, hence differs by a d-th root of unity; at any prime 𝔭 outside S, all conjugate valuations are v_𝔭(α)/d (C local unit). The constant coefficient of the monic minimal polynomial of β over K_α has integer 𝔭-valuation equal to [Q(β):K_α] v_𝔭(α)/d. Therefore d divides [Q(β):K_α] v_𝔭(α) for every such prime, implying d | [Q(β):K_α] g_α. In particular q_i=[Q(β):Q]≥d [K_α:Q]/g_α≥κd. This gives a coset-independent exponential lower bound (coefficient constants still fixed per coset).

Restrict the sparse cofactor J to this coset and let u_i be the formal multiplicity of F_i in its Laurent polynomial. J never vanishes at actual points. If some u_i<s_i, write J=F_i^(u_i) J_i with F_i and J_i coprime in Laurent ring. Enlarge finite S for coefficient denominators again. At any p outside S, put f_i=v_p(F_i), j_i=v_p(J_i), b=v_p(B), all nonnegative. Since P(U)=B^e J, comparing valuations gives
j_i=(s_i−u_i) f_i + Σ_(h≠i) s_h v_p(F_h) − e b ≥ f_i−e b.
Thus the outside-S logarithmic gcd of F_i(T) and J_i(y) is at least
(q_i/d)log U−e log B+o(log U).
If B=U^{o(1)}, this has a positive fixed coefficient on every fixed coset; if B≤U^(κ/e−δ), it is ≥eδ log U+o(log U). Apply the Levin S-unit outside-S gcd theorem for coprime Laurent polynomials, with ε small relative to this fixed positive coefficient and height constants. Outside finitely many proper subgroup translates their gcd is below the lower bound, contradiction. Select a proper connected translate containing infinitely many actual points and repeat.

If instead u_i≥s_i for every F_i, then the complete nonunit source factor divides J formally. At all primes outside enlarged S, the monomial units evaluate as units and cofactor J has valuation at least v_p(F). But actual P(U)=B^e J forces v_p(B)=0 at every such prime. This contradicts the largest prime factor of B tending to infinity. Thus every coset supporting infinite counterexamples must permit a dimension drop. Dimension zero fixes U; impossible. This finishes the proof.

## Scope and overlap

This is an application of the same toric gcd method used in published dyadic-square-owners-sparse-factor-torus.md (fixed c with odd prime factor exponential threshold; ±1 on certain rough or Fermat colors). Here it covers arbitrary S-smooth U, every polynomial P, composite B, and all fixed signed shifts including ±1 at any index with B subpower. The exponential threshold uses the relative binomial root valuation degree argument and does not require P irreducible or squarefree. It does not extend to sparse rational cofactors J=N/D without further restrictions: a denominator may formally remove B^e even when N contains full source, so the final valuation contradiction fails. None of these results forces arbitrary actual cofactor to have a bounded sparse representation.