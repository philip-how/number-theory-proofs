# Actual midpoint singleton exclusion by completing a square

28 December 2026. AI-assisted proof, explicitly conditional on the unproved rational ABC statement formulated in [the checked conditional reduction](factorial-radical-deficit-checked-abc.md). This extends previous short midpoint digit rigidity (coefficient 1) to coefficient 3/2 for a single candidate with small normalized Wilson representative; no generic midpoint digit distribution claim.

Fix c∈Z\{0}, p odd prime, m=(p−1)/2, ε=(-1)^{m+1}. Write n_±=m±l, l>=0, B=(2l−1)!! (B=1 at l=0), h=sum_{j=1}^l 1/(2j−1), W=((p−1)!+1)/p. Let w=W−H_m modp, with H_m usual harmonic. Equivalently w≡W+2q_p(2) by Eisenstein harmonic congruence, but no need for it.

Wilson reflection and expansion at midpoint give
 (m!)² ≡ ε[1+p(H_m−W)] modp²,
 (n_+!/m!)² ≡ (B²/4^l)(1+2p h) modp²,
 (n_-!/m!)² ≡ (4^l/B²)(1+2p h) modp².
Indeed midpoint factors (p±(2j−1))/2 for j=1..l yield the latter expansions. Both H_{n_±}≡H_m+2h modp. Actual p²|n_±!+c entails squared factorial ≡c² modp², so the following necessary exact equations apply.

Suppose w≡a/b modp with integers a,b>0 or signed a, 1<=b bounded, p∤b, |a|<=p^{1/2−eta}, fixed eta>0. Put L=lcm(1,3,...,2l−1) (1 at l=0), D=bL.

## Upper midpoint

K=(ε B²−c²4^l)/p in Z is the ordinary squared marker. Actual depth-two condition gives K≡c²4^l(w−2h) modp. Set U=D c²4^l(a/b−2h) in Z and J=(D K−U)/p in Z. Then
 ε D B² = J p²+U p+c²4^l D.
Completing square with M=4J ε D B², X=2Jp+U gives
 M=X²+R, R=4J c²4^lD−U².

## Lower midpoint

K=(c² B²−ε4^l)/p in Z, actual square implies K≡ε4^l(2h−w) modp. Set U=D ε4^l(2h−a/b), J=(DK−U)/p. Exactly
 c² D B² = J p²+Up+ε4^lD.
Complete with M=4J c²D B², X=2Jp+U, R=4J ε4^lD−U².

## Exclude exceptional integer branches

Assume nonzero tame marker so l→∞ as p→∞. Then J=0 impossible in either case. Choose prime q∈(l,2l) by Bertrand for l sufficiently large; q odd and appears exactly once in odd reciprocal denominators, so v_q(h)=−1. Since q∤fixed b,c, the rational w_rep−2h has valuation −1, and multiplying by c² 4^l (upper) or ε4^l (lower) cannot produce integer K. This uses fixed b; alternatively the 2-adic valuation of K is 0 upper and 2v_2(c) lower for l>v_2(c), while v_2(U/D)>=2l−v_2(b) (plus 2v_2(c) upper), contradiction for bounded b.

R=0 also impossible at l→∞. In upper case, substitution J=U²/(4c²4^lD) into exact equation gives
 ε B²/(c²4^l)=(1+p(a/b−2h)/2)².
Thus ε=+1 and
 b L B=± c 2^{l−1}[2bL+p(aL−2bLh)].
Left has exact 2-adic valuation v_2(b) because L and B odd. Right divisible by 2^{l−1}, contradiction for large l. In lower case similarly
 c² B²/(ε4^l)=(1+p(2h−a/b)/2)²,
 so ε=+1 and c b L B=±2^{l−1}[2bL+p(2bLh−aL)], same contradiction because left valuation v_2(c)+v_2(b) bounded. Thus J,R nonzero.

## ABC bound

