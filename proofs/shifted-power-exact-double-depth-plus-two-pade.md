# Full double-depth-plus-two slope for fixed depth at least four

28 December 2026. AI-assisted research. Companion to [the earlier unconditional low-carry and Hankel theorem](shifted-power-maximal-pade-low-carry-hankel.md). The earlier argument gives the additive admission and all branches except its maximal diagonal case C. This note eliminates the remaining subthreshold branch for every fixed depth e≥4, using both the modulus k and the pure-base modulus b^h at once.

## Theorem

Fix integer e≥4, a≥1, b≥2, s≥1, r≠0 and a sign ε. Along actual positive integer hits
```
sD=k b^m+r,   D^e | b^n+εa>0,
```
with m→∞, we have **liminf n/m ≥ 2e+2**, for every fixed base b and with no coprimality assumption. This uses the previously established unconditional additive admission (classical Subspace theorem); the subsequent congruence arguments are elementary and exact. It does not apply to unrestricted moving residues and does not show squarefree infinitude.

## 1. Common notation and residual coefficients

It suffices to consider the j=2 maximal diagonal branch in §§3–5 of the preceding note, with X=b^m, κ=k/r, T=κX, l=e−1, h=n−(2e+1)m, W=εb^h/a, d=(1+T)^e, and its fixed-denominator B and diagonal quotients M_t. Suppose n≤(2e+2−δ)m for a fixed δ>0 along infinitely many hits. The earlier proof gives 0≤h<m, |W|≫k≫X^(e/(e+1)), and B/k²=o(1), with
```
M_t=(V_t(T)B−κ² U_t(T))/X^(2t+1)
d M_t = W X^(2(l−t)) V_t(T) + κ^(2t+3) C_t(T),
M_t ∼ −u_t κ^(t+2)/X^(t+1),  u_t=[T^t]U_t.
```
Here U_t,V_t are the normalized [t/t] Padé polynomials of F_2, with V_t(0)=1; C_t is the exact rational polynomial obtained by dividing the numerator of V_t F_2−U_t by T^(2t+1) after multiplying by (1+T)^e. All denominators are fixed. Write c_t=C_t(0). As in the preceding determinant proof, strip signs and use the rectangular Jacobi–Trudi determinants. The leading coefficient u_t has sign (−1)^t and size
```
U_t* = binom(e+1,t+2)/binom(2t+2,t).
```
The first residual coefficient is the last-row Schur complement with the extra row h=2t+1 and first column s=0: the numerator is the rectangle of width j+t+1 and height t+1, divided by the normalization rectangle of width j+t and height t. The sign in the positive-coefficient series comes from moving the first column to the last, (−1)^t; restoring T→−T and j=2 gives sign (−1)^(t+1). The ratio of adjacent width rectangles telescopes by the Weyl dimension formula, so
```
|c_t| = U_t* (e+2)_(t+1)/(t+3)_(t+1),
```
where (z)_k is the rising factorial. These formulas include t=0 directly.

## 2. All fixed depths e≥5: quadratic congruence

Use the three monomials M_0 M_4, M_1 M_3 and M_2², all of index sum 4. Choose rational λ=(λ_0,λ_1,λ_2) annihilating the constant row (1,1,1) and the residual row (c_0c_4,c_1c_3,c_2²), but not the leading row (u_0u_4,u_1u_3,u_2²). They exist: these rows have determinant
```
−e^4 (e−3)(e−2)^2(e−1)^3 (e+1)^4(e+2)^2(e+3)(e+4)
   (2e+1)(2e+3)(77e²+228e+271) / 3650222112768000000,
```
which is nonzero for e≥5. The signs in the product rows are positive because the index sum is even. For reproduction, the following exact symbolic computation checks the displayed determinant by polynomial factorization:

```python
import sympy as S
e=S.symbols("e")
U=[S.prod(e+1-i for i in range(t+2))/S.factorial(t+2)/S.binomial(2+2*t,t)
   for t in range(5)]
C=[U[t]*S.rf(e+2,t+1)/S.rf(t+3,t+1) for t in range(5)]
print(S.factor(S.Matrix([[1,1,1],
    [C[0]*C[4],C[1]*C[3],C[2]**2],
    [U[0]*U[4],U[1]*U[3],U[2]**2]]).det()))
```

Put P=λ_0 M_0 M_4+λ_1 M_1 M_3+λ_2 M_2². Expand d²P via the exact common-denominator identity. All W² terms share X^(4l−8), and their polynomial coefficient Σλ_i V_t V_{4−t} has zero constant term (V_t(0)=1). Thus it is divisible by T=κX. The mixed terms contain W and a factor κ^(2t+3) with t≥0. Finally pure-remainder terms share κ^14 and their polynomial coefficient has zero constant term by the c-product cancellation, hence it contains T. Since h≤m, X is divisible by b^h. Every term belongs to k b^h times a fixed rational lattice.

