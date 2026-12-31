# Quantitative growing rational-source menu escape at actual prime ranks

Extends the fixed square-rational-bank D=8 actual rank escape to rational conjugate-source heights growing as a small power of log_3 X, while still placing NO polynomial cap on the repeated owner p. Uses the same named independently kernel-checked Dedekind ERH and Alpöge–Anonymous–Claude rational abc, now the latter's explicit height constant. The previous fixed-bank notes supply the exact source collapse, factorization and balanced one-parameter reduction; all uniformity additions are given here.

## 1. Theorem and fixed data

Fix D=8,d=4,K=Qζ_8,F=Q√2. Fix any finite menu of integral banks I of square rational norm, and fixed arch balance constants. For odd prime ranks r∈[X,2X] consider genuine p with ord_p(2)=8r and p²|2^(4r)+1, W balanced integral generator of the actual ideal mathfrak p² I (I in menu, p-coprime), where mathfrak p is the unique owner of a−ζ, a=2^r. At the conjugate nonowner consider any rational reconstruction x/y of (a−ζ)/W modulo mathfrak q², reduced integers with denominator p-unit.

There exists κ>0 depending only on the fixed bank menu and balance (choose it sufficiently small), such that for all large X, a set of
[
 \ge \frac{X}{\log X}\exp\bigl(-O(H_X^{C_*})\bigr)
 =\frac{X}{\log X\,(\log\log X)^{o(1)}},\qquad
 H_X=(\log\log\log X)^\kappa
]
prime ranks admits NO actual owner in this menu with max(|x|,|y|)≤H_X. The fixed constant C_* is finite and κ is chosen so that κ C_*<1, with room to enlarge constants. This is an actual growing source-height escape with absolutely no size restriction p≤r^A. It does not exclude arbitrary owner reconstructions or banks.

Below all unspecified absolute exponents C can depend on the fixed menu, fields and balance, and can be enlarged finitely many times. We set H≥2 and finally choose κ small enough for every bound.

## 2. Uniform finite one-unit Laurent menu

The previous fixed source collapse remains valid for H=H_X: nonzero norm of Z−bar Z would be divisible by p^4, while its norm is O(H^4 p²) and p≥8r+1≥8X, so this is impossible. Thus x=±1 and normalize to x=1, s=y nonzero with |s|≤H. The condition is Im W=−s√2/2. The actual ideal factorization W=δ V² uses V generating mathfrak p, N_K V=p, and a FIXED finite set of δ for the bank/unit-square choices (class number one). The previous square-bank theorem proved that if q=N_{K/F}δ is nonsquare in F, the factor field E=F(√q) is real biquadratic, and its relative norm-one unit group is generated up to finite index by fixed norm-one units from the two other real quadratic subfields. If q is square in F, use the factorization over F itself and its rank-one unit group. In both cases the relevant fields and units are FIXED as H grows.

We check the uniform height and count of finite Laurent sequences when s varies. Write δ=a_0+i b_0, V=A+iC. The same factorization fixes the product of two linear expressions in A,C equal to a fixed nonzero algebraic constant times s. (When b_0=0, the two factors are A,C.) Multiply both factors by a fixed integer so they are integral. The product is an algebraic integer of absolute norm ≤C H^C in a fixed field. The number of possible ideals of the first factor is ≤H^C by the integer divisor bound for bounded-degree fields. For each principal candidate choose a balanced generator G using the fixed logarithmic unit lattice; its height is O(log H), since ideal norm≤H^C and all conjugates may be made comparable to the norm's degree root. Fixed scale denominators do not alter this estimate.

In the relative-square case over F, this directly supplies the finite factor generator menu and the second factor is the fixed product divided by the first, also of height O(log H) before unit variations. All V have a description α e^k+β e^-k with α,β height O(log H), #choices ≤H^C, where e is the fixed fundamental unit. Split parity to get norm-one u=e².

In the nonsquare relative-norm case, the biquadratic E/F linear factors are relative conjugates L_-=σL_+, with specified relative norm Γ(s). For a principal first-factor ideal that can occur, choose the balanced generator G as above, after the fixed integer scaling. Its relative norm differs from the required scaled Γ(s) by a unit η of F, with height O(log H) (both numerator and denominator fixed polynomial-height). Because this ideal actually admits a generator with the required norm, η lies in the image of the relative unit norm map. In the fixed finitely generated unit groups, choose a fixed lift of a generator of the free part of the image and finitely many torsion/sign lifts. The exponent of η in this fixed image is O(log H), so it has a lift of height O(log H). Correct G by its inverse to achieve the required norm. The resulting first-factor base L_0 has height O(log H), with fixed scale denominators. Thus after including the fixed finite coset representatives of the norm-one unit lattice one has
[
 L_+=L_0 u_1^{z_1}u_2^{z_2},\quad L_-=\sigma L_0 u_1^{-z_1}u_2^{-z_2},
]
with the fixed norm-one quadratic units u_1,u_2 from the previous theorem.

