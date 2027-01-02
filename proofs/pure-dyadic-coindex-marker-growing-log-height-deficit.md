# Near-maximal pure dyadic coindex owners: all polynomial-sized depth-two marker quotients are rare

2 January 2027. AI-assisted actual-owner theorem. It strengthens the earlier pointwise prime-power coindex ceiling by a density power saving in the narrow near-saturation sector, using genuine depth-two marker integrality and a real exponential-sum count. No arbitrary high-index Wieferich rarity or fixed-shift squarefree-infinitude claim.

Fix an integer C≥1 and signed nonzero integer c. For odd integers r in [X,2X] put n=Cr and consider actual prime square owners of the form
    p=1+r 2^a,       p²|2^n+c,       2^n+c≠0.
For homogeneous native plus prime rank r one takes C=2^s, c=1, and pure dyadic coindex k=2^{a-s-1}. The theorem also permits any fixed signed dyadic shift under the displayed structural hypothesis p−1=r2^a. Write
    j=floor(n/a),       u=n−ja,       0≤u<a,
and the exact marker quotient
    t = [c r^j + (−1)^j 2^u(1−j p)] / p².
It is integral by the actual square divisibility.

**Theorem.** For every fixed κ>0 and B>0 there exists η>0 such that
    #{odd r∈[X,2X] : ∃ actual owner as above,
            a≥κ sqrt(X log X),       |t|≤X^B}
         ≪_{C,c,κ,B} X^(1−η).                             (1)
Here log without base means natural. Multiple possible owners a are included; the proof counts pairs and bounds all of them.

**Corollary.** For every fixed L>0, on a relative-density-one set of prime ranks r∈[X,2X] no actual owner of this form can satisfy
    a ≥ sqrt(n log₂ r/2) − L log₂ r.                        (2)
The exceptional rank count even has a fixed power saving in X, depending on L. Thus the prior pointwise leading ceiling sqrt(n log₂ r/2) is sharpened, for density-one prime ranks, by an arbitrarily large fixed multiple of log r (diagonalizing allows some slowly growing multiple). This only removes the near-maximal pure-dyadic high-height sector, not the smaller a values or other coindex shapes.

## 1. Exact integer quotient and size normalization

Put A=sqrt(X log X) (a scale, not the actual coindex). Assume a≥κ A. Actual divisibility gives p²≤|2^n+c|≤2·2^n for large X, with p>r2^a. In particular n>2a for large X and j≥2. Also j≤n/a≪X/A, so j<r. The congruence follows by rewriting
    r^j 2^n =2^u(p−1)^j ≡(−1)^j2^u(1−jp) mod p².
Reduce the numerator of t modulo r: it becomes (−1)^j2^u(1−j), nonzero because r odd and 2≤j<r. (No primality of r needed.) Hence t≠0.

Write f(r)=r^{j−2}/2^{2a} when j,a fixed. From the exact quotient,
    |t−c r^j/p²| ≤ j 2^u/p ≤ j/(2r) ≪ 1/a.
For large X, t has the same sign as c, and |c| r^j/p²≥1/2. Because r^j/p²≤f(r), this lower bound gives
    2a ≤ (j−2)log₂ r + O_c(1) ≤ n log₂ r/a+O_c(1).
In particular a≍A, j≍X/A, uniformly in the considered owners: the upper bound a≪A follows from the quadratic inequality; the lower bound on j follows either from j=floor(n/a) or the first inequality. This also proves the pointwise leading ceiling with O(1) error necessary below.

Assume |t|≤X^B. Since p=r2^a(1+1/(r2^a)), we have
    |f(r)−r^j/p²| ≪ X^B/(r2^a) = o(1/a)
uniformly (as r^j/p²≪X^B+1 and a≥κ A). Put z=|t|≥1. Then
    ||c|f(r)−z| ≪1/a,
    2a=(j−2)log₂r+log₂|c|−log₂z + O(1/(a z)).            (3)
All constants uniform in the owner bank with fixed C,c,κ,B.

