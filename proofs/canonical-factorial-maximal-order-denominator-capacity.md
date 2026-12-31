# Maximal-order transfer: denominator/support capacities for actual factorial primary class relations

31 Dec 2026. AI-assisted research note, checked in a separate proof review; no priority or peer-review claim. Same canonical E=Q(α), G_n=P_n+c, c=±1, natural order O=Z[α], maximal order \(\widetilde O=\mathcal O_E\). Let 
\[
 M=\min\{m\ge1:m\widetilde O\subset O\}
\]
be the exponent of the finite additive quotient \(\widetilde O/O\), so \(M\mid [\widetilde O:O]\). No upper bound on M is assumed; it may be large. This is a necessary denominator/support restriction on maximal-order principal relations, and a conditional class-lattice transfer if M is small. It is not an unconditional natural-to-maximal class group identification nor a singleton-square exclusion.

## 1. Exact simultaneous denominator for a maximal principal product

Take the disjoint admissible colors of the preceding multicross-row theorem (e.g. any a∈{0,...,n−1}), with \(F_a=|N(α-a)|\), actual depths \(h_{a,p}=v_p(F_a)\), invertible natural-order \(\alpha-a\)-primary ideals \(I_{a,p}=(\alpha-a,p^{h_{a,p}})O\) and pairwise disjoint primary components for distinct colors at any common p. Their extensions \(I_{a,p}\widetilde O\) are integral ideals of the same absolute norm \(p^{h_{a,p}}\): locally in corresponding maximal algebra \(\widetilde R_{a,p}\) they equal \((\alpha-a)\widetilde R_{a,p}\), whose multiplication determinant gives norm p^h, and unit on other components. This follows from invertible ideal localization or direct determinant, without requiring the positive component to be a field.

Suppose a nonunit positive product 
\[
 \widetilde J=\prod_{a,p}(I_{a,p}\widetilde O)^{k_{a,p}}
\]
with nonnegative integer exponents is principal in \(\widetilde O\), generator \(\gamma\in\widetilde O\) (integral since the ideal is integral), norm \(N=\prod p^{h_{a,p}k_{a,p}}>1\). At every active (a,p), the positive maximal component satisfies \(\gamma/(\alpha-a)\in\widetilde R_{a,p}\). Let D be the smallest positive integer clearing BOTH:
- \(D\gamma\in O\) globally;
- \(D\gamma/(\alpha-a)\in R_{a,p}\) at every active (a,p), where R_{a,p} is the corresponding natural order component of \(O\otimes\mathbf Z_p\).

Such D exists and D|M: the integers satisfying all these additive inclusion conditions form an ideal of Z and contain M, because M clears the entire maximal order globally and locally (localization/tensoring preserves containment componentwise). Thus its positive generator divides M. Multiplying γ by a natural-order unit preserves both conditions in both directions (inverse is in O), so D unchanged under the canonical unit reductions used below. D need not be just the minimum element denominator; local quotient conditions matter at singular primes.

Consider \(\delta=D\gamma\in O\), norm \(Q=D^n N\). Write any same-unit-orbit polynomial representative g(α)=δu, u∈O^\times. By the local quotient clearing, for each active color a,
\[
 B_a=\prod_{p:k_{a,p}>0}p^{h_{a,p}}\quad\mid\quad g(a),
\]
since at its active p the element g(α) belongs to \((\alpha-a)R_{a,p}\) and reduction there gives \(R_{a,p}/(\alpha-a)=\mathbf Z_p/(p^{h_{a,p}})\). If g(a)=0 identically as value, \(\alpha-a\) divides δu in O and hence its extension in the maximal order. At an **omitted** (a,p) with k_{a,p}=0, γ is a unit on the entire maximal primary component (also if some other color at same p is active, since distinct primary components are disjoint). If p∤D then δu is a unit there, impossible to be divisible by α-a. Thus
\[
 g(a)=0\quad\Longrightarrow\quad
    \text{every omitted actual prime factor of color }a\text{ divides }D.       \tag{1}
\]
No assertion that every prime dividing D is a conductor prime of any one component; only D|M globally.

## 2. Quantitative capacity obstruction to maximal principality

If \(\log Q=o(n^2\log n)\), the uniform C=o(n) normal form gives degree d=o(n), \(d=O(\log Q/(n\log n))\), and for any nonzero evaluation at |a|≤2n,
\[
 \log|g(a)|\le (1+o(1))\frac{\log Q}{n}
   =(1+o(1))(\log D+\log N/n).
\]
As always the \(O(d)\) coefficient/evaluation losses are negligible relative to logQ/n by the degree bound, and Q≥N>n. Therefore for every active color a having even one omitted actual factor p∤D,
\[
 \boxed{\log B_a\le (1+o(1))(\log D+\log N/n)}.                        \tag{2}
\]
Indeed (1) forbids endpoint zero, and B_a divides its nonzero value. This applies simultaneously to all such active colors, uniform under subfactorial total norm. There is also a larger-scale version: for every fixed τ<1/4, if \(\log Q\le \tau n\log B_a\), then \(\log Q\le(\tau+o(1))n^2\log n\) because \(B_a\mid F_a\) for the admissible colors, and the endpoint evaluation lemma forces g(a)=0. Hence in that regime every omitted actual factor of that color must divide D. Equivalently whenever one omitted factor p∤D exists, \(\log Q>\tau n\log B_a\) for every fixed τ<1/4 at large n. These are denominator/capacity restrictions, not universal maximal-class lower bounds.

