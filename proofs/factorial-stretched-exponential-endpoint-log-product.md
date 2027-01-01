# Actual factorial cofactor endpoint blocks at unrestricted owner/base heights: a two-log product threshold

Unconditional direct exclusion in a genuine multiplicative cofactor representation, using the classical Bugeaud–Laurent theorem. This extends the published polynomial-base/exterior-height theorem in [the prior endpoint screen](actual-factorial-cofactor-endpoint-log-screen.md) to arbitrary moving bases and all exterior owner heights. The new fixed-bank bound depends on the PRODUCT of reduced-ratio and base logarithmic heights and reaches stretched-exponential p (not merely polynomial p). It does not assert that every actual cofactor has this representation.

## Statement

Fix a nonzero integer c and a constant M>0. Let n→∞, F=n!, N=F+c>0, and let p>n be an actual exterior prime with p²|N and actual Q=N/p²>0. Suppose
    Q=U b^k+V,  U≥1, log U≤M n, b≥2, k≥0, |V|≤Q,
with integer parameters, arbitrary moving b and p (no polynomial bound on either), and define
    R=(c−p² V)/(p² U) ≠0,   A=1+log b,   D=1+h(R),
where h(a/d)=log max(|a|,|d|) for a rational number in lowest terms. There exists κ=κ(c,M)>0 such that every such actual representation for all sufficiently large n satisfies
    A D > κ n/(loglog n)^2.                              (1)
No multiplicative independence, coprimality or sign assumption on V.

In particular for b=p, there is κ'>0 depending only on fixed c,M such that no actual representation exists if
    (1+log p)[1+2log p+log(2+U+|V|)]
           ≤ κ' n/(loglog n)^2.                          (2)
For fixed leading/trailing coefficients U,V, and unrestricted moving exponent k, this excludes the actual owner cofactor shape Q=U p^k+V throughout n<p≤exp(κ'' sqrt(n)/loglog n). More generally U,V may grow with (2). This is a genuine superlinear/stretched-exponential height sector of the specified actual family.

## Named primary input

Bugeaud–Laurent, Minoration effective de la distance p-adique entre puissances de nombres algébriques, J. Number Theory 61 (1996) 311–342, Corollary 1 (fourth PDF page), primary author PDF https://irma.math.unistra.fr/~bugeaud/travaux/logpadicdef.pdf .
For multiplicatively independent positive rational ℓ-units α,β, positive integers e,f, assigned real heights H1≥max(h(α),log ℓ), H2≥max(h(β),log ℓ), the rational degree-one/residue-degree-one specialization is
    v_ℓ(α^e−β^f)
       ≤ [24ℓ/(log ℓ)^4] H1 H2
         max(log(e/H2+f/H1)+loglog ℓ+0.4, 10 log ℓ,10)^2.
This is the exact refined exponent parameter, not a weaker bound with log max(e,f)^2. The dependence on local ℓ is retained below for the all-small-prime bank companion. We use ordinary normalized v_ℓ(ℓ)=1.

## Proof

The defining actual identity is
    F/(p² U)=b^k−R.                                      (3)
R≠0 for n>|c|, since p² cannot divide fixed nonzero c. Also 0<b^k=(Q−V)/U≤2Q, hence
    k log b≤log(2Q)≤O(n log n),  k≤O(n log n/A).           (4)
Here A=1+log b≤constant·log b since b≥2. These bounds remain true if k=0. They use no p or b height cap.

Choose a finite bank E of rational primes depending only on M with Σ_(ℓ∈E) logℓ/(ℓ−1)>2M+2 (prime Mertens). For large n each ℓ∈E is <p and Legendre gives v_ℓ(F)=n/(ℓ−1)+O_ℓ(log n). If v_ℓ(U)>v_ℓ(F)/2 at every ℓ∈E then log U>Mn, contradiction. Thus for some ℓ in this fixed bank,
    T=v_ℓ(b^k−R)=v_ℓ(F/(p²U))≥δ n                     (5)
with δ>0 depending only on E (e.g. 1/(4 max_(ℓ∈E)(ℓ−1))).

