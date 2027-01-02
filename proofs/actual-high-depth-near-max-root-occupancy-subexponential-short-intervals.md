# Density-one exclusion of actual near-maximal higher-power divisors in every subexponential short interval

2 January 2027. Uses the uniform elementary Jacobi–Padé approximation lemma (Rodrigues formula, explicit rational denominators, exact consecutive-distinctness) established in the [companion proof](actual-higher-depth-subexponential-cofactor-gap-uniform-jacobi-pade.md). The conclusion is about literal integer rows, even with no fixed-base arithmetic. It excludes an actual high-depth near-maximal-root sector for almost every integer in EVERY interval of the specified length, rather than merely excluding pairs. This is not absence of square divisors or squarefree infinitude for a fixed shift.

## 1. Theorem

Let F→infinity, L=log F, and H=H(F) satisfy sqrt(L)=o(H), H=o(L). Fix integer e0≥3 and real ρ with
    e0/[2(e0−1)] < ρ < 1.
Let I be any interval of length Y=exp(ρH) contained in [(1−o(1))F,(1+o(1))F]; the asymptotic comparability may be uniform in I. Then the number of integer N∈I having ANY actual factorization
    N=A x^e,    e≥e0, x>1, 1≤A≤exp(H)
is o(Y), uniformly in the location of I. More quantitatively there exists a fixed ε0>0 depending on e0,ρ such that it is O(L^2 H exp((ρ−ε0)H)). In particular for e≥3 the threshold is ρ>3/4, for e≥4 it is ρ>2/3, and for large minimum depth the threshold tends to 1/2. All depths, including growing depths, are included. In actual root language this covers EVERY integer owner x with x≥(N/exp(H))^(1/e).

The result is local over arbitrary subexponential-length intervals, with no density exceptional set in their centers. It does not claim that any fixed c gives infinitely many clean values F+c along powers or factorials. The depth cutoff e0≥3 is essential to this proof.

## 2. Pair-spacing lemma for upper cofactor window and larger shifts

Choose fixed θ with
    1−ρ < θ < (e0−2)/(2(e0−1)).
Fix a small ε>0 with 0<ε<ρ, to be reduced below. Consider distinct N_1,N_2∈I admitting actual same-depth e≥e0 factorizations
    N_1=A x^e, N_2=B y^e,
    T≤A,B≤2T,  exp((ρ−ε)H)≤T≤exp(H).
Set H_T=log T, h=N_1−N_2. Then |h|≤Y. Put κ=ρ/(ρ−ε)−1; by choosing ε sufficiently small, κ is as small a positive fixed constant as desired. In particular
    |h|≤B^(1+κ).
We claim Q=|A−B|>T^θ for all sufficiently large F, uniformly in e,T.

Indeed x^e=N_1/A≥exp(L−H−O(1)), so for e≥3,
    x^(e−1)≥exp((2/3)(L−H−O(1)))≫Y.
If x=y, then h=(A−B)x^e, contradicting 0<|h|≤Y≪x^e. Likewise Q=0 with distinct roots implies |h|≥B x^(e−1)≫Y, impossible. Assume instead 0<Q≤T^θ and put z=(A−B)/B, τ=log Q/log B≤θ. Then 0<|z|≤exp(−(1−θ)H_T). The root-difference lower bound |y^e−x^e|≥x^(e−1) and exact row identity give B x^(e−1)≤Q x^e+|h|. Here |h|=o(B x^(e−1)) uniformly; thus x≥B/(2Q). Consequently
    λ=log x/log B ≥1−τ−O(1/H_T),
    λ≤(L+O(1))/(e H_T),    e=O(L/H_T).
Also H_T≫sqrt(L), H_T=o(L). For e=3 specifically, the lower x bound from literal x^3=N_1/A gives λ∼L/(3H_T)→infinity (A,B∈[T,2T]).

