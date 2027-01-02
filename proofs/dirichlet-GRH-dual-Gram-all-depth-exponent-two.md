# All-depth near-maximal complement exclusion to exponent two by GRH character orthogonality

**Theorem.** Assume Dirichlet GRH, fix integer b≥2 and nonzero signed c, and fix 0<γ<2. Then outside O(X^(1−κ)) rows n∈(X,2X] (some κ>0), there is no actual representation

    b^n+c=p^e H, p prime, e≥2, 1≤H≤(2X)^γ.

For arbitrary integer roots p replaced by A≥2, the exception count is O_K(X/(log X)^K) for every fixed K, without restriction on ω(A). The stronger zero-rich gap comes from the previously audited uniform moving-common-modulus joint-order theorem. Prime-exponent relative density-one follows by the same GRH progression argument; homogeneous c=±1 has power-saving count on all prime exponents, even for arbitrary integer roots. Moving shift and binary menus may be incorporated exactly as in the [previous all-depth arbitrary-root theorem](arbitrary-root-all-depth-near-maximal-GRH-density-one.md), with its same height and row-multiplicity restrictions. The improvement here is from γ<4/3 to γ<2 under **the identical GRH assumption already used**. Arbitrary large complementary factors remain outside scope.

## 1. GRH dual Gram estimate without a square-root conductor cutoff

For any nonprincipal Dirichlet character χ modulo q (not necessarily primitive), any fixed smooth nonnegative w on [0,∞) supported in [0,2] and equal to 1 on [0,1], and any B≥2, Dirichlet GRH implies, for each fixed η>0,

    |Σ_(h≥1) w(h/B) χ(h)| ≪_(η,w) B^(1/2+η) q^η.      (1)

Here is a standard proof with exact named input. Iwaniec–Kowalski, Analytic Number Theory, Corollary 5.20 gives the conditional Lindelöf bound for nonprincipal primitive Dirichlet L-functions. The precise form is also stated in Yuetong Zhao, "Bounds for moments of quadratic Dirichlet character sums of prime moduli", Lemma 2.3 in the arXiv source (journal: Indagationes Mathematicae 37 (2026), 1557–1585), primary article https://doi.org/10.1016/j.indag.2025.11.003 and source https://arxiv.org/abs/2412.19151, namely |L(s,χ*)|≪_{ε}(f(1+|Im s|))^ε for Re s≥1/2, away from the pole of the principal case (unused). If χ is induced by primitive nonprincipal χ* of conductor f|q, its missing Euler factors are ∏_(p|q,p∤f)(1−χ*(p)p^−s). On Re s≥1/2+η/2 their modulus is at most O_η(q^(η/2)): each logarithm is ≤p^−1/2, and for sufficiently large p this is ≤(η/2)log p, with the finitely many smaller prime factors bounded by a fixed constant. Combine the primitive bound with exponent η/2 to get O_η(q^η(1+|Im s|)^η).

The Mellin transform W(s)=∫_0^∞ w(u)u^(s−1)du is holomorphic for Re s>0, decays faster than any power of |Im s| on any fixed vertical line by repeated integration by parts (the positive real part kills the endpoint u=0). Mellin inversion initially on Re s>1, then shifting the contour to Re s=1/2+η (no pole for nonprincipal χ), gives (1). Convergence and horizontal edges follow from the rapid transform and standard polynomial L-function growth in the strip. One can simply take η small; absolute constants depend on w,η only.

Now let F be any finite set of G distinct primitive Dirichlet characters of conductors ≤D, such that every h in a candidate set S⊂[1,B] has specified values v_χ of modulus 1 for every χ∈F. For distinct χ,ψ the product χ overlineψ, interpreted as a Dirichlet character modulo lcm(cond χ,cond ψ)≤D², is nonprincipal: if the induced characters agreed on all units modulo their common modulus, uniqueness of the primitive inducing character would give χ=ψ. Thus (1) bounds each off-diagonal Gram entry by B^(1/2+η)D^(2η), while diagonal entries are O(B).

