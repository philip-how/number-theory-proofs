# Effective carry-lattice bounds for one-sided sparse actual removed powers

1 January 2027. No claim concerning arbitrary owner rarity. The companion proofs/dyadic-factorial-square-cofactor-digit-bounds.md contains the joint signed binary theorem with Hadamard base 5, the ordinary positive coupled weight and low-bit cofactor gap. The following genuinely strengthens the effective method in two ways: a one-sided arbitrary-cofactor theorem and incidence-matrix constants. The one-sided sparse torus result in proofs/dyadic-square-owners-sparse-factor-torus.md assumes fixed sparsity and is qualitative; these bounds permit increasing owner sparsity, at the cost of a small-cofactor hypothesis for a strong rate.

## 1. Exact one-sided bound

Fix integers B≥2, e≥2, nonzero c. Suppose actual positive integers P,T,n satisfy P^e T=B^n+c, and P>0 has a signed B-power representation P=Σ_{i=1}^u σ_i B^{a_i}, σ_i∈{±1}, a_i nonnegative integers. Write

     D=u+1, S=u^e+2, G=ceil(log_B(Tu^e+|c|+2)).

Then

     n≤D e^{D-1}(S-1)G.

This requires neither prime P nor restrictions on the size of the exponents. As a consequence, along actual owners with log T≤n^δ, fixed 0<δ<1,

     u≥[(1-δ)/log e-o(1)]log n .

More generally n≤O_{B,e,c}(u^{e+1}e^u(log(T+2)+log(u+2))). This rate does not exclude arbitrary large cofactors or dense representations.

Expand the product, retaining repeated terms, as Σ c_i B^{L_i(x)}=0 in exponent variables x=(a_1,...,a_u,n). The list has S exponent forms: each left term is sum of e a_i (with repetition), one right term n and one 0, with coefficients ±T, −1, −c. They are all integral linear forms, including zero. At the actual solution order all exponents and cut wherever adjacent exponents differ by ≥G. The terms below any cut have absolute total ≤(Tu^e+|c|+1) B^{M}<B^{M+G}; since the higher terms are multiples of B^{M+G}, this lower subtotal vanishes. Subtract consecutive subtotals: each cluster vanishes exactly.

For each cluster fix differences L_i(x)−L_rep(x) to the actual values d_i, with |d_i|≤(S−1)G. Let A x=d be this consistent integer system. Let r be its rank. Choose r independent rows and r independent pivot columns, with nonsingular integer minor M. Choose all free coordinates zero to obtain rational x_0; it satisfies every original equation, since a solution exists and the selected rows span the row space.

**Incidence bound.** Introduce a zero vertex with e_0=0 and pad each exponent form to a sum of e coordinate vectors by using zeros. Every row of A is a sum of e vectors e_i−e_j, i,j among the D variables and zero vertex. Every square submatrix chosen from rows of incidence vectors has determinant 0 or ±1: by induction, a row with zero/nonzero single entry gives the claim, while if every row has two opposite entries the all-ones column vector lies in its kernel. Multilinearity now gives every s×s minor of A absolute ≤e^s. Each pivot coordinate, by expansion of the determinant replacing a column by d, satisfies |x_{0,i}|≤r e^{r−1}(S−1)G (for r≥1), since |det M|≥1. For r=0 the basepoint is 0.

Choose integer vectors v_1,...,v_k forming a rational basis of the kernel of A, which is possible by clearing denominators. Parameterize x=x_0+Σ z_j v_j. Replacing a linear exponent L(x) by B^{L(x_0)}Z_1^{L(v_1)}⋯Z_k^{L(v_k)} realizes the expanded equation identically over the complex Laurent ring: within each cluster the exponent character is the same and all coefficient ratios are B^{d_i}, exactly as at the actual solution up to one nonzero common factor. The identity is

     T P(Z)^e=B^{n_0}Z^{w}+c.

The formal polynomial P is not zero, because at the actual parameter z (real rational coordinates) one can evaluate Z_j=B^{z_j}>0 and recover P>0. If w≠0, the nonzero binomial is squarefree in C[Z_1^{±1},…,Z_k^{±1}]: a unimodular monomial change sends w to (g,0,…,0), g≠0, then its roots are nonzero and simple in characteristic zero. Consequently P is a Laurent unit. But the left then is a monomial with one nonzero term, whereas the right has two distinct exponents with nonzero coefficients. Contradiction. Thus w=0 and the n coordinate is constant on the affine solution space, in particular equals n_0. For n>0 the rank r cannot be zero. Cramer bound yields stated inequality.

For the growing rate, if u>log² n the conclusion is automatic. Otherwise log u=O(loglog n), G=O(n^δ+loglog n); take logs of the displayed bound. The same proof works with arbitrary coefficients of size ≤L in the owner expansion, replacing Tu^e by TL^eu^e in G. Integer coefficients and fixed B ensure the exact carry divisibility argument. No black-box subspace or irrationality theorem is invoked.

## 2. Joint improvement for arbitrary depth and base

If additionally T=Σ_{j=1}^v τ_j B^{b_j} is a signed B-power representation, put D=u+v+1, S=u^e v+2, G=ceil(log_B(u^e v+|c|+2)). The same matrix now has each row a sum of at most e+1 incidence vectors after padding. Hence its rational basepoint coordinates have |x_{0,i}|≤H:=D (e+1)^{D-1}(S-1)G, and any exponent difference constant on the affine solution space has absolute ≤2H. The formal identity P^e times T equals the binomial. If n fixed, n≤H and P^e≤B^n+|c| bounds log P. Otherwise P is a Laurent unit by squarefreeness. Among original terms in P, exactly one character has nonzero combined coefficient; grouping by character and evaluating at actual variables, all others cancel identically. Within the surviving group, choose the smallest actual exponent a_min. Then P=B^{a_min}C with C integer, 0<|C|≤u B^{2H}. For an exterior prime owner gcd(P,B)=1, hence a_min=0. In fact no coprimality is required for fixed c: define v_B(c)=max{k≥0:B^k divides c}. If n>v_B(c), then v_B(B^n+c)=v_B(c), even for composite B, so B^{e a_min}|P^eT implies e a_min≤v_B(c). The finitely bounded n≤v_B(c) case already has bounded P. Thus log P≤log u+(2H+O_c(1)) log B. In either case

     log P ≪_{B,e,c} D^{e+2}(e+1)^Dlog(D+2),

and u+v≥ [log log P−O_{B,e,c}(logloglog(3P))]/log(e+1). For e=2, this changes prior base 5 to 3. This is an explicitly modest strength improvement, not a qualitatively new singleton theorem.

## 3. Limits

The older same-repo digit note already supplies the much stronger one-sided COFACTOR signed gap at polynomial P, and its joint signed argument. The new §1 targets owner sparsity only when the actual remaining T is not too large; it is effective and uniform in increasing u. It is vacuous for unrestricted moderate-height owners with log T comparable to n. No unconditional squarefree-infinitude or absence of generic isolated owners has been proved.
