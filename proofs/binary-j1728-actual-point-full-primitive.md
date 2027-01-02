# Actual j=1728 point globally primitive modulo torsion at every fixed binary exponential row

2 January 2027, 08:00 pass. A second CM family parallel to the fully audited Mordell j=0 companion proofs. It covers arbitrary distinct fixed positive bases and coefficients, no ratio or parity-kernel support restriction, and gives rank-one exact local saturation at actual repeated primes. Does not claim a new Kummer class tower or unrestricted squarefreeness.

Fix integers b>d≥1, a>0,c≠0. Write literal u_n=a b^n+c d^n=T y²>0, T positive squarefree. Set n=4J+r, 0≤r<4, D=a b^r,C=c d^r,R=(b/d)^J,Z=y/d^(2J). Then T Z²=D R⁴+C. Let K=DC fixed per color. On the genuine rational curve
  E_T:y²=x³+K T² x
the actual point is Q=(D T R²,D T² R Z). This is an exact identity. There is always rational 2-torsion τ0=(0,0), and the reciprocal x-coordinate is C T/R², since x(Q+τ0)=K T²/x(Q); the reciprocal point differs by sign of y at most from Q+τ0. We prove Q primitive in E_T(Q) modulo torsion for every sufficiently large literal row, including arbitrary composite T and all erased-owner profiles.

## 1. Eventual torsion is 2-primary of exponent2, and normalized heights

Over Q(sqrt T), normalize to fixed E:y²=x³+Kx by x↦x/T and y↦y/T^(3/2). This isomorphism preserves canonical height. If b0=b/gcd(b,d), d0=d/gcd(b,d), then x(Q)/T=D(b0/d0)^(2J) has height 2J log b0+O_fixed(1). Thus hat h(Q)=J log b0+O(1) by fixed-curve comparison. For any P rational the same comparison gives hat h(P)=h(x(P)/T)/2+O_fixed(1).

The rational torsion eventually has exponent2. Indeed after normalization to fixed E its points have degree≤2 and canonical height0, hence form a finite set by Northcott and fixed E height comparison. If sqrt T∉Q and a normalized torsion point is not 2-torsion, it is negated by the involution of Q(sqrt T)/Q and therefore generates that specific quadratic field, so only finitely many squarefree T can produce such points. T=1 adds one case. Each fixed T occurs only finitely often in the actual sequence by Siegel's S-integral point theorem on the fixed curve E_T with coordinates of Q having denominators supported on primes of d and unbounded distinct x. Thus for large J rational torsion lies in E_T[2]. It consists of τ0 and possibly two more nonzero points (when −K is an integer square).

To prove free primitivity it suffices to exclude Q+τ=[ℓ]P for any prime ℓ and any actual rational 2-torsion τ, including O (minus equals plus). Suppose such equality.

## 2. Outside a finite fixed set of divisor primes, local torsion-coset depth forces height

At a rational q|b0 let e_q=v_q b0>0. As in the binary Mordell proof, T/C is a q-local square for all large J since T Z²/C=1+(D/C)R⁴ is deep. Its square root has fixed valuation (v_q(T) is fixed by parity of v_q C). The model E_T is the fixed local curve with coefficient K C² scaled by sqrt(T/C), with fixed valuation shift. Transport a sufficiently deep formal subgroup of that fixed local model; its finite quotient order is independent of J. Doing this at all q|b0 and four colors gives a finite set S0 of rational primes containing2, b0 and all prime divisors of the finite quotient orders. For any ℓ outside S0, multiplication by ℓ is an automorphism of the full local group, isometric on the chosen formal subgroup and invertible on the 2-torsion.

The actual x(Q+τ0)=C T/R² has valuation −2J e_q+O_fixed(1) at q|b0, so Q+τ0 lies in the transported deep formal subgroup with exact parameter depth J e_q+O_fixed(1). Thus Q+τ is a translate of this SAME formal point by σ=τ+τ0, which is rational 2-torsion or O. Since ℓ is odd and inverts the formal group, the unique local preimage is P=σ+R_q with formal R_q of exactly the same parameter depth. Consequently the globally rational point P−σ has x-valuation −2J e_q+O_fixed(1) at every q|b0. Its normalized rational x-coordinate has denominator log-height ≥2J log b0−O_fixed(1). Torsion translation preserves canonical height, so
  hat h(P)=hat h(P−σ)≥J log b0−O_fixed(1).
But hat h(Q+τ)=hat h(Q)=J log b0+O_fixed(1), and ℓ²hat h(P)=hat h(Q), contradiction uniformly for all ℓ∉S0 for large J.

