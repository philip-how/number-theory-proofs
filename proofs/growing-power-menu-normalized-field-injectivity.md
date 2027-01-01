# Global normalized field separation for genuinely growing coprime power menus

1 January 2027. This extends the [earlier finite-menu cross-shift normalized-field theorem](prime-power-base-cross-shift-normalized-field-separation.md), using a logarithmic form in fixed rational generators and a small rational exponent ratio to exclude the moving-color determinant exception. It also supersedes the small-kernel cutoff of the recent dyadic and signed growing-menu regulator collision notes (as a multiplicity theorem, not as a regulator bound). For fixed shifts, the [earlier 16 December pointwise square-kernel theorem](shifted-powers-pointwise-square-kernel.md) and [31 December exact injectivity](shifted-power-eventual-kernel-injectivity.md) already give stronger bounds than the new 1 January elementary regulator approach in prime-power bases.

Fix coprime integers a≥2,C>1 with a either odd or a power of 2. Fix σ=±1 and κ>0 with κ log C<log a. For every label (n,u), n sufficiently large, 1≤u≤κ n, write
    A=a^n, c=σ C^u, A+c=D y²
with D squarefree positive. Let K=Q(sqrt(cD)), the normalized quadratic (possibly rational) field. Put s=ω(a).
**Theorem.** If two sufficiently large labels have the same K and their base-prime orientations (defined below) agree up to simultaneous conjugation, then the labels are identical. Therefore at most 2^(s−1) such labels of a fixed sign yield any given normalized field, including K=Q. For a=2^e this gives exact global normalized-field injectivity, with no upper bound on the ratio of the larger exponent to the smaller; still holds across moving shifts of linear exponent size. Since ordinary kernel D and u parity fix K, each D occurs at most 2^s times across the whole infinite actual menu; if C is a square the parity factor can be dropped. In particular for a=2, C=3, each ordinary D occurs at most once per parity of u, without a height cutoff or parity restriction on n. On a linear menu X<n≤2X, U=⌊κX⌋ and 1≤u≤U, density-one labels have D>T for every T=o(X²); for prime-row labels every T=o(X²/log X). These count claims do not imply any fixed shift has squarefree values.

## 1. Exact normalized S-units

Use the normalized element of the published finite-menu proof
    V=(A+2c+2y sqrt(cD))/A,    V V* =1,    V+V^(-1)=2+4c/A.
The radical sign chooses the positive real square root if c>0 or positive imaginary if c<0. For K quadratic * is conjugation; if K=Q the inverse identity still holds. Numerators of V and V^-1 are integral algebraic numbers and denominator a^n, so both are integral outside base primes. Their heights h(V)≪_{a,C,κ} n. Indeed conjugate archimedean absolute values bounded uniformly since |c|/A≤exp(−δ n), δ=log a−κlog C>0, and finite denominators divide A. The exact small logarithm L (chosen continuous near 1) is
    L=2 asinh(w) (σ=+1), or 2i arcsin(w) (σ=−1), where w=sqrt(C^u/a^n).
Both lie on a common positive real or positive imaginary ray, |L|∼2w, with c1 exp(−n log a/2)≤|L|≤c2 exp(−δ n/2). No uniform finite-color assumption is needed.

At ℓ|a, using gcd(a,C)=1, the trace valuation is v_ℓ(4)−n v_ℓ(a)<0. For quadratic K norm one implies zero valuation at any inert/ramified prime, contradictory to the trace; thus ℓ splits, and at the two conjugate primes the opposite valuations have magnitude n v_ℓ(a)−v_ℓ(4). Orient by the positive valuation. If a odd these magnitudes are e_ℓ n; take r_n=n, J the product of ratios of oriented prime ideals to their conjugates to exponent e_ℓ=v_ℓ(a). If a=2^e use r_n=en−2 and J just the oriented ideal ratio. Then (V)=J^{r_n}, with r_n increasing, r_n≈n. These are exact fractional ideals. When K=Q, ordinary rational valuations of V have same magnitudes and signs, by trace identity, and J can instead mean the rational fractional principal ideal with those signed powers. There are at most 2^s orientations paired by simultaneous reversal.

Suppose labels (n,u),(m,v) with m≥n large have common K and orientations up to reversal. Choose ζ=±1 to align, so W=V_m^{ζ r_n}/V_n^{r_m} is a global unit. Its logarithm on chosen ray is F=ζ r_n L_m−r_m L_n and exponentiates to W. Always |F|≪m exp(−δ n/2). For K=Q, W positive rational unit 1, so F=0 automatically. For quadratic K use the same weighted logarithmic form argument as the published fixed-shift/finite-menu field-separation theorem, explicitly checked below.

