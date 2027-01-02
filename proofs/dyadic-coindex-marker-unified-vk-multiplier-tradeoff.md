# Unified growing odd multiplier versus marker gap by uniform Vinogradov–Korobov

2 January 2027. Companion to [the pure coindex marker gap](pure-dyadic-coindex-marker-growing-log-height-deficit.md), extending the uniform Vinogradov–Korobov argument to varying multipliers. The new tradeoff substantially extends the near-maximal owner corridor while allowing a growing extra odd multiplier. It does not cover arbitrary coindices.

Let L=log X, A=sqrt(XL). Allow arbitrary real functions K=K(X)≥1 and M=M(X)≥1, subject to
    K²=o(L/log L),       log M=o(S),       S=L/K².                   (1)
Fix B>0, integer C≥1, signed nonzero integer c and κ>0. For odd integer r∈[X,2X] consider every actual prime
    p=1+r m 2^a,        m≤M,        a≥κ A,        p²|2^(Cr)+c≠0.
Here m is a positive integer; in the native coindex application it is odd. Set j=floor(Cr/a), u=Cr−ja and exact integer
    t=[c(rm)^j+(−1)^j2^u(1−jp)]/p².
Then for every fixed P>0, the number of r which have any such prime with
    |t|≤exp(B L K)
is O_P(X/L^P). In fact put
    ω=sqrt(S(1+log M+log L)).
The same count is O(X exp(−ω/2)), for all sufficiently large X with implied constants depending on fixed data. Conditions (1) imply S/log L→∞, ω=o(S), (log M+log L)=o(ω), and ω=o(L), which are precisely the inequalities on the chosen frequency cutoff used below.

**Concrete regimes.**
* Any fixed 0<β<1/2 and 0≤θ<1−2β may be chosen with K=L^β, M=exp(L^θ). Outside every log-power exceptional fraction, simultaneously for all odd m≤exp((log r)^θ), the actual p=1+rm2^a squareowners obey
      a < sqrt(Cr log₂(rm)/2) − γ (log r)^(1+β)
  for any fixed γ>0. One takes the maximum bounds in [X,2X] (or any slightly enlarged θ still satisfying the strict inequality).
* At the almost three-halves endpoint, for every fixed ε>0, take K=L^(1/2)/(log L)^(1/2+ε), M=exp((log L)^(1+ε)). This permits all odd m≤exp((loglog r)^(1+ε)), a superpolylogarithmic bank, and the gap
      a < sqrt(Cr log₂(rm)/2) − γ (log r)^(3/2)/(loglog r)^(1/2+ε)
  for every fixed γ>0, with the same arbitrary log-power exceptional count. Taking M fixed includes the pure case.

## 1. Uniform exact marker reduction

The exact calculation is the same identity as for the pure marker, with r replaced by rm in the multiplicative factor while the exponent remains Cr: n>2a, 2≤j<r, integral t with nonzero residue mod r; |t−c(rm)^j/p²|≤j/(2rm)≪1/(am); t has sign c, a≍A, j≍X/A. These constants are uniform for m≤X, sufficient since log M=o(L). For z=|t|≥1 and F_m(r)=|c|(rm)^(j−2)2^(−2a), assume z≤exp(BLK). Then log z=o(A), and replacing p by rm2^a costs o(1/A) absolutely, so
    |F_m(r)−z|≪1/A,
    2a=(j−2)log₂(rm)+log₂|c|−log₂z+O(1/(Az)).                     (2)
These estimates follow by the same expansion modulo p² and floor identity as in the pure marker calculation. From the exact floor identity
    g_(j,m)(r):=Cr−j(j−2)log₂(rm)/2
               =(j/2)(log₂|c|−log₂z)+u+O(j/(Az))
and g'=C+O(1/L), each fixed (j,m) confines r to length O(AK). Then (j−2)log₂(rm)/2 varies by O(K) and log₂z by O(LK); hence O(LK) eligible integer a per (j,m). Across j≍X/A there are O(AK) pairs (j,a) per fixed m. The small z≤X^(1/8) sector remains O(X^(5/8)/sqrt L) per m by fixing j,z and then a (boundedly many choices; residual length O(1/z)). Since log M=o(L), the sum of all small sectors is negligible.