At the two F embeddings, max(|L_+|,|L_-|)≍p^(1/4) by the invertible linear map and actual balance, while product has magnitude ≍|s| (fixed nonzero embedding constants). Therefore each first-factor logarithm is ±(log p)/4+O(log H), rather than the previous O(1) error. Its two embedding logarithms have the forms c_1+a z_1+c z_2 and c_2+a z_1−c z_2, with c_i=O(log H) and a,c fixed positive. If the signs agree, subtract to get z_2=O(log H); if opposite, add to get z_1=O(log H). Absorb this bounded-range exponent into the finite menu: at most O(log H) choices each, and all resulting coefficients still have height O(log H). Thus again one free exponent remains, with V=α u^z+β u^-z for one of finitely many FIXED real quadratic norm-one units u (independent of H).

Taking N_K V=p gives p=P(u^z) for ≤H^C Laurent-polynomial choices of fixed bounded degree and algebraic coefficient height O(log H) in fixed finite fields depending only on the bank menu. Constant polynomials have value of magnitude ≤H^C, too small for p≥8X. For a nonconstant Laurent polynomial, every solution with p≥8X (and H subpolynomial in X) satisfies
[
 |z|\ll \log p+\log H.
]
Indeed each nonzero extreme coefficient has magnitude at least H^-C at the chosen embedding, all coefficients at most H^C, by the fixed degree and height bounds. When |z|≥C log H in a growing direction, the extreme term dominates the others by a factor≥2, so log|P(u^z)|≫|z|−C log H. In a bounded direction the value is O(H^C) for |z|≥C logH, insufficient for p large. The remaining exponents already satisfy the bound. Constants are uniform over the growing menu.

The nonzero roots λ of each P(X)−1 (after clearing monomial powers) have degree bounded absolutely in terms of fixed data and height O(log H): take the product of conjugates in the fixed coefficient field to get a rational polynomial of bounded degree, clear denominators, and use the standard root height bound from its bounded integer coefficients ≤H^C (or Mahler measure). Thus there are ≤H^C pairs (u,λ) across the menu. At actual rank r, p≡1 modr forces u^z≡λ at one of these roots after reduction at a chosen split prime of a common field, as before.

## 3. Uniform simultaneous Kummer field, effective prime density

There is a fixed bound D_0 on the algebraic degree of each field containing one unit u and one λ, including its normal closure. Let L be the compositum of these normal closures and the fixed coefficient fields. Each normal closure has degree bounded by a constant and normalized log discriminant O(log H): scale λ by an integer ≤H^C to become integral with bounded degree and height O(log H), bound the discr of its minimal polynomial via coefficient bound, and use the root-discriminant compositum inequality across the bounded number of conjugate fields. Across ≤H^C fields this gives
[
 \log[L:\mathbb Q]\le H^C,\quad \log\operatorname{rd}(L)\le H^C,
]
with enlarged exponents. Importantly all prime divisors of [L:Q] are bounded by a FIXED constant, since this Galois compositum degree divides the product of the bounded individual degrees.

For an independent pair u,λ modulo torsion, choose ℓ much larger than fixed constants and log H, to ensure independence modulo ℓ powers first in the bounded-degree individual field. Here is a uniform proof. If λ is not a unit, some nonzero valuation v_P(λ) has absolute value O(log H), from the height and bounded degree. Since u is a unit, an ℓth-power relation u^a λ^b then implies ℓ|b for ℓ>|v_P(λ)|; and u is not an ℓth power in this field for all sufficiently large ℓ, by norm descent to its fixed quadratic field and its fixed fundamental-unit exponent. Thus ℓ|a too. If λ is a unit, use the logarithmic lattice of units modulo torsion of this bounded-degree field. Its nonzero vectors have Euclidean norm bounded below uniformly, by Northcott and the height-log-vector relation in bounded degree. The primitive rank-two sublattice in the real span of the independent unit vectors has covolume bounded below by a fixed positive constant (two-dimensional lattice packing with that uniform shortest-vector bound). Their own generated lattice has area O(log H), since log-vector norm of u is fixed and that of λ O(log H). Its index in the primitive rank-two lattice is therefore O(log H). Choosing ℓ larger than this bound gives independence modulo ℓ; choose also ℓ larger than the uniformly bounded torsion orders. This proves the claim for all pairs with a uniform polynomial/logarithmic lower threshold on ℓ.

