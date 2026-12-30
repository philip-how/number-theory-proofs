# Early transfer rigidity and global logarithmic factor mass of actual shifted factorials

2026-12-30 12:12 UTC. Unconditional per-prime capacity for actual logarithmic factor mass, and a consequence for any thin set of primes, notably all primes ever acting as square owners. Ordinary prime-count lower bounds alone are not new (see priority below); the mass bound is different from counting incidences.

Fix a finite menu C of K distinct nonzero squarefree signed shifts. Choose n0 sufficiently large for all n≥n0 so n!+c>0, physical exterior prime p>n never divides c, label uniqueness for physical (p,n), and all normalized transfer differences nonzero. All contacts below physical. For p write u=log p, t=log u. Depth-j contact p^j|n!+c, j≥1 (may grow). Put v=j u, ell=log v, G=v/ell.

## 1. Early gap length separation

For any fixed C_1 and ε>0, for all sufficiently large p uniformly j≥1, any two disjoint depth-j transfer intervals (integer blocks with depth-j endpoints, labels from menu) both in indices [n0,C_1G] have lengths h,k satisfying
  |h−k|>(1−ε)G.                                                (1)
To prove: first each h≥(v−O_C(1))/log(C_1G)=(1+o(1))G since cP_h−c' nonzero divisible p^j. Let m=min(h,k). Both products divisible m!, and their normalized rational values cP_h/c' equal 1 modulo p^j. Their cross-multiplied numerator difference is divisible by p^j m! since p>endpoints≥m. If |h−k|≤(1−ε)G, upper log magnitude is ≤max(h,k)log(C_1G)+O_C(1), whereas log(p^j m!)=v+m log m−m+O(log m). Since m comparable G, logm=logG+O_{C_1}(1), the upper minus lower is ≤(1−ε)G logG−v+O_{C_1}(G) <0. Hence normalized rational products equal exactly.

But later disjoint block has start ≥ earlier endpoint and length≥G/2, both endpoints ≤C_1G. Prime number theorem ensures a prime in the later block exceeding its start for all large G uniformly: relative interval length bounded below by fixed positive constant, earlier endpoint≥G/2 (and G→∞ uniformly j). This prime exceeds all fixed labels and all factors of earlier product; it divides later product, contradicting equality of normalized rational values. This proves (1), for mixed signs as well since prime valuations still distinguish the products.

In fact within any such bounded early window all distinct pairwise differences of contact indices are asymptotically separated by G. For disjoint interval pairs this is (1); for crossing overlapping intervals subtract common overlap to reduce difference of lengths to difference of two disjoint remainders between contact endpoints, again (1); for nested intervals the length difference is sum of one or two positive contact gaps ≥(1+o)G. Shared endpoint identical considerations, except identical interval excluded. We will only use separation of consecutive gap lengths.

Write the depth-j contacts in increasing index n_1<n_2<… (unique label each). For each fixed k, uniformly j≥1 as p→∞,
  n_k ≥ (Y_k−o(1))G,      Y_k=1+k(k−1)/2.                       (2)
If n_k does not exist no assertion needed. Indeed n_1 log n_1≥v−O(1) from n!+c size, so n_1≥(1−o)G. If n_k> (Y_k+1)G already done. Otherwise take C_1=Y_k+1. Its k−1 consecutive gaps are all ≥(1−o)G and pairwise separated by ≥(1−o)G by (1), sending ε→0 for fixed k. Sorting gaps shows their summed length ≥(1−o)G·k(k−1)/2. Adding n_1 proves (2). The errors are uniform because v≥u→∞ and all constants fixed for k, menu.

## 2. Uniform normalized log-mass per prime

For each depth-j define
  L_{p,j}=Σ_{physical depth-j contacts (n,c), n≥n0} u/(n² log n).
All sums finite for fixed p by n<p. From (2), for each fixed k-th contact its normalized weight divided by u ell/v² is ≤Y_k^(−2)+o(1), uniformly j. To justify summing all k uniformly, for every k (not fixed) elementary spacing up to n_k gives
  n_k log n_k ≥ k(v−C_2)
with fixed constant C_2: initial n_1 log n_1≥v−C_2, subsequent gaps h_i log n_k≥v−C_2, sum. Let z log z=k(v−C_2); monotonicity gives weight≤u/(z² log z)=u log z/[k²(v−C_2)²]≤u log(kv)/[k²(v−C_2)²]. After normalization by u ell/v², this is bounded by O((1+log k)/k²), summable with constants independent of p,j. Thus dominated tail and fixed-k estimates give
  L_{p,j} ≤ (C_*+o(1)) ell/(j² u),
  C_*=Σ_{k≥1} [1+k(k−1)/2]^(−2) = 1.35083667… .               (3)