## 2. F=0 even when m/n is unbounded

Real case: W totally positive unit, F=jR (possibly take fundamental totally positive, R comparable to regulator and bounded below absolutely). If F≠0 then j≠0 and m/R≫exp(δ n/2); |j|≪(m/R)exp(−δ n/2). Rearranged nonzero real form
    ζ r_n L_m=r_m L_n+jR
has magnitude O(n exp(−δ m/2)). Apply weighted Matveev Corollary 2.3 as in the earlier prime-power cross-shift theorem, with algebraic numbers V_n and the fundamental totally positive unit, height parameters O(n), O(R) respectively, last unit parameter O(R). Weighted B≤C(1+mn/R). Thus m≪n R log(2+mn/R) after absorbing log n and constants. Set q=m/R; q≪n log(2+nq) implies q≪n log(2n) by the standard logarithm inversion. This contradicts q≫exp(δ n/2) uniformly for n large.

Imaginary case: W root of unity of order dividing w0∈{2,4,6}. If F≠0 then F=2πi j/w0, j≠0, m≫exp(δ n/2) and |j|≪m exp(−δ n/2). Rearrange nonzero complex form
    ζ w0 r_n L_m=w0 r_m L_n+2j log(−1).
Complex Matveev Cor.2.3 with height parameters O(n),π, coefficients O(m) gives m≪n log(2m), hence m≪n log(2n), contradiction. See the previous fixed finite menu proof for the exact primary citation: E.M. Matveev, Izv. Math. 64:6 (2000), 1217–1269, equation (1.3), Cor.2.3, DOI 10.1070/IM2000v064n06ABEH000314. This argument uses only the uniform height and shrinking logarithm bounds above, so arbitrary moving colors within the indicated range are allowed.

Thus F=0. Since L_i lie on the same positive ray, ζ=+1 and |L_m|/|L_n|=r_m/r_n≥1. Comparing uniform upper bound on |L_m| with lower bound on |L_n| shows m=O_{a,C,κ}(n). The global unbounded-exponent case has therefore reduced to comparable exponents.

## 3. Moving-color equality is impossible for distinct labels

Write t_n=C^u/a^n and t_m=C^v/a^m. From |L|=2 sqrt(t)(1+O(t)), F=0 yields
    Λ=(v−u)log C−(m−n)log a−2 log(r_m/r_n)=O(exp(−δ n)).
This real form has fixed positive rational generators a,C and the positive rational r_m/r_n of height O(log n); coefficients O(n) and 2. If Λ≠0, Matveev (or Bugeaud Theorem 2.1 as used in the recent regulator notes) gives log|Λ|≥−O_{a,C,κ}(log²(2n)): degree 1, at most three logarithms, fixed heights log a,log C, last height O(log n) and usual coefficient parameter O(n); omit factors with zero coefficient or ratio1. This is incompatible with exp(−δ n) for n large. Therefore Λ=0 exactly and sqrt(t_m/t_n)=r_m/r_n.

Now F=0 also says h(sqrt(t_m))/h(sqrt(t_n))=r_m/r_n, where h(x)=asinh x or arcsin x for the fixed sign. Combining gives
    h(sqrt(t_m))/sqrt(t_m)=h(sqrt(t_n))/sqrt(t_n).
The first function asinh(x)/x is strictly decreasing x>0 (average of the strictly decreasing integrand (1+x²)^−1/2), the second arcsin(x)/x strictly increasing on (0,1) (average of strictly increasing integrand (1−x²)^−1/2). Hence t_m=t_n. Then r_m=r_n, implying m=n; original t equality implies v=u. This handles also m=n, distinct colors, and the degenerate rational field, without a small-kernel assumption.

## 4. Multiplicity and scope

One normalized field has at most one label per base-prime orientation modulo simultaneous reversal, at most 2^(s−1) labels. For fixed D, K=Q(sqrt(σ C^u D)) depends at most on parity of u, giving bound 2^s on ordinary D. If C is a square, only one possibility. For a=2, all normalized fields across the fixed-sign actual menu are disjoint; all ordinary kernels across a fixed u parity are likewise distinct. Counting positive integers D≤T now bounds the total count of such labels by O_a(T). For U=⌊κ X⌋ the total label count is ≍X², prime-row label count ≍X²/log X. This gives the stated density-one improvements without limiting the regulator or prime heights. It also implies no low-kernel support concentration beyond earlier fixed-shift results, but remains only a multi-color kernel multiplicity theorem, not ordinary square-owner rarity or squarefree infinitude. The genuinely moving-color step is §3, replacing the finite-menu limit argument. 
