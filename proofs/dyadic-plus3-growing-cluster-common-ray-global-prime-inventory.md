# Simultaneous common-ray fresh prime banks for growing genuine +3 owner clusters

31 December 2026. Uses the elementary AP valuation averaging from the 10:40 projection inventory and a shared unimodular ray choice. It is a growing-cluster restriction on actual cofactors, not generic original-row singleton exclusion. Fresh projected primes below need not have valuation one.

Let n→∞, and take M=M(n)=o(log n) distinct pairs of actual owner data (n_i,p_i), with all n_i∼n of one fixed parity, p_i²|N_i=2^(n_i)+3, and max_i log p_i=o(n). For each choose the actual integral imaginary cofactor Gamma_i=u_i+v_i sqrt(−d), d fixed 3 or6 according to parity, gcd(u_i,v_i)=1, H_i=max(|u_i|,|v_i|). Thus log H_i=(log2/2+o(1))n uniformly, by exact norm H_i² comparable to 2^(n_i)/p_i². Let K=floor(n³). There exist shared ray coordinates w0=(0,1), w=(1,t0), with integer 1≤t0≤M+1, so the same ray w0+t w=(t,1+t t0), t=1,...,K, has the following property for (1−o(1))K values of t simultaneously:

For EVERY i, its actual projection U_{i,t}=t u_i+(1+t t0)v_i has some prime l_{i,t}>K dividing it and not dividing ANY original N_j; at a fixed t the primes l_{i,t} can be chosen pairwise distinct (in fact large fresh prime supports of the different projections at this same t are disjoint after a specified determinant-prime deletion). For a fixed i a prime l>K can occur in at most one t in the entire menu. Thus arbitrarily growing close clusters of moderate actual square owners have common synchronized rays with many simultaneous fresh factors outside their entire original support. The ray radius is ≤(M+2)K polynomial in n; the statement is unconditional under the explicit owner-height assumption. It does not assert global disjointness between different i at different t or exact depth one.

## 1. Distinct cofactor directions and common ray

The primitive vectors (u_i,v_i) are pairwise nonparallel for sufficiently large n. Indeed parallel primitive integer vectors are equal up to sign, hence have equal norm in the common d. This means N_i/p_i²=N_j/p_j². For identical n_i=n_j distinct p imply unequal norms. Otherwise with h=|n_i−n_j|=o(n), equality would imply the huge common cofactor divides gcd(N_i,N_j), which divides 3(2^h−1), of logarithm o(n); but log(N_i/p_i²)=(log2+o(1))n. Contradiction. In particular every cross determinant
    Delta_ij=u_i v_j−u_j v_i
is nonzero, with log |Delta_ij|=O(n).

For each i, among t0 in [1,M+1] forbid those with |u_i+t0 v_i|<H_i/[8(M+1)]. There is at most one forbidden integer per i: if |v_i|<H_i/[4(M+1)], then |u_i|=H_i and |u_i+t0v_i|≥3H_i/4, so none; otherwise the interval of t0 satisfying the bound has length at most 1 (strict inequality), hence at most one integer. Choose a common un-forbidden t0. Put a_i=v_i, b_i=u_i+t0v_i. Then gcd(a_i,b_i)=1 from the unimodular change, |b_i|≥H_i/[8(M+1)] and ≤(M+2)H_i, |a_i|≤H_i. In particular b_i nonzero and |a_i/b_i|≤8(M+1). For t≥16(M+1)+1 we have |a_i+t b_i|≥|b_i|t/2 and ≤O(M H_i K). O(M) small t may be omitted; at most one zero for each i regardless. Uniform log size bound of every nonzero projection is
    log |U_{i,t}| ≤ log H_i+O(log K+log(2M)).
The total log mass over t≥16(M+1)+1 is at least
    K(log H_i+log K) − O(K log(2M)+M log(2KH_i))
using factorial estimate and log|b_i|≥logH_i−O(log M).

## 2. Remove small factors and common forbidden bank

As in the AP inventory, for every prime l≤K not dividing b_i, the layer l^j divides at most K/l^j+1 values of t. Thus sum of low-prime log masses ≤
    K log K + O(K + pi(K) log(2M K H_i))
    = K log K + O(K + K n/log K).
If l|b_i it divides no projection. For l>K, each prime divides at most one t in the i-th progression.

Define the fixed-on-row forbidden prime bank B by all primes dividing any N_j or any Delta_ij. Its total distinct log weight is O(M² n), by their sizes above. Therefore B contains O(M² n/log K) primes>K. Since each such prime occurs at most once across a single i's t menu and contributes at most log maximum=O(n), removing all their weighted occurrences costs O(M² n²/log K) for each i. Combining with §1 yields retained fresh large-prime mass for each i at least
    K log H_i − O(K log(2M)+M log(2K H_i)+K + K n/log K +M² n²/log K).
