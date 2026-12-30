# Exact deeper residue shells of actual companion aggregates

December 30, 2026. This note extends the actual H-power source identity and pointwise wild-order estimates of the [weighted companion residue lattice](actual-companion-weighted-residue-lattice.md). It studies the actual product of the other prime factors of a fixed-shift row at moduli *beyond* the valuation of the selected owner. No independence of individual companions, and no squarefree-infinitude conclusion, is asserted.

## 1. Exact shell beyond the owner depth

Fix a positive odd integer c=s²c₀, c₀ squarefree, and write n=2m+ε, a=2^ε, X=a2^m, t=s√(−ac₀), E=Q(t). Put M=2^n+c and η=X+t. Its norm is aM. Every odd prime q|M is prime to 2c and splits with a unique orientation 𝔮|η. Fix an even positive annihilator H of the imaginary quadratic class group, and for each oriented prime choose γ_q generating 𝔮^H. Its norm is q^H. For an actual owner p≥5, p∤2c, put h=v_p(M)≥1 and choose the embedding E→Q_p associated with 𝔭. Then v_p(η)=h and t is a unit. All conjugate γ_q are units at this embedding, including q=p.

The exact global identity, up to a global unit ω, is
    η^H/a^(H/2) = ω ∏_(q|M) γ_q^(v_q(M)).
Indeed the fixed ramified dyadic ideal occurs with valuation one when a=2, as Nη=aM and M odd. Its H-th power is the ideal (a^(H/2)); at a=1 there is no contribution. Thus the actual companion aggregate in the local units modulo images of global units is
    S_h = ∏_(q≠p) [barγ_q]^(v_q(M))
        = [ a^(−H/2) barη^H barγ_p^(−h) ].
Here brackets may mean the full quotient Z_p^×/im O_E^×, or its reduction modulo any p^L, L≥1. Since barη=η−2t, put
    A_h = [ (4c)^(H/2) barγ_p^(−h) ],
    v = v_p(H).
The equality (-2t)^H/a^(H/2)=(-1)^(H/2)(4c)^(H/2) absorbs the sign into global units. We have the exact identity
    S_h/A_h = [ (1−η/(2t))^H ].                         (1)
This is an identity in the full local quotient, not just agreement at the owner modulus p^h. Its principal-unit representative has valuation of the difference from 1 exactly h+v by LTE. All global units have order dividing p−1 here, since the embedding is split and p≥5, so a principal unit has a unique representative in its quotient class. In particular its p-primary order modulo p^L is exactly
    p^max(0,L−h−v).                                     (2)
This describes the actual defect of the companion source *above* the owner depth, even at depth two.

For any local unit class z define λ(z)=v_p(z^(p−1)−1) in the completion, with λ=∞ if the expression vanishes identically. It is invariant under the choice of global unit representative, and the p-primary order at p^L is p^max(0,L−λ(z)). Equation (1) implies
    λ(S_h)=min(λ(A_h),h+v)
whenever λ(A_h)≠h+v, with no assumption about native base-2 order. Only equality of these two depths allows cancellation in the first principal-unit digit. In particular if λ(A_h)>h+v then the genuine companion aggregate itself has exactly the order in (2); if λ(A_h)<h+v then it has the larger order dictated by λ(A_h). An actual other q attains at least the p-primary order of S_h (as a contribution [barγ_q]^(v_q(M))), because the p-primary order of a product in an abelian group cannot exceed the maximum of the orders of the factors. At a singleton p² owner all these other primes have depth one.

## 2. Uniform distribution of the omitted digit on actual contact rows

Now fix p and a row n_* of the given parity and orientation with h=v_p(2^n_*+c). Write d=ord_p(2), w=v_p(2^d−1). Suppose h≥w. Consider every integer row n=n_*+2dk, k≥0, retaining precisely those of exact p-depth h. This progression fixes the parity and the selected residue embedding, including when d is even. We emphasize that all statements concern actual rows and their genuine prime factorization, not independent choices of source classes.

Write u=2^d and X_k=X_*u^k. The map k↦u^k is a continuous bijection Z_p→1+p^w Z_p because p-adic log u has valuation w, and is an isometry scaled by p^w. Therefore η_k=X_k+t ranges bijectively over p^w Z_p (since η_*∈p^w Z_p). Modulo p^(h+j), k modulo p^(h+j−w) runs through every residue in p^w Z_p exactly once. In particular exact depth h gives precisely φ(p^j) classes among these, corresponding to η_k/p^h running over the units modulo p^j.

Take any j≥1 and L=h+v+j. The map η↦(1−η/(2t))^H sends the shell p^h Z_p^× bijectively onto the principal-unit shell {z: v_p(z−1)=h+v}; on the corresponding finite shells it is a bijection modulo p^(h+j) and p^L. This follows either from logarithm/exponential (multiplication by H sends p^h Z_p isomorphically onto p^(h+v) Z_p and preserves the rescaled residue units) or from LTE applied to pairs of values. By (1), on the actual exact-depth-h rows S_h is therefore uniformly distributed on the φ(p^j) distinct classes
    A_h · { [z] : z∈1+p^(h+v)Z_p, z∉1+p^(h+v+1)Z_p }  mod p^L.       (3)
Every one occurs once among the k modulo p^(h+j−w) of exact depth h. Thus natural relative densities follow by ordinary progression counting, without analytic prime-distribution input. For fixed p,h,j this is an exact finite-period statement. No assertion of a uniform density when p or j grows with a truncated row range is needed.