## 3. Finer element denominator at a single actual simple prime

Suppose p>n+1 actual simple root, depth h=v_p(n!+c), natural ideal \(\mathfrak p=(p,\alpha)\) norm p and its maximal extension \(\widetilde{\mathfrak p}\) a degree-one unramified prime. If \(\widetilde{\mathfrak p}^{\,k}\) is principal, take \(\gamma\in\widetilde O\) generator of norm \(p^k\). Here let D be merely the **minimum element denominator** with Dγ∈O (so D|M); no local quotient clearing required because the positive branch O⊗Zp is already Zp at this factor. At that branch \(v_p(\alpha_p)=h\), \(v_p(\gamma)=k\), hence any integer polynomial generator g(α)=Dγu satisfies
\[
 p^{\min(h,k+v_p(D))}\mid g(0).
\]
If some other rational prime q|F, q≠p, does not divide D, then g(0) cannot vanish: otherwise α would divide Dγu in O, forcing F|D^n p^k, contradictory q∤D. For \(\log(D^n p^k)=o(n^2\log n)\), the uniform coefficient bound therefore gives
\[
 \boxed{\min(h,k+v_p(D))\log p
      \le (1+o(1))(\log D+(k/n)\log p).}                              \tag{3}
\]
In particular at an actual exact-depth-two simple owner with k≥2 and such an omitted q, \(\log D\ge(2-k/n-o(1))\log p\), provided the norm regime; when k/n is bounded this follows directly by rearranging (3). For k=1 the analogous lower exponent is based on min(2,1+v_p D). Unconditionally this gives the dichotomy: either D contains every other rational prime factor of F, hence \(\operatorname{rad}(F)/p\mid D\), or D obeys (3) in the stated norm range. On a true singleton depth-two row with squarefree remaining cofactor, the former requires D≥F/p² (the entire cofactor). No assertion that either denominator possibility is impossible. Independently exact natural minimum non-scalar norm gives \(D^n p^k\ge L_{n,c}\) for this generator: otherwise Dγ is integer×canonical unit, and hence γ rational×unit, impossible for a positive power of just one degree-one prime (some other component above p exists). Thus also \(D\ge L_{n,c}^{1/n}p^{-k/n}\) unconditionally. This last lower bound does not require subfactorial norm.

## 4. Small denominator conditional maximal class and short-relation transfer

For example suppose \(M\le n^\delta\) for a fixed δ∈[0,1) along the considered rows. This is an explicit extra hypothesis, not a claim for general E. Then every possible D above is <n, hence none of the actual rational prime factors (>n) divides D. For simple p of fixed depth h and \(\log p=o(n\log n)\), if maximal \(\widetilde{\mathfrak p}^{\,k}\) principal with \(k\le(h-\delta-\epsilon)n\) and another factor of F exists, (3) is impossible: logD≤δ logn≤δ logp; for k≥h the RHS is ≤(h−ε+o(1))logp, below h logp; for 1≤k<h, minimum on left ≥1 and RHS ≤(δ+o(1))logp, below logp. Norm regime holds automatically. Thus maximal class order > (h−δ−ε)n under these assumptions. For exact square depth two with subfactorial p, nontrivial cofactor automatic, giving > (2−δ−ε)n, but conditional on M.

There is also conditional multi-color maximal relation lattice: fix any disjoint color set as §1. Suppose M≤n^δ, and positive exponents with aggregate cap \(K=\sum_a\max_p k_{a,p}\le(1-\delta-\epsilon)n\) and \(\log N=o(n^2\log n)\), fixed ε>0 with δ+ε<1. If maximal product principal, choose simultaneous D|M. Since \(\log N\le\sum_a K_a\log B_a\), some active color a has \(\log B_a\ge\log N/K\), and B_a≥min p>n. Then
\[
 \log Q/n=\log D+\log N/n
 \le\delta\log B_a+(1-\delta-\epsilon)\log B_a
 =(1-\epsilon)\log B_a.
\]
Norm regime holds and uniform endpoint evaluation bound forces g(a)=0. By (1) and p∤D for every actual p, the color has complete active support. Divide the maximal ideal by the principal full color \((\alpha-a)\widetilde O\), keeping integral positive exponents and decreasing norm and cap. At every residual choose its newly needed simultaneous denominator, still ≤M, and iterate. Thus principal iff exponents constant within colors, exactly as natural order under these conditional bounds. Signed versions subtract the color minima; under the corresponding spread/norm budget this proves exact maximal relation lattice and injective product boxes. For a single α color and h logp=o(nlogn), maximal class order of the primary ideal A_p\widetilde O exceeds (1−δ−ε)n if cofactor exists. The simple refinement above recovers fixed-depth factor h instead.

These are explicit denominator/conductor-dependent restrictions. The natural index or its exponent may be much larger than n^δ, and no general assertion that maximal class groups satisfy the natural-order bounds is made.
