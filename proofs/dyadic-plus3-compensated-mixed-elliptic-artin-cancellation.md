# Torsion-compensated actual mixed elliptic Artin identity, and its exact inert h2 local cancellation

31 December 2026. A genuinely new route using mixed global elements outside the earlier torsion-only S-unit class, followed by an explicit obstruction. The compensated target P−Q absorbs every exterior divisor of the mixed element, without adjoining extra torsion. It gives an identity involving the derivative at the actual lifted order-two point, not just the previously vanishing slope at O. However the two local maps cancel EXACTLY, by explicit Lubin–Tate reciprocity. This is a proved method barrier, not a generic square-owner exclusion.

## 1. Actual row and compensated target

Use an actual sufficiently large +3 row A=2^n+3=Tz², n=3s+r, B=3·2^(2r), E:y²=x³+B, P=(2^(s+r),2^r z√T), K=Q√T, C=Qζ₃. Let p≫1 be an actual inert owner with v_p(A)=2. The finite lower bound on p below may depend only on the three fixed curves and their local potential-good-reduction extensions at 2,3, not on n,T. Put Q₀∈E[p]\{O} (a primitive connected torsion point at the inert p-place), L=CK(E[p]). By the established local theorem L has two p-places exchanged by τ, the quadratic involution fixing C(E[p]) and negating P, both with local field L₁=C_p(E[p]), C_p=Q_pζ₃, residue F_{p²}. Denote q₀=p² (to avoid confusing with the torsion point Q₀).

Let M_P/L and M_Q/L be the relative p-division splitting fields of P and Q₀, respectively. They are abelian, with translation labels in E[p]. M_Q=L(E[p²]) locally at p; globally the field of one nonzero Q₀ preimage contains the corresponding translations but need not be all full p² torsion, which is not needed. In the compositum N=M_P M_Q let Art_P, Art_Q denote the two relative Artin homomorphisms with compatible labels in E[p]. The division field of D=P−Q₀ is a subfield of N and its Artin action is exactly Art_D=Art_P−Art_Q, by subtracting chosen division preimages. No linear disjointness is needed for that identity.

Let g be any nonzero rational function on E over CK with divisor supported on prime-to-p torsion of order dividing an integer m supported on 6T, and satisfying τg=g^−1. Define the genuinely mixed element
      u_- = g(Q₀−P)/g(Q₀) ∈ L^×.
It is defined and nonzero because P is nontorsion and Q₀ has exact order p. It need not be an S-unit for the original S: it can have outside-row valuations. The key is that every such valuation is harmless for the *compensated* actual division target D.

## 2. Every exterior valuation is neutralized without extra torsion

At a good finite prime outside p, pass if necessary to a finite local extension containing the torsion divisor support. In the smooth proper good model the divisor of g is the horizontal torsion divisor plus a vertical multiple of the special fiber. After removing its vertical scalar, the function is a unit at any section whose reduction avoids the divisor support: this follows from regularity of the model and the Cartier divisor of g. Thus if two evaluated sections reduce away from support, their ratio has valuation zero, irrespective of the chosen scalar or the extension.

The reduction of Q₀ has exact order p at any good prime of residue characteristic different from p, while every divisor-support point has order prime to p. Therefore g(Q₀) always evaluates away from reduced support. If u_- has nonzero valuation at a good prime, the reduction of Q₀−P belongs to the reduction of the torsion support. It then has order prime to p, so it is divisible by p in the local residue group (multiplication by the inverse of p modulo its order); good reduction and Hensel lifting with p a unit yield a local p-preimage. Consequently the actual relative extension for D=P−Q₀ splits there, giving Art_D(u_-)=0 at that prime.

