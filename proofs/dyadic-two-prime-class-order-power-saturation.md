# Class of the prime above 2 and principal-ideal power saturation for fixed shifted dyadic parity kernels

AI-assisted partial result, 31 December 2026. Uses the classical Bilu–Hanrot–Voutier primitive divisor theorem and, in one fixed-square negative shift branch, S-integral Siegel. These are actual parity-kernel statements, not assertions of exact-once prime divisors or absence of all prime squares.

## Theorems

Fix positive odd integer c, write c=C s² with C positive squarefree, s odd.

(A) For every sufficiently large n, let 2^n−c=D y²>0, D positive squarefree. Set d=CD, K=Q(√−d), and let h be the order in Cl(K) of either of the two prime ideals above 2. Then
  h = n−2 if c is a square,
  h = 2(n−2) if c is not a square.
In particular, unconditionally and pointwise,
  √D log(2D) ≫_c n 2^{ω(D)},  D≫_c n²/log²(2n).
The genus factor yields the sharper inversion D≫_c n²4^{ω(D)}/(log(2n)+ω(D))². Hence every actual square divisor z² of 2^n−c has z≪_c 2^{n/2} log(2n)/n (and an improved bound with genus factor). This is an extreme-tail exclusion for arbitrary cofactor, not just near-square shape.

(B) For every sufficiently large n let 2^n+c=D y², same parity-kernel convention, set d=CD, K=Q(√d). Write h=ord[p_2] for either prime over 2, k=2(n−2)/h. Define β=((D y+s√d)/2)²/D, and choose its ideal's 2-prime p_2, a generator π>0 (selected real embedding) of p_2^h, and positive real fundamental unit ε>1 of K, either norm sign. Then β=π^k ε^t for some integer t, and
  gcd(k,t)=1 if c is nonsquare,
  gcd(k,t)=2 if c is square.
The gcd is independent of the choice of positive generator π of p_2^h, since changing π by ε^r changes t by −kr. In particular for nonsquare c, if K admits norm −1 unit, then k is odd, so h∤(n−2) and the product of ramified prime ideals over D is nonprincipal. There is no bound k=O(1) in the real case because a large k with coprime t can persist. Statement (B) is a structural primitive-exponent obstruction, not a generic kernel growth theorem.

## 1. Exact ideals for both signs

Use σ=−1 for (A), σ=+1 for (B): D y²=2^n+σ c, n≥3. Since c odd, gcd(D,c)=1 (their gcd divides 2^n); all D,y odd. Thus d=CD squarefree, σ d≡1 mod8 because D≡σ c mod8 and Cc=C²s²≡1 mod8. Field K=Q(√(σ d)) has odd discriminant σ d and 2 splits. For positive sign exclude D=1 or d=1 for sufficiently large n: D=1 gives y²=X+σ c, X=2^n; affine curve y²=X+σ c with XZ=1 has genus0 and removes two geometric points over X=0 and one over infinity, so S-integral Siegel over Z[1/2] gives finitely many such n. The negative sign already has d≡7 mod8 and d≥7, but D=1 finite by same argument or subsequent class bound.

Write n0=n−2 and Q=2^{n0}. The element
  α=(D y+s√(σ d))/2
is integral in O_K, norm DQ, trace D y odd. Its ideal factorization is (α)=a_D p_2^{n0}, where a_D is the product of ramified prime ideals over distinct rational primes q|D. Indeed at each such odd prime, numerator first term has valuation≥2, second term exactly1 in normalization where v_q(q)=2 (gcd(D,s)=1). Only 2 remains in its norm; exactly one prime over 2 divides α, since α and conjugate have odd trace (if both prime ideals divided α, then they would both divide conjugate too). Thus ideal exponents as stated; a_D²=(D), so [a_D]=−n0[p_2] and h|2n0.

