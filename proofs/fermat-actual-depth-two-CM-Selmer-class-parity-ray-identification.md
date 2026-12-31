# Exact-depth-two actual owners force the opposite class-rank parity, with a whole-rank fine Selmer identification

31 December 2026. AI-assisted refinement of the all-color CM ray-class obstruction and relative-class comparison. The main point is that the actual depth-one formal point supplies a **ramified** Selmer class, outside the ordinary unramified class group subspace. The known Rubin upper bound then forces equality with the enlarged dimension, and the actual root parity determines the ordinary χ-class multiplicity mod 2. This is not a universal class-rank upper bound or owner exclusion.

Retain the all-color E,Q from the audited Fermat CM construction, \(n=4k+j,\ A=2^j,\ AU^4+1=Tz²\), and fix an actual even-depth-two owner \(p\nmid T,\ p\Vert z\) (so valuation of \(2^n+1\) at p is 2). Write K=Q(i). If p split use \(\lambda=\pi,\ L=K(E[\pi]),\ k_\chi=\mathbb F_p\); if p inert use \(\lambda=p,\ L=K(E[p]),\ k_\chi=\mathbb F_{p^2}\). The residue characteristic p is odd, including the audited p=3 boundary. Put \(V=E[\lambda]\), a one-dimensional \(k_\chi\)-space, \(G=\operatorname{Gal}(L/K)\) its full multiplicative scalar group, and P the unique ramified prime at the connected CM place. Let
\[
 r_\chi=\dim_{k_\chi}\operatorname{Hom}(\operatorname{Cl}(L),V)^G,\qquad
                  s_p=\dim_{\mathbb F_p}\operatorname{Sel}_p(E/\mathbb Q).
\]
As before the class multiplicity can equivalently be computed in the relative degree-2 or degree-4 class group, since χ is nontrivial there.

**Theorem.** At this actual depth-two owner,
\[
                    \boxed{s_p=r_\chi+1.}
\]
In particular \(r_\chi\) is odd if n is even, and even if n is odd (for n≥3). In particular the ordinary χ-class multiplicity being even at an even-n candidate, or odd at an odd-n candidate, excludes exact depth two at that prime.

There is also the following exact local-condition interpretation. The full ray character space
\[
     \operatorname{Hom}(\operatorname{Cl}_{P^2}(L),V)^G
\]
identifies with the \(\lambda\)-Selmer group over K. For the rank-bank set S of the earlier theorem, the S-ray character space identifies with those \(\lambda\)-Selmer classes whose localization is zero at every K-place below S. Hence its multiplicity is \(s_p-r_S\), where \(r_S\) is the χ multiplicity of the span of S-prime ordinary classes (as in the previous formula). The nonzero actual class of Q is among those S-local-trivial classes.

The external input is exactly Rubin's class–Selmer inequality in the form stated by De et al., Theorems 2.3–2.4 in [Relative p-class groups and p-Selmer groups](https://arxiv.org/pdf/2412.13022), Journal of Pure and Applied Algebra 230 (2026), 108222:
\[
                        r_\chi\le s_p\le r_\chi+1
\]
and the stated p-Selmer parity from the root number. The pointwise root formula \(\omega(E)=(-1)^n\) was computed in the preceding bounded-coindex note using the named Desjardins quartic-twist formulas. The new equality for an actual depth-two owner follows from explicitly identifying the unramified subspace and the ramified rational point.

## 1. The ordinary class character subspace satisfies the Selmer conditions

Because \(|G|=|k_\chi^\times|\) is prime to p and V is rational over L, inflation–restriction identifies
\[
       H^1(K,V)=\operatorname{Hom}(G_L,V)^G.
\]
Consequently every equivariant ordinary class character gives a global class unramified upon restriction to L everywhere, by unramified global class-field theory. At a finite place v of K it is in fact unramified as a K_v-cohomology class: on the inertia subgroup over L the coefficient action is trivial and the representing character is zero; the quotient inertia action factors through a subgroup of G of order prime to p, whose first cohomology with coefficients V vanishes. Thus restriction to full inertia is a coboundary, exactly the defining unramified local condition.

We check every local Selmer condition for such a class.

- Whenever inertia acts nontrivially on V, its action is by a nonidentity scalar of \(k_\chi^\times\), so the inertia-invariant subspace of V is zero. The unramified local cohomology group is the first cohomology of the residue Galois group with these invariants, hence zero. In particular this covers the connected prime over p (full scalar inertia), and any bad place with nontrivial scalar inertia.
- At a finite place not over p where inertia on V is trivial, E has good reduction: the finite potentially-good CM inertia image in the relevant p-adic scalar units injects modulo p, so it is trivial on the full relevant Tate line. At split p the other line is inverse to it for inertia away from p by the unramified cyclotomic determinant; at inert p the full Tate representation is the same CM line. Thus the full prime-to-residue-characteristic Tate module is unramified, yielding good reduction. Here \(\lambda\) has degree prime to the residue characteristic and is an isogeny of the good integral model. The Kummer image of \(E(K_v)/\lambda E(K_v)\) is the unramified subgroup of \(H^1(K_v,V)\): formal multiplication is an automorphism, reduction gives the finite-field Kummer map, which is surjective by Lang's theorem for the connected elliptic curve over the finite residue field. This handles both good places and any prior place with trivial scalar inertia.
- At the opposite split p-place, \(\lambda=\pi\) is an étale isogeny of the good ordinary model, with unit derivative on the formal group and unramified kernel. The identical reduction and finite-field Kummer argument applies; no prime-to-residue-characteristic assumption is needed for an étale isogeny with this formal inverse.
- Infinite places of K are complex and give no condition.

