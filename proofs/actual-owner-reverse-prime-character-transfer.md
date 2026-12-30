# Actual fixed-shift companion transfer of owner-indexed prime-order residue characters

Scope: for a selected actual prime owner p of 2^n+c, a cyclotomic p-th power-residue character in extension residue fields of its actual companion primes records exactly an anti Fermat quotient of their principal compensated generators. A fixed-p actual depth shell forces a nontrivial such character on a companion in p−1 of p subprogressions. This is a complement to quadratic/quartic reversed reciprocity and local wild companion shells. It does not say that a companion is repeated, nor that its residue field is the rational prime field (in particular, q≡1 mod p is not implied).

We use the global and local conventions of [mixed quadratic anti rank signatures](fermat-mixed-anti-rank-signature.md), especially the general imaginary quadratic character construction and the Fesenko–Vostokov top-filtration unit pairing there. For clarity we state the pointwise extension to nonsplit rational residue classes, then prove the actual owner identity.

## 1. Pointwise transfer at any split prime of the quadratic field

Let E have negative fundamental discriminant −D, class number H_E and unit count w_E. Let r>3 be a rational prime coprime to D H_E w_E, F=E(η), η primitive r-th root, and let C be the anti, Gal(F/E)-ω eigen cyclotomic unit of the cited construction. In detail, with ξ primitive D-th root and χ its primitive quadratic character, define u_z=∏_a(1−ξ^aη^z)^{χ(a)}, C=∏_{z=1}^{r−1}u_z^{w_z}, w_z≡z⁻¹ mod r. Its local leading coefficient at λ=η−1 after removing the prime-to-r root constant is c_E=(2H_E/w_E)τ, τ²=−D the quadratic Gauss sum. This coefficient is a unit at every place over r.

Take any rational prime q≠r split in E, orient one of its primes 𝔮, and let f_q=ord_r(q). In F/E the residue degree at 𝔮 is f_q, so take ANY prime P over 𝔮 and identify the residue field with F_(q^{f_q}); η reduces to an exact r-th root. Define e_q∈F_r by
```
 (C/P)_r = η^{e_q},
```
evaluating the power-residue symbol by raising C modulo P to (q^{f_q}−1)/r and reading its exponent in η. This value is independent of the prime P over the oriented 𝔮: g_a(C)≡C^a modulo r-th powers, g_a(η)=η^a, so transporting a symbol by g_a cancels the two weights exactly as in the cited proof. Thus the product of the symbols over all P above 𝔮 is η^{(r−1)e_q/f_q}. Here (r−1)/f_q is the exact integer number of such primes.

Choose γ_q with (γ_q)=𝔮^{H_E}. It is an r-unit at every place over r. Define Q(x)=(x^(r^f−1)−1)/r mod r at a fixed r-adic embedding of E, f=1 if r split there and 2 if inert. Hilbert reciprocity and the same local first-and-(r−1) unit pairing as the cited proof now yield
```
             e_q/f_q = −(c_E/H_E) [Q(γ_q)−Q(barγ_q)].       (1)
```
The division on the left is in F_r, permitted since f_q∣r−1. Indeed the tame product at the rational q has exponent (r−1)H_E e_q/f_q, and comparison with the sum of local FV exponents at r, c_E(Q(γ_q)−Q(barγ_q)), gives (1). This derivation requires q split in E, not q≡1 mod r. The class-number generator is fixed up to a global unit, whose Q is zero.

If a rational prime ℓ≠r is ramified in E, the same C-symbol at any prime P of F above the unique prime of E is zero. In fact the E-involution fixing η sends C to C⁻¹, leaves that prime of E fixed, and in F any primes over it are conjugate by Gal(F/E); their symbols coincide by covariance. Hence the exponent equals its own negative, and r is odd. This observation covers the ramified dyadic ideal needed below. No global principality claim on that ramified ideal is required.

## 2. Actual fixed-shift row with r equal to the selected owner

Fix positive odd c=s²c₀, c₀ squarefree, n=2m+ε, ε in {0,1}, a=2^ε, E=Q(√−ac₀), t=s√−ac₀, X=a2^m, and λ_n=X+t. Write M=2^n+c, N_E(λ_n)=aM. Every odd rational prime q∣M is prime to 2c, splits in E, and has a unique oriented prime dividing λ_n with exact exponent h_q=v_q(M). This follows from the norm and λ_n−barλ_n=2t, which is a q-unit. The possible prime over 2 in λ_n when ε=1 is the unique ramified prime of E, since its norm has odd rational 2-depth exactly one. When ε=0 the norm of λ_n is odd.

