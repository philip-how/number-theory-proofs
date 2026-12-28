# Pointwise actual square-owner lower slope 32/5 for fixed bases and 45/7 for prime-power bases

Unconditional partial result, 28 December 2026. Strengthens the preceding quarter-gain theorem. Uses exact arithmetic plus classical fixed-target Ridout for sqrt(6). No moving-target or new effective theorem. The result applies to genuine D^2 | b^n+1 with arbitrary D and arbitrary cofactor, and is not a resolution of generic high-index owners.

**Theorem A.** For each fixed integer b>=2, each 0<eta<2/5, and all sufficiently large m, there is no genuine hit D^2 | b^n+1 with D=1+k b^m, k positive integer, n<=(6+eta)m. Thus liminf n/m>=32/5.

**Theorem B.** For every fixed prime-power base b=ell^e, the same conclusion holds for every 0<eta<3/7. Consequently liminf n/m>=45/7. For base2 this is a pointwise upper bound m/n<=7/45+o(1) for the full dyadic depth of any genuine native square owner. It suffices to prove Theorem B for maximal m (k not divisible by b); smaller m inherit the result. All final thresholds are ineffective.

## Setup

Set X=b^m, N=b^n+1=D^2 Q, j=n-6m and B=3b^j. Suppose unbounded counterexamples for fixed eta. The explicit earlier sixth bound gives j>=-O_b(1), so b^j has a fixed bounded denominator and magnitude <=X^eta. Also n>=5m eventually, N<=2X^(6+eta). As before Q>1, Q≡1 mod X and Q>=X+1. We use the exact inverse residues and validated carry identities from the preceding drafts. All eta considered satisfy eta<1/2.

Subsequence dichotomy: either k/X is bounded below by a positive constant, or k=o(X). This avoids losing a power of X in the division between the large and intermediate regimes used in earlier proofs.

## 1. k=o(X): small and middle regimes

For large X, k<X/4, and Q>X^2/2 by the mod-X^2 residue.

### 1a. 3k^2<X/2

Let R=1-2kX+3k^2X^2. The mod-X^3 residue gives Q>=R>=k^2X^2.

If 4k^3<X/2, the mod-X^4 residue gives Q>X^4/2, hence k^2<=4X^eta. Use the **square** divisibility, not just D|N. Since kX=D-1,
 k^6 b^n=b^j(kX)^6 ≡ b^j(1-6D) (mod D^2)
when j>=0. Thus D^2 divides b^j+k^6-6b^jD. Its absolute value divided by D^2 is o(1): k^6/D^2<=k^4/X^2=O(X^(2eta-2)), b^j/D=O(X^(eta-1)); the remaining term is smaller. Hence it is zero and
 k^6=b^j(6kX+5).
If j<0, multiply by the fixed bounded denominator b^(-j) first; the same calculation yields b^(-j) k^6=6kX+5. In either equality every prime factor of 6kX+5 must divide b or k, while its gcd with each of b and k has prime support only 5. Thus 6kX+5 must be a power of 5. If v5(k)>=2, or 5|b (m large), then v5(6kX+5)=1, impossible since the factor exceeds 5. Otherwise its exponent is at most 6 by the equality (5 does not divide b and v5(k)<=1), contradicting X->infinity. This excludes the first subcase for all eta<1/2 (indeed it needs much less).

Otherwise k>=(X/8)^(1/3), k<sqrt(X/6). Write Q=R+wX^3 with w>=0. Exact mod-X^4 carry 4k^3+w=aX, a>=1. From
 b^n=(4k^3+w)X^3+(3k^4+2kw)X^4+k^2w X^5
and n>=5m follows X|(a+3k^4+2kw), hence X|(4a+5kw). Define the positive integer e_0=(4a+5kw)/X. Since
 a=4k^3/X+w/X=O(sqrt X)+O(X^eta/k^2)=o(X),
we have kw>=X/10 eventually. Then N>=k^2X^2*wX^3=(kw)kX^5>=k X^6/10, so k=O(X^eta).

We now use the additional carry that was unnecessary in the earlier proof. Dividing the exact expansion by X^5 and using 4(a+3k^4+2kw)=3akX+e_0 X gives
 4 b^(n-5m)=3ak+e_0+4k^2w.
