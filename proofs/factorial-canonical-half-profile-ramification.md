# Exact canonical half-profile and real ramification rigidity for a factorial norm

AI-assisted research, 27 December 2026. This is an unconditional result for an actual normalized factorial translate, not a squarefree-infinitude theorem. It gives a canonical order-two class, an exact transfer from all exterior factors to factorial primes, and a sharp relative-degree principalization in the abelian setting. The half-profile is *not* an individual prime class.

## 1. Statement

Let F be a positive even integer and S=F+1. Suppose S is not a square, and write F=d m² with d>0 squarefree and m>0 integral. Assume d has at least one odd prime factor. For fixed positive c and sufficiently large n, the normalized factorial F=n!/c is integral and even and d has an odd prime factor: choose a prime ℓ between n/2 and n, by Bertrand's postulate, with ℓ>c. Then v_ℓ(F)=1. The nonsquare hypothesis on S remains explicit.

Use the positive real square roots x=√F and y=√S. Define
```
 K=Q(i x)=Q(√−d),       K0=K(y),
 α=1+i x ∈ O_K,         Norm_(K/Q) α=S.
```
K0 is a biquadratic abelian CM field, with maximal real subfield Q(y). There is a unique integral ideal J of O_(K0) with
```
 J²=(α) O_(K0).
```
The following statements hold.

1. Each odd rational prime q|S splits in K, and precisely one of its two K-primes divides α. If e=v_q(S), then at every prime of K0 lying over that orientation the valuation of J is e/2 for even e, and e for odd e. No other primes over q divide J. In particular an actual exterior square owner p>n of n!+c of exact even depth 2h is a coordinate of valuation h in J, with p unramified in K0.

2. The class [J] has exact order 2 in Cl(K0). It can be transferred exactly to the factorial support: there is a unique integral ideal L satisfying
```
 L²=(2(1+y)) O_(K0),       (α+y) O_(K0)=J L.
```
Every prime below the support of L divides 2F; the norm of 1+y from Q(y) is −F. Thus [J]=[L]^(−1). All exterior factors are eliminated *collectively* by this relation.

3. Suppose E/Q is any finite Galois CM extension containing K0 in which J O_E becomes principal. Write E^+ for its maximal real subfield. Then E contains a pure imaginary unit, and for every rational prime ℓ|d and every prime λ of E^+ over ℓ,
```
 e(λ/ℓ) is even.
```
In particular J cannot principalize in an abelian extension for which the maximal real subfield remains unramified at even one of the odd factorial primes occurring to odd exponent in F.

4. The relative principalization degree 2 is attained in the explicitly abelian extension
```
 E1=K0(i)=Q(i,x,y).
```
Indeed v=x+y is an integral unit and
```
 β=(1+i)(v−i)/2 ∈ O_(E1),          β²=α v,
 (β) O_(E1) = J O_(E1).
```
The real field E1^+=Q(x,y) has the required even ramification at every ℓ|d. The minimal degree among all extensions of K0 principalizing J is 2, and that degree is attained within a Galois CM (in fact abelian) extension.

## 2. Local exact half-profile

Since gcd(F,S)=1 and S is odd, every prime q|S is odd and does not divide F or d. The congruence −F≡1 mod q implies −d≡m^(−2) mod q, so q splits and is unramified in K. The ideals of α and its conjugate can meet only at primes dividing their sum 2. Since α has odd norm, they do not meet at any prime dividing S. Consequently, writing q O_K=P Pbar with the orientation chosen by α, its exact contributions to (α) are P^e and no Pbar, where e=v_q(S).

The real quadratic field Q(y)=Q(√S) has ramification index 2 at q exactly when e is odd; when e is even it is unramified there. This follows from the squareclass of S in Q_q: for odd e a square root gives a ramified quadratic extension, while for even e its unit squareclass gives either a split algebra or an unramified quadratic extension. As K is split at q, the same ramification index applies over the selected P in K0/K. Thus the valuation of α at each of the K0-primes above P is 2e for odd e, and e for even e. These are all even. There is no contribution at 2 or any other rational prime. Unique factorization of integral ideals gives J and the stated exact formula.

For a factorial F=n!/c with fixed c>0 and n large, p>n never divides c, so e=v_p(S) is also the precise depth in n!+c. The formula applies irrespective of any other square factors of S. The unramified assertion for an even-depth p is relative to Q (both K and Q(y) are unramified there).

## 3. Exact transfer to small factorial primes

We have α+barα=2, α barα=S=y². Direct expansion gives
```
 (α+y)² = α² + 2αy + y²
         = 2α(1+y).
```
Define the fractional ideal L=(α+y)/J in K0. Its square is (2(1+y)), an integral ideal. Therefore its prime valuations are all nonnegative, so L is integral and is the unique square root ideal of that principal ideal. This establishes the exact transfer formula.

Since Norm_(Q(y)/Q)(1+y)=1−S=−F, the support of (2(1+y)) lies over 2F. The support of J lies over S; these supports are disjoint because F is even. Thus the principal element α+y carries each exterior half-valuation from J unchanged and all its remaining factorization lies over factorial primes. This proves [J]=[L]^(−1) and is a transfer of the full exterior ideal profile, not of just a selected p.

