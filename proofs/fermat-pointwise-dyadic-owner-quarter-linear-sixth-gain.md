# The sixth-exponent bound improved to 31/5 for fixed bases and 25/4 for base two

Unconditional pointwise partial theorem, 28 December 2026. Strengthens [the earlier 73/12 theorem](fermat-pointwise-dyadic-owner-positive-linear-sixth-gain.md). The only Diophantine approximation input is classical fixed-target Ridout for sqrt(6). No moving-target or proposed effective theorem is used. This is an actual owner exclusion on deep dyadic congruence classes; it does not close generic isolated high-index owners or Erdős #1102.

**Theorem A.** For any fixed integer b>=2 and every 0<eta<1/5, all sufficiently large m have no true hit D^2|b^n+1 with D=1+k b^m, k positive integer, and n<=(6+eta)m. Consequently liminf n/m>=31/5 along all such hits as m->infinity.

**Theorem B.** For base b=2, the same statement holds for every 0<eta<1/4, so liminf n/m>=25/4. It suffices to take maximal m=v_2(D-1), so k is odd. The theorem then also holds for arbitrary smaller m by replacing it with the maximal one.

Both thresholds are ineffective, due to fixed-target Ridout. Proof below reuses only the exact integer carry identities already established in the 73/12 and earlier explicit-sixth drafts; the key improvement is **direct polynomial remainder**, which replaces the resultant and exploits the fixed radix denominator.

## Parameters and setup

Choose a fixed delta>eta/2, sufficiently close to eta/2 so that

 theta=eta+2delta < 2/5   for Theorem A, or theta<1/2 for Theorem B;
 delta<1/6;  eta+6delta<1.

Such a choice is possible for the stated eta ranges: as delta decreases to eta/2, theta tends to 2eta and eta+6delta tends to 4eta.

Suppose unbounded counterexamples m. Write X=b^m, D=1+kX, N=b^n+1=D^2Q, j=n-6m. The [previous explicit sixth theorem](fermat-pointwise-dyadic-owner-sixth-bound.md) gives j bounded below by a fixed constant depending only on b; by assumption j<=eta m. Thus b^j has denominator bounded by a fixed constant, and magnitude <=X^eta. For large X, n>=5m and N<=2X^(6+eta). As in the prior note, Q>1 and Q≡1 mod X, hence Q>=X+1. All reductions modulo X^ell up to ell=5 are valid.

## 1. k<X^(1-delta)

Here k<X/4 eventually, so the mod-X^2 inverse residue implies Q>X^2/2.

### Small k: 3k^2<X/2

Identical to §1a of the [73/12 proof](fermat-pointwise-dyadic-owner-positive-linear-sixth-gain.md), for any eta<1/3; brief details: Q>=R=1-2kX+3k^2X^2>=k^2X^2. If 4k^3<X/2, mod X^4 gives Q>X^4/2 and k^2<=4X^eta. Then D divides the positive too-small integer b^j+k^6 (j>=0) or 1+b^(-j)k^6 (j<0), by multiplying N by k^6 and clearing fixed denominators. Otherwise k>=(X/8)^(1/3), write Q=R+wX^3. Exact carries give 4k^3+w=aX, a>=1, and X|(4a+5kw). Here kw=O(X^(2/3+eta))=o(X), a=O(sqrt X)+o(X); contradiction. Thus no small-k case.

### Remaining k: 3k^2>=X/2

Use Q=1-2kX+tX^2, t>=1 and k^2t<=4X^(2+eta). Exact carry relations from the full equality are
 3k^2=aX+t, 4kt=3a+cX, 2ak=t^2+c+dX,
 at-d=B X, B=3b^j.
Here a,d signed, c>0 eventually since k=o(X) and 3a<=9k^2/X. The case a=0 gives b^n=k^3X^3(4+3kX), impossible by prime support as before. Thus a!=0. The exact combined identity is
 (I) 2ak+t^2+17c=(17B-L)X^2,   L=8a^2-3ct-12dk in Z.
All these identities follow from successive product expansions/reductions; see [73/12 proof](fermat-pointwise-dyadic-owner-positive-linear-sixth-gain.md) §1b and the prior symbolic certificate.

**Intermediate range X^(1/2+delta)<k<X^(1-delta).** Here t=O(X^(1+eta-2delta))=o(X), a,c positive, and 2ak/X^2<=6X^(-3delta), t^2/X^2=o(1), c/X^2=o(1). The left side of (I) divided by X^2 is positive o(1). As 17B-L is rational with fixed bounded denominator, impossible.

