# Integral trace Pell descent and exact prime-root resonance classification at arbitrary cofactor heights

2 January 2027. This uses a different mechanism from the asymptotic Vieta ratio descent: when the reduced cofactor difference is 1, 2 or 4, the trace parameter is integral, so elementary integer descent gives an exact classification WITHOUT any lower logarithmic cofactor height, upper exponent range or growth assumptions. It yields a genuine arithmetic restriction for very high actual squareowners (even small or polynomial cofactors). It is a joint actual-pair theorem, not isolated owner exclusion.

## 1. Arbitrary actual pairs, exact integral descent

Let positive integers N_1>N_2 have difference h>0 and actual factorizations
    N_1=A_1 X²,  N_2=A_2 Y²,
with distinct X,Y>1 and min(A_1,A_2)>h. Put Q=|A_1−A_2|, U=A_1+A_2, ε=sign(A_1−A_2). Here Q>0 because Q=0 would imply A_2|h contrary to 0<h<A_2. Let
    g=gcd(A_1,A_2), q=Q/g, T=2U/Q.
The reduced difference q belongs to {1,2,4} if and only if T is an integer: write A_i=g a_i, gcd(a_1,a_2)=1, so q|2(a_1+a_2) iff q|4a_2 iff q|4. Assume this condition. Then T>2 is integer and set S=X+Y,V=|Y−X|. The exact row difference and h<A_2 give sign(Y−X)=ε. As previously calculated,
    S²+V²−T S V=C,     C=4εh/Q,
so C is an integer and
    |C| < 4 min(A_1,A_2)/Q = T−2.
We show directly that the positive pair S>V>0 necessarily descends to a zero under a finite number of integer steps.

For any ordered positive integer solution S≥V>0 of this same conic, if S≤(T−1)V then with u=S/V∈[1,T−1],
    C/V² = u²−T u+1 ≤2−T
because this convex quadratic is at most its equal endpoint values. This contradicts |C|<T−2. Thus S>(T−1)V. The next term V'=T V−S is an integer less than V, and the conic is preserved upon replacing (S,V) by (V,V'). If V'<0, then C=V²−S V'≥1+S>T−2, again impossible. Consequently 0≤V'<V. Continue until V'=0, which must occur by strict decrease of positive integers. The initial C cannot be negative; in particular A_1>A_2 (and Y>X). At the terminal step C is a positive square.

This is exactly the zero branch of the earlier Vieta theorem, but here it is established unconditionally for ALL sizes under the integral trace hypothesis, not merely if an asymptotic gap fails. Its exact identities, also obtainable by reversing the integer recurrence, are
    hQ a square, Q|4h,
    4M=h P_j(T) with odd j≥3, M=(N_1+N_2)/2,
    X=sqrt(h/Q) Z_j(T),    Y=sqrt(h/Q) W_j(T).
Here the monic trace polynomial is P_0=2,P_1=T,P_(j+1)=T P_j−P_(j−1); the odd-degree monic integral polynomials W_j,Z_j of degree (j−1)/2 satisfy
    P_j(T)−2=(T−2)W_j(T)²,   P_j(T)+2=(T+2)Z_j(T)².
For completeness these root formulas follow immediately from 4N_1=h(P_j+2), 4N_2=h(P_j−2), and T±2=4A_(1,2)/Q. The prior zero-resonance calculation applies with T integer and first zero index i≥2; then j=2i−1. No bound on i is required.

## 2. If at least one normalized root is prime, only two exact cofactor gaps are possible

Under §1 suppose at least one of X,Y is prime. Since g divides both N_i, write h'=h/g a positive integer; h'<min(a_i), so min(a_i)≥2. The square condition hQ gives h' q a square and t=sqrt(h/Q)=sqrt(h'/q)>0 rational.

We first show the trace index j is an odd prime, with no large-height qualification. For odd j=m k with odd m,k≥3, the identities
    W_j(T)=W_m(T) W_k(P_m(T)),    Z_j(T)=Z_m(T) Z_k(P_m(T))
