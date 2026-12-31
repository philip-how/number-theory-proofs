# Exact all-height discriminants of real norm-one radical fields at actual +3 owners

31 December 2026. New radical family based on the previously established primitive real companion S-unit, not a new primitivity claim. This is an exact local/global depth detector, not an exclusion of a singleton square owner.

## 1. Setup and irreducibility

Let n≥3, A=2^n+3=T z² where T positive squarefree, z odd. Then T≡3 mod8, 3∤T, T>1. Write m=n−2, J=Q√(3T), α=(3+z√(3T))/2. As in the published proof dyadic-plus3-primitive-unit-saturated-torus-coset.md, norm α=−3·2^m, trace3, ideal (α)=P_3 P_2^m at the unique ramified prime above3 and one of the two primes above2. Let
   u=−α/barα=α²/(3·2^m)>1 in the chosen real embedding.
Then norm u=1, u+u^{-1}=t=2+3/2^m, (u)=P_2^m barP_2^{-m}, and u is primitive in J^× modulo {±1}, by that earlier proof. One short self-contained version for positive u: if u=v^j with j odd≥3, then norm v=1, v>1, trace S=v+v^{-1}=B/2^r>2 with B odd, r positive, jr=m by split dyadic valuations. The integral trace polynomial gives P_j(S)−2=(S−2)Q_j(S)² where Q_j is monic integral of degree (j−1)/2 and Q_j(S)>1 (sum 1+∑_{i=1}^{(j−1)/2}(v^i+v^{-i})). Hence 3=(B−2^{r+1})[2^{r(j−1)/2}Q_j(S)]², impossible. If u=v² with norm v=1, rational trace squared is t+2=4+3/2^m, impossible by difference of squares after clearing 2^{m/2} denominator (m even required); if norm v=−1, rational trace squared=t−2=3/2^m, impossible. Thus u is not a proper power.

Fix an actual p>3 dividing A to exact depth h≥1. Let a≥1, k=p^a, and let v be the positive real k-th root of u; define L=Q(v). X^k−u is irreducible over J. Indeed the constant term of any proper monic factor is ±v^d times a kth root of unity for 0<d<k; it belongs to the real field J, so the root-of-unity factor must be real and hence ±1. Thus v^d∈J, and Bézout together with v^k∈J gives v^{gcd(d,k)}∈J; this would make u a proper power. Since J=Q(u)⊂Q(v), [L:Q]=2k and its monic rational polynomial is
   f(X)=X^(2k)−t X^k+1.
The field J has positive fundamental discriminant 3T (squarefree, congruent1 mod8), and 2 splits. All local computations below refer to the full étale algebra (all primes over the rational place), not just one completion.

## 2. Exact local root depth at the owner p

Let d=h mod2. At each completion J_P above p, ramification index e_J=1 if d=0, e_J=2 if d=1. If d=0, J is split or unramified quadratic at p; if d=1, J is ramified quadratic. Since u+1=(barα−α)/barα=−z√(3T)/barα with barα a p-unit, normalized valuation of u+1 is h/2 when d=0 and h when d=1. (For h odd, v_P(z)=h−1, v_P(√(3T))=1.) It is positive. The local p-adic log/exponential are isomorphisms on 1+P in both cases, as p≥5 and every element has absolute depth≥1/2>1/(p−1). Hence the maximal number of successive pth roots of −u within 1+P is
   b=floor((h−1)/2).
The same holds for roots of u within −(1+P), since p odd. Write c=min(a,b), P=p^(a−c). At every completion choose v_0∈−(1+P_J) with v_0^(p^c)=u. If c<a, then v_P(v_0+1)=1 exactly after subtracting c e_J from logarithmic valuation.

Factor X^k−u locally using X^P/v_0 as variable and (X^P/v_0)^(p^c)−1, into the cyclotomic blocks j=0,…,c. The base for block j is the local cyclotomic algebra B_j=J_P⊗Q_p Q_p(ζ_{p^j}) (for j=0 just J_P), with each simple component B and chosen ζ satisfying exact order p^j. Over B the remaining factor is X^P−v_0 ζ. When P=1 there is no extension beyond B. When P>1, this factor is Eisenstein after shifting X by −1: its constant (−1)^P−v_0ζ=−1−v_0ζ has normalized valuation1. For j=0 this is the exact v_0 depth above. For j≥1, v_B(ζ−1)=1; moreover v_B(v_0+1)=e_B/e_J≥(p−1)/2≥2, since relative to Q_p each B has ramification index φ(p^j). Thus the constant has valuation1, and all intermediate binomial coefficients are divisible by p, hence nonunits. Consequently the degree-P extension over B is totally ramified with shifted root uniformizer and maximal power basis. Its relative discriminant exponent in B is exactly P(a−c) v_B(p) by derivative P X^(P−1), since X is a unit.

The local cyclotomic algebra statement used above is elementary. For j≥1 the field E_j=Q_p(ζ_{p^j}) has degree e_j=φ(p^j), totally ramified. Tensoring with split/unramified quadratic J at p gives two E_j copies or an unramified quadratic over E_j. If J is ramified quadratic, E_j contains one ramified quadratic Q_p subfield; the other ramified quadratic differs from it by unramified quadratic squareclass (odd p). Therefore the tensor is either two copies or unramified quadratic over E_j in this case too. All B consequently have e_B=e_j. The absolute discriminant exponent summed over all B in block j (including both primes of J if split) is exactly 2d_j, where
   d_j=j φ(p^j)−p^(j−1).