At primes over q|A, q>3, q≠p, P reduces to nonzero two-torsion, so both Q₀ and Q₀−P have nonzero p-primary reduction and avoid all divisor support. Their ratio is a unit even if g has a bad vertical normalization. At 2,3 use a fixed finite extension where E_B has good reduction, enlarging it to contain every local quadratic completion of K (there are finitely many, and B has only three possibilities), and C. The reduction of P then lies in the finite elliptic group over this fixed residue field, independently of the row. Choose p greater than the maximum order of these finitely many groups. Then this reduction has order prime to p. In any further extension Q₀ still reduces to exact order p (residue characteristic 2 or3), and all divisor-support torsion reductions have prime-to-p order. Again both evaluation sections avoid support in the good model, so the ratio is a unit; this conclusion descends from the extension. Division by p is invertible on local formal groups, and at q|6 the original potentially good reduction component/groups have p-free order for our p. In particular the p-division extensions of P and Q are unramified over the base containing E[p] at q≠p: for Q this follows from potentially-good inertia of order prime to p and trivial mod-p image (the kernel of reduction GL₂(Z_p)→GL₂(F_p) is pro-p); for P at q|6 the established local splitting theorem applies. Thus a unit contributes zero at 2,3. At any good place outside p without a nonzero valuation, p-division is finite étale and unramified, so again the unit contributes zero. Infinite places are complex.

Therefore applying the principal idele relation to this *single mixed element in L* in the compensated relative field gives
    Σ_(𝔭|p) (Art_P−Art_Q)(u_-) = 0.                     (1)
No extra p² torsion was adjoined to kill the exterior valuations; doing that would lose the test by p-primary transfer.

## 3. Exact mixed identity at one inert place

Set u_+=g(Q₀+P)/g(Q₀). The τ-anti relation gives τu_-=u_+^−1. On relative translations for P the involution acts by −1 (negates P, fixes p-torsion), while on Q labels it acts by +1 (fixes Q₀, p-torsion and the respective torsion extensions up to the natural conjugation, which is trivial because the CM torsion field is abelian over C). Transporting the two summands in (1) to a fixed p-place thus yields the exact identity
 Art_P(u_-u_+) = Art_Q(u_-/u_+)
or explicitly
  Art_P(g(Q₀−P)g(Q₀+P)/g(Q₀)^2)
       = Art_Q(g(Q₀−P)/g(Q₀+P)).                        (2)
This is the genuine compensated mixed reciprocity constraint. It involves g near the lifted two-torsion S of the actual P, not solely near the origin as in earlier torsion-only units.

## 4. Exact first Lubin–Tate digits, including their relative sign

We compute the constants using the explicit generalized Hilbert pairing in Fesenko–Vostokov, Local Fields and Their Extensions, Ch. VIII §2.4, https://ivanfesenko.org/wp-content/uploads/2021/10/vol.pdf (PDF lines 10270–10316 in the text extraction; formula for odd p). The source uses arithmetic Artin and the Lubin–Tate unit action by inverse units (§1 exercise 7 and §2.1, lines 10159–10196). Here is the specialized coefficient calculation, rather than an unspecified nonzero constant.

At inert p, the connected formal group of E is Lubin–Tate for uniformizer ϖ=−p: its derivative is −p and its reduction is X^(q₀), since the supersingular Frobenius squared on this j=0 reduction is [−p]. Use the integral tangent-one Lubin–Tate isomorphism with the group F having [ϖ](X)=ϖX+X^(q₀). Its primitive torsion ξ satisfies ξ^(q₀−1)=p and differs from the original parameter θ=t(Q₀) by O(θ²). Let S be the rational local lift of the actual nonzero two-torsion reduction of P, and H=P−S. Its logarithm has depth one; put h₀=ℓ(H)/p mod p∈F_{q₀}^×. In the LT coordinate β of H write β=p b with b∈O_Cp^×, b≡h₀ mod p.

