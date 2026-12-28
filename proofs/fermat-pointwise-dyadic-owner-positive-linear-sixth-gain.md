# A genuine positive linear gain beyond the sixth-exponent square-owner bound

Unconditional pointwise partial result, 28 December 2026. No restriction on the odd part of the owner or actual cofactor. Uses classical Ridout for the single **fixed** quadratic irrational sqrt(6), not a moving-target or proposed effective theorem. It does not settle generic high-index isolated owners.

**Theorem.** Fix an integer b>=2. There exists m_0(b) such that for every m>=m_0(b), every positive integer k, D=1+k b^m and every n with

                         D^2 | b^n+1,

we have n > (73/12)m. In particular for b=2, any true square owner p with sufficiently large m=v_2(p-1) has m < (12/73)n. This is a fixed positive linear gain over the prior coefficient six, without a cofactor-shape or primality restriction. No effective threshold is asserted, because of Ridout.

## Setup and exact identities

Set eta=1/12, X=b^m, N=b^n+1=D^2 Q. Suppose (for contradiction) unbounded m and n<=(6+eta)m. The [prior unconditional explicit bound](fermat-pointwise-dyadic-owner-sixth-bound.md) supplies n>=6m-O_b(1), so j=n-6m is integer with a **fixed lower bound** and j<=eta m. Thus b^j has denominator bounded by a fixed power of b and magnitude <=X^eta. In particular n>=5m for large m, all reductions modulo X^ell, ell<=5, are available, and N<=2 X^(6+eta).

As before Q>1 (if Q=1, factor (D-1)(D+1)=b^n and note all primes of b divide D-1; gcd(D-1,D+1)|2, and for b even X is divisible by 4). Since Q≡1 mod X, Q>=X+1. The inverse expansion is Q≡sum_{i=0}^{ell-1}(-1)^i(i+1) k^i X^i (mod X^ell).

We use the exact carry identities from the prior sixth-gap proof, all independently symbolically verified. Their derivations are repeated below where needed.

## 1. k<X^(1-eta): small and middle regimes

For large X, k<X/4. Consequently Q>=1+(X-2k)X>X^2/2.

### 1a. 3k^2<X/2

The residue R=1-2kX+3k^2X^2 modulo X^3 is positive and smaller than X^3, so Q>=R>=k^2X^2. If 4k^3<X/2, the modulo-X^4 inverse residue is R-4k^3X^3, negative of absolute value less than X^4/2, whence Q>X^4/2. Since N>=k^2X^2 Q, k^2<=4X^eta. But D=1+kX divides b^j X^6+1. For j>=0 multiply by k^6 and use kX≡-1 mod D to obtain D|(b^j+k^6), a positive integer O(X^(3eta))<D. For j<0 clear its fixed bounded denominator b^(-j) first, obtaining D|(1+b^(-j)k^6), the same contradiction.

Otherwise k>=(X/8)^(1/3) and k<sqrt(X/6). Write Q=R+wX^3 with w>=0. From the inverse residue modulo X^4 obtain 4k^3+w=aX, a positive integer. Expansion of D^2Q gives
 b^n=(4k^3+w)X^3+(3k^4+2kw)X^4+k^2wX^5.
Since n>=5m, X|(a+3k^4+2kw); multiplying by four and substituting gives X|(4a+5kw). But
 kw<=kQ/X^3<=2 X^(1+eta)/k=O(X^(2/3+eta))=o(X),
 a=4k^3/X+w/X=O(sqrt X)+O(X^eta/k^2)=o(X).
Thus 0<4a+5kw=o(X), impossible.

### 1b. 3k^2>=X/2

Write Q=1-2kX+tX^2 with integer t>=1. Because Q>X^2/2 and k<X/4, t<=2Q/X^2, and
 k^2 t<=4 X^(2+eta).

From the exact equality and successive reductions modulo X^3,X^4,X^5, obtain integers a,c,d:
 (1) 3k^2=aX+t,
 (2) 4kt=3a+cX,
 (3) 2ak=t^2+c+dX.
Indeed expanding D^2Q, substituting (1), and multiplying by three gives
 3b^n=X^3[-3a+4kt-2akX+atX^2+t^2X],
 from which (2) and (3) follow. Substituting both yields
 (4) at-d=B X, B=3b^j.
The signed a,d are permitted; c>0 eventually because 3a<=9k^2/X=o(k) and t>=1. If a=0 then t=3k^2, and the exact equality b^n=k^3X^3(4+3kX) is impossible: no odd prime of b divides 4+3kX, and if b is even its exact 2-adic valuation is 2 for large m, so this factor could only equal 4. Thus a!=0.

Define L=8a^2-3ct-12dk, an integer. Multiplying (3) by k, and substituting (1),(2), yields
 (5) X L=at+12ck.
Combining (1)-(5) gives the exact identity
 (6) 2ak+t^2+17c=(17B-L)X^2.
