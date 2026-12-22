# Exact inter-prime class behavior for a prime-rank chain

AI-assisted proof note, 22 December 2026. This explains the simultaneous class/ray growth when a primitive order contains a second prime. It does not exclude a square owner.

## Theorem
Let r,p be distinct odd primes with r|p−1. Write v=v_r(p−1), b=v_r(ord_p 2), w=v_r(2^{r−1}−1). For 1≤a≤v, let F=Q(ζ_r), let E_a be its compositum with the unique degree-r^a subfield of Q(ζ_p), and G=Gal(E_a/F)=C_{r^a}. Let Δ=Gal(F/Q) and ω its Teichmüller character; Δ acts on E_a through the product decomposition of its abelian Galois group. Let A(E_a) be its r-primary ordinary class group. Then the ambiguous ω component has exact sequence
\[
0\longrightarrow C_{r^{a-1}}\longrightarrow A(E_a)_\omega^{G}\longrightarrow
\begin{cases} C_r,&a<v,\\0,&a=v\end{cases}
\longrightarrow0.
\]
No splitting of the nontrivial extension asserted. In particular, if v=1, the entire A(E_1)_ω is zero.

Put c=max(0,a+b-v), h=r^{a-c}. The ω-part of the kernel of the r-primary modulus-(2) ray class map to A(E_a) is
\[
(C_{r^{w+c}})^{h-1}\oplus C_{r^{w+c-1}}.
\]
In the prime-rank chain case v=b=a=1, the full modulus-(2) ω-ray group is therefore cyclic C_{r^w}, while the base field F has ω-ray group C_{r^{w-1}}. This exact one-layer growth occurs whether or not p is Wieferich, and whether or not r is Wieferich. If p is an actual square owner of plus-one prime rank, the same formula applies without change. Hence simultaneous ray-class growth along such rank links is compatible rather than contradictory.

## Proof of ordinary class formula
The fields F and the degree-r^a subfield of Q(ζ_p) are linearly disjoint since cyclotomic conductors are coprime. E_a is CM, the latter subfield is real (odd degree), and Δ and G commute. Relative extension E_a/F ramifies only at primes above p: p splits completely in F since p≡1 mod r, and each prime above p totally tamely ramifies with index r^a. At r the relative extension is unramified. In particular E_a contains no ζ_{r²}, so its r-primary roots of unity are exactly μ_r. By the CM unit argument (u/bar u root of unity), the odd r-primary global-unit part, and hence ω part, is μ_r, with trivial G action. The same holds for F. Classical Stickelberger argument from companion note gives A(F)_ω=0.

Write I_E,P_E,U_E for fractional ideals, principal ideals, global units of E_a, and analogously I_F,P_F. Extension identifies I_F with subgroup of I_E^G. The invariant-ideal quotient I_E^G/I_F is sum over ramified primes of Z/e_v. Here p splits in F, all e_v=r^a, and Δ acts regularly on the primes above p. Thus its r-primary ω part is cyclic C_(r^a).

From 1→U_E→E^×→P_E→1 and Hilbert theorem 90, P_E^G/P_F≅H¹(G,U_E). Taking ω of r-primary cohomology, this is H¹(C_(r^a),μ_r)≅C_r since action trivial. The map into I_E^G/I_F is injective on ω: kernel consists of ideal classes in F that capitulate in E, and A(F)_ω=0. Thus quotient is C_(r^(a−1)). This equals strongly ambiguous ω class group, since the image of I_F/P_F is zero on ω.

Next 1→P_E→I_E→Cl(E)→1 yields
0→I_E^G/P_E^G→Cl(E)^G→H¹(G,P_E)→0,
because I_E is a permutation module on primes and H¹(G,I_E)=0 (finite stabilizer has no nonzero homomorphism to Z). Hilbert 90 in the first sequence also identifies H¹(G,P_E) with kernel of H²(G,U_E)→H²(G,E^×). For cyclic G, the latter groups are U_F/N U_E and F^×/N E^×. On ω the former is μ_r (norm exponent r^a, hence trivial image). Thus the kernel is C_r exactly when ζ_r is global norm, and zero otherwise.

Use the Hasse norm theorem for the cyclic extension E_a/F. At all places away from p, ζ_r is a local unit and norm from the unramified local extension (archimedean complex norm trivial). At each prime above p, residue field of F is F_p, and extension is tame totally ramified degree r^a. A local unit is norm iff its residue is an r^a-th power: necessity by reduction of norm, sufficiency since principal units are r^a-divisible by Hensel (r≠p) and a residue root can be lifted in F. Since ζ_r has exact residue order r, this holds iff v_r(p−1)≥a+1, i.e. a<v. Hasse norm proves global criterion. All displayed exact sequences can be projected to r-primary ω because Δ order prime to r and actions commute. This proves theorem's ambiguous formula. For a=v=1 invariants zero; a nonzero finite r-group acted on by finite r-group G has nonzero invariants (orbit-counting on finite group, or on its r-torsion), so entire A(E_1)_ω=0.

## Proof of ray formula
At 2, F has residue degree d_r=ord_r2. In degree-r^a quotient of Gal(Q(ζ_p)/Q), Frobenius2 has order r^c, c=max(0,a+b-v), because r-Sylow cyclic order r^v, Frobenius r-part order r^b, and quotient kills subgroup order r^{v-a}. Hence E_a residue degree is d_r r^c, and there are h=r^{a-c} orbits of Δ on primes over2 (the Δ stabilizer order d_r). Local multiplicative residue r-primary group cyclic order r^{w+c}, by LTE. On the Δ stabilizer its Frobenius action matches Teichmüller ω, as in companion cyclotomic tower theorem (unique d_rth root lift prime to r). Therefore ω residue p-group has h cyclic factors order r^{w+c}. Global odd-unit ω image is injective cyclic μ_r of order r. Ray exact sequence gives kernel of ray→ordinary as quotient by that cyclic subgroup, which reduces one exponent by1. This proves formula. For a=v=b=1, h=1,c=1 and ordinary ω zero by above, so full ray ω C_(r^w).

## References / caveats
Classical inputs: Hilbert 90; cyclic cohomology H²(C_m,M)=M^G/NM; Hasse norm theorem for cyclic extensions; Stickelberger A(F)_ω=0 as in [the companion cyclotomic tower calculation](primitive-dyadic-cyclotomic-ray-class-depth.md); ray exact sequence. See J. S. Milne [Class Field Theory](https://jmilne.org/math/CourseNotes/CFTc.pdf), chapters on norm theorem and ray class groups, or standard algebraic number theory texts.

This is a structural calculation, not a priority claim. It measures exactly why a second prime rank's unramified Frobenius layer at2 produces more ray-class depth even without any new Wieferich event. No contradiction comes from comparing such ray groups in a chain. For a=v≥2, ambiguous ordinary ω part already nontrivial, as dictated solely by v_r(p−1); again not by p's base-2 square depth.
