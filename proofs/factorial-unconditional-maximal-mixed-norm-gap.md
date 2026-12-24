# Unconditional maximal-order primitive norm gap at the actual mixed factorial field

AI-assisted proof note, 24 December 2026. This removes the external abc input from the leading maximal-order norm and ideal-class gap at every actual subfactorial-height singleton owner. It uses no abc, GRH, or unproved conjecture. It does not establish a generic singleton exclusion or fixed-shift squarefree infinitude.

## 1. Statement

Fix a nonzero integer c. For sufficiently large n put F=n!/|c|, s=sgn(c), and use the actual squarefree decompositions

  F=d U²,    F+s=u² Q,

where d,Q are positive squarefree integers, U,u positive integers. Here d>1 for large n (a prime in (n/2,n] not dividing c), gcd(d,Q)=gcd(u,dU)=1, U is even, and u is odd. Let D=dQ, K=ℚ(√D), O its maximal integer ring. An integral ideal is primitive if it is not contained in qO for any rational prime q.

Every nontrivial primitive principal integral ideal I with absolute norm N either equals the canonical ramified ideal

  I=(dU+u√D)=(dU−u√D),    N=d,

or satisfies the exact unconditional lower bound

  N ≥ (2dU−1)/(C_s u²),                         (1)

where C_+=8 and C_−=12. For U≥4 there is the stronger common bound

  N ≥ (2dU−d−1)/(4u²).                         (1′)

In particular

  log N ≥ (1/2)log F+(1/2)log d−2log u−O(1).    (2)

No hypothesis on the height of u is needed for (1). Whenever log u=o(log F), its leading exponent 1/2 is sharp for the least noncanonical primitive principal norm. In particular, at an actual exact sole exterior-square owner F+s=p²Q, with Q squarefree, p∤Q and n<p≤n^A for any fixed A, one has the unconditional sharp scale

  min noncanonical primitive principal norm = F^(1/2+o(1)).

If p splits in K, the order of either prime ideal over p in Cl(O) is therefore at least (1/2−o(1))log F/log p, hence (1/(2A)−o(1))n for p≤n^A. The same lower bound (2) holds for the weighted absolute logarithmic size of every nontrivial signed relation among oriented split-prime classes. Inert owners have no split orientation assertion.

The earlier [maximal-order mixed-field gap](factorial-real-mixed-principal-norm-gap.md) used the named checked abc theorem. The earlier [unconditional explicit-order gap](factorial-canonical-cofactor-primitive-norm-gaps.md) is stronger in the smaller nonmaximal order, but its transfer to the maximal order only gave, at a polynomial-height singleton, log N≥(log 2−o(1))n. The elementary product inequality below gives the maximal-order leading √F scale directly. For general large u, (1) retains its explicit u² cost and does not itself prove log u=o(log F); the cited abc result still gives that additional all-owner height input.

## 2. Elementary proof of the exact gap

The unit
  η=2F+s+2Uu√D>1
is totally positive of norm one because (2F+s)²−4F(F+s)=1. Its inverse is 2F+s−2Uu√D.

Write an integral generator β=(a+b√D)/2 with a,b integers. Multiplying by a suitable integral power of η does not change I, and balances the absolute first embedding in [√(N/η),√(Nη)]. The second absolute embedding is determined by their product N, so their sum is at most √N(√η+1/√η). In particular
  0<|b|√D ≤ √N(√η+1/√η).
The strict nonzero assertion follows from primitivity and nontriviality: a rational integral generator would be a nonunit rational integer and its ideal would be contained in a rational-prime ideal qO.

For s=+1, √η+1/√η=2√(F+1); for s=−1, it equals 2√F. Because D=dQ and F+s=u²Q, this yields respectively
  b² ≤ 4u²N/d       (s=+1),
  b² ≤ 4u²N F/[d(F−1)] ≤ 8u²N/d   (s=−1, F≥2).

Put M=a²−D b², so |M|=4N. Set
  X=ua−dUb,    Y=ua+dUb.
Directly from F+s=u²Q and F=dU²,
  XY=u²M+s d b²=T,    Y−X=2dUb.
Thus |T|≤ C_s u² N.

If T≠0, X,Y are nonzero integers. For any nonzero integers X,Y with |Y−X|=L≥2, one has |XY|≥L−1: for opposite signs |X|+|Y|=L and their positive integer product is at least L−1; for equal signs their difference in absolute values is L and their product is at least L+1. Here L=2dU|b|, so
  C_s u² N ≥ |XY| ≥ 2dU|b|−1 ≥ 2dU−1.
This is (1), and (2) follows because dU=√(dF).