We apply the uniform approximation lemma: for every l≥1 the rational diagonal approximant R_l(z) to (1+z)^(1/e) has denominator at most B^l exp(O(l log(2e))), error at most |z|^(2l+1)/(1−|z|)^(l+1), and consecutive approximants are distinct for every nonzero real |z|≤1/2. All constants are absolute. Choose an integer l in the adapted admissible interval
    ((λ−1+τ+m)/(1−2τ), (e−1)λ−κ−m),                          (1)
for a small fixed margin m>0. We show it contains two consecutive positive integers.

If e≥4, put E=max(e0,4). Then θ<(E−2)/(2(E−1)), so the interval length increases in λ and, at the lower bound λ≥1−τ−O(1/H_T), is at least
    (E−1)(1−θ)−κ−m−m/(1−2θ)−o(1)>2
for sufficiently small κ,m, since (E−1)(1−θ)>E/2≥2. The error o(1) is uniform since e/H_T=O(L/H_T²)=o(1). The lower endpoint is positive because λ≥1−τ−o(1). If e=3 (only when e0=3), θ<1/4 and the interval length is at least
    (2−1/(1−2θ))λ−O_(θ,κ,m)(1)→infinity,
since λ→infinity. Again its lower endpoint is positive. Choose k as the first integer above the lower bound and l=k,k+1; both satisfy (1), with l=O_θ(λ+1). This proves the margin interval assertion uniformly.

The margins are exactly (1−2τ)l+1−τ−λ>m and (e−1)λ−κ−l>m. Using the uniform approximation bound and |z|≤exp(−(1−θ)H_T), the Padé error is O(exp(−mH_T)/(xB^l)). The actual ratio differs from (1+z)^(1/e) by O(|h|/(B x^e)), since its two root arguments tend to 1 uniformly. As |h|≤B^(1+κ), this too is O(exp(−mH_T)/(xB^l)). The rational denominator overhead exp(O(l log(2e))) is exp(o(H_T)) uniformly, because l=O_θ(L/(eH_T)+1) and e=O(L/H_T). Rational separation therefore forces y/x=R_l(z) for BOTH l=k and k+1, contradicting their exact distinctness. Thus Q>T^θ. Notice that this proof allows h>B. It relies on the original rows' immense actual root sizes and the upper cofactor window; hence the fixed σ>0 assumption of the broader pair theorem need not hold here.

## 3. Counting literal rows

Any e in the theorem is at most log(2F)/log2=O(L). At each fixed A,e, at most one integer N=A x^e lies in I, because the gap between distinct possible root powers times A is at least A x^(e−1)≫Y (for roots producing a value near F, x^e≥F/exp(H+O(1)) as above).

Thus rows with A≤exp((ρ−ε)H) number O(L exp((ρ−ε)H)). For the remaining A partition into multiplicative intervals [T,2T] starting at exp((ρ−ε)H), with O(H+1) windows. For each window and each fixed e, associate one actual A in that window to each row having such a factorization. Section 2 applies to every pair of DISTINCT physical rows, so these chosen A are pairwise spaced by more than T^θ. Hence the number of rows in that window and depth is ≤1+T^(1−θ) = O(exp((1−θ)H)). Summing over windows and all depths gives O(L(H+1) exp((1−θ)H)). Since 1−θ<ρ, choose ε0<min(ε,ρ−(1−θ)); both terms obey the stated bound with room to spare. The polynomial factor is negligible relative to exp(ε0H), since H≫sqrt(L). This yields the claimed relative-density-one local actual owner exclusion.

For example, for powers F=2^n take H=sqrt(n) log log n and ρ=0.8. In every shift interval of length exp(0.8 sqrt(n) log log n) near F, almost all literal N have NO third-or-higher-power divisor with cofactor at most exp(sqrt(n) log log n), regardless of how e and x vary. This is an unconditional, strongly subexponential local rarity statement. It says nothing about a distinguished single shift c in those intervals, and the e=2 sector remains outside this argument.