hold by symmetric Laurent quotients, as in the previous prime-root trace proof. Both factors are integers >1; for real T integer ≥3 their positive values obey W_s(T)≥T+1 and Z_s(T)≥T−1 for every odd s≥3 (directly from Laurent quotient or monotonicity in s). If q=1 or2 then h' q square implies t is a positive integer (for q2 write h'=2 z²). Thus the product is composite. If q=4, then h'=z² and t=z/2. Since A_1>A_2 and gcd(a_1,a_2)=1, a_2 odd and ≥3, so T=a_2+2≥5. Both trace factors are then >2, and the sole possible denominator 2 cannot reduce their product to a prime. Therefore composite j is impossible in all cases.

Now let j odd prime. If q=1 or2, t integer and W_j,Z_j>1, so primality forces t=1. Thus h'=q, equivalently Q=h. If q=4, T=a_2+2 is odd, T≥5, t=z/2. For odd prime j≠3, the trace recurrence at odd T has modulo-two period 3 with values 0,1,1, so P_j(T) is odd. The identities (T±2)W_j² or Z_j² then force both W_j,Z_j odd. Integrality of the prime root implies z even and hence t integer, so again t=1, h'=q=4, Q=h. If q=4 and j=3, W_3(T)=T+1, Z_3(T)=T−1 are even and at least 4. The prime root is z times one of these divided by 2, a product of positive integers with the second factor ≥2. Thus z=1, t=1/2, h'=1 and Q=4h.

In conclusion the ONLY possibilities are
    (I) Q=h, t=1, j odd prime;
    (II) Q=4h, t=1/2, j=3, T odd≥5.
In (I), X,Y have the SAME parity, since W_j and Z_j are congruent polynomials modulo2 (their symmetric Laurent sums differ only in signs). In (II), X=(T−1)/2,Y=(T+1)/2 are consecutive integers; the exact parametrization is
    A_1=h(T+2), A_2=h(T−2),
    N_1=h(T³−3T+2)/4, N_2=h(T³−3T−2)/4.
In particular if N_i∼F then A_i are comparable, uniformly for T≥5, to h^(2/3) F^(1/3) and in particular ≫F^(1/3). This explicit branch does not occur in the near-maximal-root upper-cofactor region A_i=o(F^(1/3)).

## 3. Actual same fixed shift along divisibility chains

Fix signed odd nonzero c, take F_1|F_2→infinity with 8|F_1 and K=F_2/F_1 divisible8, normalize K=f w². Consider actual original rows F_1+c=A x², F_2+c=B y², with original later root y prime. Let h=|c|(K−1). Suppose h<min(f A,B), and let Q=|f A−B|, g=gcd(f A,B). The normalized roots w x and y are automatically distinct and have OPPOSITE parity (w even, original roots odd); the prime y is one of the two ordered normalized roots. If both normalized cofactors are o(F_2^(1/3)), §2 prohibits q=Q/g∈{1,2,4}: case (I) violates opposite parity and case (II) violates cofactor height. This is a literal reduced-gap exclusion at arbitrary cofactor heights. In particular:
    |f A−B| / gcd(f A,B) cannot equal 1, 2 or 4.
There is no requirement H≫sqrt(log F), and no restriction on f modulo8. Even without the upper cofactor height, the only integral-trace possibility is the explicit consecutive-root branch (II).

If y is not required prime, the integral descent §1 still forces exact resonance, so all the previous local mod8/3/5 nonresonance filters apply without lower-height restrictions whenever h<min normalized cofactors and q∈{1,2,4}. In particular every fixed dyadic power-of-two base and odd c with K divisible8 excludes this q menu immediately via mod8, no upper cofactor scale needed. The actual factorial exterior prime-squareowner case fits the stronger prime branch and does not need any f residue restriction.

These are exact arithmetic restrictions on actual cofactor ratios and chosen roots, including genuinely small cofactors. They do not show that arbitrary owners must have integral trace parameters or small reduced differences, and do not establish fixed-shift squarefree infinitude.