Put T=log p/loglog p, suppose l<=(3/2−δ)T. By Stirling log B²=(2+o(1))l log l, hence B²<=p^{3−2δ+o(1)}. Also L,4^l,D and radicals of B all p^{o(1)}; U<=p^{1/2−eta+o(1)}. Since J≠0, |J|p² dominates |Up| and the small constant term; therefore log |M|=(2j+2+o(1))log p, where j=log|J|/logp>=0, and j<=1−2δ+o(1). Other logs: rad(M) exponent <=j+o(1); |X| exponent j+1+o(1); |R| exponent <=max(j,1−2eta)+o(1). Using the gcd-safe ABC estimate in [endpoint companion](factorial-wilson-completed-square-actual-owner.md) (primitive radical <=rad(M)|X||R|/g), we require
 2j+2 <= (1+ε_abc)(2j+1+max(j,1−2eta))+o(1).
Choose fixed ε_abc sufficiently small in terms of δ,eta. The max is bounded below 1 by a fixed margin, contradiction.

Therefore, **conditional on the exact named rational ABC statement, for any fixed c, B0, eta,delta>0, a prime p with normalized digit W_p−H_m ≡a/b modp, 1<=b<=B0, |a|<=p^{1/2−eta}, has no actual p² contact on either midpoint side with nonzero squared marker at l<=(3/2−delta)log p/loglog p.** The zero marker cases remain (e.g. center and lower offset one for c=±2). This concerns a single actual prime and row, no shared-contact assumption.

Comparison: [short endpoint and midpoint digit rigidity](factorial-short-endpoint-midpoint-digit-rigidity.md) establishes coefficient 1 for integer-size rational equality and centered digit lower bound in the signed-unit case. Here completion-square plus abc reaches coefficient 3/2 and works for arbitrary fixed nonzero c. 


## Extension: completion-square exclusion at split rational anchors

This extension is also conditional on the exact named rational ABC statement. This is a pointwise actual singleton restriction with a small corrected harmonic representative and a trace-height condition, not a generic rational-anchor or all-prime result.

Fix prime-power denominator d=ell^b>=2, p≡1 mod d, fixed nonzero c. At n0=(p−1)/d, backward offset n=n0−h, let
 u=(-1)^h prod_{i=0}^{h−1}(di+1), v=d^h, E=v^d.
Use integer Gauss trace T and second elementary coefficient S in the conventions of [the Gauss lifts theorem](factorial-rational-anchor-gauss-lifts.md). Its exact lower-anchor lift (5) says at a true p²|n!+c,
 T(-c u/v)^d ≡1+p[H_n−W_p+(S/p)/T²] modp².
T is a p-unit and the same note proves v_ell(T)=b−1. Define w=H_n0−W_p+(S/p)/T² modp; ordinary harmonic difference H_n−H_n0=+d sum_{i=0}^{h−1}1/(di+1) modp. Denote this rational sum multiplied by d by Z_h (denominator prime to ell).

Suppose w≡a/b0 modp with b0 fixed bounded positive, |a|<=p^theta, and p∤b0. Set D=b0 lcm(1,d+1,...,d(h−1)+1) (lcm=1 at h=0); in particular log D=O_d(h)+O(log b0). Put
 K=(T(-c u)^d−E)/p in Z,
 U=D E(a/b0+Z_h) in Z,
 J=(DK−U)/p in Z.
The exact integer equation forced by the actual p² contact is
 D T(-c u)^d=Jp²+Up+DE.
Complete square: M=4J D T(-c u)^d, B=2Jp+U, R=4JDE−U², so M=B²+R.

## Integer branches

Assume nonzero tame marker K!=0 and h sufficiently large. J=0 gives K=E(a/b0+Z_h) exactly. Since u is ell-unit, v_ell(T)=b−1, c fixed, and v_ell(E)=b d h, for h large the left K has exact valuation b−1+d v_ell(c), while right has valuation >=b d h−v_ell(b0), contradiction.

If J!=0 and R=0, substitute J=U²/(4DE) into the exact equation, giving
 T(-c u)^d/E=(1+p(a/b0+Z_h)/2)^2.
The left ell-adic valuation is b−1+d v_ell(c)−b d h, negative unbounded; the right bounded below by −2 v_ell(2b0), again contradiction. Thus J,R nonzero.

