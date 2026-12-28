# Actual square-divisor depth for small signed residues and either fixed shift

AI-assisted unconditional partial result, 28 December 2026. Let b≥2, a,r≥1, gcd(a,b)=gcd(r,b)=1. Put C=2¹⁶a⁴r⁶, L=ceil(log_b(4r²)), X=b^(m−L), with m−L≥3 and X≥C. For any positive integer k, either choice D=k b^m±r>0, and either N=b^n±a>0, D²|N implies N>X⁶/C. In particular n≥6m−18 log_b r−O_(a,b)(1): the sixth-exponent scale is uniform even when r=b^{o(m)}. No restriction on the cofactor or primality is required. Parts I and II first give the simpler generous constants; the final section sharpens them to the stated polynomial constants. No generic large-residue or fixed-shift squarefree-infinitude claim.

## Part I. Positive residue

Theorem. Fix coprime positive integers b≥2,a≥1 and b,r with r≥1 (no coprimality condition between a,r). Set C=2^40(ar)^40 and L=ceil(log_b(16ar^5)). For any integer m with m−L≥3 and b^(m−L)≥C, any positive integer k, and N=b^n±a>0, if (r+k b^m)² divides N, then
                    N > b^(6(m−L))/C.
Thus for each fixed positive residue r coprime to the base, a genuine square divisor D≡r mod b^m must have m≤n/6+O_(a,b,r)(1). The cofactor and high part k are unrestricted. This includes any actual prime square divisor. It does not rule out generic large residues varying with m.

Reduction. Put X=b^(m−L), K=k b^L/r, D=r(1+KX), P=r² N/D² an integer. Then
                     N=(1+KX)² P,
with K≥16ar^4 and K∈r^(-1)Z, gcd(r,X)=1. We prove N>X⁶/C in this notation. Suppose contrary. Inverse expansions are taken in Z[1/r]; for a rational z∈r^(-h)Z that lies in X Z[1/r], z∈(X/r^h) Z since gcd(X,r)=1. Consequently a positive such z is at least X/r^h, and if |z|<X/r^h it is zero. Likewise after dividing by X, a carry retains its previously bounded denominator. This is the only replacement for ordinary integral carries.

Initially N≥K²X² gives n≥2(m−L), and P≡±a mod X. In the positive-shift case P=a is impossible: then r² b^n=a (rK)X(2r+(rK)X). The integer factor 2r+(rK)X divides r² b^n. Any prime it shares with b divides 2r and hence is 2; if b even its 2-adic valuation is exactly 1 (m−L≥2, r odd). It is therefore at most 2r², contradiction since X≥C. (When b odd the bound is r².) Thus P≥X+a for positive shift and P≥X−a≥X/2 for negative shift. Since K≥16ar^4, N≥K² X³/2 and n≥3(m−L). Below we write n≥jm' with m'=m−L. Inverse formula P≡±a(1+KX)⁻² mod X^j is valid for n≥jm'.

## A. Large K≥X/(4ar), both signs

Here N≥K² X³/2≥X⁵/(32a²r²), hence n≥4m'. Also P≤16a²r²X²/C. Write P=±a+wX, w positive integer, w≤17a²r²X/C<K. The inverse mod X² gives respectively positive shift w+2aK=cX and negative shift 2aK=w+cX, with c∈r^(-1)Z, c>0, cX≤3aK. Since P≥wX/2, N≥c²wX⁵/(18a²), so c²w≤18a²X/C and cw≤18a²r X/C (c≥1/r). In particular c≤sqrt(18a²X/C) and 4ac<X/r. Exact expansions, respectively,
(2a)²b^n=(4a²c−3aw²)X²+(w³+2acw)X³+(ac²−2cw²)X⁴+c²wX⁵,
(2a)²b^n=(3aw²−4a²c)X²+(w³+2acw)X³+(2cw²−ac²)X⁴+c²wX⁵.
Reduce mod X³ (a coprime X) to obtain 3w²−4ac=dX with d∈r^(-1)Z. Since 4ac<X/r, d≥0. Reducing next carry mod X and multiplying by 3 gives respectively X|(10acw−3ad) or X|(10acw+3ad) in Z[1/r]. The absolute values are bounded by
[180a³r/C+9a(17a²r²/C)^2]X < X/r.
Both expressions belong to r^(-1)Z, so both must equal zero. The negative-shift expression is strictly positive, impossible. For positive shift, 10acw=3ad≤9aw²/X implies 10c≤9w/X<1/r, contradicting c≥1/r. End of case A.