Assume a putative violation of (1) with κ a sufficiently small fixed positive constant. Then A,D≥1 and A D≤κ n/(loglog n)^2, so both log b and h(R) are o(n). In particular |v_ℓ(R)|≤h(R)/logℓ=o(n). If the valuations of b^k and R differed, their difference would have valuation at most that of R, contradicting (5). Hence they have the same nonnegative depth g=k v_ℓ(b)=v_ℓ(R)=o(n). Strip exactly:
    b0=b/ℓ^v_ℓ(b),  R0=R/ℓ^g.
They are rational ℓ-units, b0 a positive integer; log b0≤log b, h(R0)≤h(R)+g logℓ≤2h(R). Equation (3) gives
    v_ℓ(b0^k−R0)=T−g≥(δ−o(1)) n.                       (6)
The difference is nonzero since F>0. If k=0 or b0=1, then b0^k=1 and the elementary rational height bound v_ℓ(1−R0)≤(h(R0)+log2)/logℓ is o(n), contradiction. Thus k≥1,b0>1.

Let β=|R0|>0. The difference b0^(2k)−β² is nonzero: equality with R0=b0^k gives F=0, and R0=−b0^k gives (6) of depth at most one. Also its valuation is at least that of (6), because the other factor b0^k+R0 is locally integral.

If b0 and β are multiplicatively dependent, b0=a^u, β=a^w for integer a≥2, integers u≥1,w (possibly w=0, negative), by taking the primitive integer prime-exponent vector of b0 and using rational dependence. Then a is ℓ-unit, the nonzero exponent e=2(uk−w) has |e|≤O(n log n+h(R))=O(n log n) by (4) and |w|log a=h(β). Ordinary LTE at any fixed ℓ gives
    v_ℓ(a^e−1)≪_ℓ log a+log(2+|e|)
                ≪_ℓ A+log n=o(n),
where negative e takes same valuation as |e|. For odd ℓ first use ord_ℓ(a)|ℓ−1, and for ℓ=2 standard odd-base LTE. The removed factor a^(2w) is a unit. Contradiction to (6).

In the independent case use the named two-log theorem with α=b0, β=|R0|, exponents e=2k,f=2, assigned H1=C_E A, H2=C_E D for a fixed sufficiently large constant C_E (finite local bank). The input exponent parameter satisfies
    e/H2+f/H1 ≪ n log n/(A D)+1/A
                ≪ n log n/(A D)
under the assumed violation, by (4). Thus writing t=A D and L=n log n, we obtain
    v_ℓ(b0^(2k)−β²) ≤ C_E' t [log(C_E'' L/t)]²,         (7)
enlarging fixed positive constants to absorb the other terms in the max (L/t→∞). Crucially the divisor k/height(β) and k upper bound by inverse log b together produce t, not separately log n in the exponent parameter.

