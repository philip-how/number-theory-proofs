# Elementary two-adic actual factorial cofactor gaps at linear lags

2 January 2027. This uses the moving Vieta descent and two-adic resonance obstruction to compare actual square-root cofactors at factorial lags of linear size. Unlike the separate density-one theorem using a prime-root sieve, this is pointwise, elementary, and permits a bounded factor of 4 in the parity normalization. The restrictions concern pairs of actual cofactors, not arbitrary single square owners.

## Theorem

Fix nonzero signed odd integers c,d, 0<δ<1, and 0<ρ0<δ. For large n and integers r≥4 with r/(n+r)≤ρ0, let
    K=(n+1)…(n+r), F=(n+r)!,
    n!+c=A x², F+d=B y²,
where x,y>1 are arbitrary actual integral square-root divisors and A,B their positive integer cofactors. Assume min(A,B)≥F^δ. Put f=sf(K) (squarefree kernel), w=sqrt(K/f), and
    a=f                  if fcd ≠ 5 mod 8,
      4f                 if fcd ≡ 5 mod 8.
Then for some explicit η=η(δ,ρ0)>0 and all sufficiently large n,
    |a A−B|≥F^η.                                               (1)
For the first case the actual scale-matched roots are w x,y; in the second they are (w/2)x,y. In both cases the roots are automatically distinct. The normalization a is itself subpower-sized uniformly even at linear lags: a≤4 rad((n+r)!)≤exp(O(n+r))=F^{o(1)}, by the elementary Chebyshev bound ∑_{p≤N}log p=O(N).

In fact, for every t²|K with a'=K/t² and a'cd not congruent to 0 or 5 modulo 8, one has
    |a' A−B|≥F^η,
