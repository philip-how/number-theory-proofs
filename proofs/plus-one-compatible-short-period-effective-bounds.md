# Short compatible periods: stronger general owner bounds and effective logarithmic savings

AI-assisted proof note, 30 December 2026. Actual even dyadic +1 row X=2^m, p^2 | X^2+1, p odd prime, R=(X^2+1)/p^2 nonsquare. The positive least negative Pell solution is (X,p) (a proper odd power would give a proper integer odd divisor of the X coordinate, impossible for a power of 2). Assume the regular continued fraction of sqrt R has least period five. Then for some absolute effective constants C,c>0,
    
    p <= C X^(2/3)/(log X)^c.

The elementary two-thirds bound itself strengthens the period-five estimate in [the earlier compatible Gaussian-slope note](plus-one-compatible-gaussian-slope-short-periods.md). The effective logarithmic saving goes further; neither is a generic square-owner exclusion. No claim of historical priority. It is unconditional using standard explicit S-unit bounds. Period five is a specific compatible quadratic cofactor.

## 1. General odd period matching bound

Write y=sqrt R, a0=floor y, and usual complete quotient states (P_j,Q_j), with Q_0=1, P_0=0, P_(j+1)=a_j Q_j-P_j, Q_(j+1)=(R-P_(j+1)^2)/Q_j. For least period ell=2t+1 >=5, the palindrome and complete quotient symmetry give Q_j=Q_(ell-j), P_(j+1)=P_(ell-j). In particular Q_t=Q_(t+1). If P_j=P_(j+1) for 1<=j<ell, the state at j equals that at ell-j, violating minimality because ell odd. Hence there are no adjacent P_j equal to a0. Also P_2 != a0: otherwise Q_2=1 and its reduced state is the terminal state, period at most two.

Call edge j joining Q_(j-1) and Q_j good if P_j != a0, for j=2,...,t. Its product Q_(j-1)Q_j=R-P_j^2 >=2a0-1 >= y for large R. The first edge is good, and no two consecutive edges are bad. Greedily selecting the earliest good edge, removing the next adjacent edge and skipping at most one bad edge before the next selection, gives a matching of at least ceil((t-1)/3) good edges. If t-1 is divisible by three and exactly (t-1)/3 edges were selected, all groups must have three edges, so the last is bad and Q_t remains unmatched. Then P_t=a0, P_(t+1)!=a0, and Q_t^2=R-P_(t+1)^2 >= y supplies an extra half power. Thus, uniformly for t>=2,
   
    product_(j=1..t) Q_j >= y^M,
    M=ceil((t-1)/3)+(1/2) 1_(3 divides t-1).

The half-period matrix A_1...A_t has first row (A,B), with p=A^2+B^2 by the negative Pell palindrome. Its maximum row sum is <=product(a_j+1) <=(4y)^t/product Q_j; hence p <<_t y^(2t-2M). Since y^2=(X^2+1)/p^2, this implies p << X^(D/(D+1)), D=2t-2M. The implied constant is absolute: taking the (D+1)-th root of the factor 4^(2t) leaves a bounded factor, since D+1>=t. Period 3 is treated separately in §5, by the midpoint identity Q_1=Q_2. Period 5 has D=2, yielding p << X^(2/3).

## 2. Exact period-five parametrization

Let k=a_1>=1, l=a_2>=1, A=Q_1, b=kl+1, q=lb+k. The negative Pell solution gives
   
    p=b^2+k^2, X=a0 p+q.
   
Put r=2a0-kA. Since k=floor((y+a0)/A)=floor(2a0/A), 0<=r<A, and r=0 would give period two. Thus r>=1. Direct recurrence gives P_2=a0-r, Q_2=kr+1=:Q. Put s=a0-P_3=2a0-r-lQ; then 0<=s<Q. Palindrome midpoint Q_2=Q_3 gives
     
    Q^2=(ks+1)A+s(r-s), kA=lQ+s.

Reducing second equality modulo k, Q=1 mod k gives k|(l+s). With integer h=(l+s)/k>=1, substitution yields
   
    A=hQ-rs, Q=h(ks+1)-s^2,
    k(r-hs)=h-s^2-1.                                  (1)

Because A>r and Q>kr, bounds k<=2y/A, l<=2y/Q give
   
    p=(kl+1)^2+k^2 << y^2/r^2,
    p^3 << (X^2+1)/r^2.                               (2)

Here 1 may be absorbed because r< A=R-a0^2<=2y and y/r is bounded below.