Select any actual owner p>3 with h=h_p≥1 and p∤D H_E w_E. In §1 set r=p. Fix the orientation of the p-adic embedding of E by the selected prime 𝔭 over p; thus E_𝔭=Q_p and p^h exactly divides λ_n there. Let γ_p∈O_E generate 𝔭^{H_E}, independent of the row within that orientation. Define the actual compensated cofactor element
```
                 Δ_n=λ_n^{H_E}/γ_p^h.
```
This is integral by ideal valuations, and a unit at both p-adic places of E. Its odd ideal supports are exactly the actual q≠p at their oriented exponents H_E h_q. The optional ramified 2 support has zero C-symbol as proved above.

For each actual companion q≠p, let f_q=ord_p(q) and e_q its fixed anti p-symbol in the residue field F_(q^{f_q}) at the oriented ideal of λ_n. There is the exact own-row identity
```
       Σ_{q≠p,q|M} h_q e_q/f_q
             = −(c_E/H_E) [Q_p(Δ_n)−Q_p(barΔ_n)] ∈ F_p.    (2)
```
Here Q_p=(x^(p−1)−1)/p mod p in the chosen p-adic embedding, and c_E denotes its reduction there. Proof directly by Hilbert reciprocity for (C,Δ_n): the tame primes have exponents (p−1)H_E h_q e_q/f_q and the two p-adic FV contributions give c_E[Q_p(Δ_n)−Q_p(barΔ_n)]. The root-of-unity and dyadic factors are trivial as above. Divide by H_E mod p. Equivalently use (1) and compare the integral ideals: the product of all γ_q^{h_q} is Δ_n up to a global unit and possible dyadic ideal compensator with conjugate ratio a global unit, which does not affect the anti digit. The direct Hilbert proof avoids doing even that.

In particular a nonzero right side forces some genuine actual companion q with h_q not divisible by p and e_q≠0. If the selected owner is the only repeated prime, this forced companion is exact-once. Its actual field character e_q means C fails to be a p-th power in F_(q^{f_q}); by (1) it is equivalent to a nonzero anti Fermat quotient of the compensated generator γ_q, or the presence of a nontrivial principal-unit component of γ_q/barγ_q modulo p². This is stronger information than the assertion that some arbitrary prime has such a character; it refers to one of the actual factors of the same row.

## 3. Nonzero signature on p−1 of p actual depth subprogressions

Keep c, the parity, an actual starting row m_0, an actual selected p and its exact depth h, and the same oriented 𝔭 as above. Let L=ord_p(2), w=v_p(2^L−1). Suppose h+1≥w (for c=1 this holds automatically at any actual p, since a native +1 depth is w plus the exponent valuation by odd LTE). Make the following exact arithmetic progression of rows:
```
 m_j=m_0+L p^(h+1−w) j,             j≥0.
```
At the chosen p-adic embedding, 2^(L p^(h+1−w))=1+p^(h+1)b with b a p-unit by LTE. Thus for every j,
```
 λ_{n_j} ≡ λ_{n_0}+p^(h+1) b X_0 j mod p^(h+2),
 λ_{n_j}/p^h ≡ λ_{n_0}/p^h+p b X_0 j mod p²,
 barλ_{n_j}≡barλ_{n_0} mod p².
```
The depth h and orientation are unchanged, since the increment has depth h+1 and the conjugate is a unit. The identities are valid also for h=1. Put u_0=λ_{n_0}/p^h (p-adic unit), then Q_p(u_0+p b X_0 j)=Q_p(u_0)−b X_0 j/u_0 mod p, by binomial expansion modulo p².

In this fixed embedding
```
 Q_p(Δ_{n_j}) =
   H_E Q_p(λ_{n_j}/p^h) − h Q_p(γ_p/p^{H_E}),
 Q_p(barΔ_{n_j}) =
   H_E Q_p(barλ_{n_j}) − h Q_p(barγ_p).
```
Hence the right side of (2) as j varies modulo p is an affine function with nonzero slope c_E b X_0/u_0∈F_p. This shows one residue class j mod p has zero aggregate and all other p−1 classes have nonzero aggregate. In each of those p−1 actual infinite arithmetic subprogressions every row has a genuine actual companion with the nontrivial owner-indexed p-symbol of §2.

This conclusion uses a fixed p and an actual contact AP; there is no assertion about a varying p count. In particular it does not prove a second repeated owner on any row, or a fixed-shift squarefree-infinitude theorem.
