# Adjacent dyadic Pell units and exact conductor-depth transfer

**Scope.** An unconditional structural result for the actual adjacent rows 2^(2k) ± 1, including simultaneous erased square owners. The local depth on the complementary row is transferred to the fixed Pell base 1+√2. This does not exclude an unrestricted singleton square owner or solve Erdős #1102.

Write x=2^k, k≥2,
    x²+1=C y²,   x²−1=E z²
with C,E positive squarefree and y,z positive. Both C,E are odd >1 and gcd(C,E)=1: the two odd raw numbers differ by2, and neither lies at a square. Put a=y√C, b=z√E, K+=Q√C, K−=Q√E, K×=Q√(CE), L=Q(a,b), a real biquadratic. Define units
    ε+=x+a,   ε−=x+b,   ε×=x²+ab.
Their norms in the respective quadratic fields are −1,+1,+1.

## 1. All three fundamental units and exact real unit index

Each ε is the positive fundamental unit of its field. Here is one elementary trace argument, including exceptions. If ε=η^u for fundamental η>1, the trace t_v=Tr(η^v) is integral. If ε has norm+1 and u even, then Tr(ε)=t_(u/2)^2−2 N(η^(u/2)). This is odd if t_(u/2) odd and ≡2 mod4 otherwise, impossible since Tr(ε) equals 2x or 2x², divisible4. Hence u odd and Nη=+1. For odd u, the trace polynomial Tr(η^u) is divisible by t=Trη≥3 in Z[t], and after division by t its constant term is ±u (odd) with only even powers remaining. Since Tr(ε) is a power of2, t is an even power of2, and the quotient is odd; hence quotient 1, forcing u=1 by strict increase of positive trace. This proves ε− and ε× fundamental. For ε+ of norm−1 we have u odd and η norm−1, t=η−η^(−1)>0. The same odd-power trace polynomial (with norm−1 signs) gives t|2x and quotient odd when t even, hence u=1 by increasing trace. If t=1, η=(1+√5)/2; its trace sequence modulo2 has period3, so 3|u. Write u=3v, v odd, t_v>0 integer, then Tr(η^u)=t_v(t_v²+3). If t_v even the second factor is odd>1; if t_v odd then t_v=1 since it divides 2x, giving Tr(ε+)=4, x=2. This is excluded by k≥2.

Let Esub=<−1, ε+, ε−, ε×>. Every L-unit U has U² in Esub, since the product of its three subfield norms equals U² N_(L/Q)(U), and N=±1. Thus squaring injects E_L/Esub into Esub/Esub². A square is totally positive; ε+ has mixed signs under the √C involution, whereas ε− and ε× are totally positive. Hence the only possible nontrivial squareclasses are ε−, ε×, ε−ε×.

First ε×=(a+b)²/2. Since C,E odd coprime squarefree, none of C,E,CE represents squareclass2; √2 not in L. So ε× is not square in L.

Second ε− cannot square in K− (fundamental), and if it squares in L the square root lies in √C·K− (quadratic involution over K− acts by sign). This would make ε−/C a square in K−. At any odd prime ℓ|C, K− is unramified because gcd(C,E)=1; the valuation of ε−/C at a place above ℓ is −1, impossible for a square.

Finally ε−ε× is square in L iff 2ε− is square in L, using ε×=(a+b)²/2. The positive root of 2ε− is
    w=√(x+1)+√(x−1).
If neither x+1 nor x−1 is square, their squareclasses are independent (coprime odd >1 squarefree kernels). Since w(√(x+1)−√(x−1))=2, the field Q(w) recovers both radicals and is their full biquadratic. This differs from L: its three nontrivial squareclasses are sf(x+1), sf(x−1), E, all coprime to C because gcd(x²+1,x±1)=1. But C>1 is a squareclass of L. Thus w not in L. For k≥2, x−1 is not square (odd square +1 ≡2 mod8 for k≥3, and k2 direct), and x+1 square only x=8 because (s−1)(s+1)=2^k forces the consecutive powers2 to be2 and4. Therefore
    [E_L:Esub]=1 for k≥2, k≠3.
At x=8, w=3+√7 lies K−, proving the product squareclass occurs and the index is exactly2, since the other two classes are still nonsquares. Below assume k≠3 (a finite row exception).

## 2. Exact minus-side local depth transfer to fixed Pell base

Let p≥5 be any actual erased even-depth owner of x²+1, so v_p(y)=h≥1 and p∤C. Also p∤E z since x²−1≡−2 modp. Since x²≡−1 modp, p≡1 mod4 and (E/p)=(−2/p)=(2/p). The unramified quadratic local algebra K−⊗Qp is therefore isomorphic to Qp(√2) (either both split or both nonsplit). Choose w0=√2 with orientation such that
    b=x w0 S,   S=sqrt(1−a²/(2x²)) ≡1 modp.
