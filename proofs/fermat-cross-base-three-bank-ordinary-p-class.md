# An ordinary unramified class at a high-index native plus owner from a new cross-base quadratic field
*AI-assisted research note, independently checked by another AI pass. Partial necessary square-owner restrictions, not Erdős #1102 closure.*


1 January 2027, 06:30 pass. This is a direct actual central-row p² contact, not an opposite-killer assumption, and uses a different quadratic field from the previous own-row Pell fields. Its key feature is an explicit ordinary global unit that is locally pth power at every actual central square contact. A classical two-log estimate bounds its possible global saturation exponent by O(n log n), so every sufficiently high-index native owner gives an actual nontrivial ordinary unramified degree-p extension in the scalar quadratic-twisted cyclotomic character, with all three actual neighbor banks split. No upper bound excluding that class is established; no squarefree-infinitude claim follows.

## Theorem

Let x=2^n, n sufficiently large, and
\[
B=3(x+3)(3x+1)=9x^2+30x+9=Tz^2,
\quad T>1\text{ squarefree},\quad K=\mathbb Q(\sqrt T),\quad s=z\sqrt T.
\]
Let ε_0>1 be the fundamental real quadratic unit (of either norm). There is an absolute effective constant C>0 such that for every odd prime p≥5 satisfying the actual contact p²|x+1 and p>C n log(n+2), the following hold.

1. ε_0 is a pth power in every completion of K above p.
2. The cyclic degree-p Kummer extension \(K(\zeta_p,\epsilon_0^{1/p})/K(\zeta_p)\) is unramified at every finite and infinite place and split at the p-places. It is nontrivial, and its translation line has scalar Galois character ωχ_T (mod-p cyclotomic times quadratic).
3. Every rational prime dividing any of the actual integers x+1, x+3, 3x+1, and also 2, splits completely at every corresponding place in this *relative* extension over K(ζ_p).

In particular this gives a genuine ordinary class at every high-index native Wieferich p of 2^n+1 with p/(n log n) sufficiently large, without an opposite-congruent source assumption. The theorem also applies to an inherited actual square if it happens to satisfy the size threshold. A conditional stronger threshold p>2n is available when log T≥(1+δ)n log2 for fixed δ>0, including the asymptotic squarefree-core range furnished by the previously named relative ABC theorem, but ABC is not needed for the main high-index bound.

## 1. Exact global unit and dyadic cancellation

B lies strictly between (3x+4)^2 and (3x+5)^2 for x sufficiently large, because its difference from the former is 6x−7 and from the latter is −16. Thus T>1. For n≥3, B≡1 mod8, hence z odd, T≡1 mod8, and 2 splits in K. Also v_3(B)=1, as neither x+3 nor 3x+1 is divisible by 3, so 3 ramifies in K and v_3(z)=0.

Put
\[
A=3x+5,\quad C_0=x+1,\quad
U=(A+s)/4,\quad V=3C_0+s,\quad R=V/\bar V.
\]
The exact norm identities are
\[
A^2-B=16,\qquad (3C_0)^2-B=-12x,\qquad
N(U)=N(R)=1.
\]
Outside the primes above 2, U is an integral unit. V is integral and its norm has support only 2,3. The unique prime above 3 has equal valuations on V and its conjugate, so R is a unit there (and at every prime outside 2).

At the dyadic primes s maps to the two 2-adic square roots of B, which are odd. A+s and A−s are both even, their sum 2A has valuation1 and product has valuation4. Thus their valuations are 1 and 3. At the prime where v_2(A+s)=3, U has valuation +1. At that same prime V=A+s−2 has valuation1, and its conjugate has valuation n+1 because N(V)=−12x. Therefore R has valuation −n at that prime, and +n at the other. It follows that
\[
E=-U^n R
\]
has zero valuation everywhere; it is an actual integral global unit of norm1. Its chosen real embedding satisfies U>0,V>0,\bar V<0, and E>1 for large n. Since U=(3/2+o(1))x and |R|=V²/(12x)=(3+o(1))x,
\[
\log E=n^2\log 2+O(n).
\]
Consequently E=ε_0^j for an integer j≥1, and j=O(n²) (real quadratic fundamental units have an absolute positive lower logarithmic bound).

## 2. A direct dyadic regulator bound from the exact unit

Consider the above dyadic prime with v_2(A+s)=3. Since n≥3, A≡5 mod8; thus s≡3 mod8. In particular v_2(s+3)=1. Since
\[
(s-3)(s+3)=B-9=30x+9x^2,
\]
one has v_2(s−3)=n. Hence \(U/2=(A+s)/8\equiv1\pmod{2^{n-3}}\), and \(V\equiv6\pmod{2^n}\). From the exact formula
\[
E=-U^n V/\bar V=(U/2)^n V^2/12
\]
we get \(E\equiv3\pmod{2^{n-3}}\) at this prime. Indeed V²/12=(V/2)²/3≡3 mod2^{n−1}. E−3 is nonzero because N(E)=1 but N(3)=9.

