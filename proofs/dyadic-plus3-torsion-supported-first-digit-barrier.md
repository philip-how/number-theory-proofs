# Exact first-digit barrier for auxiliary torsion-supported elliptic units at actual +3 rows

30 December 2026. This is a method barrier, not a new square-owner exclusion. The natural attempt to replace the non-S-unit in [outside-row companion](dyadic-plus3-actual-elliptic-outside-row-companion.md) by normalized functions with auxiliary prime-to-p torsion divisors fails already in characteristic zero, because the actual quadratic twist has positive rank. We give the exact trace identity and its consequence.

## 1. The proposed genuine S-units

Use the actual row E:y²=x³+B, B=3·2^(2r), P=(2^(s+r),2^r z√T), 2^n+3=Tz², n=3s+r and K=Q√T, T squarefree. Let n be sufficiently large that P is nontorsion (the established actual primitivity theorem). Put C=Q(ζ₃), O=Z[ζ₃]. The quadratic twist E^(T) has rational nontorsion point corresponding to P. Thus by Coates–Wiles, Invent. Math. 39 (1977), 223–251, Theorem 1, https://doi.org/10.1007/BF01402975, its rational Hasse–Weil L-value at 1 vanishes. The CM Hecke character ψ of E over C, of infinity type 1 in the chosen complex embedding, is twisted by the quadratic ideal character χ associated with CK/C; the real rational twist L-function equals L_C(ψχ,s)=L_C(barψ χ,s). In particular both vanish at s=1. No BSD rank equality is assumed.

Take an auxiliary positive integer m supported on rational primes dividing 6T, with m divisible by the conductors of ψ and χ (as ideals), and by the conductor of the real quadratic K. Such m exists: E is good outside 6, and K has discriminant dividing 4T. Put F=C(E[m]), G=Gal(F/C). By the Weil pairing F contains K. Let H=ker χ in G. For R,S∈E[m] neither O and R≠−S (allowing R=S provided R is not two-torsion), use the chord or tangent line
    l_(R,S)(X,Y)=Y−a X−b,
where a is its finite slope. Its divisor is (R)+(S)+(−R−S)−3(O), with multiplicities for tangent. The local parameter t=−x/y at O gives
    −t³ l_(R,S)=1+a t+O(t²)
in characteristic zero. Vertical line functions instead have normalized leading coefficient1 and no linear term. Any rational function over F with torsion-supported divisor can, up to scalar, be written as a product/quotient of such chord, tangent and vertical functions. Indeed the divisor relation (R)+(S)−(R+S)−(O) is realized by a line divided by the vertical line at R+S; if R+S=O use a vertical line alone. Repeatedly combine the positive and negative divisor sums, whose group sums agree by the principal-divisor criterion, to obtain the stated factorization with all intermediate points still m-torsion.

For an actual exact depth-two owner p>7, gcd(p,m)=1. The field L₀=C(E[p]) intersects F in C: the latter is unramified at both places over p, and in L₀/C inertia at the connected p-place (inert p) or the two connected opposite p-places (split p) generates the entire Cartan group, as proved in the cited anti-S-unit splitting note. Thus Gal(F L₀/L₀)=G and Gal(F L₀/KL₀)=H. Fix a nonzero p-torsion Q with connected formal parameter θ at a chosen p-place. Evaluating the normalized line functions φ_(R,S)(Q)=−θ³ l_(R,S)(Q) gives S-units away from p, where S comprises primes over 6(2^n+3) except p. Indeed at any good prime outside 6mp distinct prime-to-residue-characteristic torsion points reduce injectively, so a p-torsion Q cannot equal an m-torsion zero or pole; the line coefficients have integral reduction since distinct x of its endpoints cannot collide except if R=±S, and for tangent 2y(R) is a unit as R not two-torsion. The formal parameter θ too is a unit at every such prime by the order-2 and order-3 coordinate observation of the outside-row note. At chosen connected p-places each normalized line is a principal unit (auxiliary slopes are integral by good reduction and prime-to-p torsion). At opposite CM p-places in the split case, Q has nonzero étale reduction of exact order p; it cannot meet any m-torsion zero or pole, and θ is a unit by p>7, so the normalized line is a unit there as well.

The exact anti quotient
    u(Q)= product_(g∈G) φ_(gR,gS)(Q)^{χ(g)}
lies in L=K L₀ and is norm-one under the involution fixing L₀ and negating √T. It is a genuine S-unit even at the chosen p-place. Its linear coefficient at θ is
    Σ_(g∈G) χ(g) a(gR,gS).
If this coefficient were a p-unit multiple of √T, the first-digit anti-unit Artin restriction would be contradicted. But it is exactly zero, for every such R,S and every auxiliary m.

## 2. All weighted slope traces vanish in characteristic zero