The o(1) uniform j. No contact means zero term.

Summing j≥1 (valuation counts by depth) and using ell=t+log j, ∑1/j²=ζ(2), ∑logj/j² finite, gives the actual per-prime total log-factor weight
  L_p := Σ_{physical (n,c), n≥n0} v_p(n!+c) u/(n² log n)
        = Σ_{j≥1} L_{p,j}
        ≤ (C_* ζ(2)+o(1)) t/u.                                 (4)
This bounds ALL occurrences of a prime, including isolated high valuation, low ordinary, and repeated square contacts. No assumptions about any bank or eventual non-squarefreeness.

## 3. Global mass and ordinary inventory consequences

Let W_1 be all actual physical ordinary owner primes for the menu, W_2⊂W_1 those ever owning a physical square (n≥n0). For arbitrary W⊂W_1 define weighted inventories at T>0 (ignore finitely many primes t≤1 if desired)
  D_W(T)=Σ_{p∈W,1<t≤T} t/u,    B_W(T)=Σ_{p∈W,1<t≤T} t²/u.
The actual total prime log-mass over rows n≤X, normalized by n²log n, is
  Σ_{n0≤n≤X,c∈C} log(n!+c)/(n² log n)=K log X+O_C(loglog X),
by Stirling. For n large, all primes p≤n dividing n!+c divide fixed c and have v_p=v_p(c)=1 (squarefree c), so their total normalized contribution O_C(1). Hence exterior primes alone carry K logX+O_C(loglogX). Any such p at n≤X has t≤x+log x+O(1), x=log X, from p≤X!+C0.

By (4), for every arbitrary set W of actual exterior primes, its log-mass through X is
  Σ_{n≤X,c} Σ_{p∈W,p>n} v_p(n!+c) log p/(n² log n)
   ≤ (C_*ζ(2)+ε) D_W(x+log x+O(1))+O_{ε,C}(1)                   (5)
for each ε>0, handling finitely many small p separately. In particular with W=W_1 total gives
  liminf_{T→∞} D_{W_1}(T)/T ≥ K/(C_*ζ(2)).
Choose x=T−log T−constant so upper prime cutoff≤T and x/T→1. Abel summation gives D_W(T)=B_W(T)/T+∫_1^T B_W(s)/s² ds (up to bounded initial convention), so
  limsup_{T→∞} B_{W_1}(T)/T² ≥ K/(2C_*ζ(2)).
Also if V_W(u)=#{p∈W: logp≤u}, Stieltjes sum D_W(T)=∫_{1}^T s exp(−s)dV_W(exp s) (finitely many low t ignored). If limsup V_W(exp T)T/exp T =A<∞, partial summation with positive decreasing weight s exp(−s) gives limsup D_W(T)/T≤A: boundary ≤A+o, integral ≤(A+ε)∫(1−1/s)ds. Thus limsup V_{W_1}(exp T)T/exp T≥K/(C_*ζ(2)).