Apply Kunrui Yu, "p-adic logarithmic forms and a problem of Erdős", Acta Math. 211 (2013), Theorem 2, (1.27) p.323, constants (1.10),(1.25),(1.26), conditions (1.5),(1.16). Primary archived PDF:
https://archive.ymsc.tsinghua.edu.cn/pacm_download/117/6782-11511_2013_Article_106.pdf
Use auxiliary field K(ζ_3), degree4 since K real, and the place above the chosen split dyadic prime. Its completion is the unramified quadratic extension of Q_2, so local e=1,f=2; ζ_3 is included as required by condition (1.5) at 2. The two bases ε_0 and 1/3 are units at that place and multiplicatively independent (take norm to Q, since ε_0 norm ±1 and 3 nonunit globally). Their exponents are j and 1, and the form ε_0^j/3−1 is nonzero.

For these fixed degree, residue, ramification and rank parameters the theorem gives an absolute uniform constant C_1 with
\[
v_2(E/3-1)\le C_1\max(1,\log\epsilon_0)\log\max(3,j).
\]
Indeed Ω for the independent bases is the product of their h_0 heights, bounded by a constant times max(1,log ε_0), and the fixed-degree/rank local index in the explicit constant is ≥1. There is no dependence on T beyond the unit height. Combining with the congruence, j=O(n²), gives
\[
\log\epsilon_0\gg n/\log(n+2),\qquad j\ll n\log(n+2)
\]
with effective absolute implied constants. This is a direct regulator lower bound for this specific cross-base field. In addition the elementary bound ε_0≥√T−1 implies, when log T≥(1+δ)n log2,
\[
j\le(2/(1+\delta)+o(1))n<2n
\]
for large n. Thus at any p exceeding the main theorem's threshold, or any native p>2n in the displayed conditional T range, p∤j.

## 3. Actual central square contact forces p-primary unit

Let p≥5 with p²|C_0=x+1. Then p∤B, because B≡−12 modp. Thus completions of K at p are unramified or split. Locally let s_0 be the square root of −12 matching s modp; this is obtained in the same completion by Hensel, since s²+12=3(x+1)(3x+7) divisible by p². In fact s≡s_0 modp². Write s_0=2√−3 with the corresponding sign. Then
\[
U\equiv (1+\sqrt{-3})/2\pmod{p^2},\qquad
R\equiv -1\pmod{p^2}.
\]
The first residue is an actual sixth root of unity in the completion, not merely a residue root. Both roots of unity have orders prime to p. The deviations are principal units of depth at least two in an unramified local field, hence pth powers by the p-adic logarithm/exponential isomorphism. It follows U,R,E are pth powers locally at every place above p. When p∤j, the equality E=ε_0^j transfers this to ε_0, by Bézout on j and p.

Although only the actual central square is required for this local calculation, the native high-index condition conveniently ensures p∤j uniformly by the prior bound; it is not necessary to invoke the Wieferich congruence separately.

The class of ε_0 in K^×/K^{×p} is nonzero (a global pth root would be an integral unit, contrary to its fundamental exponent, since p odd). Restriction to K(ζ_p) stays injective because its degree over K divides p−1. Thus adjoining its pth root is genuinely cyclic degree p. A global integral unit gives an unramified Kummer extension at every prime away from residue characteristic p (local units, Hensel on principal units, adjoining a residue pth root unramified); at p it splits by the previous primary assertion. The complex base K(ζ_p) has no real-infinite obstruction. Thus the extension is an ordinary Hilbert class extension of full degree p. Anti-invariance of the norm±1 unit modulo p powers gives the announced scalar ωχ_T translation character through the Kummer pairing.

## 4. Actual three-bank splitting

At odd q≠p dividing x+1, the central residue calculation above works modq: s²≡−12 at q≠3, U is a sixth root, R≡−1. Hence E is a root of unity of order dividing6 in the residue fields. At q≠2,3 dividing x+3, x≡−3, s≡0, so U≡−1 and R≡1 (both numerator and denominator of R reduce to −6, nonzero). At q≠2,3 dividing 3x+1, x≡−1/3, s≡0, hence U≡1 and R≡1 (numerator and denominator reduce to 2). All these E residues are pth powers since p>3. The odd central row may itself be divisible by 3; at the unique ramified prime above3, U≡5/4≡−1, and R=(3C_0+s)/(3C_0−s)≡−1 because s has valuation1 while 3C_0 has valuation at least2 in that ramified normalization. Again E residue is ±1. Consequently every stated odd q≠p splits in the ε_0 extension, as p∤j lets one transfer the pth residue property from E. At q=p splitting was already established. At 2 each K-completion is Q_2 with residue F_2, so ε_0's residue is 1, still a pth power in the cyclotomic residue extension, implying relative splitting. This proves the full three-bank assertion.