For h bounded, ordinary nonzero marker may be excluded by size when trace exponent tau<1, because T u^d−E=O(p^{tau+o})<p. Zero-marker cases are not claimed excluded. Throughout the following any nonzero marker forces h→∞ if tau<1.

## Height/radical

Assume |T|<=p^{tau+o(1)}, rad(T)<=p^{rho+o(1)}, with tau>=rho>=0, tau<1, and |a|<=p^theta for fixed theta>=0. Suppose h<=alpha log p/loglog p. Then log D,log E,log rad(u)=o(logp), |D T(-cu)^d|<=p^{tau+d alpha+o(1)}, |U|<=p^{theta+o(1)}.
If 2theta+rho<1, then theta<1/2 and Up,DE negligible against Jp² once J!=0. Write j=log|J|/logp>=0; j<=tau+d alpha−2+o(1). Then
 log|M|=(2j+2+o(1))logp,
 log rad(M)<=(j+rho+o(1))logp,
 log|B|=(j+1+o(1))logp,
 log|R|<=(max(j,2theta)+o(1))logp.
The gcd-safe rational ABC estimate in the [endpoint companion](factorial-wilson-completed-square-actual-owner.md) applies verbatim, so necessarily rho+max(j,2theta)>=1−o(1). It follows that if
       2theta+rho<1,       d alpha+tau+rho<3,
with fixed positive margins, then no such actual square contact in the backward window can exist (for large p).

In particular d=3, |T|<=2sqrtp permits tau=rho=1/2. Thus any fixed-shift actual square owner at the lower third n=(p−1)/3−h with nonzero marker is excluded through
 h<=(2/3−epsilon)log p/loglog p
 whenever corrected digit H_{(p−1)/3}−W_p+(S/p)/T² has a bounded-denominator representative of numerator |a|<=p^{1/4−eta}. Compare earlier lower-third backward ordinary exclusion near coefficient 1/6 (fixed shifts; signs), and prior rational-corridor averaged estimates; this is different pointwise single-owner extension under a normalized Wilson phase.

d=2 recovers lower midpoint coefficient3/2 with rho=tau=0, theta<1/2. For larger prime-power d, only meaningful under a small trace (tau<1 and rho<1), or a specially small radical; no claim of frequency. For d=4 this gives alpha roughly (3−2tau)/4 when rho=tau, stronger than prior ordinary 1/4 backward only when trace tau<1. More generally one can weaken prime-power assumption if some ell|d has bounded v_ell(T), but the cited exact valuation handles all prime powers. No nonlowest anchors claimed.


## Reciprocal upper anchor, forward direction (independent actual square test)

Use n0=(d−1)(p−1)/d and n=n0+h<p. The signed transfer has v=prod_{j=1}^h(dj−d+1), u=d^h. Let V=Gamma_p(1/d)^d≡T−S/T modp². The cited normalized Gauss root reciprocity gives Gamma_p((d−1)/d)^d=(-1)^d/V: indeed the normalized units U_i=(-1)^{i+1}Gamma_p(i/d)^d satisfy U_i U_{d−i}=1. Applying the actual upper-anchor lift with a=d−1 yields
 (-1)^d V^{-1}(-c u/v)^d ≡1+p(d−1)(H_n−W) modp².
Define E=(-1)^d(-c u)^d=c^d d^{dh}, possibly signed if d odd and c negative. Rearrangement, using T v^d≡E modp, gives
 K=(T v^d−E)/p in Z,
 K≡E[(S/p)/T²−(d−1)(H_n−W)] modp.
Put w=(S/p)/T²−(d−1)(H_n0−W). Since H_n−H_n0=d sum_{j=1}^h 1/(dj−d+1) modp, select any bounded-denominator w≡a/b0 with |a|<=p^theta, set
 D=b0 lcm(1,d+1,...,d(h−1)+1),
 U=DE[a/b0−d(d−1)sum_{j=1}^h 1/(dj−d+1)],
 J=(DK−U)/p.