Define β=α²/D. This is integral (ideal factorization (β)=p_2^{2n0}); direct expression also shows half-integral coordinates. Norm β=Q² and trace β=2Q+σ c. Choose π generator of p_2^h; trace π is odd since at one prime over2 π vanishes and its conjugate is a unit, so odd rational trace is nonzero. Its norm is ±2^h (positive for imaginary K). Put k=2n0/h. In imaginary case d≥7 so units ±1, β=±π^k. In real case choose π>0 and ε>1, then β=π^k ε^t, both embeddings β positive because α²/D. This proves the exponent representations without unproved class assumptions.

## 2. Primitive-divisor tool

Use BHV theorem: every Lucas or Lehmer term with index >30 has a primitive prime divisor. Reference Bilu, Hanrot and Voutier, *Existence of primitive divisors of Lucas and Lehmer numbers*, J. Reine Angew. Math. 539 (2001), 75–122, DOI https://doi.org/10.1515/crll.2001.080; primary repository https://oskar-bordeaux.fr/handle/20.500.12278/166397. Definitions and theorem also in Patel 2021, https://arxiv.org/abs/1910.07453, Section 2.

Whenever θ is an algebraic integer in K generating an ideal p_2^a for a>0, its trace is odd and norm a signed power of two, so (θ,barθ) is a Lucas pair: sum and product nonzero coprime integers, ratio not root of unity since nontrivial conjugate ideal difference. Suppose a Lucas term U_j=(θ^j−barθ^j)/(θ−barθ), or a sum θ^j+barθ^j, has square dividing c. For a difference, use primitive divisor of U_j when j>30; for a sum use primitive divisor of U_{2j}=U_j(θ^j+barθ^j) when 2j>30. Primitive q divides c (odd), is a unit at θ since norm power2, and avoids (θ−barθ)². In particular q∤d since θ−barθ=b√(σ d) with integral b. At a prime over q, ratio θ/barθ has order exactly j (or 2j for sum) by primitivity: if smaller divisor of index, the corresponding earlier rational integer Lucas number vanishes mod q, contradiction. For split q ratio lies F_q^×, order divides q−1; for inert q conjugation Frobenius, ratio norm1, order divides q+1. Hence j (or 2j)≤q+1. A weaker q²−1 bound would also suffice.

For an odd index g with θ having positive norm 2^{2a}, choose square roots ρ²=θ, μ²=barθ with product ±2^a as desired. Then ρ,μ integral; (ρ+μ)²=Trθ±2^{a+1} odd nonzero integer, coprime with product. Ratio not root of unity since square equals θ/barθ. Thus Lehmer pair, and odd-index Lehmer term L_g=(ρ^g−μ^g)/(ρ−μ) integer. If (ρ^g−μ^g)²=±c, then (ρ−μ)² L_g²=±c; primitive divisor q of L_g for g>30 has q|c and q avoids (ρ²−μ²)²=(θ−barθ)². At a prime over q in the extension, ratio ρ/μ order exactly g (any smaller divisor odd, gives previous odd Lehmer term zero); its square θ/barθ has same order since g odd. By previous finite-field order argument, g≤q+1. In both cases, indices are bounded solely by c; take K_c=2 max(30,P⁺(c)+1), with P⁺(1)=1, as a uniform bound on an entire power index of β below.

## 3. Negative shift imaginary field: exact order

β=δ π^k, δ=±1, Norm π=2^h.
If k=2j even, Norm π^j=Q. For δ=+1,
  (π^j−barπ^j)² = Tr β−2Q = −c.
For δ=−1,
  (π^j+barπ^j)² = −Tr β+2Q = c.
First forces d|c since difference is integer times √−d, hence D|s² and D=1 by gcd(D,c)=1, excluded for large n. Second requires c square, trace π^j=±s. In either case BHV gives k≤K_c by §2.
If k odd, h even. Choose ρ²=π, μ²=barπ with product +2^{h/2} for δ=+1 or −2^{h/2} for δ=−1. Then
  (ρ^k−μ^k)² = Tr(π^k)−2(ρμ)^k = −δ c.
Thus odd Lehmer index k bounded by K_c as well. We have h=2n0/k→∞.