Fix the remaining m,j,a and restrict r to the interval
    I=[X,2X] ∩ [ja/C,(j+1)a/C) ∩ {r:X^(1/8)/2≤F_m(r)≤2 exp(BLK)}.
Its length is O(A) and F_m varies by a bounded ratio, uniformly in m, since F_m'/F_m=(j−2)/r=O(1/A). Count integers with ||F_m(r)||≪1/A.

## 2. Uniform VK and frequency range

Use the identical named uniform bilinear Vinogradov estimate (Tao, '254A Notes 5', Theorem 11, equations (9)-(10), https://terrytao.wordpress.com/2015/02/07/254a-notes-5-bounding-exponential-sums-and-the-zeta-function/ ) and shift-and-Taylor derivation in the pure upgrade. Its conditions are verified identically since m occurs only in a scalar factor of F_m: for every integer frequency h≤H=floor(exp ω), define T=hF_m(r0) at any r0∈I and k=ceil(log T/log A), so k≪_B K. This follows from log H=o(L) and K≥1. For growing k use d=3k, m_shift=floor(A^(1/4)). The shift average has boundary O(A^1/2+1). Taylor coefficients α_l of hF_m at any interior r are
    α_l=hF_m(r)(j−2)_l/(l!r^l),
with log_A|α_l|=log_A T−l+O((1+l log(2l))/log A). Because k≪K=o(sqrt(L/log L)) and j≍X/A, this error is o(1) uniformly, l≤3k. For l∈[1.5k,1.6k] the exponent is between −.6k−1−o(1) and −.5k+o(1), enough for m_shift^(−(2−.01)l)≤|α_l|≤m_shift^(−.01l), on ≥.09k≥.01d terms. The degree-3k Taylor remainder on shifts b c≤A^1/2 is A^(−k/2−1/2+o(k))≪A^-1 for k above a fixed threshold. Tao's uniform bilinear bound yields
    |Σ_(I∩Z) e(hF_m(r))| ≪ A exp(−c log A/k²)+A^1/2+1
                           ≪ A exp(−c' S).                        (3)
This remains true for bounded k below that threshold: use the previously checked classical adaptive derivative order floor(log T/log(r0/j))+2, bounded then. The derivative scale is ≍T/(r0/j)^k_ad in [cA^-2,C A^-1], with improvement ≫A^(-2+1/8) when k_ad=2 because F_m≥X^(1/8)/2. If I has length ≥A exp(−ω)=A^(1−o(1)), the same second-term power calculations give fixed A-power saving, implying (3) after shrinking c' since S≤L. Otherwise the candidate count is trivially O(A exp(−ω)) and no sums are needed. All constants are uniform in the fixed m up to M and all frequencies h≤H.

Erdős–Turán with width O(1/A) and H gives at most
    O(1 + A exp(−ω) + A exp(−c'S) log H)
      = O(A exp(−ω))
candidates per pair, since ω=o(S) and ω=o(L). Summing O(AK) pairs for each of M multipliers yields
    O(X L K exp(log M−ω)) = O(X exp(−ω/2)).
Indeed log M+log L+log K=o(ω). This beats every fixed log power. Include the negligible small-z sectors, proving the theorem.

## 3. Translate marker to gap

Let a0=sqrt(Cr log₂(rm)/2) and assume a≥a0−γ L K for any fixed γ>0. This automatically meets a≥κ A for suitable fixed κ>0 and large X because LK=o(A). The pointwise marker bound also implies a≤a0+O(1). Since j≤Cr/a, formula (2) gives
    log₂(F_m/|c|) ≤ Cr log₂(rm)/a−2a
                   =2(a0²−a²)/a≤(4γ+o(1))LK.
Hence log |t|≤(4γ log2+o(1))LK. Choose B larger than 4γ log2 (with harmless fixed margin for replacing log r by log X). All actual candidates are covered by the above marker estimate. The full corollaries follow, using PNT to translate the absolute count to relative-density-zero on prime ranks. The shape of the owner and near-maximal a restrictions are essential. This is an actual arithmetic exclusion, not a generic label or countermodel argument, but no broader singleton exclusion or resolution of #1102 follows.

## 4. Constant-small endpoint, polylogarithmic multiplier banks

The little-o restriction K²=o(L/log L) can be replaced at the endpoint K=sqrt(L/log L) if B is chosen sufficiently small in terms of the desired error exponent and multiplier-bank exponent. Precisely, fix D≥0 and P>0. There exists B_0=B_0(D,P)>0 such that for every fixed 0<B<B_0, simultaneously for all actual m≤L^D the marker range z≤exp(B L^(3/2)/sqrt(log L)) has O_(D,P,B)(X/L^P) exceptional ranks.

Proof: retain the previous marker reduction and O(AK) pairs per m. Use frequency cutoff H=floor(L^J) with fixed J>P+D+5. Then uniformly k≤(2B+o(1))K, and the growing-k VK bound gives A exp(−c log A/k²) ≤ A L^(−c' /B²) for some absolute c'>0 (adjust harmless fixed factors by taking X sufficiently large). The bounded-k branch can use the previous classical derivative bound with any prescribed log-power saving, or count directly when the interval length is ≤A/L^(J+1). Choose B so c'/B²>J+3. Erdős–Turán then gives O(A/L^(J−1)) candidates per pair including the harmonic frequency sum. Summing ≤L^D multiplier choices and O(AK) pairs gives O(X/L^P) by the choices of J and B, with the old small-z sector negligible. No explicit numeric threshold B is asserted because the named uniform bilinear constant is not evaluated.

Consequently for every fixed D≥0 there exists γ_D>0 such that, on relative-density-one prime ranks r, simultaneously for all m≤(log r)^D, every owner of the indicated shape satisfies
    a < sqrt(Cr log₂(rm)/2) − γ_D (log r)^(3/2)/sqrt(loglog r).
Take P=3 and any γ_D with 4γ_D log2< B_0(D,3) after a strict margin (for r in a dyad, one may allow an exponent D+1 when bounding m). For a prescribed arbitrarily strong log-power error the gap constant may depend on P; it is not asserted that the same fixed positive endpoint constant gives every P. This is the precise small-constant endpoint improvement at the endpoint.


---

## Addendum: Polynomial-size odd coindex multipliers described by polynomial rank catalogues

2 January 2027. AI-assisted actual owner exclusion extending the uniform Vinogradov–Korobov marker result to polynomially large m, provided m is polynomially described in the rank rather than arbitrary. This is distinct from the earlier cardinality restriction on the numerical m values: a single fixed polynomial m(r) may have arbitrarily large fixed degree. No bound for an arbitrary unscreened descriptor or all squareowners.

Let L=log X, A=sqrt(X L), K≥1, S=L/K², and let a catalogue of Q(X) real polynomials M_i(T) be given, with fixed uniform parameters d_0,C_0,δ>0 such that:

* each M_i has degree ≤d_0−1 and positive leading coefficient c_i with |log c_i|≤C_0 L;
* all complex roots of R_i(T)=T M_i(T) have absolute value ≤X^(1−δ);
* for each actual rank r being tested, m=M_i(r) must be a positive integer. Descriptors that have no eligible integer rank are simply discarded.

Suppose K²=o(L/log L) and log Q=o(S). Fix integer C≥1, signed c≠0, κ>0 and B>0. For odd integers r∈[X,2X], consider actual primes p=1+r M_i(r)2^a, a≥κ A, p²|2^(Cr)+c≠0. Put j=floor(Cr/a), u=Cr−ja and the actual integer marker
    t=[c R_i(r)^j+(−1)^j 2^u(1−jp)]/p².
Then the number of ranks with a witness in the entire catalogue and |t|≤exp(BLK) satisfies
    O(X exp(−ω/2)),      ω=sqrt(S(1+log Q+log L)).
In particular it is O_P(X/L^P) for every fixed P. This includes all actual owners of shape p=1+r P(r)2^a for any fixed positive integer-valued polynomial P(r), with no restriction on its fixed degree.

Consequently the previous pure and multiplier-bank height gaps hold with a0(r)=sqrt(Cr log₂(r M_i(r))/2), simultaneously throughout such a descriptor catalogue. In particular at K=L^(1/2)/(log L)^(1/2+ε), Q≤exp((log L)^(1+ε)), on all but every log-power exceptional fraction the actual owners obey
    a < a0(r)−γ L^(3/2)/(log L)^(1/2+ε)
for every fixed γ>0. At K=sqrt(L/log L), Q≤L^D one obtains the same small-positive-constant endpoint γ_D L^(3/2)/sqrt(log L) as before. In the endpoint the marker constant can depend on the chosen error exponent P. These conclusions cover polynomial multipliers r^d, r²+r+1, any positive fixed integer-valued polynomial, and growing finite menus within the root/degree/leading constraints.

## 1. Exact marker and derivative structure

For each retained descriptor choose one eligible integer r_* where M_i(r_*)≥1. Since all roots of R_i are smaller than X by a fixed power, on the entire real interval [X,2X] the function R_i is positive (leading coefficient positive, conjugate roots paired, no real root in the interval). Factoring
    R_i(r)=c_i ∏_(ν=1)^d (r−ρ_ν),  1≤d≤d_0,
shows that its ratio at any two interval points is bounded above and below by fixed positive constants depending only on fixed data. Therefore M_i(r) is bounded below away from 0 on the interval because it is ≥1 at r_*. Also R_i(r)≤X^(C_0+d_0+o(1)). Thus log R_i(r)≍L uniformly. At actual integer ranks R_i(r)=rm with m≥1, so exact marker integrality and nonzero residue modulo r, and |t−c R_i(r)^j/p²|≪1/(am), follow exactly as in the peer-checked varying multiplier note. Since log R_i≍L we obtain a≍A, j≍X/A, uniformly. Under |t|≤exp(BLK), log|t|=o(A), hence
    |F_i(r)−z|≪1/A,   2a=(j−2)log₂R_i(r)+log₂|c|−log₂z+O(1/(Az)),
    z=|t|, F_i(r)=|c| R_i(r)^(j−2) 2^(−2a).
Absolute replacement error remains exponentially small by p=1+R_i(r)2^a. This is the true actual marker, not a relation imposed on an auxiliary model.

The key uniform derivative comparison is
    F_i^(l)(r)/F_i(r)
       = (d(j−2)/r)^l [1+O_d(l²/j+l X^−δ)],                      (1)
for 1≤l≤3k+1, k=O(K), uniformly over [X,2X]. To prove it, differentiate the product ∏(r−ρ_ν)^(j−2) by Leibniz. For integers l_ν≥0 summing to l, the ratio of its chosen derivative term to the undifferentiated product is
    ∏_(ν) (j−2)_(l_ν)/(r−ρ_ν)^(l_ν)
    = ((j−2)/r)^l [1+O(l²/j+l X^−δ)].
The falling factorial error follows from the product (1−a/(j−2)); the root denominator error follows from expanding (1−ρ_ν/r)^(-l_ν), with l X^-δ=o(1). This estimate is uniform even for complex roots, in absolute complex relative error. Sum the multinomial coefficients (sum d^l); the same bound for the relative error follows by the triangle inequality. The total derivative is real and positive for large X. Here j≫sqrt(X/L), k=o(sqrt L), so all errors tend uniformly to zero. In particular F_i'/F_i≍1/A, and the derivative scale of every order used in the Taylor estimate has the same form as the pure-coindex monomial case with d(j−2) in place of j−2.

## 2. Pair inventory and oscillation

Define
    g_(j,i)(r)=Cr−j(j−2)log₂R_i(r)/2.
Since R_i'/R_i=d/r(1+O(X^-δ)), its derivative is C+O(1/L), uniformly. The marker floor identity yields g_(j,i)(r)=O(AK); fixed (j,i) hence confines r to length O(AK), across which (j−2)log₂R_i/2 varies O(K). The z range adds O(LK) choices for a. With O(X/A) j values the count of eligible (j,a) pairs is O(AK) per descriptor. Fixed small z≤X^(1/8) gives the unchanged O(X^(5/8)/sqrt L) sector per descriptor (width O(A), boundedly many a, then length O(1/z) by F_i'/F_i≍1/A).

For fixed remaining j,a,i, restrict r to the same interval where X^(1/8)/2≤F_i(r)≤2exp(BLK) and floor(Cr/a)=j. It is an interval of length O(A) because F_i'>0. Over it F_i varies by bounded ratio. Formula (1) verifies every derivative and Taylor coefficient bound in the preceding unified VK result, with effective scale r0/[d(j−2)]≍A. More explicitly for frequency h≤exp ω and k=ceil(log(hF_i(r0))/log A), the coefficients α_l=hF_i^(l)(r)/l! satisfy
    log_A|α_l|=log_A(hF_i(r0))−l+O((1+l log(2l))/log A)
uniformly l≤3k, since the fixed d factor contributes O(l) to the logarithm. The remainder at degree 3k on shifts b c≤A^1/2 is again A^(-k/2-1/2+o(k)), by (1) and the comparable hF_i over the full interval. Thus the named Tao uniform bilinear theorem (Theorem 11 in 254A Notes 5, primary cited in the earlier proof) and bounded-order derivative branch give |Σ_I e(hF_i)|≪A exp(−c S) when interval length is not already O(A exp(−ω)). The proof is verbatim the unified multiplier estimate once (1) has been established, without needing infinitely many derivatives or allowing implicit constants depending on descriptor coefficients.

Erdős–Turán therefore counts O(A exp(−ω)) actual integers satisfying the real marker constraint, per pair. Multiplying by O(AK) pairs and Q descriptors yields O(X LK exp(log Q−ω))=O(X exp(−ω/2)). The summed small sectors are negligible because log Q=o(L). The endpoint variant likewise uses polynomial frequencies H=L^J, small enough B so that k≤(2B+o(1))sqrt(L/log L), and VK power of L exceeding J. All steps are uniform; fixed polynomial degrees may be as large as desired but the uniform d_0 is fixed within each application.

Finally log₂F_i≤O_c(1)+Cr log₂R_i(r)/a−2a. The exact pointwise marker bound gives a≤a0+O(1) for a0=sqrt(Cr log₂R_i(r)/2). If a≥a0−γ LK, the displayed upper bound is ≤(4γ+o(1))LK. Hence log z≤(4γ log2+o(1))LK, and the proven marker bound with B>4γ log2 gives the asserted gap, or choose smaller γ at the endpoint. No assertion about a generic unsupported m or fixed-shift squarefree infinitude follows.


---

## Addendum: Refined pointwise marker root and a genuine remainder gap for arbitrary odd multipliers

2 January 2027. AI-assisted short sharpening of the actual p=1+r m 2^a depth-two marker family. It improves the translation of the analytic marker counts to the correct refined pointwise ceiling, especially when the odd multiplier is large. It also gives a new unconditional floor-remainder restriction without a catalogue-count assumption.

Let C≥1 integral, c≠0 signed fixed, r odd, m odd positive, S=r m, n=Cr, p=1+S 2^a an actual prime with p²|2^n+c≠0. Write j=floor(n/a), u=n−ja, ε=(−1)^j, and genuine integer
    t=[c S^j+ε 2^u(1−jp)]/p².
We consider growing r and a→∞ (in particular the preceding near-maximal marker ranges), hence 2≤j<r for large r by size bound and a growing. Assume S odd for the new remainder law (the intended native coindex case).

## 1. Correct refined root

Put ℓ=log₂ S and define a_*(r,m)>0 by
    2 a_*² + 2 ℓ a_* = n ℓ,
    a_*=[sqrt(ℓ²+2 n ℓ)−ℓ]/2.
This is the refined leading pointwise ceiling, as opposed to the looser square-root A_0=sqrt(nℓ/2). The exact t is nonzero by reduction mod r, and
    |t−c S^j/p²| ≤ j 2^u/p ≤ j/(2S)≪1/a.
Thus for large r,a, |c| S^j/p²≥1/2, giving
    2a ≤ (j−2) ℓ+O_c(1) ≤ nℓ/a−2ℓ+O_c(1).
It follows a≤a_*+O_c(1) via the increasing quadratic or the function a↦2a+2ℓ−nℓ/a whose derivative is >2. When ℓ=o(n), we have a_*~sqrt(nℓ/2) and ℓ/a_*→0.

Now suppose a≥a_*−Δ, where Δ=o(a_*), ℓ=o(n), and the owner belongs to any previous marker theorem with negligible phase replacement (e.g. small multiplier or sparse subexponential multiplier catalogue). Then F=|c|S^(j−2)2^(−2a) satisfies
    log₂ F ≤ O_c(1)+nℓ/a−2ℓ−2a
              ≤ (4+o(1)) Δ+O_c(1).
The last step is the mean-value theorem, because at a_* the expression is zero and the magnitude of its derivative near a_* is nℓ/a²+2=4+o(1). Thus all polynomial, superpolynomial classical, and uniform Vinogradov–Korobov marker-quotient exclusions can be translated into the same stated additive height gaps RELATIVE TO a_*, rather than merely A_0. The hypotheses and counting exceptional sets of those marker theorems are unchanged: a_*~A_0 under their multiplier-height ranges, so any near-a_* candidate still meets the respective a≥κ scale. For large odd multipliers ℓ≫log r this is a stronger conclusion, since A_0−a_*≈ℓ/2 can dominate the previous log-rank gap.

In the small multiplier uniform VK endpoint, replace A_0 by this a_* in the stated L^{3/2}/sqrt(log L) gap. No new analytic estimate is required for this sharper translation.

## 2. Exact mod-S law and a lower bound on the floor remainder

Reduce the exact marker numerator modulo S (stronger than reduction modulo r):
    t ≡ ε(1−j) 2^u mod S.
Suppose equality as integers t=ε(1−j)2^u. Substitute it into the exact marker equation
    c S^j + ε 2^u (1−j−j S2^a)
            = t(1+2S2^a+S²2^(2a)).
Cancel the constant terms and divide by S, giving
    c S^(j−1) = ε j 2^(u+a) + 2t 2^a + t S 2^(2a).
Reduction modulo odd S now yields
    S | ε(2−j) 2^(u+a),   hence S|j−2.
If 3≤j<S+2 this is impossible. That range holds automatically in the near-maximal native marker ranges with log₂S=o(r), since there j≈sqrt(r/log₂S)→∞ and j<r≤S. More generally we impose it for this remainder conclusion. Consequently
    t−ε(1−j)2^u is a NONZERO multiple of S,
    |t| + (j−1)2^u ≥ S.                                    (1)
In particular if |t|≤S/2 then necessarily
    u ≥ log₂(S/[2(j−1)]).                                  (2)
This is an actual arithmetic constraint on the exponent's remainder modulo a, not a statistical marker-distribution bound.

Combine (2) with the earlier exact size marker. The approximation t=c S^j/p²+O(1/a), and |t|≥1, gives S^j/p²≥|t|/(2|c|) for large a. Since p>S2^a,
    (j−2)ℓ−2a ≥ log₂|t|−O_c(1).
Using ja=n−u now gives
    2a²+2ℓ a + a log₂|t| ≤ (n−u)ℓ + O_c(a),
so when |t|≤S/2,
    2a² + (2ℓ+log₂|t|)a
       ≤ nℓ − ℓ log₂(S/[2(j−1)]) + O_c(a).                (3)
This strengthens the pointwise marker ceiling in the small-quotient sector by an additional remainder-sensitive term. It uses neither size bounds on a catalogue nor a distribution theorem for m.

None of the inequalities excludes arbitrary unknown native W primes with unstructured coindex; the result sharpens only actual p=1+rm2^a contacts. No fixed-shift squarefree-infinitude claim.