If s=0, (1) gives h=Q, A=Q^2, l=kQ. These form a polynomial family in k with positive integer parameter r.

If s>=1, (1) and s<Q give
 
    h=(kr+1+s^2)/(ks+1)<=2r+2.

For k <= C(r+2)^2 the desired log k bound is elementary. Otherwise both roots s and v=kh-s of T^2-khT+kr+1-h=0 are positive integers, since their product kr+1-h>0. Their smaller w is <=2(kr+1-h)/(kh)<=2r+2, and k(r-hw)=h-w^2-1. The RHS is O((r+2)^2); for k larger than the uniform implicit constant its absolute value is strictly less than k, so both sides vanish: r=hw, h=w^2+1. Either s=w or s=kh-w, always l=kh-s.

Thus the unbounded-k cases are the following exact polynomial families, each of bounded degree and coefficient heights polynomial in r+2:

* s=0, h=Q, A=Q^2, l=kQ;
* s=w, h=w^2+1, r=hw, A=hQ-rw, l=kh-w;
* s=kh-w, h=w^2+1, r=hw, A=hQ-r(kh-w)=h+rw, l=w.

Here w>=1, and all displayed equalities are polynomial identities in k on a fixed parameter branch. For all actual values, even if not lying in such a family, s<Q and lQ<=kA with A=hQ-rs imply A,l are bounded by fixed polynomials in k,r+2 (for s=0 explicit; otherwise h<=2r+2). Hence log X << log(k+r+2).

## 3. Polynomial identity and uniform non-monomiality

In each exact polynomial family define a0=(kA+r)/2, b=kl+1, p=b^2+k^2, q=lb+k, X=a0p+q as rational-coefficient polynomials in k. Then

    p(l^2+1)-q^2=1,
    Ap-2a0q-l^2-1
      =(A-rl)b-rk-l^2-1
      =hb-l^2-Q
      =ls+h-Q=0.

The last identity follows from Q=h(ks+1)-s^2 and l=kh-s. Consequently

    X^2+1=(a0^2+A)p^2                                (3)

identically as polynomials. Here a0,p and X are nonconstant (explicit positive leading terms, including s=kh-w where A is positive constant and l=w>=1). Differentiating (3), p divides XX'; gcd(p,X)=1 by (3), so p divides X'. Nonconstant p has roots away from those of X. Thus X has at least two distinct complex roots: a polynomial with only one distinct root has all its derivative roots at the same root. This check avoids needing root-separation hypotheses beyond ordinary nonzero discriminants of the squarefree part.

## 4. Effective S-unit bound

For clarity of uniformity, use the standard explicit number-field S-unit equation bound: K. Gyory and K. Yu, Bounds for solutions of S-unit equations and decomposable form equations, Acta Arithmetica 123 (2006), Theorem 1, equations (2),(7),(59), primary source https://www.impan.pl/shop/publication/transaction/download/product/83173 . For fixed field degree, the logarithmic height bound for solutions x+y=1 in S-units is a fixed polynomial in the S-regulator, maximal norm of a finite prime ideal in S and logarithmic factors, times exp(O(|S| log(|S|+2))). This loose form suffices.

