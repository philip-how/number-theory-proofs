# Variable actual power depth: effective weighted cofactor lower bound in fixed imaginary norm fields

2 January 2027. AI-assisted proof note. Actual arithmetic restriction, not a fixed-shift squarefree-infinitude theorem. Unlike fixed-depth coordinate cones or radical bounds this allows arbitrarily large e and arbitrary actual integer power divisor A^e, and measures the entire complementary cofactor M rather than rad(N).

## 1. Statement and exact norm decomposition

Fix integers b≥2,c>0. For all sufficiently large n let N=b^n+c. Suppose
    N=A^e M,  A≥2, e≥2, gcd(A,2bc)=1,
with A an arbitrary integer (not necessarily prime); M may share its prime factors. Then there is an effective constant C depending only on b,c such that
    e ≤ C (1+log M)(1+log(1+min(log A,log M))).          (1)
More precise unsolved inequality (useful for actual finite parameters):
    e ≤ C (1+log M)
          log(2+e min(1,(1+log A)/(1+log M))).           (2)
In particular log(2M) ≫ e/(1+log log(3A)), and also log(2M) ≫ e/(1+log e). This excludes sufficiently large variable-depth power divisors with too small actual cofactor. For fixed A the lower bound is exponential in e; for bounded M it gives an effective uniform bound on e independent of A. For fixed e=2 this is not better than the existing top-end parity-kernel results. Here the restriction gcd(A,2bc)=1 only removes fixed base/shift primes and the possible 2 factor; all genuine high odd owner primes satisfy it.

Set δ=1 for n even and b for n odd, x=b^ceil(n/2), B=√(−δ c), K=Q(B) (imaginary quadratic, depending on parity and fixed b,c). Let E be its fixed class exponent, β=(x+B)/(x−B). Then Norm(x+B)=δN and β has all archimedean absolute values one. For each prime q∤2bc dividing N precisely one oriented prime Q divides x+B (because q split and 2B a unit); choose its generator π_q of Q^E and anti ratio θ_q=π_q/barπ_q. Thus β^E has exact anti divisor E times the signed original ideal exponents.

Let θ_A be product θ_q^{v_q(A)} over q|A in their original orientations. It has anti divisor with positive norm exponent E log A on one prime over each q and negative at its conjugate; h(θ_A)=E log A/2. Write
    β^E = θ_A^e γ.
Then γ∈K, |γ|=1 at all archimedean embeddings, and h(γ)≤(E/2)log M. Indeed at all odd q∤bc the residual oriented exponents are E v_q(M). If q|b, x has larger local valuation than B for n sufficiently large, so conjugate factors have equal valuation and cancel. If q|c but q∤b, no factor occurs (N coprime q). At 2, either canceling as above, or inert/ramified (conjugate equal), or the split case b,c odd. In that last case the signed difference of valuations at the two primes above 2 has absolute value ≤v_2(N)=v_2(M), as A odd; hence the same upper bound on the residual negative norm mass. This proves the height bound in all cases. Root-of-unity factors in the factorization are absorbed into γ and do not change heights. Nothing requires gcd(A,M)=1.

## 2. Nonzero small angular logarithm and height-normalized bound

In the fixed complex embedding B is purely imaginary nonzero. For large x, log β^E is its small principal complex logarithm, of absolute size ≍_{b,c}1/x. It is nonzero: β→1, β≠1, and finite E means β cannot be a distinct E-th root of unity arbitrarily close to1 (or use the exact small argument 2 arctan(Im(B)/x)). Since θ_A and γ have absolute value1, their principal complex logarithms have magnitudes ≤π. Some integer k with |k|≤e+2 makes
    Λ=e Log θ_A+Log γ−2k Log(−1)
       =Log(β^E),     Log(−1)=π i.
This is precisely the nonzero small logarithm, so
    −log|Λ| = log x+O_{b,c}(1)
             = (e log A+log M)/2+O_{b,c}(1).            (3)
If γ=1 its zero log can be dropped; θ_A is not torsion by its nontrivial anti ideal divisor. Other log dependencies are permitted.

Use the complex logarithm estimate in Matveev, Izv. Math. 64:6 (2000), 1217–1269, Corollary 2.3 (primary English text https://www.mathnet.ru/links/11696330cc866d273c92c771a63da235/im314_eng.pdf). Its weighted coefficient parameter B in (1.3) is max(1,max_i |b_i| A_i/A_last), with height parameters A_i≥max(Degree·h(α_i),|Log α_i|,0.16); Corollary 2.3 allows any nonzero form, without log independence. Reorder summands to put a maximal height parameter last; a zero winding coefficient can be omitted if desired (Corollary also covers dependent forms). Here field degree2, at most3 logarithms and fixed complex embedding. Choose parameters respectively fixed constants times L_A=1+log A, L_M=1+log M, and 1. Then product ≪_{b,c} L_A L_M and weighted B≪_{b,c}1+e L_A/max(L_A,L_M), since the winding coefficient is O(e) and its height constant. Consequently
    −log|Λ| ≪ L_A L_M log(2+e min(1,L_A/L_M)).
Combining with (3), and log A≥log2, proves (2); additive fixed errors absorb in the constant.

To solve (2), put r=e/L_M and U=min(L_A,L_M)≥1. Then r≤C log(2+r U)≤C(log(2+U)+log(1+r)). The elementary inequality log(1+r)≤r/(2C)+C' with C' depending only on C gives r≪1+log U. This proves (1). Replacing U by L_A yields the stated log M lower bound in terms e/(1+loglog A); replacing U by L_M or using (2) unweighted gives the e/log e lower bound. Constants effective because Matveev is explicit and K,E and fixed b,c are computable.

## 3. Fixed finite grouping extension

More generally, if N= M∏_{i=1}^r A_i^{e_i}, for fixed r, A_i≥2, gcd(A_i,2bc)=1, e_i≥1, no coprimality between factors needed, the same exact ideal ledger gives β^E=γ_M ∏θ_{A_i}^{e_i} with heights E log A_i/2, h(γ_M)≤E log M/2. Put L_i=1+log A_i, L_M=1+log M, L_max=max(L_i,L_M). Winding coefficient O_r(1+Σe_i) and root-unit log height constant; because r fixed and every L_i≥1, the weighted B is ≪ 1+max_i e_i L_i/L_max. Thus
    log N ≪_{b,c,r} L_M (∏_i L_i)
              log(2+max_i e_i L_i/L_max).              (4)
This is an exact pointwise restriction on simultaneous compressed high-power groups. Taking separate primes gives a variant of classical radical logarithm methods; the notable feature here is arbitrary actual group compression and residual M plus the weighted coefficient. It does not prohibit a generic square owner.

## Scope

The proof is unconditional classical archimedean linear forms, unlike an invoked effective ABC theorem; it makes no ordinary assumption, no cofactor squarefree condition, and no fixed exponent cutoff. It yields an actual variable-depth cofactor exclusion, but gives no meaningful arbitrary depth-two singleton exclusion or resolution of Erdős #1102. Prior fixed-depth imaginary angle/net results and parity-kernel lower bounds handle different regimes. No priority claim.
