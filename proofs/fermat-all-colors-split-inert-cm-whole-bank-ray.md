# Whole-rank-bank CM ray-class obstruction for every dyadic color and both CM splitting types

31 December 2026. AI-assisted scope extension of the audited Fermat congruent-curve half-division and whole-rank-bank splitting theorems. The explicit point works for all n, not only multiples of four. At inert p the supersingular height-two formal group gives an exact analogue with the whole p-division instead of one CM half-division. This applies in particular to the known even-depth split owner 1093 at n=182 (previous n≡2 was outside the n divisible by four statement). No unrestricted native owner exclusion is claimed.

Let n≥4, write n=4k+j, 0≤j<4, U=2^k, A=2^j, and
\[
             2^n+1=A U^4+1=Tz^2
\]
with T positive odd squarefree and z odd. Fix any actual even-depth owner p≥5 with \(p\nmid T,\ p^b\Vert z,\ b\ge1\). For full native rank ord_p(2)=2n the high-rank bounds below hold uniformly once n is sufficiently large. Define
\[
 E: y^2=x^3-4AT^2x,\qquad
 Q=(-4AU^2/z^2,\ 4AU(1-AU^4)/z^3),\qquad K=\mathbb Q(i).
\]
Let \(\mathcal S\) always include all primes of the relevant torsion field above rational primes \(q\ne p\) dividing \(2(2^{2n}-1)\).

**Split-prime theorem.** If p≡1 mod4, write p=πbarπ in Z[i], choosing [π] connected at (\pi), and put L=K(E[π]), M=L(π^{-1}Q). Then all results of the prior half-division theorem hold with this E,Q, for either b=1 or the absolute high-rank condition p²>Cn for b≥2. More precisely L/K has degree p−1, unique totally ramified P over (\pi), and M/L cyclic degree p. It splits at every prime of \(\mathcal S\), and also at every prime over the opposite (\barπ), which may be adjoined to \(\mathcal S\). At b=1 its conductor is exactly P² and every \(\mathcal S\)-unit satisfies
\[
                      u^{p-1}\equiv1\bmod P^2.
\]
At b≥2 it is everywhere unramified and its S-class group quotient modulo p possesses the nonzero faithful CM-character eigenspace χ as before.

**Inert-prime theorem.** If p≡3 mod4, put L=K(E[p]), M=L(p^{-1}Q). Then for b=1, or p²>Cn at b≥2, L/K is cyclic of degree p²−1, the inert prime (p) of K is totally ramified with unique P in L, and M/L has additive Galois group \(\mathbb F_{p^2}\). It splits at every prime of \(\mathcal S\). At b=1 its conductor is exactly P², with full inertia there, so every \(\mathcal S\)-unit satisfies
\[
                      u^{p^2-1}\equiv1\bmod P^2.
\]
At b≥2 it is everywhere unramified and \(\operatorname{Cl}_{\mathcal S}(L)/p\) has a quotient of dimension two over Fp, the irreducible \(\mathbb F_{p^2}\) scalar-action representation of Gal(L/K). Here the S-class group is the ordinary class group modulo classes of all primes in S.

In both cases these are necessary conditions on the actual square cofactor and entire rank bank outside p; one violating S-unit would exclude the corresponding exact depth-two owner. The universal violation is not proved.

## 1. Explicit point at all four dyadic colors

On \(E^+:y^2=x^3+AT^2x\) the point
\[
              X=ATU^2,\qquad Y=AT^2Uz
\]
satisfies the equation by A U^4+1=Tz². The standard degree-two isogeny quotient by (0,0) sends (X,Y), up to a harmless sign of Y, to
\[
  (X+AT^2/X,\ Y(AT^2-X^2)/X^2)
     =(T^2z^2/U^2,\ T^2z(1-AU^4)/U^3)=:P'
\]
on E as defined. Addition of (0,0) gives Q above by the usual x-to-B/x and y-coordinate formula on a short equation \(y^2=x^3+Bx\). The point P' is non-torsion by Nagell–Lutz, since its x-coordinate has negative 2-adic valuation (\(k\ge1,\ T,z\) odd), and therefore so is Q.

At every actual p under consideration the curve has good reduction (p∤2AT), and its formal parameter is
\[
              t(Q)=-x(Q)/y(Q)=\frac{Uz}{1-AU^4},
                \qquad v_p(t(Q))=b
\]
because p|AU^4+1 and p is odd. The same depth holds at both places of K when p splits, and at the inert completion (unramified quadratic over Qp) when p is inert.

