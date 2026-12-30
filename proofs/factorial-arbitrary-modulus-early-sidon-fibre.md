# Early Sidon fibre bound for factorial residues modulo an arbitrary rough modulus

2026-12-30 12:50 UTC. Unconditional maximum-fibre bound complementing earlier [factorial prime-power high girth] graph lower bounds on value-set size. Uses actual factorial transfer products and common factorial divisor, together with the elementary binary-valuation equal-product test from earlier prime-support estimates. No fixed-shift squarefree-infinitude conclusion.

Let M>1 be any integer, v=log M→∞, ell=log v, G=v/ell, and fix ε>0. Let N be a positive integer with gcd(M,N!)=1 and
  N ≤ v/ell^ε .
For an arbitrary unit target A mod M, list all hits
  1≤n_1<…<n_B≤N,  n_i!≡A mod M.
(Index 0 omitted to avoid 0!=1! without growth.) Then uniformly, if L=N/G→∞,
  B≤(1+o(1))√L .                                               (1)
For bounded L one has B=O(1). More precisely there exists δ(v)→0 depending only on ε such that all distinct positive pairwise differences of the n_i are at least (1−δ(v))G apart from one another and from zero. This is an approximate real Sidon condition after scaling by G. Consequently the prefix occupies at least (1−o(1))√(NG) distinct factorial residues when L→∞, by dividing N by the maximum fibre bound. This early-prefix estimate need not improve other bounds outside the stated range.

## Proof

Every interval (n_i,n_j] between two hits has P_h(n_i)=∏_{k=1}^h(n_i+k)≡1 mod M, h=n_j−n_i. This is a positive integer >1, hence ≥M+1. Therefore h≥v/log N. If B≥2 then N≥(1−o(1))G and log N=ell+O(log ell); all such lengths ≥(1−o(1))G. If B≤1 the desired result trivial.

First consider any two disjoint transfer intervals with h,k lengths, write m=min(h,k), l=max(h,k). Their actual products P,P' are each ≡1 mod M, both divisible m!, coprime to M. Thus M m! divides P−P'. If |h−k|≤(1−δ)G for a fixed δ>0, log absolute magnitude of a nonzero difference is at most l log N+O(1). Subtract log(M m!) and use Stirling:
  l log N−v−log(m!)+O(1)
   ≤ (l−m)log N−v + m log(N/m)+O(m+1)
   ≤ −δ v+O(v log ell/ell)+O(N log ell)
   = −δ v+o(v).
Here m≥(1−o)G, N≤v/ell^ε, so log(N/m)=O(log ell) and N log ell=o(v). For sufficiently large v, divisibility forces P=P'.

We show such equality impossible in this whole range, purely arithmetically. Binary digit-sum valuation gives for each consecutive block [a+1,a+h] in [1,N],
  v_2(P_h(a))=h+s_2(a)−s_2(a+h)=h+O(log N).
Thus P=P' would force |h−k|=O(log N). Let a<b be ordered starts, m the lesser length; disjointness gives b−a≥m. Compare products of first m factors at a and b. Log ratio ≥m(b−a)/N≥m²/N by derivative of log on [1,N]. This is ≫G²/N≥v ell^{ε−2} and hence exceeds every fixed multiple of (log N)². Extra |h−k| factors in either block contribute only O((log N)²) logarithm. Thus full products cannot be equal. Together with previous paragraph disjoint transfer lengths must differ by >(1−δ)G for every fixed δ>0, uniformly as v→∞. Equivalently choose δ(v)→0 (e.g. a sufficiently large constant times (ell^{-ε} log ell + log ell/ell), with harmless enlargement for small v).

For two distinct intervals between hits that overlap with crossing endpoints, subtract their common overlap. Difference of their lengths is the difference of lengths of the two remaining disjoint intervals (between original hit indices), so the preceding separation applies. If one contains the other, length difference is sum of one or two nonempty hit-gap lengths ≥(1−o)G; shared endpoints included. Thus all distinct pairwise differences satisfy the promised spacing d_0=(1−δ')G with δ'→0 enlarged to include the lower bound from zero.

Finally use the classical short-difference Sidon packing argument directly for these real-spaced integer differences. For any 1≤R<B, the list n_{i+r}−n_i (1≤r≤R,1≤i≤B−r) contains T_R=RB−R(R+1)/2 distinct positive distances, each separated by d_0. Their sum ≥d_0 T_R(T_R+1)/2. But for each r the sum over i telescopes to the sum of final r indices minus the initial r, ≤rN. Therefore T_R²≤(N/d_0)R(R+1), and
  B≤(R+1)/2+√[(N/d_0)(1+1/R)] .
For L=N/G→∞ choose R=floor(L^(1/4)); if B≤R trivial. This gives (1), indeed B≤(1+O(δ'))√L+O(L^(1/4)). For bounded L use elementary gap ≥d_0 to get O(1). All constants uniform over unit target and modulus satisfying assumptions.

This proves near-minimal-prefix fibre rigidity for arbitrary modulus (including rough composite CRT modulus). At intermediate owner regime N much larger than v, the term m log(N/m) is no longer o(v), so this Sidon separation proof need not apply. In particular it gives no new generic singleton square exclusion.

Research note prepared with AI assistance and independently checked. Partial maximum-fibre bound, not a resolution of Erdős #1102.
