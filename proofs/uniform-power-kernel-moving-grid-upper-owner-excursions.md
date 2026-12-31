# Uniform power-kernel multiplicity and near-maximal owner exclusion in moving exponent grids

A complementary upper-excursion exclusion for the actual grids \(a^n-b^r\), independent of the original eventual-good assumption. The crucial uniformity is in an **arbitrary signed cofactor** and its changing algebraic field. The named classical input is the uniform finite-rank S-unit equation theorem of Evertse–Schlickewei–Schmidt, Annals of Mathematics 155 (2002), 807–836, Theorem 1.1 ([publisher](https://annals.math.princeton.edu/2002/155-3/p04), [authors' arXiv manuscript](https://arxiv.org/abs/math/0409604)). No ABC, ERH or unproved input.

Fix integers \(a\ge2\), \(|b|\ge2\), \(\gcd(a,b)=1\), and fixed \(e\ge2\). For all positive n,r write \(F_{n,r}=a^n-b^r\ne0\); it is coprime to ab. For any fixed signed nonzero integer Q, consider all solutions
\[
 a^n-b^r=Q y^e,\qquad n,r,y\text{ positive integers}.
\tag{1}
\]
Then
\[
\boxed{\#\text{solutions of (1)}\le C(a,b,e),}
\tag{2}
\]
with the finite constant **independent of Q**, with no restriction on the size, prime support or power-class rank of Q.

Consequently, for all \(H\ge1\), at most \(O_{a,b,e}(H)\) pairs \((n,r)\), even in the entire positive exponent quadrant, have signed e-free kernel of absolute value ≤H. The signed e-free kernel of nonzero F is \(\operatorname{sgn}(F)\prod_p p^{v_p(|F|)\bmod e}\); its positive e-th power factor is an integer. Similarly at most \(O_{a,b,e}(H)\) pairs have **any** prime owner q with \(q^e\mid F_{n,r}\) and
\[
 |F_{n,r}/q^e|\le H.\tag{3}
\]

In the actual thin prime grid \(1\le n\le U=\lfloor T^\theta/3\rfloor,\ T/2<r\le T\) prime, fixed \(0<\theta\le1\), including the fixed progressions with \(\gg UT/\log T\) pairs, take any \(H(T)=o(UT/\log T)\) tending to infinity. Almost every grid row then has no prime-depth-e owner in the upper excursion
\[
 q\ge \left(|F_{n,r}|/H(T)\right)^{1/e}.
\tag{4}
\]
For example \(H=T^{1+\theta-\epsilon}\) works for \(0<\epsilon<1+\theta\). This is an unconditional exclusion of owners whose repeated power consumes nearly the entire row, i.e. cofactor at most a growing polynomial in the grid scale. For the dyadic eventual-good premise \(a=2,\ b=-c\) with odd c>1 and e=2, combine (4) with the earlier conditional outside-support cutoff: almost every actual moving grid row has no prime-square owner below \(T^{(3+\theta)/2-\epsilon}\) **or** above \((|2^n+c^r|/H(T))^{1/2}\). The intermediate owner range remains uncontrolled.

## Proof of the uniform S-unit bound

Fix Q and split the exponent \(r=em+t\), \(0\le t<e\), \(m\ge0\). For each residue t choose fixed algebraic roots \(\alpha^e=Q\), \(\beta^e=-b^t\), and a primitive eth root of unity \(\zeta\). Set
\[
x=\alpha y,\qquad z=\beta b^m,\qquad K=\mathbb Q(\alpha,\beta,\zeta).
\]
The roots and x,z are algebraic integers, even for negative Q or b. Their field degree is at most \(D_e=e^2\varphi(e)\). Equation (1) becomes
\[
x^e-z^e=a^n.
\]
Thus all its e linear factors \(\ell_j=x-\zeta^j z\) are nonzero algebraic integers with product \(a^n\). Each \(\ell_j\) is an S-unit, with S consisting of the prime ideals above the **fixed** rational primes dividing \(abe\), plus the infinite places, because each prime ideal valuation away from a is nonnegative and the sum of the e valuations is zero. Notice that no prime dividing Q needs to be added to S.

Also \(\ell_0-\ell_1=(\zeta-1)z\) up to the harmless choice of order/sign of subtraction. It is a nonzero S-unit: \(z=\beta b^m\) is a unit away from b since \(\beta^e=-b^t\), and \(\zeta-1\) is a unit away from primes dividing e (e.g. reduce modulo a prime not dividing e, where the order-e roots of unity remain distinct). Therefore
\[
u=\ell_1/\ell_0,\qquad v=(\ell_0-\ell_1)/\ell_0
\]
are nonzero S-units satisfying \(u+v=1\).

The torsion-free rank of the S-unit group of K is at most \(D_e(1+\omega(abe))\), by the S-unit form of Dirichlet's unit theorem; there are at most \(D_e\omega(abe)\) finite places over the indicated fixed rational support. Thus the group of pairs \((u,v)\) has rank at most twice this constant independent of Q or K. The cited ESS theorem bounds the number of nondegenerate solutions to a linear equation in a multiplicative group solely in terms of the number of variables and its finite rank, in characteristic zero. For two variables \(u+v=1\) with both nonzero, nondegeneracy is automatic. Consequently the number of possible pairs \((u,v)\) is bounded uniformly over Q and the chosen residue t.

For each pair, recover
\[
  x/z=(u-\zeta)/(u-1),
\]
where \(u\ne1\) since \(v\ne0\). Hence \(y/b^m\) is a single fixed number for this Q,t,pair (indeed rational if an integer solution exists). Because \(a^n-b^r\) is coprime to b, equation (1) implies \(\gcd(y,b)=1\). Two positive integer solutions with the same Q,t,pair would therefore satisfy \(y_1/y_2=b^{m_1-m_2}\), so taking absolute values and b-prime valuations forces \(m_1=m_2\), then \(y_1=y_2\) and \(r_1=r_2\). The original equation then determines n uniquely because \(a>1\). Thus each S-unit solution accounts for at most one original triple. Summing over e residues t proves (2). Summing over at most \(2\lfloor H\rfloor\) signed cofactors proves both counting statements and hence (4).

## Scope and overlap

The comparable-powerclass dissociation notes and fixed-polynomial cofactor estimates address fixed-shift rows, bounded generator menus, or moving cofactor approximation. This particular proof is a uniform multiplicity bound on each arbitrary signed e-free kernel across the entire **two-variable cross-exponent grid**, with fixed S-unit rank even though the root field changes with Q. It is not stronger than all earlier fixed-shift kernel lower bounds, and no novelty is claimed for the fixed-r specialization. For a fixed r, the same argument gives uniform O(H) rows with cofactor≤H, but that does not improve earlier superpolynomial lower bounds on fixed-shift power-free kernels.

The result does not exclude midrange repeated prime factors, prove infinitely many fully squarefree fixed-shift terms, or rule out eventual-good individual shifts. It is a rigorous actual upper-excursion exclusion complement to the low outside-support square-owner cutoff on moving prime grids.
