# Fixed-scaled Laurent primitive-value equivalence and minority T=3 full-modulus barriers
AI-assisted, internally audited proof note, 27 December 2026. Both fixed-shift Erdős #1102 squarefree-infinitude questions remain open. Complementary arbitrary fixed positive shift eventual-squarefree obstruction remains open. This note concerns *entire* cyclotomic values, not primitive prime factors separately.

## 1. Exact eventual equivalence at fixed odd cyclotomic level
Fix odd D≥1, P(T)=Φ_(2D)(T), n=deg P, ζ primitive 2D-th root, and F(T) an integral Laurent polynomial. For X=2^H, H positive integer, and all sufficiently large H (effective in fixed D,F),
  F(X) ∈ <2 mod P(X)> iff F(ζ)=2^k ζ^u for integers k≥0,u.      (1)
Membership uses rational F(X) with power-of-two denominator; X,2 are units mod P(X) since P(0)=1. The RHS permits sign automatically because 2D even. Backward implication holds for all H; if residue F vanishes, no membership.

Proof. All Laurent residues reduce integrally modulo P because P(0)=1 makes T invertible in Z[T]/P. Let R_F be the remainder of degree<n, R_a the integral remainder of T^a for 0≤a<D. Each R_a nonzero because R_a(ζ)=ζ^a. If R_F=0 then F(X)=0 mod P(X)>1. Suppose R_F≠0; fix C≥1 bounding all coefficient L1 norms of P,R_F,R_a.
P(X)|X^D+1, so 2^(HD)≡−1 modulo P(X). Every group member can therefore be represented as ±2^j with 0≤j<HD. Writing j=aH+b, 0≤a<D and 0≤b<H, B=2^b satisfies 1≤B≤X/2. Any putative membership gives an exact integer equation
  B R_a(X) ± R_F(X)=z P(X)          (2)
with z integer. For X sufficiently large in C, P(X)≥X^n/2, |R_F(X)|≤CX^(n−1), |R_a(X)|≤CX^(n−1), hence |z|≤C+1.
Case z≠0. If deg R_a≤n−2, the left side is O_C(X^(n−1)), impossible. Therefore deg R_a=n−1. Comparing leading powers in (2), with c the leading coefficient of R_a, gives
  |c B/X−z| ≤ (C²+3C+2)/X.
For large X and |z|≥1 this forces B/X≥1/(2C). Since B/X=2^(−j0), j0≥1, we have 2^j0≤2C. Multiply (2) by2^j0 to obtain the fixed integer polynomial equation
  X R_a(X) ±2^j0 R_F(X)−z2^j0 P(X)=0.
Only finitely many a,j0,z,sign possible. For all sufficiently large X, each such equation must be a polynomial identity if it holds (effective Cauchy root bound for all nonzero polynomials in this finite family). But at ζ an identity gives F(ζ)=±2^(−j0)ζ^(a+1), impossible as F(ζ) algebraic integer and multiplying a root of unity by a nonintegral rational power2 is not algebraically integral.
Case z=0. Let deg R_a=d_a, deg R_F=d_F. For each of these nonzero integral polynomials R of degree d, when X≥2C,
  X^d/2 ≤ |R(X)| ≤ C X^d.
Consequently B=|R_F(X)/R_a(X)| is between X^(d_F−d_a)/(2C) and 2C X^(d_F−d_a). With 1≤B≤X/2 and large X, d_F−d_a is 0 or1. If 0, B bounded ≤2C and hence finitely many powers2, (2) must eventually be polynomial identity B R_a ±R_F=0. At ζ yields F(ζ)=signed 2^k ζ^a, required. If difference1, B/X≥1/(2C), same finite j0≥1 argument and evaluation gives impossible nonintegral root multiple. These exhaust membership.
Conversely RHS is a Laurent identity modulo monic Φ_(2D), by minimal polynomial; evaluating X=2^H gives 2^k X^u as power of2 modulo P(X). This proves (1).

Specialization: nonzero constant T not signed integer power2 (e.g. T=−6) is eventually outside <2 mod Φ_(2D)(2^H)> for each fixed odd D. For s≥0, H=2^s gives Φ_(2D)(2^(2^s))=Φ_(2^(s+1)D)(2), by prime-power cyclotomic composition. Thus no full primitive-value membership for T at fixed D and sufficiently large binary grade. This does NOT rule out membership at any primitive prime factor of that value.

