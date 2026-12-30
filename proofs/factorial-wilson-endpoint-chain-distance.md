# A weighted distance obstruction for Wilson endpoint square-owner chains

2026-12-30 13:12 UTC. Unconditional low-offset ordinary fibre estimate; actual close endpoint-owner exclusion conditional on finite weighted square bank. Combines elementary common-factorial comparisons with endpoint Wilson reflection. No generic isolated owner exclusion.

Write u=log p,t=log u,w_p=t²/u, and fix arbitrary δ>0. Define
  H(p)=u t/(log t)^(1+δ)
for p sufficiently large. All rows physical n<p. We first show
  # {1≤n≤H(p)+1 : n!≡1 mod p} = o(t),                           (1)
uniformly as p→infinity. This is a specific early-offset estimate at scale beyond the arbitrary-modulus Sidon prefix; the proof uses the sorted-gap comparison already developed for the low strip in factorial-prime-support-common-factorial.md.

## 1. Ordinary fibre count

Set X=floor H(p)+2, x=log X=t+log t−(1+δ)loglog t+O(1). Sort contacts within [1,X]. Each consecutive gap h has product P_h(n)=∏_{n<j≤n+h}j≡1 modp, product>1, so h≥u/x. Any two distinct disjoint gap products P,P' cannot be equal. Indeed v_2(P)=h+O(log X), so equality forces their lengths to differ by O(x). For two ordered disjoint starts a<b and smaller length m≥u/x, logarithmic ratio of their first m factors is ≥m(b−a)/X≥m²/X≫u(log t)^(1+δ)/t³≫x². Extra factors from the O(x) length difference contribute only O(x²) logarithm, contradiction.

Retain gaps of length at most L0=ceil(sqrt(Xu/x)) (discard at most X/L0), sort retained lengths h_1≤…≤h_m. For successive sorted lengths their products are distinct and both congruent1 modp; difference divisible p h_{i−1}!, since common factorial divisor coprime p>X. Thus
  u ≤ x h_i − log(h_{i−1}!)+O(1)
    ≤ x h_i − ell h_{i−1}+O(1),
where ell=log(u/x)−2 and factorial lower inequality follows uniformly from h_{i−1}≥u/x and integral Stirling. Summing i=2,…,m, total retained length≤X, boundary ≤x L0, gives retained count
  m≤O(1)+O((X(x−ell)_++x L0)/u).
Adding discarded gaps and one endpoint yields
  O(1+ X(x−ell)_+/u + sqrt(X x/u)).
Since x−ell=O(log t), this equals
  O(1+t/(log t)^δ + t/(log t)^((1+δ)/2))=o(t).
This proves (1). Fixed signs menu ordinary ±1 would give same bound by splitting into ordered label groups, but we need only target1.

## 2. Weighted close-source exclusion

Let W_2 be union of all actual physical square-owner primes of the two signed shifts ±1 (from sufficiently large fixed n0). Assume
  B_2(T)=Σ_{p∈W_2, t≤T} w_p = O(T).
No eventual nonsquarefreeness assumption for now.

Call a prime q large a close source if there exists p>q in W_2 with p−q≤H(p) and either
  p² | (q−1)!+1,  or  p² | (q−2)!−1.
Then
  Σ_{close source q, loglog q≤T} (loglog q)/log q = o(T).         (2)

Indeed write s=q−1 or q−2, and n=p−1−s=p−q or p−q+1 respectively. These are positive and ≤H(p)+1; since p,q odd, n≥2. Tame Wilson reflection s! n!≡(−1)^{s+1} modp gives in BOTH cases n!≡1 modp: for s=q−1 even, s!≡−1 and right sign −1; for s=q−2 odd, s!≡1 and right sign +1. Thus each (p,q) close source relation yields an ordinary hit in (1). For fixed p,n there are at most two possible q (indeed parity makes at most one large odd prime); number of close sources for p is o(t) uniformly. For each such q, because p−q≤poly(log p), log q=(1+o)u and loglogq=(1+o)t uniformly, so source weight (loglogq)/logq≤(1+o)t/u. If loglogq≤T then t≤T+1 eventually, ignoring fixed bounded primes. Summing over p in W_2, even if source counted repeatedly, proves (2): each p contributes o(t)·t/u=o(w_p), and sum of w_p up to T+1 is O(T). All little-oh uniform and initial bounded primes contribute a fixed finite amount.