Take coefficient conj(v_χ). At each h∈S the sum over F has value G. Expanding its weighted squared norm over h, and bounding Gram entries individually, yields

    G² |S| ≤ Σ_(h≥1) w(h/B)|Σ_(χ∈F) conj(v_χ)χ(h)|²
        ≪ B G + B^(1/2+η)D^(2η) G²,

hence

    |S| ≪ B/G + B^(1/2+η)D^(2η).                    (2)

Unlike classical large sieve, D need not be ≤sqrt B. This estimate is useful when G is a fixed positive power of D and D is a fixed polynomial in X.

## 2. Uniform application to moving-depth palettes

Reuse the two audited Dirichlet GRH palettes of the [earlier all-depth theorem](shifted-power-uniform-growing-depth-prime-owner-sieve.md). Write L=log X, W=log L. By the direct weighted real logarithm estimate, for every actual representation with H≤B=ceil((2X)^γ), e≤C L W. Put m=e and M=lcm(2,m). Choose any fixed λ∈(0,1), 1+λ<A0<2, and sufficiently small absolute ε>0 in the large-depth quotient palette. For m≤L^λ use Q=L^A0, t≫Q/(φ(M) W)≥L^(A0−λ−o(1)); for larger m≤C L W use Q=M L^(1+ε), t≫L^(1+ε)/W. In both cases q−1 periods have lcm P=X^o(1) uniformly, and Q≤L^(2+ε+o(1)). Omit q|b and any fixed finite primes as appropriate.

For actual prime roots, the depth cap implies p≫exp(c_b X/(L W))≫Q, so every zero coordinate q|N=b^n+c divides H, of which there can be only O(L/W)=o(t). On each nonempty frozen exponent class mod P retain at least t/2 fixed nonzero q. For arbitrary roots, use the usual ≥t/4 nonzero criterion and transfer the remaining zero-rich rows by the independent joint-order spacing result. In a nonzero coordinate the m-th power A^m is a unit and all m−1 nontrivial powers of an order-m character prescribe fixed nonzero values on the literal complementary H. It is enough here even to keep only one nontrivial character per q.

Choose D=X^J for an arbitrarily large **fixed** J (depending on γ and palette parameters), and k=floor(log D/log(2Q)). Distinct k-element subsets of retained q furnish primitive distinct product characters of modulus≤D; each such character has one prescribed value on all admissible H in the class. Since t≫L^(1+δ0)/W uniformly for δ0=min(A0−λ−1,ε)>0, and k=O_J(L/W)=o(t), there are

    G≥binom(floor(t/4),k),
    log G ≥ k log(floor(t/4)/k)
          ≥ [J δ0/(2+ε)+o(1)]L.

The all-local-powers family only increases G. Thus for fixed J sufficiently large, G≥X^{γ+1} uniformly. Apply (2) with B=ceil((2X)^γ), and then choose η>0 sufficiently small depending on the fixed J and γ that

    γ(1/2+η)+2Jη<1.

This is possible precisely because γ<2. Each frozen class has O(X^(1−κ0)) distinct actual H, for some κ0>0 uniformly, since B/G negligible. The P=X^o(1) classes, O(LW) depths, and the ≤2m actual row multiplicity per fixed H,m (as proved before by comparing close same-residue integer roots) cost X^o(1). Therefore all good-class actual rows have a genuine power saving.

The independent shared-zero quotient order gap theorem applies without change to the very same palettes, giving O_K(X/L^K) exceptional zero-rich rows for arbitrary composite roots, and its prime-row relative version. Homogeneous c=±1 on prime exponents has no growing-palette zeros. Thus the claimed counts follow. No deeper GRH for Kummer or nonabelian fields is used: every off-diagonal character is an ordinary rational Dirichlet character.