The exact equation now is D T v^d=Jp²+Up+DE, with v smooth in h and ell-unit. All previous height bounds apply identically (|E|=p^o even if signed). If J=0, the marker K has fixed ell-adic valuation b−1 for sufficiently large h, whereas U/D has ell-adic valuation >=b d h +d v_ell(c)−v_ell(b0), contradiction. If R=4JDE−U²=0, then T v^d/E=(1+p U/(2DE))², whose left has ell-adic valuation negative unbounded and right bounded below by −2 v_ell(2b0), contradiction exactly as lower anchor.

Consequently identical ABC margin conditions 2theta+rho<1 and d alpha+tau+rho<3 exclude any actual upper-forward candidate with nonzero marker at h<=alpha logp/loglogp. For d=3, trace tau=rho=1/2 yields coefficient 2/3 with theta<1/4. This is a separate pointwise square gate, not inferred by ordinary Wilson reflection (which need not preserve the square contact).

Concrete independent arithmetic check for the upper-forward formula: p=13,d=3,n0=8,n=12,h=4,c=1, actual 12!+1≡0 mod169. The cubic trace is T=−5, W≡0, V≡99 mod169 (obtain from V(4!)³≡1+13(H_4−W) mod169), hence (S/p)/T²≡12 mod13. Then v=280, E=531441 and K=−8483957, with K≡12 and E[(S/p)/T²−2(H_12−W)]≡12 mod13. This verifies the signs and the reciprocal correction on a true square contact, not an asymptotic test.

## All fixed split denominators

The prime-power restriction in the exceptional-branch exclusion above can be removed. Its conditional ABC height bounds remain unchanged. No frequency or generic squarefree-infinitude claim.

In both the lower-backward and reciprocal upper-forward anchor constructions, the sole former use of prime-power denominator d=ℓ^b was to exclude integer exceptions J=0 and R=0 using v_ℓ(T)=b−1. This is unnecessary. Let d≥2 be ANY fixed integer, p≡1 mod d prime, c fixed nonzero integer, and retain all other bounded-denominator phase, trace/radical and nonzero-marker hypotheses of the preceding section.

For a nonzero tame marker and trace-height τ<1, h→∞, as already proved. Fix an auxiliary prime q≡1 mod d in (dh/2,d(h−1)+1] (exists for all sufficiently large h by PNT in the fixed reduced residue class). Then q is among 1,d+1,...,d(h−1)+1, occurs exactly once as a denominator divisible by q since 2q exceeds the largest entry, and q is larger than every fixed prime dividing c,d,d−1,b0,2. Also q<p in the stipulated short offsets h=O(log p/loglog p). Hence the rational harmonic sum of these reciprocals has exact q-adic valuation −1, also after multiplying by d or d(d−1). The normalized a/b0 rational is q-integral; thus the complete corrected phase
 w0=a/b0+dΣ_{i=0}^{h−1}1/(di+1) (lower), or
 w0=a/b0−d(d−1)Σ_{i=0}^{h−1}1/(di+1) (upper)
has v_q(w0)=−1.

Both exact anchor equations have form D N0=J p²+U p+D E with U/D=E w0, K=(N0−E)/p∈Z, where N0=T(-c u)^d and E=d^{dh} in lower case; N0=T v^d and E=c^d d^{dh} in upper case. In either case N0 is integer and E is q-unit. If J=0 exact K=E w0 has valuation−1, impossible for integer K. If R=4JDE−U²=0, completion gives
 N0/E=(1+p w0/2)².
Left has q-adic valuation≥0, right exactly−2 because p,q distinct odd primes and w0 valuation−1. Contradiction. Thus J,R nonzero without any exact small-prime valuation of Gauss trace T or prime-power assumption on d.

Consequently the original conditional rational ABC margin conditions
                 2θ+ρ<1,     d α+τ+ρ<3
exclude each actual nonzero-marker p² contact through h≤α log p/loglog p at the stated lower/upper anchors for every fixed split denominator d≥2, provided τ<1, |T|≤p^{τ+o(1)}, rad(T)≤p^{ρ+o(1)} and bounded denominator phase representative numerator≤p^θ. The original proof of these margin inequalities applies unchanged. The extra hypothesis τ<1 remains important for excluding bounded h in the nonzero-marker case. No other anchor positions claimed. All previous scopes including explicitly assumed rational ABC input unchanged.