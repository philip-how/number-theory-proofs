# Quantitative growing-order recurrence complexity of actual factorial cofactor digits

AI-assisted partial proof, 24 December 2026. This strengthens the fixed-order arbitrary-real-coefficient theorem in [actual cofactor mixed-radix complexity](factorial-actual-cofactor-mixed-radix-complexity.md). All owner prime heights below are polynomial in n; no assertion that an arbitrary quotient has a prohibited profile is used.

**Theorem.** Fix M>0 and 0<δ<1. There exists C=C(M,δ)>0 such that, uniformly for all sufficiently large n, prime p>n, depth h≥1 with P=p^h≤n^M, and integers 1≤r≤(log n)^{1/5}, no block of at least ceil(C r^9) consecutive exact mixed-radix quotient digits of floor(n!/P), with indices in [n^δ,n], obeys a solved monic homogeneous linear recurrence of some order r0≤r, namely d_{j+r0}=Σ_{i<r0}α_i d_{j+i}, with any real coefficients. Coefficients may move with n,p,h and the location of the block. This applies to the genuine adjusted cofactor floor(n!/P)=(n!+c)/P−1_{c>0} at any actual fixed signed shift owner with P>|c|. The theorem yields a growing lower bound on local rational Hankel rank, not a squarefree-infinitude theorem.

The point of the proof is to control the constants in the two earlier steps without a splitting-field-degree loss. All absolute constants in the bounds below are independent of growing r unless a fixed K is explicitly subscripted.

## 1. Quantitative small-rational-coefficient Padé obstruction

Retain the exact division identity from the previous note, with remainders 0<r_j<P and p∤r_j. Fix an integer K with δ(K+1)>M+4, put J=rK and N=J+K. Let a proposed monic recurrence of order r have rational coefficients α_i of individual reduced numerator/denominator height at most n^ε. We will use ε=κ/r^3 for a sufficiently small fixed positive κ depending on M,δ.

Write T for the companion matrix, B=max(2,||T||_∞)≤2r n^ε (row-sum norm), E for the product of all r positive reduced denominators, so E≤n^{rε} and ET is integral. If a length-W window follows this recurrence then d_{a+u}=e_1^t T^u v_a for 0≤u<W, with v_a the initial r-tuple of digits. Put t=1/a and define
    F_T(a)=sum_{u≥0} e_1^t T^u t^{u+1}/prod_{i=0}^u(1+i t).
Uniformly for a≥n^δ and the stated r-range, eventually a>max(4N,2B), since ε≤κ<δ/4. Through degree N in t the row-vector formal coefficients f_k have entries bounded by
    exp(O(N log(2N))) B^N,
and all denominators divide E^N. The real remainder after degree N is bounded by
    exp(O(N log(2N))) B^N a^{-N-1}.                          (1)
Indeed for u<N, the analytic factor g_u(t)=prod_{i=0}^u(1+i t)^{-1} is bounded by 2^N on the circle |t|=1/(2N). Cauchy's coefficient bounds and the geometric Taylor remainder at |t|≤1/(4N), followed by multiplication by t^{u+1} e_1^t T^u, give (1) after summing N terms. The remaining u≥N sum on this positive real t is at most 2 B^N a^{-N-1} because the denominator factors are ≥1. Formal Taylor coefficients of g_u are integers, giving the stated common denominator.

Construct an integer polynomial U≠0 of degree at most J such that the coefficients at degrees J+1,…,N in each of the r entries of U(t)F_T(1/t) vanish. Clearing denominators E^N gives J=rK homogeneous integer equations in J+1 unknowns. The maximal-minor construction, followed by division of all coefficients by their gcd, provides a primitive U with
    log max(1,||U||_∞) ≤ O_K(r² log(2r)) + O_K(r³ ε log n).            (2)
Here ||U||_∞ denotes maximum coefficient magnitude. To see this, each cleared entry is bounded by exp(O(N log(2N))) (BE)^N, and determinants of order at most J cost a factor at most J! times that entry bound to power J. This gives (2) since J,N=O_K(r), log B≤log(2r)+ε log n, log E≤rε log n.

Let V be the row-vector polynomial of coefficients through degree J of the formal product, with denominators dividing E^N. Then the finite-product coefficient bound and (1) imply
    |U_*(a)F_T(a)−V_*(a)|_max
        ≤ exp(O_K(r² log(2r))) n^{O_K(r³ε)} a^{-K-1},                (3)
where U_*(a)=a^J U(1/a), V_*(a)=a^J V(1/a). Indeed the coefficients J+1,…,N vanish, and the finite product above N is bounded using (2) and the geometric tail in a^{-1}. The product of U with the analytic remainder is bounded by (1)–(2), and multiplying by a^J leaves a^{-K-1}.

