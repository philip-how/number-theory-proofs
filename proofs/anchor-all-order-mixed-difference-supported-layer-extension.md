# Unconditional all-order mixed differences and supported prime-power layer covers

31 December 2026. This extends [All-order native-anchor logarithmic differences](native-anchor-all-order-mixed-difference-period-cover.md) to every actual positive shifted dyadic family, without squarefreeness, native-depth bounds, or even a finite set of primes with unbounded recurrent depths. The forced source is now a genuine prime-power layer with its true compressed period. It is not guaranteed to be an ordinary prime or a repeated-square layer.

## 1. Arbitrary fixed anchor and genuine layers

Fix an odd integer c (either sign), choose r≥1 with A=2^r+c>1, and let L be a common multiple of ord_{q^{I_q+1}}(2) for every q|A, where I_q=v_q(A)≥1. Thus every anchor valuation is frozen exactly in the progression n=r+Lt:
\[
 2^{r+Lt}+c\equiv A\pmod {q^{I_q+1}},\qquad q\mid A.
\]
The quotient
\[
 G=2^L,\quad C=2^r/A,\quad R(t)=(2^{r+Lt}+c)/A=1+C(G^t-1)
\]
is a positive integer coprime to A for all t≥0, with R(0)=1. Choose any actual anchor prime p|A, set I=v_p(A), V=v_p(G-1)≥I+1 and h=V-I≥1. Here I can be arbitrary, and p may be ordinary or native. All primes are odd. Define
\[
 f(t)=\log_p(R(t)^{p-1}),\qquad z_q=\log_p(q^{p-1})\quad(q\nmid A).
\]
The p-adic logarithms are principal-unit logarithms. The exact actual factorization, with no squarefree assumption, is
\[
 f(t)=\sum_{q\nmid A}v_q(R(t))z_q
     =\sum_{\substack{q\nmid A,\ j\ge1\\q^j\mid R(t)}}z_q.
\tag{1}
\]
Each sum at a fixed actual row is finite. For every supported layer (q,j), the congruence q^j|R(t) is a single phase of t modulo
\[
 e_{q,j}=\operatorname{ord}_{q^j}(G)
 =\operatorname{ord}_{q^j}(2)/\gcd(\operatorname{ord}_{q^j}(2),L).
\tag{2}
\]
This follows from G^t≡-c/2^r mod q^j, since q∤A; if q|c there is no supported layer. The phase is nonzero modulo its true period because R(0)=1, so e_{q,j}>1 for a supported outsider. Repeated equal periods across different layers are allowed.

## 2. Exact valuation at arbitrary anchor depth I

For every d≥1, increments H_1,…,H_d≥1 and t_0≥0, the following equality holds unconditionally:
\[
 \boxed{\displaystyle
 v_p(\Delta_{H_1}\cdots\Delta_{H_d}f(t_0))
 =d h+\sum_{j=1}^d v_p(H_j)+v_p((d-1)!).}
\tag{3}
\]
This is the same proof as the native-anchor theorem (which used I=1), with the following exact changes.

At t_0 put C_0=C G^{t_0}/R(t_0), x_0=log_p(1−1/C_0), y_j=H_j log_p G. Then v_p(C_0)=−I, v_p(x_0)=I, v_p(y_j)≥I+1. The logarithmic factorization into singular log(1−x/x_0) and analytic unit log(E(x−x_0)/E(−x_0)), E(y)=(exp y−1)/y, is identical. The higher singular-log terms divided by the leading term gain at least k−k/(p−1)>0 for excess degree k≥1, because each y_j/x_0 has valuation at least one. The leading term has valuation
\[
 U=\sum_j v_p(y_j)-dI+v_p((d-1)!).
\]
For d≥2, in the Bernoulli expansion of the analytic-unit logarithm, the monomial with exponents a_0≥0 on −x_0 and a_j≥1 on increments y_j has n=d+k+a_0 and k=Σ(a_j−1). Its valuation minus U is at least
\[
 dI-1-\frac{d-2}{p-1}
 +\left(I+1-\frac1{p-1}\right)k
 +\left(I-\frac1{p-1}\right)a_0-v_p(n).
\]
This is bounded below by the same positive n/2+k−v_p(n) in the I=1 proof because I≥1 and p≥3. Convergence and all inclusion-exclusion steps are unchanged. For d=1, compare R(t_0+H_1)/R(t_0)-1 directly: its valuation is V−I+v_p(H_1)=h+v_p(H_1)>0 by LTE, and the principal-unit logarithm preserves that valuation. Finally v_p(y_j)=h+I+v_p(H_j) in U proves (3).

Thus no native-prime assumption enters the analytic valuation statement.

## 3. Unconditional actual layered cover

Fix positive increments H_1,…,H_d, let D=ΣH_j and k=d h+Σv_p(H_j)+v_p((d−1)!)+1. Call q active when z_q is nonzero modulo p^k. Among the actual corner rows t=t_0+Σ_{j∈S}H_j, there exists an actual active supported layer (q,b) such that
\[
 \boxed{e_{q,b}\nmid H_j\quad\text{for all }j=1,\ldots,d.}
\tag{4}
\]
Indeed expand the finite actual factorization (1) modulo p^k at every corner. Terms not appearing at a corner are zero there. Each layer indicator whose true period divides some H_j is annihilated by the corresponding difference operator. If every active occurring layer had this property, the entire mixed difference would vanish modulo p^k, contradicting (3), which has exact valuation k−1. Distinct or repeated corner offsets are treated with their actual inclusion-exclusion multiplicities, just as in the original proof.

Therefore the mixed period-cover screen and its balanced prime-power bucket applications from §§3–4 of the native-anchor companion hold verbatim for **true compressed supported layer periods** e_{q,b}. They yield real layer witnesses in each window; no assertion about the depth b or base-Wieferich nature of q is required or implicit.

If one additionally assumes the set of primes with unbounded recurring contact depths is finite, it can be included in the finite frozen support of L: for a prime in that set dividing A, include its order at anchor depth plus one; for a prime not dividing A, include its tame order to freeze noncontact. Then every outsider actual q has one constant tame-class depth b_q<w_q (LTE), and the layer sum for q combines to b_q z_q times its single tame phase. The same cover applies using these grouped coefficients and tame compressed periods, without a uniform bound on b_q. In particular the all-good case of the original theorem is recovered with b_q=1 and all q native.

The general unconditional result is deliberately a layered statement. It does not ensure a forced layer has exponent ≥2, and does not exclude ordinary or native high square owners of arbitrary periods. Hence it is not a proof of fixed-shift squarefree infinitude.