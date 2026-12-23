# Growing interior-block norm screens at actual factorial square owners

AI-assisted proof note. 23 December 2026. The main result uses classical prime-number and Dirichlet-character estimates only, not abc, GRH, or any new deep theorem. An explicitly separated last extension uses the already named checked cyclic spectral inequality. It restricts canonical carries of genuine square owners, not their existence. This extends the fixed-length late-block result in [factorial-actual-owner-joint-prefix-core-screens.md](factorial-actual-owner-joint-prefix-core-screens.md).

## Theorems

For a positive integer k, write sf(k) for its squarefree kernel, the positive representative modulo rational squares.

**Local growing-block norm screen.** Fix 0<β<1/2, β<η<1−β, and 0<K<(1−β−η)log 2. For a large real X put L=log X, h=floor(L^β), Y=exp(L^η), z=exp(L/(h (log L)^2)), and B_j=(j−h+1)⋯j for integer X≤j≤2X. There are X−o(X) such rows j with the following property, simultaneously for every nontrivial signed squarefree parameter D with 0<|D|≤exp(K h log L) and every positive integer t with v_q(t) even at the primes q in (Y,z] dividing B_j: neither t B_j nor 2 t B_j is a rational norm from Q(√D). Here nontrivial means D≠1, and rational norm means norm of an arbitrary nonzero field element (no height limit).

**Pointwise actual-owner corollary.** Fix nonzero integer c, ε>0, 0<γ<1/3 and 0<κ<(1−3γ)log 2. For all sufficiently large n, simultaneously for each genuine exterior square owner P=p²|N+c, N=n!, p>n, satisfying N/P>n^(2+ε), there is a large bank of exact divisors H=tB_j of N with P<H<2P. More precisely let J=floor(exp((log n)^(1−γ))) and choose a suitable fixed β=γ/(1−γ), β<η<1−β. Then h=floor((log J)^β), and all but o(J) integers j in [J,2J] qualify; for every such j one may choose the indicated t dividing N/B_j. Let F=N/H and U=(N+c)/P. Then R=U−F is the true least positive residue of U modulo F, and the two canonical carries k=H−P, l=2P−H obey

    P R = F k+c,     P(F−R)=F l−c,       0<k,l<P,

    log sf(k) > κ (log n)^γ loglog n,
    log sf(l) > κ (log n)^γ loglog n  unless sf(l)=2.

In particular k itself has the stated superpolylogarithmic lower bound on its size, and similarly for l outside the stated exception. The result applies unconditionally at every polynomial owner height, and far beyond. For a suitable fixed ε (for example ε=1), the owner-height hypothesis is automatic, without additional nonclassical inputs, at every large n for which the normalized 1+N/c is not a square (in particular for c<0), by the Burgess argument in §4. The conclusion itself does not depend on ε. Under the previously named checked cyclic simple-prime bound, it is automatic at every large n, including exceptional normalized-square rows.

## 1. One-sided uniform character reciprocal mass

We use a one-sided estimate, so a possible exceptional real zero is harmless. Let f be the conductor of the primitive real nonprincipal character χ=χ_D associated to a parameter in the local theorem. Then f≤4|D| and log f=O(L^β log L). In particular f<Y for large X, so no prime in the band ramifies. We claim uniformly over such χ that

    Σ_{Y<q≤z} χ(q)/q ≤ o(1).                                      (1)

The absolute value is not claimed.

Here are details of the standard smoothed explicit-formula deduction. The classical zero-free region for a primitive Dirichlet L-function is Re ρ≤1−a/log(f(|Im ρ|+2)) for an absolute a>0, except possibly one simple real zero β_0∈(1/2,1); and the number of nontrivial zeros of imaginary part of absolute value ≤T is O(T log(f(T+2))). These standard inputs follow e.g. from Montgomery–Vaughan, Multiplicative Number Theory I, chapter 11 (see [Chapter 11, theorem 11.16 and its proof](https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/15.0_pp_358_396_Primes_in_arithmetic_progressions_II.pdf)); we use the zero-free region itself and derive the range needed rather than assuming their displayed square-root conductor range.

Fix a smooth nonnegative function φ supported in (1/2,2), with sum of φ(u/2^i) over i∈Z equal to one for every u>0; it is obtained by normalizing a positive bump by its dyadic translates. For scales W=2^i with support wholly in (Y,z], use the nonnegative smooth test w_W(u)=φ(u)/(u log(Wu)). Its Mellin transform is entire and for −1/2≤σ≤2 satisfies |ŵ_W(σ+iτ)|≪_m (log W)^−1(1+|τ|)^−m for any fixed m, by integration by parts, since W≥Y/2. Also ŵ_W(b)≥0 for every real b.