With K=n³ and M=o(log n), division by K log H_i gives relative error O(1/log n) uniformly (all other terms smaller). Each t contributes to this retained mass at most log H_i+O(log K+log(2M))=(1+O(log n/n))log H_i. Consequently all but O(K/log n) values t contain some retained prime for a given i. Union bound over M=o(log n) gives (1−o(1))K t working simultaneously for all i.

At a common t, if a prime l>K divided both U_{i,t},U_{j,t}, their linear system formed by the ray w0+t w=(t,1+t t0) has determinant Delta_ij. Since gcd(t,1+t t0)=1, the ray vector is nonzero modulo l, so l must divide Delta_ij. Such primes were forbidden. Hence retained fresh prime supports from different i at the same t are fully disjoint; choose any one per projection. All are outside the union of original N_j by the same deletion. Each fixed i also has mutual disjointness of these large-prime supports across t by unique divisibility residue, but not claimed across i versus j at different t.

This growing common-ray result holds for any collection of genuine distinct actual moderate-owner pairs satisfying the height and parity hypotheses, without assuming cofactor squarefreeness, prime exponent rows, or random prime distributions. It concerns projections rather than fixed original shifted-power rows and leaves the direct singleton obstruction open.


# Jointly distinct fresh primes across a growing synchronized ray window

31 December 2026. Addendum to the 10:50:26 common-ray bank: strengthen pairwise distinctness at a fixed ray to global distinctness across every pair of owners and rays in one long polynomial window. No exact-once guarantee, no original-row closure.

Keep M=o(log n), n_i∼n of common parity, distinct actual moderate-owner data, primitive nonparallel cofactor vectors (u_i,v_i), log H_i∼(log2)n/2 and K=floor(n³). Fix epsilon∈(0,1), W=floor(n^(2−epsilon)). Instead of choosing t0 from [1,M+1], choose from [1,M²+1] to avoid the following:
- for each i at most one integer giving |u_i+t0 v_i|<H_i/[8(M²+1)] by the preceding small-slope proof;
- for each i<j and each sign ±, at most one integer satisfying u_i+t0v_i=±(u_j+t0 v_j), since their vectors are not equal up to sign.
There are at most M+2*binom(M,2)=M² forbidden integers. Thus choose common t0. Put a_i=v_i, b_i=u_i+t0v_i. Their gcds are one, |b_i| pairwise unequal, step size ≥H_i/[8(M²+1)], and offset/step O(M²) as before.

For i≠j and integer h, define the exact cross marker
    C_ij(h)=a_i b_j−a_j b_i+h b_i b_j.
It is never zero: otherwise a_i/b_i−a_j/b_j=−h would imply b_i|b_j and b_j|b_i since each gcd(a_i,b_i)=1, contradicting |b_i|≠|b_j|. For |h|≤W its log absolute size O(n) uniformly. If a prime l divides U_{i,t}=a_i+t b_i and U_{j,s}=a_j+s b_j, then it divides C_ij(t−s) by subtraction after multiplying by b_j,b_i, without any local inversion assumption.

In the AP mass argument add all prime divisors of all C_ij(h), |h|≤W, to the forbidden bank (along with every original N_j and prior Delta if desired). Total distinct log weight O(M² W n). Number of its primes l>K is O(M² W n/log K), each occurs at most one t per fixed owner, contributing O(n) log mass. Removal cost per owner O(M² W n²/log K); relative to K log H_i~K n, it is O(M² n^(−epsilon)/logn)=o(1/log n). The larger t0 incurs only O(K log(2M)+M² log(2KH_i)) in initial log mass; all other estimates of the exact prior pin unchanged. Hence again (1−o(1))K t work simultaneously for every owner, each with a fresh large prime outside all specified markers and all original N_j.

Partition the K ray indices into full consecutive windows of length W, ignoring last partial window of size <W=o(K). Some full window contains (1−o(1))W simultaneous good t by averaging. For each owner and each such t in that window select one retained l>K. All selected primes are distinct globally: within one owner they occur in one residue class modulo l and t≤K<l; between different owners their sharing would force l|C_ij(t−s), with |t−s|<W, forbidden. Thus the window carries at least (1−o(1))M W pairwise distinct fresh projected primes outside every original N_j, along a common polynomial-radius ray family. One can replace K=n^A for any fixed A>1 and W=n^(A−1−epsilon) with epsilon>0 and A−1−epsilon>0 by the same count. This does not constrain actual p² incidence or prove squarefree infinitude.
