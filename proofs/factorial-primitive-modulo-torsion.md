# Saturation of primitive actual factorial elliptic points modulo torsion

29 December 2026. AI-assisted research note; no priority claim. This strengthens the earlier [primitive point theorem](factorial-primitive-elliptic-twist-points.md) to primitivity in the torsion-free Mordell–Weil quotient, for every fixed power margin below the preceding uniform moving-shift range. It is not a squarefree-infinitude result.

**Theorem.** Fix any ε∈(0,3/4). Uniformly for all sufficiently large n and nonzero signed integers c with log|c|≤n^(3/4−ε), write n!=a b³ with a>0 cubefree, n!+c=Tz² with T>0 squarefree, z>0, and put K=Q(√T) (Q if T=1), B=ca², N=ab. On E:y²=x³+B put P=(N,az√T). Then E(K)_tors is cyclic of order3 if √c∈K, trivial otherwise, and P has primitive nonzero class in E(K)/E(K)_tors. Explicitly, there do not exist R∈E(K), S∈E(K)_tors and an integer j≥2 with P=[j]R+S.

In particular the statement holds for every fixed signed c for large n. No restriction on z or fixed-shift squarefree infinitude is inferred.

## 1. Enlarged weighted bank and torsion bound

Apply the earlier primitive theorem, which ensures P has positive canonical height and P≠[j]R for any j≥2. Its signed rational-x duplication height estimate is
 |2 hhat(Q)−h(x(Q))|≤C_B=(log(144|B|³))/3
for any non-torsion point Q with rational x-coordinate, including P. Here L=h(x(P))=log(ab)=(1/3+o(1))n log n, and C_B=O(n)=o(L), uniformly in c. Indeed log a≤2∑_(q≤n prime)log q=O(n) and log|c|≤n^(3/4−ε).

Put δ=1/4+min(ε/2,1/100), and take M=floor(n^δ). For every 4≤k≤M with 3∤k, take the primes q∈(n/(k+1),n/k] not dividing c. Then q>√n for large n and v_q(n!)=k exactly. Write k=3t+e with e=1 or2, t≥1, so v_q(a)=e and v_q(b)=t.