Therefore d²P∈(k b^h/C)Z for a constant C. For any prime dividing b, d is a unit for sufficiently large m since κ has fixed denominator. At primes not dividing b with v_p(k)>v_p(r), d is a unit also; if v_p(k)≤v_p(r), the missing valuation is bounded by the fixed r and the denominator bound for P. Consequently
```
P ∈ (k b^h/C')Z
```
for fixed C', **even when k and b^h have large common factors**. This is the reason the two cancellations were chosen together, rather than just using the least common multiple of the two moduli.

By the nonzero leading row and the asymptotics of M_t, P is nonzero eventually and |P|≪k^8/X^6. Its nonzero lattice lower bound gives k b^h≫k² ≪ k^8/X^6, hence k≫X. Since |W|≫k, this contradicts the fixed δ margin. Thus the theorem holds for all e≥5.

## 3. Depth four: quartic congruence

Fix e=4,j=2,l=e−1=3. In the potentially limiting branch, let X=b^m, κ=k/r (r fixed nonzero), h=n−(2e+1)m, W=ε b^h/a. Assume n≤(2e+2−δ)m for fixed δ>0 along infinitely many hits. Earlier results give W≫k≫X^{e/(e+1)}, B/k²=o(1), h≥0 and h<m. The fixed-denominator diagonal quotient M_t has exact identity
 d M_t=W X^{2(l−t)}V_t(T)+κ^{2t+3} C_t(T),  d=(1+T)^e, T=κX,
where C_t(0)=c_t is the leading residual coefficient, and
 M_t=−u_t κ^{2+t}/X^{t+1}(1+o(1)), u_t=[T^t]U_t.
The identity follows by multiplying V_t F_2−U_t by (1+T)^e and dividing its order-2t+1 polynomial remainder by T^{2t+1}. All polynomials fixed rational, all M_t,W have uniformly bounded denominators.

For e=4 direct rational Padé systems give
 V0=1,
 V1=1+7T/4,
 V2=1+8T/3+28T²/15,
 V3=1+27T/8+27T²/7+3T³/2,
 u=(10,−5/2,1/3,−1/56),
 c=(−20,21/4,−8/15,1/56).
These follow by solving the Toeplitz systems for F_2(T)=Σ_{h≥0}(−1)^(h+2) binom(5+h,3)T^h. The signless formula in the quadratic proof above agrees.

Consider the five degree-four monomials with index multisets (0,0,3,3),(0,1,2,3),(0,2,2,2),(1,1,1,3),(1,1,2,2), each of index sum6. For each monomial m let V_m=∏_{t∈m}V_t, c_m=∏_{t∈m}c_t, u_m=∏_{t∈m}u_t. In the stated order of columns, the matrix with rows constant, linear, quadratic coefficients of V_m, then c_m, then u_m is
[
 [1,1,1,1,1],
 [27/4,187/24,8,69/8,53/6],
 [8559/448,84997/3360,404/15,6891/224,23453/720],
 [25/196,1,2048/675,1323/512,196/25],
 [25/784,25/168,10/27,125/448,25/36]
].
Its exact rational determinant is 8272246477/54623600640 ≠0, independently computed by rational Gaussian elimination. Hence there are fixed rational coefficients λ_m annihilating first four rows but not last.

Put P=Σ_m λ_m∏_{t∈m}M_t. In the expansion of d^4 P:
 - Pure W^4 terms share X^{2(4l−6)} and contain polynomial Σλ_m V_m(T) divisible by T³, from the first three cancellations. They belong to k³ b^h times fixed rational lattice.
 - Every mixed term contains at least one W and at least one κ^{2t+3} (t≥0); hence it belongs to k³ b^h times fixed lattice, since all X powers nonnegative.
 - Pure C terms share κ^{2·6+3·4}=κ^24, and Σλ_m∏C_t(T) has zero constant by the fourth cancellation. Factor T=κX; since X divisible by b^h (h<m), this is again in k³ b^h times fixed lattice.
Therefore d^4P∈(k³ b^h/C)Z for a fixed denominator C. At primes dividing b, d is a unit for sufficiently large m, since κ has bounded denominator and X→0 p-adically. At primes not dividing b, if v_p(k)>v_p(r), d is a unit; otherwise the k³ valuation to be transferred is uniformly bounded by the fixed r and fixed denominator of P. Thus P itself belongs to (k³ b^h/C')Z uniformly, for arbitrary composite base b and without k normalization.

On the other hand, the last row not annihilated implies
 P=(Σλ_m u_m+o(1)) κ^{2·4+6}/X^{4+6},
since four minus signs cancel and each monomial has same index sum. Hence P≠0 and |P|≪k^14/X^10. The divisibility gives |P|≫k³ b^h≫k⁴ because |W|≫k. So k≫X, and |W|≫k forces n≥(2e+2)m−O(1), contradiction to the fixed δ margin. Every other branch already has liminf n/m≥2e+2 by prior low-carry/off-diagonal arguments. Consequently full slope 10 holds for e=4 with any fixed rational residue, fixed signed shifted power and integer base ≥2. Together with e≥5 quadratic proof above, all fixed e≥4 have liminf≥2e+2. The fixed-degree Padé admission remains unconditional (classical Subspace theorem as in earlier note); no moving-depth or generic squarefree conclusion.
