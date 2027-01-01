# Phase-sensitive native mass improves finite-cover and controlled-witness exceptional density

1 January 2027. New conditional-on-ordinary-coordinate Chernoff bound: the mean actual probability mass of each native *phase*, rather than its uniform pointwise upper bound, is exactly 1/p². This improves both the finite-cover probability and the positive-uncovered-measure threshold, unlike previous smooth-cover cardinality results. It concerns actual integer shifts varying in an interval, not one fixed C with infinitely many squarefree rows.

Use the inputs from [the finite-cover theorem](dyadic-finite-square-cover-wieferich-barrier.md) and [the controlled-witness theorem](dyadic-many-controlled-squarefree-witnesses-most-shifts.md): Dorais–Klyve W prime-height search P0=6.7·10^15 (no unknown base-2 Wieferich primes ≤P0), known W orders 364 and1755, certified unknown native order floor d_p≥1229; triangular ordinary square-avoidance law with refined always-unconstrained 2-coordinate bound; exact head and elementary tail yielding entropy H0'<.90. No new density assumption on W, no GRH. For prime tail use the same Rosser–Schoenfeld (3.9) π(2x)−π(x)<7x/(5 log x), primary https://projecteuclid.org/journals/illinois-journal-of-mathematics/volume-6/issue-1/Approximate-formulas-for-some-functions-of-prime-numbers/10.1215/ijm/1255631807.pdf p.69.

## 1. Actual phase mass rather than its multiplicity bound
Fix any finite Y. For a uniform odd Haar shift C, expose only the C mod p² residues at ORDINARY primes p≤Y, with d_p=ord_p(2) and ord_{p²}(2)=p d_p. This determines the seedless ordinary-law Q=Q_{C,Y} on exponent profinite coordinates: at each ordinary p with an aligned tame contact on d_p, exclude its one forbidden digit modp, leave all higher digits uniform, otherwise leave all digits uniform. All unconstrained coordinates, including 2, are uniform. The law is finite-coordinate for any relevant exponent modulus, independent of C residues at NATIVE (Wieferich) primes.

Given this exposure, an unknown native prime q≤Y (or any q if desired) has exactly d_q possible active phases a mod d_q, each occurring with conditional probability 1/q². Indeed the map a→−2^a modulo q² is injective on these d_q classes, and C residue modq² is independent uniform. Otherwise it is inactive. Define its actual probability mass
    Z_q = Q(n≡a mod d_q) if active with phase a, and 0 otherwise.
Conditional on the exposed ordinary data, the Z_q are independent and
    E(Z_q | ordinary data) = q^(−2) Σ_(a mod d_q) Q(n≡a mod d_q) = 1/q².     (1)
There is no extra factor d_q/φ(d_q), because these phase probabilities sum to one exactly, even if Q is far from uniform. The conditional independence remains valid although Q itself depends arbitrarily on the ordinary residues.

The 2-adic coordinate is never constrained, so for any phase
    Q(n=a mod d) ≤ 1/[φ(d)·2^{1_{2|d}}].
The known native primes have d=364 (even, φ=144) and d=1755 (odd, φ=864); their combined actual Z weight is ≤1/288+1/864=1/216, whether active or not. For d≥1229 the denominator φ(d)·2^{1_{2|d}} is at least 576. Verify by exact totient sieve through N=2·576²=663552; beyond that use φ(d)≥sqrt(d/2) as in the prior proof. This standalone exact checker gives the minimum, attained at 1260 and1365:
    N=663552
    phi=list(range(N+1))
    for p in range(2,N+1):
        if phi[p]==p:
            for n in range(p,N+1,p): phi[n]-=phi[n]//p
    assert min(phi[d]*(2 if d%2==0 else 1) for d in range(1229,N+1))==576
The same range was independently computed by a JS exact integer sieve (all values <2^53). Thus Y_q=576 Z_q for unknown native primes lie in [0,1].

Use (1) and drop the W condition in the expectation. The dyadic Rosser–Schoenfeld tail gives
    μ := Σ E(Y_q | ordinary data)
        ≤576 Σ_(prime q>P0) q^(−2)
        ≤576·(14/5)/(P0 log P0) <6.8·10^(−15).                      (2)