## 2. Minority T=3 full Fermat-like arithmetic failure at every grade
Retain normalized minority deviations f=2^A+2^B+2·2^C−4 with A,B,C signed integers; s≥4 is first binary grade, 2^s divides all A,B,C, exactly one A/B odd upon division by 2^s and C odd (T=3). Fix any odd common divisor D>0 of A,B,C, allowing zero deviations. For every t≥s put Y=2^(D·2^s), k=2^(t−s), Q=Y^k+1. Then f∉<2 mod Q>. For t<s also f≡0 mod Q.
Proof. Ord_Q2 exactly 2D·2^t, since it divides that number and every proper divisor ≤D·2^t whose power2−1 is <Q. Thus representatives are ±2^j, 0≤j<D·2^t. Reduce exponent residues mod 2D·2^t via sign relation 2^(D·2^t)≡−1 and divisibility of exponents by D·2^s. Then f is represented by integer sparse signed base-Y polynomial of degree<k with three positive-weight terms of signed weights1,1,2 and constant −4. Its absolute value ≤8Y^(k−1), while signed power representative magnitude≤Y^k/2. Since Y≥2^16, difference magnitude<Q; congruence implies equality as integers. Coefficient comparison against target ±B Y^j, B power2 ≤Y/2, is exact: all digit differences have magnitude<Y, so mod Y then induction force all coefficients zero.
If target degree >0, constant coefficient of f must vanish. To cancel −4 all three positive-weight terms must be constant and have positive sign, forcing f=0, contradiction. If target degree0, all nonconstant groups cancel. When t>s, A,B digit residues mod D·2^t differ (opposite parity on division by D·2^s, D odd). A and B cannot cancel one another, and a lone weight1 cannot cancel weight2; hence every term must be constant, contradicting odd flag. At t=s the signed representative is exactly −6, not a signed power; for t<s the exponents all divisible 2D·2^t and f=0. Done.

This barrier is unconditional at all t and odd common D. For D=1 it concerns every full Fermat modulus; if F_t prime, actual tame failure. It does not preclude native membership at individual primitive p|Q. In particular the previous rank-bank p with 3 in <2> may succeed even while full Q, and at fixed D sufficiently high grade also full primitive Φ, fails.

## 3. Native actual identity context
For actual primitive p of even rank m, H=v_p(2^(p−1)−1)=v_p(Φ_m(2)); a signed power2 congruence modulo p^H yields arbitrary-depth recurring square contacts by LTE. Full primitive-value identities give such congruence simultaneously; subgroup membership tests at individual primitive p need not have a common exponent and need not satisfy (1). Previous exact rank-bank uses real individual ordinary p, not a full-modulus proof. No claim that these barriers obstruct all possible arithmetic methods.


## 4. Uniformity for growing odd levels

The equivalence (1) holds uniformly in odd \(D\ge1\) and integral Laurent \(F\) once \(H\ge 3D+3\log_2(\max(1,\|F\|_1))+5\). Here \(\|F\|_1\) is the sum of absolute Laurent coefficients. Set \(M=\max(1,\|F\|_1)\), \(C=2^D M\). We justify a common bound \(C\) on all polynomial norms in the proof. The polynomial \(P=\Phi_{2D}\) has unit-circle roots and degree \(n\le D\), so \(\|P\|_1\le2^n\). Write \(Q=(T^D+1)/P\), also with unit-circle roots. For any root \(\zeta\) of \(P\), the differentiated identity gives \(|P'(\zeta)|=D/|Q(\zeta)|\ge D/2^{D-n}\). For each Laurent monomial \(T^a\) (including negative exponents) and for \(F\), all root values have absolute value at most \(M\). Lagrange interpolation expresses the remainder as the sum of at most \(n\) terms, each with numerator coefficient norm at most \(M 2^{n-1}\) and divisor at least \(D/2^{D-n}\). Hence every remainder norm is at most \(M 2^{D-1}\).

With this choice of \(C\), the estimates in §1 apply as soon as \(X>16C^3\), in particular \(X\ge2C\) and the comparison forcing bounded \(B/X\) is valid. Every nonidentity polynomial used there, including \(XR_a\pm2^{j_0}R_F-z2^{j_0}P\) with \(2^{j_0}\le2C,\ |z|\le C+1\), has coefficient norm at most \(8C^3\); the cases \(z=0\) have smaller bounds. The elementary Cauchy root bound therefore makes evaluation at \(X>16C^3\) impossible for nonzero such polynomials. Since the displayed sufficient bound on \(H\) implies \(X\ge32C^3\), all the same conclusions follow with variable \(D,F\). For a fixed constant such as \(-6\), this handles full primitive values at levels \(D\) as large as \(H/3-O(1)\). It remains a statement about the complete modulus, not about individual primitive prime factors.