## 3. Every fixed exceptional divisor prime via fixed S-unit fibers after Möbius torsion translation

Fix ℓ∈S0 and a color r. On normalized E:y²=x³+Kx, the x-coordinate map [ℓ] is its Lattès rational map L_ℓ(v) of degree ℓ². Normalized rational x-coordinates v=x(P)/T are in Q. Translation by normalized 2-torsion τ acts on x by a fixed involutory Möbius map f_τ (identity for O). Explicitly if root ρ of x³+Kx corresponds to nonzero 2-torsion, then x-translation is f_ρ(v)=ρ+(3ρ²+K)/(v−ρ), with nonzero numerator constant since curve nonsingular. The rational normalized roots (0 or ±sqrt(−K) where rational) are fixed across T. Thus Q+τ=[ℓ]P implies
  g(v):=f_τ(L_ℓ(v))=D R²,
a rational S-unit in the fixed prime support of a,b,c,d. The target may not be an integer; no integrality assumption on v required.

The rational map g of degree ℓ²≥4 has at least three distinct geometric points in its divisor of zeros and poles; in fact at least four. To justify: multiplication [ℓ] on a smooth elliptic curve is unramified in characteristic zero, and the double cover x:E→P1 has ramification index either1 or2. The induced Lattès map satisfies e_x(P) e_L(x(P))= e_x([ℓ]P), so its ramification indices are at most2; postcomposition by Möbius f_τ leaves them unchanged. Thus above each of the two distinct values0 and∞, at least ceil(ℓ²/2) distinct points occur, disjoint. For ℓ=2 this already gives >=4. Choose any three distinct points α,β,γ in this zero/pole divisor (allowing infinity); all in a fixed splitting field L.

Enlarge the fixed rational prime set S to contain all bad reduction primes of g's homogeneous numerator/denominator, and all primes where those divisor points collide or their chosen projective coordinates lose integrality (a fixed finite set). For each prime ideal outside S, the reduction of v∈P1(L) must avoid all reduced zeros/poles of g, since g(v) is a nonzero S-unit. Indeed the rational map has good reduction, numerator and denominator have disjoint zero sets and a point reducing to a zero or pole would give nonzero valuation of g(v). Let w be the fixed cross-ratio map sending α to0, β to∞, and γ to1, evaluated at v. At every prime outside S its value and 1−w are units, since their zero/pole supports are those forbidden points and the fixed cross ratio has good reduction after enlarging S further. Both are nonzero. The fixed two-variable S-unit equation w+(1−w)=1 over L has finitely many solutions, by Evertse–Schlickewei–Schmidt. Therefore finitely many v, hence finitely many possible target x=D R². Since R grows, all large J excluded. This holds for every fixed ℓ, color and at most four torsion choices. Combining with §2 proves full free primitivity of Q (and of reciprocal Q+τ0) for all sufficiently large actual rows.

## 4. Exact rank-one local owner-depth saturation

Let p≥5 be any actual repeated rational prime of u_n outside fixed abcd, with h=v_p(u_n)≥2 and e=floor(h/2). The rational x(Q) valuation is 0 if h even or1 if odd, and y valuation is e or e+2, respectively; curve coefficient K T² has valuation 0 or2. Since (D R⁴+C) has literal valuation h at such p, (D R⁴−C) is a p-unit. The exact duplication formula on j=1728 curve
  x(2Q)=(x(Q)^2−K T²)^2/(4 y(Q)^2)
gives valuation −2e, because x(Q)^2−K T²=D T²(D R⁴−C). Thus [2]Q lies in the p-formal group H with exact parameter/log depth e; Q itself not in H.

If rank E_T(Q)=1 then Q is a free generator by primitivity modulo torsion. Rational torsion eventually exponent2, and for any rational point R' in H, write R'=a0 Q+τ. Doubling kills torsion, so log(2R')=a0 log(2Q) has valuation≥e, and p≠2. Conversely 2Q in H has log depth e and its integer multiples' closure fills p^e Z_p. The formal rational closure is thus exactly p^e Z_p, index p^(e−1) in pZ_p, independent of erased profile or owner height. The reciprocal point gives the same closure (torsion translate).

This is a uniform second-CM free-primitive theorem for all fixed binary sequences and their fixed shifts, with exact rank-one local owner-depth detector at good exterior primes. No assertion of full squarefree or m-power-free infinitude. It is independent of the j=0 rank and does not assume the two curves have related Mordell ranks.