The rational twist-to-fixed-curve argument is uniform in A: E is the T-quadratic twist of the fixed curve \(E_A:y^2=x^3-4Ax\). Over Q(sqrt T), rational points map to points of degree ≤2 on E_A, and non-torsion canonical heights there have positive absolute lower bound by Northcott and the fixed-curve comparison of naive and canonical heights. Taking the minimum for the four A values gives a uniform positive bound. The scaled x-coordinate of Q is \(-4AU^2/(AU^4+1)\), of logarithmic height O(n), so \(\hat h(Q)\ll n\) uniformly. Thus the previous argument gives Q not divisible by p over Q whenever p²>Cn for one absolute C, and not divisible by p over K either (trace down the prime-to-p quadratic extension would otherwise give a rational preimage after Bézout).

At b=1 the required local indivisibility follows instead from the depth-one formal logarithm and the connected isogeny, as shown below. This avoids a high-rank premise at exact depth two.

## 2. Split half-division argument remains unchanged

Over K all CM endomorphisms in Z[i] are defined. For split p the ordinary connected and étale Tate lines, their inertia actions and the exact half-division local analysis are the same for every curve \(y²=x³-4AT²x\) of good j=1728 at p. In particular L/K has degree p−1 and inertia at (\pi) is full, as proved in the prior note. At b=1 the depth-one formal log excludes a local π-preimage over Qp (reduction of connected [π] has only the identity geometric kernel); the formal p-degree Eisenstein calculation at that place gives conductor2 over L. At b≥2 the formal log gives a local preimage already over Qp. Global π-indivisibility follows from global p-indivisibility by conjugation and the Bézout identity between π and barπ, exactly as in the prior proof; prime-to-p trace preserves it over L.

The proof that E acquires good reduction over L at every place away from p uses only finite CM potentially-good inertia (faithful after reducing the π-adic character mod π) and the unramified cyclotomic determinant. It is therefore unchanged. At the opposite prime (\barπ) we can strengthen the prior statement of unramifiedness: Q is formal there too, and [π] has unit derivative, giving a local formal preimage already over K_(barπ) by the integral power-series inverse. Thus every place of L above (\barπ) splits M/L. The class-field consequences follow from §4 below.

## 3. Inert supersingular division and exact conductor2

For p≡3 mod4 the j=1728 good reduction is supersingular: directly its Frobenius trace over Fp is zero since the polynomial \(x^3-4AT^2x\) is odd and the quadratic character of −1 is −1; trace zero at p≥5 is the supersingular criterion. In particular all p-torsion is formal and the formal group has height two. The completion K_p is unramified quadratic, and E[p] is one-dimensional over \(\mathcal O_K/p=\mathbb F_{p^2}\) by CM. Thus L/K has Galois group a subgroup of \(\mathbb F_{p^2}^\times\).

In the formal group, \([p](t)/t\) modulo p has its first nonzero term at degree p²−1, with unit coefficient. Its Weierstrass preparation over \(\mathcal O_{K_p}\) is Eisenstein of degree p²−1: the constant coefficient is p times a unit, all lower coefficients are p-divisible, and the prepared polynomial is distinguished. Hence every nonzero p-torsion parameter S has valuation \(1/(p²-1)\) and generates a totally ramified degree p²−1 local field. This forces global [L:K]=p²−1 and P unique, with residue field Fp².

At b=1 a local preimage under [p] must be formal (the geometric kernel of multiplication by p on the supersingular special fiber is only the identity), and the formal logarithm on the p-adic maximal-ideal subgroup has image \(p\mathcal O_{K_p}\) and sends [p] to multiplication by p. Thus no preimage over K_p exists. At b≥2 a preimage already exists formally over K_p by the same logarithm. In the high-rank case global indivisibility over K was proved in §1; at b=1 it follows locally. Prime-to-p trace preserves this nondivisibility over L. The translation Galois group of M/L is therefore a nonzero Fp-subspace of E[p] invariant under Gal(L/K)=Fp²×. The full scalar action is irreducible over Fp, so the image is all E[p], and [M:L]=p².

At b=1 prepare the formal polynomial \([p](t)-t(Q)\): it is Eisenstein of degree p² by height two and constant of valuation one. Each preimage parameter R thus has valuation \(1/p²\) and gives a totally ramified degree p² local field over K_p. Its compositum with the prime-to-p totally ramified degree p²−1 torsion field has full product degree and is totally ramified, by the divisibility of ramification degrees. This is the local M_P since all other preimages differ by rational torsion over L_P.

