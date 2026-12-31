# Single-fiber native-owner source nonconstancy with moving banks via fixed polynomial abc

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.* Sharp positive-power bank range, arbitrary repeated depths including odd, and only one complete subfield fiber. Uses the named independently kernel-checked relative abc theorem through its standard fixed-divisor consequence; no moving-polynomial preprint assumption. The earlier classical Faltings argument covered only fixed banks and certain depth gcds. This strengthens it materially.

## Theorem

Fix D=2^t≥8, d=D/2, K=Qζ_D, ζ=ζ_D, and proper subfield L⊊K of index e=[K:L], l=[L:Q]=d/e. Fix h≥2, 1≤j≤h, a fixed nonzero twist γ∈K^× (omit its fixed prime support; scale to integral by fixed rational integer), and fixed arch balance constants.

Let p split completely in K, and actual integer a satisfy p^h|a^d+1, with unique split owner mathfrak p at a−ζ. Let W integral balanced with
\[
 (W)=\mathfrak p^h I,\quad (I,p)=1,\quad B=NI,
\]
all arch absolute values comparable to (Bp^h)^(1/d). The bank I may be arbitrary moving with p, not necessarily of square norm or fixed class. Suppose there is ONE prime mathfrak l of L above p such that throughout its complete e-place K fiber, all nonowner twisted actual source residues (a−ζ)/(Wγ) are equal modulo p^j, under the canonical split rational residue identifications. The fiber may contain the owner, ignored for source comparison.

**Theorem.** Such a constant fiber at actual source precision is impossible for all sufficiently large p if B≤p^ρ for any fixed ρ≥0 satisfying both
\[
 h+\rho<ej,\qquad
 \rho<h(1-2/e)-1.
\]
Equivalently for any fixed positive ε, a constant fiber forces
\[
 B\gg_{K,L,h,j,\gamma,\epsilon}
 p^{\min(ej-h,\ h(1-2/e)-1-\epsilon)}
\]
when that exponent is positive. No assumption on the parity of h, square bank norm, or behavior at other fibers. In particular e≥8 and any fixed h≥2 (including odd) yields a nontrivial bank-power exclusion; at h=2,e=8,j=1 it forbids constant fibers whenever ρ<1/2, even mod p. For e=4,h≥3 similarly ρ<h/2−1 is allowed if the precision threshold holds. At e=4,h=2 the radical inequality is critical and this proof gives no positive exponent.

## 1. Exact single-fiber relative collapse

Recall the elementary argument in the preceding single-fiber Faltings note. Because O_K=Z[ζ]=O_L[ζ], the relative integral basis is 1,ζ,…,ζ^(e−1); write Wγ=Σ A_i ζ^i, A_i∈O_L. Fixed coefficient extraction gives arch house of each A_i O((Bp^h)^(1/d)), hence |N_L A_i|≪(Bp^h)^(1/e) when A_i nonzero.

A common source on the fiber lifts to T∈O_L modulo mathfrak l^j. Then Wγ T≡a−ζ at every prime in the fiber to depth j, the owner congruence automatic if present because both terms vanish to depth h≥j. By relative CRT it is equality modulo mathfrak l^j O_K. In the relative power basis,
\[
 A_0T\equiv a,\quad A_1T\equiv-1,\quad A_iT\equiv0\ (i\ge2)
 \pmod{\mathfrak l^j O_L}.
\]
Thus T and A_1 are units there and mathfrak l^j divides every A_i for i≥2. By norm bound they vanish exactly if (Bp^h)^(1/e)<c p^j, the first asserted condition. Obtain Wγ=A_1(λ+ζ) with λ=A_0/A_1∈L and A_1 nonzero.

At the actual owner L-prime mathfrak l_0=mathfrak p∩O_L, whether or not it is the reconstructed fiber, A_1 is a local unit: if it vanished modulo mathfrak l_0, owner vanishing would force A_0 too, making Wγ vanish at every prime in that fiber, contrary to the genuine unique p-owner ideal and p-coprime twist. Consequently λ is integral at mathfrak l_0 and λ+ζ vanishes at the actual owner to depth exactly h (as (W) has specified exact depth h there).

## 2. Actual primitive denominator and numerator ideals

Let f(X)=N_{K/L}(X+ζ), fixed monic polynomial over O_L of degree e with distinct roots. We have
\[
 f(\lambda)=N_{K/L}(W\gamma)/A_1^e.
\]
The principal relative norm ideal of Wγ is mathfrak l_0^h J_0 with J_0=N_{K/L}(I(γ)), supported away from p and absolute rational norm N J_0=B·N_K(γ). Here γ integral and its positive CM norm is fixed; allowing its fixed denominators instead is harmless after scaling.

