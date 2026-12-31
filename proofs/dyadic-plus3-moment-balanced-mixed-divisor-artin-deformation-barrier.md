# Moment-balanced non-torsion divisor reciprocity and the exact first-owner-digit deformation barrier

31 December 2026. New genuinely mixed construction, including the actual original/reciprocal Mordell pair; its obstruction is an exact local deformation identity. No generic square-owner exclusion. Unlike earlier torsion-only units, the functions here have non-torsion divisor support in a multi-point lattice, and *no one division target* needs to split at their exterior divisors. A signed vector of principal divisors cancels every exterior Artin contribution precisely.

## 1. Actual points and a finite moment-balanced stencil

Use either one actual +3 Mordell point or the two points P₁,P₂ of the [actual sextic reciprocal joint theorem], on the same fixed j=0 curve E over a fixed sextic CM extension and the actual quadratic K. In the two-point case n=6m, both points are globally independent as established there. At a good actual exterior p with h=2, each P_i reduces to nonzero two-torsion; subtract the unique unramified lifted two-torsion S_i to obtain a formal point H_i of exact absolute depth one. At bad rational 2,3 the P_i are defined over a bounded list of local fields before p-torsion is adjoined (the curves, CM sextic factor and possible local quadratics are fixed). Hence after fixed potential-good-reduction extension their reductions have prime-to-p order for p above a fixed constant. These are the only specific actual-point properties used in the construction.

Adjoin a fixed prime-to-p torsion field containing E[2], E[3]. Choose a nonzero order-three point T₀, and a nonzero order-two point S₀. Let Q₀ be a nonzero connected p-torsion point at the chosen CM p-place, and Q₁=Q₀+S₀. The global base L contains all E[p], the fixed points and torsion and the actual quadratic field. Work in the abelian compositum of their relative p-division splitting fields, writing v_i and v_Q for Artin/Frobenius maps with translation labels E[p]. The p-division Artin of Q₁ is the same as of Q₀, since S₀ is invertibly p-divisible already in L.

For integer vectors a_j=(a_{j1},...,a_{jd}) and integer signed weights n_j, take any finite stencil satisfying ALL moments of degree ≤2:
  Σ_j n_j=0,  Σ_j n_j a_{ji}=0,  Σ_j n_j a_{ji}a_{jl}=0    (all i,l).
There are many nonzero stencils: in d=2 take a=(u,v), u=0,1,2, v=0,1, with weights (-1)^(u+v) binom(2,u); the second difference in u times first in v kills every polynomial of total degree at most two. Set R_j=T₀+Σ_i[a_{ji}]P_i. Combine coincident terms if necessary. These support points generally are non-torsion.

Define divisors
    D_i=Σ_j n_j a_{ji}(R_j),       D_Q=−Σ_j n_j(R_j).
All are principal: degree zero by moments, group sum zero since for D_i its coefficient of T₀ is Σ n_j a_{ji} and coefficient of each P_l is Σ n_j a_{ji}a_{jl}; for D_Q use degrees zero and first moments. By the elliptic principal-divisor criterion choose rational functions f_i,f_Q over the field of these points before p-torsion is adjoined. Define u_i=f_i(Q₀)/f_i(Q₁), u_Q=f_Q(Q₀)/f_Q(Q₁). These evaluations are finite nonzero in characteristic zero: if an R_j equals either Q, it would give a nontrivial torsion relation of the original/reciprocal independent points, or R_j=T₀ when all a_j zero, incompatible with the p-primary part of Q. For the one-point case nontorsion alone suffices. One may also just restrict to stencils avoiding any such equality.

## 2. Exact exterior cancellation by vector intersection multiplicities

At a good finite prime outside p, using the smooth proper model over the valuation ring, the valuation of f_i(Q₀)/f_i(Q₁) is
       Σ_j n_j a_{ji} I_j,