## B. Small K<X/(4ar), positive shift

Inverse mod X² gives P=a−2aKX+tX² with t∈r^(-1)Z, t≥1/r (constant/linear part negative). As 2aK<X/(2r), P≥tX²/2, so K²t≤2X²/C and N≥K²X⁴/(2r)>X⁴; hence n≥4m'.

B1. If 3aK²<X/(2r²), inverse mod X³ gives P=R+wX³ where R=a−2aKX+3aK²X² lies between aK²X² and X³/(2r²). Thus w∈r^(-2)Z and w≥0 (otherwise P<0), and N≥aK⁴X⁴. If 4aK³<X/(2r³), inverse mod X⁴ gives P=R−4aK³X³+uX⁴ with u∈r^(-3)Z. The first part is negative and has magnitude less than X⁴/(2r³), so u≥1/r³, P>X⁴/(2r³), N>K²X⁶/(2r³)>X⁶/C, contradiction.
Otherwise K≥(X/(8ar³))^(1/3). Then N≥X^(16/3)/(16a^(1/3)r^4), so b^n=N−a>X⁵/2 and n≥5m' (using X≥C). Carry c=(4aK³+w)/X belongs to r^(-3)Z and is positive. Exact equality:
b^n=(4aK³+w)X³+(3aK⁴+2Kw)X⁴+K²wX⁵.
Mod X⁵ and multiply by 4 to obtain X|(4c+5Kw). But w≤P/X³≤X/(CK²), so Kw≤X/C, c≤4aK³/X+w/X<2K/(3r²)+1/C. As K<sqrt(X/(6ar²)), the positive expression 4c+5Kw<X/r³. It belongs to r^(-3)Z, contradiction.

B2. If 3aK²≥X/(2r²), then t≤12ar²X/C<X/(2r²), and inverse mod X³ gives 3aK²=t+cX with c∈r^(-2)Z positive. Exact multiplication gives
3b^n=X³[−3c+4Kt+(−2Kc+3K²t)X].
Thus dX=4Kt−3c with d∈r^(-2)Z. It is positive since 3c≤9aK²/X<9K/(4r) while 4Kt≥4K/r. Suppose n<5m'. Then N<X⁵+a implies K²t<3X and 4Kt<12 sqrt(6a)r sqrt X<X/r². Contradiction as d≥1/r². Hence n≥5m'. Exact next carry gives X|(ad−2aKc+t²). Multiply by 12K and substitute both previous carries:
12K(ad−2aKc+t²)=ct+12aKd+(3dt−8c²)X.
Thus X|(ct+12aKd) in Z[1/r]; the expression belongs to r^(-3)Z. But ct≤3aK²t/X≤6aX/C and Kd≤4K²t/X≤8X/C, giving 0<ct+12aKd≤102aX/C<X/r³, contradiction.

## C. Small K<X/(4ar), negative shift

Inverse mod X² gives P=−a+2aKX+tX² with t∈r^(-1)Z, t≥0 (positive lower part <X²/(2r)). If t=0, exact multiplication gives b^n=aK²X²(3+2KX), hence r³ b^n=a(rK)² X²(3r+2(rK)X). The integer factor 3r+2(rK)X divides r³ b^n. Its only possible common prime with b is 3, with valuation 1 if 3|b, since m'≥2. Thus it is ≤3r³, contradiction. Hence t≥1/r, P≥tX², K²t≤X²/C and n≥4m' (K≥16ar^4).