For example use at+12ck=17at+(16t^2-36ak)/X, substitute (3), then (4). A symbolic certificate is recorded in the [prior unbounded-sixth-gap proof](fermat-pointwise-dyadic-owner-unbounded-sixth-gap.md).

#### Middle range X^(1/2+eta)<k<X^(1-eta)

Here t<=4X^(2+eta)/k^2<=4 X^(1-eta), so a>0 eventually. Also c>0. Consequently (6) has positive left side, and
 2ak/X^2<=6 k^3/X^3<=6X^(-3eta),
 t^2/X^2=O(X^(-2eta)),
 c/X^2<=4kt/X^3=O(X^(-1+eta)/k)=o(1).
Thus 0<17B-L=o(1). But B has a denominator bounded by a fixed power of b, and L is an integer. This contradicts discreteness.

#### Near-square range sqrt(X/6)<=k<=X^(1/2+eta)

Put z=t/X, U=17B-L. Then
 z=O(X^eta), a=O(X^(2eta)), c=O(X^(1/2+2eta)).
From (6) we obtain
 |z^2-U|=O(X^(-3/2+3eta)).
From the exact product expansion above, dividing by X^6 and using 3k^2=(a+z)X, t=zX, gives
 z^2+az-B=3a/X^3-6k(t-k^2)/X^3=O(X^(-3/2+3eta)).
Subtracting, az-(B-U)=O(X^(-3/2+3eta)). This rational has denominator dividing C_b X for a fixed integer C_b, since a,L are integers and B has bounded denominator. At eta=1/12 the error is O(X^-5/4)=o(1/X), so it must vanish exactly. Hence z=(B-U)/a has denominator O(X^(2eta)) since a!=0. Now z^2-U has denominator O(X^(4eta)), whereas its absolute bound is O(X^-5/4); hence it too vanishes exactly. Thus z^2+az=B.

Substitute in the original full expansion
 b^n=(t-3k^2)X^2+2k(t-k^2)X^3+k^2tX^4.
The last term equals (a+z)zX^6/3=B X^6/3=b^n. The remainder therefore forces 2k(t-k^2)=a. Since a is a nonzero integer and |a|=O(X^(2eta))=o(k), this is impossible.

This exhausts k<X^(1-eta).

## 2. Large-k range k>=X^(1-eta)

Because Q<=N/(k^2X^2)<=2X^(2+3eta), write uniquely
 Q=1+wX+vX^2, 0<=w<X, v>=0 integers, v=O(X^(3eta)).
The mod-X^2 inverse residue gives 2k+w=cX, c a positive integer. Then 2D=cX^2-wX+2.

We may assume c=O(X^(2eta)). If v>=1 and c>=2, then k>=(c-1)X/2>=cX/4, so N>=c^2 v X^6/16 and c=O(X^(eta/2)). If v>=1,c=1 the bound is automatic. If v=0, w>=1. For c>=2 the same k bound gives c^2 w<=32X^(1+eta), so c=O(X^((1+eta)/2)). Should c>=X^(2eta) on an unbounded subsequence, then cw=O(X^(1-eta))=o(X), w=O(X^(1-3eta))=o(X). The old Case-A carry identities (also derived below) give 3w^2=4c+dX, d>=0 for large X since 4c<X, and X|(10cw-3d). As d<=3w^2/X=o(X), this forces 10cw=3d, contradicting 10c<=9w/X. Hence c<X^(2eta) eventually in this case as well.

### A second small polynomial in z=w/X

Expand the exact equality
 (cX^2-wX+2)^2(1+wX+vX^2)=4N.
The nonconstant coefficients at X^2, X^3, X^4, X^5, X^6 are respectively
 4(c+v)-3w^2,
 w^3+2cw-4wv,
 c^2-2cw^2+(w^2+4c)v,
 c^2w-2cwv,
 c^2v.
(The X coefficient is zero.) The reductions modulo X^3,X^4 give
 3w^2=4(c+v)+dX,
 X | (w^3+2cw-4wv-d).
Multiplying the second congruence by three and substituting the first yields
 X | ((10c-8v)w-3d).
Let E=((10c-8v)w-3d)/X, an integer. Set z=w/X (0<=z<1). The substitution for d gives the **exact** identity
 g(z)=12(c+v)/X^2,   g(T)=9T^2-(10c-8v)T+E.
In particular E=O(X^(3eta)). The main full equality, divided by X^6, is
 (c-z+2/X^2)^2(v+z+1/X^2)=4b^j+4/X^6.
Consequently
 f(z)=O(X^(-2+5eta)),   f(T)=(c-T)^2(v+T)-4b^j.
Here the perturbation is bounded by O(((c+1)(v+1)+(c+1)^2)/X^2), using c=O(X^(2eta)), v=O(X^(3eta)).
The coefficients of f have magnitudes O(X^(7eta)) and fixed bounded denominators; g is integral with coefficients O(X^(3eta)). Also g(z)=O(X^(-2+3eta)).

