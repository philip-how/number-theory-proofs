# Small projection norms of genuine balanced native owner generators

31 December 2026. This extends the factor-count theorem beyond rational-source profiles: no reconstruction assumption.

Fix a dyadic cyclotomic field K=Q(ζ_D), D=2^t≥8, degree d=D/2. Fix a nontrivial involution σ∈Gal(K/Q), and write F=K^σ, degree m=d/2. Choose a fixed nonzero algebraic integer θ∈K with σθ=−θ (e.g. difference of a power basis element and its image). Fix h≥2 and the balance constants. Let p∈[P,2P], p≡1 modD, be a split rational prime and mathfrak p a choice of prime above p. Consider integral balanced W with (W)=mathfrak p^h I, integral bank I coprime to p, B=NI≤R; every archimedean absolute value of W is comparable to (Bp^h)^{1/d}. The sole prime over p in its ideal is the actual owner. This encompasses the actual exact-depth-h Fermat shifted-power case, irrespective of whether other rational primes divide its row.

Define the two projection coordinates in F
[
 C_-(W)=(W-\sigma W)/\theta,\quad
 C_+(W)=W+\sigma W.
]
Both are nonzero: if W=±σW then their principal ideals agree, but the split primes mathfrak p and σmathfrak p are distinct, contrary to unique p-ownership. The same applies to any choice of σ as above. A fixed positive integer q_0 makes q_0 C_− integral (take an integer clearing denominator θ^{-1}); C_+ already integral. 

**Theorem.** For either projection sign and any P,R,Y≥1, the number of distinct such p with |N_{F/Q} C_±(W)|≤Y for at least one such W is
[
 \ll_{D,h,\sigma,\epsilon} R^{1+\epsilon}Y^{1+\epsilon}
   (1+\log(PR))^{M_{D,h}},
]
where one may take M_{D,h}=d h²φ(2h)+m−2. The constant also depends on the fixed θ and fixed balance constants. For even h one may take M_{D,h}=d+m−2 in the complex-conjugate case, using the explicit quadratic factorization in F(√N_{K/F}δ) from the rational owner-factor-count theorem (for C_+ use the analogous form with real part, or rotate all complex values by the fixed unit i to turn the plus sign into the minus sign). This is a count of actual owner prime generators, not just a count of arbitrary square-norm numbers.

## Proof

First enumerate possible C_±. Multiplying by fixed q_0 puts C in O_F, with absolute norm ≤C_{D,θ}Y and arch house ≤C_{D,θ}(RP^h)^{1/d}. The number of integral ideals in the fixed field F of norm at most C Y is O_{F,ε}(Y^{1+ε}) (elementary prime ideal factor count by rational norm). For each principal ideal the number of generators up to the given house bound is O_F((1+log(PR))^{m−1}): all nonzero integral elements with house ≤X have each conjugate magnitude ≥X^{−(m−1)}, and the unit logarithmic lattice in the fixed field has rank ≤m−1. This works also for F not totally real. Thus the stated Y-dependent count enumerates actual possible projection coordinates, including signs, without any reconstruction.

Second fix an integral bank I, a possible projection C, and a prime ideal class. As in the owner-factor-count theorem, choose one fixed integral ideal J in the inverse class of mathfrak p, and split off the full power:
[
 W=\delta V^h,\quad (V)=\mathfrak p J,\quad(\delta)=I J^{-h}.
]
Here δ ranges through finitely many balanced generators modulo hth powers of units, determined by I,J. A fixed integer q makes qδ integral, its house is O(B^{1/d}), and the house of V is O(P^{1/d}). All constants depend on fixed K,h,J, balance. The absolute norm of V is p NJ.

For the minus sign use E=K(ζ_{2h},u,v), where u^h=qδ, v^h=q σδ. For the plus sign use the exact same definition. These are nonzero algebraic integers in a number field [E:Q]≤D'=d h²φ(2h). Let ξ range over the h roots of unity with ξ^h=1 for the minus sign, or ξ^h=−1 for the plus sign. Then
[
 \prod_{\xi}(uV-\xi v\sigma V)
 =q(\delta V^h\mp\sigma\delta(\sigma V)^h)
 =q T,
]
where T=W−σW=θ C_− in the minus case, or T=W+σW=C_+ in the plus case. The right-hand side is a nonzero integral element of E. Every factor is integral and has house O(R^{1/(dh)}P^{1/d}). The norm of qT in E is at most C_{D,h,θ}Y^{D'/m}: indeed T is either C∈F or θC with fixed θ, and absolute norms from E restrict by field degree. 

Pick one fixed ξ_0 from the relevant root set. Its factor L_{ξ_0} divides qT as an algebraic integer. The number of possibilities for its principal ideal is O(Y^ε), uniformly in the varying bounded-degree field E, by the integer divisor bound (at most D' prime ideals over each rational prime). Given an ideal, generators satisfying this house bound number O((1+log(PR))^{D'−1}), uniformly in E: the unit logarithmic lattice has rank ≤D'−1 and nonzero vectors have a minimum distance uniformly bounded below in bounded algebraic degree by Northcott finiteness; torsion size is uniformly bounded. All individual arch values have lower bounds X^{−(D'−1)} by nonzero integral norm. This is the same packing argument as in the preceding theorem. Given that one factor value, regarding V and σV temporarily as independent variables over E, solve the linear equation for V, and substitute into the product equation; the remaining h−1 distinct factors make a polynomial in σV of exact degree h−1 and nonzero leading coefficient. Thus at most h−1 possible V, and V determines p by its norm. The true σ-conjugation constraint only reduces the count.