where I_j is the difference of local intersection multiplicities of the sections Q₀,Q₁ with R_j. The common vertical coefficient of div(f_i) cancels; the same statement for f_Q has weights −n_j. This follows directly by evaluating the Cartier divisor of the rational function on the two sections, which are disjoint in characteristic zero. All relative division extensions are unramified at good q≠p. If I_j≠0, one of the two sections reduces to R_j. Then
      Σ_i [a_{ji}]P_i − Q₀
reduces to −T₀ or S₀−T₀, both of order prime to p. This exact residue-group relation has a local p-preimage by Hensel as p is a unit. Hence its translation Frobenius is zero:
        Σ_i a_{ji} v_i − v_Q=0.
Therefore the weighted sum of the exterior Artin contributions is exactly zero, pointwise, since it is Σ_j n_j I_j times these relation vectors. No assumption about a common division target is used.

At bad rational 2,3 pass to a fixed potential-good-reduction extension as in the previous compensated theorem. The reductions of P_i have prime-to-p order for sufficiently large p, so each R_j also has prime-to-p order; the Q sections have nonzero p-primary reduction. Neither intersects any reduced divisor support. Every evaluation ratio is then a unit, by cancellation of the common vertical normalization in the smooth good model; this descends to the original place. The actual P_i relative extensions at 2,3 are locally split (established original and reciprocal theorems), and the torsion extension is unramified over E[p], since the potentially-good finite inertia has order prime to p and the mod-p representation is faithful on it for p>7 (the congruence kernel is pro-p). Thus units contribute zero there. Archimedean places are complex. The global principal idele relations give the exact vector identity
       Σ_(𝔭|p) [Σ_i Art_(P_i)(u_i) + Art_(Q₀)(u_Q)] = 0.        (1)
This is a new mixed non-torsion-divisor Artin bank construction.

## 3. General connected CM first digits (both inert and split)

For use at the chosen connected p-place, let C₀=Q_p or Q_pζ₃, with residue size q₀=p or p² respectively, and F/C₀ any finite unramified extension containing the local point data and the opposite etale torsion. In the split case choose the CM prime element ϖ realizing the reduction Frobenius endomorphism of the ordinary E/F_p; its connected formal reduction is t↦t^p and derivative is this prime element. In inert p use ϖ=−p, since the rational Frobenius squared is [−p] on the good supersingular reduction. In both cases the formal group over O_C₀ is Lubin–Tate for ϖ, and p=κϖ for a CM local unit κ. Let L₁=F(E[ϖ]) on the connected axis, with ramification q₀−1 and primitive parameter θ=t(Q₀). Write h_i=ℓ(H_i)/p mod p in residue κ_F. At the actual first square-owner depth the simply ramified relative connected Kummer extension of H_i has conductor2; for its [p]-translation label in the chosen connected line, the exact maps are
   Art_(P_i)(1+cθ) = −Tr_(κ_F/F_{q₀})(h_i c),
   Art_(Q₀)(1+p x) = Tr_(κ_F/F_{q₀})(x).                (2)
The second map kills U^(q₀). These formulas include any unramified residue extension, even of degree divisible by p.