The complex uniformization can be normalized as E(C)=C/Λ, Λ=ΩO, with x(z)=wp(z,Λ), y(z)=wp'(z,Λ)/2. For nonzero torsion z define E₁*(z,Λ) as H(z,1), where
    H(z,s)= Σ_(ω∈Λ) overline(z+ω)/|z+ω|^(2s)
for Re(s)>3/2, with analytic continuation to s=1. This is the standard weight-one Eisenstein–Kronecker function, equal to the Weierstrass ζ-function less a real-linear quasiperiod correction, and periodic with lattice Λ. For a CM unit ε, H(ε z,s)=ε^(-1)H(z,s), since εΛ=Λ and |ε|=1. The classical ζ addition formula therefore gives
    a(R,S)=E₁*(z_R+z_S)−E₁*(z_R)−E₁*(z_S)
for chord and tangent as above. It suffices to prove for every nonzero m-torsion z that
    Σ_(g∈G) χ(g) E₁*(z_(gR))=0.                 (1)
There is no need to assume separately any Galois transport formula for E₁*: we sum its complex values at the actual Galois-conjugate torsion points.

Here is the direct residue-sum proof. The standard CM torsion reciprocity says arithmetic Artin of an ideal b prime to m acts as the scalar ψ(b) on E[m]. The class-number-one field C admits ψ((b))=ε(b)b for b∈O prime to m, where ε(b)∈O^× depends only on b modulo the conductor of ψ. Also χ((b)) is a character of the residue b modulo its conductor. Because m contains the conductors, the ordinary residue group (O/m)^× maps onto G via b→Artin((b)); the fibers are equal in size. Consequently up to the positive constant size of a fiber, the left side of (1) is
    Σ_(b mod m)^× χ((b)) ε(b)^(-1) E₁*(b z,Λ).
Set ρ(b)=χ((b)) ε(b)^(-1), a residue character. It transforms under O^× by ρ(u b)=uρ(b), because (ub)=(b) and ε(ub)=u^(-1)ε(b).

Write z=Ω a/m' with a coprime to m'∈O and m' dividing m in O (a primitive presentation for the annihilator ideal). The functional E₁*(b z) depends only on b mod m'. If ρ is nontrivial on the kernel of the surjective reduction (O/m)^×→(O/m')^×, summing over that kernel gives zero. Otherwise ρ factors modulo m'; this is exactly the assertion that the finite part of the Hecke character barψ χ factors modulo m', because (barψχ)((b))=ρ(b) bar b. The conductor of barψ χ therefore divides (m'). Reducing the residue sum introduces only a fixed positive fiber size. Changing b→ba modulo m' introduces only the nonzero factor ρ(a)^(-1). It remains to evaluate
    Σ_(b mod m')^× ρ(b) H(Ω b/m',s).
For Re(s)>3/2 absolute convergence allows expansion of each translated lattice sum:
    H(Ω b/m',s)= [overline(Ω/m')/|Ω/m'|^(2s)]
        Σ_(α∈O: α≡b mod m') barα/|α|^(2s).
Summing over b leaves all nonzero α prime to m'. The term ρ(α)barα is exactly (barψχ)((α)), hence is invariant under multiplication by any of the six units. Thus the combined sum is
    6 [overline(Ω/m')/|Ω/m'|^(2s)] L_(m')(barψχ,s),
where L_(m') omits the finitely many Euler factors at ideals dividing (m'). Analytic continuation to s=1 proves the desired identity at that point. Since the primitive L-value vanishes, the imprimitive value also vanishes (it is the primitive L-function times finitely many entire Euler polynomials). This proves (1) even for nonprimitive torsion. The slope trace is a linear combination of these vanishing sums, proving exact zero.

For reference, the standard CM weight-one trace formula and scaling of E₁* also appear in Coates–Li, Non-vanishing theorems for central L-values of some elliptic curves with complex multiplication, https://arxiv.org/abs/1811.07595, §9; our calculation above specializes directly to the class-number-one case and explicitly handles the reduced annihilator.

## 3. Scope

By the torsion-divisor line factorization, the same exact zero result holds for the linear coefficient of every normalized χ-anti product of auxiliary torsion-supported functions. Thus the genuine S-unit construction in §1 cannot violate the actual local first-digit congruences: it vanishes for rank reasons before reducing modulo p. This is sharper than simply noting a possible scalar-−1 cancellation in a torsion Galois group (the latter need not hold at auxiliary levels containing both 3 and the twist's quadratic conductor). It explains why the outside-row companion used the non-S-unit (1+θ√T)/(1−θ√T) with a non-torsion divisor.

This does not prove that all mixed S-units arise this way, nor does it show every higher Coleman coefficient vanishes. Higher coefficients involve other critical values and actual higher conductor layers, so no claim is made about them. In particular no arbitrary actual singleton square owner is excluded.