This is a conditional exclusion of close *larger* endpoint square owners in weighted prime-source measure, not a density statement on all factorial rows.

## 3. Consequence for directed chain under eventual failure of both signs

Assume in addition that both fixed shifts ±1 eventually have no squarefree factorial values. Let W_safe be ordinary physical prime support of the ±1 menu minus W_2, i.e. primes that occur ordinarily in at least one row but never as a physical square owner from n0 onward. Earlier global log-factor mass theorem §4 gives
  liminf_{T→infinity} T^(−1) Σ_{q∈W_safe, loglogq≤T}(loglogq)/logq >0
under B_2(T)=O(T). For each sufficiently large such q, Wilson shows q divides both (q−1)!+1 and (q−2)!−1 exactly once (they are physical rows and q globally square-avoiding). Eventual failure implies each has some actual square owner p>row; it must be p>q, since p=q excluded and q−1 even. The two chosen p must be distinct: if p² divides both, reduce (q−2)!≡1 modp² into (q−1)!+1 to get p²|q, impossible p>q.

By (2), for all but o(T) source weight among q∈W_safe through loglogq≤T, BOTH endpoints have NO close larger square owner at all. Thus every selected owner p for each endpoint satisfies
  p−q > H(p) ≥ (log q)(loglog q)/(logloglog q)^(1+δ)
for large q, since H eventually increasing. Therefore weighted typical globally ordinary-only source primes force two distinct larger square owners, separated at least by this explicit distance. This strengthens the earlier directed Wilson endpoint chain by ruling out a close-additive transition scenario under finite square bank. It still permits much larger height jumps, and indegrees at distant targets are not bounded here. Consequently no contradiction to eventual failure or fixed-shift squarefree-infinitude proof follows.


## 4. Constant-scale endpoint-edge bound at critical bank

For fixed λ>0 instead choose H_λ(p)=λ u t/log t. In §1's same calculation the leading coefficient is explicit: middle term X(x−ell)/u=(2λ+o(1))t, since x=t+log t−loglog t+log λ+o(1), ell=t−log t−2+o(1). Boundary error O(sqrt(X x/u)+1)=O(t/sqrt(log t))=o(t), and the summation denominator u−O(1) changes relative error o(1). Thus ordinary prefix contact count ≤(2λ+o(1))t uniformly. For a fixed p and offset n, at most one large odd source prime and endpoint type corresponds: if n even then q=p−n is odd and endpoint q−1; if n odd then q=p−n+1 is odd and endpoint q−2. Count edges (q,endpoint type,p), not just distinct sources, with p>q, p−q≤H_λ(p), and endpoint divisible by p². Their total weighted source mass through loglogq≤T is at most
  (2λ+o(1)) B_2(T+1)+O(1).
Here each edge counted once; source weight t_q/u_q=(1+o)t/u for such close p, and fixed bounded primes cost O(1).

In the critical case B_2(T)/T→C=4/(2−log3) for the two signs, and under eventual failure of both, every sufficiently large q∈W_safe must have two distinct larger endpoint owners as in §3. Define κ=2/(C_*ζ(2))>0 using the prior audited global log-factor mass constant, so liminf D_safe(T)/T≥κ. Select one actual larger owner per endpoint (any choices). Their total required edge source weight through T is 2D_safe(T)+O(1)≥(2κ−o)T, while close selected edge weight ≤(2λ C+o)T. Hence if λ<κ/C, the far selected edge mass is at least (2κ−2λ C−o)T. Also the source weight of q∈W_safe for which at least one endpoint has ANY close larger square owner is ≤(2λ C+o)T by the all-edge bound. If λ<κ/(2C), sources for which BOTH endpoints have no close larger square owner have weight ≥(κ−2λ C−o)T. This gives a constant-scale threshold (positive weighted mass, not necessarily almost all) for required large additive jumps at critical bank. The imported Convariance count can replace κ by 1 if desired, by the earlier ordinary-only bank exclusion; we use the direct log-factor mass lower bound here. No bound on the much farther directed targets.

Research note prepared with AI assistance and independently checked. This conditional endpoint-chain distance obstruction is a partial result, not a resolution of Erdős #1102.