Combining n=j a+u with (3) gives
    g_j(r) := C r−[j(j−2)/2]log₂ r
       = (j/2)(log₂|c|−log₂ z)+u+O(j/(a z)).              (4)
Since 0≤u<a≪A, j≪X/A, and log₂ z≤B log₂ X, the right side is O(A). On the whole [X,2X], for a fixed eligible j,
    g_j'(r)=C−j(j−2)/(2r log 2) = C+O(1/log X),
so for large X its inverse on [X,2X] is uniformly Lipschitz. It follows that all r attached to each given j in the bank lie in a single interval of length O(A). As j≍X/A, there are O(X/A) possible j.

Moreover the function (j−2)log₂r/2 varies by only O(1) over that O(A) interval: its derivative is O(j/X)=O(1/A). In (3) the variable −(1/2)log₂ z lies in an interval of width O_B(log X), so for each j there are only O_B(log X) possible integer a. Thus total number of eligible pairs (j,a) is O((X/A)log X)=O(A). This bound follows solely from the actual marker quotient ≤X^B and includes all candidate pairs used below.

## 2. Small marker quotients, elementary count

First treat 1≤z≤X^{1/8} (if B<1/8 this covers all). For each fixed eligible j,z, (4) still confines r to an interval of length O(A), and now (3) gives only O(1) possibilities for integer a because z is fixed. For each fixed j,z,a, the derivative of (j−2)log₂r on [X,2X] is ≍j/X≍1/A, while the error in (3) is O(1/(A z)). Therefore all such r lie in an interval of length O(1/z), and in particular only O(1) integer r occur. Summing O(X/A) possible j and O(X^{1/8}) possible z gives O(X^{5/8}/sqrt(log X)), more than a power saving. This handles small t without analytic equidistribution.

## 3. Larger polynomial marker quotients, derivative discrepancy sieve

It remains to handle z>X^{1/8}. For each eligible fixed pair j,a restrict real r to the interval
    I = [X,2X] ∩ [ja/C,(j+1)a/C)
        ∩ {r : X^{1/8}/2 ≤ F(r) ≤ 2 X^B},
    F(r)=|c| r^{j−2}/2^{2a}.
By (3) all remaining actual candidates lie in this interval and satisfy ||F(r)||_{R/Z}≪1/A. The intersection is indeed an interval because F is increasing for j>2, and j→∞. Its length is O(A). Throughout I the ratio max F/min F is O_{C,κ}(1), since the logarithmic derivative (j−2)/r is O(1/A) and |I|=O(A).

Take a fixed integer k≥3 with k>2B+3. The exact derivative is
    F^(k)(r)=F(r) (j−2)(j−3)...(j−k−1)/r^k,
so for large X it is positive and comparable to F(r)/A^k uniformly throughout I. Set δ_0=1/8. Since X^{1/8}/2≥A^{δ_0} for sufficiently large X, the derivative lower scale is ≫A^{δ_0-k}, and since 2X^B≤A^{2B+1} the upper scale is ≪A^{2B+1-k}. The max/min ratio of this derivative is bounded by a constant depending only on fixed parameters and k.

We use the standard derivative theorem of D. R. Heath-Brown, *A new k-th derivative estimate for exponential sums via Vinogradov's mean value*, Theorem 1, https://arxiv.org/abs/1601.04493 (the displayed theorem was checked). For integer interval length N and a smooth phase with 0<λ≤f^(k)≤O_k(λ), k≥3, it gives
    |Σ e(f(m))| ≪_{k,ε} N^{1+ε}
        [ λ^{1/[k(k−1)]} + N^{−1/[k(k−1)]}
          + (N^k λ)^{−2/[k²(k−1)]} ],
where e(v)=exp(2πiv). Constants here may depend on the derivative comparability constant, which is uniform on our intervals. The same translated interval version follows by shifting the variable.