Multiply by 5 and substitute 5kw=e_0 X-4a:
 20 b^j X = 5e_0-ak+4e_0 k X.
Consequently (5e_0-ak)/X has a fixed bounded denominator. But
 ak<=4k^4/X+kw/X=O(X^(4eta-1))+O(X^(eta-1/3))=o(X),
 e_0=(4a+5kw)/X=o(X)
using eta<1/2 and k>= (X/8)^(1/3). Therefore ak=5e_0 exactly. Combine aX=4k^3+w and akX=5e_0 X=20a+25kw to obtain
                         6kw=k^4-5a.
Since a=O(sqrt X)+o(1) and k^4>=constant*X^(4/3), this forces w>>k^3. Then N>>k^5X^5>>X^(20/3), contradicting eta<1/2. This finishes the small regime.

### 1b. 3k^2>=X/2

Set Q=1-2kX+tX^2, t>=1, with k^2t<=4X^(2+eta). Exact carries, proved in the previous draft by expanding the actual product, are
 3k^2=aX+t, 4kt=3a+cX, 2ak=t^2+c+dX,
 at-d=B X.
Integers a,d may be signed; c>0 eventually since 3a<=9k^2/X=o(k), t>=1. If a=0 then t=3k^2 and the full equality b^n=k^3X^3(4+3kX) is impossible by prime support of 4+3kX as in the preceding draft. Thus a!=0.

Put L=8a^2-3ct-12dk in Z. The exact combined carry identity is
 (I) 2ak+t^2+17c=(17B-L)X^2.
We also need the following exact simplification, not merely an estimate. Set z=t/X and U=17B-L. Then (I) gives
 (II) z^2-U=-(2ak+17c)/X^2.
From the full expansion and 3k^2=aX+t, 4kt=3a+cX, one has
 (III) z^2+az-B=(2ak-c)/X^2.
Subtracting gives the exact difference
 (IV) az-(B-U)=(4ak+16c)/X^2.

If t=o(X), then a>0 eventually since 3k^2>=X/2. Also a=o(X) from k=o(X), and c=O(kt/X)=o(X). The positive left side of (I) is o(X^2), impossible because 17B-L has fixed bounded denominator. Thus we may pass to a subsequence t>=epsilon X for some epsilon>0.

Here t=O(X^(1+eta)) by k>=sqrt(X/6), so z=O(X^eta); also k=O(X^((1+eta)/2)) by t>=epsilon X, and a=O(X^eta). The sharper coupled bound
 c<=4kt/X<=16 X^(1+eta)/k=O(X^(1/2+eta))=o(X)
is important. In particular ak=O(X^(1/2+3eta/2)). Equations (II)-(IV) give
 |z^2-U|, |az-(B-U)| = O(X^(-3/2+3eta/2)).

**Exact rational resultant in the near-middle regime.** Both B and U have fixed bounded denominators. From these estimates,
 (B-U)^2-a^2 U
  = a^2(z^2-U)+[(B-U)-az][(B-U)+az]
  = O(X^(-3/2+7eta/2)).
Indeed |a|,|z|=O(X^eta), |B-U|=O(X^(2eta)). As eta<3/7, this tends to zero. Its denominator is bounded, so the expression is exactly zero. The rational r=(B-U)/a consequently satisfies r^2=U. Its reduced denominator is bounded by a fixed constant, since its square has the fixed bounded denominator of U.

By (IV),
 |z-r| <=4k/X^2+16c/(|a| X^2)=o(1/X)
because k=o(X), c=o(X), a!=0 integer. Since z=t/X and r has fixed bounded denominator, we get z=r exactly. Then z^2=U and z^2+az=B. In the full expansion
 b^n=(t-3k^2)X^2+2k(t-k^2)X^3+k^2tX^4,
the last term equals B X^6/3=b^n. Thus 2k(t-k^2)=a. Nonzero a=O(X^eta)=o(k) since eta<1/2, contradiction.

This completes every k=o(X) regime for eta<3/7.

## 2. k/X bounded below by a fixed positive constant