For a contained recurrence window of length W=N+1, the exact factorial digit sum gives
    r_{a−1}/P=F_T(a)v_a+O(n B^W a^{-W});
the error uses both the actual finite remainder ≤a^{-W} and the artificial recurrence continuation tail, whose geometric estimate is at most 2 n B^W a^{-W}. Multiply by P U_*(a), apply (3) and clear denominators by E^N. The integer
    E^N(r_{a−1}U_*(a)− P V_*(a)v_a)
has absolute magnitude at most
    exp(O_K(r² log(2r))) n^{M+1+O_K(r³ε)} a^{-K-1}.                  (4)
All polynomial factors in r, and the E^N factor, are absorbed by the displayed constants: E^N≤n^{O_K(r²ε)}, B^W≤exp(O_K(r log(2r))) n^{O_K(rε)} and ||v_a||≤n.

Choose one sufficiently small κ>0 with κ<δ/4 and the implicit fixed-K constant in O_K(r³ ε)·κ<1. Then ε=κ/r³, and as r≤(log n)^{1/5}, exp(O_K(r² log(2r)))=n^{o(1)} uniformly. Because δ(K+1)>M+4, (4) is o(1). Hence it is exactly zero. Each denominator in E is <p, so E is a p-unit; r_{a−1} is also a p-unit. Reducing modulo p forces U_*(a)≡0. The reverse polynomial U_* is primitive of degree≤J. A recurrence block of length W+J=(2r+1)K+1 gives J+1 distinct starting indices a mod p (because p>n) for this same U_*, contradicting its degree. Therefore that length is forbidden for rational coefficients of height ≤n^{κ/r³}.

## 2. A growing-order small-height replacement for every real recurrence

Fix n large, r in the same stated range, and proposed real monic order-r recurrence on a bounded integer string (entries at most n in absolute value). This is a real solution to a finite feasible linear system Aα=b with r columns and integer entries ≤n. Over Q choose a nonsingular rank-size minor, set free variables to zero and solve by Cramer's rule, as in the previous fixed-order proof. There is a common positive integer denominator D≤r! n^r, with all numerators ≤r! n^r; the resulting rational recurrence holds throughout the string by row-span. Rank zero has D=1, all coefficients zero. Denote its companion matrix by T, B_0=DT integral. The entries of B_0 and D have absolute size ≤(2rn)^{r+2}, and every root θ_λ=Dλ of B_0 (with λ a root of T) and every conjugate has magnitude ≤(2rn)^{2r+4}, by Cauchy's root bound on the rational companion characteristic polynomial (or the eigenvector row-sum bound for B_0). In particular their log sizes are O(r log(2rn)). This bound applies uniformly to all roots and all complex embeddings, including at growing r.

Let K_0 be a splitting field of the characteristic polynomial, E_λ the generalized eigenspace projection onto the λ component of T, with multiplicity m_λ. The projection is the same for B_0 at θ_λ. Explicitly, take H_λ(z)=prod_{μ≠λ}(z−θ_μ)^{m_μ} and multiply by the Taylor polynomial of degree m_λ−1 of 1/H_λ(z) at θ_λ, then evaluate at B_0. This is the exact CRT projector. Define Δ as the product over unordered distinct-root pairs of (θ_λ−θ_μ)^{2r}, with empty product one. Each Taylor coefficient denominator has exponent at most m_μ+k≤2r in each relevant root difference, so Δ clears every entry of E_λ; Δ and ΔE_λ are algebraic integers. At all complex embeddings,
    log max(1, |Δ|, ||ΔE_λ||_max) ≤ O(r^4 log(2rn)).                 (5)
For explicit counting: Δ has at most r(r−1)/2 factors each to power 2r, total exponent O(r³). After expanding the truncated reciprocal as products of binomial series around θ_λ, each term after clearing Δ is a product of root differences with nonnegative exponents of total O(r³). The number of monomials and integer binomial coefficient sizes contribute exp(O(r² log(2r))) or less. Multiplication by H_λ(z) and the polynomial in z−θ_λ, then evaluation at B_0, use only degree O(r) and matrices of log size O(r log(2rn)), adding O(r² log(2rn)). The same bounds hold for every conjugate. This proves (5) with absolute implied constant. There is no lower bound via individual field norm that would introduce a factor [K_0:Q].

Use normalized absolute values v of K_0 (usual absolute values at real/complex places, |ℓ|_v=1/ℓ at places above rational prime ℓ), with weights w_v=[(K_0)_v:Q_v]/[K_0:Q]. For any nonzero x, product_v |x|_v^{w_v}=1. Let v0 and v_j=T^j v0 be consecutive bounded r-tuples as long as j+r lies in the original string. Choose an integer A≥1 with A+r no larger than its length. For each v put
    M_v=max(1,||T||_v, |λ|_v, ||E_λ||_v,||v0||_v,||v_A||_v),
