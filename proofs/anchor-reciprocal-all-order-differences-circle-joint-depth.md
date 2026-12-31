# Exact all-order anchor reciprocal differences and joint-depth unweighted circle mass

31 December 2026. AI-assisted research note, checked in a separate proof review; no priority or peer-review claim. This adds exact p-adic arithmetic of the reciprocal actual anchor quotient to [the unweighted native circle moment filter](native-circle-unweighted-two-sided-moment-cover.md). The reciprocal mixed-difference valuation itself is unconditional at arbitrary actual anchor depths, as in the published logarithmic mixed-difference theorem. The final distinct-prime mass consequence uses the hypothetical all-good shift circle identity. It improves the bound by including the shift-prime divisibility (which removes the entire c-height loss) and the genuine odd anchor local depths, retaining no multiplicity penalty on the visible prime mass.

## 1. Exact p-adic inverse mixed difference

Use the signed odd dyadic anchor setup: A=2^r+c>1, L freezes each prime-power depth of A by including its order at depth plus one, G=2^L, C=2^r/A, R(t)=1+C(G^t−1) positive integral and coprime to A. Fix an odd anchor prime p|A and put I=v_p(A)≥1, V=v_p(G−1)≥I+1, h=V−I≥1. All valuations below are p-normalized.

For every d≥1, t_0≥0 and positive integer increments H_1,…,H_d, one has
\[
 \boxed{v_p(\Delta_{H_1}\cdots\Delta_{H_d}R(t_0)^{-1})
 =d h+\sum_i v_p(H_i)+v_p(d!).}
\tag{1}
\]
In particular the factorial is d!, rather than (d−1)! as in the logarithmic version. For the original reciprocal row value F(t)^{-1}=A^{-1}R(t)^{-1}, subtract I from the displayed valuation.

**Proof.** Put C_0=C G^{t_0}/R(t_0), x_0=log_p(1−1/C_0), y_i=H_i log_p G and x a sum of a subset of y_i. Then v_p(C_0)=−I, v_p(x_0)=I, v_p(y_i)=V+v_p(H_i)≥I+1. The quotient R(t_0+ΣH_i)/R(t_0) equals 1+C_0(e^x−1). Set E(y)=(e^y−1)/y, E(0)=1. The exact factorization used in the logarithmic proof gives
\[
 (1+C_0(e^x-1))^{-1}=\frac{E(-x_0)}{1-x/x_0}\,\frac1{E(x-x_0)}.
\]
Here E(−x_0) is a p-adic unit. The ordinary Bernoulli expansion of 1/E(y) is Σ_{n≥0}B_n y^n/n!, convergent on pZ_p by the standard bound v_p(B_n)≥−1 (von Staudt–Clausen) and the factorial valuation estimate. Split off n=0 and use (x−x_0)/(1−x/x_0)=−x_0:
\[
 (1+C_0(e^x-1))^{-1}=\frac{E(-x_0)}{1-x/x_0}
 -x_0 E(-x_0)\sum_{n\ge1}\frac{B_n}{n!}(x-x_0)^{n-1}.
\tag{2}
\]
The singular term's geometric series gives the exact leading mixed difference E(−x_0)d!∏_i(y_i/x_0), of valuation
\[
 U=\sum_i v_p(y_i)-d I+v_p(d!).
\]
Indeed a degree n term survives only when every increment exponent a_i≥1. For n=d+k>d, the ratio to the leading term is an integer factorial ratio (d+k)!/d! divided by ∏_i a_i!, times the extra powers of y_i/x_0. By Legendre's formula Σ_i v_p(a_i!)≤k/(p−1); the extra powers have valuations at least k. Hence every higher term has valuation strictly above U, and the gains tend to infinity.

For the analytic term in (2), a surviving monomial has n−1=d+k+a_0, a_0≥0 at −x_0 and a_i≥1 at y_i, k=Σ_i(a_i−1). After multinomial expansion its coefficient contains −x_0 E(−x_0) B_n/(n a_0!∏_i a_i!). Its valuation minus U is at least
\[
 (d+1)I-1-\frac{d-1}{p-1}
 +\left(I+1-\frac1{p-1}\right)k
 +\left(I-\frac1{p-1}\right)a_0-v_p(n).
\]
Here we used v_p(d!)≤(d−1)/(p−1), v_p(B_n)≥−1, and a_i! bounds as before. Since I≥1 and p≥3, this is at least
\[
 n/2+k-v_p(n)>0
 \quad(n=d+k+a_0+1≥2).
\]
The strict inequality follows from n≥p^{v_p(n)}>2v_p(n) when the valuation is positive, and trivially otherwise. The gains tend to infinity, validating all expansions and interchange with the finite mixed difference. Hence the analytic term is strictly higher valuation and cannot cancel the singular leading term. Multiply by the unit R(t_0)^{-1} (since the displayed function was normalized by R(t_0)); v_p(y_i)=h+I+v_p(H_i) gives (1). □