## Scope and significance

The field uses the actual fixed center 2^n+1 and the two actual cross-base neighboring integers 2^n+3 and 3·2^n+1. It is different from the earlier own-row Pell field and supplies a nonzero ORDINARY unramified scalar class, not only a dyadic ray. The high-index threshold p≫n log n is unconditional using classical Yu, and the lower threshold under large actual T was explicitly scoped. The existence of this class is a necessary arithmetic constraint, not a contradiction to any proven upper bound for this different cyclotomic compositum. No forced opposite killer property is used. No original owner absence or fixed-shift squarefree infinitude is proved.


## All actual depth upgrade of the cross-base ordinary three-bank class extension

This supplements the preceding ordinary three-bank class proof. Retain x=2^n, B=3(x+3)(3x+1)=Tz², K=Q(√T), its fundamental unit ε_0, and the explicitly constructed global unit E=ε_0^j from that proof. Recall j≤C n log(n+2) by classical Yu. Let p≥5 have actual exact depth h=v_p(x+1)≥2, with p∤j (in particular p>C n log(n+2)). No opposite-congruent prime assumption.

**Theorem.** For every integer e with 1≤e≤h−1, over F_e=K(ζ_{p^e}) the extension
\[
F_e(\epsilon_0^{1/p^e})/F_e
\]
is cyclic of full degree p^e, everywhere unramified and split at all places above p, 2, and all primes dividing the three actual banks x+1, x+3, 3x+1. Its translation module has the scalar cyclotomic-times-quadratic action ω_eχ_T. These fields form a compatible tower as e increases, when choosing compatible roots.

Proof. The exact local congruences in the previous proof strengthen at depth h: s²+12=3(x+1)(3x+7) is divisible by p^h. Since p≥5, the completion is unramified or split and s is a unit, so s matches the corresponding root s_0=2√−3 modulo p^h. Thus U=(3x+5+s)/4 is congruent to the actual sixth root (1+√−3)/2 mod p^h, and R=(3(x+1)+s)/(3(x+1)−s)≡−1 mod p^h. In an unramified p-adic field, log/exp identifies principal units of depth at least h with p^h O; such units are p^e-th powers for e≤h−1. The roots of unity have order prime to p. Hence U,R,E are p^e-th powers at every p-place, and from E=ε_0^j the same holds for ε_0 since p∤j. This gives local splitting at p at every level.

The unit ε_0 is not a pth power in K, by its fundamental exponent, and X^p−ε_0 is irreducible over K by the standard prime-exponent binomial criterion in characteristic zero (p odd). It remains non-pth in the abelian extension F_e/K: otherwise a degree-p subfield K(ε_0^{1/p}) would be Galois over K. That would make the irreducible binomial split there, and the subfield would contain ζ_p. But [K(ζ_p):K]≥(p−1)/2>1 and is prime to p, hence cannot divide p. Thus no pth root is in F_e. Since F_e contains μ_{p^e}, the Kummer extension therefore has full degree p^e: a proper Kummer degree p^s with s<e would fix a nontrivial pth-root power, contradicting non-pth.

At primes away from p, ε_0 is a global integral unit and adjoining its p^e-th root is unramified by the local residue-field argument. The actual bank residue calculations from the previous proof gave E residues of order dividing 6 at every such odd prime, and residue 1 of ε_0 at 2. Thus E is a p^e-th power residue, and ε_0 is as well by p∤j. Consequently the relative extension splits at every indicated place at each level. The scalar character follows directly from norm ε_0=±1 (sign a p^e-th power), quadratic anti-invariance of its radical, and μ_{p^e} cyclotomic pairing. The chosen compatible sequence of radicals realizes the asserted tower.

This is a true ordinary unramified p^e-class quotient in a different cross-base quadratic field, including actual depth two as e=1. It is not an upper bound excluding the original repeated owner and does not force any opposite killer. No fixed-shift squarefree-infinitude claim follows.


## A fixed anti dyadic radical of double local depth from an actual central plus contact