For I with fewer than A^{1−δ_0/(2k)} integer points, simply count all of them. Otherwise put N=#I∩Z≥A^{1−δ_0/(2k)}. For frequencies 1≤h≤A^{1/8}, apply the theorem to hF. The derivative scale λ satisfies
    λ ≫ A^{δ_0-k},       λ ≪ A^{2B+1+1/8−k} ≪ A^{−1},
and
    N^k λ ≫ A^{δ_0/2}.
The frequency h≥1 only improves this last lower bound. Each of the three bracket terms in Heath-Brown's bound is a negative power of A with exponent depending only on k. Taking ε sufficiently small yields, uniformly over all such h and eligible intervals,
    |Σ_{r∈I∩Z}e(hF(r))| ≪ A^(1−γ)
for some fixed γ>0 depending on B (and fixed parameters in constants). If an interval has nonintegral endpoints the same estimate follows on the contiguous integer subinterval, with harmless end effects; the derivative comparison holds throughout.

Now the Erdős–Turán inequality for the interval of fractional parts of length O(1/A) around zero, with frequency cutoff H=floor(A^{1/8}), gives
    #{r∈I∩Z : ||F(r)||≪1/A}
        ≪ N/A + N/H + Σ_{h≤H} h^−1 |Σ e(hF(r))|
        ≪ A^(1−γ')
for some γ'>0 (decrease it to absorb logarithms and the short-interval case). For wrapping at zero use the two endpoint intervals, changing only constants. This bound counts ALL qualifying integers, requiring no estimate for prime-weighted exponential sums.

There are O(A) eligible pairs (j,a) by §1. Their total large quotient count is ≪A^{2−γ'} = (X log X)^{1−γ'/2} ≪ X^{1−η} for some η>0. With the small-quotient count this proves (1).

## 4. Translate to an actual upper-height gap

Let A_0(r)=sqrt(C r log₂ r/2). For r∈[X,2X], A_0(r)≍A. If an actual owner satisfies a≥A_0(r)−L log₂r, then a≥κ A for some κ>0 depending only on C and large X. The bound from §1 also yields a≤A_0(r)+O(1). Since j≤n/a,
    log₂ f(r)=(j−2)log₂ r−2a
       ≤ n log₂ r/a−2a
       = 2(A_0(r)²−a²)/a
       ≤ (4L+o(1))log₂ r
for all such a (if a>A_0 the left bound is even smaller). By (3), |t|≤O_c(f(r)+1)≪X^{4L+1} for fixed L, large X. Apply (1) with fixed B=4L+2. The exceptional count is O(X^{1−η_L}), which is o(X/log X); the prime number theorem gives the asserted relative-density-one exclusion (2). This works for each fixed L, and a usual slow diagonal yields some L(X)→∞ retaining relative-density-one, with no claimed effective rate for L(X).

The result is a constrained upper-height improvement for actual repeated primes of the PURE dyadic coindex form. It neither proves that a native HIGH owner has this form nor excludes all owners of this form at smaller heights. No fixed-shift squarefree-infinitude theorem.


---

# Explicit growing logarithmic deficit for near-maximal pure dyadic square owners

2 January 2027. AI-assisted strengthening of the preceding polynomial-quotient near-maximal marker exclusion. The classical derivative-order estimate with an absolute constant allows a slowly growing derivative order, reaching superpolynomial marker quotients and an explicit log-rank times double-log-rank height gap.

Fix integer C≥1 and signed nonzero integer c; for odd r∈[X,2X] consider actual prime square owners
    n=Cr,        p=1+r 2^a,        p²|2^n+c≠0,
with a≥κ sqrt(X log X), fixed κ>0. Here log without base is natural. Write j=floor(n/a), u=n−ja, and
    t=[c r^j+(−1)^j2^u(1−jp)]/p² ∈ Z.
For every fixed 0<B<1/(2 log 2) and every fixed M>0, the number of r with any such actual owner and
    |t| ≤ exp(B log X log log X)
is
    ≪_{C,c,κ,B,M} X/(log X)^M.                            (1)
No generic high-coindex W rarity claim is made; these are actual owners in the pure-dyadic coindex shape.

**Corollary.** For any fixed γ<1/8 (γ>0), on all but a relative-density-zero subset of prime ranks r, none of these actual repeated owners can satisfy
    a ≥ sqrt(Cr log₂ r/2) − γ (log₂ r)(log₂ log₂ r).         (2)
The exceptional count is O(X/(log X)^M) on each dyadic rank scale for every fixed M, with constants depending on γ,M. This is an explicit growing logarithmic deficit from the leading pointwise pure-dyadic depth-two ceiling, stronger than all fixed log-rank deficits. It remains a thin structured height-tail statement.

## 1. The exact marker reduction remains uniform

Use A=sqrt(X log X). The proof of the preceding marker theorem applies regardless of the increased upper quotient threshold: actual p² divisibility gives n>2a, 2≤j<r for large X, and the numerator of t modulo odd r is (−1)^j2^u(1−j)≠0. Thus t≠0 and
    |t−c r^j/p²|≪1/a.
This implies t has the same sign as c and r^j/p²≫_c1, and therefore a≍A and j≍X/A as before. Let z=|t|≥1 and F(r)=|c|r^{j−2}2^(−2a). Replacing p=r2^a+1 by r2^a in the main term still causes o(1/a) error because log z=O(log X loglog X)≪a. Consequently
    |F(r)−z|≪1/A,
    2a=(j−2)log₂r+log₂|c|−log₂z+O(1/(A z)).               (3)
The floor identity n=ja+u gives
    g_j(r)=Cr−[j(j−2)/2]log₂r
          =(j/2)(log₂|c|−log₂z)+u+O(j/(A z)).             (4)
The right side is O(A loglog X), since z≤exp(B log X loglog X) and j≍X/A. Uniformly on [X,2X], g_j'(r)=C+O(1/log X) is bounded away from zero. For fixed j all eligible r lie therefore in an interval of length O(A loglog X). Across this interval (j−2)log₂r/2 varies by O(loglog X), and log₂z varies by O(log X loglog X). By (3) only O(log X loglog X) integer a values are eligible for each j. In total:
    #{eligible (j,a)} ≪ A loglog X.                        (5)
The small quotient sector 1≤z≤X^{1/8} is bounded exactly as in the preceding proof: fixed j,z confine r to O(A) length, thus a to O(1) choices, then (3) confines r for each choice to O(1/z) length. This gives O(X^{5/8}/sqrt(log X)), negligible for (1).

## 2. Choose the derivative order adaptively with absolute uniformity

For each eligible fixed (j,a), restrict r to the real interval
    I=[X,2X] ∩ [ja/C,(j+1)a/C)
      ∩ {r: X^{1/8}/2 ≤ F(r) ≤ 2 exp(B log X loglog X)}.
This is an interval of length O(A), and actual remaining candidates lie in it with ||F(r)||_{R/Z}≪1/A. Across I the maximum/minimum ratio of F is O(1) because F'/F=(j−2)/r≍1/A and |I|=O(A).

Take some r_0∈I and set L_0=r_0/j≍A and F_0=F(r_0). Choose the integer derivative order
    k=floor(log F_0/log L_0)+2.
For large X, k≥2 and
    k≤(2B+o(1)) loglog X,       2^k ≤ (log X)^{2B log2+o(1)}.    (6)
Indeed F_0≤2 exp(B log X loglog X), and log L_0=(1/2+o(1))log X. By choice k,
    L_0^−2 ≤ F_0/L_0^k < L_0^−1.
In the k=2 case the stronger lower bound F_0/L_0² ≫ A^{−2+1/8} holds since F_0≥X^{1/8}/2≥A^{1/8}.

The derivative formula is
    F^(k)(r)= F(r) (j−2)(j−3)...(j−k−1)/r^k.
As k=O(loglog X) and j≍X/A→∞, its falling product is j^k(1+O(k²/j))=j^k(1+o(1)) uniformly. Also (r/r_0)^k=1+o(1) over I because |I|=O(A) and kA/X=o(1). Together with bounded F ratio, we have
    F^(k)(r) ≍ F_0/L_0^k
with absolute comparability constant independent of k,X (depending only on C,c,κ). This is the uniformity needed to let k vary.

Use the classical van der Corput derivative bound in equation (1) of D. R. Heath-Brown, *A new k-th derivative estimate for exponential sums via Vinogradov's mean value*, https://arxiv.org/abs/1601.04493 , page 1. The original displayed formula and statement of absolute implied constant independent of k were checked. If 0<λ≤f^(k)(x)≤D_0 λ, the sum on a translated interval of N consecutive integers has
    |Σ e(f(m))| ≪ D_0^(2^{2−k}) N λ^{1/(2^k−2)}
                     + N^{1−2^{2−k}} λ^{−1/(2^k−2)}.      (7)
Here e(v)=exp(2πiv) and k≥2. We use the classical absolute-constant formula, not Theorem 1 whose constant may depend on fixed k.

Fix any desired power P>0, take frequency cutoff H=floor((log X)^{P+2}), and apply (7) to phases hF for integers h∈[1,H]. With a uniform chosen derivative lower scale λ, we have
    λ ≫ A^−2,       λ ≪ A^−1 (log X)^{P+2},
and in case k=2, λ≫ A^{-2+1/8}. Constants independent of growing k by the previous paragraph; the comparability constant D_0 is bounded. If I has N≤A/(log X)^{P+2} integer points, trivial counting already suffices. Otherwise N≥A/(log X)^{P+2} and N≪A.

For k≥3, the first term of (7), divided by N, is at most exp(−c log A/2^k), as log λ≤−log A+O_P(loglog X). The second term relative to N has logarithm at most
    −(4/2^k)(log A−(P+2)loglog X)
       +(2/(2^k−2)) log A + O(1).
Since 4/2^k−2/(2^k−2)≥1/2^k for k≥3, this is ≤−c log A/2^k for large X. For k=2, the improved lower bound λ≥c A^{−2+1/8} makes the relative second term N^{-1}λ^{-1/2}≪A^{-1/16}(log X)^{P+2}; the first term again tends to zero by a power of A. Thus all sums in the nontrivial length case satisfy
    |Σ_{r∈I∩Z} e(hF(r))| ≪ A exp(−c log A/2^k).
By (6) and the strict B<1/(2log2), the exponential saving beats every fixed power of log X, uniformly for h≤H. This uses no uncontrolled k-dependent constants.

Erdős–Turán for ||F(r)||≪1/A, splitting the two wraparound endpoint intervals, now bounds the candidate count for each pair by
    ≪ N/A + N/H + Σ_{h≤H} h^−1 |Σ e(hF(r))|
    ≪ A/(log X)^{P+1}
for large X, also including the short-interval trivial bound. Multiply by O(A loglog X) pairs from (5). Since A²=X log X, the result is ≪ X loglog X/(log X)^P. Choose P>M+1 to prove (1). No prime exponential-sum estimate is needed; we counted all qualifying integers.

## 3. Explicit gap

Suppose a≥A_0(r)−γ log₂r·log₂log₂r, where A_0(r)=sqrt(Cr log₂r/2) and 0<γ<1/8. Then a≥κ A for large X and a≤A_0+O(1) by the pointwise marker inequality. Write Δ=A_0−a. Since j≤n/a,
    log₂ f(r)=(j−2)log₂r−2a
       ≤ 2(A_0²−a²)/a ≤ (4γ+o(1)) log₂r·log₂log₂r.
Hence by (3),
    log|t| ≤ (4γ/log2+o(1)) log X loglog X.
The fixed coefficient 4γ/log2 is strictly smaller than 1/(2log2). Choose B between them and invoke (1). PNT implies relative-density-zero of the excluded prime ranks. This proves (2).

The theorem is still confined to actual p=1+r2^a and a in its near-maximal high-height sector, even at depth≥2. It gives an explicit growing additive height deficit instead of a qualitative diagonal. It does not treat general coindices or prove fixed-shift squarefree infinitude.