Indeed b²=x²−1=2x²−a². The square root S exists in Qp by p odd Hensel, since a²=C y² is rational of valuation 2h. Put ρ=1+w0 and its ratio uρ=ρ/ρbar=(1+w0)/(1−w0), of norm1. The corresponding minus unit ratio equals
    u−=ε−/ε−bar=(1+w0 S)/(1−w0 S).
Then exact
    u−/uρ −1 = 2 w0(S−1)/[(1−w0 S)(1+w0)].
The denominator is a unit and ≡−1 modp. Also v_p(S−1)=2h and S−1≡−a²/(4x²) modp^(2h+1), by quadratic Hensel/binomial expansion. Thus
    v_p(u−/uρ−1)=2h,
    u−/uρ−1 ≡ w0 a²/(2x²) modp^(2h+1).
These are ideal-coordinate congruences in either local algebra; w0 unit, coefficient is nonzero after dividing by p^(2h). In particular u− and uρ have the same tame order t0 in the norm-one torus modp, t0 | p−(2/p), p∤t0. Define
    b0=v_p(uρ^t0−1),   b−=v_p(u−^t0−1).
Both finite ≥1, identical at the two split components by reciprocal conjugation. Raising the exact ratio relation to t0 preserves first depth and multiplies the first digit by t0. Consequently
    b−=min(b0,2h) if b0≠2h.
If b0=2h, then b−≥2h with exact first-digit cancellation criterion
    (uρ^t0−1)/p^(2h) + t0 w0 C (y/p^h)^2/(2x²) ≡0 modp.
In that equality branch this criterion is equivalent to b−>2h, as usual regardless split/inert. In particular for every h≥1, b−≥2 iff b0≥2: the minus fundamental unit is p-Wieferich (norm-one ratio formulation) exactly when the fixed Pell base ρ is, at genuine +1 erased owners. This does not imply b0≥2; it is an exact comparison with an independent fixed unit.

## 3. Exact conductor class-kernel formula for the whole adjacent biquadratic

At this actual p all three quadratic fields and L are unramified. Write χ+=(C/p), χ−=(E/p), χ×=χ+χ−. For t≥1 define R_t=Z+p^t O_L and let K(t)=ker(Pic(R_t)→Cl(O_L)). By the standard order conductor exact sequence, this kernel is the quotient
    G_t=(O_L/p^t)^×/(Z/p^t)^×
by the full maximal unit image; Pic of finite coefficient rings trivial. Its tame order is
    |G_1|=(p−χ+)(p−χ−)(p−χ×).
Indeed if all three signs +, local residue ring is four copies F_p; otherwise one sign + and two − give two copies F_(p²), and the product is respectively (p−1)^3 or (p−1)(p+1)^2. Its filtration contributes p^(3(t−1)) since L unramified degree4 and rational scalar unit rank1.

Quadratic unit ratio map u→u/u_bar identifies each quadratic quotient by scalar local units with the norm-one torus (kernel exactly scalars, and sizes match for finite levels). In G_t the quadratic quotient embeds, because a quadratic local subalgebra meets rational scalars exactly there. Thus tame image of ε− has order t0 from §2; tame images of ε+ and ε× are trivial because a≡0 modp. The latter units are scalar modulo p^h. Their ratios satisfy
    log(ε+/ε+bar)=log((x+a)/(x−a))=2a/x + higher terms,
    log(ε×/ε×bar)=log((x²+ab)/(x²−ab))=2ab/x² + higher terms.
Both leading valuations exactly h, higher terms deeper (odd log series, p≥5). The principal filtration of G_t is identified by log with p O_L/(scalar + p^t O_L), decomposed over Zp into the three independent nontrivial sign-character directions √C, √E, √(CE); directness because p odd, integral basis locally is {1,√C,√E,√(CE)}. To take log of a unit scalar modulo p, divide by a lift of that scalar from Zp; class log is independent. For ε± and ε×, the relevant non-scalar log is half the respective log ratio. For ε− first raise to t0 to make scalar modp; exact leading depth b− from §2, along √E. Therefore wild image of the full unit group Esub has independent powers in the three directions of orders p^((t−h)_+), p^((t−b−)_+), p^((t−h)_+) respectively. No extra wild element appears by combining ε− at nonmultiple of t0: tame images of the other units trivial, so precisely multiples of t0 return to principal filtration. Global Esub is full by §1, −1 scalar. Hence the exact order
    |K(t)| = [(p−χ+)(p−χ−)(p−χ×)/t0]
              · p^[2(min(t,h)−1)+(min(t,b−)−1)].

Equivalently this equals the product of the three corresponding quadratic conductor-class kernel orders:
    |K_+(t)|= (p−χ+) p^(min(t,h)−1),
    |K_−(t)|= (p−χ−)/t0 · p^(min(t,b−)−1),
    |K_×(t)|= (p−χ×) p^(min(t,h)−1).