For the refinement (1′), suppose 4u²N<2dU−d−1 and U≥4. The common balance bound b²≤8u²N/d then gives 1≤B=|b|<U, since b²<4U≤U². Keeping the exact |T|≤4u²N+dB² rather than replacing its second term by the generic bound gives

  4u²N ≥ 2dUB−1−dB² ≥ 2dU−d−1,

where the last inequality uses the monotonicity of 2UB−B² on 1≤B≤U. This contradicts the strict assumption and proves (1′).

If T=0, ua=±dUb. Since gcd(u,dU)=1, write b=u k, a=±dU k with integer k≠0. The integral quadratic parity condition forces k even because U even and u odd, and integrality of (a+b√D)/2 always requires a,b of the same parity. Then β=(k/2)(±dU+u√D). The element in parentheses is integral and its norm is −s d. Primitivity forces |k/2|=1. Since d squarefree, every prime dividing d ramifies in K, and the ideal of either sign of the generator is exactly the product, once each, of the unique primes above the rational primes dividing d: its norm is d, and the norm of a principal ideal counts every finite prime valuation. For a ramified prime q dividing d, the generator lies in that prime (both dU and u√D reduce to zero), so all such required valuations occur. Their product has norm d, leaving no others. This proves exactly the stated exception. It is primitive, since every such ramified valuation is one rather than two.

## 3. Sharpness and split-prime relations

As D→∞, take three integers a_j=⌊√D⌋+j, j=2,3,4, with elements a_j+√D. Their norms are distinct positive integers all ≍√D. In the maximal ring, no odd rational prime can divide such an element, because in the half-integer representation the nonrational coefficient is 2; if it is divisible by rational 2, divide by 2 once to obtain an integral element whose nonrational coefficient is 1 in that representation. Therefore the resulting ideals are primitive, with norms either the original norm or one quarter of it. For large D all are nontrivial. At most two of the original distinct norms can be d or 4d, so at least one resulting ideal is noncanonical. Its norm is O(√D)=O(√(d(F+s))/u). In the factorial setting log d≤θ(n)=O(n)=o(log F), and therefore if log u=o(log F), both this upper bound and (2) have logarithmic exponent 1/2.

For split p, p exterior fully removed and exact even valuation, p∤D. A positive power P^k of either prime ideal above p is primitive; if principal, it cannot be the canonical ramified ideal, so (2) gives k log p≥(1/2)log F+(1/2)log d−2log u−O(1). More generally if ∏P_q^{e_q} is principal for a finite set of distinct rational split primes and fixed orientations, replace negative powers by positive conjugate powers using P_q bar(P_q)=(q); the resulting ideal is principal, integral and primitive, with norm ∏q^{|e_q|}. A nonzero relation cannot equal the canonical ramified ideal since its support consists only of split primes. Apply (1) or (2). This gives genuine unconditional maximal-order class constraints at the actual singleton, not an existence or exclusion claim.

For clarity, all uses of squarefreeness and size here are the actual d,Q decompositions (Q squarefree in the exact singleton case). No estimate on the distribution of p² divisors or class-group size is proved.

## 4. Unconditional real split companion for every polynomial-height exact singleton

The finite gap proof in §2 actually requires only two positive consecutive integers M and M+s, s=±1, with full squarefree decompositions M=dU², M+s=u²Q, D=dQ>1 and M≥2. There is no need for U even or u odd: in the exceptional T=0 case β=(k/2)(±dU+u√D), its rational norm has absolute value d k²/4. Since d is squarefree and the norm of an algebraic integer is an integer, k must be even. Thus the canonical exception is exactly as before. When d=1 it is the unit ideal and cannot be a nontrivial exception. The finite bound (1) with its same constants remains valid, and the common refinement (1′) still requires U≥4. For the applications below use (1), which requires no such lower bound on U.

Return to the genuine exact singleton F+s=p²Q with p>n, p∤Q and Q squarefree. Let h=1 when (-sQ/p)=1 and otherwise take the least positive quadratic nonresidue h modulo p, so 2≤h<p and h is squarefree (otherwise dividing out a nontrivial square makes a smaller nonresidue). Put g=gcd(h,Q) and define
   M'=h(F+s)-s,
   S'=M'+s=h(F+s)=(p g)² Q',  Q'=hQ/g²,
where Q' is squarefree because h,Q are. Decompose M'=d'U'² with d' squarefree, and put u'=p g and D'=d'Q'. These are two consecutive positive integers with gcd(M',S')=1, and D'>1 since distinct consecutive integers ≥2 cannot both be squares. Also p∤M'Q' because M'≡−s mod p and p∤hQ. Consequently
    (D'/p)=(M'·hQ/p)=(-s hQ/p)=1