For nonzero p-torsion S, \(w=t(S)/t(R)\) is a uniformizer in M_P, with valuation \(1/[p²(p²-1)]\). For any nonidentity translation \(\sigma(R)=R+S'\), the parameter difference \(t(R+S')-t(R)\) has valuation \(1/(p²-1)\) by the formal difference law. Thus
\[
 v_p(\sigma(w)-w)=\frac{2}{p²-1}-\frac2{p²}
                 =\frac{2}{p²(p²-1)}.
\]
Every nonidentity element has this normalized valuation two, so the elementary abelian extension M_P/L_P has a single lower and upper break one, full inertia and conductor exponent two. At b≥2 the rational formal preimage and rational torsion give complete splitting at P.

At all finite places away from p, good reduction of E over L follows exactly as in the split case: potentially good CM inertia is finite inside \(\mathcal O_{K,p}^\times\), with mod-p reduction injective on its finite subgroup because \(1+p\mathcal O_{K,p}\) is torsion free. The inertia action is trivial after adjoining E[p], so the good reduction criterion applies. Here \(\mathcal O_{K,p}\) is unramified quadratic and the whole Tate module itself is rank one over it, so no second-line argument is needed. The [p]-division extension then is unramified away from p by finite étaleness of the prime-to-residue-characteristic isogeny. There are no real places.

## 4. Whole actual rank-bank splitting and ray/class consequences for both cases

Let \(\lambda=\pi\) for split p, \(p\) for inert p. At odd q|T the untwist to the fixed E_A over a local extension of degree ≤2 is available after unramified base change over L, since both E and E_A are good there after adjoining the torsion. The x-coordinate of the untwisted Q is \(-4AU^2/(AU^4+1)\), of negative valuation at q. The unique formal \(\lambda\)-preimage exists because \(\lambda\) has unit derivative at q≠p. It descends under quadratic twist Galois action as that action preserves the formal subgroup and this unique preimage. All other preimages differ by torsion already in L; therefore these places split.

If q≠p is odd dividing AU^4+1 but not T, then q|z, E has good reduction and Q is formal by its negative x-valuation, giving the same splitting directly. At odd q|AU^4−1, E has good reduction and the displayed coordinates satisfy
\[
              y(Q)\equiv0,\qquad x(Q)^2\equiv4AT^2\pmod q.
\]
Here A is a square modulo q because \(A U^4\equiv1\), so sqrt A exists in each of the relevant odd local fields by Hensel. Thus Q reduces to one of the local-rational 2-torsion points \((\pm2\sqrt A T,0)\). Subtract this point to obtain a formal point, use the inverse \(\lambda\) in the formal group, and add a \(\lambda\)-preimage of that local 2-torsion point, which exists because \(\lambda\) is coprime to 2. Every such place splits. At 2 the translated P'=Q+(0,0) has negative coordinate valuations −2k,−3k and formal parameter of valuation k on the integral (possibly bad) Weierstrass equation. The CM generator [i] preserves this formal group, integers act integrally, and \(\lambda\) has unit derivative at 2; hence P' and (0,0) have preimages already over K_2. This proves splitting at 2 and therefore every stated S-place, since \(U^8 A^2-1=(AU^4-1)(AU^4+1)\).

At b=1 each extension has conductor exactly P² with full relative p-primary inertia there. The ray sequence and Artin symbols of S-supported ideals then give the result exactly as before: an S-unit maps trivially to the actual M/L, and its local \(U_1/U_2\) component must vanish because this local group has size equal to the full relative Galois group (p for split or p² for inert), and maps onto its full inertia. Since the residue field has size q0=p or p² respectively, raising to q0−1 removes the prime-to-p component, giving \(u^{q0-1}\equiv1\bmod P²\).

At b≥2 the unramified extension supplies its full translation quotient of the S-class group by complete splitting at S. Its equivariant action is the relevant faithful scalar character (split) or full Fp² scalar representation (inert), directly from the torsor translation action and CM torsion field. Both are irreducible over Fp under the stated full scalar groups. This proves both class-group conclusions.

No step constructs a universal non-primary S-unit; the hypotheses describe actual owners throughout. The theorem cannot be read as excluding either a split or an inert arbitrary square owner, or as solving fixed-shift squarefree infinitude.