## 2. Add anchor and shift-prime depths to the unweighted circle bound

Assume now c>1 odd, and the hypothetical all-good native squarefree premise of the circle note. In particular every anchor I_p=1. Take its actual anchor progression F(t)=2^{r+Lt}+c, G=2^L, and choose the same integer polynomial
\[
 P(X)=\prod_{i=1}^{d_0}(X^{H_i}-1)
      \prod_{j=1}^{M-1}(G^jX-1)
      \prod_{j=1}^{R-1}(X-G^j),\qquad d_0≥1,\quad M,R≥1.
\]
Here R in the moment exponent notation is a positive integer, distinct from the anchor quotient R(t) in §1. Put m=M+R−2 (number of added factors) and D=d_0+m. Consider T=P(E)(1/F(t)). The previous note proves exactly v_2(T)=R(r+Lt)+L R(R−1)/2 and the uniform arch bound (4). It also identifies den(T) as the product of distinct actual visible native q with q∤their occupation coefficient.

For every prime ℓ|c the rational denominator of T is coprime to ℓ because all physical F rows are. At ℓ the expansion
\[
 1/F(t)=\sum_{\nu≥1}(-c)^{\nu-1}2^{-\nu(r+Lt)}
\]
converges (2 is an ℓ-unit and c is not); application of P(E) kills ν<M exactly. The values P(G^{-ν}) are ℓ-integral, because G is an ℓ-unit and P has integer coefficients. Hence
\[
 v_ℓ(T)\ge(M-1)v_ℓ(c).
\tag{3}
\]
The shift prime contribution restores the entire factor c^{M−1} lost in the arch estimate. It is disjoint from the prime 2 and all anchor primes because gcd(A,c)=1.

For each odd anchor prime p|A, the added moment factors, as operators in the parameter t, are p-adic units times Δ_1+λ with v_p(λ)≥V_p=h_p+I_p. Apply (1) to the reciprocal 1/F rather than the logarithm. An expanded term having j of the m additional first differences has valuation at least
\[
 (d_0+j)h_p+\sum_i v_p(H_i)+v_p((d_0+j)!)-I_p+(m-j)V_p .
\]
Thus the entire T has the lower bound
\[
 \boxed{v_p(T)\ge
 B_p:=D h_p+\sum_i v_p(H_i)-I_p+
 \min_{0≤j≤m}\{v_p((d_0+j)!)+(m-j)I_p\}.}
\tag{4}
\]
This is a lower bound, not an assertion of no cancellation among added factors. Under all-good I_p=1, and d_0≥1,h_p≥1, so B_p≥0. In particular none of these anchor primes is in the reduced denominator; this also follows from the circle phase cover (constant anchor indicators canceled).

The nonzero integer numerator of T now has log absolute value at least its exact 2-adic contribution, plus (M−1)log c by (3), plus Σ_{p|A}B_p log p. Divide by the uniform arch upper bound from the circle theorem. Both the geometric coefficient factor G^{R(R−1)/2} and the shift factor c^{M−1} cancel. With n=r+Lt and X_0=2^n>c we get the strengthened **unweighted** necessary mass
\[
 \boxed{
 \sum_{q:\ q\nmid b_q}\log q=\log\operatorname{den}(T)
 \ge(M+R)n\log2+\sum_{p\mid A}B_p\log p+\log(1-c2^{-n}).
 }
\tag{5}
\]
Only actual uncovered primes of compressed order ≥M+R can be visible by the earlier modulo-q phase argument. The bound is uniform even as the moment orders and cover increments grow. Every visible prime is counted once, with no coefficient magnitude factor.

If there is no anchor, retain (3) and the earlier base/arch proof to obtain (5) with the anchor sum omitted on the whole positive exponent line. When M=R=1 the local valuation (4) is exact by (1); more generally only a lower bound is used with extra roots.

This adds actual local arithmetic to the coefficient-insensitive native-prime denominator capacity. It still does not give an upper bound on the unrestricted high private source bank, and the number of physical support rows is at least M+R. Thus no all-good contradiction or fixed-shift squarefree-infinitude proof is claimed.