The smoothed explicit formula gives

    Σ_{m≥1} Λ(m)χ(m) w_W(m/W)
       = −Σ_ρ W^ρ ŵ_W(ρ) + O((1+log f)/log W).

For completeness this follows by Mellin inversion of −L'/L on Re s=2, moving to Re s=−1/2. The residue at a nontrivial zero is the negative of the displayed Mellin term with its multiplicity. If the trivial zero at zero occurs, its Mellin residue is O(1/log W). The functional equation and the absolutely convergent logarithmic derivative at Re(1−s)=3/2 bound the new integral by O(W^−1/2(1+log f)/log W); the weaker stated error suffices. The horizontal sides vanish along a sequence of heights separated from zero ordinates, using the standard logarithmic derivative bound there and rapid Mellin decay. The zero sum is absolutely convergent by the zero count and decay. Thus no x^ρ/ρ singularity is introduced near a reflected exceptional zero.

Set T=exp(L^(η/2)), common across W. For |Im ρ|≤T excluding β_0, the zero-free region yields

    W^(Re ρ−1) ≤ exp(−a log W/log(f(T+2))) ≤ exp(−a' L^δ)

for some δ>0 depending only on β,η, because log W≥(1+o(1))L^η and log(f(T+2))=O(L^β log L + L^(η/2)). The weighted sum of (1+|Im ρ|)^−2 over all zeros is O(1+log f) by the same zero count. The tail |Im ρ|>T with Mellin decay of order 3 contributes O(T^−2 log(f(T+2))) after removing W/log W. Thus all nonexceptional terms divided by W are O(exp(−a''L^δ)) uniformly, after decreasing δ if needed. The exceptional term, if present, is −W^(β_0−1) ŵ_W(β_0)≤0. Removing prime powers costs O(W^−1/2 log W) after division by W, so

    Σ_q χ(q) φ(q/W)/q ≤ O(exp(−a''L^δ)).

There are O(log z)=O(L) supported dyadic scales. The remaining boundary scales touch only [Y/2,2Y] or [z/2,2z]; their total reciprocal prime mass is O(1/log Y) by the prime number theorem. Summing proves (1). In particular the ramification-free split and inert reciprocal masses W_+,W_- in the band satisfy W_+−W_-≤o(1), even if there is an exceptional zero, while Mertens' theorem gives

    W_++W_- = Σ_{Y<q≤z}1/q = (1−β−η+o(1))log L.                 (2)

Indeed loglog z=(1−β)log L−2loglog L+o(1), and loglog Y=η log L.

## 2. Uniform truncated weighted sieve for all norm fields

In the local theorem, Y≫h and z=X^o(1). The congruence q|B_j for a band prime picks exactly h distinct classes of j modulo q, and simultaneous conditions at distinct primes pick the product of their numbers of classes by CRT. In the whole row interval, discard rows where some band prime q has q²|B_j. Since q>h, it must then square-divide one of the h factors, so the total loss is

    O(h X Σ_{q>Y} q^−2 + h z)=o(X).

This discarded set is independent of D.

Let M(j)=# {band primes q : q|B_j}, W_total=Σ 1/q, and μ=h W_total. The CRT over a single prime and over distinct prime pairs gives its mean μ+O(h z/X), and variance O(μ+h² z²/X)=O(μ), since z=X^o(1) and h is polylogarithmic. For clarity, the error in each pair's normalized count is O(h²/X), and the error from replacing each marginal by h/q is O(h/X); summing over at most z² pairs bounds the total covariance error by O(h² z²/X). By Chebyshev, for any small fixed δ_0>0, outside o(X) rows independently of D,

    M(j)≥(1−β−η−δ_0)h log L,   M(j)≤ 2μ.

Call the retained rows typical.

Fix now one candidate nontrivial D and its primitive quadratic character. A norm from Q(√D) has even rational valuation at every inert prime. If either tB_j or 2tB_j is a norm, no band inert prime divides B_j on a retained row: its valuation in B_j is one, v_q(t) is even by the stated hypothesis at these primes, and q>2. This argument does not require any constraint on t at band primes not dividing B_j.

On typical rows avoiding all inert primes, each of the M(j) band prime divisors is split. We bound the weighted count with weight 2^M(j). Expand the split weight as sum over subsets of split primes dividing B_j; truncate subset lengths at m_s=ceil(2μ), which is exact on typical rows, and remains nonnegative everywhere. Upper-bound the indicator of inert avoidance by even-order Bonferroni (inclusion–exclusion) truncated at m_i=2 ceil(C μ), for a sufficiently large absolute constant C. This bound is nonnegative for every row, whether typical or not. Thus dropping the typical-row restriction increases the resulting product of nonnegative functions, and for rows satisfying the desired conditions the product is at least the actual weight. Each term of the expansion counts CRT classes on [X,2X] with error at most h^(m_s+m_i); the number of possible terms is at most exp(O((m_s+m_i) log(2z))). Their total error is

    exp(O(h log L (log z+log h))) = exp(O(L/log L)+o(L)) = X^o(1).

The main term factors, as split and inert prime lists are disjoint. With C large, the standard exponential series tail bound for elementary symmetric sums of h/q, whose total is at most μ, bounds the error from the inert truncation by e^(−3μ), say: Σ_{k>m_i} μ^k/k! ≤ e^(−3μ). The positive split truncation is ≤ the full split product. Hence the weighted count is bounded by

    X Π_split(1+h/q) [ Π_inert(1−h/q)+e^(−3μ) ] + X^o(1)
    ≤ X exp(h(W_+−W_-)) + X e^(−2μ) + X^o(1)
    ≤ X exp(o(h)) + X^o(1).

All estimates are uniform in D, including a possible exceptional character, by (1). At each typical allowed row the weight was ≥exp((log 2)(1−β−η−δ_0)h log L). Therefore, for each D the number of typical rows admitting such a norm for some t with the required parity is ≤

    X exp(−(log 2)(1−β−η−δ_0)h log L+o(h log L)).

Here the CRT X^o(1) error can be absorbed in the same bound since h log L=o(L). There are at most 2 exp(K h log L) signed candidates D; choose δ_0 sufficiently small in terms of the strict inequality for K. Their union has o(X) rows. Reinstating the independent atypical exceptional set proves the local theorem, with the allowed parity family of t uniform and no count over t.

## 3. Interior blocks and exact owner-adaptive factorial divisors

For the pointwise theorem, choose β=γ/(1−γ), and choose η>β close enough to β to satisfy β+η<1 and

    κ < (1−γ)(1−β−η)log 2.

This is possible since (1−γ)(1−2β)=1−3γ. Take K strictly between κ/(1−γ) and (1−β−η)log 2. Use the local theorem at X=J=floor(exp((log n)^(1−γ))). All its good j form a bank of J−o(J) integers; as n→∞, J=n^o(1), so j≤2J<n and B_j|N. The block length and mass are uniform:

    h=(1+o(1))(log n)^γ,
    log B_j=h log j+O(h²/j)=(1+o(1))log n,
    loglog J=(1−γ+o(1))loglog n.

Fix any of these good blocks B=B_j and actual owner P=p². Since B=n^(1+o(1)) and p>n, B<P. Construct t|N/B as follows. At each band prime q dividing B, preserve only the even part of its exponent in N/B, thereby losing at most one copy of q; use q² as the indivisible building component at such primes. At every other prime except the reserved powers of two, use single occurrences. The logarithmic rounding loss is at most Σ_{q|B} log q≤log B. The total available exponent of 2 in N/B is ≫n (since v_2(B)≤log B/log 2), so reserve r=ceil(log_2 n)+2 copies of 2 for a final adjustment and include the other copies as usual components. The sum of logs of available components is at least

    log(N/B)−log B−log n−O(1).

In fact every component is ≤n for sufficiently large n: the special q² have q≤z=exp((log J)/(h(loglog J)^2))=n^o(1), whereas all other components are primes ≤n. Our hypothesis N/P>n^(2+ε) makes the available total product strictly greater than P/B since B=n^(1+o(1)).

Starting with the empty product, multiply the components until the next component would exceed P/B. The partial product t_0 satisfies t_0≤P/B and P/(B t_0)<n (or ≤n, sufficient). At least one unused component exists because the available full product exceeds the target. Choose the least nonnegative a taking t=t_0 2^a strictly above P/B. Then a≤r, and t|N/B retains even valuation at all band primes q|B (all are odd), while

    P<tB<2P.

The upper endpoint is strict: equality would imply the exterior p divides the smooth integer tB; the same observation also makes equality at the lower target impossible. This is a genuine factorial divisor with F=N/(tB)>N/(2P)>|c| for large n.

Now U=(N+c)/P is an integer; F<U<2F follows from 1≤tB−P, 2P−tB and F>|c|. Thus R=U−F is the actual least positive residue modulo F and satisfies the two identities in the theorem. If k=tB−P=D y² for D=sf(k)>0, then tB=p²+D y² is the norm of p+y√(−D) from the nontrivial imaginary quadratic field. The local norm screen implies D>exp(K h loglog J). Likewise if l=2P−tB=D y², then 2tB=(2p)²−2D y² is the norm of 2p+y√(2D) from its real quadratic field except when D=2. The squarefree parameter of 2D is at most 2D, so outside that exceptional case D>(1/2)exp(K h loglog J). The constant factor is absorbed by our strict choice K(1−γ)>κ and the growing h loglog J. This proves the claimed inequalities, pointwise in every sufficiently large actual n and simultaneously for each eligible actual p and every good chosen j.

## 4. Removing the owner-height hypothesis on nonsquare rows, and all-height version with an explicit checked input

For fixed c, N/c is an integer for large n and divisible by every prime ≤n (and by 8). Put V=1+N/c, a signed integer ≡1 mod 8, and write V=D a² with signed squarefree D. If V is not an integer square, D≠1 and D≡1 mod 8. Every prime q≤n is coprime to D and (D/q)=1 for odd q, while χ_D(2)=1. Thus the primitive quadratic character of conductor |D| equals one on all n-smooth integers. As in the earlier [near-root character proof](factorial-near-root-character-cutoffs.md), for any 1<u<√e the total number of integers ≤n^u with a prime exceeding n is (log u+o(1))n^u, since no such integer has two such factors when u<2. Therefore Σ_{m≤n^u} χ_D(m)≥(1−2 log u−o(1))n^u, a positive proportion. The classical Burgess bound for squarefree conductor contradicts this uniformly if |D|≤n^A for any fixed A<4√e by taking u>A/4 sufficiently close to √e and then choosing a sufficiently large fixed Burgess moment. Consequently |D|>n^(4√e−δ) for every fixed δ>0, for all large nonsquare rows. Because p>n is coprime to c, P|V, and dividing V by P=p² leaves its squarefree parameter unchanged. Thus |V|/P≥|D| and N/P≫_c n^(4√e−δ), which for example exceeds n^3. Take ε=1 in the pointwise theorem. This proves its conclusion for unrestricted actual owner heights on every large nonsquare-normalized row, in particular for each negative fixed c; it does not assert N/P>n^(2+ε) for arbitrarily large prescribed ε. For positive c the exact normalized-square exception is not removed by this argument.

For an optionally stronger all-row statement, the separately [checked cyclic simple-prime inequality and factorial corollary](factorial-simple-primes-cyclic-spectral.md) give, for fixed nonzero c, a product of genuine valuation-one exterior primes of N+c of size N^(α−o(1)) with α=0.1380135…>0. Since P divides N+c to at least depth two, all those simple primes divide U=(N+c)/P. Hence N/P≥N^(α−o(1)), which supplies our mild height hypothesis on all large actual rows, including the normalized exact-square exception. This last step uses that named independently checked input, not the full abc bound; the local and pointwise norm screens themselves and the nonsquare-row extension do not use it.

## 5. Stronger pointwise middle-height carry exponent

The restriction γ<1/3 in the general pointwise result comes from choosing a block of logarithmic height ≈log n, so that it fits below p² even for every p immediately above n. If the actual owner is farther into the interior, a much longer logarithmic block is possible.

Fix 0<β<1/2 and 0<K'<(1−2β)log 2. Suppose the actual owner P at a large n satisfies both

    log P ≥ 2(log n)^(1+β),
    log(N/P) ≥ 2(log n)^(1+β).

Choose η>β, η<1−β, and K with K'<K<(1−β−η)log 2. Apply the local theorem at J=floor(n/3), so all the J−o(J) good blocks lie inside N, h=(1+o(1))(log n)^β and log B=(1+o(1))(log n)^(1+β). In particular B<P. The exact same component construction from §3 applies: B_j divides N, permitted components are still ≤n (since z=n^o(1)), the rounding/reserve loss is at most log B+log n+O(1), and the second displayed height hypothesis ensures the available product exceeds P/B. Also N/(2P) tends to infinity, so the least-positive-residue and canonical-carry argument is unchanged.

Thus, for every sufficiently large n simultaneously at each actual owner in this middle-height band and every good chosen j, there are true canonical carries satisfying

    log sf(k) > K' (log n)^β loglog n,
    log sf(l) > K' (log n)^β loglog n unless sf(l)=2.

The strict choice K>K' absorbs fixed factors of two and the uniform o(1) errors. The pointwise exponent can consequently approach 1/2 in this actual-owner band; the bound does not assume any distribution of owner primes and does not exclude their existence.

The squarefree kernel restrictions concern two adaptive canonical carries, one from the actual quotient residue and one from its complement, with long interior factorial blocks. Their values may have very large kernels, and the theorem does not rule out a generic isolated prime-square owner or prove squarefree infinitude for a fixed shift. No human peer review or priority claim.