**Near-square range sqrt(X/6)<=k<=X^(1/2+delta).** Put z=t/X, U=17B-L. Since 2delta>eta,
 z=O(X^eta), a=O(X^(2delta)), c=O(X^(1/2+3delta)).
The exact identity (I) gives z^2-U=O(X^(-3/2+3delta)). The full equality
 b^n=(t-3k^2)X^2+2k(t-k^2)X^3+k^2tX^4
also gives z^2+az-B=O(X^(-3/2+3delta)) by 3k^2=(a+z)X. Subtract to find az-(B-U) of this same magnitude. It has denominator dividing a fixed constant times X, so delta<1/6 forces exact vanishing. Thus z=(B-U)/a has denominator O(X^(2delta)), since a!=0. Now z^2-U has denominator O(X^(4delta)); its error O(X^(-3/2+3delta)) forces it too to vanish since 7delta<3/2. Therefore z^2+az=B exactly. The full product's last term k^2tX^4 equals b^n, so remaining terms force 2k(t-k^2)=a. Nonzero a=O(X^(2delta))=o(k) makes that impossible.

This exhausts k<X^(1-delta).

## 2. Large-k range k>=X^(1-delta)

Write Q=1+wX+vX^2, 0<=w<X, v>=0 integer. Then v=O(X^theta) because Q<=2X^(2+eta+2delta). The inverse mod-X^2 residue gives 2k+w=cX, c>=1 integer, and 2D=cX^2-wX+2.

We may assume c=O(X^(2delta)). If v>=1 and c>=2, k>=cX/4, so c^2 v<=32X^eta; otherwise c=1. If v=0 then w>=1, and for c>=2 the same inequality on k gives c^2 w<=32X^(1+eta). Should c>=X^(2delta) on an unbounded subsequence, cw=O(X^(1+eta-2delta))=o(X), w=O(X^(1+eta-4delta))=o(X), and c=O(X^((1+eta)/2)) from w>=1. The exact first two carries of the next paragraph become 3w^2=4c+dX (d>=0 eventually because 4c<X) and X|(10cw-3d). They force 10cw=3d since d<=3w^2/X=o(X), contradicting 10c<=9w/X. Hence c<X^(2delta) eventually in this case.

Set z=w/X in [0,1). The full product is
 (cX^2-wX+2)^2(1+wX+vX^2)=4N.
Its coefficients at X^2 and X^3 are 4(c+v)-3w^2 and w^3+2cw-4wv. Successive reductions imply
 3w^2=4(c+v)+dX,
 X | w^3+2cw-4wv-d.
Multiplying the congruence by three and substituting gives X|((10c-8v)w-3d). Let E=((10c-8v)w-3d)/X. Then
 (II) g(z)=12(c+v)/X^2,  g(T)=9T^2-(10c-8v)T+E.
In particular E=O(X^theta). The exact full product also gives
 f(z)=O(X^(-2+2delta+theta)),   f(T)=(c-T)^2(v+T)-A, A=4b^j.
Indeed the perturbation of the normalized product is O(((c+1)(v+1)+(c+1)^2)/X^2).

### Direct linear remainder (the new improvement)

Formal polynomial division over Q gives
 81 (f mod g)(T)= P T + R,
 P=c^2-88cv-8v^2-9E,
 R=81(c^2v-A)+E(8c-v).
The quotient is a linear polynomial of coefficient heights O(X^theta); this follows directly from the leading coefficients 1 and 9 and the linear coefficient of g. At z in [0,1), combine the bounds on f(z) and exact g(z) to get
 |Pz+R|=O(X^(-2+2theta)).
Its denominator divides a fixed constant times X (P integer, R rational with bounded denominator). As theta<1/2 this is o(1/X), forcing Pz+R=0 exactly.

If P!=0, then z is rational of reduced denominator q=O(|P|)=O(X^(2theta)). For Theorem A, (II) is positive and has denominator at most q^2 on its left, because g is integral. Equivalently
 0<g(z)=12(c+v)/X^2=O(X^(-2+theta)),
 whereas g(z)>=1/q^2 >> X^(-4theta). Since 5theta<2 this contradicts the error bound.

For Theorem B we instead use the maximal m=v_2(D-1), so k is odd. The congruence w≡-2k mod X ensures v2(w)=1 exactly, and w!=0. Thus z=w/X has reduced denominator X/2, much larger than O(X^(2theta)) since theta<1/2. This also contradicts P!=0. This is the only base-two-specific step in the strengthened coefficient.

We therefore have P=0 and R=0; in particular g divides f exactly.