Let C_λ be the integral denominator ideal of λ in O_L, assigning each prime the exponent max(0,−v(λ)). Since A_0,A_1 integral, C_λ divides (A_1). Since f monic integral, at a negative valuation of λ the leading term of f uniquely dominates, so the denominator of f(λ) is exactly C_λ^e. Its primitive numerator ideal is
\[
 J_\lambda=(f(\lambda))C_\lambda^e
          =\mathfrak l_0^h J_0\,(C_\lambda/(A_1))^e.
\]
It is integral and coprime to C_λ. Since C_λ|(A_1), the factor (C_λ/(A_1))^e is the inverse of an integral ideal, so the support of J_λ is contained in that of mathfrak l_0 and J_0. At mathfrak l_0, A_1 is a unit and λ integral, so J_λ has valuation exactly h. Thus the normalized logarithmic truncated numerator radical is at most
\[
 (\log p+\log B+O_\gamma(1))/l.
\]
The truncated denominator radical is at most log N C_λ/l, itself at most the absolute height h_abs(λ) by the definition of finite height contributions.

Also the height of f(λ) (equivalently its inverse) is at least log N J_λ/l≥(h/l)log p from that actual numerator valuation. Since f is fixed degree e,
\[
 h_\mathrm{abs}(\lambda)\ge (h/d)\log p-O_{K,L}(1).
\]
This uses the actual owner depth, not a generic approximation or an assumed arch large rational parameter. In particular λ has unbounded height as p grows.

## 3. Fixed polynomial abc and bank lower bound

Use the independently kernel-checked Alpöge–Anonymous–Claude relative abc statement, AbcInequalityRelative.AllDegrees, exact public theorem in the verified collection at https://math.mit.edu/~drew/alpoge-anon-claude/ and https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRelative.lean (same fixed-field implication used in earlier repository proofs). This gives, for each fixed number field and fixed increment δ>0, logarithmic abc with an additive constant. We use it as named external theorem, not a new replay.

Its usual fixed squarefree-divisor consequence on P¹ is the following. For fixed squarefree f of degree e over L, mark its e geometric roots and infinity. If F is the homogeneous binary form Y·f_hom(X,Y), degree e+1, then for every fixed ε>0 and point λ off the divisor,
\[
 (e-1-\epsilon)h_\mathrm{abs}(\lambda)
  \le N_L^{(1)}(F,(\lambda:1))+O_{f,L,\epsilon}(1).
\]
For completeness choose a fixed marked-point Belyi map over a fixed extension L' sending those e+1 points into {0,1,∞}, branched only over these three values. If its degree b, Riemann–Hurwitz gives b+2 distinct inverse images. Outside finitely many bad places the truncated radical of the Belyi value counts only contacts with those inverse images. The b+2−(e+1) extra fixed points contribute at most that number times h_abs(λ)+O(1), using the fixed-point local-height bound, while the Belyi value has height b h_abs(λ)+O(1). Apply verified relative abc over L' with increment small enough, rearrange, and normalize back to L: the full fixed L-defined marked divisor contact count pulls back without change outside finitely many ramified/bad reduction primes. This yields the stated coefficient; finitely many λ exactly equal to branch preimages can be omitted, since their heights are bounded and the actual height lower bound tends to infinity. This uses only a FIXED form and field extension, not any moving binary forms result.

For the particular monic f here, the normalized truncated count of its roots and infinity is, outside fixed bad places, bounded by the sum of the truncated numerator ideal J_λ and denominator ideal C_λ weights from section 2. Therefore
\[
 (e-1-\epsilon)h_\mathrm{abs}(\lambda)
 \le \frac{\log p+\log B}{l}+h_\mathrm{abs}(\lambda)+O(1).
\]
Move the denominator height across and use the actual owner lower bound:
\[
 (e-2-\epsilon)\frac h d \log p
 \le \frac{\log p+\log B}{l}+O(1).
\]
Multiplying by l=d/e gives
\[
 \log B\ge [h(1-2/e)-1-\epsilon h/e]\log p-O(1).
\]
The increment ε is arbitrary fixed, so this proves the asserted bank-power lower bound whenever the relative collapse magnitude condition holds. If that condition fails, B≳p^(ej−h) directly. Combining cases proves the theorem and its quantitative formulation. Constants depend only on fixed fields, exponents, twist and balance, and the chosen abc increment; no finiteness of bank classes or fixed B is needed.

## Scope

At h=2 and e≥8 this gives genuine growing-bank lower pressure at precision as low as p, with exponent approaching 1 as e grows; at higher h it handles odd depths that the simpler square-ideal Faltings argument did not cover. It still only prohibits source constancy on one complete fiber for small enough bank, and does not force an arbitrary true owner to have such a constant source. Ordinary cofactor factors elsewhere are unrestricted. No fixed-shift squarefree-infinitude claim.