Write Q=1+wX+vX^2, 0<=w<X, v>=0. Since k>=epsilon X, Q<=C X^(2+eta), so v=O(X^eta). The mod-X^2 residue gives 2k+w=cX, c>=1; hence 2D=cX^2-wX+2.

Choose a fixed theta>eta sufficiently close to eta so that theta<2/5 (Theorem A) or theta<1/2 (Theorem B). We may assume c=O(X^theta). If v>=1, k>=constant*cX (as w<X and k>=epsilon X) and N>=constant*c^2 v X^6, so c=O(X^(eta/2)). If v=0, w>=1 and c^2 w=O(X^(1+eta)). Should c>=X^theta on an unbounded subsequence, then cw=o(X), w=o(X), c=O(X^((1+eta)/2)). The earlier exact Case-A carries give 3w^2=4c+dX, d>=0, and X|(10cw-3d), whose magnitude is o(X). This forces 10c<=9w/X, impossible. Thus c<X^theta eventually on this case too.

The two exact polynomials from the quarter-gain draft §2 are now recalled explicitly. Set z=w/X and
 A=4b^j, f(T)=(c-T)^2(v+T)-A.
The first two carries of (cX^2-wX+2)^2(1+wX+vX^2)=4N give
 3w^2=4(c+v)+dX,   X|((10c-8v)w-3d).
Here d signed, and E=((10c-8v)w-3d)/X is integer. Thus
 g(z)=12(c+v)/X^2,    g(T)=9T^2-(10c-8v)T+E.
As E=O(X^theta) and the full normalized product differs from (c-z)^2(v+z) by O(X^(-2+2theta)), we have
 f(z)=O(X^(-2+2theta)), g(z)=O(X^(-2+theta)).

Formal polynomial division gives
 81 (f mod g)(T)=P T+R,
 P=c^2-88cv-8v^2-9E,
 R=81(c^2v-A)+E(8c-v).
The quotient is linear with coefficients O(X^theta). Consequently |Pz+R|=O(X^(-2+2theta)). This rational has denominator dividing a fixed constant times X, and theta<1/2, so Pz+R=0 exactly.

If P!=0, then z has denominator q=O(X^(2theta)). In Theorem A, exact g(z)>0 is at least 1/q^2 >> X^(-4theta); comparison with O(X^(-2+theta)) contradicts 5theta<2. In Theorem B take maximal m=v_b(D-1), so v_ell(k)<e when b=ell^e. From w≡-2k mod X, for large m we have w!=0 and v_ell(w)=v_ell(2k)<=e-1+v_ell(2), a fixed bound. Hence reduced z=w/X has denominator >=X/(2b), contradicting q=O(X^(2theta)) for theta<1/2. This proves the prime-power extension.

Therefore P=R=0, and g divides f.

If g splits into distinct rational roots, their denominators divide 9, separation >=1/81. Exact g(z)=O(X^(-2+theta)) forces z within O(X^(-2+theta)) of one root, hence exactly equal for large X by rational gap; impossible since g(z)>0.

If g has a double root r, it is rational of denominator dividing 18, and delta_0=w-rX satisfies delta_0^2=4(c+v)/3. Thus delta_0 has bounded denominator and magnitude O(X^(theta/2)); r=z+O(X^(-1+theta/2)), so |r|<=2. Also c-r nonzero because c-z=2k/X>=2epsilon. Substitution gives the exact polynomial-value identity
 [(c-r)X^2-delta_0 X+2]^2[(v+r)X^2+delta_0 X+1]=4b^j X^6+4.
If v>=1, c=O(X^(eta/2)), so first-factor coefficients O(X^(theta/2)), second O(X^theta); coefficients of the product are O(X^(2theta))=o(X). If v=0, c is actually bounded in this double-root case: the derivative root r=(10c-8v)/18=5c/9, and |r|<=2. Then delta_0 bounded as well. In both cases all denominators are fixed bounded; any nonzero formal difference polynomial has dominating highest monomial when evaluated at X (coefficients O(X^(2theta)), 2theta<1). Hence the polynomial identity holds formally, impossible because a nonconstant polynomial squared cannot divide the squarefree binomial 4b^j T^6+4.