(the removed factors U'² and g² are p-units). Thus p splits in the real maximal-order companion K'=ℚ(√D') regardless of its splitting in the original canonical mixed field. Both primes above p are outside the support of its canonical ramified ideal.

The unconditional finite gap (1) for M',s,u',d' gives, for either split orientation P above p in K',
   ord_Cl(O_K')([P]) log p ≥ ½ log M' + ½ log d' − 2 log u' − O(1).
Here 1≤h<p and g≤h, so u'≤p². In particular for any fixed A>1 and every actual singleton p≤n^A, log M'=log F+O(log n), log u'=O(log n). Uniformly,
   ord_Cl(O_K')([P]) log p ≥ ½ log F − O_A(log n),
   ord_Cl(O_K')([P]) ≥ (1/(2A)−o(1)) n.
The earlier companion construction in the cited canonical cofactor paper gave full exponent 1 under the named checked abc input; here exponent 1/2 is unconditional on any such actual polynomial-height singleton, with an elementary proof and no canonical split condition. This is a companion-field class-order constraint, not an exclusion of p or a comparison of K' with K.

## 5. Exact maximal-order fundamental units by the same elementary gap

The balance argument also identifies all units for a general pair of positive consecutive integers F,F+s with F≥2, s=±1, full squarefree decompositions F=dU², F+s=u²Q, D=dQ>1. Put η=2F+s+2Uu√D and C_+=8,C_−=12 as in §2. Suppose the explicit finite inequality

  2dU−1 > C_s u²                                      (3)

holds. Then the full maximal-order unit group is

  O_K^× = {±η^j : j∈ℤ}                               if d>1,
  O_K^× = {±ε^j : j∈ℤ}, ε=U+u√Q, norm(ε)=−s, ε²=η    if d=1.

Indeed write any unit β in half-integer coordinates and balance it by powers of η exactly as in §2, now with N=1. A rational balanced unit is ±1. For a nonrational balanced unit the coefficient b is nonzero, and the integer-product argument with X,Y,T gives C_s u²≥2dU−1 if T≠0, contradicting (3). If T=0, the same coprimality calculation gives β=(k/2)(±dU+u√D). Its absolute norm has value d k²/4=1, so squarefree d=1 and k=±2. Consequently the balanced unit is ±ε or its conjugate, itself ±ε^−1. All original units are therefore in the displayed groups. Conversely η and, when d=1, ε are algebraic integer units with the asserted powers and norms, so the groups are equal. Both generators are >1. The regulator of the full maximal order (using a generator of O_K^×/{±1}, allowing either norm) is exactly log η for d>1 and (log η)/2 for d=1.

In the fixed normalized factorial setting this yields an elementary proof of the canonical full-unit theorem whenever log u=o(log F), because dU≥√F. The original canonical factorial theorem outside the principal square exception was already proved unconditionally by the [valuation-mass Pell-primitivity argument](factorial-valuation-mass-pell-primitivity.md); this is an alternative explicit finite criterion, not an improvement to that theorem’s unconditional owner-height scope.

Importantly, (3) holds uniformly for the small-multiplier real split companion in §4 at every actual polynomial-height exact singleton: d'U'≥√M', u'=pg≤p², and p≤n^A while log M'=(1+o(1))log F. Hence in that companion the exact full maximal-order unit generator is η'=2M'+s+2U'u'√D' if d'>1, or its positive square root ε'=U'+u'√Q' if d'=1. Its regulator is correspondingly log η' or half of that, with no prime parity-mass hypothesis on the nonfactorial companion M'. This exact unit determination does not force a small principal relation for the actual split owner prime or settle #1102.

Local consequence for the same companion: p splits, p∤D'U', and v_p(u')=1. At either p-adic embedding the generator η' satisfies v_p(η'+s)=1, since η'+s=2(M'+s)+2U'u'√D', with the two terms of valuations 2 and 1. LTE gives the coefficient of √D' in η'^j exact p-valuation 1+v_p(j) for every j≥1. In the square-root-generator case the same follows from ε'^2=η' and ε' conj(ε')=−s: writing its coefficient via (ε'^j−conj(ε')^j)/(2√D') makes its valuation 1+v_p(j), because numerator is a unit times η'^j−(−s)^j. Thus at conductor p^a, a≥1, the usual real quadratic order O_{p^a}=ℤ+p^a O_K has unit index p^max(0,a−1) in O_K. Here p odd, so coordinate denominators 2 cause no extra membership condition. The standard quadratic order class-number formula gives h(O_{p^a})/h(O_K)=p−1 for every a≥1. This is the corresponding already-known type of local class-number diagnostic, now elementary in the companion, not an exclusion or a new proof of class-group smallness.
