# Dyadic coordinate divisor and odd-part angular exclusion for actual +3 square owners

31 December 2026. Direct elementary arithmetic restriction, distinct from owner-field indices and purely archimedean angle tests. It excludes a structured cone of actual large square owners in both parities; it does not exclude arbitrary singleton square owners or prove squarefree infinitude.

## 1. Exact principalization and dyadic bound at depth two

Let p>3 and p²|2^n+3. Put d=3,X=2^{n/2} if n even, d=6,X=2^{(n+1)/2} if n odd; X=2^m. Let s=√−d, η=X+s. Exactly one oriented prime ideal P above p divides η to at least depth2, as p∤2d and conjugate difference is 2s. Use the principalization of the published dyadic-plus3-pointwise-owner-angle-depth.md: in d=3 choose generator ρ∈Z[s] of P of norm p, by unit rotation in Eisenstein field modulo2; in d=6 choose generator of P if principal, otherwise P P2 where P2 is ramified nonprincipal norm-two ideal. Thus
   ρ² Γ=h_0 η,   Nρ=κ p,
with (κ,h_0)=(1,1) in principal case, (2,2) in nonprincipal odd case; Γ∈Z[s]. In nonprincipal odd case P² P2²=(ρ²), so 2η divisible by ρ². No squarefree cofactor assumption or ordinariness hypothesis.

Choose any λ∈Z[s] of ODD norm L=Nλ, and put
   ρ barλ=A+B s,   (A+B s)²=U+V s,
   λ² Γ=J+I s,   C=h_0 L².
Then exact identities are
   U=A²−d B², V=2AB,
   U I+V J=C,    U J−d V I=C X,
   A²+d B²=κ p L.
The bound |J|≤|λ|²|Γ|≪ L X/p follows by norms. If A or B zero, p≤dL hence no nontrivial high owner case. Assume A,B both nonzero; define r=max(v₂(A),v₂(B)). If p≤L^3 the desired final angle bound will already be trivial. Otherwise |A|,|B|≪√(pL), L<p^(1/3), p≤CX by original square divisor bound; hence r≤(2/3)m+O(1), in particular m>r+2 for large n.

Even parity d=3, κ=1: A,B have opposite parity because L and p odd. Then U odd, v₂(V)=r+1, and C odd. The real equation forces J≡0 mod 2^(r+1) since X divisible by this modulus. Furthermore J≠0: otherwise C=UI, CX=−d V I and division gives X=−dV/U, with v₂=r+1<m. Thus
   p 2^r ≪ X L.                                            (1)

Odd parity d=6, κ=1: A odd from odd norm, B arbitrary; U odd, v₂(V)=r+1, r=v₂(B)≥0, C odd. The real equation yields J divisible by 2^(r+2), which is nonzero for the same ratio reason (v₂(−dV/U)=r+2<m). Hence (1) again.

Odd parity d=6, κ=2: norm has exact dyadic valuation1, forcing A even and B odd. Then v₂(U)=1 since A² divisible4 and 6B²≡2 mod4, v₂(V)=r+1. Also v₂(C)=1. Divide real equation by2 to get (U/2)J−(dV/2)I=(C/2)X; the first coefficient is odd and the second has valuation r+1. Thus J divisible by 2^(r+1), nonzero by same division ratio check v₂(−dV/U)=r+1<m. Again (1).

Consequently in every parity, after any odd-norm rotation in the nontrivial range p>L^3, an actual square owner cannot have a rotated owner coordinate with dyadic part larger than a constant times XL/p. The exact equality case is excluded by the dyadic valuation of X, independent of the cofactor and other prime factors. For λ=1 this says 2^r≪X/p, i.e. r≤log₂(X/p)+O(1). This is a dyadic angle condition, not a bound on the absolute angle alone.

## 2. Combined small odd-part exclusion

Let E be the coordinate among A,B attaining r (if both odd, choose the smaller), and B_odd=|E|/2^r its positive odd part. If E is smaller absolute coordinate up to fixed comparability, use the previously published owner angular inequality at depth2 (equation (1) of dyadic-plus3-pointwise-owner-angle-depth.md):
   p≪ max(|λ|^6,(|E|³X)^(1/2)).
That theorem permits min(|A|,|B|) by the fixed rotation by s, with only fixed constants. In the nontrivial branch p≫L^3, combine |E|≤B_odd·XL/p from (1):
   p^5≪ B_odd³ X^4 L³.
If E is the larger coordinate, then |E|≫√(pL), and (1) gives
   p^(3/2)≪ B_odd X√L.
This is no weaker than the previous combined bound, since its RHS after taking the power 2/3 differs from B_odd^(3/5) X^(4/5) L^(3/5) by a factor B_odd^(1/15) X^(−2/15) L^(−4/15) bounded absolutely (B_odd≤|E|≪√(pL)≪√(XL), X,L≥1).

Thus uniformly at every actual square owner, for every odd-norm rotation λ and the odd part of its largest-dyadic-valuation coordinate,
   p≪ max{ L³, B_odd^(3/5) X^(4/5) L^(3/5) }.              (2)
Constants absolute for +3. In particular for bounded λ if this coordinate has odd part p^o(1) (e.g. is a power of two times bounded odd integer), then p≤X^(4/5+o(1))=2^((2/5+o(1))n), excluding all larger actual square owners in that cone. More generally if |λ|≤p^γ and B_odd≤p^β with 3β+6γ<1, (2) excludes p≫X^{4/(5−3β−6γ)}, which is strictly below X (trivial square-root scale). No angular smallness of the even coordinate is assumed: it may have full size √p. When the even coordinate has this full size and odd part p^o(1), the direct bound actually improves to p≤X^(2/3+o(1)).