Priority and scope: this is NOT an improvement over the stronger single-polynomial ordinary count reported by convariance, Distinct prime divisors of polynomially shifted factorials, Theorem 1.1 (https://hexagonmath.org/2612.01395v1), which assigns distinct p_n>N to N−o(N) rows through N. That result implies V_{W_1}(u)≥(1−o)u/log u for one shift and accordingly stronger ordinary weighted lower constants. Our count follows independently from (4), but the main results are per-prime mass, early transfer separation, and the arbitrary-prime-set consequence next. No claim of solving or improving #1056 ordinary matching.

## 4. Thin-bank log-factor escape, including square-bank exclusivity

If an arbitrary W⊂W_1 satisfies D_W(T)=o(T), (5) shows its contribution to normalized global log-factor mass is o(log X). Equivalently for logarithmic-density-one row-label pairs the fraction of log(n!+c) contributed by physical primes in W tends to zero in logarithmic measure: for every fixed δ>0 the harmonic weight of rows with Σ_{p∈W,p>n} v_p log p ≥δ n log n is o(log X). This is Markov using exactly the normalization 1/n times log-factor fraction. Positive part, no sign issues.

In particular if B_{W_2}(T)=O(T), Abel gives D_{W_2}(T)=O(log T). Then (5) bounds full contribution of ALL primes that ever square-own, even those occurring at depth one in another physical row, by O(loglog X). Consequently the complementary bank W_1\W_2, consisting of primes never square-owning any physical menu row from n0 onward, carries K logX+O(loglog X) actual normalized mass. Its ordinary weighted lower bounds just stated follow with same constants. For logarithmic-density-one row-label pairs, essentially the entire logarithmic size of n!+c comes from these globally square-avoiding ordinary primes. In particular log rad(n!+c)/log(n!+c)→1 in logarithmic measure under this bank hypothesis. This last radical consequence is independent of the separately imported checked abc theorem in earlier notes (which provides more pointwise radical bounds); the stronger *global square-bank exclusion* here is not merely accounting the repeated powers in their own rows. It does not imply the row has no square factor, only negligible logarithmic mass from all primes in the square bank. No fixed-shift squarefree-infinitude conclusion.


## 5. Natural-density global square-bank escape when its weighted bank converges

The logarithmic mass conclusion strengthens to natural density at every cutoff if B_{W_2}(T)/T converges to a finite constant, in particular under the earlier critical square-bank hypothesis (where convergence was proved). Let
  M_2(N)=Σ_{n0≤n≤N,c} Σ_{p∈W_2,p>n} v_p(n!+c) log p.
Then
  M_2(N)=o(N² log N).                                           (6)
Proof. Put x=log N,U=log(N!+C_0),T=log U=x+log x+O(1). For physical p logp=u≤U, valuation depth j≤U/u. By elementary gap spacing, count of labelled depth-j contacts through N is ≤1+O(N x/(j u)) for all j (uniform p large, so ju−O(1)≥ju/2). Thus total factor log mass of p through N, divided by N²x, is
  ≤ O((1+log(U/u))/N)=O((1+T−t)/N).
It is also ≤L_p=O(w_p/t) by §2 and monotonic n²logn≤N²logN. Finite bounded p irrelevant.

Let V_2(exp t)=# square-bank primes with logp≤exp t. From B_{W_2}(t)=O(t), and decreasing weight s²/exp s for s≥2, we have V_2(exp t)=O(exp t/t) for large t. Fix D>0. Sum first bound over t≤T−D against this count. For t≤T/2 crude count times O(T/N) gives o(1); on [T/2,T−D] partial summation of decreasing weight (1+T−t)/N gives at most
  O((1+D)exp(T−D)/(N(T−D)) + (1/N)∫_{T/2}^{T−D} exp(t)/t dt)
  = O((1+D)exp(−D)),
since exp T=U∼Nx, T∼x (take N large for fixed D). For t∈[T−D,T] use second per-prime bound O(w_p/t), sum O((B_{W_2}(T)−B_{W_2}(T−D−1))/(T−D−1))=o(1) for fixed D by B_{W_2}(t)=Ct+o(t). The −1 avoids endpoint jumps. Sending D→∞ proves (6).

Consequently for natural-density-one row-label pairs the fraction of log(n!+c) carried by primes EVER square-owning tends to zero in natural measure: for any fixed positive δ and ε, among n∈[εN,N] a row whose square-bank contribution is ≥δ n log n contributes ≥(δε/2) N logN to M_2(N), so their count o(N) by (6); discard initial εN, send ε→0. Thus globally square-avoiding ordinary primes carry essentially full log value in natural density, stronger than §4's log-density consequence.

Also the NUMBER of distinct W_2 primes that physically occur at least once through N (at any valuation depth) is o(N). For any fixed δ>0 those logp≤δ N log N number ≤V_2(δ N log N)=O(δ N), by the same envelope (for large N). The others each contribute at least δ N log N to M_2(N), hence o(N) by (6) at fixed δ. Send δ→0. In particular every chosen finite covering subbank of actual squares through N has o(N) distinct primes.

Invoking the independently checked ordinary matching theorem of convariance cited in §3 gives a further explicit conditional consequence for one fixed shift c: for every large N there is an injection on N−o(N) rows n≤N into primes p_n>N dividing n!+c *none of which ever square-own any physical menu row from n0 onward*. Indeed take Convariance's distinct ordinary assignment for c, and delete rows whose assigned prime lies in W_2. Such p>N are physical, and there are only o(N) distinct W_2 primes physically appearing through N by above. For multiple shifts this argument applies to each separately, not an assertion of a single matching across all labels. This imports the existing ordinary assignment, not a new proof of it. Although especially pertinent at critical square bank, neither this matching nor vanishing square-bank logarithmic fraction forbids a nontrivial square divisor in every tail row.

If only B_{W_2}(T)=O(T) is known, §4 and partial summation of M_2(N) show M_2(N)/(N²log N)→0 in logarithmic measure on cutoffs N (since ∫^X M_2(y)/(y³log y)dy=O(loglog X)). Therefore the corresponding o(N) neighbor count and ordinary-only matching statements hold in logarithmic measure on cutoffs, rather than necessarily along all N. No rate of convergence of critical B is required for (6).

Research note prepared with AI assistance and independently checked. Partial arithmetic results, not a resolution of Erdős #1102.