Therefore the \(r_\chi\)-dimensional unramified character subspace is contained in \(\operatorname{Sel}_\lambda(E/K)\).

## 2. The dimension of this CM Selmer group and the extra ramified class

Restriction from Q to the prime-to-p quadratic extension K identifies \(\operatorname{Sel}_p(E/\mathbb Q)\) with the complex-conjugation-invariant subspace of \(\operatorname{Sel}_p(E/K)\). This follows from inflation–restriction and descent of Kummer local conditions under prime-to-p extensions. More explicitly, at every place the local Kummer quotient restricts and admits corestriction by the local norm/trace, and the composite multiplication-by-degree is invertible modulo p; thus invariance after extension characterizes the original local condition.

The CM operator [i] is defined over K and satisfies \(\overline{[i]P}=[-i]\bar P\), so its invertible action on the K-Selmer group interchanges the + and − eigenspaces for conjugation. Consequently \(\operatorname{Sel}_p(E/K)\) has Fp-dimension \(2s_p\). At inert p it is a \(k_\chi=\mathbb F_{p^2}\)-space, so the dimension of \(\operatorname{Sel}_\lambda(E/K)\) over \(k_\chi\) is \(s_p\) because \(\lambda=p\). At split p, CRT for the two coprime CM ideals decomposes \(\operatorname{Sel}_p(E/K)\) into the π- and \(\bar\pi\)-Selmer groups. The same decomposition holds for local Kummer quotients (to project a p-division point to a π-preimage apply [\(\bar\pi\)], and vice versa), and conjugation swaps the summands. Thus each has dimension \(s_p\) over Fp, again giving \(\dim_{k_\chi}\operatorname{Sel}_\lambda(E/K)=s_p\).

The actual formal point Q has nonzero λ-Kummer class by the previously audited global indivisibility argument at depth one. Its associated extension over L is M=L(λ^{-1}Q), ramified at P with full translation inertia and conductor2. Therefore this class is not in the unramified ordinary class character subspace of §1. Adding its \(k_\chi\)-line gives \(s_p\ge r_\chi+1\), and Rubin's named upper bound gives exact equality. Root parity gives the stated opposite parity of \(r_\chi\), using \(\omega(E)=(-1)^n\).

## 3. Exact ray Selmer subspace and S-local condition

The ordinary class character subspace lies in the ray character space of modulus P². The actual Q class belongs to that ray space because its conductor is exactly P² and it is unramified at every other finite place. By the ray exact sequence, the dimension of the χ-ray character space exceeds the χ-unramified class character dimension by at most one: the kernel of the surjection from ray class group to ordinary class group is a quotient of the local residue unit group; its unique p-primary part \(U_1/U_2\) has order \(|k_\chi|\), and the G-action on this part is the same faithful scalar χ (its injective image into actual M/L inertia already identifies this action). In fact this dimension increase is exactly one because Q is outside the ordinary class characters. Therefore the ray character space is spanned by the ordinary class characters and the actual Q line, both in the Selmer group by §§1–2. They have dimension \(r_\chi+1=s_p\), so it is exactly the full \(\lambda\)-Selmer group inside the global cohomology identification.

Passing to the S-ray quotient simply kills the Artin symbols of all primes in S, none of which is P. A class unramified there is locally zero upon restriction to L_w if and only if it kills that local Frobenius generator, equivalently the corresponding prime class. It is also locally zero over K_v if and only if it is zero after extension to L_w, by inflation–restriction for the prime-to-p local extension (cohomology first and second of its finite group vanish). Thus the S-ray condition is precisely localization zero at all K-places below S. This is the asserted fine local Selmer identification and gives its dimension \(s_p-r_S\) from the previously established exact ray multiplicity formula.

In particular when no rank-bank ordinary χ-prime classes are killed (for example under the prior bounded-coindex Dirichlet-ray screen), the whole \(\lambda\)-Selmer group has localizations zero throughout the entire prescribed rank bank. At other coindices this may cut down the unramified subspace, but not the actual Q line.

This provides a sharper necessary arithmetic test and exact local-condition description. The varying relative class rank is not generally known to violate the required parity. Indeed the earlier parent's certified p=5,n=10 split and p=3,n=3 inert examples are compatible (ordinary multiplicities one and zero respectively). There is still no fixed-shift squarefree-infinitude theorem or exclusion of arbitrary isolated native square owners.
