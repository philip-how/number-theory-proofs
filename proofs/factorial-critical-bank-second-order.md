# Second-order harmonic capacity of an actual factorial owner bank

2026-12-30 11:39 UTC. New unconditional transfer separation and refined per-prime harmonic bound; conditional consequence for a hypothetical critical weighted bank. The latter strengthens its necessary growth beyond the first-order threshold, but does not exclude all critical or larger banks.

Fix integer e≥2, a finite menu of K distinct signed nonzero squarefree shifts c, and sufficiently large n0 so all actual p^e|n!+c, n≥n0, are physical p>n and p∤c, and each (p,n) has at most one label. Put u=log p, t=log u (p large). Consecutive labelled contacts have transfers P_h(n)=∏_{n<j≤n+h} j, cP_h(n)≡d modp^e where d is end label. All implied constants may depend on fixed menu and e. We use only standard Chebyshev upper π(z)≪z/log z and uniform short-interval upper π(v+L)−π(v)≪L/log L (Brun–Titchmarsh, e.g. Montgomery and Vaughan, The Large Sieve, Mathematika 20 (1973) 119–132, Theorem 2, https://doi.org/10.1112/S0025579300004708). No prime number theorem or unproved analytic input.

## 1. Strong separation of equal normalized factorial products

Uniformly for large t, assume positive starts n∈[N,2N], h-length blocks with h=u exp(O(log t)), h=o(N), log N≤3t+O(log t), and V=log(N/h)→∞. Suppose two disjoint integer blocks (n,n+h] and (m,m+k] have length ratio k/h bounded above and below by fixed constants, and equal normalized rational products cP_h(n)/d=c'P_k(m)/d' for fixed menu labels. Then for some fixed κ>0 independent of N,h,t (fixed length comparability bound),
  |m−n| > h exp(κ V) = h (N/h)^κ.                              (1)

Proof. The binomial coefficient B=binom(n+h,h) divides P_h(n) and has log B≥h log(n/h)≥hV. Every maximal prime power q^{v_q(B)}≤n+h≤3N by Legendre's formula: each power level contributes at most one, only levels q^a≤n+h. Choose sufficiently small fixed b>0. For q≤b hV, the contribution to log B is ≤π(bhV) log(3N)≪ b hV, since log(bhV)=t+O(log t), log N≤3t+O(log t), V≤3t+O(log t). Thus ≥hV/2 log mass comes from q>bhV, furnishing ≫hV/t distinct such primes. They exceed fixed menu label magnitudes and both block lengths for t large, since V→∞. Every one must divide the other product by equality of normalized ratios. Each has exactly one multiple in each block. Disjointness ensures the two multiples differ by a positive integer up to sign, whose absolute value differs from D=|m−n| by O(h). Therefore each q divides some positive integer D+z with |z|≪h. If D≤h exp(κ V), this gives q in an interval of length O(h/r) around D/r for some positive integer r≪exp(κ V)/V. For all those r, log(h/r)≥t/2 for small fixed κ (say κ<1/10) since log h=t+O(log t), V≤3t+O(log t). Brun–Titchmarsh counts their union by
  ≪ (h/t) Σ_{r≪exp(κ V)/V}1/r ≪ (h/t)(1+κ V).
As V→∞, choose κ sufficiently small to contradict the lower ≫hV/t. This proves (1). Constants can be chosen uniformly over any prescribed h/u between bounded powers of t and the stated length ratios; κ depends only on absolute comparison constants, not on the powers of t. In particular disjoint equal-normalized-product blocks of length between H0 and 2H0 within a start span L number ≪1+L/[H0 (N/H0)^κ], decreasing κ or multiplying constants if necessary.

## 2. Short band equality with logarithmic precision

Consider physical labelled contacts in an index window [N,X]⊂[N,2N]. Write s=log X, G=e u/s. Every consecutive gap h≥G−O(1/s), since the nonzero cP_h−d divisible by p^e has size ≤C X^h. A length band h/G∈[a,b] with a≥1/2, b≤2a, F=floor(aG) has all normalized transfer products literally equal if
  (b−1)e u + O(1) < log F!.                                    (2)
Indeed every P_h divisible by F!, each cP_h/d≡1 modp^e, so cross-multiplied integer differences divisible by p^e F! (coprime since p>endpoint≥h≥F). Their absolute values ≤C' X^{bG}, strictly less than p^e F! by (2); equality follows. This applies simultaneously across signed menu labels.

For ranges below we have G=u exp(O(log t)), s=t+O(t), log G=t−log s+log e, and define τ=(log G−2)/s. For a≥1−o(1), a≤O(t), Stirling (or elementary integral bound) gives log F!≥aG(log G−2)=τ a e u for all sufficiently large t uniformly. The slack of order G absorbs floor and the possibility log a slightly negative. Thus bands with b−1≤τ a−σ, where σe u→∞, satisfy (2).

## 3. Middle-window bound at second-order precision

Fix a sufficiently large absolute constant B0 (chosen below) and consider u t^{B0}≤N≤u³/t³. Take X=(1+t^(−2))N, L=X−N=N/t², s=log X and τ as above. Here 0<τ<1, 1−τ≫B0 log t/t, and put
  H=G/(1−τ)=e u/(s−log G+2).
Choose μ=t^(−2), σ=μ/4. Partition h/G from 1−μ/4 to (1−μ)/(1−τ) into consecutive bands by recurrence
  a_next = min(target, 1+τ a−σ).
The initial chosen lower value is below the true gap lower bound for large u. The recurrence approaches fixed point (1−σ)/(1−τ), larger than target. After J=O(log(1/μ)/(1−τ))=O(t) steps reaches target, and all successive ratios ≤2 for large t. If a ratio is slightly greater than 2 at the first band it can be split into two subbands (which retain the strict inequality (2)); a fixed bound 3 suffices throughout. Each band satisfies (2), so by §1 count of its disjoint gaps is ≪1+L/[G(N/H)^κ], since all h≥G/2 and h≤H, log h=t+O(log t), V≥log(N/H)→∞. The implied constant and κ fixed over the range. All bands together thus contribute O(J+J L/[G(N/H)^κ]).

The remaining gaps exceed (1−μ)H and number ≤L/((1−μ)H). Since J=O(t), H/G=O(t), N/H≫t^{B0} (indeed ≫t^{B0} log t), choose B0>10/κ+10. Then J(H/G)(N/H)^(−κ)=O(t^(−3)), and JH/L=O(t³ t^(−B0))=O(t^(−3)); also H/L=O(t^(−3)). Adding one endpoint gives the following uniform actual contact bound:
  #contacts in [N,X] ≤ (1+O(t^(−2))) L/H
                     = (1+O(t^(−2))) L (s−t+log s+2−log e)/(e u). (3)
All starts are ≥N, products contained in the index window, p>all contact endpoints; the window itself is far below p as u→∞. This derivation permits N to vary with p anywhere in the displayed range.

## 4. Low harmonic strip is negligible at second-order scale

We claim total harmonic mass of contacts n≤u t^{B0} is o(t log t/u). First n≥c_e u/t for any sufficiently large p: if n smaller then log|n!+c|≤n log n+O(1)<e u. Fix arbitrary 0<ε<1/2. Between c_e u/t and u/t^{1−ε}, use dyadic windows [N,2N]. The elementary gap lower bound G−O(1/s) gives count O(1+N t/u), hence harmonic O(1/N+t/u) per window. Number windows O(1+ε log t) and geometric 1/N sum O(t/u), total O(ε t log t/u)+O(t/u) with absolute constant independent of ε.

For dyadic windows u/t^{1−ε}≤N≤u t^{B0}, X=2N, s=log X, G=e u/s and τ=(log G−2)/s. We need only show count o(N/G), uniformly for fixed ε,B0. Put S=t^{ε/2}; possible short gaps from h/G≥1−o(1) to S can be partitioned into successive bands of step 1/2, starting a=1−t^(−2) (last shortened). For all a≤S, (1−τ)a=O_{B0}(t^{ε/2}log t/t)=o(1), even if 1−τ is negative. Hence b−1=a−1/2≤τ a−1/4 eventually. Band equality (2) holds. Each band h≈aG satisfies h≤SG, log(N/h)≥(ε/2)log t−O(1), since N/G≫t^ε; and log h=t+O(log t). By §1 count per band ≪1+N/[aG (N/(SG))^κ]. Summing the O(S) bands gives
  O(S+(N/G)t^(−κε/2) log t) = o(N/G),
because N/G≫t^ε and ε fixed. Longer gaps contribute ≤N/(SG)=o(N/G); one endpoint negligible. Uniformly in these windows, harmonic mass o(t/u). There are O_{ε,B0}(log t) windows; sum o(t log t/u). At cutoff boundaries containing windows may extend by factor2, which changes only constant factors in the displayed ranges. We may also explicitly use the crude bound in the first dyad intersecting either boundary, costing O(t/u). Combining both estimates and then sending ε→0 proves the claim. Constants in the first estimate independent of ε suffice; no quantitative choice ε(t) is needed.

## 5. Uniform harmonic capacity and its full-bank correction

For any p, physical labelled contact count n≤Y is O(Y^(2/3)) with constant depending only on menu. Indeed split consecutive gaps at H0=Y^(1/3). Long count ≤Y/H0. For fixed h≤H0 and label pair (c,d), polynomial cP_h(Z)−d over F_p has degree h (unit leading coefficient), so at most h distinct roots n<p. Thus short count O(K² H0²). This proof doesn't require h<p for the polynomial degree bound, though actual gaps always <p. Consequently harmonic mass of all contacts n≥Y is O(Y^(−1/3)) by dyadic summation, in particular O(t/u) for Y=u³/t³.

Put x=log X_global. Let H_p(x)=sum_{n≤exp x, c : physical p^e owner}1/n. Partition [u t^{B0},u³/t³] into windows with common ratio 1+t^(−2) and possible last partial window. Using (3) and upper weights 1/N, the relative difference (r−1)/log r−1=O(t^(−2)), and log X minus log N=O(t^(−2)), the middle harmonic sum truncated at any x is bounded by the integral
  (1/(e u)) ∫_{t+B0 log t}^{min(x,3t−3log t)} (s−t+log s+2−log e) ds + O(t/u), (4)
with integral zero when upper<lower. For endpoints bound the containing complete window; O(t^(-2) * t/u)=O(1/(t u)), including a window extending slightly past upper endpoint (or choose last window starts within range and apply (3)). There are O(t³) windows; (3) relative errors and Riemann sum errors together O(t/u) or smaller, uniformly x. Add low strip o(t log t/u) and high strip O(t/u) above. In particular:

* Uniformly for all x, with v=min(x,3t),
  H_p(x) ≤ ((v−t)_+)²/(2 e u) + O(t log t/u).                    (5)
For x<t, middle absent and low bound applies.
* For x≥3t, the full middle integral has leading quadratic
  ((2t−3log t)²−(B0 log t)²)/2 = 2t²−6t log t+O((log t)²),
and its log s term integral equals 2t log t+O(t+(log t)²), since s/t∈[1+o(1),3+o(1)]. Thus
  H_p(x) ≤ [2t²−(4−o(1))t log t]/(e u)                         (6)
uniformly for x≥3t. The low strip is o(t log t/u), so it cannot absorb the negative coefficient. This also bounds total harmonic mass without truncation.

## 6. Necessary second-order overshoot of a critical weighted bank

Let W be the actual union owner bank, w_p=t²/u and B(T)=sum_{p∈W,0<t≤T}w_p. Assume all K shifts eventually non-e-free and limsup B(T)/T=C=Ke/(2−log3). By the previously audited first-order critical rigidity, B(T)/T tends to C.

For x→∞ all owners of indices ≤exp x have t≤x+log x+O(1), since e log p≤log(exp x)!+O(1)≤x exp x+O(1). The finitely many primes of bounded t contribute O(1) harmonic mass. Sum (5) over t∈(x/3,x+log x+O(1)] and (6) over t≤x/3. Write F_x(t)=(min(x/t,3)−1)_+². The first-order term is exactly (1/(2e))∫_0^x F_x(t)dB(t). Partial-range errors are O(log x) because (log t)/t=O(log x/x), B(x+log x+O(1))=O(x). Full-range negative correction is
  −(4/e+o(1)) Σ_{p∈W,0<t≤x/3} w_p (log t)/t
  = −(2C/e+o(1)) (log x)^2.
Here ignore bounded t; Abel summation with B(T)=CT+o(T) gives weighted sum (C/2+o(1))log² x, and uniform o(1) in (6) sums to o(log² x). Hence eventual coverage gives the sharpened inequality
  K x−O(1) ≤ (1/(2e))∫_0^x F_x(t)dB(t) − (2C/e+o(1))log² x.    (7)

The Lebesgue part B(t)=Ct contributes Kx to (7), since ∫_0^x F_x=2(2−log3)x. Let E(t)=B(t)−Ct. Integration by parts, F_x constant4 for t≤x/3 and zero at x, gives remainder integral ∫_{x/3}^x E(t)(−F'_x(t))dt (boundary at 0 vanishes B(0)=0, F_x bounded). This is a positive averaging kernel on E with total mass 4. Therefore (7) implies
  sup_{x/3≤t≤x} E(t) ≥ (C−o(1)) log² x.
In particular
  limsup_{T→∞} [B(T)−CT]/log² T ≥ C.                            (8)
This rules out critical actual banks with B(T)=CT+o(log² T), or even limsup normalized excess <C. More strongly every sufficiently large interval [x/3,x] must contain such a positive overshoot (using log T/log x→1 uniformly there). It does NOT rule out critical banks whose sublinear excess is larger than this, or establish the required bank upper bound from actual arithmetic. No resolution of the fixed-shift squarefree-infinitude problem is claimed.


## 7. Uniform O(t/u) low bound, sharpening the error

One may replace the little-oh estimate of §4 by O(t/u), as follows. The proof of §1 actually holds uniformly when V≥V0 for a sufficiently large fixed constant V0: choose V0 so the q cutoff bhV exceeds both comparable block lengths and the additive O(1) in the harmonic multiplier sum is absorbed by the chosen small constant times V. All other estimates are uniform for these V and large t. In §4 use dyadic windows [N,2N] from N≈c_e u/t to N≈u t^{B0}; put G=e u/log(2N), τ=(log G−2)/log(2N), d=log(N/G). This d starts bounded below and increases by log2+O(1/t) at each step, ending O_{B0}(log t). When d is below a fixed large constant D0, the crude gap bound costs O(t/u) per window (since N/G bounded below), and there are only O(1) such windows.

For d≥D0 instead of fixed S=t^{ε/2}, put S=min(exp(d/2),sqrt t). Partition h/G from 1−t^(−2) to S into fixed steps 1/2. As |1−τ|=O_{B0}(log t/t), all bands obey (2) with slack ≥1/4 for large t. Their lengths h satisfy log(N/h)≥d−log S≥d/2≥V0, upon choosing D0≥2V0; thus §1 applies uniformly. Sum over the O(S) bands: each contributes ≪1+N/[aG (N/(SG))^κ], where a is band lower endpoint, yielding
  short count ≪ S+(N/G)(1+log S) exp(−κ d/2).
Long gaps count ≤N/(GS). Add one endpoint and divide by N/G=exp(d). Since S≤exp(d/2), log S≤d/2, and 1/S ≤ exp(−d/2)+t^(−1/2)*1_{d>log t}, the relative bound is
  O((1+d)exp(−κ' d)+t^(−1/2)*1_{d>log t})
for fixed κ'>0. Multiplying by G^(−1)≍t/u bounds harmonic mass per window. The decaying terms sum O(1) because d increments bounded below by positive constant, and the remaining t^(−1/2) terms across O(log t) windows are o(1). Thus the entire low strip is O(t/u), as claimed.

Replacing §4 by this stronger estimate yields (6) with explicit numerator 2t²−4t log t+O(t), because all other errors in (4)–(6) are already O(t/u) (and (log t)²≪t). The uniform truncated bound (5) remains unchanged. Summed full-range error O(Σ_{t≤x/3}w_p/t)=O(log x) when B(T)=O(T). Hence (7) holds in the more informative form
  Kx−O(1) ≤ (1/(2e))∫_0^x F_x(t)dB(t) − (4/e)∑_{p∈W, t0≤t≤x/3} w_p(log t)/t + O(log x)
for any fixed sufficiently large t0 (omitting bounded primes changes O(1)). Under first-order criticality B(T)=CT+o(T), this still gives exactly (8); no rate of the latter convergence is assumed.

In the fixed-V extension used in §7, the hypothesis h=o(N) can in particular be relaxed to h/N≤exp(−V0), rather than tending to zero: the proof uses only n+h≤3N, q>bhV larger than both comparable lengths, and log(h/r)≥t/2. All hold for sufficiently large fixed V0.


## 8. Finite natural-density inventory: the matching second-order term

Let X be a large row cutoff, x=log X, and S any collection of bad labelled rows n0≤n≤X in the fixed menu. Select any finite bank of distinct physical actual p^e owners covering S (every selected owner need only own some eligible row; completeness unnecessary). Denote V_X(u) its count with log p≤u, U=log(X!+max|c|)/e and u0=X^(1/3) x. Discard primes log p>U since they cannot own an eligible row. Define
  A_X = sup_{u0≤u≤U} V_X(u) (log u)²/u .
Then uniformly in all such finite banks,
  |S|/X ≤ (A_X/e)[2−log3 −4 log x/x + O(1/x)].                 (9)
In particular if all K labels eventually fail e-power-freeness and A_X is computed from any actual covering subbank at each cutoff, writing A0=Ke/(2−log3),
  A_X ≥ A0 [1+(4/(2−log3)) log x/x − O(1/x)].                 (10)
The constants are uniform for fixed menu and e; no boundedness hypothesis on A_X needed.

Proof. Write t0=log u0=x/3+log x, tU=log U=x+log x−log e+O(1/x) (the weaker +O(1) suffices), and W_X(t)=V_X(exp t). By definition,
  W_X(t) ≤ A_X exp t/t²    for t0≤t≤tU.
Owners below or at u0 each have at most O(X^(2/3)) labelled contacts by §5's root bound. Their total count divided by X is O(V_X(u0) X^(−1/3))=O(A_X/x).

Fix D>B0+4 where B0 as §3 and also sufficiently large to absorb the constants there. Main range t0≤t≤t1=x−D log x. Here u t^{B0}≪X, and X≤u³/t³ for all sufficiently large x: at minimal t0 the ratio u³/(t³ X)=x³/t0³→27, increasing thereafter. By §7 low strip n≤ut^{B0} has harmonic mass O(t/u), hence raw count O(t^{B0+1})=O(X/u) since X/u≥x^D. Above this cutoff sum (3) over geometric windows of ratio 1+t^(−2) up to X, and bound the last partial window by a complete one. Since the numerator s−t+log s+O(1) is increasing, total length ≤X(1+O(t^(−2))) and t≈x, this gives uniform per-p raw count
  M_p(X)/X ≤ (x−t+log x+O(1))/(e u).                            (11)
Indeed the relative O(t^(−2)) error in (3) contributes O(1/u) or smaller after division by X. All windows start within §3's allowed range; their upper endpoints may exceed X by the stated tiny factor.

For upper strip t1≤t≤tU, put G_X=eu/x and d=log(X/G_X)=x−t+log x−log e. Here d lies between a fixed negative constant and O_D(log x), t≈x, and X≤u t^{D+1}. The proof of §7, with D+2 in place of B0 (which only changes fixed constants), applies to all dyadic windows up to X. For a window [N,2N], d_N=log(N/G_N), G_N=eu/log(2N), and the same counted estimate gives
  #in window ≪ exp d_N [ (1+(d_N)_+) exp(−κ' (d_N)_+) + t^(−1/2) ],
including the finitely many initial windows of bounded d_N via the crude bound (all d_N start bounded below). The d_N increase by log2+O(1/t), final d_N=d+O(1), and κ' may be diminished to <1/2. A geometric sum then shows
  M_p(X)/X ≪ (x/u)[exp(−κ'' d_+) + x^(−1/2)]                   (12)
for some fixed 0<κ''<κ', absorbing the polynomial factor in d; the sum of exp(d_N) times the decaying factor is dominated by the last term since exponent 1−κ' is positive. This is uniform throughout upper strip.

To sum (12), the weight f(t)=x exp(−t) exp(−κ''(x−t+log x−log e)_+) is nonincreasing, with |f'|≤f away from its possible single corner. Stieltjes partial summation and W_X(t) envelope bound the sum by
  O(f(tU) W_X(tU) + ∫_{t1}^{tU}f(t)W_X(t)dt)
  ≪ (A_X/x)[1+∫_{t1}^{tU}exp(−κ'' d_+)dt] = O(A_X/x),
since d decreases at unit speed to a bounded lower endpoint. The x^(1/2) exp(−t) weight for the second term similarly contributes O(A_X log x/x^(3/2))=O(A_X/x). Thus upper strip is negligible at log x/x correction scale.

Finally (11) has positive decreasing envelope f_1(t)=(x−t+log x+C) exp(−t)/e with fixed sufficiently large C. Partial summation using W_X envelope gives main sum ≤f_1(t1)W_X(t1)+
  (A_X/e) ∫_{t0}^{t1} (x−t+log x+C+1)/t² dt.
Lower boundary term can be discarded as nonpositive, endpoint atoms handled by half-open choices; upper boundary is O(A_X log x/x²). Extend integral to x (integrand positive). Compute
  ∫_{t0}^{x}(x−t)/t² dt = x/t0−1+log(t0/x)
                         =2−log3−6 log x/x+O((log x)²/x²),
  ∫_{t0}^{x} (log x+C+1)/t² dt = 2 log x/x+O(1/x).
Adding low and upper strips O(A_X/x), counting incidences bounds |S|, proving (9). Since eventual coverage gives |S|=KX−O(1) if all such rows selected, (10) follows.

For the full actual bank W (not a chosen finite subbank), let V(u)=#{p∈W:log p≤u} and A(t)=V(exp t)t²/exp t. Suppose limsup A(t)=A0=Ke/(2−log3) and all K shifts eventually fail e-power-freeness. Then necessarily
  limsup_{t→∞} [(A(t)−A0) t/log t] ≥ 2 A0.                      (13)
Proof by contradiction. Otherwise take a fixed real L<2A0 above this limsup. At all large t, V(exp t)≤exp t/t² [A0+L log t/t] (positive bracket). All relevant t≥t0→∞; low and upper strip estimates use a bounded A_X, hence O(1/x). In the main partial summation retain this more precise envelope. The A0 component gives [A0(2−log3)−4A0 log x/x+O(1/x)]/e as just proved. The envelope correction L log t/t in the integral contributes
  (L/e) ∫_{t0}^{t1} (x−t+log x+C+1)(log t)/t³ dt
   = (2L/e+o(1)) log x/x,
because the term x−t dominates, t=α x, α∈[1/3+o(1),1−o(1)], and ∫_{1/3}^1(1−α)/α³ dα=2. Its endpoint term is smaller, and signs cause no problem since the combined envelope is positive and multiplies the nonnegative −f'_1. Then total bad labelled row count divided by X ≤K−(4A0−2L+o(1))log x/(e x), contradicting K−O(1/X). This proves (13), another second-order necessary overshoot at the natural-density threshold. No first-order upper bound on the actual full bank is established.


---

# Negative second-order correction in the irregular weighted factorial support criterion

2026-12-30 12:38 UTC. Short consequence of independently checked refined second-order transfer capacity. Improves the earlier positive-error weighted criterion in factorial-prime-support-common-factorial.md, not a new first-order support bound.

Fix e≥2 and a finite menu of K distinct signed nonzero squarefree shifts. Physical depth-e owners p>n as usual; labels unique per (p,n) for sufficiently large n. Write u=logp,t=logu, D=2−log3. For a prime p put
  W_p=Σ_{physical (n,c): p^e|n!+c}1/(n log n).
Then uniformly as p→∞,
  e u W_p ≤ D t−D log t+O_{C,e}(1).                            (1)

Proof. Use the established local bound from factorial-critical-bank-second-order.md §3: fix sufficiently large B0, for u t^{B0}≤N≤u³/t³ and window X=(1+t^(−2))N, s=log X, L=X−N,
  #contacts ≤ (1+O(t^(−2))) L (s−t+log s+O(1))/(eu).
That note §7 bounds all low harmonic mass Σ1/n for n≤ut^{B0} by O(t/u); first possible n≫u/t gives log n≈t, so low W_p=O(1/u). High harmonic tail above u³/t³ is O(t/u) by root count; as log n≥3t−3log t this gives high W_p=O(1/u). For middle windows, multiply local count by 1/(N log N), sum geometric ratio 1+t^(−2), last partial by containing window, as in prior note §5. The factor (r−1)/logr=1+O(t^(−2)) and relative errors contribute O(1/u) (or less), endpoint variation logX−logN=O(t^(−2)) negligible. Thus
  e u W_p ≤ ∫_{t+B0 log t}^{3t−3log t} [1−t/s + (log s+O(1))/s] ds + O(1).
Extend lower limit to t with error O((log t)²/t)=o(1) for first term and similarly O((logt)²/t) for logarithmic term. Upper cutoff removes 3logt*(1−1/3)+O((logt)²/t)=2logt+o(1) from first term integrated up to 3t, whose integral is D t. Log term integral from t to3t equals (log3) logt+O(1), and upper omission O((logt)²/t)=o(1). Combine to obtain (1). Constants fixed menu,e, no first-order bank assumptions.

Let W be actual depth-e owner bank. For T>2 define
  S_1(T)=Σ_{p∈W,2<t≤T} t/u,
  S_2(T)=Σ_{p∈W,2<t≤T} (log t)/u,
  S_0(T)=Σ_{p∈W,2<t≤T} 1/u.
If all K labels eventually non-e-free, then for a suitable fixed C_* and sufficiently large T,
  S_1(T)−S_2(T)+C_* S_0(T) ≥ (eK/D) log T−O_{C,e}(1).           (2)
Indeed choose row cutoff X=floor(exp(T)/(2T)) (or any sufficiently small fixed multiplier). Then every owner of rows n≤X satisfies e log p≤log(X!+max|c|)≤ X log X+O(1)<exp T, so t≤T. Eventual coverage gives total bad labelled harmonic-log weight K loglog X+O(1)=K log T+O(1). Sum (1) over these actual primes with finite small-prime contributions O(1), proving (2).

Consequences:
* If S_2(T) diverges, then S_0(T)=o(S_2(T)) by splitting primes at any large fixed t (since log t→∞). Thus if all K shifts eventually fail, necessarily
    S_1(T)−(eK/D)log T ≥ (1−o(1)) S_2(T).
  In particular any support along a subsequence with S_2(T)→∞ and liminf of normalized excess [S_1−(eK/D)logT]/S_2 <1 contradicts eventual failure for at least one fixed menu shift.
* If S_2 is finite (then S_0 finite), divergence to +∞ of (eK/D)logT−S_1 along any subsequence again forces at least one fixed shift to have infinitely many e-free rows, as in prior criterion.
* Compared to prior positive correction +(log3)logt in the per-prime weighted bound, (1) reverses its sign; an unbounded second weight now requires a positive extra first weight rather than allowing a growing deficit. This is applicable to irregular actual banks without an envelope B(T)=O(T). Under such an envelope S_2 and S_0 are finite, and (2) is a bounded-error refinement, different from the stronger second-order overshoot theorem for B itself.

No estimate proving that the actual support violates (2), and no fixed-shift squarefree infinitude theorem established.

Research note prepared with AI assistance and independently checked. The unconditional capacity bounds and conditional second-order obstructions are partial results, not a resolution of Erdős #1102.