We use the unconditional prime number theorem in short intervals at any fixed exponent θ>7/12 in [Heath-Brown (1982), p.1365](https://doi.org/10.4153/CJM-1982-095-9), as in the original primitive theorem. With x=n/k, h=n/[k(k+1)], this enlarged bank still has a uniform power margin:
 h/x^(3/5) = n^(2/5)/(k^(2/5)(k+1)) ≥(1/2)n^(2/5−7δ/5),
where 2/5−7δ/5≥9/250>0.
Thus the theorem for fixed power interval length x^(3/5) gives uniformly the logarithm-weighted prime count (1+o(1))h for each bank interval, by decomposition into subintervals with that fixed-power length, a terminal remainder of von Mangoldt mass O(x^(3/5)log x)=o(h), and removal of prime powers (mass O(√x log² x)=o(h)). The weighted factorial valuation mass before deletion is
 ∑_q k log q = (1+o(1)) n ∑_(4≤k≤M,3∤k) 1/(k+1)
               =(2δ/3+o(1)) n log n.
Deleting q|c costs at most M log|c|≤n^(δ+3/4−ε)=o(n), since δ≤1/4+ε/2. Denote the remaining bank by I. In particular it has at least two distinct primes, since each contributes at most M log n. The total logarithmic mass of N across this bank satisfies
 W=∑_(q∈I) (e+t) log q ≥(1/3)∑_(q∈I)k log q
   ≥(2δ/9+o(1)) n log n.

At each q∈I the local field F=K_v at any place above q is Q_q(√c), unramified or trivial, because (n!+c)/c lies in 1+q Z_q and is a square there, q odd. Set w=a√c and choose its sign below. The short model E has discriminant valuation 4e=4 or8, hence minimal at q>3 and additive potentially good reduction (j=0). Its formal group E_1(F) is pro-q, its nonsingular connected reduction quotient E_0/E_1 an additive group of order q or q², and its component group of size at most4. The point P₀=(0,w) has exact order3, since its doubling is −P₀, and is not in the pro-q subgroup E_0. Therefore the rational component group at q has order exactly3, and the prime-to-q part of the finite abelian quotient E(F)/E_1(F) is cyclic of order3. Choosing two different q in I rules out every finite torsion prime other than3 in E(K); at either such q the entire global torsion injects into the cyclic order-three quotient. Consequently E(K)_tors has order at most3, even if K=Q. The 3-division polynomial is 3x(x³+4B), and any bank prime q has v_q(4B)=2e not divisible by3, so x³+4B is irreducible over Q, with no root in K of degree at most2. The only possible nonzero global torsion points are therefore (0,±√B), which exist exactly when √c∈K. In particular for negative c the real field K has trivial torsion.

## 2. Three translated preimages at every additive place

Suppose P=[j]R+S with j≥2 and S torsion. For a prime ℓ|j write P=[ℓ]R'+S. If ℓ≠3, multiplication by ℓ invertible on the now-known torsion subgroup yields a torsion translate of R' with P=[ℓ](R'+S'), contrary to the original primitive theorem. It remains to exclude
 P=[3]R+S
with nonzero order-three S (S=0 already excluded).

Fix q∈I and normalize v_q(q)=1 on the unramified field F. Both y(P) and w have valuation e, and y(P)²−w²=N³. Choose sign of w so v_q(y(P)+w)=e; since the two terms divided by q^e are units and their sum/difference differ by 2w/q^e, at least one of them is a unit. Then
 x(P−P₀)=((y(P)+w)/N)²−N
has valuation −2t, so P−P₀∈E_1(F) at exact formal parameter depth t. In particular [P]=[P₀] in E(F)/E_1(F), a nonzero order-three class.

In that quotient [3][R]=[P₀]−[S]; the right-hand side is 3-primary whereas the left-hand side has trivial 3-primary part. Thus both sides vanish, [P₀]=[S], and P₀=S exactly in E(F), because their difference is 3-torsion in a pro-q group. The class of R belongs to the 3-primary subgroup. The three points R, R+S, R−S therefore have the three different classes 0,+P₀,−P₀ in some order. Their 3-multiples are all P−P₀.

Let Q be the one of these three translates in the formal subgroup. Since multiplication by3 is a unit formal map at q>3, it preserves each positive parameter depth; hence Q has exact depth t. Write Q=(X,Y), where v_q(X)=−2t and v_q(Y)=−3t. The other two points are Q±P₀. By the addition formula and Y²=X³+B, their x-coordinates are
 x(Q+sP₀)=((Y−s w)/X)²−X=2s w(sw−Y)/X², s∈{−1,1}.
Since v_q(w)=e>0 and v_q(Y)=−3t<0, both have exact valuation e+t. At this q the three translates thus have x-coordinate valuations in some order
 −2t, e+t, e+t.
All these computations use the actual local P and its actual hypothetical preimages, not a statistical residue assumption.

## 3. Common rational x-coordinates and height contradiction

If K=Q all three x-coordinates are rational. Suppose K is quadratic. Since P+bar P=O,
 [3](R+bar R)=−(S+bar S).
The right-hand side is torsion, so R+bar R is also torsion, a rational torsion point. Its order divides3; therefore S+bar S=O. Since the nonzero S generates the whole global torsion subgroup, conjugation acts by negation on all its elements, and E(Q)_tors within this group is trivial. It follows that R+bar R=O, and likewise each translated point R±S is anti-invariant. Their x-coordinates are rational.

None of the translates is torsion, since its triple P−S has positive canonical height; thus each x-coordinate is finite and nonzero. For rational x in lowest terms, ∑_(q∈I) max(v_q(x),0)log q is bounded above by the log of its absolute numerator and hence by h(x). The local valuations in Section 2 give, after summing over the bank,
  h(x(R))+h(x(R+S))+h(x(R−S))≥2W.
At least one translate R* satisfies
  h(x(R*))≥(2/3)W ≥(4δ/27+o(1)) n log n.
The canonical height is unchanged by torsion translation, and P=[3]R+S has canonical height 9 hhat(R*). Consequently the rational-x height comparison gives
 2 hhat(P)=9·2 hhat(R*)≥9(h(x(R*))−C_B)
          ≥(4δ/3+o(1)) n log n,
whereas
 2 hhat(P)≤L+C_B=(1/3+o(1))n log n.
Since 4δ/3>1/3, this is a contradiction for all sufficiently large n, uniformly in c. This excludes the remaining possible prime divisor3 in the torsion-free quotient, proving the theorem.

The point is thus saturated in this one-dimensional cyclic direction in the Mordell–Weil lattice. However primitivity modulo torsion, like exact primitivity, is compatible with arbitrary exterior square owners; it does not prevent an actual y-coordinate from having a prime divisor.