### Rational roots of g

If g splits into two distinct rational roots, their denominators divide 9 and separation is at least 1/81. Exact (II) places z within O(X^(-2+theta)) of one root. Distinct rational w/X cannot be that close (distance at least 1/(9X)), so equality forced, contradicting (II)>0.

If g has a double rational root r, (II) gives delta_0=w-rX with delta_0^2=4(c+v)/3. Both r and delta_0 have bounded denominators (dividing 18), |r|<=2 eventually since |z-r|=O(X^(-1+theta/2)), and delta_0=O(X^(theta/2)). Moreover c-r is nonzero because c-z=2k/X>=2X^(-delta) dominates the error (delta+theta/2<1 follows from the chosen bounds).
The true equality becomes
 [(c-r)X^2-delta_0 X+2]^2 [(v+r)X^2+delta_0 X+1]=4b^j X^6+4.
As a formal polynomial difference evaluated at X, its rational denominators are bounded, and coefficient magnitudes O(X^(4delta+theta)): the first factor has coefficients O(X^(2delta)) since theta/2=eta/2+delta<2delta, and the second O(X^theta). As 4delta+theta=eta+6delta<1, a nonzero polynomial difference after clearing fixed denominators has a dominating highest monomial at X. Therefore the formal polynomial identity is forced, impossible because the nonconstant first polynomial squared divides a squarefree binomial.

### Irreducible g: reduction to one fixed irrational

Since P=0, its discriminant is exactly 96(c+v)^2, hence roots
 r_±=[5c-4v ±2sqrt(6)(c+v)]/9.
Their separation is 4sqrt(6)(c+v)/9. Exact (II) puts z within O(X^-2) of one root. Thus the rational
 beta=[9w-(5c-4v)X]/[2(c+v)X]
 approximates either +sqrt(6) or -sqrt(6) to O(X^-2/(c+v))=O(X^-2). Negate if necessary. The raw denominator H=2(c+v)X=O(X^(1+theta)). On reducing numerator and denominator by gcd G, the reduced denominator y=H/G has S-part y_S>=X/G for S the fixed primes of b, since H_S>=X and G_S<=G. If y stays bounded, convergence to irrational sqrt(6) impossible; otherwise y->infinity. Choose a fixed epsilon>0 so small that (2+epsilon)(1+theta)<3, possible precisely because theta<1/2.

Classical fixed-target Ridout (D. Ridout, *Rational approximations to algebraic numbers*, Mathematika 4 (1957), 125–131, DOI https://doi.org/10.1112/S0025579300001182) gives eventually
 |sqrt(6)-x/y| >= y^(-2-epsilon) y_S
              >= X H^(-2-epsilon) G^(1+epsilon)
              >> X^[1-(2+epsilon)(1+theta)].
All numerator S-factors can only strengthen the lower bound. Its exponent is strictly greater than -2, contradicting the O(X^-2) upper bound. This step uses a single fixed irrational and the actual large S-part, not moving-target uniformity.

All cases impossible. Theorems A and B follow by arbitrary eta in the stated open ranges.

## Scope and audit checks

The direct polynomial remainder is stronger than the old small-resultant argument. It is an exact small-denominator identity, not a moving-height assumption. For base two the decisive further fact is that z=w/X has reduced denominator exactly X/2 because the owner was written with maximal m. This is a genuine arithmetic use of the native dyadic depth and raises the coefficient to 25/4. General fixed bases have the uniform 31/5 lower limit. Neither claim is effective in the final threshold, and neither excludes unrestricted odd residual indices. The fixed-target Ridout inequality cited is classical, not one of the newly announced effective proofs.


The direct remainder, discriminant, polynomial expansion and exact carry identity are independently reproduced by [the symbolic checker](../checks/fermat-direct-remainder-check.py).

## Prime-power bases

The improved limit 25/4 in fact holds for every fixed prime-power base b=ℓ^e, where ℓ is prime and e≥1. Maximize m=floor(v_ℓ(D−1)/e), so v_ℓ(k)≤e−1. In the large-k branch, w≡−2k mod X=ℓ^{em}. For sufficiently large m, w is nonzero and v_ℓ(w)=v_ℓ(2k)≤e. Thus the reduced denominator of z=w/X is at least X/ℓ^e=X/b, which again contradicts O(X^{2θ}) when θ<1/2. All other steps already hold for arbitrary integer bases. Hence liminf n/m≥25/4 along actual hits for every fixed prime-power radix, including base two; the same result holds for an originally nonmaximal m. The threshold remains ineffective.
