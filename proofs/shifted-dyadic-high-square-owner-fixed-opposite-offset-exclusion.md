# Full opposite-bank exclusion for high actual squareowners of fixed +3 odd powers

1 January 2027. This is the fixed +3 analogue of the [Fermat opposite-bank effective-subspace theorem](dyadic-high-square-owner-full-opposite-bank-effective-subspace.md). Uses the named independently kernel-checked EffectiveSubspace input (not ABC), no rank/native assumption. The present proof is not itself Lean-formalized.

**Theorem.** There is an absolute δ>0 such that for all sufficiently large integers m, put x=2^m. For every odd prime p with actual p²|2x²+3 (the fixed +3 row 2^(2m+1)+3) and p>=x^(1/2−δ), no odd prime q|x²−1 satisfies q≡±1 modp. Thus at these genuinely high squareowners, the entire opposite congruent prime bank of 2^(2m)−1 is absent. This does not assert existence of an opposite killer or exclude the original squareowner.

## 1. Exact +3 carry

Suppose an actual pair exists. Choose ε,χ∈{±1} with q|x+ε and q≡χ modp. Set q=kp+χ, k>=2 even (q,p odd and q positive prime), t=(x+ε)/q positive odd, y0=χt−ε. Then x=y0+kpt and
  u=(2y0²+3)/p ∈Z_{>0},
since p² divides 2x²+3. Put T=2εt−5χ. Direct expansion gives 2pu=T²+6χT+15. Moreover 2t y0=2χt²−2εt≡2εt−5χ=T modp because 2y0²+3=2t²−4χεt+5≡0. Dividing the actual square contact by p yields u+4k t y0≡0 modp, hence
  L=(u+2kT)/p ∈Z.
The exact carry identity is
  Lp²=4εx+2t²−8χεt−10χq+19.
It is odd, hence L odd and nonzero. From 2y0²+3>=p we have t>=sqrt((p−3)/2)−1, so q<= (x+1)/[sqrt((p−3)/2)−1]. Also q>=2p−1 bounds t<= (x+1)/(2p−1). Consequently p²<<x for any such pair with p→∞: if p²/x→∞ on a subsequence, divide the exact carry by p² and all right-side terms tend to zero (x/p², t²/p²<<x²/p⁴, t/p², q/p²<<x/p^(5/2), constant). Contradicts |L|>=1.

It suffices to rule out any infinite sequence of such pairs with m→∞ and p²=x^(1+o(1)). If the theorem failed for every δ, take δ→0 and arbitrarily large counterexamples; the preceding bound supplies this asymptotic. Now assume it, all o(1) refer to sequence. Then t<=p^(1+o(1)), q<=p^(3/2+o(1)), and the exact carry gives 1<=|L|=p^o(1).

## 2. Subpower coindex by alternating Vieta exchange

Two exact equations:
  2pu=T²+6χT+15,   Lp=2kT+u.
Their conic 2u²+4kTu=L(T²+6χT+15) permits Vieta reflections
  T'=4ku/L−6χ−T,  u'=−2kT'−u,
