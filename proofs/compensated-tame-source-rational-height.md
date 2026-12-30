# Rational-height screens for compensated tame sources at actual depth-two dyadic owners

December 30, 2026. This is an arithmetic counting restriction on the *actual* depth-two owner source. It complements the [small fixed-order theorem](compensated-arbitrary-shift-cofactor-order.md) and [uncompensated H-power aggregate tame-order screen](arbitrary-shift-actual-tame-source-growth.md). It concerns rational representative height of the tame quotient, not multiplicative order. There is no assumption on the class-group exponent.

**Theorem.** Fix c=s²c₀ positive odd with c₀ squarefree. For each parity a∈{1,2}, put d=ac₀ and K=Q(√−d). At each actual owner p∤2c of exact depth two of M=2^n+c, choose its oriented prime 𝔭 and a fixed integral inverse-class representative J for 𝔭² of norm b satisfying the imaginary-quadratic Minkowski bound. For the principal class choose J=O_K. Exclude the finite primes dividing the class menu norms. If δ generates 𝔭²J, η=a2^{(n−ε)/2}+s√−d with a=2^ε, and S=[overline(η/δ)] modulo 𝔭 in the quotient of the residue units by global units, define the rational height of S as the least max(|u|,|v|) over nonzero coprime integers u,v, p∤uv, for which S=[u/v]. The count of distinct rational primes p≤Y that occur as actual depth-two owners and whose source has rational height ≤H, allowing all n of the indicated parity and either orientation, satisfies for every ε₀>0
$$
\ll_{c,ε₀} H^{3+ε₀}\log(2YH)
$$
if d>1. For d=1 the bound has an additional \(O_c(\sqrt{HY})\) term (and a term O_c(H) already absorbed in the first bound). Here Y,H≥2. The primary result includes every fixed nonsquare positive odd c, in both parities, including c₀=3. This compensator is for the *whole owner square*: the conclusion need not hold for the uncompensated H-power product of individual companions without further work.

For a fixed B>1, restrict to actual ordinary p∈(X,X^B] (ordinary means ord_{p²}(2)=p ord_p(2)) on exponents n∈[X,2X]. For fixed 0<κ<1/3, on density-one integer or prime exponent rows, every such exact-depth-two owner for d>1 has rational height >X^κ. When d=1 the same holds for 1<B<2 and 0<κ<min(1/3,2−B). No claim is made for arbitrary high p or Wieferich periods.

## 1. Exact source and coordinates

The norm of η is aM and every q|M is coprime to 2c and uniquely oriented by η since η−barη is supported over 2c. Let b=N J; the ideal 𝔭²J is principal by choice. Write δ=U+V√−d. Then U²+dV²=bp², and both coordinates are p-units in the local rational residue ring, by the one-sided support above p. Set L=2 if d≡3 mod 4 and L=1 otherwise; Z=LU, W=LV are integers. Since η and δ both vanish modulo 𝔭², their conjugates reduce to −2s√−d and −2V√−d respectively. The quotient S therefore equals [s/V]=[Ls/W] modulo 𝔭 (identified with F_p).

Suppose S=[u/v] with nonzero coprime u,v and |u|,|v|≤H. By rotating δ by a global unit we may arrange that the raw representatives agree, and retain the same norm equation and coordinate bounds: S changes by the inverse conjugate unit when δ is rotated. Thus, even for d=1,3 with extra roots of unity, there is an integer k satisfying
$$
u W=k p+Ls v.
$$
The sign of u,v is unrestricted. Since |W|≤L√(b/d)p, we have |k|≤C_c H for p≥2. Multiplying the norm equation by u² gives
$$
T²=A p²+B_0p+C_0,\qquad T=u Z,
$$
where
$$
A=L² b u²-dk²,\qquad B_0=-2dkLs v,\qquad C_0=-dL²s²v².
$$
All coefficients are O_c(H²). The discriminant is
$$
D=B_0²-4AC_0=4dL^4 b u²s²v²>0.
$$
There are O_c(H³) possible triples (u,v,k) and finitely many parities and class menu entries.