Now eliminate large bounded exponents. For odd k>1 the integer L_k satisfies (ρ−μ)² L_k²=±c, so L_k² is a divisor of c and T²=(ρ−μ)² a fixed nonzero signed divisor along any subsequence. Put S=ρ+μ, Q0=ρμ=±2^{h/2}. Then S²=4Q0+T², and
  L_k=2^{1−k} Σ_{i=0}^{(k−1)/2} binom(k,2i+1)(4Q0+T²)^{(k−2i−1)/2}(T²)^i.
For fixed odd k>1 this polynomial in Q0 has positive degree (k−1)/2 and leading term k Q0^{(k−1)/2}. Thus unbounded as |Q0|→∞, contradiction. Since finitely many k,T² possibilities, all odd k>1 excluded eventually.

For even k=2j, only c=s², δ=−1 remains and Tr π^j=±s. Put A=Tr π (odd nonzero), Q1=Norm π=2^h. Trace sequence S_j(A,Q1) has integer recurrence S0=2,S1=A,S_j=A S_{j−1}−Q1 S_{j−2}. If j>1 odd, polynomial divisible by A, so A divides s and is bounded; leading term as polynomial in Q1 is (−1)^((j−1)/2) j A Q1^((j−1)/2), e.g. from binomial expansion using π−barπ with square A²−4Q1. Contradiction as h→∞ for fixed j. If j even, then (Tr π^{j/2})²=2^{1+h j/2}±s; generalized Ramanujan–Nagell has only finitely many solutions of this shape for fixed s, for instance apply S-integral Siegel over Z[1/2] to affine curve T²=X±s, XZ=1, genus 0 with ≥3 geometric missing points (two over X=0, one at infinity). Exponents tend to infinity, impossible. Hence j=1 and k=2.

For c square, C=1, a_D=(√−D) principal, so h|n0 excludes k=1. Thus eventually h=n0. For c nonsquare, even k sign− required c square, while even k sign+ required D=1; hence eventually k=1, h=2n0. This proves exact order (A).

Let H=|Cl(K)|. Gauss genus theorem gives |Cl(K)/2Cl(K)|=2^{ω(d)−1}. The image of cyclic subgroup generated by [p_2] has size≤2 in this elementary abelian 2-group; hence H/h≥2^{ω(d)−2}. Imaginary class formula (units ±1, discriminant −d) gives H=√d L(1,χ_{−d})/π≪√d log(2d), using periodic character partial sums to bound L by O(log(2d)). Combining h≫n and ω(d)≥ω(D) proves √D log(2D)≫_c n 2^{ω(D)}. The stated inversion follows by monotonicity of sqrt D log(2D), and D≤cofactor after any removed square.

## 4. Positive shift real field: primitive exponent pair

Let g=gcd(k,t)≥1 (gcd(k,0)=k), θ=π^{k/g} ε^{t/g}, integral since ε unit, and generates pure p_2 ideal. β=θ^g, Norm β=Q², Tr β=2Q+c. Norm θ is signed power of 2. For g even, g=2j, Norm θ^j is either +Q or −Q:
  Norm +Q ⇒ (θ^j−barθ^j)²=c;
  Norm −Q ⇒ (θ^j+barθ^j)²=c.
The first requires d|c because difference integer times √d; D=1, excluded. Second requires c=s², and j odd since Norm θ^j negative. In both branches BHV bounds g≤K_c. For odd g, Norm θ positive (β normpositive) and a power of 2 with even exponent because g|2n0 odd. Choose real square roots ρ,μ of θ,barθ both positive (θ,barθ positive) so product positive 2^{n0/g}. Then (ρ^g−μ^g)²=Tr β−2Q=c, Lehmer pair as above, g≤K_c.