**Small-resultant conclusion.** Clear the fixed bounded denominator of f, producing an integer cubic F. If F and g were coprime, their nonzero integer resultant would admit an integral Bezout expression U(T)F(T)+V(T)g(T). In the 5x5 Sylvester matrix use rows F,TF,g,Tg,T^2g; a cofactor omitting an F row has one F row and three g rows, hence magnitude O(X^(7eta+9eta)); one omitting a g row has two F and two g rows, hence O(X^(14eta+6eta)). The adjugate therefore yields U coefficients O(X^(16eta)) and V coefficients O(X^(20eta)) (degree bounds at most 1,2 respectively). At 0<=z<1 this gives
 0<|Res(F,g)|=O(X^(-2+21eta)+X^(-2+23eta))=o(1)
since eta=1/12<2/23. Contradiction. Thus f and g share a factor over Q.

### Rational roots of g

If g splits into distinct rational roots, their denominators divide 9 and their separation is at least 1/81. From exact g(z)=12(c+v)/X^2 and the factorization, z is within O(X^(-2+3eta)) of one rational root. A distinct rational w/X is at least 1/(9X) away, so equality with that root is forced for large X, contradicting g(z)>0.

If g has a double root r, it is rational of denominator dividing 18. The exact identity becomes (w-rX)^2=4(c+v)/3. Put delta=w-rX, rational of denominator dividing 18 and magnitude O(X^(3eta/2)). Also r=z+O(X^(-1+3eta/2)), so |r|<=2 eventually, and c-r is nonzero (c-z=2k/X>=2X^(-eta) dominates this error).
Substituting w=rX+delta into the exact product gives
 [(c-r)X^2-delta X+2]^2 [(v+r)X^2+delta X+1]=4b^j X^6+4.
Treat both sides as polynomials in a formal variable T evaluated at T=X. Their rational denominators are bounded by a fixed constant, and coefficient magnitudes are O(X^(7eta)): product coefficients are bounded by the square of the O(X^(2eta)) first-factor coefficients times O(X^(3eta)) second-factor coefficients. As 7eta<1, any nonzero difference polynomial, after clearing the fixed denominator, has highest nonzero integer coefficient of magnitude at least 1 and all lower terms bounded by O(X^(7eta)) X^(degree-1); the leading monomial strictly dominates at X. Therefore the polynomial difference must vanish identically. Impossible: the nonconstant first polynomial squared cannot divide the squarefree polynomial 4b^j T^6+4 (characteristic zero).

### Irreducible quadratic g

Since it shares a factor with f, g must divide f over Q. Direct polynomial division gives the coefficient of T in the remainder of f modulo g as
 [c^2-88cv-8v^2-9E]/81.
It must vanish. Consequently the discriminant of g is
 (10c-8v)^2-36E=96(c+v)^2,
so its roots are
 r_±=[5c-4v ± 2 sqrt(6)(c+v)]/9.
Their separation is 4sqrt(6)(c+v)/9. From exact g(z)=12(c+v)/X^2, the distance of z to one of these roots is O(X^-2) (the other root distance is at least half the separation). Thus the rational
 beta = [9w-(5c-4v)X] / [2(c+v)X]
 is within O(X^-2/(c+v)) of either +sqrt(6) or -sqrt(6). Negating numerator if necessary, pass to an approximation to fixed sqrt(6).

Here **classical fixed-target Ridout suffices**, despite the moving raw denominator. Let raw positive denominator H=2(c+v)X=O(X^(1+3eta)), raw numerator A_0, G=gcd(A_0,H), and reduced x/y=A_0/G /(H/G). Its denominator's S-part y_S, where S is the fixed set of primes dividing b, satisfies y_S>=X/G: indeed H_S>=X and G_S<=G. If y stays bounded, convergence to irrational sqrt(6) is already impossible; otherwise take y->infinity. Ridout's S-adic inequality for a fixed algebraic irrational (D. Ridout, *Rational approximations to algebraic numbers*, Mathematika 4 (1957), 125–131, DOI https://doi.org/10.1112/S0025579300001182) with epsilon=1/4 gives eventually
 |sqrt(6)-x/y| >= y^(-9/4) y_S >= (H/G)^(-9/4) X/G
                   >= X H^(-9/4) >> X^(-5/4-27eta/4).
All numerator S-factors can only strengthen this lower bound. For eta=1/12 the exponent is -29/16=-1.8125, strictly greater than -2. This contradicts the upper bound O(X^-2). No uniform-height or moving-target approximation result has been used.

The three root cases exhaust g; hence no large-k range survives either, proving the theorem.

## Scope

The explicit earlier sixth bound remains unconditional with m>=16. The present 73/12 coefficient is stronger for sufficiently large m, but its threshold is ineffective because of classical Ridout; no numerical m_0 or coefficient seven is claimed. It concerns genuine integer equality and every possible owner D congruent to 1 modulo a large radix power, but does not constrain arbitrary large odd residual indices sufficiently to establish squarefree infinitude.
