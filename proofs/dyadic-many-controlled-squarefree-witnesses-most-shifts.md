# Many controlled squarefree witnesses for most actual odd shifts

*AI-assisted research note, 1 January 2027; independently checked in two AI proof passes.* This adds a quantitative integer-row consequence to the [rare-event finite-cover theorem](dyadic-finite-cover-rare-event-universal-shift-density.md). It uses a uniform entropy bound rather than a growing prime-product loss. The result concerns varying integer shifts in a dyadic height block, NOT fixed-shift squarefree infinitude.

**Latest strengthened theorem (addendum below).** For at least 1−2·10^(−22)−o(1) of odd integer shifts C∈(X,2X], simultaneously at least (.72−o(1))log₂ X positive-sign rows and (.36−o(1))log₂ X positive negative-sign rows are squarefree, in explicitly controlled exponent windows. This is not fixed-shift squarefree infinitude.

**Initial theorem.** Put N=floor(log_2 X), and let C range over positive odd integers in (X,2X]. Then:

(a) For some absolute constant c0>0, a fraction ≥1−10^(-3850)−o(1) of these shifts have at least c0 log_2 X distinct integers 1≤n≤N with 2^n+C squarefree.

(b) A more useful constant: a fraction ≥1−10^(-22)−o(1) have at least .18 N such witnesses.

The first very small exceptional-density bound uses the same certified order floor d≥1229 and the explicit Dorais–Klyve W height search as the prior theorem. Neither statement implies that any prescribed fixed C has infinitely many squarefree terms. There is no countable intersection of density statements.

## 1. Uniform ordinary triangular-law entropy, independent of shift

Use the seedless exponent law Q from the prior note for the finite bank of ordinary prime-square contacts p≤Y, and let P be uniform exponent Haar. For any fixed odd shift C, conditional on earlier prime coordinates, an ordinary constrained q excludes at most one residue among q uniformly distributed digits, only if its d_q alignment is already active. Conditional relative entropy is therefore zero unless aligned, and otherwise at most −log(1−1/q)≤1/(q−1). Under Q the probability of alignment at the sole residue mod d_q is ≤1/φ(d_q), by the previously proved coordinatewise uniform upper bound. The sum-of-conditional-entropies identity for these finitely many coordinates gives
    D(Q||P) ≤ H0 := Σ_(q odd prime) 1/[(q−1)φ(d_q)],    d_q=ord_q(2).    (1)
The unconstrained prime coordinates outside this finite set can be sampled independently as usual; all entropy statements are finite-dimensional and extend to the relevant fixed modulus. In particular (1) is uniform in C, Y and the actual ordinary constraint phases. The sum converges unconditionally since d_q≥log_2(q+1), 1/φ(d)≤(1+log_2 d)/d and prime count bounds.

Here is a conservative explicit bound H0<1.55. For q≤10^6 one can include all odd primes (ordinary or not) in the upper bound. Exact integer rounding at scale 10^12 gives
    Σ_(3≤q≤10^6 prime) ceil(10^12/[(q−1)φ(d_q)])
      = 826433037092.
