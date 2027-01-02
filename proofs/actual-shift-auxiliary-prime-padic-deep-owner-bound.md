# Auxiliary-prime enlargement gives a subexponential local depth restriction on actual fixed-shift owners

2 January 2027. AI-assisted partial proof. Fix coprime integers a≥2, nonzero c (including c=±1). For any positive n and odd prime p∤ac let W_p(n)=v_p(a^n+c). There are absolute positive κ and fixed-base threshold p_0(a,c) such that for p>p_0

    W_p(n) ≪_{a,c} p exp(−κ log p/log_2 p) log(2n).          (1)

This is a direct generalization of the rational auxiliary-prime enlargement in Stewart's 2013 Lucas/Lehmer argument to the fixed two-base linear form a^n/(−c)−1. It applies to every actual contact, including unpaired native and ordinary owners, and does not use an affine index relation. In particular, for each fixed δ>0, if X<n≤2X and W_p(n) log p≥X^δ, then for sufficiently large X,

    p > X^δ exp(c_δ log X/log_2 X)                          (2)

with some c_δ>0. Also uniformly X<n≤2X, the total log valuation mass carried by primes p≤√X exp(c_0 log X/log_2 X) is o(X), for some absolute c_0>0. These are deep-owner restrictions and do not imply the absence of low-depth p².

A fixed-affine corollary at the end strengthens the uniform full log-size tail enough to reach the endpoint half log-moment.

## 1. Proof by rank enlargement of a rational two-base form