Indeed in (2^j P0,2^{j+1}P0] each q costs at most (2^j P0)^−2, the prime count at most (7/5)2^j P0/log(2^j P0), and sum the geometric weights using log monotonic. The last inequality follows already from P0=6.7·10^15 and log P0>36. This is UNIFORM conditional on all ordinary data; no interchange of infinitely many integer residue constraints is needed.

For any t>0, convex chord e^{ty}≤1+(e^t−1)y for y∈[0,1] and conditional independence give
    E exp(t ΣY_q) ≤ exp((e^t−1)·6.8·10^−15).
Integrate out ordinary data. For A_Y the exponent event avoiding *all* square contacts p≤Y, Q(A_Y)≥1−Σ_(native p≤Y) Z_p by union bound. Hence for every fixed 0<ε<215/216,
    Pr(Q(A_Y)<ε) ≤ exp(−576 t(1−ε−1/216)+(e^t−1)·6.8·10^−15).     (3)
For equality threshold, the same bound applies with ≤ε by ordinary Markov. This holds uniformly for each finite Y. No independence between the positive and negative sign contact laws is required; use the same bound separately and union if simultaneous counts wanted.

## 2. Explicit strengthened exceptional probabilities and witness fractions

At ε=1/2000, t=39, e^39<9·10^16. The exponent in (3) is <−39·(576(215/216−1/2000))+612 <−21736, hence probability <10^−9400 using log10<2.31. This also bounds finite-cover probability: if the finite p≤Y tests cover every exponent then Q(A_Y)=0, and the events of a cover by primes ≤Y increase to the event of some finite cover. Thus the improved finite-cover probability is <10^−9400, beating the former 10^−5400 cardinality bound while also controlling a positive safe threshold. By the previously proved finite-representative actual shift transfer, the density for every fixed M,N0 of odd positive shifts with at least M squarefree rows beyond N0 exceeds 1−10^−9400; no countable intersection is taken.

At ε=.985=197/200 and t=34, threshold 576(.015−1/216)=5.97333..., e^34<6·10^14, exponent <−34·5.9733+4.08<−199. The exception is <10^−85. With H0'<.90 and binary entropy h(.985)<.078 as previously verified, the ordinary relative entropy inequality implies uniform local Haar-safe fraction
    δ_Y = uniform Haar exponent mass of A_Y ≥ exp(−(.90+.078)/.985) >.37.
At ε=.992=124/125 and t=33, threshold 576(.008−1/216)=1.94133..., e^33<2.2·10^14, exponent <−33·1.9413+1.496<−62.56. The exception is <10^−26. Since binary entropy h(.992)≤.008 log125+.008<.047, here
    δ_Y ≥ exp(−(.90+.047)/.992) >.384.
Indeed .947/.992<.955 and e^.955<2.719/1.045<100/38.4. These bounds use the binary entropy inequality q log(1/δ_Y)−h(q)≤D(Q||Haar) and q≥ε>.5, so h(q)≤h(ε). At ε=1/2000 one instead uses h≤log2 to obtain an absolute positive δ0 albeit tiny.

Apply the exact previous finite-residue/period transfer: Y→∞ arbitrarily slowly with Y=o(loglog X) so shift local modulus exp(O(Y))=X^o(1), exponent period exp(O(Y))=o(log X). For actual odd integer shifts C∈(X,2X], total variation from finite Haar shift residues is o(1). Local good count on any exponent interval of length comparable to log X is therefore (δ_Y−o(1)) times that length for retained shifts. For positive sign n≤(2−o(1))log_2 X (take subtraction sqrt(log_2 X) from 2log scale), all values ≤o(X²), so per-exponent mean high-square loss is O(Σ_{p>Y}1/p²+sqrt(max value)/X)=o(1); by Markov only o(1) of shifts lose any fixed positive fraction of exponent rows. For negative sign take floor(log_2(2X))<n≤same upper cutoff, so values positive, same tail bound. Thus:
- for fraction ≥1−10^−9400−o(1) of positive odd shifts, a fixed positive constant times log_2 X controlled squarefree witnesses; simultaneously both signs with union factor two (on their respective positive-value intervals);
- for fraction ≥1−10^−85−o(1), at least .36 of the entire controlled exponent interval squarefree rows;
- for fraction ≥1−10^−26−o(1), at least .38 of that interval squarefree rows, by keeping losses below .004 fraction. Both signs simultaneously with twice the exception.
The previous named Pandey short-interval squarefree theorem can extend the controlled interval to any fixed λ<1/θ (θ=1/5−1/90935), by the prior published argument using its asymptotic to subtract finite local-safe counts and high tail. We do not re-prove that recent external input. With that OPTIONAL named input the new .38 fraction applies up to 5log_2 X as well; without it the elementary ~2log window is unconditional. The local exceptional probability is unaffected by the choice of exponent window.

