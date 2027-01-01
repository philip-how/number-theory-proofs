# Ordinary owner-radix near-full linear recurrence complexity of actual factorial cofactors

1 January 2027. A direct necessary complexity restriction on the genuine quotient at any actual exterior square owner, with no assumed recurrence coefficient height and with moving near-full digit blocks. This is neither an exclusion of arbitrary owners nor squarefree-infinitude. It uses the fixed-prime Bugeaud–Laurent input in the companion endpoint note, but a separate elementary conversion of arbitrary real digit recurrences to signed endpoint equations.

## Theorem

Fix a nonzero integer c. For all sufficiently large n, let F=n!, let p>n be prime with p² | F+c, and write the genuine positive cofactor Q=(F+c)/p² in its ordinary radix-p expansion

    Q = Σ_(i=0)^(D−1) a_i p^i,  0≤a_i<p, a_(D−1)>0.

Consider any block of L consecutive digits a_s,...,a_(s+L−1), where t=D−s−L is the number of omitted more significant digits. Suppose its digits obey a single solved homogeneous linear recurrence of order r≥1, with arbitrary real coefficients:

    a_(s+j+r) = Σ_(i=0)^(r−1) α_i a_(s+j+i)   (0≤j<L−r).

There is a fixed κ=κ_c>0 such that

    (r+s+t)(1+log p)^2 > κ n/(loglog n)^2.                 (1)

The inequality is understood for meaningful blocks with L>r; when L≤r it holds automatically for large n under the same proof's height comparison. In particular for a recurrence on all actual digits, its order exceeds κ n/[(1+log p)^2(loglog n)^2]. At polynomial owner heights p≤n^K this is ≫_{c,K} n/[(log n)^2(loglog n)^2]. This ordinary radix is the actual exterior owner p, not the mixed factorial radix considered in earlier local Hankel notes. Here the conclusion concerns a near-full digit block, not any short local block. At heights log p ≫ sqrt(n)/loglog n the lower bound can of course become trivial.

## 1. Arbitrary real recurrence rationalized, denominator cannot vanish at p

Suppose contrary to (1), put w=r+s+t, P=1+log p, and assume w P² ≤ κ n/(loglog n)^2. Since w≥1 and p>n, this implies P=o(n), and w log p=o(n). Also

    D log p = log Q + O(log p) = (1+o(1))n log n.

Therefore w=o(D), indeed D/w→∞ uniformly under the supposed violation; L=D−s−t≫r, so the meaningful-block condition is automatic. Let b_j=a_(s+j) for 0≤j<L, and put S(T)=Σ_j b_j T^j. We may choose the least order r0≤r for which the block satisfies a solved monic real recurrence, allowing order 0 for the identically zero block.

For r0≥1, the recurrence equations have an integer matrix and integer right-hand side with all entries in [0,p−1]. Their consistency over the reals implies consistency over Q. Select a maximal independent column subset and the same number of independent rows; solve on that subset, setting other unknowns to zero. The rank m≤r0; Cramer's rule and the Leibniz determinant estimate give a common positive denominator H and integer numerators u_i with

    1≤H≤r0! p^r0,  |u_i|≤r0! p^r0.

In the rank-zero case take H=1,u_i=0; consistency implies the corresponding right-hand sides vanish. Define C(T)=H−Σ_(i=0)^(r0−1)u_i T^(r0−i). Coefficient cancellation at every index r0,...,L−1 gives an exact identity

    C(T)S(T)=J(T)+T^L K(T),

where J,K∈Z[T], each of degree ≤r0−1. All their coefficients have absolute value ≤(r0+1)r0! p^(r0+1). Since r0≤w<p for large n, evaluation at p has bounds

    |C(p)|, |J(p)|, |K(p)| ≤ p^(4r0+3).

These deliberately loose bounds follow by summing the geometric progression and r0!≤p^r0. The zero block case instead takes C=1,J=K=0 and r0=0, satisfying the same loose bounds.

We claim C(p)≠0. Otherwise J(p)+p^L K(p)=0, and since L>4r0+3 eventually, |J(p)|<p^L forces J(p)=K(p)=0. All three integer polynomials C,J,K are divisible by T−p by the factor theorem for a monic integral divisor. After cancellation, C*(T)S(T)=J*(T)+T^L K*(T), with C*(0)=−H/p≠0, deg C*≤r0−1, and deg J*,deg K*≤r0−2. If r0≥2, coefficient cancellation now proves a solved real recurrence of order r0−1 on the full block (allow zero coefficients if deg C*<r0−1), contradicting minimality. If r0=1, J,K are constants that both vanish, implying S=0, contrary to minimality relative to order 0. The zero block already has C(p)=1. This proves the claim without restricting how the original real coefficients depend on n,p or the digit block.