with root products TT'=(15L−2u²)/L and uu'=−L((T')²+6χT'+15)/2. Iterate from T_0=T,u_0=u. Since only division by fixed-for-a-pair nonzero integer L occurs in the reflections, L^sT_s,L^su_s are integers. Set a_0=p, a_{2s+1}=(-L)^s T_s, a_{2s+2}=(-L)^s u_s. Then a_{j−1}a_{j+1}=F_j(a_j), where for odd j=2s+1 (including j=1)
  F_j(Z)=(Z²+6χ(-L)^s Z+15(-L)^{2s})/2,
and for even j=2s+2
  F_j(Z)=2Z²−15L(-L)^{2s}.
These follow by scaling the root products (and initial 2pu) exactly. Odd quadratic discriminant is negative; even polynomial has no rational zero because if L<0 its constant positive, and if L>0 a rational solution of 2Z²=15L(-L)^{2s} is impossible by 2-adic valuation parity (L odd). Hence all alternating a_j are nonzero integers once p large (T nonzero as t→∞).

Suppose k>=p^η on a subsequence for fixed η>0. Since q>=kp−1 and x=p^{2+o}, we have |T|<=p^(1−η+o) and |T|>=p^(1/2+o). Pick fixed integer J>1/η. At all fixed j<=J+1, polynomial coefficients are p^o because |L|=p^o, leading coefficients fixed nonzero. All log|a_j|/logp nonnegative and bounded (induction via recurrence and denominator >=1). Pass to subsequence with limits α_j, α_0=1, 1/2<=α_1<=1−η. A first zero α_j for j>=2 with α_{j−1}>0 would produce |a_{j+1}|<=p^{−α_{j−1}+o}→0, impossible integer nonzero. Otherwise leading square dominates for α_j>0, yielding α_{j+1}=2α_j−α_{j−1} at each fixed step, so α_J=1+J(α_1−1)<0, impossible. Hence k=p^o. Put H=max(2,k,|L|), logH=o(logp).

## 3. Exact quartic and first-order algebraic approximation

Set w=T+2kp+3χ. Multiplying Lp=2kT+u by 2p and using first equation gives exact
  w²=(4k²+2L)p²+12χkp−6.
Also εx=q(T+5χ)/2−1, and q=kp+χ, so
  2εx=q w−2k²p².
Therefore
  (2εx+2k²p²)²=(kp+χ)²[(4k²+2L)p²+12χkp−6].                 (Q)
Let a=1 if m even and a=2 if m odd, y=2^floor(m/2), so x=a y². Put d=sqrt(4k²+2L), positive real eventually: 4k²+2L is a nonzero even integer (L odd), and if negative then w²<0 for large p since H=p^o. For σ=sign(w) we have by Taylor expansion
  w=σ(dp+6χk/d+O(H^C/p)),
uniformly for absolute C (d>=1 and coefficient heights/magnitudes polynomial in H). Thus
  x=A0 p²+B0 p+O(H^C),
  A0=(ε/2)(σkd−2k²), B0=(εσχ/2)(d+6k²/d).
A0 nonzero because L≠0, and |A0|>=H^(−C) (use d−2k=2L/(d+2k), or negative σ directly). Since x>0 and H=p^o, A0>0. Set α=sqrt(A0/a)>0 and β=B0/(2aα). Then
  |y−αp−β|<<H^C/p.                                      (A)
Algebraic degrees bounded, log heights O(logH). In fact 4a²α⁴+8aεk²α²−2k²L=0, and for Z=2aα the monic integral polynomial is
  G(Z)=Z⁴+8aεk² Z²−8a²k²L.
It has distinct roots, since L≠0, k≠0 and 2k²+L≠0 (L odd). Its splitting field K contains α and β (d=σ(2aεα²+2k²)/k, β rational in α,d), is Galois degree D<=24, and log|disc K|=O(logH). As in the audited Fermat proof, choose bounded integral coefficients combining four roots to separate distinct embeddings (each pair excludes a hyperplane, fixed finite count); resulting primitive integral element's conjugates have magnitude H^C, and its nonzero polynomial discriminant bounds field discriminant. Thus coefficients and field heights obey the same uniform smallness.

## 4. Named EffectiveSubspace and rational descent

Use exact statement independently verified by Sutherland, primary https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean lines 19–36,46–66, verification https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/ lines88–107. Same theorem and application as the audited Fermat opposite-bank theorem: for X_vec=(y,p,1), r=3,n=1, coefficient list coordinate forms and all Galois conjugates of y−αp−β, with R<=27,h_L=O(logH). At each embedding τ archimedean select τ^(-1)-conjugate of this linear form and coordinate forms p,1; valid independent frames. By (A), normalized product at archimedean places (multiplicities) <=p^(−3D+o(1)). At all finite places above2 select three coordinate forms; normalized product equals y^(−D)=p^(−D+o(1)), since p odd and y fixed dyadic integer. Total p^(−4D+o(1)), stronger than required exp(−(3+1/2) D h(X_vec)), h(X_vec)=logp+o(logp). The height threshold holds because h_L,log|disc K|=O(logH)=o(logp) and finite-place norm log sum <=Dlog2, all constants bounded (r,n,D,R fixed ranges).

Thus theorem gives nonzero K-linear relation c1 y+c2 p+c3=0 of projective log height O(1+logH). Normalize by a nonzero coefficient, trace to Q preserving a nonzero coefficient D, clear denominators: obtain nonzero integer relation
  b1 y+b2 p+b3=0,  max|b_i|<=H^C=p^o.
Both b1,b2 nonzero eventually since y,p both p^(1+o).

## 5. Exact nonidentity contradiction

Substitute y=−(b2p+b3)/b1 and x=a y² into (Q), clear b1^4. This yields integer polynomial of degree <=4 in p:
 P(Z)=[2εa(b2 Z+b3)²+2 k² b1² Z²]²
      −b1^4 (k Z+χ)²[(4k²+2L) Z²+12χk Z−6].
Its coefficients have magnitude H^C=p^o. It is not the zero polynomial: otherwise the last quadratic would be a square in Q(Z) since every other factor is a square, but it has nonzero leading coefficient and discriminant 48(5k²+L) nonzero (L odd, k even), hence distinct roots and no rational-function square. Equation (Q) asserts P(p)=0, impossible by Cauchy's root bound p<=1+max|coeff|=p^o. This contradiction proves no sequence p²=x^(1+o), hence the stated positive δ.

## Scope

A direct fixed +3 actual owner restriction: high p at exponent n=2m+1 (p>=2^((1/2−δ)m), roughly N^(1/4−δ/2)) cannot have any opposite congruent q|2^(2m)−1. This uses named checked EffectiveSubspace, no generic p² rarity/first-hit count. It does not show such q must exist, and no fixed-shift squarefree-infinitude result. The whole derivation remains human/agent-readable math, not itself Lean checked.


## Part II: Fixed-offset opposite congruence exclusion for arbitrary odd shifts

1 January 2027. Generalization of Part I's fixed +3 opposite-bank theorem, using the same named independently checked EffectiveSubspace statement. For any fixed positive odd C and fixed odd nonzero b, there exists δ(C,b)>0 such that for all sufficiently large m, if x=2^m and p is an odd prime with
  p²|2 x²+C,    p>=x^(1/2−δ),
then no odd prime q|x+b has q≡±1 modp. In particular every positive odd shift at every sufficiently high actual squareowner of its odd-exponent rows 2^(2m+1)+C satisfies this exclusion. The same holds with 2 replaced by any fixed positive integer a having v_2(a) odd. It also holds for a=1,C=3 whenever b is odd and b²≠1 mod32, in particular b=3 or −3: thus high actual squareowners of even +3 rows 2^(2m)+3 exclude the entire opposite-congruent bank q|2^(2m)−9.

No assertion that a q must exist, nor generic p² rarity. Prior rigorous subspace input, present derivation not itself formally checked.

## 1. General fixed-offset carry

Let fixed a,C,b be in one of the stated cases, K0=a b²>0 and S=K0+C. Suppose such pair exists, write q=kp+χ, χ=±1, k>=2 even, t=(x+b)/q positive odd for large x. Then x=kpt+y0 with y0=χt−b. Define
  u=(a y0²+C)/p ∈Z_{>0},   T=a b t−χ S.
Indeed p²|a x²+C implies p|a y0²+C. Direct algebra gives
  K0 p u = T²+2χ C T+C S.
And a t y0=aχt²−a b t≡a b t−χS=T modp since a t²−2aχ b t+S≡0. From the full square contact divided by p, u+2k a t y0≡0 modp, hence
  L=(u+2kT)/p ∈Z.
The exact carry
  Lp²=2ab x+a t²−4aχ b t−2χ S q+5K0+3C
follows substituting kp=q−χ and qt=x+b. Since a y0²+C is odd (y0 even,C odd), u and L are odd, so L nonzero. The estimates t>=sqrt((p−C)/a)−|b| and q>=2p−1 give q<<_{a,b,C}x/sqrt p and t<<x/p. Exactly as previous note, dividing carry by p² rules out any subsequence p²/x→∞, hence p²<<x.

If no positive δ works, then a sequence of counterexamples has p²=x^(1+o(1)), and all o(1) refer to this sequence. Carry yields |L|=p^o (since t<=p^(1+o),q<=p^(3/2+o)).
 
## 2. Alternating exchange is nonvanishing

Exact conic
  K0 u²+2K0 kTu=L(T²+2χ C T+C S)
allows reflections T'=2K0ku/L−2χC−T, u'=−2kT'−u; root products TT'=(C S L−K0 u²)/L, uu'=−L(T'^2+2χ C T'+C S)/K0. Iterating from T_0=T,u_0=u, scale `a_0=p, a_{2s+1}=(-L)^s T_s, a_{2s+2}=(-L)^s u_s`. All integral since each step divides by only L in T', other reflection integral. Exchange products a_{j−1}a_{j+1}=F_j(a_j):
 - odd j=2s+1: F_j(Z)=[Z²+2χ C(-L)^s Z+C S(-L)^{2s}]/K0;
 - even j=2s+2: F_j(Z)=K0 Z²−C S L(-L)^{2s}.
Odd quadratics have negative discriminant proportional to −4 C K0. Even polynomials cannot have rational zeros in either case:
 * if v_2(a) odd then v_2(K0) odd because b odd, while C,S,L all odd; K0 Z²=C S L(-L)^{2s} has inconsistent valuation parity.
 * if a=1,C=3,b odd with b²≠1 mod32, then K0=b² and S=b²+3 with v2(S)=2. Since x≡0 mod8, t odd, b odd, q odd, S≡4 mod8, the exact carry gives Lp²≡1−4χbt−8χq+5+9≡3 mod8, hence L≡3 mod8. Dividing a supposed even-root equation by (2(-L)^s)² shows the odd integer 3(S/4)L must be rational square. Its residue mod8 equals S/4 mod8 in {3,5,7} because b² mod32∈{9,17,25}; impossible. Negative values would already fail being real square. Thus no even polynomial vanishes.

Starting values nonzero (|T| grows with t), so all exchange integers nonzero. The same fixed-depth growth argument as validated 8263b gives k=p^o: if k>=p^η, then |T| between p^(1/2+o) and p^(1−η+o); choose J>1/η, coefficients for fixed j subpower (L=p^o), integers nonzero give growth limits α_j>=0. A first zero would force the next integer to 0; otherwise α_{j+1}=2α_j−α_{j−1}, α0=1, α1<=1−η, contradict α_J>=0. Set H=max(2,k,|L|)=p^o. No sign restriction on L.

## 3. Quartic and bounded-degree moving approximation

Set w=T+K0 kp+χ C. Exact completing square in the two carry equations gives
  w²=(K0² k²+K0 L)p²+2χ C K0 k p−C K0.
Also ab x=q(T+χS)−K0, since q t=x+b; substituting w and q yields
  ab x=q w−K0 k²p².
Thus exact quartic
  (ab x+K0 k²p²)²=(kp+χ)²[(K0²k²+K0 L)p²+2χ C K0 k p−C K0]. (Q)

K0 k²+L is odd (k even,L odd), hence nonzero. d=sqrt(K0²k²+K0 L)>0 eventually, because negative leading term incompatible w² as H=p^o. For σ=sign(w), Taylor expansion uniform in pair gives w=σ(dp+χ C K0 k/d+O(H^C1/p)), with fixed exponent C1 and constant depending only fixed a,b,C. Consequently
 x=A0 p²+B0p+O(H^C1),
 A0=(σk d−K0k²)/(ab),  B0=σχ(d+C K0 k²/d)/(ab).
A0≠0 because L≠0; |A0|>=H^(−C1) from d−K0 k=K0 L/(d+K0 k), or σ negative. Thus A0>0 by x positivity. Put a0=1 or2 according as m even/odd, y=2^floor(m/2) so x=a0 y². α=sqrt(A0/a0)>0, β=B0/(2a0α), giving
  |y−αp−β|<<H^C1/p.                                       (A)
Let M=ab a0 (fixed nonzero integer). Then (M α²+K0 k²)^2=k²(K0²k²+K0 L); hence Z=Mα satisfies monic integral
  Z⁴+2M K0 k² Z²−M² K0 k² L=0.
Roots distinct since L,k,K0 k²+L nonzero. Its splitting field K degree D<=24 contains α,β (d=σ(Mα²+K0k²)/k), their logarithmic heights O(logH), and log|disc K|=O(logH) via bounded-coefficient integral primitive root combination as in audited 8263b. All estimates polynomial in H with constants fixed in a,b,C.

## 4. EffectiveSubspace and polynomial contradiction

Apply exactly the verified EffectiveSubspace input from https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean lines19–36,46–66 (independent proof check https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/ lines88–107). For X_vec=(y,p,1), n=1,r=3, list coordinate forms and conjugates of y−αp−β; coefficient height O(logH). At every arch place pick inverse-embedding conjugate and p,1 coordinate forms, independent; (A) normalized arch product <=p^(−3D+o). At all places over2 select coordinate forms, factor y^(−D)=p^(−D+o), since p odd. Total p^(−4D+o), stronger than exp(−3.5D h(X_vec)); h(X_vec)=logp+o(logp), all height/discriminant/finite-place threshold overhead o(logp). Exactly as audited prior note, conclusion gives nonzero K relation with projective log height O(1+logH); normalize nonzero coefficient to1, trace to Q, clear denominators: integer b1 y+b2 p+b3=0, max|b_i|<=H^C2=p^o, both b1,b2 nonzero eventually.

Substitute y=−(b2p+b3)/b1, x=a0 y² in (Q):
 P(Z)=[ab a0(b2 Z+b3)²+K0 k² b1² Z²]²
    − b1^4(kZ+χ)²[(K0²k²+K0 L)Z²+2χ C K0 k Z−C K0].
Integer polynomial degree <=4, coeff H^C2. The last quadratic has nonzero leading coefficient and discriminant 4 C K0²(S k²+L) nonzero (Sk² even,L odd). Therefore it is not a square in Q(Z); all other factors are squares, so P is not identically zero. Actual pair implies P(p)=0, contradicted by integer polynomial Cauchy root bound p<=1+H^C2=p^o. Thus no p²=x^(1+o) sequence, giving positive fixed δ.

## Scope

This directly treats arbitrary fixed positive odd shifts at odd dyadic exponents and every fixed odd offset b on the opposite x+b row, plus even +3 with b=±3 and other stated offsets. All same-base p² owners genuine; no native assumption, no q existence. Combining finitely many offsets takes min positive δ. No fixed-shift squarefree-infinitude or generic ordinary first-hit rarity conclusion.


## Part III: Even-offset extension of the high-owner opposite-bank theorem

1 January 2027. Strengthens the peer-GREEN fixed-offset theorem the preceding general fixed-offset theorem (Part II), without changing its EffectiveSubspace proof. Its carry, Vieta and quartic hold also for even offsets b.

**Theorem.** For any fixed positive odd C and fixed nonzero integer b (odd OR even), high actual p² owners of 2^(2m+1)+C, x=2^m, have no odd q|x+b with q≡±1 modp whenever p>=x^(1/2−δ(C,b)), δ>0. More generally a fixed positive a with odd v₂(a), N=a x²+C, has the same conclusion for all fixed b≠0. For even exponents a=1 and any odd C≡3 mod4, it also holds for every fixed nonzero EVEN b. For odd b in this latter case, it holds whenever b²+C is nonsquare in Q_2 (its 2-adic valuation odd or its odd part not 1 mod8). Thus for fixed +3 EVERY parity has the following direct dyadic restriction: at odd n=2m+1, for any fixed j>=0 high actual owner p excludes q|2^(2(m−j))−1 congruent ±1; at even n=2m, for any fixed j>=1 it has the same exclusion. Take b=±2^j, since odd q dividing x±2^j divides 2^(m−j)±1. Any fixed finite menu of j can be used simultaneously by minimizing δ. No assertion of existence of any such q.

Proof. All exact algebra from 7474b carries over with K0=a b², S=K0+C, q=kp+χ (k positive even), t=(x+b)/q. Since q odd and x even, t has same parity as b, so y0=χt−b is always even. Thus u=(a y0²+C)/p and L=(u+2kT)/p odd, including even b. The carry and equations remain
  K0 p u=T²+2χCT+C S,   Lp=2kT+u,
  Lp²=2ab x+a t²−4aχ b t−2χ S q+5K0+3C,
where T=ab t−χS. For all b≠0, elementary t and q inequalities and carry again give p²<<x; if no fixed width then p²=x^(1+o), |L|=p^o.

Scaled Vieta integers obey odd quadratic F_j=[Z²+2χC(-L)^s Z+C S(-L)^{2s}]/K0, negative discriminant, and even quadratic F_j=K0 Z²−C S L(-L)^{2s}. Thus only potential obstacle is C S L/K0 being rational square. For any v2(a) odd, K0 has odd 2-adic valuation regardless of b parity, S,C,L odd, so impossible.

For a=1,C≡3 mod4 and b even, K0=b² is a square; S=b²+C≡3 mod4. At large m x≡0 mod8, t≡bq mod8 (odd q inverse itself). Thus t²≡b² mod8, −4χbt≡0 mod8 (b even), and carry gives
  Lp² ≡ 6b²+3C−2χ S q ≡ C(3−2χq) mod8.
Here 6b² multiple8, and 2b²χq vanishes mod8. Since p²≡1 and χq odd, L≡C or5C mod8. Consequently C S L≡S or5S mod8, both 3 mod4, impossible square (an odd rational square which is integral has residue1 mod8). Negative values cannot be real squares either. This proves nonvanishing for all even offsets.

For a=1,C≡3 mod4 and b odd, t odd, S≡0 mod4, the carry mod8 instead gives L≡1−4+5+3C≡2+3C≡C mod8. Therefore odd C L≡1 mod8, and C S L is a Q2 square iff S=b²+C is a Q2 square. If S nonsquare, even exchange cannot vanish. This generalizes the previous even +3 b²≠1 mod32 criterion and includes v2(S) odd.

With nonvanishing established, every step of the previous proof applies unchanged: fixed-depth integer exponent squeeze proves k=p^o, complete square w²=(K0²k²+K0 L)p²+2χ C K0 k p−C K0, ab x=q w−K0 k²p², first-order approximation y−αp−β≪H^C/p for dyadic y=2^floor(m/2), same bounded-degree monic field and named EffectiveSubspace conjugate frames, rational descent, nonidentity quartic (quadratic discriminant4 C K0²(Sk²+L) nonzero because k even,L odd), Cauchy contradiction. Hence no p²=x^(1+o) sequence and some positive δ. All constants may depend on fixed a,b,C.

Scope: these are direct actual p²/opposite q incompatibilities for fixed shifted powers, not existence of a q, nor squarefree infinitude. In particular fixed +3 both exponent parities now have high-owner exclusion throughout arbitrary fixed finite menus of opposite dyadic x±2^j banks (j>=1 always, j=0 for odd exponents).