Summing over bank ideals I of norm≤R (O(R^{1+ε})), finitely many J and unit representatives, and all enumerated C, gives the claimed theorem, enlarging ε harmlessly.

For even h=2b, choose J inverse to the class of mathfrak p^b and factor W=δV². In the complex-conjugate case, K=F(i), V=A+iC_0 and δ=a+ib, and the imaginary part of δV² is b(A²−C_0²)+2aAC_0. If b=0 this fixes a product in F; otherwise multiply by b and factor over the totally real extension F(√(a²+b²)) of degree ≤d. Fixed denominators from J and the factor 2 can be cleared as before. The product norm is bounded by (RY)^{O_D(1)} since the right-hand side projection lies in F and b has house O(R^{1/d}); thus ideal-divisor bound is (RY)^ε. One factor determines the other, and their distinct linear expressions determine V. This reduces the second unit packing exponent to d−1. The plus projection is reduced to the same argument by replacing W with iW (i is a fixed unit and its conjugate is −i), and changing the fixed anti-invariant θ if needed. This changes no ideal, bank, or balance. Therefore the combined log exponent is d+m−2. The improvement does not depend on any square-bank-norm assumption.

## Angular and Galois incidence for actual Fermat owners

Take σ=c complex conjugation. In the m complex embedding pairs write W_j=|W_j| exp(i α_j), with angles modulo 2π. Since |W_j| are comparable to (Bp^h)^{1/d}, in the two projections we have the exact comparabilities
[
 |N_F C_-(W)|\asymp_{D,\theta} B^{1/2}p^{h/2}
     \prod_{j=1}^m|\sin\alpha_j|,
\quad
 |N_F C_+(W)|\asymp_D B^{1/2}p^{h/2}
     \prod_{j=1}^m|\cos\alpha_j|.
]
The sine formula uses θ_j nonzero at all embeddings and fixed; the cosine formula uses 2 Re(W_j). No product vanishes by unique owner.

For actual depth-two owners with a fixed bounded bank, any fixed δ>0 gives O_{D,δ,ε,R}(P^{1−δ+ε}(1+log P)^{d+m−2}) exceptional primes in [P,2P] for which either product is ≤p^{−δ}, provided 0<δ<1. In particular any one embedding within angular distance O(p^{−δ}) of the real or imaginary axis forces such an exception. For δ≥1 the bound with Y=max(1,C P^{1−δ}) is polylogarithmic (and if δ>1, eventually the fixed-denominator integral projection norm bound rules out the condition entirely). This is genuinely density zero in rational prime p and makes no reconstruction assumption. If R≤p^ρ, the corresponding exponent is 1+(3/2)ρ−δ when Y grows, with the same caveat when Y remains bounded. Thus any δ>(3/2)ρ gives a density-zero actual angular corridor: for ρ<1 the exponent max(ρ, 1+(3/2)ρ−δ) is below one, and for ρ≥1 the projection norm upper bound tends to zero, contrary to its fixed-denominator lower bound.

For native prime rank r, the actual owner p satisfies ord_p(2)=D r, so each p determines the odd prime r. Over prime ranks r∈[X,2X] and actual owners p≤X^γ, bank B≤p^ρ, both projection angular corridors are met for only o(X/log X) ranks whenever γ max(ρ,1+(3/2)ρ−δ)<1, by dyadic summation of the count above. If Y grows this is simply γ(1+(3/2)ρ−δ)<1. Hence in particular, for fixed bounded bank and any γ<1/(1−δ), these angularly degenerate actual depth-two owners cannot cover all large prime ranks. The statement holds for even h with p^{h/2} replacing p in norm scale; then the corresponding exponent is max(ρ,h/2+(3/2)ρ−δ). The arbitrary involution formulation similarly controls near-agreement or near-opposition of whole sets of conjugates, measured by exact norm, not just angles.

This is a necessary avoidance property of actual owners with small projections, not an assertion that arbitrary owner primes or their canonical balanced generators must meet a small-projection corridor. Ordinary cofactor cancellation can accommodate generic angles. No fixed-shift infinitude or singleton exclusion is inferred.