An elementary self-verifying Python checker:
    U=10**6; scale=10**12
    spf=[0]*(U+1); phi=list(range(U+1))
    for p in range(2,U+1):
        if spf[p]==0:
            for n in range(p,U+1,p):
                if spf[n]==0: spf[n]=p
                phi[n]-=phi[n]//p
    S=0; count=0
    for p in range(3,U+1,2):
        if spf[p]!=p: continue
        d=p-1; x=d
        while x>1:
            q=spf[x]
            while x%q==0: x//=q
            while d%q==0 and pow(2,d//q,p)==1: d//=q
        assert pow(2,d,p)==1
        den=(p-1)*phi[d]
        S+=(scale+den-1)//den; count+=1
    assert count==78497 and S==826433037092
This census was independently computed in JS with exact BigInt rounding. The order reduction removes every factor while the modular order test passes, hence gives the exact order.

For q>U, let t=log q. The elementary bound d/φ(d)≤ω(d)+1≤1+log_2 d and monotonic decrease of (1+log_2 d)/d for d≥2 imply
    1/φ(d_q) ≤ [log2 + loglog(q+1) − loglog2]/log(q+1)
              ≤ (1.1+log t)/t.
The last inequality holds with slack for q>10^6, since log2−loglog2<1.06 and loglog(q+1)−loglog q≤1/(q log q). Thus 1/[(q−1)φ(d_q)]≤1.000002 (1.1+loglog q)/(q log q). Use Rosser–Schoenfeld (1962), Approximate formulas for some functions of prime numbers, inequality (3.9), primary https://projecteuclid.org/journals/illinois-journal-of-mathematics/volume-6/issue-1/Approximate-formulas-for-some-functions-of-prime-numbers/10.1215/ijm/1255631807.pdf p.69: π(2x)−π(x)<7x/(5 log x) for x>1. On dyadic q∈(2^j U,2^{j+1}U] the term above decreases and the sum is at most 1.400003 g(t_j), g(t)=(1.1+log t)/t², t_j=log U+j log2. The function g decreases for t≥log U, so
    tail ≤1.400003 [g(t0)+(2.1+log t0)/(t0 log2)]
         <1.400003 [3.73/(13.8²)+4.73/(13.8·.69)]
         <.723,
using t0=log U>13.8, log t0<2.63, log2>.69. Thus H0<.826434+.723<1.55. All inequalities have slack.

## 2. Native weight tail, robust Haar lower bound

Let V(C)=Σ_(native p active) 1/φ(d_p) be the full nonnegative native weight for random odd profinite C. The prior note proves known contribution≤7/864, and independent unknown normalized Y_p=288·1_active/φ(d_p)∈[0,1], E ΣY_p<3×10^(-12). For any 0<ε<857/864,
    Pr(V(C)>1−ε)
      ≤ exp(−t(857/3−288ε)+(e^t−1)·3×10^(-12))                (2)
for any t>0 by Chernoff. This is Haar probability only at this step.

For a fixed profinite C with V(C)≤1−ε, let A_Y be the event that exponent n avoids ALL prime squares p≤Y, including native and ordinary. Under Q ordinary contacts are avoided by construction; the native union probability is at most V(C) by the coordinate class bound. Hence q=Q(A_Y)≥ε. The binary relative entropy inequality gives
    D(Q||P) ≥ q log(q/P(A_Y))+(1−q)log((1−q)/(1−P(A_Y)))
             ≥ q log(1/P(A_Y)) − h(q),
with h(q)=−qlog q−(1−q)log(1−q). This follows by grouping the Radon–Nikodym densities on A_Y and its complement and Jensen's inequality. In particular
    δ_Y(C):=P(A_Y) ≥ exp(−(H0+log2)/ε) >0                     (3)
uniformly in Y. The same holds when only the native weight truncated at Y is assumed ≤1−ε, but using the full weight simplifies the probability bound.

For (a) take ε=1/2000, t=32. Then 857/3−288ε=857/3−.144, so the exponent in (2) is <−32(857/3−.144)+240 <−3850·2.31; thus exception <10^(-3850). Formula (3) gives an absolute positive constant δ0, e.g. exp(−(1.55+log2)·2000), and no need to send it numerically to a user.

For (b) take ε=197/200=.985, t=27. Then 857/3−288ε=149/75, so (2), with e^27<5.4×10^11, is at most exp(−53.64+1.62)<10^(-22). Since h(q) decreases for q≥.5, h(q)≤h(.985)<.078 (use −(1−x)log(1−x)≤x and x=.015, log(200/3)<4.2). Thus on the retained shifts δ_Y(C)≥exp(−(1.55+.078)/.985)>.19, since 1.628/.985<1.66 and e^1.66<100/19. The numerical exponential comparisons here can be checked by alternating log or positive Taylor series with geometric upper remainder, with slack. We use δ0=.19.

## 3. Controlled actual integer witness count

Let Y=Y(X) tend to infinity sufficiently slowly, for example Y=floor((loglog X)^(1/2)) for large X. For each fixed Y the locally good exponent fraction δ_Y(C) depends only on C mod M_Y=2∏_(3≤p≤Y) p². Uniform odd integer residues over X<C≤2X differ from the uniform odd-residue law by total variation O(M_Y/X)=o(1), because log M_Y=O(Y) by Chebyshev. Thus for either choice of δ0 above, at least 1−ε_exc−o(1) of these actual odd C have δ_Y(C)≥δ0, where ε_exc is the specified exception in (2). This uses only a finite modulus; no distributional transfer of the full infinite native random variable is assumed.

The exponent conditions for p≤Y are exactly periodic with period dividing
    L_Y=lcm_(3≤p≤Y) ord_{p²}(2).
Each order divides p(p−1); hence log L_Y≤Σ_(p≤Y) log p(p−1)=O(Y), by Chebyshev. Our choice Y=o(loglog X) gives L_Y=(log X)^o(1)=o(N). Accordingly the number among 1≤n≤N of locally good exponents differs from δ_Y(C)N by at most L_Y=o(N), uniformly over C. In particular these retained shifts have ≥(δ0−o(1))N local witnesses.

For the actual high-square failures, note 2^n+C≤3X. For each fixed n≤N and each odd prime p>Y with p≤sqrt(3X), at most X/(2p²)+1 odd shifts X<C≤2X have p²|2^n+C. Thus over odd C in the interval the expected number of exponent rows lost to ANY such high prime (even among all N rows, not only locally good) is
    ≤ N [Σ_(p>Y)1/p²+O(X^(−1/2))]=o(N).
This is a direct integer count and uses the controlled exponent height. Markov shows that for all but o(1) of the odd C, at most any fixed positive fraction of N rows are lost. For (a) choose loss δ0 N/4 and local period error δ0 N/4, giving ≥δ0 N/2. For (b), δ0=.19, choose loss .005N and local error .005N, giving ≥.18 N. The lower density claims follow. For every fixed N0 one may omit n≤N0 at an o(N) cost (use slightly smaller constants if needed).

## Scope

Both conclusions are about varying actual positive C and finite controlled exponents n≤log_2 X. They go beyond the fixed-M qualitative density but do NOT give one fixed shift with infinitely many squarefree terms, nor arbitrary-shift recurrence. No exchange of countably infinite positive-density statements is used. The prior finite-cover probability bound and this controlled witness theorem are compatible with property P for the powers of 2.


# Improved entropy constant by the always-unconstrained 2-adic coordinate

Addendum to the controlled witness theorem above. The 2-adic exponent coordinate is always unconstrained in the ordinary square-avoidance law for odd C, since 2 never divides 2^n+C. Thus for every d the conditional class upper bound is
     Q(n=a mod d) ≤ 1/[φ(d)·2^{1_{2|d}}],
rather than 1/φ(d): the product of conditional inflation factors only includes odd primes. Applying this only to the ordinary entropy alignment in equation (1) improves the uniform entropy bound to
     H0' = Σ_(q odd) 1/[(q−1)φ(d_q)·2^{1_{2|d_q}}].
Keep the previous conservative native weight estimates unchanged, so all previous exceptional-density bounds remain intact.

Repeat the exact head totient/order census from the main proof with denominator
     den=(p−1)*phi[d]*(2 if d%2==0 else 1).
At scale10^12 the exact upward-rounded sum for q≤10^6 is 466198074766 (independently computed in JS; parent also obtained unrounded .466198035028). The unchanged rigorous Rosser–Schoenfeld tail bound .723 gives H0'<1.19.

With epsilon=.985, binary entropy ≤.078, so on the same ≥1−10^(−22) Haar good shift probability bank as before, actual truncated Haar-safe exponent fraction
     δ_Y ≥ exp(−(1.19+.078)/.985) > .27.
For example (1.268/.985)<1.29 and e^1.29<100/27, both with slack. The finite-modulus and actual high-square tail transfer in the main proof now gives ≥.26 N actual squarefree witnesses among 1≤n≤N=floor(log₂ X) for a fraction ≥1−10^(−22)−o(1) of positive odd shifts C∈(X,2X]. At exceptional bound10^(−3850) the previous positive constant c0 likewise improves, though remains unnecessarily tiny. No fixed C inference. Independent exact head confirmed.
## Sharper elementary tail, yielding the strongest witness fraction .36N

For every prime ell≥7, ell/(ell−1)≤ell^(1/12): at ell=7 this is 7^11≤6^12, and the left side decreases while the right increases. The primes2,3,5 each contribute at most their factor [ell/(ell−1)]ell^(−1/12)>1, so for all positive d,
     d/φ(d) ≤ C d^(1/12),  C=(15/4)·30^(−1/12)<2.825.
Since d_q≥log(q+1)/log2, at q>U=10^6 the entropy term (even-coordinate improvement optional in the tail) is at most
     1.000002 C (log2)^(11/12)/[q (log q)^(11/12)].
Apply the same primary Rosser–Schoenfeld (3.9) dyadic bound. Setting t0=log U, total remaining tail is at most
     1.400003 C (log2)^(11/12) [t0^(−23/12)+(12/11)t0^(−11/12)/log2] < .423.
For explicit rational slack use log2<.694 and >.69, t0>13.8, t0^(−11/12)<.0902 and t0^(−23/12)<.00654 (each power comparison verified by raising to the 12th power). The front constant is <1.400003·2.825·.694^(11/12)<2.83. Hence the displayed bound is <2.83(.00654+(12/11)·.0902/.69)<.423. The exact even-coordinate head .466198074766 then yields H0'<.90.

At the same exceptional density10^(−22), epsilon=.985 and h(.985)<.078, actual truncated Haar-safe fraction δ_Y≥exp(−(.90+.078)/.985)>.37: the exponent is <.993, and e^.993<2.719/1.007<100/37 by e<2.719 and e^.007≥1.007. Keeping the finite-modulus and high-square-tail losses below .005 N each gives at least .36 N actual squarefree rows n≤N=floor(log₂X) for fraction ≥1−10^(−22)−o(1) of odd integer C∈(X,2X]. This is the strongest constant, replacing .26N above. No fixed C conclusion. Numerical slack independently checked.

## Longer exponent window and simultaneous fixed-sign counts for most varying shifts

Set K=log₂ X and N=floor(2K−sqrt K), so N=(2−o(1))K and 2^N=o(X²). For the positive sign use the whole exponent interval 1≤n≤N. For the negative sign use the interval floor(log₂(2X))<n≤N, of length N_−=(1−o(1))K, so every 2^n−C is positive for X<C≤2X. For uniform odd profinite C the active native classes for negative sign use C rather than −C, each still has independent probability d_p/p²; all entropy bounds and native-weight exceptions apply verbatim for either sign. No independence of the two sign-events is asserted; their exceptional probabilities add by the union bound.

Use the same Y=o(loglog X), Y→∞, finite shift modulus and exponent period exp(O(Y))=o(K). For each sign's retained shift class the locally safe count in its specified exponent interval is ≥(.37−o(1)) times its length. For either sign all positive values considered are ≤2^N+2X, so the high-square loss per exponent averaged over actual odd C∈(X,2X] is bounded by Σ_{p>Y}1/p²+O(sqrt(2^N+2X)/X)=o(1). Markov, applied to each sign, deletes o(1) of shifts with more than .005 of that interval's length lost, as before. Thus for at least 1−2·10^(−22)−o(1) of actual odd C∈(X,2X], simultaneously there are ≥.36 N=(.72−o(1))log₂ X distinct positive-sign squarefree rows 2^n+C, and ≥.36 N_−=(.36−o(1))log₂ X distinct negative-sign squarefree rows 2^n−C (not necessarily common n). These are controlled counts in a growing exponent window, with a genuinely integer high-prime tail. This is still a statement about varying C; no fixed-shift infinitude or property P inference. 
