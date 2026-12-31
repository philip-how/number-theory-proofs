# A single complete subfield fiber cannot have constant actual native-owner sources

Substantial weakening of the proper-subfield reconstruction hypothesis: only one complete split fiber is needed, not all nonowner primes. Uses the relative integral basis and fixed superelliptic curves over the subfield. Unconditional (classical Faltings), ineffective finite exception, no ERH or abc required.

## Statement

Fix D=2^t≥8, d=D/2, K=Q(ζ_D), ζ=ζ_D, and a proper subfield L⊊K with index e=[K:L]≥2. Fix actual depth h≥2 and precision 1≤j≤h, put g=gcd(h,e), and assume
[
 (g-1)(e-2)>2.
]
In particular any even h and index e≥8 qualify, as does e=4 with 4|h. Fix a finite arbitrary bank menu I of integral ideals of K, a fixed twist γ∈K^× (scale by a fixed rational integer to make it integral if desired, omit its fixed numerator/denominator prime support), and fixed balance constants.

Let p split completely in K, and a∈Z be an actual integer with p^h|a^d+1, mathfrak p the unique split owner of a−ζ to depth h or more. Let W be a balanced generator with
[
 (W)=\mathfrak p^h I,\quad (I,p)=1,\quad B=NI
]
for I in the fixed menu, all arch conjugates comparable in absolute value to (Bp^h)^{1/d}. Consider one arbitrary prime mathfrak l of L above p, and its complete fiber of e primes mathfrak q|mathfrak l in K. At each nonowner in that fiber the actual twisted source (a−ζ)/(Wγ) is a unit; identify residues modulo mathfrak q^j with Z/p^j canonically by the rational integers, valid since p splits completely. The fiber may contain the owner, which is ignored for source comparison.

**Theorem.** For all sufficiently large p, no such single complete fiber has all its nonowner twisted source residues EQUAL modulo p^j, provided
[
 (Bp^h)^{1/e}<c p^j
]
with fixed sufficiently small c. Equivalently in a growing magnitude condition B≤p^ρ the arch step needs h+ρ<ej, though the subsequent fixed-bank Faltings theorem still requires a fixed finite bank menu. For fixed banks this condition holds whenever ej>h. In particular at exact depth two and e≥8, every fiber already has at least two distinct actual nonowner source values modulo p. They cannot all be encoded by a common scalar from the completion of L at that one prime, regardless of coefficient height. There is no assumption whatsoever on sources in the other fibers.

The theorem permits arbitrary fixed bank norms and arbitrary fixed twists, unlike the elementary square-norm full-subfield argument. It gives a pointwise source nonconstancy property for actual owners, not a prohibition of those owners themselves.

## 1. Relative coefficients forced to vanish from a single fiber

Scale γ once so that Wγ integral (scaling the source by a fixed rational p-unit preserves equality at all fiber places; the permitted fixed exception support is unchanged). Because O_K=Z[ζ], we have O_K=O_L[ζ] exactly, and the monic relative minimal polynomial of ζ over L of degree e supplies the O_L-module basis 1,ζ,…,ζ^{e−1}. Write
[
 W\gamma=\sum_{i=0}^{e-1} A_i\zeta^i,\qquad A_i\in O_L.
]
The fixed relative coefficient extraction maps at the embeddings give |τ A_i|≪(Bp^h)^{1/d} for every embedding τ of L. Thus
[
 |N_{L/\mathbb Q} A_i|\ll (Bp^h)^{[L:Q]/d}=(Bp^h)^{1/e}.
]