with max-entry norms. Then
    sum_v w_v log M_v ≤ O(r^4 log(2rn)).                            (6)
This bound is independent of A. To verify, bound M_v by
 max(1,|D|_v^{-1}) max(1,|Δ|_v^{-1})
 ×max(1,||B_0||_v, |θ_λ|_v, ||ΔE_λ||_v,||v0||_v,||v_A||_v).
The last factor is exactly one at every finite place since all entries there are algebraic integers, while at archimedean places its log bound is (5). By the product formula the multiplicative height of Δ^{-1} equals that of Δ, bounded with (5), since Δ is integral; likewise for D. Weights sum to one over the archimedean places. This avoids a degree-dependent inequality for small conjugates of Δ. Hence (6).

Call λ active if E_λ v0≠0 and select a nonzero coordinate x of this vector. At each place v,
    |x|_v ≤ C_{r,A,v} M_v^{r+3} max(1,|λ|_v)^{-A},                 (7)
where the finite-place constant is one and the archimedean constant has log O(r log(2r(A+r))). For |λ|_v≤1 use E_λ v0 directly. Otherwise on the image of E_λ, write N_λ=T−λI, N_λ^{m_λ}=0, and apply the exact inverse
    T^{-A}=λ^{-A} sum_{k=0}^{m_λ−1} binom(−A,k)λ^{-k} N_λ^k
to E_λ v_A. Every factor of N_λ contributes at most 2M_v at archimedean places (M_v at finite), matrix max-entry multiplication contributes at most r per multiplication at archimedean places (one at finite), and |binom(−A,k)|≤(A+r)^r there and ≤1 at every finite place. The egress E_λ v_A contributes only M_v². As k≤r−1 this proves (7). The constant exponent r+3 is independent of A.

Let H denote multiplicative Weil height. Taking the product of (7) and using product_v |x|_v^{w_v}=1 and (6) gives
    log H(λ) ≤ O( [r^5 log(2rn)+r log(2r(A+r))]/A ).                (8)
The inactive roots contribute nothing; the active set is Galois invariant because T,v0 are rational and the projections are canonical. Thus the monic polynomial
    χ_active(z)=prod_{λ active}(z−λ)^{m_λ}
has rational coefficients, degree at most r, and χ_active(T)v0=0. By the elementary symmetric bounds at every place, each nonleading coefficient γ satisfies
    log H(γ) ≤ r log 2 + sum_{λ active} m_λ log H(λ)
       ≤ O(r) + O( [r^6 log(2rn)+r² log(2r(A+r))]/A ).             (9)
For rational γ the multiplicative Weil height equals max(|reduced numerator|, positive denominator). If some coefficient vanishes set its height equal to 1. The state annihilation gives the replacement scalar recurrence on the whole infinite continuation, hence on the original string. If no roots are active, v0 and all digits vanish; the order-one zero recurrence suffices.

Now take A=ceil(C_1 r^9) with fixed C_1 sufficiently large that the first log n term in (9) is ≤κ log n/(4r³); use log(2rn)≤2log n for the specified r-range. Since r^4=o(log n) uniformly for r≤(log n)^{1/5}, the O(r) contribution is o(log n/r³), and the log(2r(A+r)) term divided by A likewise is o(log n/r³) uniformly (C_1 fixed). Hence (9) is ≤κ log n/r³ for large n. This proves that any real order-r recurrence on a string of length ≥A+r has a rational replacement of order at most r and individual coefficient heights ≤n^{κ/r³}.

## 3. Uniform combination

For order r0≤r use §2 with its own r0 and take replacement degree r1≤r0. Its coefficient height ≤n^{κ/r0³}≤n^{κ/r1³}. As long as the original string length is at least C r^9, choose C to dominate both the A+r bound and the rational forbidden length (2r+1)K+1 from §1. That forbidden recurrence now exists on the same original string, violating §1. The constants depend only on fixed M,δ. All error estimates are uniform in owner and exact digit location, including the growing order range. Thus the theorem follows. Neither the existence of such a recurrence nor squarefree infinitude is asserted for general cofactors.

**Hankel corollary.** In any digit block of length at least ceil(C r^9)+r, the rectangular Hankel matrix with columns indexed 0,…,r and rows indexed by all starts for which the r+1 successive entries lie in the block has full column rank over the reals (hence over the rationals). Otherwise a nonzero column relation, divided by its highest nonzero coefficient, yields a monic recurrence of order at most r on a contiguous initial substring of length at least ceil(C r^9); order zero would mean every entry of that substring is zero, which also supplies an order-one zero recurrence. This contradicts the theorem. In particular every such polylogarithmic digit window has growing Hankel rank. This is not a statement about arbitrary nonlinear recurrences.