## 2. Uniform norm-equation counting when A≠0

Complete the square:
$$
(2Ap+B_0)²-4A T²=D.
$$
The coordinates |2Ap+B_0| and |2T√|A|| are O_c(H²Y), uniformly for p≤Y by |Z|≤L√b p. If A is a nonzero square, ordinary integer factorization yields at most 2τ(D) signed pairs of factors of D and hence O(τ(D)) candidate p. If A is not a square, consider the algebraic integer
$$
ξ=2Ap+B_0+2T√A
$$
in the real or imaginary quadratic field Q(√A). Its norm is D. There are at most τ(D)² integral ideals of norm D, independently of the quadratic field, because each rational prime has at most two primes above it, and the possibilities for their nonnegative valuation exponents with prescribed rational norm exponent e are at most (e+1)². Each principal ideal generator differs from a fixed generator by a unit. In an imaginary quadratic field there are at most six units. In a real quadratic field, both absolute embeddings of ξ are at most C_c H²Y and their product is D≥1, so either absolute embedding lies between (C_cH²Y)^(-1) and C_cH²Y. The generators of fixed norm D in one ideal differ by norm-one units, whose positive log spacing is bounded below by an absolute constant: a real quadratic unit of absolute value >1 with norm ±1 has integer trace and is at least (1+√5)/2 in absolute value. Thus the number of possible generators per ideal is O_c(log(2YH)), uniformly in the field (norm-one subgroups can only have greater spacing). Each ξ determines p uniquely since A≠0. The same argument covers negative A without a real unit orbit.

Now D≪_c H⁴, so τ(D)²≪_{c,ε₀}H^{ε₀} by the elementary divisor bound (choose exponent ε₀/4 in the bound for τ²). Summing over the O_c(H³) triples proves the first term claimed in the theorem for all nonzero A.

For d>1 no zero A is possible. Indeed A=0 would say d b=(L b u/k)² as a rational square, equivalently b/d=(k/(Lu))². Since d is squarefree, d divides the positive integer b. But the Minkowski bound gives b≤(2/π)√|D_K|≤(4/π)√d<d for d≥2. (For d=2, the latter strict inequality is 1.8006<2.) This contradiction is independent of the parity and class choice.

## 3. The Gaussian zero-A branch

Here d=L=b=1 (the Gaussian field has class number one and principal J). If A=0 then k=±u; the congruence identity reads W=±p+s v/u, and integrality with gcd(u,v)=1 forces u|s. Let D'=|s v/u|>0, D'≪_c H. The norm and one-sided p-support imply |W|<p (as Z≠0). For p>D', this forces |W|=p−D'. Thus
$$
Z²=D'(2p−D').
$$
Since p>D' and p is prime, gcd(D',2p−D')=gcd(D',2). If D' is odd, both relatively prime factors are squares, and D'=w² with p=(w²+t²)/2. If D'=2D'' is even, Z²=4D''(p−D'') with coprime positive factors D'',p−D'', so D''=w² and p=w²+t². In either case w≪_c√H, |t|≪√Y, and counting these pairs gives O_c(√(HY)) candidate primes. The primes p≤D' are at most O_c(H) across all triples. This completes the Gaussian bound.

## 4. Actual row consequence

For each actual ordinary prime p>X, the congruence 2^n≡−c mod p², if solvable, is a single residue class modulo ord_{p²}(2)>X, so at most one integer n∈[X,2X] can meet it. Take H=X^κ, Y=X^B. The count of affected rows for d>1 is O_{c,ε₀}(X^{κ(3+ε₀)} log X); this is o(X/log X) by choosing ε₀ small. The Gaussian additional term is O_c(X^{(B+κ)/2}), likewise o(X/log X) under the stated strict inequality. This proves density-one statements in such dyads for both integer and prime exponents by the prime number theorem and dyadic summation if desired.

The result is a restriction on compensated actual owner sources at a prime modulus, not squarefree recurrence. The use of norm D with fixed nonzero discriminant is essential; replacing the true norm bp² by an arbitrary large cofactor profile would not establish it.