This follows from cyclotomic derivative Φ'_{p^j}(ζ)=p^j ζ^{-1}/(ζ^(p^{j−1})−1), root-of-unity uniformizer, and unramified base extension. Block j=0 instead has summed discriminant exponent d=h mod2. Summing degrees of all B for all j gives 2p^c.

By transitivity of discriminants, the exact absolute discriminant exponent of L at this actual p is therefore
   E_p = P [d+2∑_{j=1}^c d_j] + 2p^a(a−c)
       = 2a p^a − 4(p^a−P)/(p−1) + P d,        (1)
where ∑d_j=c p^c−2(p^c−1)/(p−1). The same formula with c=0 includes h=1,2. In particular a=1 gives E_p=3p at h=1, 2p at h=2, 2p−3 at odd h≥3, and 2p−4 at even h≥4. These are actual normalized local discriminant exponents, independent of split/inert choices of J at p. No ordinary-to-2 hypothesis is required.

## 3. Dyadic and all other local exponents

Put g=gcd(k,m), P_2deg=k/g. At each of the two split dyadic embeddings of J, u=2^{±m}w with w∈Z_2^×. Raising to odd power g is bijective on Z_2^× by Hensel (derivative odd), so take a gth root w_0 and form ρ=2^{±m/g} w_0. Factor X^k−u into cyclotomic blocks of orders dividing g for X^(k/g)/ρ. Their base fields Q_2(ζ_{p^j}), j=0,…,v_p(g), are unramified (all odd-order roots of unity are tame residue roots at2); if cyclotomic polynomials split, sum their residue degrees φ(p^j). Over each component the residual binomial X^(k/g)−ρζ has valuation slope ±(m/g)/(k/g) in lowest terms. Its Newton polygon implies every root has valuation denominator k/g, so each factor degree is at least k/g, proving irreducibility and total ramification degree k/g. This ramification is tame because k odd, so relative discriminant exponent k/g−1. Summing over total unramified base degree g at each orientation gives
   E_2=2(k−g).                                  (2)
This also covers g=k, where all extensions at2 unramified.

At any odd rational q≠p, u is a q-unit in J at every place (its fractional ideal supported2). X^k−u has derivative kX^(k−1) a unit at every root, hence defines an unramified étale algebra over each local integer ring. Therefore E_q=k v_q(disc J)=k v_q(3T) (in particular E_3=k). This exact depth erasure applies to all other actual even-depth owners.

Combining, with k=p^a, d=h mod2, P as above,
   |disc L|=(3T)^k · 2^{2(k−g)} · p^{E_p−kd}.     (3)
The sign is (−1)^(k−1)=+1 because each real quadratic embedding has one real kth root and (k−1)/2 complex pairs, giving k−1 complex pairs total (k odd).

## 4. Exact index of a natural integral generator

Let r=ceil(m/k). Set θ=2^r v. It is integral: at2 its valuations r±m/k are nonnegative, elsewhere v a unit. Its irreducible monic integral polynomial is
   X^(2k)−(2+3/2^m)·2^(rk) X^k+2^(2rk).
The abs discriminant of f(X) is k^(2k)(t²−4)^k, using the two factors X^k−u and X^k−u^{-1} (factor discriminants k^k u^{k−1}, k^k u^{−(k−1)} in abs, resultant squared (u−u^{-1})^{2k}). Since t²−4=3A/2^{2m}, scaling roots by 2^r gives abs disc of θ polynomial
   k^(2k)(3A)^k · 2^[2rk(2k−1)−2mk].
Thus the full field index follows from (3). Its exponents are:
   at 2: r k(2k−1) − mk − k + g;
   at p: [kh + 4(k−P)/(p−1) − P d]/2;
   at odd q≠p: k floor(v_q(A)/2).
For a=1 at p this is 0 (h=1), p (h=2), (ph+3)/2 (odd h≥3), ph/2+2 (even h≥4). In particular an actual exact singleton p² owner gives the new field of degree2p with p-discriminant exponent 2p, p-index exponent p, and no other odd indices beyond the fixed 3 polynomial exponent cancellation. This differs from earlier elliptic division/cubic parity erasure: the owner itself is the radical index and wild local ramification is detected.

No claim that the natural generator is minimum-index or that p is an essential index divisor of the field. No new repeated owner or exclusion of original p² is implied. The classical inputs are elementary Hensel/log isomorphism, cyclotomic different, Eisenstein local basis, tame different and transitive discriminants; the primitive companion S-unit was already published. Numerical implementation may use the displayed formulas without factoring huge radical polynomials.

## Exact computational cross-check

[PARI/GP checker](../checks/dyadic-plus3-real-sunit-radical-owner-discriminant.gp) compared the full number-field discriminant from `nfdisc` with (3) for five cases (n,p,a)=(5,5,1),(5,7,1),(17,5,1),(57,5,1),(57,5,2), including exact owner depths 1, 2 and 3 and a degree-50 field. All five matched in PARI/GP 2.17.