To compute Art_P on 1+cθ mod U², choose a Teichmüller lift c∈O_Cp and α(X)=E_p(cX), the integral classical Artin–Hasse exponential, so α(ξ) has exactly that first digit. Choose β(X)=b X^(q₀−1), evaluating to β at ξ. The cited formula has
 Φ=(α'/α) l_F(β) − l_m(α) [(Δ/ϖ) log_F β]',
 s(X)=[ϖ](X)=ϖX+X^(q₀),
 and pairing [Tr Res_X(Φ/s)](ξ).
Here Δ raises X to X^(q₀) and applies the q₀-Frobenius to coefficients (trivial on O_Cp); l_F=(1−Δ/ϖ)log_F is integral on such series; l_m=(1−Δ/q₀)log on multiplicative series.

The first factor α'/α is integral with constant c. l_F(β) is integral with lowest degree q₀−1 and coefficient b. Moreover l_m(α)=cX+c^p X^p/p exactly: the log of E_p is Σ_i c^(p^i)X^(p^i)/p^i, and the Δ/q₀ term cancels precisely i≥2 since c^(q₀)=c. The formal derivative of log_F β(X) is integral (pull back the integral invariant differential); after applying Δ, taking a derivative multiplies every degree by q₀, and dividing by ϖ leaves at least one factor p. Thus [(Δ/ϖ)log_F β]' has coefficients divisible by p and lowest degree q₀(q₀−1)−1. The second term of Φ is consequently integral and has no coefficient of degree q₀−1. Altogether Φ is integral with degree-(q₀−1) coefficient cb.

In the p-adically completed Laurent expansion
   1/s=X^(−q₀) Σ_(j≥0) (−ϖ)^j X^(−j(q₀−1)),
only j=0 survives mod p because Φ is integral. Hence the residue is cb mod p (the remaining terms converge p-adically), and the trace is identity because L₁/C_p is totally ramified. This pairing is for [ϖ]-preimages; [p]-preimages are their negatives, so in the actual [p]-translation label based on Q₀ the sign is negative. We obtain the exact first digit
      Art_P(1+cθ) = −h₀ c in F_{q₀}.                     (3)
The same holds with H replaced by P because the order-two shift is rational and invertibly p-divisible. The earlier conductor-2 theorem permits reduction mod U² throughout.

For Q₀ division the local relative torsion extension L₂/L₁ has conductor q₀ (base torsion upper breaks transformed to relative break q₀−1, directly from the established torsion Herbrand calculation). For x∈O_Cp, Norm_(L₁/C_p)(1+p x)=(1+p x)^(q₀−1)≡1−p x mod p². Arithmetic local reciprocity on LT torsion acts by the inverse of this unit, i.e. [1+p x] modulo p². On a [p]-preimage of Q₀ this is translation [x]Q₀. Hence
       Art_Q(1+p x) = x mod p,                           (4)
and the subgroup U^(q₀) is killed. The two formulas have the same arithmetic Artin convention; reversing it reverses both signs simultaneously.

## 5. Actual local cancellation at the mixed lifted point

The points O and S are fixed by an extension of τ to the torsion support field: E[2] over C has degree3 (3 valuation makes the cubic irreducible), so is disjoint from the quadratic CK. Thus the divisor of the anti g has zero multiplicity at O and S. All divisor points are prime-to-p torsion and good reduction at p injects such torsion, enlarging m by 2 if necessary. Therefore after vertical scalar normalization g is an analytic unit in the formal neighborhoods of O and S, with integral derivative of its logarithm. Write L_O,L_S for its invariant logarithmic derivatives at these points. The established central-slope theorem gives L_O=0 exactly, even for an arbitrary anti g: take the χ-weighted product of all its conjugates in an auxiliary F=C(E[m]) containing CK, which is g^|G| up to normalization, and use the weight-one trace zero in characteristic zero. No analogous assertion about L_S is needed; it can involve the specific algebraic S.

Modulo U², the left input in (2) is (g(Q₀−S)/g(Q₀))², because H has absolute depth one >2/(q₀−1). Since S=−S, its first digit is 2(L_S−L_O) θ, with the constant factor (g(S)/g(O))² in C_p^×; the latter has zero Art_P by tame invariance (target translation has nontrivial scalar tame character, while a base-field input is fixed). Formula (3) gives left side of (2) equal to −2 h₀ L_S mod p.

For the right input use formal addition by ±H and the invariant derivative at Q₀−S. Because g is regular nonzero there and near S, the quotient is
   g(Q₀−S−H)/g(Q₀−S+H)
         ≡ 1−2ℓ(H)L_S ≡ 1−2p h₀ L_S mod U^(q₀).
Indeed the derivative at Q₀−S differs from L_S by O(θ), whose product with ℓ(H) has uniformizer valuation ≥q₀, while second-order terms in H have valuation ≥2(q₀−1)>q₀. Formula (4) gives the right side also −2 h₀ L_S mod p. Thus (2) cancels identically, even when L_S is a nonzero p-unit.

This compensated *mixed* element genuinely neutralizes new exterior valuation contributions in the difference Kummer target, but its local identity is exactly the first Lubin–Tate reciprocity law, so it does not yield a new owner exclusion merely by finding a nonzero derivative at the actual lifted two-torsion. Higher-level or non-torsion-divisor mixed constructions require new input. No generic fixed-shift squarefree infinitude is proved.