Choose distinct auxiliary ℓ for every independent pair in one common interval [M,2M], with M=H^C for a sufficiently enlarged fixed exponent, so there are enough primes and all exceed the thresholds and the bounded prime factors of [L:Q]. As earlier no such ℓ divides another's ℓ'−1. Norm descent from the common field L, then from L_0=L(all ζ_ℓ), preserves pairwise ℓ-Kummer independence because these extension degrees are coprime to the designated ℓ. Over L_0 make the product of the linearly disjoint degree-ℓ² Kummer extensions for each designated pair and choose the automorphism fixing its u radical but not λ radical. Extend to one normal Galois field E over Q containing the product, by adjoining all the same ℓth radicals of the bounded number of conjugates of each u and λ. For nonintegral radicands one may enlarge E further by radicals of a clearing rational integer ≤H^C and the resulting integral algebraic number, including all conjugates. This makes root-discriminant bounds immediate from the polynomial X^ℓ−α for an integral radicand α of height O(log H). Over a field already containing ζ_ℓ, the degree is either 1 or ℓ; in the latter case the relative discriminant divides that polynomial's discriminant, contributing O(log ℓ+log H) to normalized log discriminant. Each designated prime needs only a bounded number of these radical adjunctions because each individual field degree is bounded. Consequently
[
 n_E=[E:\mathbb Q]\le \exp(H^C),\qquad
 \log\operatorname{rd}(E)\le H^C.
]
Indeed log degrees are summed O(log ℓ) per radical and per cyclotomic component; normalized log discr similarly sums the bounds. The chosen automorphism extends to E, fixes L_0, and at primes with that Frobenius class there is a selected place splitting L whose residue demonstrates u ℓth power but λ not for every independent pair, exactly as in the fixed-menu proof.

Under the named independently checked all-Dedekind ERH, effective Chebotarev for the Galois field E gives for the chosen conjugacy class a rational prime count in [X,2X] with main term at least Li([X,2X])/n_E and error bounded by √X times a fixed polynomial in n_E, log discr E and log X (the standard coarse consequence of Lagarias–Odlyzko suffices). With H=(log_3 X)^κ and κ sufficiently small for the fixed exponent C, n_E=(loglog X)^{o(1)}, log rd E=(log_3 X)^{o(1) or bounded power}, and the error is negligible compared with the main term. Excluding ramified primes and the fixed/growing polynomial coefficient and denominator support costs at most H^C primes (total log support bounded by H^C), also negligible. Thus the chosen blocking set has count at least
[
 \frac{cX}{\log X}\exp(-H^C),
]
a relative density (loglog X)^{-o(1)}. All independent pairs are blocked at the selected split place, regardless of z. If none are independent, the same argument uses simple complete splitting of L, with these same degree/discriminant bounds.

## 4. Uniform residual-index tail for the fixed quadratic units

For each of the FIXED finite real quadratic norm-one units u in the menu, at split rational r let I_r=(r−1)/ord_r(u). The prime-factor Hooley estimate in the previous proof is uniform in lower cutoff L, by summing the complete-split errors all the way to √X/(log X)^A:
[
 \#\{r\in[X,2X]\text{ split}:\exists\,\ell>L\text{ prime},\ell\mid I_r\}
 \ll \frac{X}{L\log X}+\frac{X\log\log X}{(\log X)^2}
]
(enlarge log powers harmlessly). The medium interval uses Brun–Titchmarsh over the narrow reciprocal-prime band; the very large prime interval uses the norm product of u^m−1 as before. We need a tail for the full index I_r with a growing cutoff K.

For general m≥1, r split in the fixed quadratic field F_u with m|I_r splits completely in F_u(ζ_m,u^(1/m)), a Galois field over Q because conjugation inverts u. Its degree is ≫_u mφ(m), by the following elementary uniform argument. Write u=ε^c in its real quadratic unit group with fixed nonzero integer c, ignoring signs by choosing positive units. Over F_u(ζ_m) the Kummer degree is h|m. The element γ=u^(h/m)=u^(1/n), n=m/h, positive real, belongs to the cyclotomic compositum F_u(ζ_m); this follows by raising a chosen positive real radical to h, fixed by the Kummer subgroup. The compositum is abelian Galois over Q (a real quadratic field and a cyclotomic field). Thus every conjugate of γ is real because complex conjugation commutes with all automorphisms. Over F_u its conjugates are among the at most two real roots of X^n−u, so [F_u(γ):F_u]≤2. The norm of γ down to F_u is a unit, since γ^n=u unit. Its nth power equals u^[F_u(γ):F_u]. On fundamental-unit exponents this says n times an integer equals c times a positive integer≤2; hence n≤2|c|. Therefore h≥m/(2|c|), giving the degree bound. This avoids any additional irreducibility claim for composite powers.