This is a separate stronger local depth consequence in the cross-base field from the preceding proof, independent of the Yu regulator/saturation argument. It uses no hypothesized opposite congruent prime. Retain x=2^n, C=x+1, B=3(x+3)(3x+1)=Tz², K=Q(√T), s=z√T,
\[
U=(3x+5+s)/4,\qquad
V=3(x+1)+s,\qquad R=V/\bar V.
\]
The earlier exact calculation shows U and R are norm-one anti S-units supported only at 2, with valuations at the two dyadic primes (1,−1) and (−n,n), respectively.

Define the fixed ratio
\[
W=R/U^2.
\]
It has norm1, supported only at2, dyadic valuations (−n−2,n+2).

**Theorem.** Let p≥5 have actual exact depth h=v_p(x+1)≥2 and p∤(n+2). Then at every completion K_p above p, W differs from a sixth root of unity by EXACT principal-unit depth 2h. Consequently for every integer e with 1≤e≤2h−1, the Kummer extension
\[
K(\zeta_{p^e},W^{1/p^e})/K(\zeta_{p^e})
\]
is cyclic of full degree p^e, unramified outside2, split at all places above p and every odd rational prime dividing any of the three actual banks x+1,x+3,3x+1, and totally tamely ramified at each dyadic place. Its translation module has scalar action ω_eχ_T.

In particular a genuine native depth-two owner p (ord_p2=2n, so p∤n+2 for n large) always supplies an actual degree-p³ dyadic ray in this cross-base field. This needs no high-index condition, class-number assumption or primary saturation of its fundamental unit. The theorem at level e uses only actual contact.

## Exact local computation

Use the central variable C=x+1. Then
\[
s^2=9C^2+12C-12,\quad A=3C+2,\quad
U=(A+s)/4,\quad R=(3C+s)/(3C-s).
\]
At an actual p-contact, p∤B because B≡−12 modp, so K_p is unramified or split. Choose its local root s_0 of −12 matching s modulo p. Then C∈p^h and
\[
s(C)=s_0(1-C-3C^2/4)^{1/2}
\]
as a convergent integral-coefficient local power series (p odd, binomial square-root expansion has only powers of2 as denominators). At C=0, U_0=(2+s_0)/4=(1+√−3)/2 is a primitive sixth root, R_0=−1=U_0^3, and W_0=U_0.

All functions have unit denominators near C=0 for p≥5. Their formal logarithmic derivatives (differentiating with respect to C) are
\[
\frac{U'}U=\frac3s,\qquad
\frac{R'}R=\frac{Cs'-s}{2(1-C)}
=\frac{3(2-C)}{(1-C)s}.
\]
The first uses A²−s²=16 and A'=3. The second follows by subtracting derivatives of the numerator and denominator of R, and s'=(9C+6)/s. Thus exactly
\[
\frac{W'}W=\frac{3C}{(1-C)s}.
\]
Consequently the integral power series of W/W_0 starts
\[
W/W_0=1+\frac{3}{2s_0}C^2+O(C^3).
\]
The coefficient 3/(2s_0) is a p-unit for p≥5; all higher coefficients are p-integral by the local power series just given. Hence v_p(W/W_0−1)=2h exactly. This proves the depth claim. Since roots of unity of order dividing 6 are prime-to-p, and K_p is unramified/split, log-exp implies W is a local p^e-th power for every e≤2h−1.

For comparison, the explicit global unit \(E=-U^n R=-U^{n+2}W\) from the previous note satisfies \(E'/E\) at C=0 equal to 3(n+2)/s_0. For native p∤n+2 this is a p-unit, so E's principal-unit depth is exactly h, not 2h. If p∤ its fundamental saturation exponent j, ε_0 likewise has exact depth h. Thus the new *fixed dyadic* W has genuinely doubled depth relative to the ordinary unit at true depth two.

## Full ray degree and splitting

At 2 the cyclotomic extension F_e=K(ζ_{p^e})/K is unramified (p odd), so the dyadic valuations of W remain ±(n+2), prime to p by hypothesis. This proves its full Kummer degree p^e and exact total ramification at those places (a tame Kummer extension with valuation coprime to p^e). Outside2 W is an integral unit. At p it is a p^e-th power locally by the depth computation and thus splits; at every other odd prime it is unramified by the unit Kummer criterion.

At every odd prime q≠p dividing x+1, x+3 or 3x+1 the previous bank residue computations show U has residue a root of order dividing6, and R a root of order dividing2, including the ramified prime3. Hence W residue order divides6 and is a p^e-th power. The relative extension splits at every such q. The scalar translation action is ω_eχ_T because W norm1 makes its radical anti-invariant under the quadratic involution, with cyclotomic Kummer pairing.

This supplies a direct all-height exact ray signature in a distinct neighboring field. It is not an original square-owner exclusion; it does not force an opposite killer or show the constructed ray violates any known upper bound. No fixed-shift squarefree-infinitude result follows.