Suppose the fiber has a common twisted source residue. Since all these local rings modulo p^j have the same rational residue identification, this common residue lifts to some T∈O_L modulo mathfrak l^j. At every nonowner mathfrak q over that mathfrak l, Wγ T≡a−ζ mod mathfrak q^j. If the fiber includes the owner, this identity holds there automatically, because Wγ and a−ζ both vanish to depth ≥h≥j and T is integral. Therefore the identity holds modulo the product of all e prime powers in the fiber, namely mathfrak l^j O_K. Relative basis coefficients give
[
 A_0 T\equiv a,\qquad A_1 T\equiv-1,\qquad A_i T\equiv0\quad(i\ge2)
       \pmod{\mathfrak l^j O_L}.
]
Here T and A_1 are units in O_L/mathfrak l^j. Hence all A_i, i≥2, are divisible by mathfrak l^j. If any such A_i were nonzero, its absolute norm would be ≥p^j, contradictory to the stated bound `(Bp^h)^(1/e)<c p^j`. Thus they vanish exactly, and A_1≠0. We have the exact relation
[
 W\gamma=A_1(\lambda+\zeta),\qquad \lambda=A_0/A_1\in L.
]

Although the fiber of reconstruction may not include the actual owner, A_1 is a p-unit at the actual owner's L prime mathfrak l_0=mathfrak p∩O_L. Indeed if A_1 vanished mod mathfrak l_0, then at the actual owner the relation and Wγ vanishing would force A_0 to vanish mod mathfrak l_0 as well (residue embedding O_L/mathfrak l_0→O_K/mathfrak p injective). Then Wγ would vanish at every K prime over mathfrak l_0, which contains at least one nonowner since e≥2, contrary to the actual unique p-owner ideal and p-unit twist. Thus λ is integral at mathfrak l_0 and λ+ζ vanishes at mathfrak p to depth ≥h.

## 2. Relative norm and fixed superelliptic twists

Let f(X)=N_{K/L}(X+ζ), a fixed monic separable polynomial of degree e over L, with distinct roots −σζ for σ∈Gal(K/L). Then
[
 f(\lambda)=N_{K/L}(W\gamma)/A_1^e.
]
The relative norm of the actual principal ideal (Wγ) is mathfrak l_0^h J with J=N_{K/L}(I(γ)) drawn from a fixed finite ideal menu, prime to p for large p. Here the owner residue degree in K/L is one because p splits completely.

For each possible ideal class of mathfrak l_0^(h/g) in the fixed field L, choose a fixed inverse integral class representative J_0, so mathfrak l_0^(h/g) J_0 is principal, generated by U∈O_L. Then
[
 (N_{K/L}(W\gamma)/U^g)=J J_0^{-g}
]
is a principal fractional ideal of a fixed finite menu. Choose one generator for each that is principal. The quotient differs from that generator by a unit of L, and the unit group modulo gth powers is finite; absorb the gth-power remainder into U. Thus
[
 N_{K/L}(W\gamma)=C U^g,
]
with C∈L^× of a fixed finite set independent of p and a. Since g|e,
[
 f(\lambda)=C Y^g,\qquad Y=U/A_1^{e/g}\in L^\times.
]

For every fixed C the affine curve f(X)=C Y^g is geometrically irreducible since f has simple roots and nonzero constant twist. Its smooth projective model has genus (g−1)(e−2)/2: the degree-g map to the X-line is fully ramified at each of the e simple roots and unramified at infinity because g|e, giving the stated value by Riemann–Hurwitz. The hypothesis makes this genus greater than one. Faltings' theorem over the FIXED number field L gives finitely many L-rational points, hence finitely many possible λ across the fixed twist menu. For each such λ, λ+ζ is nonzero because ζ generates K over L and K≠L. It has finite nonzero prime-ideal support (including any denominator primes), so only finitely many owner primes mathfrak p can satisfy its actual vanishing. Their underlying rational primes p likewise form a finite set. This proves the pointwise nonconstancy assertion for all sufficiently large p.

## Scope

The single-fiber size requirement ej>h for fixed bank is often substantially weaker than the prior all-nonowner scalar determinant bound dj>2h. The proof does not need a global scalar relation across different L primes and does not require λ to be rational: classical Faltings over L substitutes for the fourth-power norm descent. It does require index e and depth gcd g large enough for genus >1; no such finiteness is claimed for e=2 or e=4,g=2, and no uniform Faltings statement is made for growing banks or varying twists. The finite excluded set is ineffective. Arbitrary actual owner source values can remain distinct at every complete fiber, so this does not by itself eliminate an isolated native W prime or solve the fixed-shift squarefree-infinitude problem.
