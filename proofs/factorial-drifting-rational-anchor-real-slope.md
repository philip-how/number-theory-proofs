# Drift-aware rational anchors: uniform arbitrary real slope width p^(1/5)

Supersedes the weaker uniform arbitrary-slope estimate in [arbitrary-real-slope corridors](factorial-arbitrary-real-slope-owner-corridors.md); no changes to its exact rational-denominator and finite-bank results. The improvement comes from keeping the hit span within a fixed prime's neighborhood separate from the full range of anchor offsets across different primes. This yields a genuine uniform near-linear corridor exclusion for original unpaired owners, without assuming a rational or badly approximable angle.

Fix finite menu C of nonzero signed integer shifts. For any real theta in [0,1], any large P and 1<=H<=P, the number of actual contacts
    P<p<=2P, 1<=n<p, c in C, p|n!+c, |n-theta p|<=H
is
    <<_C P/log P + P^(5/6) H^(5/6)/(log P)^(2/3).                  (A)
In particular H=o(P^(1/5)(log P)^(4/5)) yields o(P) contacts. This applies to every prime residue class and to arbitrary theta varying or chosen adaptively with each dyadic prime band; p^2 owners are a subset of the counted genuine ordinary contacts. With a fixed finite C_0>1, the corresponding actual row-count statement on X<=n<=2X and n<p<=C_0 n follows by the bounded number of dyadic prime bands P comparable X. It remains a corridor estimate, not exclusion throughout the full continuum of possible slopes.

## 1. Rational anchor with drifting offset center

Fix reduced a/b in [0,1], 1<=b<P, independently of p within the dyad, and set r_p=floor(ap/b), v_p=b r_p-ap (in [-b+1,0]), Delta=theta-a/b. Each actual hit has offset t=n-r_p satisfying
    |t-Delta p|<=H+1,
and more exactly the offsets for a single prime lie in an interval of length <=2H (subtracting its fixed r_p). Across all p in the dyad, the union of possible integer offsets lies in an interval of length O(H+|Delta|P), because the centers Delta p vary by at most |Delta|P+1. Their absolute values are O(P). Write W=H+|Delta|P>=1.

As in the previous rational-anchor note, two genuine contact offsets t,t+h at one prime, with c,d shifts, imply that p divides
    M(v,t,h;c,d)=c product_(j=1)^h(v+b(t+j))-d b^h,
where v=v_p. When b>=2, v is nonzero and coprime to b since a,b reduced and b<P<p. Thus the exact product at t+v/b has reduced denominator b^h; if b exceeds the largest denominator of a ratio d/c, no marker is zero. For the finitely many smaller b (including b=1,v=0 at endpoint slopes), possible zero marker offset/gap pairs form a fixed finite set: factors outside a fixed core around 0 have magnitude >=2, the nonzero bounded core contributes a fixed positive lower bound, so the product cannot be any of the fixed nonzero ratios for unbounded lengths/offsets. Let R_C be a uniform bound for these exact resonances. All duplicate shift labels at a physical row are impossible once p exceeds their fixed differences. Physical positions n are always restricted to 1<=n<p, regardless of whether the slope window crosses an endpoint.

For fixed residual v, first offset t (in the global drift range of O(W) integers), gap 1<=h<=L, and target pair, a nonzero marker has log(2+|M|)<<_C h log P, since b<P and |t|,h=O(P). Thus it admits O_C(h) prime divisors in the dyad. Given a prime, its anchor r_p is fixed and the offsets determine its two actual rows. Summing over at most b residuals and all possibilities bounds the global nonresonant short-pair count by
    <<_C b W L^2.                                                  (B)
This is the sole use of the full global drift range. No per-prime gap bound depends on W.

Let m_p be number of contacts in its physical slope window. For M_0>=max(4,4R_C+4) and M_0<=2H+1, a prime with m_p>=M_0 has at most 2H/L long successive gaps exceeding L=ceil(8H/M_0). Remove also at most R_C resonant pairs; a constant fraction of its m_p successive gaps remain nonresonant and of length <=L. As L<<H/M_0, (B) gives total high-multiplicity contribution O_C(b W H^2/M_0^2). The low-multiplicity term is O(M_0 P/log P), since each prime has only one slope window. Optimize with
    M_0=max(4R_C+4,4,ceil((b W H^2 log P/P)^(1/3))).
If M_0>2H+1 all primes are low and the same bound follows. Thus the actual corridor count is
    <<_C P/logP + (b W H^2)^(1/3) P^(2/3)/(log P)^(2/3)
      = O_C(P/logP + (b+b|Delta|P/H)^(1/3) H P^(2/3)/(log P)^(2/3)).  (C)
All constants uniform in theta,a,b. The marker/resonance argument was only at ordinary depth, but the estimate applies directly to all genuine unpaired higher-depth owners.

## 2. Dirichlet optimization independent of irrationality

Take B=max(1,floor(sqrt(P/H))). Dirichlet approximation gives reduced a/b in [0,1], 1<=b<=B, with |Delta|<=1/(b B) (B=1 can use nearest endpoint). As H>=1, B<=sqrt P<P, so no primes of the relevant band divide b. Then
    b+b|Delta|P/H <= B+P/(BH) << sqrt(P/H).
Substitute into (C), yielding
    P/logP + H*(P/H)^(1/6)*P^(2/3)/(logP)^(2/3)
       = P/logP + P^(5/6)H^(5/6)/(logP)^(2/3),
proving (A). There is no distinction between badly approximable, transcendental, rational, or dyad-dependent real slopes in this uniform result. For rational theta=a/b with fixed b one can instead use Delta=0 in (C), retaining the stronger H=o(P^(1/3)(logP)^(2/3)) width. For extremely well approximable slopes on a particular dyad, (C) can also be stronger than (A).

A collection of K arbitrary real center slopes, even chosen separately in each dyad, gives by union bound
    O_C(K P/logP + K P^(5/6) H^(5/6)/(logP)^(2/3)).
Thus K=o(logP) and H=o(P^(1/5)(logP)^(4/5)/K^(6/5)) suffice for o(P) contacts across all their corridors. This does not cover a full linear prime band, which would require on the order of P/H distinct slopes.

## 3. Optional affine and controlled-drift variant

The exact counting argument in §1 also works with hit windows |n-f(p)|<=H around any real function f on the dyadic prime band, provided |f(p)|<=O(P) (values outside the physical row interval may be discarded). Replace |Delta|P in W by the total range of f(p)-ap/b (oscillation max-min); the harmless floor error is O(1). In particular suppose f(p)=theta p+beta+e(p), 0<=theta<=1, with oscillation of e at most V>=0 and f(p)=O(P). Intercept beta, even dyad-dependent, has no effect on any span. With rational approximation as above,
    W<<H+V+|Delta|P.
Assuming V+H<=O(P), choose B=max(1,floor(sqrt(P/(H+V)))). Then
    b W <= O(B(H+V)+P/B) << sqrt(P(H+V))
(with constants also covering B=1 and H+V comparable P). Formula (C) in its first form yields
    O_C(P/logP + P^(5/6) H^(2/3)(H+V)^(1/6)/(logP)^(2/3)).
For exact affine centers (V=0), even arbitrary real intercept of size O(P), this reproduces (A). No assumption on irrationality or target shift distribution. General owner curves may oscillate on an unrestricted scale and are not all covered by this bound.

The new counting feature is to pay the rational approximation discrepancy only in the number of globally possible initial offsets, never in the short-gap length bound for successive hits within each prime window. This strengthens original actual-row corridor exclusions; no fixed-shift squarefree-infinitude result follows.