All statements concern orders, not a claimed full group isomorphism at 2-parts.

Relative version over K−: B_t=O_K−+p^t O_L and kernel Pic(B_t)→Cl(O_L). Local quotient by K− units has tame order (p−χ+)(p−χ×), wild rank2, by dividing |G_t| by quadratic K− quotient. ε− killed, ε+,ε× scalar to depth h and independent anti-logs along √C,√(CE). Thus exact relative kernel order
    (p−χ+)(p−χ×) p^[2(min(t,h)−1)].
In particular saturation at h detects true erased depth independently of fixed Pell branch.

## Scope

This is an actual all-depth bridge across adjacent +1 and −1 rows with an exact fundamental unit and biquadratic unit basis, plus fixed Pell base transfer at p. It works at arbitrary actual p and no cofactor shape restriction. For a singleton h=1 and fixed Pell ordinary b0=1, b−=1 and all these wild kernels stabilize immediately; no contradiction. It does not establish common base-2/Pell Wieferich property of all square owners, or generic owner exclusion. The unresolved challenge is to derive an independent obstruction requiring a conflicting conductor depth or class property. 
## 4. Simultaneous actual ± erased owners and exact cross-prime conductor coupling

Now suppose also q≥5 is a genuine erased even-depth owner of x²−1, v_q(z)=j≥1 and q∤E. Necessarily q≠p since the odd raw rows are coprime. At q, x²≡1 modq^(2j), q∤Cy, and (C/q)=(2/q). The local algebra K+⊗Qq identifies with Qq(√2), choose w1=√2 so that
    a=x w1 S1,   S1=sqrt(1−b²/(2x²))≡1 modq,
because a²=x²+1=2x²−b². Thus the plus fundamental unit ratio u+=(x+a)/(x−a) satisfies the exact same fixed-Pell transfer as in §2, now with b²=E z², q replacing p, j replacing h. In particular t_q=ord((1+w1)/(1−w1) modq), c_q=v_q(u+^t_q−1), c0_q=v_q(((1+w1)/(1−w1))^t_q−1); c_q=min(c0_q,2j) unless equality, and c_q≥2 iff fixed Pell unit is q-Wieferich. This applies even though N(ε+)=-1: the ratio always has norm one, x scalar cancels. For p write t_p=t0 and b_p=b− from §2. At q, ε− and ε× have trivial tame classes and exact independent wild depths j in the √E,√(CE) directions, while ε+ has tame order t_q and wild depth c_q. Consequently all the single-q order formulas analogous to §3 follow upon swapping the roles of + and − (with χ's at q).

The two-prime full conductor now exhibits a nontrivial but exact coupling. For levels t,u≥1 let R_(p,q)(t,u)=Z+p^t q^u O_L, and K_(p,q)(t,u)=ker(Pic(R_(p,q))→Cl(O_L)). Let K_p(t),K_q(u) denote the respective single-prime kernels. The order conductor sequence and CRT identify the two-prime local quotient before global units with G_p(t)×G_q(u). The image of each of the three global fundamental units has order equal to the least common multiple of its local image orders:
    I_+ = lcm(p^((t−h)_+), t_q q^((u−c_q)_+)),
    I_− = lcm(t_p p^((t−b_p)_+), q^((u−j)_+)),
    I_× = p^((t−h)_+) q^((u−j)_+).
These three cyclic images intersect only trivially in product: any relation projects at each prime to a tame relation and the three independent wild sign-character directions from §3; it therefore kills each individual unit's local image at both places. This proves that their generated subgroup order is I_+ I_− I_×. Torsion −1 scalar as before.

Dividing the product of the separate local unit image orders by their least common multiples gives exactly
    |K_(p,q)(t,u)| / (|K_p(t)| |K_q(u)|)
      = p^[min((t−h)_+,v_p(t_q))] · q^[min((u−j)_+,v_q(t_p))].
Indeed all cross common factors between p- and q-primary wild powers are absent; the only overlap is a wild p-power in ε+ at p with q-side tame t_q, or a wild q-power in ε− at q with p-side tame t_p. The ε× local orders are coprime. Since t_p≤p+1 and t_q≤q+1 and p,q distinct odd primes, at most one of the two corrections can be nontrivial (e.g. p>q⇒p>q+1⇒v_p(t_q)=0).

This exact joint conductor formula uses both actual erased owners and fixed Pell tame orders, not just pairwise residue compatibility. It does not force either correction to vanish: the combined Picard kernel may legitimately have the extra factor. Nor does either owner force Pell b0≥2. Thus it does not prove generic or simultaneous ± square-owner exclusion. A further independent obstruction on the natural two-prime conductor order's class kernel would be needed.