For completeness generalize the exact explicit-reciprocity calculation from the prior inert compensated note. Use a tangent-one LT coordinate with [ϖ](X)=ϖX+X^(q₀), primitive ξ satisfying ξ^(q₀−1)=−ϖ. Represent the formal target β by the series β(X)=bX^(q₀−1), b=β/(−ϖ) integral. Represent the input unit with first digit c by the integral Artin-Hasse series α(X)=E_p(cX) for Teichmüller c∈O_F. In the Fesenko–Vostokov Ch.VIII §2.4 odd-p explicit Hilbert formula (same source as previous note), use Φ=(α'/α) l_F(β)−l_m(α)[(Δ/ϖ)log_Fβ]', and s=ϖX+X^(q₀). The first term is integral and degree-(q₀−1) coefficient cb. If q₀=p^f₀ (f₀=1 or2), then l_m(α)=(1−Δ/q₀)logα is the sum of the Artin-Hasse logarithm terms indexed 0≤j<f₀ (Frobenius of the unramified coefficients sends c→c^q₀); its denominators divide p^(f₀−1). The derivative of log_Fβ is integral, and the Δ followed by derivative and division by ϖ multiplies coefficient n by q₀ n/ϖ, giving denominator cancellation to valuation≥f₀−1. Hence the second term is integral and starts at degree>q₀−1. Expanding 1/s=X^(−q₀)Σ_(j≥0)(−ϖ)^j X^(−j(q₀−1)), residue mod p is cb. Taking trace F/C₀ and then converting [ϖ]-preimage label to [p]-preimage label multiplies by κ^−1=ϖ/p. Since b=−β/ϖ and β/p≡h_i, this gives exactly the minus sign in the first formula (2). For the torsion map, Norm_(L₁/C₀)(1+px)≡1−p Tr_(F/C₀)x mod p², and inverse-unit LT reciprocity acts on a [p]-preimage by translation [Tr x]Q₀. Its relative torsion conductor is q₀. This proves (2) with common arithmetic Artin convention. Base constants from F^× have zero connected Art_(P_i) by tame equivariance (the base input fixed, connected output nontrivial scalar character).

## 4. Exact local deformation identity for the mixed bank

At a connected p-place set R_j⁰=T₀+Σ_i[a_ji]S_i (prime-to-p torsion), and form the specialized divisors D_i⁰,D_Q⁰ with the same weights. They remain principal by the same moment equalities. Choose f_i⁰,f_Q⁰ rational over the unramified local base F with these divisors. All R_j⁰ are order-three translates of order-two torsion, so are distinct from O and S₀ even after good reduction (prime-to-p torsion injects). Thus both eval neighborhoods are away from support.

In the good smooth elliptic model over O_F (uniformizer p), the sections R_j and R_j⁰ agree modulo p and their first-order difference in the invariant addition coordinate is p H_j, H_j=Σ_i a_ji h_i. Normalize the rational ratio f_Q/f_Q⁰ by a constant in F^× so its vertical valuation is zero and its reduction is 1. Such normalization exists: their horizontal divisors specialize to the same Cartier divisor, so after vertical scaling the reduced ratio has no divisor on the smooth proper special fiber and is constant. More formally at each support reduction use local relative parameter z; the horizontal sections have equations z−z(R_j) and z−z(R_j⁰), which coincide mod p, so the reduced ratio of local equations is 1 and its remaining local factor is a unit. This gives a globally nonzero constant reduced function.

Define the first-order rational deformation A on the special fiber by
            f_Q/f_Q⁰ ≡ 1+p A   mod p²
after this constant normalization. Away from the support A is regular. At a point S among the reduced R_j⁰, choose invariant local formal coordinate z centered there. Locally replacing a divisor factor z^(e_j) by (z−p H_j)^(e_j) gives ratio 1−p e_j H_j/z mod p² (up to regular factors), with e_j=−n_j for f_Q. More generally R_j⁰ itself is the lifted S so coordinate exactly0; coincident reductions add. Therefore A has at most simple poles and its pole coefficient at S is
                 Σ_(j:R_j⁰=S) n_j Σ_i a_ji h_i.
Let D denote the derivation dual to the invariant differential on the smooth reduced elliptic curve. D log f_i⁰ has simple pole coefficient Σ n_j a_ji at the same S and no other poles. Consequently
                A − Σ_i h_i D log f_i⁰
is a regular function on a smooth proper elliptic curve over κ_F, hence constant. In particular
 A(O)−A(S₀)=Σ_i h_i [D log f_i⁰(O)−D log f_i⁰(S₀)]     (3)
in the residue field. This is the exact first-order *non-torsion divisor deformation* identity.

Evaluate partial Artin maps at the two torsion arguments. For each i, the ratio u_i differs from u_i⁰=f_i⁰(Q₀)/f_i⁰(Q₁) by a unit congruent1 mod p because both evaluation neighborhoods avoid support (constant normalization cancels). This is invisible modulo the actual connected conductor2, since v_L1(p)=q₀−1>2. Expanding u_i⁰ at the two neighborhoods gives first digit [D log f_i⁰(O)−D log f_i⁰(S₀)]θ, up to a constant from F^× killed by tame equivariance. Thus its Art_(P_i) is the negative trace of h_i times that derivative difference by (2). For u_Q/u_Q⁰, the first-order quotient gives
       1+p[A(O)−A(S₀)] mod U^(q₀),
because the reduction error O(θ) times p has exactly valuation q₀, and O(p²) is deeper. Its Art_(Q₀) is the positive trace of this difference, again (2). Equation (3) then gives the exact local cancellation
     Σ_i Art_(P_i)(u_i) + Art_(Q₀)(u_Q)
                   = Art_(Q₀)(u_Q⁰)                  (4)
at each connected place (in the chosen connected axis).

At split p, project onto the fixed global connected CM axis of Q₀. At the opposite CM places this axis is etale: actual P_i have local preimages under its etale isogeny (unit formal derivative, invertible on their lifted two-torsion), and the Q torsion division is unramified there. Both Q arguments reduce with nonzero etale p-primary order, disjoint from R_j reduction of prime-to-p order, so u_Q is a unit and contributes zero in the opposite projection. This justifies focusing on the connected places in (1).

## 5. The remaining specialized torsion term is zero *pointwise*

We can resolve the right side of (4) exactly at each connected p-place, even if the lifted S_i and specialized functions vary with the embedding. This uses only the norm distribution relation for a rational elliptic function with prime-to-p torsion divisor.

Enlarge the unramified base F/C₀ if necessary to contain its full prime-to-p torsion divisor support; in our construction it already contains all R_j⁰ and the evaluation torsion Z=O,S₀. Let σ be the arithmetic q₀-Frobenius automorphism generating Gal(F/C₀). The CM uniformizer [ϖ] reduces to q₀-Frobenius, by its choice in §3. On every prime-to-p torsion point R in this unramified field, [ϖ]R=σR exactly: the two points have the same reduction, and reduction is injective on prime-to-p torsion. For f=f_Q⁰, pushforward of div f under [ϖ] is therefore div(σ f). The characteristic-zero isogeny [ϖ] is etale of degree q₀, so the elliptic-function distribution identity is
    ∏_(R∈E[ϖ]) f(Z+R) = C (σ f)([ϖ]Z)
for a nonzero constant C independent of Z. Indeed the divisors on both sides are the pullback under [ϖ] of the same pushed-forward torsion divisor; two nonzero functions with identical divisors differ by a scalar.

The connected torsion Galois orbit of primitive Q₀ consists of all R∈E[ϖ] \ {O}; over unramified F it still has full scalar tame group of size q₀−1. For either base torsion Z=O or S₀,
    Norm_(L₁/F) f(Z+Q₀)
       = C (σ f)([ϖ]Z)/f(Z)
       = C σ(f(Z))/f(Z).
There is no pole or zero at these Z or the evaluated sections, by the chosen support T₀+two-torsion. Hence for u_Q⁰=f(Q₀)/f(Q₀+S₀), the norm to F is σ(w)/w, w=f(O)/f(S₀). Its norm further to C₀ is exactly 1 by telescoping over the cyclic unramified extension. Local class field norm compatibility and the inverse-unit LT torsion reciprocity now give Art_(Q₀)(u_Q⁰)=0 **at this place individually**. If F was enlarged unramified to contain support, one can instead start with that chosen F from the outset (all support and relevant functions are defined there); the actual valuation and Artin formulas above are unchanged. No illicit division by an unramified extension degree is needed.

Thus (4) is zero pointwise at every connected p-place, for either inert or split owner, independently of the choice of local order-two lifts. The opposite split projection was already zero. The complete mixed non-torsion moment-stencil construction therefore produces an exact global Artin relation whose local first-owner-digit content is identically zero: the actual non-torsion deformation cancels by (3), and the specialized torsion function contributes a trivial LCFT norm by the displayed distribution relation.

This is a method barrier for first-owner-digit moment-balanced mixed divisor tests. It does not rule out higher-order interactions or different exterior cancellation strategies; no generic owner exclusion.