The earlier angular inequalities alone require small absolute coordinate; this combined restriction instead needs small ODD PART of a rotated coordinate, even when the dyadic part is large. The exact dyadic congruence is elementary. No claim is made that arbitrary actual owner generators possess these short dyadic-smooth rotations; generic large-odd-part singleton owners remain untreated.

## Actual square owners and smooth coordinate divisors synchronized with dyadic exponents

31 December 2026. Elementary arithmetic extension of the owner-coordinate dyadic-depth exclusion. It covers certain large ordinary or nonordinary square divisors whose rotated norm-generator coordinates have large divisors synchronized with 2^m±1, including odd smooth factors. No unrestricted singleton exclusion.

Use the exact both-parity setup of the previous dyadic-coordinate note: d=3,X=2^{n/2} or d=6,X=2^{(n+1)/2}; p>3 actual p²|2^n+3=M; ρ²Γ=h_0(X+s), Nρ=κp, s=√−d; odd-norm rotation λ, L=Nλ, ρ barλ=A+B s, U+Vs=(A+Bs)², J+Is=λ²Γ, C=h_0 L². Then
  UI+VJ=C, UJ−dVI=CX,
  U=A²−dB², V=2AB, U²+dV²=(κpL)²,
  |J|+|I|≪ XL/p,
and subtracting X times the first identity from the second yields the exact relation
  U(J−XI)=V(XJ+dI).                                      (1)

## 1. Divisors of the rotated generator coordinate product

Let D be any odd positive divisor of V with gcd(D,U)=1 and X≡ε mod D, ε=±1. Equation (1) gives D|(J−ε I). This difference is nonzero: if J=ε I then N(J+Is)=(1+d)I². But the actual norm is a rational square multiplier times M in even parity, or times 2M in odd parity. In even parity d=3, the purported norm 4I² is square, implying M square, impossible since M≡3 mod8 for n≥3. In odd parity d=6, the norm 7I² has even 2-adic valuation, while the norm of λ²Γ has odd valuation (2M times rational square), impossible. Hence
   p D ≪ XL.                                             (2)
This applies in particular to any D dividing a chosen coordinate A or B, coprime to 2dκpL, and dividing X−ε. The norm identity A²+dB²=κpL assures gcd(D,U)=1 in that case.

Let E be either chosen nonzero coordinate A or B, D as above dividing E, and B_rem=|E|/D. The previous archimedean angle bound at depth two, p≪max(L³,(min(|A|,|B|)³ X)^(1/2)), combined with (2), gives
   p≪ max{L³, B_rem^(3/5) L^(3/5) X^(4/5)}.              (3)
Indeed p²≪|E|³X even if E not the smaller coordinate (enlarging the RHS valid), and |E|≤B_rem XL/p. For bounded λ and B_rem=p^o(1), this excludes p>2^((2/5+ε)n). If E is comparable to full generator size √(pL), the direct bound improves to p≪(B_rem X√L)^(2/3). These bounds include odd smooth parts of an owner generator: choose the exponent m so it is divisible by ord_{ell^r}(2) for a desired smooth modulus. Then every divisor of that modulus in either coordinate, avoiding the indicated bad support, may serve as D in (2)–(3). No assumption that arbitrary owners have such synchronized coordinates.

## 2. Divisors of the POWERED coordinate U or V

Let D odd divide U, gcd(D,dV)=1, and X≡ε mod D. By (1), D|(ε J+d I), equivalently D|(J+ε d I). This is also nonzero: equality gives norm d(d+1) I², whose squareclass is 3 for d=3 (since d(d+1)=12), or 42 for d=6. At the prime 3, actual norm has even valuation (M coprime3, at most rational square multipliers), whereas these purported norms have odd valuation. Thus pD≪XL again. In particular with bounded rotation and D a divisor of powered real coordinate U such that D≥p^{1−o(1)} and D|X−ε, one gets p≤X^{1/2+o(1)}=2^((1/4+o(1))n), an exclusion stronger than the original-generator smooth coordinate cone. This powered-coordinate condition requires synchronization of a large part of a number of size p rather than √p. The same argument from (1) yields a bound for a large synchronized divisor of V by §1. If U or V is zero, p≤O(L), already nontrivial only in the small-p range.

More general fixed rational phase: if D divides bX−a for coprime fixed integers a,b (b≠0) and D|V, gcd(D,U)=1, then D|(bJ−aI). Equality would force J:I=a:b and physical parity kernel of M equal to fixed squareclass of a²+d b² (adjusting factor2 for odd parity); fixed parity kernel occurs only finitely often in n by the known effective fixed-norm bounds. Thus eventually pD≪(|a|+|b|) XL for every such modulus. If D|U, gcd(D,V)=1, replace form by aJ+bd I; same proof with fixed squareclass d²b²+d a². Neither conclusion is uniform over growing a,b unless their exceptional squareclasses are separately excluded.

## Scope

The congruence (1) is exact at actual p² owners, and the nonzero proofs for phases ±1 use only physical norm parity, not an assumed squarefree cofactor. The results provide arithmetic exclusions for synchronized smooth divisors of owner coordinates, even when absolute angular size is generic. At polynomial-sized p compared with exponent n they do not give a useful threshold because X exponential; at the extreme exponential owner scale they rule out the listed cones. No proof that arbitrary actual square owners fall in these cones, and no fixed-shift squarefree infinitude claim.