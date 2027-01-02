# Large repeated divisors of shifted geometric sequences cannot be bounded sums of fixed S-units

**Scope.** Finished AI-assisted partial result; no priority claim. Independently checked by a separate mathematical review pass. Neither fixed-shift squarefree-infinitude case of Erdős #1102 is settled.

## Statement

Fix an integer b≥2, a nonzero polynomial f∈Q[X] whose nonzero complex roots are simple, a finite set E of rational primes, integer k≥1, real K>0, and fixed rational coefficients a_1,...,a_k. Enlarge E to contain the primes of b and denominators/numerators of the fixed nonzero coefficients. At a positive integer n with f(b^n) a nonzero integer, suppose an actual integer A≥2 satisfies

    A² | f(b^n),    A = Σ_{i=1}^k a_i u_i,
    u_i ∈ Z[E^{-1}]^*,    h(u_i)≤Kn.                 (1)

Assume additionally either f(0)≠0 or gcd(A,b)=1. Here the units are nonzero signed rational numbers supported only at E, and h is the logarithmic rational height. For every η>0 only finitely many n admit such a representation with log A≥ηn. Equivalently, uniformly over all actual representations (1), log A=o(n). This allows arbitrary repeated composite divisors, unbounded and independently varying unit exponents, not just fixed linear digit patterns. In particular for fixed integer shift c≠0 and b, every actual large exponential square owner p²|b^n+c, p≥exp(ηn), eventually has more than any prescribed bounded number of nonzero base-b digits or signed base-b digits. The same conclusion holds for bounded sums of terms drawn from any fixed finite multiplicative-support set, where each term has height O(n).