If g irreducible, P=0 implies discriminant 96(c+v)^2, so roots r_±=[5c-4v ±2sqrt(6)(c+v)]/9. Their separation is proportional to c+v, hence exact g(z) puts z within O(X^-2) of one root. The rational
 beta=[9w-(5c-4v)X]/[2(c+v)X]
approximates fixed ±sqrt(6) within O(X^-2/(c+v))=O(X^-2). Raw denominator H=2(c+v)X=O(X^(1+theta)). Reduce by gcd G; reduced denominator y=H/G has S-part >=X/G where S is the fixed set of primes of b. Apply classical fixed-target Ridout to sqrt(6), after negating numerator if needed, with fixed epsilon_0>0 satisfying (2+epsilon_0)(1+theta)<3. The reduced denominators cannot stay bounded. For all large ones the lower bound is
 |sqrt(6)-x/y| >=y^(-2-epsilon_0) y_S
 >=X H^(-2-epsilon_0) G^(1+epsilon_0)
 >>X^[1-(2+epsilon_0)(1+theta)],
whose exponent is strictly greater than -2. Contradiction. Citation: D. Ridout, *Rational approximations to algebraic numbers*, Mathematika 4 (1957), 125–131, DOI https://doi.org/10.1112/S0025579300001182. No moving target is invoked.

All large-k cases are exhausted. Combining §1 (eta<3/7) with §2 (eta<2/5 general, eta<1/2 for prime powers) proves Theorems A and B.

## Scope

This improves an actual arithmetic obstruction to m/n for deep radix owner classes. It remains ineffective in the final threshold due to classical Ridout, and does not remove generic owners with shallow dyadic depth or high odd index. No historical priority claimed.

## Further exact middle carry: prime-power lower slope improves to 13/2

Theorem B can be strengthened to every eta<1/2, hence liminf n/m>=13/2 for every fixed prime-power base (including base two). Nothing changes in §1a or §2; in §1b replace the rational resultant argument by the following stronger signed-a argument in the remaining t>=epsilon X regime. All estimates k=O(X^((1+eta)/2)), a,z=O(X^eta), c=O(X^(1/2+eta))=o(X) are unchanged. Theorem A remains valid for every eta<2/5, as its large-k rational denominator threshold is still 2/5.

Set s=B-U and r=(4ak+16c)/X. Equation (IV) gives at=sX+r, with r integer for large m because s has fixed denominator dividing a fixed power of b and X=b^m. Multiplying the exact carry cX=4kt-3a by a and substituting at=sX+r gives
                 4kr-3a^2=X(ac-4ks).
Its left side is O(X^(2eta)): indeed kr=4ak^2/X+16ck/X, k^2/X=O(X^eta), |a|=O(X^eta), and ck/X=O(k^2t/X^2)=O(X^eta). The right side is an integer multiple of X/C_b with fixed C_b. Since eta<1/2, equality 4kr=3a^2 is forced.

If a>0, substitute rX=4ak+16c to obtain 16ak^2+64kc=3a^2X. Multiplying by 3 and substituting 3k^2=aX+t gives
                         7a^2X+16at+192kc=0,
which is impossible since a,t,k,c all positive.

If a<0, write z=t/X. Then |a|<=z (by 3k^2=aX+t), c=(4kt-3a)/X=O(kz), and z>=epsilon. Equations (II),(IV) improve to
 |z^2-U|, |az-(B-U)| = O(kz/X^2).
Thus the same fixed-denominator resultant is bounded by
 |(B-U)^2-a^2U| = O(z^2*kz/X^2)=O(k z^3/X^2)
 <= O(X^(1+3eta)/k^5) = O(X^(-3/2+3eta)) = o(1),
where z<=4X^(1+eta)/k^2 and k>=sqrt(X/6). Its numerator must be zero. As before r_0=(B-U)/a is a rational root of r_0^2=U with fixed bounded denominator. The exact (IV) gives |z-r_0|<=4k/X^2+16c/(|a|X^2)=o(1/X), so z=r_0 exactly. Then z^2+az=B and the full product implies 2k(t-k^2)=a, impossible nonzero |a|=O(X^eta)=o(k).

This closes the middle regime for every eta<1/2. Combined with the same small and large regimes, the prime-power-base coefficient becomes 6+1/2=13/2. This is still ineffective and does not assert coefficient seven or generic owner exclusion.
