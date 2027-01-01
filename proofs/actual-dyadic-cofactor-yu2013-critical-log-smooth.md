# Critical logarithmic smooth-neighbor cutoff from actual dyadic cofactor norm equations

1 January 2027,  Transfers the strong primary Yu 2013 logarithmic-form input used in the independently audited factorial critical-one theorem, but **without factorial support-by-marker**. Here the bound is on ALL odd primes of actual nearby cofactors. A key sharper feature: distinct prime bases are multiplicatively independent, so in Yu's minimum Ω only the single rational scaling base can require the number-of-logs height correction. This gives a critical smooth cutoff of order log n loglog n/logloglog n, not just log n. It is a pointwise restriction on an actual owner's nearby cofactors, not a native square-owner exclusion.

## Statement

Let n→∞, let a be any positive actual divisor of 2^n+1 (in particular an actual square owner a=p²), Q=(2^n+1)/a, and choose V∈Z. Put

    N=Q−V>0,     M=1−aV≠0,
    H=log a+log(2+|V|).

The excluded M=0 case is exactly a=1,V=1, N=2^n. Suppose H≤n^{δ+o(1)} for a fixed 0≤δ<1; thus H=o(n). Let R be the set of distinct odd primes dividing N, r=|R|. Set L=log n, l=loglog n, l₂=logloglog n. The exact necessary inequality is

    Σ_{q∈R} log log q + log(H+r+1) + O(r+l+1) ≥ L.        (1)

The O-term means a single constant uniform in a,V,n within these hypotheses. Consequences:

1. For any fixed ε>0 with δ+ε<1, every such N is NOT y-smooth for

       y=(1−δ−ε) L l/l₂.

   This holds for all sufficiently large n, without native assumptions or any assumption on parity or multiplicity of N's factors. In particular for polynomial-size owners and offsets (H=O(log n)), the critical lower smooth cutoff is (1−o(1)) log n loglog n/logloglog n. It is nontrivial for actual neighbors V≠0 (the original cofactor itself may have much larger rank-dependent prime cutoffs).

2. If every odd q|N is ≤exp(L^T) for fixed T≥1, then

       r ≥ ((1−δ)/T−o(1)) L/l.

   For polynomial prime height q≤n^C use T=1. This counts distinct odd factors, including repeated factors once each.

3. If r stays bounded by a fixed R₀, then

       ∏_{q∈R} log q ≥ n^{1−δ−o(1)}.

   In particular r cannot be zero, and the largest prime factor is at least exp(n^{(1−δ)/R₀−o(1)}). More quantitative versions follow directly from (1) when H is specified exactly.

This is a dyadic actual-owner analogue of the strong factorial result, with a different smooth threshold because there is no all-small-prime factorial divisibility to extract a separate exterior bank.

## 1. Exact dyadic norm form and removal of the 2-valuation

Since a divides odd 2^n+1, it is odd. We have the exact identity

    aN−M=2^n.

Let v=v₂(M). Because M≠0 and log|M|≤H+O(1)=o(n), we have v=o(n), in particular v<n for large n. Hence v₂(aN)=v, so N=2^v N₀ and M=2^v M₀ with N₀ positive odd, M₀ odd possibly negative. Dividing gives

    aN₀−M₀=2^{n−v}.

Write N₀=∏_{q∈R}q^{b_q}, b_q≥1, and α=a/M₀ a rational 2-adic unit. Thus the exact logarithmic form is

    Xi−1 = α∏_{q∈R}q^{b_q}−1 = 2^{n−v}/M₀,

with v₂(Xi−1)=n−v=(1−o(1))n. It is nonzero. Moreover |Xi|=|aN₀/M₀|=|aN/M|→∞ from aN=M+2^n and |M|=exp(o(n)), so the multiplicative rank of the bases is positive. The rational height h(α)=O(H+1), and max b_q=O(n) because N=Q−V≤2^n+1+|V|≤2^{n+1} for large n.

## 2. Primary p-adic logarithmic form and sharper independent basis

Use K. Yu, *p-adic logarithmic forms and a problem of Erdős*, Acta Mathematica 211 (2013), 315–382, Theorem 2, equation (1.27), with constants (1.10),(1.25),(1.26), and hypotheses (1.5),(1.16). Primary PDF:

https://projecteuclid.org/journals/acta-mathematica/volume-211/issue-2/p-adic-logarithmic-forms-and-a-problem-of-Erd%C5%91s/10.1007/s11511-013-0106-x.pdf

Use auxiliary p=2, fixed field K=Q(ζ3), degree d=2, local ramification index1 and residue degree2. It satisfies (1.5), requiring ζ3 in the field for p=2. Condition (1.16) is the local unit condition verified above for α and all odd primes. The exact theorem explicitly allows dependent bases via multiplicative rank and the Ω minimum over independent subsets. Its fixed-field, fixed-auxiliary-prime constants have the estimate C₂*≤exp(O(t)) for t bases: by (1.10) the factorial-dependent expression is (t+1)^(t+1)/(t−1)! (thus exp(O(t)) by Stirling); all other t-dependence in (1.10),(1.26) is controlled by fixed exponentials and polynomial factors, and δ(b) is an index ≥1. The adjusted dependent height in (1.25) is max(h₀(γ),O(t+1)) for this fixed field and auxiliary prime. These formula details were independently checked against the primary Acta PDF by the prior factorial theorem author; this is a named external logarithmic-form input, not an assertion of a new Yu estimate.

The important sharper point here is that the distinct rational prime bases q∈R are multiplicatively independent. If α adds an independent base, choose ALL bases in the independent subset of Ω, so there is no adjusted-height correction. If α is dependent, choose precisely the r prime bases as the independent subset, with only α in the dependent complement (even if α is a root of unity). Thus in either case with t=r+1,

    Ω ≤ O(H+t+1) ∏_{q∈R} (C log q)

with C fixed, and the factor C^r absorbed into exp(O(t)). If r=0, α is a single independent base because Xi has magnitude→∞, so the same bound with empty product holds. This sharper estimate is valid even when some q are very small; do NOT inflate every prime height to O(t).

Taking B≥max(3,b_q) of order n gives log B=O(L); Yu's theorem now yields for large n

    n/2 ≤ exp(O(r+1)) (H+r+1) L ∏_{q∈R} log q.

Taking ordinary logs proves (1) (log L=l). All signs of α are harmless under the theorem's unit hypotheses; no independence of α from the primes is assumed.

## 3. Asymptotic cutoffs

For y-smooth N with y=O(L l/l₂), r≤π(y)=O(L/l₂)=o(L), so O(r+l)=o(L) and log(H+r+1)≤δL+o(L). The prime number theorem gives

    Σ_{3≤q≤y, q prime} log log q
       = (1+o(1)) y loglog y / log y.

For y=c L l/l₂ with c fixed positive, log y=(1+o(1))l and loglog y=(1+o(1))l₂, so this upper bound is (c+o(1)) L. Taking c=1−δ−ε contradicts (1). Thus the stated critical y cutoff follows. The discarded prime2 is irrelevant for (1) because its valuation was removed exactly, not estimated as an independent base.

For the cap q≤exp(L^T), if r≥2L/l the claimed lower bound is already true. Otherwise r=O(L/l), so log(H+r+1)≤δL+o(L), O(r+l)=o(L), and Σ loglog q≤T r l. Substitute into (1) to obtain the stated (1−δ)/T coefficient. If q≤n^C, loglog q≤l+O(1), giving T=1. For bounded r the identical estimate without any prime cap gives Σ loglogq≥(1−δ−o(1))L, proving the product and largest-factor bounds.

**Scope.** This forces genuinely many odd prime factors or a large factor in all sufficiently close smooth profiles of actual dyadic cofactors, for example a polynomial-sized actual square owner and a polynomial offset. It is NOT the factorial theorem's stronger exterior-vs-marker support statement: 2^n is divisible by no other prime, so no such all-small-prime marker control was assumed. In the original native singleton square profile with V=0, the remaining cofactor already has structural roughness and the number-of-factors lower bound can be weaker than its size condition. No nearby smoothness is guaranteed by the existence of the owner; hence no fixed-shift or arbitrary owner exclusion is claimed.