Use C. L. Stewart, “On divisors of Lucas and Lehmer numbers”, Acta Mathematica 211 (2013), 291–314, Lemma 3.1 in the published version (Lemma 5, pp. 8–9 of the author's PDF), https://projecteuclid.org/journals/acta-mathematica/volume-211/issue-2/On-divisors-of-Lucas-and-Lehmer-numbers/10.1007/s11511-013-0105-y.pdf . This is a consequence of Yu's p-adic logarithm theorem. In the rational-field, unramified p≥5 case d=f=1, with the residue-index parameter δ≥1 replaced by 1 (an upper bound), it states the following for r multiplicatively independent p-adic rational units α_i and integer coefficients b_i, not all zero, B=max(2,|b_i|):
    v_p(∏α_i^{b_i}−1)
      ≤ C_0^r r^{C_1}
         max(p(r/log p)^r, e^r log p)
         ∏ h(α_i) · max(log B,C_2 r²),                     (3)
where C_0,C_1,C_2 are absolute positive constants. This displayed convenient version follows directly from the lemma's explicit factor 376 sqrt(r+1) (7e(p−1)/(p−2))^r log(e^4(r+1)) times the indicated maximum. Its height factors are absolute logarithmic Weil heights, *not* inflated to max(height, log p). The proof below uses this crucial property. We use the unconditional δ=1 upper bound regardless of the Kummer condition.

Put r=floor(log p/(A log_2 p)) for a large absolute A to be fixed. For sufficiently large p this exceeds 2. First assume |c|>1. Choose r−2 distinct auxiliary primes q_i not dividing acp, using the first available primes. Their logarithms are ≤2 log r for all large p by the prime number theorem and the fixed finite excluded prime support. Let Q=∏q_i and use the rational units
    α_1=a/Q,    α_2=|c|,    α_3,...,α_r=q_1,...,q_{r−2},
    b_1=2n,     b_2=−2,    b_3,...,b_r=2n,...,2n.
Their product ∏α_i^{b_i}=a^{2n}/c², and all are positive rational p-units. If p|a^n+c, then a^n−c≡−2c mod p, so at odd p∤ac the valuation of the product minus one is exactly W_p(n); at a noncontact, the claimed bound is automatic. This squares away all sign-convention issues. They are multiplicatively independent: in a relation, a prime dividing a but not cQ forces the coefficient of α_1 to vanish; one dividing c then forces the coefficient of α_2 to vanish; distinct auxiliary primes force all remaining coefficients zero. The product minus one is nonzero by independence. This construction keeps all coefficients nonzero and avoids adding a dependent height factor.

We have h(α_1)≤log a+Σlog q_i≪_{a,c} r log r, h(α_2)=log|c|, and h(α_i)≤2 log r for i≥3. Hence the product of heights is ≪_{a,c} r^{O(1)} (2 log r)^r. Also log B and r² maximum is ≪r² log(2n). As p grows, r≈log p/(A log_2 p), so
    e^r log p ≪ p(r/log p)^r:
the logarithm of the right side is log p−r log((log p)/r)=(1−o(1))log p, while the logarithm of the left side is o(log p). Therefore (3) yields
    W_p(n) ≪_{a,c} p r^{C_3} (C_4 r log r/log p)^r log(2n)
for absolute constants C_3,C_4. Choose A>4C_4; then C_4 r log r/log p≤1/4 for large p, and the polynomial factor is absorbed into (1/2)^r. Since r≥log p/(2A log_2 p) eventually, obtain (1) with κ=log 2/(2A) decreased if necessary. No assumption on p's arithmetic relation to n is used. All fields are Q, hence degree, residue degree, and ramification index are one, and the prime ideal over p is unramified. For c=±1 omit α_2 and choose r−1 auxiliary primes. Use the same α_1=a/Q, all remaining α_i=q_i, all exponents 2n; the product minus one is a^{2n}−1. At an odd contacting p, at most one of a^n−1 and a^n+1 is divisible by p, and its valuation is exactly v_p(a^{2n}−1). The same height product estimate and bound apply.

Stewart's original application exploits one base in Lucas/Lehmer values, but his Lemma 5 allows the present two fixed independent rational bases; the auxiliary-prime construction and bound are included explicitly here. No novelty claim about this generalization is made without a literature review.

## 2. Actual unpaired deep-contact consequences

For |c|>1, the [fixed two-logarithm estimate](actual-affine-two-logarithm-uniform-half-tail.md), §1, in fact also applies without an affine relation when p has a polynomial upper bound in X. On supporting p the joint order is d_p, and n≤2X, p≤X^{O(1)} imply
    W_p log p ≪ d_p log²(CX)/log p ≤ p log²(CX)/log p.       (4)
For bounded p, the same fixed-base estimate gives W_p log p≪_{p,a,c} log²(CX). Treat p=2 separately by the rational fixed-p two-logarithm estimate (or an equivalent fixed-p p-adic linear form bound), not by (1). For c=±1 replace (4) by the elementary LTE bound W_p log p≤w_p log p+log(2n)≪p+log X, where w_p log p≤d_p log a follows from a^{d_p}−1 and the exact order d_p; at p=2 use the corresponding 2-adic LTE bound O_a(log X). This gives all the same low-prime and intermediate estimates.

Suppose W_p logp≥X^δ. If p≤X^{δ/2}, (4) is o(X^δ). If X^{δ/2}<p≤X^δ exp(c_δ logX/log_2X), then log p/log_2 p≥(δ/3)logX/log_2X for all large X and log p≪_δ log X. Bound (1), multiplied by log p, gives
    W_p logp ≪ X^δ exp((c_δ−κδ/3)logX/log_2X) log²X
           = o(X^δ)
when 0<c_δ<κδ/3. This proves (2), including when a proposed upper interval is larger than the affine range (there is no affine hypothesis). The restriction is on actual deep prime-power mass, not merely squarefree kernel.

Put Y=√X exp(c_0 logX/log_2X) where 0<c_0<κ/10. To bound the log mass of all contact primes ≤Y, the p≤X^{1/4} part is O(X^{1/2}log²X)=o(X) by (4) and summing all positive integers as potential primes. For X^{1/4}<p≤Y apply (1); then log p/log_2p≥(1/5)logX/log_2X, and the sum of W_p logp is at most
    O(Y² log²X exp(−(κ/5)log X/log_2 X))=o(X).
Consequently any positive proportion of total log mass of a^n+c must appear above this moderate prime-height cutoff. In particular such a cutoff cannot contain all repeated-prime log mass if the latter is of order X. This is a pointwise restriction; it cannot eliminate a single ordinary square p² of small logarithmic mass.

## 3. Endpoint uniform half log-moment for fixed affine squareparts

Now assume |c|>1 and additionally fix a primitive affine form un+v, u≥1, and omit its zero row. Let L_p=max(0,W_p−w_p), w_p=v_p(a^{ord_p(a)}−1). Define T=∏_{odd p|un+v} p^{L_p} and full affine odd squarepart S=∏ p^{floor(W_p/2)}. We sharpen the [uniform fixed-affine half-tail](actual-affine-two-logarithm-uniform-half-tail.md). For some c>0, uniformly actual n≤X and large L,
    P_X(log S>L), P_X(log T>L)
       ≪ L^(−1/2) exp(−c log L/log_2 L)/log L.             (5)
In particular E_X[(log S)^(1/2)] is bounded uniformly X (the previously available log denominator alone was insufficient for the endpoint).

For local threshold R≫1 let E_X(R) be any menu-support p with L_p logp≥R. Set Y=R exp(c_1 log R/log_2 R) with c_1>0 sufficiently small compared with κ. The event is empty unless X≫R by |a^n+c| height. In the branch X≤Y^{3/2} we have log(CX)≍log R. No eligible p≤R^{1/2} is possible by (4). If R^{1/2}<p≤Y then (1) and log p/log_2p≥(1/3)log R/log_2R give W_p logp≪R exp((c_1−κ/3)logR/log_2R)log²R=o(R). Hence all eligible primes exceed Y. The earlier fixed-affine first-marker census for p>Y gives relative count O(X/(Y² logY)); each positive nonzero affine evaluation factors as p k, with k≪X/Y, and a^{k−v}−(−c)^u is a nonzero rational p-marker of log height O(1+k), each p,k recovering at most one n. If Y>CX this set is empty, else X/Y bounded below and the count applies. Negative nonzero affine evaluations are bounded and irrelevant. Therefore this branch costs O(Y^−1/2/logY).

In the branch X>Y^{3/2}, use the earlier [uniform actual local surplus bound](actual-affine-full-uniform-log-tail.md), §1, giving O(exp(−R/2)+X^−1/3/logX)≪Y^−1/2/logY. Thus uniformly X,
    P_X(E_X(R)) ≪ R^−1/2 exp(−(c_1/2) logR/log_2R)/logR.

Aggregate as before. If X≤L², primes p≤L/(logL)^4 contribute in total o(L) to log T: (4) bounds each local mass by O(p log²L), and at most O(logL) primes divide the nonzero fixed affine form of size O(X). At most three supported primes exceed this cutoff, since their product divides the form. Thus total log T>L gives a local term >L/8, to which the improved local estimate applies. If X>L², use the uniform affine index-factor Kim tail for support count K to remove K> C logL/log_3L at cost O(L^−2). The earlier local bound at R=L/K_0 (K_0=C logL/log_3L) gives O(exp(−L/(2K_0))+X^−1/3/logX)≪L^−2/3/logL, negligible at the new scale. This proves (5) for T.

The contacting native plateau A has the previously established uniform tail O(L^−3/2(logL)^−1/2). Since S≤AT, the same bound (5) holds for S; if including p=2 its known local fixed-prime uniform tail O(L^−1) is again negligible. Finally integrate (5) against (1/2)L^−1/2 dL at L large. Substitution x=log L leaves an integrable bound exp(−c x/log x)/x, proving the endpoint claim. Fixed finite menus follow by union bounds and sums of moments.

The endpoint affine result is separate from the unpaired deep-owner bound (1)–(2). None implies squarefreeness at arbitrary unpaired ordinary or native depth-two contacts, and no fixed-shift squarefree-infinitude case is established.
