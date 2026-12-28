# Tame and wild factorial interpolation generate the rational function field

Exact algebraic result, 28 December 2026. It is a structural nonvanishing theorem for joint tame/wild polynomial tests, NOT an arbitrary square-contact count.

Let p>=5 be prime, F(X) in F_p[X] degree<=p−1 the physical factorial interpolation F(n)=n! modp for n=0,...,p−1. Let
 J(X)=(B_p(X)−p(X−1)−prod_{j=1}^p(X−j))/p² in Z_p[X],
 H(X)=J(X+1) reduced modp.
Here q_p(u)=(u^(p−1)−1)/p mod p for p-units. To see that J is p-integral, B_p has p-integral coefficients: the only Bernoulli denominator divisible by p in its coefficient range occurs at B_(p−1), and is cancelled by the binomial coefficient p (von Staudt–Clausen). The leading terms of B_p and the product cancel. For j=1,...,p, the Bernoulli difference identity gives B_p(j)−p(j−1)=p∑_(k=1)^(j−1)(k^(p−1)−1), divisible by p²; the product vanishes. The p-point Vandermonde determinant is a p-unit, so the degree-≤p−1 difference is coefficientwise divisible by p². Evaluating at j=n+1 then gives H(n)=∑_(k=1)^n q_p(k)=q_p(n!) mod p. For p∤c, the simultaneous conditions F(n)=−c mod p and H(n)=q_p(c) mod p are equivalent to p²|n!+c: among the p lifts of a fixed nonzero residue mod p, q_p distinguishes all p lifts, and q_p(−c)=q_p(c).

**Theorem.** F_p(F,H)=F_p(X), for every prime p>=5. In particular, every nonzero polynomial Φ(Y,Z) in F_p[Y,Z] satisfying Φ(F,H)=0 has degree in Y at least p−1, hence total degree at least p−1. Thus all monomials F^i H^j of total degree <p−1 are linearly independent over F_p. (The stronger coordinate condition deg_Y<p−1 suffices for nonvanishing, independent of deg_Z.)

## Top tame coefficients

Forward differences of n! at 0 are derangements D_j=sum_{k=0}^j(-1)^{j-k}binom(j,k)k!, with D_0=1 and D_j=j D_{j−1}+(-1)^j. Thus
 F(X)=sum_{j=0}^{p−1} D_j (X)_j/j!,
 where (X)_j=X(X−1)...(X−j+1).
Put f=D_{p−2}−1 modp. From the recurrence D_{p−1}=−D_{p−2}+1=−f and D_{p−3}=−(f+2)/2 modp, and Wilson giving (p−1)!=−1, (p−2)!=1, (p−3)!=−1/2 modp, the leading expansion is
 F(X)=f X^{p−1}+X^{p−2}−(f+1)X^{p−3}+...
Indeed for (X)_{p−1}, sums of roots 0..p−2 and squares are 1 and −1 modp, hence coefficient of X^{p−2} is −1 and that of X^{p−3} is 1. For (X)_{p−2}, sum roots 0..p−3 is 3 modp, so next coefficient −3. Combine f; middle coefficient D_{p−2}=f+1; third coefficient D_{p−3}/(p−3)!=f+2. Thus second coefficient −f+f+1=1, third f−3(f+1)+(f+2)=−f−1.

## Top wild coefficients

Write P(X)=prod_{j=1}^p(X−j). Bernoulli expansion of B_p and elementary symmetric coefficients of P give
 J(X)=(1/2)X^{p−1}+(5/24)X^{p−2}+(1/24)X^{p−3}−(3/160)X^{p−4}+...
where fourth requires p>=7, and first three hold p>=5. To verify, put S_k=sum_{j=1}^p j^k. Then S_1=p(p+1)/2, S_2=p(p+1)(2p+1)/6, S_3=S_1², S_4=p(p+1)(2p+1)(3p²+3p−1)/30. Coefficients of P after the top are −S1, (S1²−S2)/2, −(S1³−3S1S2+2S3)/6, and (S1^4−6S1²S2+3S2²+8S1S3−6S4)/24. Compare to −p/2, p(p−1)/12, 0, −p(p−1)(p−2)(p−3)/720 respectively from B_p. The correction −p(X−1) does not affect the listed terms in their asserted ranges. Divide differences by p² and reduce. Fourth coefficient uses S4≡−p/30 modp³, S2²≡p²/36, giving P coefficient p/120+p²/288, while Bernoulli coefficient p/120−11p²/720; difference −3p²/160.

Shift X↦X+1:
 H(X)=(1/2)X^{p−1}−(7/24)X^{p−2}+(1/8)X^{p−3}−(3/160)X^{p−4}+...
using binomial coefficients modulo p. In particular if u=−7/12, coefficient of X^{p−4} in H(X+u) equals
 −u³/2 +3(−7/24)u²−3u/8−3/160
 =u³−3u/8−3/160=13/8640
for p>=7.

## Proof of full function field

Let d=[F_p(X):F_p(F,H)], a positive integer dividing degrees of each nonconstant polynomial in F_p(F,H), by the tower law and the standard equality [F_p(X):F_p(A(X))]=deg A for nonconstant A. In particular d divides p−1.
- If f=0, F degree p−2, hence d=1.
- If f≠0 and 7f+12≠0 modp, H−F/(2f) has degree p−2, hence d=1.
- If f=−12/7 (requires p≠7), same combination has vanishing coefficient of degree p−2 and nonzero next coefficient 1/8+(f+1)/(2f)=1/3. Thus d also divides p−3, hence d∈{1,2}. For p=5,7,13, direct derangement recurrence gives f=1,1,3 respectively; none is exceptional. For any other p in exceptional branch, suppose d=2. The extension has degree two, separable since p odd, therefore a nontrivial involutive automorphism of F_p(X) fixing both F and H. Every rational function field automorphism is fractional linear; since H polynomial with sole pole at infinity, the automorphism fixes infinity and is affine. Nontrivial affine involution in odd char is X↦2u−X. Hence H symmetric around u. Comparing leading and next coefficients of H gives u=(−7/24)/(1/2)=−7/12 because deg H=p−1=−1 modp. But then coefficient of X^{p−4} in H(X+u) equals 13/8640, nonzero for p≥7, p≠13, contradicting evenness (p−4 odd). Thus d=1.

Now H is degree p−1 and [F_p(F,H):F_p(H)]=p−1. Hence minimal polynomial of F over F_p(H) has degree p−1. A nonzero Φ(Y,Z) of smaller Y-degree cannot vanish at (F,H): coefficients as polynomials in H do not all vanish because H nonconstant, hence transcendental over F_p.

The exact leading-coefficient formulas and the three excluded primes were independently checked, and an exact rational checker passed all leading coefficients for primes 5≤p<150. No use of an external mathematical conjecture.

Scope and application: Actual square contact corresponds to the affine point (−c,q_p(c)) of this birational polynomial parametrization. The theorem gives no guarantee this point is absent or uniquely attained; birational maps can have exceptional singular fibres. It supplies exact nonvanishing for auxiliary polynomials in the *joint* residue/digit pair of total degree <p−1, potentially useful in Stepanov approaches. However imposing branch conditions along shifts currently costs about p constraints per branch due high degree of q_p(x); simple dimension count still does not beat ordinary fixed-target occupancy. There is no improved singleton coverage from this result alone.