C1. If 3aK²<X/(2r²), inverse mod X³ writes P=−a+2aKX−3aK²X²+vX³ with v∈r^(-2)Z. The lower-degree part is negative of magnitude less than X³/(2r²), so v≥1/r² and P≥vX³/2. Hence N≥K² X⁵/(2r²)>X⁵, n≥5m'. Also v≤2X/(C K²). Exact equality:
b^n=(v−4aK³)X³+(2Kv−3aK⁴)X⁴+K²vX⁵.
Modulo X⁴ gives 4aK³=v+cX with c∈r^(-3)Z, c≥0 since v<X/r³. Modulo X⁵ after multiplication by 4 yields X|(5Kv−4c). Both terms have denominator dividing r³; c≤4aK³/X<2K/(3r²), Kv≤2X/C, and thus |5Kv−4c|<X/r³. Hence equality holds: 5Kv=4c; substitution yields 16aK³=v(4+5KX). Put integer h=rK and V=r²v. Clearing denominators gives 16ah³=V(4r+5hX). The divisor 4r+5hX has gcd with h at most 4r, hence gcd with h³ at most 64r³. Therefore 4r+5hX divides 1024ar³, impossible since X≥C.

C2. If 3aK²≥X/(2r²), then t≤6ar²X/C, and inverse mod X³ gives t+3aK²=cX with c∈r^(-2)Z positive. Exact multiplication:
3b^n=X³[3c+4Kt+(2Kc+3K²t)X].
Write 3c+4Kt=dX with d∈r^(-2)Z positive. If n<5m', N<X⁵ gives K²t<X. As t≥1/r, K²<rX, so c=(t+3aK²)/X<1+3ar (t<X because K≥1), and 4Kt<4 sqrt(6a)r sqrt X. These imply 0<3c+4Kt<X/r², contradiction. Hence n≥5m'. Exact next carry X|(ad+2aKc−t²), multiplied by 12K and simplified:
12K(ad+2aKc−t²)=ct+12aKd+(8c²−3dt)X.
Thus X|(ct+12aKd) with denominator dividing r³. But ct≤(36a²r⁴/C²+3a/C)X and Kd≤3/C+9ar^(3/2)X/C^(3/2)+4X/C (use K²t≤X²/C and K²≤rX²/C). Hence 0<ct+12aKd<X/r³, contradiction.

All claims of numerical strict inequalities above are immediate for C=2^40(ar)^40 and X≥C (a,r≥1); no optimized constants claimed. This completes proof for arbitrary FIXED POSITIVE residue r and both signs. The reduction to m−L ensures K is large enough that each exact next carry is admissible without losses depending on growing m.

Scope: relative to the earlier ±1 theorems this allows any fixed positive residue, and even a slowly growing r provided the explicit C and L are respected. The negative residue is treated in Part II below.

## Part II. Negative residue

Theorem. With b≥2,a,r≥1, gcd(a,b)=gcd(r,b)=1, C=2^40(ar)^40, L=ceil(log_b(16ar^5)), let m−L≥3 and X=b^(m−L)≥C. For any k≥1 and D=k b^m−r>0, if D² divides N=b^n±a>0, then N>b^(6(m−L))/C. The companions for positive fixed residue give the same result for any D≡±r mod b^m, without restriction on its high part k, primality, or cofactor. For a,b fixed and r moving, the explicit constants give n≥6m−70 log_b r−O_(a,b)(1) whenever the stated size threshold is met (with the harmless +a fixed shift adjustment). In particular any r=b^o(m) has the sixth-exponent cutoff up to o(m).