provided the normalized roots t x,y are distinct. In particular for every t²|K with v_2(a') in {1,2}, the full gap holds automatically, and t is even. The more general pointwise criterion only requires that both unscaled rows have leading term divisible by 8, K divisible by 8, and the two scaled values differ by O(F^ρ) with ρ<δ.

## 1. Elementary moving Vieta descent through the full h<F^δ range

Choose ρ=(ρ0+δ)/2. Uniformly over r/(n+r)≤ρ0, log K/log F ≤ r/(n+r)+O(1/log n), since log K≤r log(n+r), log F=(n+r)log(n+r)−(n+r)+O(log(n+r)). Thus h=|cK−d|=O(F^ρ), with h odd and positive for large n because K divisible by 8 and c,d odd. The two scaled actual row values M_*=F+Kc and M_2=F+d are (1+o(1))F, with representations M_*=(a'A)(tx)² and M_2=B y².

We recall the elementary wider-window descent and give its full constants. Orient any such pair so M_1>M_2, write M_1=A_1u², M_2=A_2v², h=M_1−M_2, and suppose min(A_1,A_2)≥F^δ, u≠v. Put Δ=δ−ρ>0, J=ceil(2/δ), η=min(δ/16, Δ/[32(J+1)]), κ=(δ+ρ)/4. Suppose Q=|A_1−A_2|<F^η. Then Q>0 since A_1=A_2 would divide h. The sign ε=sgn(A_1−A_2) equals sgn(v−u) as A_2>h. With S=u+v, D=|u−v|, U=A_1+A_2, the exact conic is
    Q(S²+D²)−2USD=4εh.
Define a_0=S,a_1=D,a_(i+1)=(2U/Q)a_i−a_(i−1), and b_i=Q^i a_i. These are integral b_i and satisfy
    b_(i+1)=2U b_i−Q²b_(i−1),
    b_(i−1)b_(i+1)=b_i²−4εh Q^(2i−1).                      (2)
Since A_2|v²−u²|≤Qu²+h and |v²−u²|≥u, we obtain u≥(A_2−h)/Q≥F^(δ−η)/2. The roots are comparable because cofactors and actual row values are, so S≤3sqrt F and h=o(S²), using 2(δ−η)>ρ. The same inequality yields
    |b_1/b_0|=QD/S≤2Q²/A_2≤2F^(−δ+2η).
For 1≤i≤J the correction in (2) is ≤F^(ρ+Δ/8) for large F, by (2J−1)η<Δ/16. Until a first |b_i|≤F^κ, the ratio formula from (2) implies every ratio through that term is at most F^(−δ+3η) in absolute value (each correction factor differs from 1 by O(F^(−Δ/4)), and J is fixed). Such a term occurs by i≤J, as otherwise S≤3sqrt F would give |b_J|<1. If no zero occurs up to J+1, at that first small term the integer b_i is nonzero, so |b_(i−1)|≥F^(δ−3η). Then
    |b_(i+1)|≤(F^(2κ)+F^(ρ+Δ/8))/F^(δ−3η)<1
since 2κ−δ+3η=−Δ/2+3η<0. Contradiction.

At a first zero b_i (i≥2), (2) gives ε=+ and hQ a square: invariant conic for (a_(i−1),0) gives Q a_(i−1)²=4h, hence Qh has rational square root and is a positive integer, thus an integer square. Also Q|4h: if v_p(Q)=q>v_p(4h)=v, the initial conic yields v_p(2U)+v_p(S)+v_p(D)=v<q. Set l=v_p(2U),s=v_p(S),d'=v_p(D). Directly at b_2 the second recurrence term has valuation exceeding the first by q+2s−v>0; thereafter the difference is 2q−2l>0. By induction v_p(b_i)=q+d'+(i−1)l for all i≥1; no zero possible. Consequently every small gap forces all three necessary conditions
    ε=+1, hQ an integer square, Q|4h.                       (3)

## 2. Exact two-adic contradiction and choice of normalization

Both original factorial rows are odd for all n≥4. Thus x,y odd and A≡c, B≡d modulo 8. Also 8|K because r≥4 includes a multiple of 4 and another even integer. A first-zero resonance (3) forces the actual normalized cofactor to differ in the SAME sign as the normalized row values. Regardless of whether M_* or M_2 is the larger, the product of the two signed differences then equals hQ:
    hQ=(Kc−d)(a'A−B) ≡ (−d)(a'c−d) ≡ 1−a'cd mod8.
An integer square mod8 is 0,1,4. This leaves only a'cd≡1,0,5 mod8. If a'cd≡1, we have a'c≡d mod8 because d²≡1, hence a'A−B≡0 mod8. But h odd and Q|4h contradict 8|Q. Thus under (3) only a'cd≡0 or 5 modulo 8 survives. In particular if 1≤v_2(a')≤2 neither can survive, since cd odd. This proves the general criterion.

For a'=f, squarefreeness of f implies fcd≢0 mod8; its only possible local exception is fcd≡5. If that happens f is odd and v_2(K) even≥4, so w divisible by 4. Then a'=4f is legitimate (take t=w/2 even), with a'cd≡4 mod8, excluded by the same argument. Otherwise use t=w, which is even because 8|K and sf(K) has 2-adic valuation≤1. In either case t even and y odd ensure distinct roots. The same-gap theorem now proves (1) at EVERY n and every allowed linear lag, with no exceptional set or hypothesis on prime owners.

## 3. Consequence for actual high square-root owners

In each nonresonance sector let X_*=t x, Y_*=y and P=min(X_*,Y_*). Suppose P≥F^γ for fixed γ>ρ/2. The literal normalized cofactor gap satisfies
    Q≤F |X_*²−Y_*²|/(X_*²Y_*²) + (|c|K+|d|)/P².
The last term is o(F^η), and if the roots are within a factor of two the first is ≤3F|X_*−Y_*|/P³. If they are not comparable, |X_*−Y_*|≥P and P²=O(F^(1−δ)), which directly implies the same weaker lower bound. Therefore
    |t x−y| ≫ F^(η−1) P³.
In particular whenever P≥F^(1/3+ε) and γ>ρ/2, one has |t x−y|≫F^(η+3ε). This is a genuine cross-row separation of arbitrary actual high square-root owners after scale matching. It is not a restriction on a single arbitrary exterior owner.

The wide-distance two-adic obstruction and factorial root-mass theorem are complementary: the latter compares all square-divisor absorptions, but restricts the lag and excludes a density-zero set. Here the selected absorption is within a factor of 4 of the parity multiplier, at all physical rows and much larger lags. Neither closes either named fixed-shift case of Erdős #1102.
