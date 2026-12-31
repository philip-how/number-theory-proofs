# All-color full CM division irreducibility and exact inert all-depth discriminant

31 December 2026. AI-assisted scope extension of the independently audited all-depth discriminant and high-rank irreducibility theorem. Retain the point on E, and all actual-owner hypotheses, from the all-color split/inert whole-rank ray note:
\[
 n=4k+j,\ U=2^k,\ A=2^j,\quad AU^4+1=Tz^2,\quad
 E:y^2=x^3-4AT^2x,\quad Q=(-4AU^2/z^2,4AU(1-AU^4)/z^3).
\]
At an actual p∤T, p^b||z, p≥5, put m=max(0,e−b+1). Use n≥4. The full p^e-division fiber algebra over Q has dimension p^{2e}; use its maximal-order field-factor discriminant.

**Theorem.** For every e≥1 the exact local discriminant exponent at the actual p is
\[
  \begin{cases}
  \displaystyle e p^{2e}-\frac{2p^e(p^e-p^m)}{p-1},
                                          &p\equiv1\bmod4,\\[6pt]
  \displaystyle e p^{2e}-\frac{2(p^{2e}-p^{2m})}{p^2-1},
                                          &p\equiv3\bmod4 .
  \end{cases}
\]
Under p²>Cn for the absolute fixed-curve height constant, this algebra is a single field at **every** even depth and both splitting types, with full global translation subgroup (Z/p^e Z)^2 over the torsion field. Thus every sufficiently late actual full-rank native owner has the claimed irreducible global field. For inert p at b=1 the global irreducibility holds without the height bound. For split p at b=1 the old local indivisibility proof also works whenever \(p\nmid\#E(\mathbb F_p)\); in particular for split p≥13 because E(Fp) has even order (rational 2-torsion) and by Hasse that order is <2p. The local formula needs none of these global irreducibility qualifications.

## 1. Global full p-primary Kummer image

By the all-color point theorem, Q is not p-divisible over Q or K=Q(i) under p²>Cn, and at b=1 for inert p this nondivisibility follows locally from the supersingular formal kernel/log argument. Likewise at split p,b=1 with p∤#E(Fp), any local p-preimage would have trivial reduction and hence be formal, which is impossible at depth one. Thus all the asserted cases have global p-indivisibility over K (for the rational Q, trace down the quadratic extension reduces K-divisibility to Q).

At split p, the two CM lines over K on the p-adic Tate module have unequal diagonal tame inertia at the two primes over p. Complex conjugation swaps them, and the product of a tame diag(a,1) element with its conjugate gives the central scalar diag(a,a) in the global torsion image with \(a-1\) a unit. Hence the previously audited Sah argument applies unchanged: H¹ of the torsion Galois image with coefficients E[p] vanishes; nondivisibility of Q persists over the full torsion tower; and its nonzero Kummer image modulo p is stable under the unequal diagonal inertia and line-swapping conjugation, hence full. Closed subgroup Nakayama gives the whole Tate module.

At inert p, work directly over K, where the full torsion Galois image is abelian inside \(\mathcal O_{K,p}^\times\). Its reduction mod p contains all \(\mathbb F_{p^2}^\times\), by the tame Eisenstein torsion field proof in the preceding all-color note. Choose a central element whose mod-p action is not 1; its difference from 1 acts invertibly on E[p] viewed as one-dimensional over Fp². Sah again gives H¹=0. Nondivisibility persists over K(E[p^\infty]), the Kummer image mod p is nonzero and invariant under Fp²×, hence full because this scalar representation is irreducible over Fp. Its closed Zp-submodule image is then the full Tate module, and projects onto all (Z/p^e)^2 at every finite level. Full translation over K(E[p^e]) entails full translation over the possibly smaller Q(E[p^e]).

The orbit of one division point is consequently the entire fiber of p^{2e} points over Q, proving the irreducibility assertion in each stated range.

## 2. Split local discriminant

For split p the all-color point has good ordinary split CM at p and parameter depth b, as before. The direct connected valuation-partition proof of the earlier all-depth theorem applies verbatim: the connected fiber has core degree p^m with discr mp^m, and branches j=m+1,…,e of degree \(\varphi(p^j)\) with exponent \(j\varphi(p^j)-p^{j-1}\). Its connected exponent is \(e p^e-2(p^e-p^m)/(p-1)\). The split étale line is unramified, so after an unramified base change the whole fiber is p^e translates of the connected fiber. This proves the first line independent of global field transitivity.

## 3. Inert local discriminant by height-two valuation partition

For inert p, use the unramified quadratic base K_p and the supersingular height-two formal group. All p-power torsion is formal; all p^e-preimages of Q are formal because the geometric special-fiber p-power kernel is the identity. Put P0=p² just within this section and \(\phi_j=P0^j-P0^{j-1}\). The formal logarithm over the unramified base allows Q=[p^{b-1}]Q0 with Q0 of depth one. If m≥1 choose a formal point \(\bar R\) with [p^m]\(\bar R=Q0\); if m=0 choose the rational formal p^e-preimage of Q of depth b−e. In both cases \([p^e]\bar R=Q\).

The prepared polynomial of \([p^m](t)-t(Q0)\) for m≥1 is Eisenstein of degree \(P0^m\), by height two and depth-one constant. Thus its roots have valuation \(1/P0^m\). Exact p^j-torsion parameters have valuation \(1/\phi_j\): first-level follows by preparing [p](t)/t, degree P0−1; higher levels follow by the Newton polygon of [p](t)-t(S_{j-1}), dividing the valuation by P0 at each primitive level. Precisely that polynomial's constant valuation is ≤1/(P0−1), the coefficients in degrees less than P0 have valuation at least one, and the P0-th coefficient is a unit. The first segment to degree P0 lies strictly below those intermediate terms and all higher terms, so every preimage has the claimed valuation. There are \(\phi_j\) points of exact order p^j in the rank-two torsion.

Consequently the full formal fiber partitions into the P0^m core roots \(\bar R+S\) with order of S dividing p^m, each of valuation 1/P0^m (or the rational singleton for m=0); and for each j=m+1,…,e, a branch of \(\phi_j\) roots corresponding to S of exact order p^j, all of valuation 1/\phi_j. The distinct valuations make each branch Galois-stable. For each branch the valuation denominator equals the total branch size, forcing its minimal field ramification degree equal to that size. Hence it is totally ramified and irreducible over K_p, with its parameter a uniformizer generating the full valuation ring. Ditto the core if m>0.

By the invariant differential identity, the prepared polynomial of \([p^e](t)-t(Q)\) has derivative at any root of valuation exactly e (not 2e): [p^e]' is p^e times a formal unit. For a root of branch j>m, every exterior branch k>j contributes \(\phi_k/\phi_k=1\) to the valuation of this full derivative, because the difference of two parameters has the valuation of their formal torsion difference of order p^k. All interior roots including the core are P0^{j-1} in number, with difference valuation \(1/\phi_j\), so contribute \(1/(P0-1)\). Therefore the minimal branch derivative has valuation \(j-1/(P0-1)\), and its normalized different/discriminant exponent is
\[
                        j\phi_j-P0^{j-1}.
\]
The core derivative removes e−m exterior contributions one each, giving valuation m and disc \(m P0^m\). Summing the branch maximal-order discriminants gives
\[
 \begin{aligned}
   mP0^m+\sum_{j=m+1}^e(j\phi_j-P0^{j-1})
      &=eP0^e-2\sum_{j=m}^{e-1}P0^j\\
      &=eP0^e-\frac{2(P0^e-P0^m)}{P0-1}.
 \end{aligned}
\]
There are no étale translates at a supersingular prime: these are already all p^{2e} geometric roots. The maximal-order local discriminant exponent is unchanged by the unramified base extension K_p/Qp, and hence this is exactly the second line at rational p.

Thus the same actual native owner of either split type supplies a genuinely irreducible global division field in the high-rank range, with a complete even-depth discrimination fingerprint. This scope extension is not evidence that the resulting fields cannot occur; in particular the known repeated dyadic owner at p=1093 is in the split setting, and the formula is compatible with it.