Proof. Use the same localization convention as Part I: write K=k b^L/r≥16ar^4, P=r²N/D² positive integer, N=(1−KX)²P, m'=m−L. K∈r^(-1)Z, gcd(r,X)=1; a carry with denominator dividing r^h is congruent to zero mod X in Z[1/r] precisely if it lies in (X/r^h)Z. Assume N≤X⁶/C. We use (1−KX)²≥(3/4)K²X² throughout (or the weaker half). Initially n≥2m', P≡±a mod X. For positive shift P=a is impossible: clearing denominators gives r² b^n=a(rK)X((rK)X−2r). The last factor exceeds 2r² but divides r² b^n; any prime it shares with b is 2, with valuation 1 if b even (m'≥3). Thus P≥X+a for plus or P≥X−a for minus. Since K large, b^n≥(3/4)K²X³/2−a>X³ and n≥3m'. Inverse formula P≡±a(1−KX)⁻² mod X^j holds whenever n≥jm'.

## A. Large K≥X/(4ar), both signs

N≥K²X³/4≥X⁵/(64a²r²), hence n≥4m'. Also P≤32a²r²X²/C. Write P=±a+wX, w≥1 integer and w≤33a²r²X/C<K. In both cases c∈r^(-1)Z positive, cX≤3aK, P≥wX/2. Then N≥c²wX⁵/(36a²), c²w≤36a²X/C, cw≤36a²r X/C, c≤6a sqrt(X/C).
Positive shift: 2aK=w+cX. Exact expansion:
(2a)²b^n=(−3aw²−4a²c)X²+(w³−2acw)X³+(ac²+2cw²)X⁴+c²wX⁵.
Negative shift: 2aK+w=cX. Exact expansion:
(2a)²b^n=(3aw²+4a²c)X²+(w³−2acw)X³+(−ac²−2cw²)X⁴+c²wX⁵.
In both, gcd(a,X)=1 gives 3w²+4ac=dX with positive d∈r^(-1)Z. Next carry after multiplying by 3 gives X|(10acw+3ad) in plus or X|(−10acw+3ad) in minus. Since
10acw+3ad≤[360a³r/C+9a(33a²r²/C)^2+72a³/C]X<X/r,
both rational expressions must vanish. First strictly positive, impossible. In minus case, equality yields c(10wX−12a)=9w², impossible since 12a≤wX, c≥1/r and w<X/r (left ≥9wX/r>9w²).

## B. Small K<X/(4ar), positive shift

Inverse mod X² gives P=a+2aKX+tX², t∈r^(-1)Z≥0 (positive lower part <X²/r). If t=0, exact product yields b^n=aK²X²(2KX−3); clear denominators r³, so 2(rK)X−3r divides r³ b^n but exceeds 3r³ and has no common prime with b except 3, with valuation 1 if 3|b. Impossible. Thus t≥1/r, P≥tX², K²t≤2X²/C, n≥4m'.

B1. If 3aK²<X/(2r²), inverse mod X³ gives P=a+2aKX+3aK²X²+wX³ with w∈r^(-2)Z≥0, since lower part lies in (0,X³/r²). If w=0, exact product gives b^n=aK³X³(3KX−4). Clearing denominators r⁴ gives factor 3(rK)X−4r dividing r⁴ b^n, but this factor exceeds 4r⁴ and its only possible prime common to b is 2, with valuation 2 when b even, m'≥3. Impossible. Thus w≥1/r², P≥wX³. Consequently N≥(3/4)K²X⁵/r²>X⁵ and n≥5m'. Also w≤2X/(CK²)<X/r³. Exact equality:
b^n=(w−4aK³)X³+(3aK⁴−2Kw)X⁴+K²wX⁵.
Mod X⁴ gives 4aK³=w+cX, c∈r^(-3)Z≥0. Next carry after multiplying by 4 gives X|(4c+5Kw). But 0<c+Kw, c≤4aK³/X<2K/(3r²), Kw≤2X/C, and K<sqrt(X/(6ar²)), hence 0<4c+5Kw<X/r³. Denominator divides r³, contradiction.

B2. If 3aK²≥X/(2r²), then t≤12ar²X/C<X/(2r²), and inverse mod X³ gives 3aK²=t+cX, c∈r^(-2)Z positive. Exact product:
3b^n=X³[−3c−4Kt+(2Kc+3K²t)X].
Write 3c+4Kt=dX with d∈r^(-2)Z positive. If n<5m', then N<X⁵+a implies K²t<3X, so c≤3aK²/X<9ar and 4Kt<12 sqrt(6a)r sqrt X. As these sum to less than X/r², contradiction. Thus n≥5m'. Next carry gives X|(−ad+2aKc+t²), after multiply by 12K:
12K(−ad+2aKc+t²)=−ct−12aKd+(8c²+3dt)X.
Hence X|(ct+12aKd), denominator divides r³. But ct≤6aX/C and Kd≤9a(2r)^(3/2)X/C^(3/2)+8X/C since K²≤2rX²/C. Positive expression <X/r³, contradiction.

## C. Small K<X/(4ar), negative shift

Inverse mod X² gives P=−a−2aKX+tX², t∈r^(-1)Z≥1/r; as 2aK<X/(2r), P≥tX²/3. Hence K²t≤4X²/C and n≥4m' (because K large and P≥X²/(3r)).

C1. If 3aK²<X/(2r²), inverse mod X³ gives P=−a−2aKX−3aK²X²+vX³, v∈r^(-2)Z≥1/r². The lower-part magnitude is <3X³/(4r²), so P≥vX³/4≥X³/(4r²). Consequently N≥(3/16)K²X⁵/r²>X⁵, n≥5m'. Also v≤6X/(CK²). Exact expansion:
b^n=(v+4aK³)X³+(−2Kv−3aK⁴)X⁴+K²vX⁵.
Mod X⁴ gives v+4aK³=cX with c∈r^(-3)Z positive. Next carry after multiplying by 4 gives X|(4c−5Kv). Since c≤6/C+2K/(3r²), Kv≤6X/C, and K<sqrt(X/(6ar²)), absolute value <X/r³. Thus 4c=5Kv; substitution gives 16aK³=v(5KX−4). Let h=rK,V=r²v be positive integers. Then 16ah³=V(5hX−4r), and gcd(h³,5hX−4r)≤64r³, so 5hX−4r divides 1024ar³, impossible.

C2. If 3aK²≥X/(2r²), then t≤24ar²X/C<X/(2r²), inverse modulo X³ gives t+3aK²=cX, c∈r^(-2)Z positive. Exact expansion:
3b^n=X³[3c−4Kt+(−2Kc+3K²t)X].
Write 4Kt−3c=dX, d∈r^(-2)Z positive because 3c≤3t/X+9aK²/X<3t/X+9K/(4r)<4Kt (t≥1/r). If n<5m', N<X⁵ gives K²t<4X, hence 4Kt<16sqrt(6a)r sqrt X<X/r², contradicting d≥1/r². Thus n≥5m'. Next carry yields X|(−ad−2aKc−t²), multiply by 12K:
12K(−ad−2aKc−t²)=−ct−12aKd−(8c²+3dt)X.
Hence X|(ct+12aKd), denominator divides r³. But ct≤(576a²r⁴/C²+12a/C)X and Kd≤16X/C, so positive expression <X/r³, contradiction.

All numerical inequalities follow from C=2^40(ar)^40 and X≥C. This completes proof. The explicit m−L≥3 hypothesis ensures every exceptional small factor has the claimed exact valuation even for composite b with a huge value; it is automatic from X≥C for b=2.

Scope: combines with arbitrary fixed positive residue result. Still no generic exclusion for r large comparable with b^m, nor a fixed-shift squarefree-infinitude proof. The algebra and bounds in both parts passed independent audit.

## Improved polynomial constants (important moving-residue corollary)
In both this theorem and the rational negative-residue companion, replace C by C*=2^16 a^4 r^6 and L by L*=ceil(log_b(4r²)). Now K≥4r; retain m−L*≥3 and X≥C*. All proofs and numerical inequalities continue with one simplification to B1 here (positive shift, positive residue): in P=R+wX³ with w∈r^(-2)Z≥0, if w=0 then exact product gives b^n=aK³X³(4+3KX). Clearing denominators r⁴ shows integer factor 4r+3(rK)X divides r⁴b^n; its only possible prime common to b is 2, with valuation precisely 2 when b even, since m'≥3. Hence factor≤4r⁴, impossible. Therefore w≥1/r², P≥wX³, and N≥K²X⁵/r²≥16X⁵, implying n≥5m' directly. Delete the entire 4aK³<X/(2r³) split and its X^(16/3)/r⁴ estimate: after this, continue with c=(4aK³+w)/X and the same carry contradiction.

All lower size admissibilities previously using K≥16ar^4 only require K≥4r: K²/(2r)>1, K²/(2r²)≥8, (3/16)K²/r²≥3. The tightest remaining size inequality in any n<5m' contradiction is 16sqrt(6a)r sqrt X < X/r², which follows from sqrt X≥256 a² r³. A cases: coefficients divided by X, multiplied by r, are bounded by 432a³r²/C*+9801a⁵r⁵/(C*)²<0.007; d≥0 uses 4ac<X/r (C*≫a²r); w<K uses C*>132a³r³. For B1/C1 final carry magnitude, K≤sqrt(X/(6ar²)) and bounds c≤2K/(3r²)+6/C*, Kw or Kv≤6X/C* give an upper bound after division by X/r³ of 8/[3sqrt(6aX)]+24r³/(C*X)+30r³/C*<0.01. The analogous B2/C2 carry sums ct+12aKd have bounds listed in each proof; multiplying coefficients by r³ and substituting C* gives values <0.01, e.g. the term 9a(2r)^(3/2)r³/(C*)^(3/2) times 12a vanishes rapidly. Extra terms 3+9ar or 27ar in n<5m' contradictions are <X/(2r²), and square-root terms <X/(2r²) from stated C*. Exceptional short factor bounds are at most 4r⁴ and X≥C*≫r⁴. All elementary inequalities are therefore valid with these improved constants.

Consequence: for both D=±r+k b^m and both shifts ±a, the exact bound N>b^(6(m−L*))/C* gives n≥6m−18 log_b r−O_(a,b)(1). For moving r=b^{o(m)} this remains n≥(6−o(1))m. The thesis now also holds uniformly for r up to roughly b^{m/8} subject to the explicit X,m' thresholds. Generic large residues remain uncontrolled. The improved constants passed independent audit.

Improved-constant combined rational theorem computational check PASS: 36,144,376 exhaustive candidate pairs, both signed residues and both signed shifts, a∈{1,3}, r∈{1,3,5,7}, b=2. Most m deliberately below proved asymptotic threshold. Given max n per parameter, tested all k passing the coarse quotient bound Q≥ceil((X±a)/r²), and all n≥3(m−L*). Reproducible Python equivalent:

    total=0
    for a in (1,3):
      for r in (1,3,5,7):
        C=65536*a**4*r**6
        L=(4*r*r-1).bit_length()
        mmax={1:20,3:27,5:29,7:31}[r]
        for e in (-1,1):
          for s in (-1,1):
            for m in range(L+3,mmax+1):
              X=1<<(m-L); Y=1<<m
              nmax=(X**6//C-s*a).bit_length()-1
              nmin=3*(m-L)
              if nmax<nmin: continue
              Nmax=(1<<nmax)+s*a
              qmin=max(1,(X+s*a+r*r-1)//(r*r))
              k=1
              while (k*Y+e*r)**2*qmin<=Nmax:
                ds=(k*Y+e*r)**2
                z=pow(2,nmin,ds)
                for n in range(nmin,nmax+1):
                    assert (z+s*a)%ds!=0,(a,r,e,s,m,k,n)
                    z=2*z%ds
                    total+=1
                k+=1
    assert total==36144376

Implementation note: when X^6//C−s*a is nonpositive, the Python bit_length() convention can overstate nmax by at most 1; such rows still fail nmax≥nmin because nmin≥9. This scan establishes no infinite result; it checks signs/quantifiers and small parameter boxes.

## Small rational residue extension

Theorem. Let b≥2,a,r,s≥1, gcd(b,ars)=1. For either sign ε and either sign σ, suppose D is a positive integer, sD=εr+k b^m with integer k≥1, and D² divides N=b^n+σa>0. Put
  L=ceil(log_b(4 r²s)), C=2^16 a^4 r^6 s^8.
If m−L≥3 and X=b^(m−L)≥C, then
                    N > b^(6(m−L))/(s² C).
In particular n≥6m−18 log_b r−16 log_b s−O_(a,b)(1), uniformly for moving r,s in the explicit range. This handles signed rational residues ±r/s modulo b^m, with no bound on k or cofactor. A residue with both r,s=b^{o(m)} still has the sixth-depth cutoff. If r/s varies, the high part condition k≥1 matters.

Proof via a coefficient extension of the two rational-residue carry theorems. Let E=sD, u=s², A=s²a. Then E² divides M=s²N=u b^n+σA, E=εr+k b^m. It is enough to extend the theorem for M=b^n±A to general 1≤u≤A with gcd(A,b)=gcd(r,b)=1 (no gcd(u,b) needed). Take C=2^16 A^4 r^6, L=ceil(log_b(4r² sqrt(u))), X=b^(m−L)≥C, m'=m−L≥3, K=k b^L/r≥4r sqrt(u), P=r² M/E² integer, so M=(1±KX)²P. The localization congruences in Z[1/r], inverse series and every polynomial carry identity of the two earlier proofs hold verbatim after replacing the monomial b^n by u b^n and the fixed shift a by A. The following explicitly checks the only places the coefficient could affect their use (with the improved constants and exceptional-factor simplification of positive-residue B1).

1. Admissibility at low n: since (1±KX)²≥(3/4)K²X² and K≥4r sqrt(u), M≥(3/4)K²X² before any inverse. Thus u b^n=M−σA>u X²/2 and n≥2m'. As before P≡σA mod X. The exceptional P=A (positive shift) is impossible by item 4; P≥X±A≥X/2, hence u b^n≥(3/8)K²X³−A>u X³/2 and n≥3m'.

2. Every large-K case has M≥ X⁵/(64 A²r²), so M−σA>u X⁴/2 because X≥C and u≤A. Thus n≥4m'. In every small-K case, as established in those proofs, P≥X²/(3r) once the exceptional t=0 is ruled out. Hence M≥(1/4)K² X⁴/r≥4u r X⁴ and n≥4m'. In B1/C1 (the small K² branch), once exceptional w=0 is ruled out where necessary, the weakest lower bound is P≥X³/(4r²), so M≥(3/16)K²X⁵/r²≥3u X⁵ and n≥5m'. This covers all of the next carries in B1/C1.

3. In B2/C2 (large K² branches, where 3AK²≥X/(2r²)), to infer n≥5m' suppose n<5m'. Then M<u X⁵+A. Every prior inequality K²t≤4M/X⁴ (or better) implies K²t<6u X. Since t≥1/r, K²<6ur X. Also K≥sqrt(X/(6A r²)), so 4Kt<24u sqrt(6A)r sqrt X. In those branches where first carry is dX=3c+4Kt, c is either (3AK²−t)/X or (3AK²+t)/X; hence c<1+18Aur (using t/X≤6u/K²<1). In branches where first carry is dX=4Kt−3c>0, the first expression is even smaller. Therefore in all cases
0<dX<3+54Aur+24u sqrt(6A)r sqrt X<X/r²,
since sqrt X≥256 A²r³ and u≤A (the large square-root term divided by X/r² is ≤24sqrt(6)/256<0.23; constant term <0.001). But d∈r^(-2)Z positive, contradiction. Hence n≥5m'. All later carry contradictions, denominator thresholds and size bounds use M itself, not u b^n, and so remain unchanged.

4. In the initial P=A and exceptional t=0 or w=0 cases, the factor arguments in the earlier proofs clear denominators r^j, j=2,3,4, to exhibit a positive integer factor of r^j u b^n of the form hX±2r, 2hX±3r or 3hX±4r, where h=rK positive integer. Since gcd(r,b)=1 and m'≥3, common primes with b are confined respectively to 2,3,2 with valuation at most 1,1,2. Thus each factor is at most 4r⁴u. In fact each exceeds X−4r, and X≥65536 A⁴r⁶≫4r⁴u+4r, contradiction. This includes the added positive residue B1 identity M−A=A K³X³(4+3KX) at w=0.

Everything else is independent of the leading coefficient: signs, normalized bounds K²t≤2X²/C or ≤4X²/C, C1/B1 cofactor coefficients, positivity, gcd contradiction and short-carry magnitudes. Thus the same exact proof gives M>X⁶/C. Substituting u=s²,A=s²a yields L=ceil(log_b(4r²s)), C=2^16 a⁴r⁶s⁸; divide M by s² to obtain claimed N bound. Finally N≤(a+1)b^n for either shift, so n≥6m−18log_b r−16log_b s−O_(a,b)(1), with strict inequalities in the raw result.

Scope: the theorem excludes actual square divisors in the small rational-residue corridor, at depth exceeding roughly n/6 after height corrections, while arbitrary generic residues remain unaffected. No claim of fixed-shift squarefree infinitude. The coefficient extension passed an independent algebraic audit.

## Supplementary exact rational-residue scan

PASS 5,917,486 candidate pairs for b=2, genuinely nonintegral residue denominators s=3,5, both signed residues and both signed shifts. Boxes below; most m below theorem threshold. Requires s | E and tests actual D=E/s. Reproducible Python equivalent:

    total=0
    for a,r,s,mmax in [(1,1,3,27),(3,1,3,27),(1,3,5,35),(1,5,3,35),(3,3,5,36),(3,5,3,36)]:
        C=65536*a**4*r**6*s**8; U=s*s
        L=(4*r*r*s-1).bit_length()
        for e in (-1,1):
            for sign in (-1,1):
                for m in range(L+3,mmax+1):
                    X=1<<(m-L); Y=1<<m
                    nmax=(X**6//(U*C)-sign*a).bit_length()-1
                    nmin=3*(m-L)
                    if nmax<nmin: continue
                    Nmax=(1<<nmax)+sign*a
                    qmin=max(1,(X+sign*U*a+r*r-1)//(r*r))
                    k=1
                    while (k*Y+e*r)**2*qmin<=U*Nmax:
                        E=k*Y+e*r
                        if E%s==0:
                            ds=(E//s)**2; z=pow(2,nmin,ds)
                            for n in range(nmin,nmax+1):
                                assert (z+sign*a)%ds!=0,(a,r,s,e,sign,m,k,n)
                                z=2*z%ds
                                total+=1
                        k+=1
    assert total==5917486

## High-part corollary (avoid all contraction loss)
If the original high part k already satisfies k≥4r²s, choose L=0: then K=k/r≥4r s=4r sqrt(u), every proof bound is valid with X=b^m, m≥3. Thus if b^m≥65536 a⁴r⁶s⁸,
                     N>b^(6m)/(65536 a⁴r⁶s^10),
                     n≥6m−6log_b r−10log_b s−O_(a,b)(1).
For integer residue s=1 this reduces to the moving-residue loss 6log_b r rather than 18; it naturally applies to genuine high owners D≫r² b^m. Large generic residues, for which r or s violates the small-height requirement, remain open. This corollary introduces no new carries or assumptions beyond the explicit high-part threshold.

