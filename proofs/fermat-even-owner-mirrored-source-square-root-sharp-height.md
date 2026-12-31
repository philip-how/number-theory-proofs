# Actual even-depth owner: mirrored nonowner sources cannot coincide, and their square-root ratio has sharp reconstruction height

31 December 2026. This is a pointwise exact restriction for a canonical square balanced owner generator, with matching height upper and lower bounds. Unlike the previous joint rational-collapse theorem, its common-rational-residue exclusion has no reconstruction-height hypothesis. It does not exclude any arbitrary actual repeated owner.

## Statement

Fix D=2^t≥8, d=D/2, K=Q(ζ_D), ζ=ζ_D. Fix b≥1. Suppose p≡1 mod D is an actual split rational prime, p^{2b}|a^d+1 for integer a, with unique owner mathfrak p above p at which ζ≡a mod mathfrak p^{2b}. In the intended actual owner application, v_mathfrak p(a−ζ)=2b; the arguments use at least that depth. For each ideal class choose a fixed integral inverse representative J for the class of mathfrak p^b, and choose V an integral generator of mathfrak p^b J, arch balanced by units, so
[
 |\sigma V|\asymp_{D,b}p^{b/d}
]
for all embeddings σ. Then W=V² is an actual balanced owner generator with fixed bounded bank I=J². For p sufficiently large depending on the finitely many J, p∤NJ, hence W has exactly one place above p in its ideal.

For any odd residue g modulo D such that g'=2−g modulo D is distinct from g, neither g nor g' equals 1. (Such pairs exist: g=3,g'=D−1 works for D≥8.) Let σ_g(ζ)=ζ^g. Transport the two actual nonowner source residues to the owner place by these automorphisms, i.e. consider
[
 S_g=(\zeta-\zeta^g)/(\sigma_g V)^2,quad 
 S_{g'}=(\zeta-\zeta^{g'})/(\sigma_{g'}V)^2
 \quad\bmod\mathfrak p^{2b}.
]
These are p-adic units in the identification O_{K,mathfrak p}/mathfrak p^{2b}≅Z/p^{2b}. They are precisely the reductions of the rationally indexed source (a−ζ)/W at the two distinct nonowner primes σ_g^{-1}mathfrak p, σ_g'^{-1}mathfrak p, because σ_g fixes rational a and a≡ζ at mathfrak p to the given depth.

Their ratio is a square already in K:
[
 S_g/S_{g'}=\left(\xi\frac{\sigma_{g'}V}{\sigma_gV}\right)^2,
 \quad \xi=i\zeta^{(g-1)/2}\in K.
]
Here choose any odd representative g with the specified mirror g'; changing g by D changes ξ's sign only.

**Sharp height theorem.** If u,v are algebraic integers with v a unit at mathfrak p and
[
 (u/v)^2\equiv S_g/S_{g'} \pmod{\mathfrak p^{2b}},
]
then their common house H=max_{embeddings}(|σu|,|σv|) satisfies H≥c_{D,b}p^{b/d} for all sufficiently large p. There is always a representation achieving H≪_{D,b}p^{b/d}, by the displayed exact root. Thus this exponent is sharp, with no reconstruction hypotheses at individual places. In particular, the two nonowner source residues are distinct modulo p^{2b}; indeed they are already distinct modulo p^{b+1}.

The latter forbids a common rational reconstruction at the two mirrored places at *any* height, with no height condition. A well-defined rational reconstruction of a p-unit has p-unit denominator after reduction. It also forbids a common algebraic source element fixed by the automorphism σ_g'σ_g^{-1}, provided it is well-defined at the two places, since their transported reconstruction values would then coincide.

## Proof

The unique owner and exact root reduction follow from p∤D and splitting: a modulo p selects a unique root of X^d+1=Φ_D(X). The given actual p^{2b} divisibility and the unit other factors lift that root to precisely the congruence at mathfrak p. The inverse-class ideal J and unit balance are standard fixed-field ideal class and Dirichlet unit lattice facts. Only finitely many J are used for fixed K (and b); p avoids their fixed norm support for all large p. The distinct nonowner places and nonzero numerators ζ−ζ^g, ζ−ζ^g' are p-units at mathfrak p because ζ has exact order D modulo p.

The algebraic identity
[
 \frac{\zeta-\zeta^g}{\zeta-\zeta^{2-g}}=-\zeta^{g-1}
]
is immediate by factoring ζ and multiplying numerator and denominator by ζ^{g-1}. Its square root is ξ as displayed because i∈K. Write A=σ_gV and B=σ_g'V. Both A,B are units at mathfrak p, since σ_g mathfrak p and σ_g' mathfrak p are distinct from mathfrak p. The squared reconstruction implies
[
 (u A-\xi v B)(u A+\xi v B)\equiv0\pmod{\mathfrak p^{2b}}.
]
Both factors are integral. The two factors differ by 2ξvB, a unit at mathfrak p because p odd; therefore exactly one is divisible by mathfrak p^{2b} (the other is a unit). If that factor is nonzero its absolute norm is ≥p^{2b}, whereas arch balance gives at most C_{D,b}H^d p^b. This is impossible if H^d<c p^b with c sufficiently small.

If the factor vanishes exactly, uA=±ξvB. At the prime σ_g mathfrak p the valuation of A is b and that of B is zero: their sole primes above p are distinct, and their conjugate fixed banks J avoid p. Thus v has valuation at least b there, so |N_{K/Q}v|≥p^b. This also contradicts H^d<c p^b (v nonzero by being a unit at mathfrak p). The lower bound follows. The explicit u=ξ B, v=A proves matching upper bound.

Take u=v=1 to forbid equality S_g=S_g' modulo p^{2b}. For the stronger distinction modulo p^{b+1}, the same factorization argument with the modulus lowered to mathfrak p^{b+1} shows one of A±ξ B is divisible to depth b+1. Its norm bound is C p^b<p^{b+1} for large p. Exact vanishing would contradict distinct owner ideals. Hence the source residues are distinct mod p^{b+1} as claimed.

More generally one may choose any distinct g,g' outside identity such that (ζ−ζ^g)/(ζ−ζ^g') is a square in K (or use a common bounded bank multiplier δ with the ratio of its conjugates included and the resulting coefficient square in K). For fixed numerator ratio square root not a unit, clear a fixed integer denominator and omit its fixed rational prime support; norm constants change only by fixed factors. The mirror pair always supplies the stated unit root and needs no further algebraic field extension.

## Consequence for individual square-source reconstructions

Suppose at the two mirror places the actual source is reconstructed by the square of a small algebraic fraction, not necessarily the same fraction at both places. Write these transported square roots as u_g/v_g and u_g'/v_g', with all four algebraic integers of house ≤H and denominators units at mathfrak p. Since both sources are units, the numerators are also units there. Their quotient (u_g v_g')/(v_g u_g') has house at most H² in numerator and denominator and its square reconstructs S_g/S_g'. The theorem yields H²≥c p^{b/d}, i.e. H≥c' p^{b/(2d)}. This is an auxiliary two-place square-source obstruction, whereas the ratio reconstruction lower bound itself is exactly sharp.

No assumption that an arbitrary owner has small rational or algebraic source reconstruction has been inserted. The result in fact explains why generic shared rational reconstruction across all nonowners cannot occur for these canonical square generators, even with arbitrarily large coefficients. It is not a contradiction to actual owner existence; arbitrary distinct source residues are compatible with all previous row identities. No fixed-shift squarefree-infinitude claim.