## 3. Optional deterministic phase-specific improvement to the finite-cover necessary weight

For a fixed C and finite ordinary constraint set O, a native class E={n=a mod d} admits a finer weight than the previous bound 1/[φ(d)2^{1_{2|d}}]. This uses actual phase compatibility of its order and the smaller ordinary orders. At each constrained ordinary p∈O with p|d, let I_p indicate the tame alignment condition n≡b_p mod d_p (b_p its actual accepted tame phase). If a constraint is never active drop it from O. Write O_d={p∈O:p|d}. For S⊂O_d define L_S=lcm(d,d_p for p∈S). Retain S only when its tame congruences I_p=1 are mutually compatible with E. Then
    Q(E) ≤ (1/d) Σ_(compatible S⊂O_d)
              [ ∏_(p∈S) 1/(p−1) ] · (d/L_S)
              · ∏_(r|L_S,r∤d,r∈O) r/(r−1).                    (4)
Incompatible subsets contribute zero. Also if E implies any full forbidden ordinary exponent congruence mod p d_p, then Q(E)=0 exactly, regardless of (4).

Proof on finite coordinates of adequate precisions. Generate a modified version of Q by forcing at each prime dividing d the prescribed residue digits of E; all its higher digits independently uniform, ignoring any ordinary exclusion of the forced initial digit. At other primes sample as under Q conditional on earlier digits. By sequential probability multiplication, the original Q(E) is the expectation under this forced-digit process of the product of the likelihood factors for the forced residues. Each prime dividing d contributes its original unconditioned uniform factor p^−v_p(d) times inflation ≤1+(1/(p−1)) I_p if constrained ordinary; if the forced digit is forbidden, the actual likelihood is zero and this upper estimate still valid. Unconstrained primes contribute just their uniform factors. This equality with likelihood factors is simply finite conditional-probability expansion at each step; ignoring forbidden forced digits after a zero likelihood only defines the forced sampler on branches making zero contribution.

Thus Q(E) ≤ d^−1 E_forced ∏_(p∈O_d)(1+(1/(p−1))I_p), and expand subsets. In the forced process, a compatible collection I_p=1 imposes a single congruence modulo L_S, with the d part already prescribed. Extra higher digits at primes already dividing d remain uniform. At primes outside d, the ordinary coordinate bound gives probability ≤r^−v_r(L_S) times r/(r−1) when constrained, otherwise just uniform. Applying these conditional upper bounds in increasing order gives exactly the extra factor (d/L_S)∏ displayed in (4). This factor is at most one (for each new constrained prime r, r^(−v)r/(r−1)≤1). So (4) never exceeds the earlier uniform bound and can be strictly smaller when tame constraints require extra moduli or conflict. It is explicit in the actual finite bank's phases and periods; any finite cover of the exponent line must have the sum of its native phase weights (4) at least one by union bound on Q. This is a deterministic finite-cover screen, not a claim of an infinite covering contradiction. The probabilistic improvement §§1–2 did not need (4); the phase partition identity (1) was enough.

All results separate finite cover, positive Haar-safe fraction, controlled actual integer-shift witnesses, and fixed-shift infinitude. Nothing here takes a countable intersection of density statements or settles the original fixed-shift property P question.