If λ(A_h)=h+v, then for 1≤b≤j the exact fraction of these rows with λ(S_h)≥h+v+b is
    p^(j−b)/φ(p^j) = 1/((p−1)p^(b−1)).                 (4)
Indeed the required principal-unit digit is one specified coset modulo p^(h+v+b), whose first rescaled digit is nonzero (as A_h has the equality depth); every such coset has exactly p^(j−b) members in the shell. In the two unequal cases §1 already gives the exact constant λ. In all cases at most one of the φ(p^j) classes in (3) is tame at modulus p^L, because they all have the same reduction modulo p and the tame subgroup reduces injectively. Consequently, except on a set of relative density ≤1/φ(p^j), an actual other prime q contributes a nontrivial wild order at p^L. More generally the fraction for which the p-primary order of S_h is at most p^b, b≥0, is ≤min(1,p^b/φ(p^j)), since at most p^b classes of a fixed reduction meet that order bound.

**Depth-two consequence.** For any fixed ordinary p≥5 not dividing 2cH, if it is an actual square owner at exact depth two on such a progression, then w=1 and v=0. At least the fraction 1−1/(p−1) of its actual exact-depth-two rows have another prime factor q with p-primary order at least p in its conjugate H-power contribution modulo p³. On rows which happen to have p as the sole repeated owner, q is an actual exact-once prime. Equivalently the exact-depth-two rows on which every other prime contribution is tame modulo p³ occupy at most fraction 1/(p−1), unconditionally in this fixed-p progression. This does not assert that singleton rows themselves have any positive density, or that the wild order is forced at the smaller modulus p²; it is a restriction on their deeper companion classes. The conclusion is stronger than merely detecting a formal source at p³, because the actual companion product and some individual actual contribution are involved.

If p is native to depth w>h, the exact normalized-shell identity (1)–(2) remains valid, but this full-shell distribution need not hold: varying the exponent only traverses the smaller coset η_*+p^w Z_p. Likewise the finite-period proof is purely about integer exponents on the given progression; no prime-row density assertion follows from it.

## 3. Independent deeper variation with a frozen finite actual bank

There is a simultaneous version which keeps any chosen finite bank of old actual factors fixed at their exact depths. Fix a row n_* and let B be a finite subset of its distinct prime factors. Mark distinct p_i≥5 in B, i=1,...,r. Choose an even integer D divisible by 2 ord_(q^(e_q+1))(2) for each q∈B, where e_q=v_q(2^n_*+c). Then all rows n=n_*+Dk have the same parity, the same exact e_q at every q∈B, and the same selected orientations there. (This follows since the entire row value is unchanged modulo q^(e_q+1), and the half-exponent X is unchanged modulo q.) Keep the actual H-power generators of the bank fixed. At each p_i use its selected embedding of E, and put W_i=v_(p_i)(2^(D/2)−1), so W_i≥e_(p_i)+1. Remove the entire bank and let
    T_i(k) = ∏_(q∉B, q|2^n+c) [barγ_q]^(v_q(2^n+c))
as a class in the local units at p_i. The global product identity gives exactly
    T_i(k)/T_i(0) = [ (barη_k/barη_*)^H ].              (5)
Here even when T_i(0) includes other unmarked factors, it is a fixed class. Since X_k=X_* u^k with u=2^(D/2), at p_i the map k↦X_k bijects Z_(p_i) onto X_*+p_i^W_i Z_(p_i). The map barη_k/barη_* therefore bijects onto 1+p_i^W_i Z_(p_i), and raising to H bijects onto 1+p_i^(W_i+v_(p_i)H) Z_(p_i). These maps also preserve the scaled valuations of differences.

For arbitrary fixed j_i≥1, take moduli p_i^L_i where L_i=W_i+v_(p_i)H+j_i. It follows that the vector (T_i(k)) is uniform on the product of the cosets
    ∏_i T_i(0) · (1+p_i^(W_i+v_(p_i)H)Z_(p_i)) / (1+p_i^L_i Z_(p_i)).
Indeed for each i the residue in this coset is obtained from exactly one k modulo p_i^j_i; CRT across the distinct p_i is precisely a bijection. The entire period in k is ∏_i p_i^j_i. All classes are interpreted in the quotient by global units at each place, which remains injective on the principal units.

This supplies a uniform restriction on aggregate companion profiles outside an arbitrary old finite bank, with no independence hypothesis about primes in those other factors. For example if every contribution outside B is required to have p_i-primary order at most p_i^b_i at every marked p_i (with fixed b_i≥0), the aggregate must meet the same order bounds at every i. The fraction of actual rows permitting this is at most
    ∏_i min(1,p_i^(b_i−j_i)).
More generally the fraction whose outside-bank aggregate lies in a prescribed subset of the product quotient is its intersection size with the displayed product of cosets divided by ∏ p_i^j_i, exactly. In particular except on a fraction at most Σ_i p_i^(−j_i) there exists at each marked p_i an actual outside-bank contribution of nontrivial wild order, though the same outside-bank prime may work at several places or not. This is an independence statement for the *aggregate* deeper local residues, not for the individual prime factors or a claim that any specific prime q recurs. The levels depend on the old bank and the progression D. Nontrivial wild orders arbitrarily far above the owner depth alone do not prove repetition or non-repetition of any such q.

This note leaves the arbitrary singleton depth-two exclusion open; it determines exact new residue information carried by the genuine companion factorization.