Inputs: the classical Schmidt Subspace Theorem (fixed local forms) and the ordinary non-S gcd theorem of Corvaja–Zannier/Levin (stated as Theorem 1.13(a) in Levin–Wang, https://www.degruyterbrill.com/document/doi/10.1515/crelle-2019-0033/html , primary published statement checked; original Levin theorem in Greatest common divisors and Vojta's conjecture for blowups of algebraic tori). These are unconditional established inputs, not recomputed here. This is an actual large-owner structural exclusion, not a proof of squarefree infinitude for a fixed shift.

## 1. Fixed support carries negligible mass

Write f(X)=X^r f0(X), f0(0)≠0. For any fixed finite rational prime set S, and every large n with f0(b^n)≠0,

    Σ_{p∈S} max(0,v_p(f0(b^n))) log p = o(n).         (2)

This formula therefore also holds for f when S excludes primes dividing b, and for all S when f(0)≠0. The assumption gcd(A,b)=1 in the other case discards its deterministic monomial contribution.

For a finite S enlarge it to contain primes of b and denominators. At p|b the constant term of f0 gives an eventual fixed valuation. To prove the remaining claim, let d=deg f0>0 and x=(1,b^n,...,b^{dn}). At infinity and p|b use coordinate linear forms. At each p∈S not dividing b replace any coordinate form having nonzero coefficient in f0 (say X0) by L_f(x)=f0(b^n). The d+1 forms are linearly independent over Q. The primitive integer vector has global multiplicative height H=b^{dn}, with local norm 1 at finite primes. At infinity the normalized product of coordinate absolute values is b^{-nd(d+1)/2}; at all base primes combined it also equals b^{-nd(d+1)/2}. Their combined product is H^{-(d+1)}. Nonbase S places contribute |f0(b^n)|_p, since every coordinate has p-norm 1. If the sum of positive valuations exceeds εn along infinitely many n, the denominators bound the negative valuations by a fixed constant, so the full normalized product is <H^{-(d+1)-ε/(2d log b)}. The fixed-form Subspace Theorem traps these vectors in finitely many proper rational linear subspaces. Each individual nontrivial rational linear relation is a nonzero polynomial in b^n, with finitely many roots. This contradiction proves (2). The constant polynomial case is immediate.

Consequently for each fixed S, after dropping its primes, the outside-S part A_{S^c} of any A as in (1) has log A_{S^c}≥ηn-o(n) when f(0)≠0 or gcd(A,b)=1. In the latter case condition only needs (2) for nonbase primes.

## 2. Finite-dimensional torus descent

Assume for contradiction an infinite sequence of distinct n with log A≥ηn. Use coordinates z=(b^n,u_1,...,u_k) in the rational S-unit torus, S initially E. All heights O(n). On this torus let F(z)=f(z_0), G(z)=Σ a_i z_i. (If f has a monomial factor, it is a unit in Laurent rings and harmless outside S.)

We give a recursive argument on any fixed translate T of a connected subtorus containing an infinite subsequence of these points. Choose one rational S-unit point in that subsequence as translation origin. Over Q a connected subtorus of a split torus is split; its primitive character lattice can be extended to a unimodular basis. Thus T admits a monomial parametrization by variables x=(x_1,...,x_r), with fixed rational S-unit translation factors. The inverse on T is also monomial with fixed constants, so all x_j are S-units and h(x_j)≤C_T n on the subsequence. A disconnected proper algebraic subgroup has finitely many connected components; any translate meeting the rational S-unit points can be treated in this way after choosing such a point as origin. Starting T is the full torus.

The coordinate z_0 pulls back to β x^v, β∈Q^*, v∈Z^r. Since b^n takes infinitely many values on our subsequence, v≠0. Write v=g v0 with integer g≥1 and primitive v0. A unimodular Laurent monomial change of coordinates uses Z=x^v0 as one variable, so the pullback of F is a Laurent unit times a univariate polynomial f1(Z) with nonzero constant term and simple roots. Indeed f1(Z) is f0(β Z^g) where f0 is obtained by removing a possible power of X; no nonzero root becomes multiple because derivative of Z^g is nonzero there. Factor f1 over Q into distinct irreducible polynomials f_i(Z). They remain irreducible in the Laurent polynomial ring in x_j, because Z is a primitive coordinate and each f_i has nonzero constant term. Let the pullback of G be factored as

    G=U · (∏ f_i(Z)^{e_i}) · G0(x),  e_i≥0,

where U is a Laurent unit, and G0 has no factor shared with F. The pullback of G is not identically zero because its actual value is A≥2. Enlarge S by the finitely many primes in all coefficients and denominators of U, F's Laurent unit, every f_i, G0, and the nonzero pairwise resultants Res(f_i,f_j). This set may depend on T but not n. All evaluated Laurent polynomials are integral at p∉S and Laurent units are p-adic units. Distinct f_i(Z) cannot both be divisible by such p since integer-cleared Bezout resultant identities survive evaluation (Z is an S-unit).

Take p∉S with v_p(A)>0. Divisibility in (1) forces v_p(F)≥2v_p(A). Exactly one f_i carries positive valuation of F. If e_i≥1, then the factorization of G above implies v_p(A)≥v_p(f_i)=v_p(F), a contradiction. Therefore e_i=0. All common factors of F and G are p-adic units, so v_p(G0)=v_p(A). Summing over p∉S gives

    N_gcd,S(F(x),G0(x)) ≥ Σ_{p∉S}v_p(A)log p
                          ≥ ηn-o(n).              (3)

The outside-S gcd ignores Laurent monomial factors; clearing negative exponents independently in F and G0 and stripping all coordinate factors makes them coprime ordinary polynomials. If G0 is a Laurent unit, (3) is impossible. Otherwise invoke the named gcd theorem on this fixed torus, with ε=η/(4 max(1,C_T)). For sufficiently large n in the sequence, (3) exceeds its upper bound ε max_j h(x_j); therefore the points must lie in finitely many translates of proper algebraic subgroups. Some such translate contains an infinite subsequence of distinct n. Choose a connected component and rational S-unit basepoint as above. Its dimension is strictly less than r, and the new parametrization and finite enlarged S are fixed on this infinite subsequence. Repeat. After at most k+1 steps the dimension is zero, which is impossible for distinct b^n. This proves the theorem.

## 3. Consequences and limitations

In the geometric-shift case f(X)=X+c, a bounded number of ordinary nonzero digits gives a fixed coefficient pattern from {1,...,b−1} after passing to a subsequence. Signed digits in a fixed finite alphabet work in exactly the same way. Exponents of ordinary digits are ≤log_b A≤n/2+O(1) for A²|b^n+c; for signed patterns one may explicitly cap their exponents by O(n) (canonical bounded signed digits satisfy this with no huge artificial cancellations). The general theorem is stronger than only excluding fixed rational-linear or polynomial graphs in n: every individual digit/term exponent may vary independently with n, and no coefficient or support choice depends on n. Enlarging S at each step is harmless precisely because of (2); the argument would fail for growing support. There is no conclusion for repeated divisors of subexponential height, or for an unbounded number of digits. It gives no mechanism to force an arbitrary prime-square owner into this sector.

The exact proof uses the finite-dimensional descent on a *squarefree univariate Laurent pullback*, which ensures a repeated factor cannot come from a shared algebraic factor. Simply invoking a generic gcd bound while ignoring its exceptional tori would not justify the conclusion.