## 2. Exact two-endpoint identity for the actual factorial

Write Q=V+p^s S(p)+p^(s+L)W, where V,W are the omitted low/high digit integers; 0≤V<p^s, 0≤W<p^t (including zero when the corresponding omitted count is zero). Abbreviate C=C(p), J=J(p), K=K(p). Multiply the exact identity F+c=p²Q by C and use the generating polynomial identity:

    C F = p^m A + B,
    m=s+L+2=D−t+2,
    A=K+C W,
    B=p²(C V+p^s J)−c C.                                (2)

These are exact signed integers. Their heights satisfy, with a fixed constant depending only on c,

    log max(2,|C|,|A|,|B|) ≤ C_c (w+1) log p ≤ 2C_c w P.

Since w=o(D), B=0 would imply p^m | C F, and p∤F then gives p^m|C, contradicting 0<|C|<p^m. A=0 would give |C F|=|B|, contradicting log F~n log n and log|B|=O(w P)=o(n). Thus A,B are nonzero.

At the fixed local prime 2 (p odd), v₂(C F)≥v₂(F)=n−s₂(n)≥n−O(log n). On the other hand v₂(A),v₂(B)≤O(w P)=o(n). The two summands in (2) must have equal 2-adic valuation, g=v₂(A)=v₂(B), since unequal valuations would force their sum to have the lesser valuation. Let R=−B/A, a nonzero rational 2-adic unit. Then

    v₂(p^m−R)=v₂(C F)−g≥(1−o(1))n.                    (3)

In particular this difference is nonzero, and R=−p^m is impossible for large n (would give depth 1). Let β=|R|; p^(2m)−β² is nonzero and has valuation at least (3). Define E=1+h(R), where h is the usual rational logarithmic height. Then E≤O_c(w P), and m P≤O_c(n log n). These follow respectively from (2) and D log p=log Q+O(log p).

## 3. Fixed-prime logarithmic contradiction

Use Bugeaud–Laurent, JNT 61 (1996), 311–342, Corollary 1, primary PDF https://irma.math.unistra.fr/~bugeaud/travaux/logpadicdef.pdf, rational degree and residue degree one with local prime 2. Its exact displayed formula and exponent denominator were independently checked in proofs/factorial-stretched-exponential-endpoint-log-product.md §1. For positive multiplicatively independent rational 2-units p,β we may set assigned log heights proportional to P and E, and exponents 2m,2. Writing z=P E, the resulting upper bound is

    v₂(p^(2m)−β²) ≤ C z log²(C' n log n/z),

with absolute constants C,C'>0, enlarging C' to cover the fixed lower cutoff in Corollary 1. Indeed its parameter 2m/H₂+2/H₁ is ≪ n log n/z because mP≪ n log n and E=o(n). Under the supposed violation, z≤C''_c w P²≤C''_c κ n/(loglog n)^2. On this range the function z log²(C' n log n/z) increases (derivative has the sign of log(C' n log n/z)−2), so the upper bound is O_c(κ n), with the leading logarithmic factor at the endpoint (1+o(1))loglog n. Choose κ sufficiently small depending on c and the absolute BL constants. This contradicts (3).

If p and β are multiplicatively dependent, the fact that p is prime and β is positive rational gives β=p^j for j∈Z (including 0); |j|log p=h(β), so |j|≪w. The nonzero difference p^(2m)−β² has the same 2-adic valuation as p^(2|m−j|)−1, using odd p also for negative exponent. LTE bounds this valuation by O(log p+log(2+m+|j|))=o(n), again contradicting (3). The case β=1 is included. This finishes the proof of (1).

## Scope and overlap

This result differs from the previously published mixed-radix local complexity/Hankel theorem: ordinary radix equals the actual owner p, full or near-full digits are used, and the bound is almost linear in n for polynomial owner heights rather than a prescribed polylogarithmic local order. It is not the separate near-full recurrence stability result about an artificial sequence satisfying B_(n+1)=(n+1)B_n. The proof uses exact conversion to a short signed two-term endpoint, not an assumption on rational recurrence coefficients. A generic integer's base-p digits can have high recurrence order; no reason is known why the actual cofactor must violate (1). In particular the theorem cannot exclude arbitrary unpaired exterior p² owners. No fixed-shift closure claimed.