For fixed odd g>1, Norm θ absolute tends to infinity as n→∞ (since g bounded). Exactly the polynomial expansion for L_g of §3, with fixed T² divisor c and Q0=ρμ→∞, contradicts L_g²|c. Thus odd g=1 eventual. Even g=2j requires square c and negative Norm θ^j, j odd. Trace θ^j=±s implies for j>1 its odd trace polynomial divisible by A=Trθ, hence A nonzero signed divisor of s. Leading term in signed Q1=Normθ grows unbounded as |Q1|→∞ for fixed j, contradiction. Hence j=1 and g=2. Thus if c nonsquare, g=1 eventual. If c square (C=1), then γ=α/√D=(y√D+s)/2 integral in O_K and its ideal pure p_2^{n0}, since (√D)=a_D; γ positive real embedding. Hence h|n0 and γ=π^{n0/h} ε^{t0}, β=γ² implies k,t even. Consequently g=2 eventual (both even rules out 1). Finally if c nonsquare and Norm ε=−1, even k would force t even by Norm β positive, contradictory g=1. So k odd, h∤n0, and [a_D] nontrivial. This is precisely (B); no argument bounds k when coprime to t.

S-integral conic finiteness references: Lang/Siegel general theorem, modern formulation with genus zero and at least 3 removed geometric points in Turchett's thesis §1.1 https://ricerca.mat.uniroma3.it/users/aturchet/files/PhD_Thesis-Turchet.pdf. Gauss genus theory and Dirichlet class formula are classical. All statements as derived for sufficiently large n, no claim of novelty over all existing generalized Pell/Ramanujan-Nagell literature. No fixed-shift squarefree-infinitude implication.
---

## Appendix: Odd-base extension of exact two-prime class-order and power saturation

Extension of the preceding theorem, 31 December 2026. Uses the identical classical BHV and S-integral Siegel arguments; no generic square-owner exclusion. All statements for fixed odd a≥3, positive c with gcd(a,c)=1. c need not be odd. No claim for mixed even bases (a factor2 and odd primes), because their class relation has fixed 2-ideal correction. Pure base 2^r covered by the preceding dyadic theorem with n replaced by rn.

Let σ=±1 and a^n+σ c = D y²>0, D positive squarefree. Write c=C s², C positive squarefree. Then gcd(Dy,c)=gcd(Dy,a)=1, so d=CD squarefree. Exclude D≤max(2,3) for sufficiently large n (in particular d>3): for each fixed D, equation D y²=X+σ c, X=a^n, with XZ=1 is a genus-zero affine curve with ≥3 geometric punctures (2 points above X=0 plus one infinity), so Siegel over Z[1/a] gives finitely many. This also excludes d=1 when σ=+1 and imaginary exceptional units when σ=−1.

Put K=Q(√(σ d)), α=D y+s√(σ d) (no /2), so Norm α=D a^n. Here all elements are integral, without congruence assumptions at 2. Let a_D be product of ramified prime ideals over q|D. At each q|D norm has exact rational exponent1 since q∤a, and q ramified in K, so α ideal has exponent1. If a has rational prime factors ℓ, all are odd, unramified since ℓ∤d, and trace α=2D y is ℓ-unit. Since ℓ divides norm α, ℓ cannot be inert (then α divisible by (ℓ), trace not unit). Exactly one of its two split primes p_ℓ divides α, because α+barα unit. Define oriented ideal
   I = ∏_{ℓ|a} p_ℓ^{v_ℓ(a)},   Norm I=a.
Then (α)=a_D I^n, a_D²=(D). Thus beta=α²/D integral with ideal I^{2n}, norm Q² for Q=a^n, trace 2Q+σ4c. Let h=ord[I], k=2n/h; h divides 2n. Choose generator π of I^h, positive real embedding if σ=+1. At each ℓ|a, exactly one of π,barπ vanishes mod oriented p_ℓ, so trace π coprime to a. Norm π=±a^h, positive imaginary; π/barπ not root of unity since asymmetric ideal valuations at every ℓ|a. Imaginary units ±1 once d>3; real units ±ε^t with ε>1 fundamental.

