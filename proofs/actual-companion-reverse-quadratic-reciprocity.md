# Reverse quadratic reciprocity for actual companion primes at fixed odd dyadic shifts

December 30, 2026. This gives a direct aggregate identity for the *reversed* quadratic symbols, evaluating the conjugate of the selected owner's generator at the actual companion primes. It extends the special-field reciprocity restrictions in [odd +1 reciprocity](fermat-own-row-odd-norm-reciprocity.md) and [even +3 bidirectional reciprocity](dyadic-plus3-even-row-bidirectional-sextic-reciprocity.md) to arbitrary positive odd shifts and both parities. The proof uses two quadratic Hilbert product formulas, not a hypothesis of statistical independence between the actual factors. A companion of odd valuation is not necessarily another repeated factor.

## 1. Exact reverse aggregate

Fix positive odd c=s²c₀, with c₀ squarefree, and write n=2m+ε, a=2^ε, d=ac₀, t=s√−d, X=a2^m, E=Q(√−d), η=X+t. Put M=2^n+c. Take n≥6, so m≥3 in either parity. Every odd prime q|M is prime to 2c, splits in E and has unique orientation 𝔮 dividing η, as Nη=aM and η−barη=2t. Fix a positive integer H annihilating the class group of E, not necessarily even. For the actual owner p choose γ_p generating 𝔭^H, so Nγ_p=p^H. Let e_q=v_q(M), h=e_p, and write (·/𝔮) for the quadratic character in the corresponding residue field F_q. For each odd ℓ|c₀, let 𝔩 denote its unique ramified prime in E; γ_p is a unit there. All expressions below are for p∤2c, which is automatic for an actual odd owner.

Define the exact reversed companion product
    R_p = ∏_(q≠p, q|M) (barγ_p/𝔮)^(e_q),
and the diagonal symbol D_p=(barγ_p/𝔭). Then
    R_p D_p^h =
       (2/p)^H
       · ∏_(ℓ|s, ℓ∤c₀) (p/ℓ)^(H v_ℓ(s))
       · ∏_(ℓ|c₀) (γ_p/𝔩).                           (1)
The rational-prime factors ℓ in the products are odd; no contribution at ℓ=2 is missing. This holds at every true depth, independently of ordinariness of p, and for the chosen owner generator. In particular the diagonal drops out at every even depth.

For a proof, write (x,y)_ν for the quadratic Hilbert symbol over E and apply its global product formula. At any odd-residue-characteristic place, when one argument is a unit and the other has valuation e, the symbol is the e-th power of the residue quadratic character of the unit; two units pair trivially. These are the usual tame formula and product reciprocity (e.g. Milne, *Class Field Theory*, local Hilbert symbol and global product formula, https://www.jmilne.org/math/CourseNotes/CFT.pdf). The fields here are imaginary, hence infinite places give no factor.

First apply this to (γ_p,barη). At the selected 𝔭, γ_p has valuation H and barη is a unit, giving (barη/𝔭)^H. At its conjugate prime bar𝔭 the contributions are reversed: γ_p is a unit and barη has valuation h, giving (γ_p/bar𝔭)^h=(barγ_p/𝔭)^h. At the conjugate primes bar𝔮 for q≠p dividing M, the symbol gives exactly (barγ_p/𝔮)^(e_q). At all remaining odd primes both are units. Thus
    R_p D_p^h = (barη/𝔭)^H ∏_(ν|2)(γ_p,barη)_ν.        (2)
Since barη=η−2t, the first factor is (−2t/𝔭)^H.

At every dyadic place the ratio barη/(−t)=1−X/t is a square. With rational normalization v₂(2)=1 we have v₂(X/t)=m+ε/2≥3 because s,c₀ odd. This exceeds twice the valuation of 2, so the Hensel criterion applied to Y²−(1−X/t) at Y=1 proves the asserted square in each dyadic completion, ramified or not. Hence the dyadic factors of (2) equal (γ_p,−t)_ν. Apply the product formula a second time, to (γ_p,−t). At 𝔭 the factor is (−t/𝔭)^H; outside p,2 and the primes dividing c the factors are trivial. Consequently the product of the two Hilbert identities leaves (2/p)^H at the owner, since (−2t)(−t)=2t².

It remains to compute the factors above c. At an odd ℓ|s with ℓ∤c₀ the field is unramified and every place above ℓ has v_ν(t)=v_ℓ(s). The product of residue quadratic characters of γ_p at these places is (Nγ_p/ℓ)=(p/ℓ)^H: for a split prime this is multiplication of the two Legendre symbols, and for an inert prime the quadratic character in F_(ℓ²) is the Legendre character of the finite-field norm. At an odd ℓ|c₀ the unique ramified place has v_𝔩(t)=2v_ℓ(s)+1, odd, so its contribution is (γ_p/𝔩). This gives (1) in all cases.

The possible global-unit choice of γ_p is intentional. Multiplying it by a global unit may change individual reversed characters in (1); both sides change by the corresponding exact amount. No primary-generator convention or assumption on the parity of the class exponent is needed for (1).

## 2. Consequence for actual square shifts and for singleton owners

If c=s² is an odd rational square, the two parity fields are Gaussian or Q(√−2), both of class number one, so take H=1. The ramified odd-prime product disappears, and for every actual even-depth owner we have the particularly simple exact identity
    ∏_(q≠p) (barπ_p/𝔮)^(e_q) = (2/p)(p/s),              (3)
where π_p is its natural oriented prime generator and (p/s) is the ordinary Jacobi symbol (1 for s=1). No ambiguity from the allowed root of unity multiplying π_p changes this total.

Whenever (2/p)(p/s)=−1, (3) forces an actual q≠p at odd valuation with (barπ_p/𝔮)=−1. If the row has p as its sole repeated prime and h=2, this is an actual exact-once companion of the square owner; the symbol is in the reverse direction, from the owner to the companion. No lower or upper bound on that companion height is implicit.

The negative sign in (3) occurs at exactly half of the rational split primes of either parity field, in relative natural density (excluding primes dividing 2s). In the even parity field split primes have p≡1 mod4, hence equal unit classes 1 and 5 modulo 8 with opposite (2/p); in the odd parity field the split classes modulo 8 are 1 and 3, again opposite (2/p). The residue classes modulo s are independent by CRT. Dirichlet's prime number theorem in fixed progressions gives the half-density. This statement concerns all split p, not necessarily those which are actual owners; we do not infer an actual-contact density without additional work.

More generally in (1), for any even-depth actual owner whose explicit right side is −1, some actual companion has odd valuation and nontrivial reversed symbol for the chosen generator. The product over ramified c₀ primes gives a finite local sign menu. When an odd ramified ℓ≡1 mod4, its sign is in fact determined by the rational norm: γ_p reduces to r with r²≡p^H modulo ℓ, so (γ_p/𝔩)=r^((ℓ−1)/2)≡(p^H)^((ℓ−1)/4) modℓ. For ℓ≡3 mod4 the individual sign can depend on the global unit choice, which is why the general formula keeps it.

Equation (1) is a direct structural restriction on actual companions, including isolated square owners. It does not force any companion to be repeated, nor rule out generic even-depth owners or resolve fixed-shift squarefree infinitude.