For 1≤t≤t*=κ n/(loglog n)^2, the function t log²(C_E'' L/t) is increasing for large n (derivative log²−2log>0 throughout the indicated range). At t*, log(C_E'' L/t*)=loglog n+2logloglog n+O_κ,E(1)=(1+o(1))loglog n. The right side of (7) is consequently ≤(C_E'+o(1)) κ n. Choose fixed κ sufficiently small relative to δ; this contradicts (6). All constants are independent of moving U,b,p,k,V. This proves (1).

Finally h(R)≤log max(|c|+p²|V|,p² U)≤2log p+log(2+U+|V|)+O_c(1). Reducing the uniform constant gives (2). For fixed U,V, the left side of (2) is O_c,U,V((log p)^2), giving the stated near-power cofactor height cap for all positive integer k, including growing k. The fixed-leading/log U budget is automatic then.

## Scope

This is an actual owner equality, not a moving synthetic source or local model. It leaves arbitrary actual Q untouched: there is no proved guarantee of one-base multiplicative representation with low product A D. The height cap is a useful new superlinear sector even when exponent k grows on order sqrt(n) log n loglog n (near its upper owner-height endpoint). It complements but does not replace effective abc's different very-high-owner suppression, and no fixed-shift squarefree-infinitude theorem follows.


## Growing fixed-prime-depth bank

Companion to the preceding theorem. Same actual fixed signed c≠0, F=n!, N=F+c>0, exterior p>n, Q=N/p², representation Q=U b^k+V with U≥1,b≥2,k≥0, |V|≤Q, and R=(c−p²V)/(p²U)≠0. NO bound on U,p,b. Put A=1+log b, D=1+h(R), t=A D. This is a genuine all-height extension of the polynomial-base growing-bank result in the published endpoint-log-screen note (§7). No arbitrary cofactor representation is assumed or inferred.

## Theorem

Suppose along a sequence of actual representations t≤n^(β+o(1)) for some fixed 0≤β<1. For every fixed 0<θ<(1−β)/2, uniformly at all rational primes ℓ≤n^θ,
    v_ℓ(U) ≥ (1−o(1)) n/ℓ,
    v_ℓ(p² V−c) ≥ (1−o(1)) n/ℓ.                        (1)
Hence
    liminf log U / log F ≥ (1−β)/2,
    liminf log|p² V−c| / log F ≥ (1−β)/2.                (2)
For c=±1, V must be coprime to all primes in the bank; for general fixed c, its v_ℓ(V) equals v_ℓ(c) in this entire bank for sufficiently large n (p>n). V=0 is impossible on these sequences. If log p=o(logF), then liminf log|V|/logF≥(1−β)/2 as well. Under the same sub-factorial height hypothesis log p=o(logF), for nonoverlapping ordinary endpoint blocks 0≤V<b^k, the empty gap satisfies
    limsup (k log b−log max(1,V))/log F ≤ β.             (3)
In particular any absolute small trailing block |V|=exp(o(logF)) is excluded with log p=o(logF) in the indicated log-height product regime, even if U is allowed arbitrary factorial-sized height.

The product hypothesis allows log b≤n^α, h(R)≤n^γ whenever α,γ≥0 and α+γ<1 (take β=α+γ). For b=p this reaches stretched-exponential exterior heights; no polynomial bound on p or b is used.

## Uniform local bound and proof

As in the fixed-bank theorem, exact
    F/(p²U)=b^k−R,  k log b≤log(2Q)≤O(n log n).
Write T_ℓ=v_ℓ(F/(p²U))=v_ℓ(b^k−R), allowing negative values. We claim for every prime ℓ≤n,
    T_ℓ ≤ D/logℓ + C ℓ t (log n)^4                    (4)
with absolute/fixed-c constants independent of ℓ,U,b,p and k, along a sequence t≤n^(β+o(1)) (therefore t≤n, h(R),log b≤n eventually).

If T_ℓ≤h(R)/logℓ the claim is immediate. Otherwise equal valuations are forced, g=v_ℓ(b^k)=v_ℓ(R)≥0, g≤h(R)/logℓ. Put b0=b/ℓ^v_ℓ(b) and R0=R/ℓ^g, both ℓ-units, h(R0)≤2h(R), log b0≤log b. Then v_ℓ(b0^k−R0)=T_ℓ−g. If k=0 or b0=1, directly use v_ℓ(1−R0)≤(h(R0)+log2)/logℓ. If R0=−b0^k, the post-strip valuation is at most one; if R0=b0^k, original nonzero F rules out. Otherwise squaring gives nonzero b0^(2k)−|R0|² with valuation at least T_ℓ−g.

For multiplicative dependence, write b0=a^u, |R0|=a^w as before, integer a≥2 ℓ-unit and nonzero e=2(uk−w). Uniform |e|≤O(n log n) since |w|log a=h(|R0|)≤2h(R)≤2n. For odd ℓ first use order d≤ℓ−1 of a modulo ℓ; if d∤e valuation zero, otherwise LTE
    v_ℓ(a^e−1) ≤ d log a/logℓ + log|e|/logℓ
                   ≪ ℓ A+log n .
For ℓ=2 use the ordinary odd-unit LTE bound O(log a+log|e|), same upper. This fits (4), as does the direct-height exceptional case.

For independence use exactly the primary Bugeaud–Laurent Cor1 rational specialization cited and verified in fixed-bank7163b. Assign H1=O(A+logℓ), H2=O(D+logℓ), both at least their required heights and logℓ. Then H1H2≪t(1+logℓ)^2≪t(log n)^2. The refined exponent b'=2k/H2+2/H1≤O(nlog n) and the other max terms are O(log n) uniformly ℓ≤n (heights≥logℓ≥log2). The coefficient 24ℓ/(logℓ)^4≤Cℓ. Thus
    v_ℓ(b0^(2k)−|R0|²) ≪ ℓ t (log n)^4.
Adding g≤D/logℓ proves (4), including all sign and dependence cases. No multiplicative independence of the original bases is needed.

Compare with n/ℓ uniformly for ℓ≤n^θ. The ratio of the second term in (4) to n/ℓ is ≤C n^(2θ+β−1+o(1)) (log n)^4=o(1) since 2θ+β<1. The first term is smaller because θ+β<1. Hence T_ℓ=o(n/ℓ), uniformly. As p exterior, v_ℓ(U)=v_ℓ(F)−T_ℓ and v_ℓ(F)≥floor(n/ℓ)=(1−o)n/ℓ uniformly. This proves the first line of (1). For the other,
    p²V−c=−p² U R,
and |v_ℓ(R)|≤h(R)/logℓ=o(n/ℓ), giving the second line of (1). Since p is ℓ-unit and v_ℓ(p² V−c)>v_ℓ(c) uniformly for large n (n/ℓ grows), it follows v_ℓ(V)=v_ℓ(c) for every ℓ in the bank. Nonzero c precludes V=0 by (1) alone at ℓ=2 for large n.

Summing v_ℓ(U) logℓ and v_ℓ(p²V−c) logℓ over the bank, Mertens weighted prime sum Σ_(ℓ≤n^θ)logℓ/ℓ=(θ+o(1))log n gives lower log masses (θ−o(1)) n log n. Since log F∼n log n, let θ→(1−β)/2 as a fixed parameter to get (2). If log p=o(logF), height inequality |p²V−c|≤p²|V|+|c| implies the same mass fraction for |V|. In the ordinary nonoverlapping case, Q≥U b^k and Q≤F+|c|, so
    k log b−log V ≤ log(F+|c|)−log U−log V.
Combining with (2) gives (3) in the sub-factorial-owner-height regime log p=o(log F). More generally without that regime the same bound contains +2 limsup log p/log F, so no unconditional (3) is claimed for p comparable to sqrt F; the theorem's digit-gap interpretation assumes sub-factorial p.

## Exact optional finer bank at subpower product ratios

Using the actual Bugeaud–Laurent coefficient rather than discarding all logℓ factors gives a sharper explicit local comparison. For t≤n, define W=max(1,log(C n log n/t)) with a fixed sufficiently large C. Then
    T_ℓ ≪ D/logℓ + ℓ t (1+W/logℓ)^2                   (5)
for ℓ≤n. Indeed H1H2≪t(logℓ)^2 because logℓ≥log2, while exponent parameter 2k/H2+2/H1≪nlogn/t by k≤O(nlogn/A); the max in BL is O(W+logℓ), giving the displayed ℓ/(logℓ)^4 cancellation. Dependent LTE and direct-height bounds are contained in (5): ℓ A≤ℓ t; also log n≪t W² for 1≤t≤n, e.g. monotonicity of t log²(C nlogn/t) below n shows its minimum at t=1 is ≫log²n, and for varying ℓ the LTE term log(nlogn)/logℓ is ≤ ℓ t (1+W/logℓ)^2 using t W²≫log n and ℓ/logℓ≥1.

Thus any Z→∞ with Z≤n and
    (Z² t/n) (1+W/log Z)^2 →0
gives the same pointwise valuations (1) uniformly for ℓ≤Z, and log U,log|p²V−c|≥(1−o(1)) n log Z. Indeed ℓ²(1+W/logℓ)^2 increases for ℓ≥3, and ℓ=2 is bounded by a fixed multiple of its value at any Z≥3. The displayed condition implies t Z/n=o(1), controlling D/logℓ, and also Z=o(sqrt n), so floor(n/ℓ) uniformly ∼n/ℓ. This finer bank is optional but reaches products near n/(loglog n)^2 where power-exponent statements alone lose information; it does not promise Z→∞ for every such near-critical product.

All claims concern the actual cofactor equality with the low product-height representation. No unrestricted single p²-owner exclusion.