The normalized log discr of this field is O_u(log(2m)): the cyclotomic compositum contributes that amount, and relative discriminant divides the polynomial discriminant of X^m−u, giving normalized bound (m/h)log m=O_u(log m), since u unit and m/h bounded. If the polynomial is reducible, its monic minimal factor and other monic factors have integral coefficients, and the discriminant of the whole is the product of factor discriminants and squared resultants, justifying the divisibility. Standard complete-split effective estimate under named Dedekind ERH thus applies uniformly as before.

If I_r>K, either a prime factor exceeds √K (use the prime-factor tail), or by multiplying its prime factors with multiplicities until first exceeding √K, there is a divisor m with √K<m≤K. Sum the complete-split estimates over these m. Their density main term is O(Σ_{m>√K}1/(mφ(m)))=O(K^-1/2), using the elementary bounded mean of m/φ(m) from its divisor expansion and partial summation. For K=(loglog X)^1/2, the aggregate √X polylog errors over m≤K are negligible, as are the medium/large Hooley errors. Uniformly for each fixed unit,
[
 \#\{r\in[X,2X]\text{ split}: I_r>K\}
 \ll \frac{X}{\sqrt K\log X}.
]
Sum over the fixed finite unit list. This is a relative O((loglog X)^−1/4) exception, smaller than the blocking set's (loglog X)^−o(1) density. Hence at least a fixed fraction of the Chebotarev lower count remains, now on ranks where ALL the relevant unit orders are ≫r/(loglog r)^1/2.

## 5. Uniform dependent-root relation and effective repeated-owner height

For a dependent pair λ,u modulo roots of unity, in their individual bounded-degree field λ is a unit (finite valuations vanish under a positive-power dependence with unit u). In the logarithmic lattice, the primitive rank-one lattice on their common line has shortest vector bounded below uniformly by Northcott. Thus the fixed log-vector of u is an integer multiple of that primitive vector with exponent O(1), while the vector of λ has integer exponent O(log H). Raising the resulting relation by the uniformly bounded torsion order in that individual field gives
[
 \lambda^n=u^m,\qquad 1\le n\ll1,\quad |m|\ll\log H
]
uniformly. This is essential to bound dependent congruences when the root list grows.

Use the named independently checked *effective* rational abc statement at https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean with independent verification https://math.mit.edu/~drew/alpoge-anon-claude/ (the same statement used for the earlier effective radical-deficit corollaries). In the relevant inequality a slope 1+1/(n+1) is allowed with multiplicative constant tower 3 (12n+90), tower 0 x=x, tower(h+1)x=2^tower(h)x. For N=2^(4r)+1, L=log N≍r, choose n a small fixed multiple of log log L so that 12n+90<log_2 log_2 L−O(1); then log(tower 3 (12n+90))=o(L/loglog L). Since p²|N implies rad N≤N/p, the bound
[
 N\le C_n(2\operatorname{rad}N)^{1+1/(n+1)}
]
gives log p≪L/loglog L≪r/loglog r uniformly over every actual repeated owner. No bound on p itself by a polynomial in r is assumed.

Therefore the finite Laurent parametrization, even with growing H, gives |z|≪r/loglog r+log H. On the retained blocking ranks, any actual congruence u^z=λ modr must use a dependent pair. Its relation forces ord_r(u)|(nz−m), with n bounded, |m|≪logH. The integer nz−m has magnitude O(r/loglog r+logH), strictly less than ord_r(u)≫r/(loglog r)^1/2 for all sufficiently large r. Hence nz=m exactly, so |z|≪logH. But all Laurent coefficients have height O(logH), exponents bounded, and u from fixed list, so p=|P(u^z)|≤H^C. This contradicts the actual native rank p≥8r+1. Thus none of the growing menu owner profiles occurs on the retained ranks, giving the stated lower bound by sections 3–4.

## Scope

The improvement is the simultaneous uniform growing source-height menu, rather than just diagonalizing arbitrary fixed H. It requires fixed finitely many square rational bank norms and degree four because those guarantee a fixed finite quadratic unit list and balance reduces the relative unit lattice to one free exponent. It explicitly uses the named effective checked rational abc and all-fields ERH; no additional conjecture is being silently assumed, but the consequences here are mathematical deductions, not newly machine-formalized proofs. Arbitrary owner sources or banks can escape the growing menu. No fixed-shift squarefree-infinitude claim.