## 4. Rigidity of real ramification

Assume now that E/Q is finite Galois CM, contains K0, and J O_E=(b) for some nonzero b∈E. Since J²=(α), there is a unit u∈O_E^× with
```
 b²=α u.
```
Complex conjugation is central in Gal(E/Q) because E is Galois CM. The quotient bar u/u is a unit all of whose archimedean conjugates have modulus 1, hence a root of unity by Kronecker's theorem. Put
```
 η=b bar b/(y u).
```
Then η²=bar u/u, since α barα=S=y². Consequently η is itself a root of unity. The expression
```
 w=η u = b bar b/y
```
is a real unit in O_(E^+)^×. Its sign at every real embedding of E^+ equals the sign of the corresponding image of y, because b bar b is totally positive.

The nontrivial automorphism of K0/K sends y to −y; it extends to an automorphism τ of E over Q by normality. Thus τ fixes α. From b²=α u one gets
```
 (τb/b)² = τu/u
          = (τw/w)(η/τη).
```
The quotient τb/b is a unit (either by unique ideal square roots or because its square is a unit). Since τ(y)=−y, the sign pattern of w shows that τw/w is totally negative in E^+. More explicitly, for every embedding σ:E→C, sign σ(w)=sign σ(y), whereas sign σ(τw)=sign σ(τy)=−sign σ(y). This comparison is legitimate because τ preserves E^+.

The finite cyclic group μ(E) of roots of unity has even order M (it contains −1). Every automorphism acts by an exponent a coprime to M, hence a is odd. In particular η/τη=η^(1−a) is a square in μ(E). Choose ξ∈μ(E) satisfying ξ²=η/τη. Define
```
 γ=(τb/b)/ξ ∈ O_E^×.
```
Then γ²=τw/w is totally negative, so at the chosen complex embedding γ is nonzero and purely imaginary. Hence barγ=−γ. Since √−d∈K⊂E is also purely imaginary, the quotient t=γ/√−d belongs to E^+. We obtain
```
 γ barγ = d t² ∈ O_(E^+)^×.
```
At any prime λ of E^+ lying above a rational ℓ|d, the normalized integer valuation gives
```
 0=v_λ(d t²)=e(λ/ℓ)+2 v_λ(t),
```
because d is squarefree. Therefore every such ramification index is even. This proves the asserted necessary condition and the existence of the pure imaginary unit. No bounded-degree or conductor assumption on E was used.

In particular K0 itself cannot principalize J: if ℓ is an odd prime dividing d, then ℓ|F but ℓ∤S, so ℓ is unramified in K0^+=Q(y). Its ramification index is 1, contradicting the necessary condition. Since J² is principal, its class has exact order 2.

## 5. Explicit optimal abelian principalization

Set E1=K0(i). It contains x=√F because i x already lies in K; conversely it is generated by i,x,y. It is a finite Galois abelian CM field; its real subfield is Q(x,y). The element v=x+y is an algebraic integer with inverse y−x, since y²−x²=1. Thus v is a unit and v−v^(−1)=2x.

Define β=(1+i)(v−i)/2. A direct identity gives
```
 β²=(i/2)(v−i)²
    =v+(i/2)(v²−1)
    =v(1+i x)
    =v α.
```
The right hand side is integral, so β is integral by the monic equation T²−vα=0 over O_(E1), and transitivity of integrality. Its squared ideal equals (α)= (J O_(E1))², because v is a unit. Unique ideal factorization proves (β)=J O_(E1).

The extension has degree at most 2 over K0 and must be proper by nonprincipality of J in K0. The minimal degree is consequently 2 even among arbitrary finite extensions. At every prime ℓ|d the real field E1^+ contains Q(√d), which is ramified at ℓ (also at 2 when d is even). The real-field ramification is therefore even at every such ℓ, exactly as required by §4.

## 6. Scope and limitation

The ideal J includes half-depth contributions at *every* prime over S, after the prescribed ramification. A p of exact depth 2 supplies one exponent at its chosen unramified orientation; a prime of odd depth 1 supplies one exponent at its chosen ramified orientation. The class-transfer identity of §3 removes the full collection collectively; it cannot be divided into an ideal identity removing all other S-primes while preserving the p-coordinate. This theorem is not a principalization theorem for the pure p-class.

The unit-twisted root in §5 removes a sign obstruction that would occur on adjoining √α alone: if S is nonsquare, a rational √S cannot be totally positive in a number field containing it, so √α alone cannot belong to any CM field (its absolute square would be a totally positive square root of S). Twisting by v=x+y makes the root possible in an abelian CM field. This is an exact statement about actual α and its half-profile; no exclusion of p²|n!+c follows. The nonsquare S hypothesis and the distinction from a fixed-shift squarefree-infinitude theorem are essential.

For comparison, the negative translate has the related elementary identity: if T=F−1>0, x=√F, y=√T, v=x+y (inverse x−y), α=1+x, then (v+1)²/2=α v. This yields an abelian half-ideal principalization upon adjoining √2 once the half-ideal is defined; the real ramification proof for the positive translate uses CM conjugation and is not claimed there.