## Imaginary (negative shift) exact order
β=δπ^k, δ=±1. If k=2j even, Norm π^j=Q. δ=+ gives (π^j−barπ^j)²=−4c, so d|4c and D divides 4 by gcd(D,c)=1, hence D≤2 excluded. δ=− gives (π^j+barπ^j)²=4c, requiring c square, trace π^j=±2s. For odd k, h even, choose ρ²=π, μ²=barπ, product ±a^{h/2} according to δ. Then (ρ^k−μ^k)²=−δ4c.

BHV supplies primitive divisors only from fixed primes dividing 4c: Lucas difference at index j and sum at index 2j, Lehmer difference at odd k. All relevant pairs are Lucas/Lehmer because traces or squared sums are coprime with product a-power and ratio not root unity. For odd square-root pair the squared sum traceπ±2a^{h/2} remains coprime to a, nonzero since otherwise ratio=−1. Primitive q|4c avoids discriminant (π−barπ)², so q unramified (field discriminant divides minimal polynomial disc), q∤a, ratio π/barπ has order dividing q−1 split or q+1 inert. In Lehmer odd index k, ratio ρ/μ has order k and its square the same order. Thus exact same bound k≤2 max(30,P⁺(4c)+1).

As h→∞ with n, odd k≥3 forbidden by polynomial expansion of Lehmer L_k in product Q0=±a^{h/2} with fixed (ρ−μ)² dividing ±4c, leading term kQ0^{(k−1)/2}; L_k²|4c, contradiction. Even k sign−, c square, trace π^j=±2s. Odd j>1: A=traceπ divides ±2s and trace polynomial in Norm π leading term ±j A (a^h)^{(j−1)/2}, grows unbounded. Even j>1: trace π^{j/2}²=2 a^{h j/2}±2s, finitely many by punctured-conic S-integral Siegel over Z[1/(2a)] (X=2 a^{h j/2}). Thus j=1, k=2. For c square, a_D=(√−D) principal so h|n and k=1 impossible. For c nonsquare, even k impossible, hence k=1.
Conclusion for all large n:
   ord[I]=n for square c,
   ord[I]=2n for nonsquare c.
Since cyclic subgroup generated by [I] has image of size≤2 in genus quotient Cl(K)/2Cl(K), h_K/h≥2^{ω(D)−2}. Imaginary class formula gives h_K≪_c √D log(2D), hence
   √D log(2D) ≫_{a,c} n·2^{ω(D)}.
Thus pointwise arbitrary parity-kernel bound and extreme-tail exclusion for every fixed odd base (with c coprime base), not only dyadic. For prime-power a=q^r one can apply theorem directly to base q with exponent rn for exact single-prime ideal order rn or2rn.

## Real (positive shift) primitive exponent pair
β=π^k ε^t. Let g=gcd(k,t). θ=π^{k/g}ε^{t/g} integral, pure I-power ideal, β=θ^g. All pair primitivity properties as before. For odd g, Norm θ positive with even a-exponent so square-root Lehmer pair has product +a^{n/g}; (ρ^g−μ^g)^2=4c. For even g=2j, Norm θ^j=±Q. Positive case gives difference²=4c, D|4 impossible for large n; negative case gives sum²=4c, c square and j odd. BHV bounds g, and polynomial growth argument excludes odd g>1 or even j>1 as in preceding note (no even j in norm-negative case). Hence g=1 for nonsquare c, g≤2 for square c. For square c, γ=α/√D=y√D+s integral, pure I^n ideal since (√D)=a_D, β=γ², so both exponents even and g=2 exact. Nonsquare c and norm−1 fundamental unit ⇒ k odd, else norm β positive forces t even, contrary gcd=1. Thus h∤n and ramified ideal product [a_D] nontrivial in that case. No bound k=O(1) in real setting, because unit exponent t may coprime to large k.

This extension is entirely the same arithmetic mechanism with the product ideal I of all oriented base primes. The requisite BHV theorem, primitive q residue order argument and finite-index polynomial growth proof are in the preceding dyadic theorem. No priority claim or fixed-shift closure.