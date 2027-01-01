# Odd split actual CM owner: exact opposite-digit relaxed ray via paired Poitou–Tate

This is the split counterpart of the independently audited odd inert second-digit Poitou–Tate result. It applies to either original Fermat or factorial actual odd contact p≥5 split in Q(i), with ramified quadratic twist of a good fixed CM curve at p. It determines the global larger ray dimension exactly; no square-owner exclusion.

Let K=Q(i), p=π barπ, V=E[π], W=E[barπ], L=K(V), G=F_p^×, rχ=dim Hom_G(Cl(L),V). At connected P above π, put C=(p+3)/2. Let \(\overline{\mathcal P}\) be the set of L-primes over the OPPOSITE barπ place (this can have more than one prime because full connected torsion field is totally ramified only at π). The new ray modulus is

    M=P^C ∏_{Q∈overline{P}} Q².

Write s_p=rχ+δ, δ∈{0,1}, using the audited odd-depth smaller-ray Selmer identity. Then

    dim_Fp Hom_G(Cl_M(L),V)=rχ+1 always.

This larger ray space is the relaxed λ=π Selmer group where BOTH p-places are allowed their entire local H¹. If δ=1, it equals the smaller ray Selmer group. If δ=0, it has exactly one extra global Fp-line modulo Selmer, and every nonzero extra coset has nontrivial localization at the opposite place, of exact conductor exponent 2 there after passing to the torsion field. Its connected component may be zero or nonzero. There is no claim of vanishing at the connected place for the extra coset.

## 1. Exact local spaces at both places

At either K-place above p, V and W both have nontrivial inertia, hence no invariant lines. Indeed the good connected CM line has full inertia on F_p^× and twisting by the unique tame quadratic preserves that full action (exponent 1+(p−1)/2 is invertible as p≡1 mod4). The good étale line is unramified before twist and afterward has the nontrivial quadratic inertia. The Weil pairing identifies W with the Tate dual of V, so local H^0 and H^2 for V are zero at both K-places. The local Euler–Poincaré formula therefore gives dim_Fp H¹(K_v,V)=1 at each, as the completion is Q_p and dim_Fp V=1.

At the connected π-place the audited odd split formal Kummer calculation supplies a one-dimensional line with exact conductor C, so this is ALL local H¹. At the opposite barπ-place the Kummer subgroup is zero, by the good ramified untwist anti-invariant formal log and the λ-unit derivative (plus the invertible order-two translate). But there is one unrestricted H¹ line there. We now compute its conductor.

Fix a completion L_Q over the opposite place. Its inertia subgroup is exactly order two acting by the nontrivial sign on V; the remaining residue degree divides p−1, prime to p. In particular the local absolute ramification degree is 2. The principal unit log on U1 is an isomorphism with the maximal ideal, since v_p depths ≥1/2>1/(p−1). It carries pth powers to multiplication by p, so U1^p=U3. Any local character with values in V is therefore killed by U3. Inertia acts by −1 on the first unit grade U1/U2 and trivially on U2/U3 (its tame uniformizer character is the sign). Since the target V has nontrivial inertia, any inertia-equivariant character must kill U2. Residue units have order prime to p, and the valuation quotient has trivial inertia, so no unramified equivariant character exists. Thus the actual unrestricted local H¹ line, identified under prime-to-p local restriction inflation with the decomposition-equivariant characters on L_Q, is of conductor EXACTLY 2 for every nonzero element. This does not require the residue Frobenius scalar to be specified: the involution rules out all higher and lower conductor possibilities, and the dimension was computed over K_v. At other conjugate L-primes over barπ the same conductor follows by G conjugation.

## 2. Global comparison structures and duality

Let S_rel(V) impose ordinary Kummer at every finite place away from p, and unrestricted H¹ at both p-places; let S_str(V) impose the same away-p conditions but zero at both p-places. At complex places all cohomology is zero. By the exact local computations above and the earlier CM unramified Kummer identification away p, prime-to-p inflation–restriction and global class field theory give

    S_rel(V)=Hom_G(Cl_M(L),V),
    S_str(V)=Hom_G(Cl(L),V).

The latter assertion uses that local unramified equivariant classes vanish at BOTH p-places by their nontrivial scalar inertia. The ordinary Selmer group Sel_π(E/K) lies between these groups, with local allowed subspace the one-dimensional connected line and zero opposite line. Its dimension is s_p=rχ+δ by the smaller-ray theorem.

The pairing from the Weil pairing and local Tate duality pairs the local H¹ spaces for V with those for W nondegenerately. The Kummer conditions away p are exact annihilators of the corresponding Kummer conditions for W, since these isogenies are dual under the principal polarization (up to a unit CM endomorphism). Define the analogous strict and relaxed structures on W. These four structures are exchanged by complex conjugation π↔barπ and V↔W, because E is rational over Q. Therefore their localization images I_V and I_W in the direct sums of the respective two p-local H¹ spaces have equal dimensions.

The standard Poitou–Tate comparison exact sequence for strict⊂relaxed structures identifies I_V with the annihilator of I_W under the sum of local Tate pairings at the two p-places: the dual structure to strict V is relaxed W, and the outgoing local pairing map pairs with those global relaxed W classes. Thus dim I_V+dim I_W=2 (the local total space for each has F_p dimension two), and by conjugation each has dimension one. The kernel of relaxation localization is S_str(V) of dimension rχ. This gives the exact asserted rχ+1 for the enlarged ray, not merely an upper bound.

The ordinary Selmer image is the intersection of I_V with the connected line. If δ=1, the two lines coincide, so relaxation adds nothing globally. If δ=0, the distinct nonzero I_V line is transverse to the connected line, and every nonzero class modulo S_str(V)=Sel_π(E/K) has a nonzero opposite localization, of exact conductor2 at all its conjugate primes. This supplies the split analogue of the inert extra higher-digit dichotomy. In particular the ordinary class rank and δ exactly decide the presence of an extra opposite bad-étale local digit, without imposing goodness of the actual curve at p.

No assertion that every such larger global ray class is killed by the actual rank-bank, or that its rank vanishes, is established. The required classes can exist; no fixed-shift squarefree infinitude follows.