Let f(k)=2X(k) in any exact family. It has bounded degree d, integer coefficients of size at most (r+2)^C0, leading coefficient A_f nonzero, and >=2 distinct roots. Scale to monic integer polynomial F(T)=A_f^(d-1) f(T/A_f). Its distinct roots beta_i are algebraic integers, their splitting field K has bounded degree D0<=d!, and coefficients and root absolute values bounded by powers of r+2. The field discriminant is bounded by a power of r+2: take the monic squarefree part of F in Z[T] (its coefficients bounded by the root estimates), use its discriminant and a tower adjoining its bounded number of roots (relative discriminants divide the corresponding monic factors' discriminants). Equivalently use a primitive element of bounded integral linear combination of roots with all conjugates polynomially bounded. Such a combination exists with bounded coefficients because the number of forbidden coincidence hyperplanes is bounded in this fixed degree.

If actual k has X=2^m, T=A_f k, all factors T-beta_i are nonzero S-integers whose product with multiplicities equals A_f^(d-1) 2^(m+1). Thus they are S-units where S contains infinite places and primes above rational primes dividing 2A_f. For two distinct roots beta_i,beta_j, also include primes dividing Norm(beta_i-beta_j), a nonzero integer polynomially bounded in absolute value by the root bounds. The ratios (T-beta_i)/(beta_j-beta_i) and -(T-beta_j)/(beta_j-beta_i) are S-units summing to one. The underlying rational prime bound is (r+2)^C, so the prime ideal norm bound is also polynomial because the degree is bounded; |S|=O(log(r+2)/loglog(r+3)) by primorial estimates. The S-regulator is polynomially bounded in r+2: ordinary class-number times regulator is polynomial by the discriminant bound and standard analytic class-number upper bound in fixed degree, and the S-regulator is <= h_K R_K times product of logs of norms of finite S primes; this product is exp(O(|S| loglog(r+3))) and hence polynomial. Applying the explicit theorem yields height of either ratio <= (r+2)^C1 for an absolute effective C1. Therefore log |T| and log(k+1) <= (r+2)^C2 by root bounds and the height triangle inequality. This applies to every exact branch; remaining cases k=O((r+2)^2) satisfy it directly.

Finally log X << log(k+r+2) << (r+2)^C2, so r >> (log X)^c0 for sufficiently large X (r bounded would force X bounded). Insert into (2) to prove p << X^(2/3)/(log X)^(2c0/3).

This proof gives effective absolute constants but no optimized numerical value, and does not address unbounded compatible periods or general squarefree recurrence.

## 5. Period-three logarithmic saving and native prime-rank variant

For least period three, let k=a_1, A=Q_1=Q_2, r=2a0-kA. As above r>=1 (otherwise period at most two) and P_2=a0-r. The recurrence A^2=R-P_2^2=A+krA implies A=kr+1. Hence

    a0=(k(kr+1)+r)/2, p=k^2+1,
    X=a0p+k=(r/2)(k^2+1)^2+k(k^2+3)/2.

The polynomial identity X^2+1=(a0^2+A)p^2 follows since A p-2a0 k-1=A-rk-1=0. Therefore p|X' and gcd(p,X)=1 identically. The family has bounded degree, heights polynomial in r, and at least two distinct roots by the same argument as §3. Section 4 directly gives log k << (r+2)^C and log X << log(k+r+2) << (r+2)^C, hence r >> (log X)^c. Since X>=r p^2/2, we obtain effective constants C,c>0 with p<=C X^(1/2)/(log X)^c (after adjusting the exponent).

If n=2^s q for a fixed integer s>=1 and odd prime q, X=2^(n/2)=U^q with fixed U=2^(2^(s-1)). Suppose p is a native prime, in the sense q divides p-1 (e.g. ord_p(2)=2^(s+1)q). Then p=k^2+1 implies k=0 mod q, and the exact X formula modulo q gives r=2X=2U mod q, by Fermat's little theorem. For q>2U, either r=2U or r>=q+2U. The former gives only finitely many possible k by the same S-unit result, hence only finitely many q (X=U^q strictly increases). Uniformly for all sufficiently large q in this fixed-s native family, r>=q and therefore p<=sqrt(2X/q). This does not apply to inherited seed factors without q|(p-1), or to variable s without uniform threshold control.


## 6. Further complete-quotient refinement: period nine

For least period nine, the matching argument of §1 alone gives the height exponent \(5/6\). The complete-quotient products sharpen it to
\[
p\ll X^{4/5}.
\]
To see this, put \(a=Q_1,b=Q_2,c=Q_3,d=Q_4\) and \(y=\lfloor\sqrt R\rfloor\). As before \(P_2\ne y\), so \(ab=R-P_2^2\ge 2y-1\ge y\). If \(P_4\ne y\), then \(cd=R-P_4^2\ge y\) and \(abcd\ge y^2\). Otherwise \(P_4=y\), so \(cd=R-y^2=a\). The absence of equal consecutive interior complete numerators in a least odd period implies \(P_3,P_5\ne y\). Hence \(bc\ge y\), and the midpoint symmetry \(Q_4=Q_5\) gives \(d^2=R-P_5^2\ge y\). Substituting \(a=cd\) yields \(ab=bcd\ge yd\). Since \(a=cd\ge d\), we again obtain \(abcd=(ab)a\ge yd^2\ge y^2\). The four-digit half-continuant bound now gives \(p\ll y^8/(abcd)^2\ll y^4\). Since \(yp\le X\), this proves the claimed absolute bound.

See also [period seven](plus-one-compatible-period-seven-effective-bounds.md), which has an effective logarithmic improvement at exponent \(3/4\), and the [native period-five](plus-one-native-period-five-rank-gains.md) and [native period-seven](plus-one-native-period-seven-rank-gains.md) prime-rank refinements. These remain restrictions on short actual periods, not a bound for arbitrary large periods.
