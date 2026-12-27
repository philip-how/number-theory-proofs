# Actual simple-prime mass beyond the 3/2 scale and many-simple-factor transfer

*AI-assisted proof note, December 2026.* These statements concern the actual integer n!+s, s=±1, not a random or profinite substitute. Part I's small-factor estimate is elementary; the optional global simple-mass lower bound invokes the previously named externally checked cyclic height theorem. Part II uses a bounded repeated-owner count at outputs. Neither solves fixed-shift squarefree infinitude.

## I. Elementary prime-averaged small-factor mass estimate

For n∈[X,2X] and S_n=n!+s, every prime factor p exceeds n. Define the ordinary logarithmic mass up to Y by

    L_Y(n) = sum_{p<=Y, p|S_n} log p,

counting distinct primes (no valuation multiplicity). For X large and X<=Y<=X², we prove

    sum_{X<=n<=2X} L_Y(n)
        << Y + X Y^(2/3) (log X)^(1/3).              (1)

This includes all parities and both fixed unit shifts (separately).

Fix a prime dyad [P,2P], P>=X/2, and consider the actual contact indices n∈[X,2X], n<p, with p|S_n. Order the indices for each p. First contacts cost O(P/log P) by the prime count upper bound. Adjacent gaps h>H cost O(X/H) per p by total span, hence O(XP/(H log P)). For each adjacent gap h<=H starting at n, the two factorial congruences give

    p | D_{n,h}-1,      D_{n,h}=product_{j=1}^h (n+j).

The positive integer D_{n,h}-1 is nonzero (n>=X>1), and its logarithmic size is <=h log(2X) when the endpoint is in the dyad. Thus it has at most h log(2X)/log P distinct prime divisors in [P,2P]. Count all such n,h (not merely those which become actual adjacent pairs), giving O(X H² log X/log P) possible short-pair incidences. Hence total contacts across these primes are

    << P/log P + XP/(H log P) + X H² log X/log P.

Choose H of order (P/log X)^(1/3), rounded to a positive integer. For P<=2X² and P>=X/2 this is between 1 and X for sufficiently large X. Multiplying by log(2P), the weighted ordinary factor mass in the prime band is

    << P + X P^(2/3) (log X)^(1/3).

Dyadically sum the prime bands covering (X,Y], using geometric convergence of positive powers. This proves (1). No polynomial resultant or unknown distribution of factorial residues is required: the proof uses actual integer transfer differences.

For fixed eta>0 take Y=X^(3/2)(log X)^(1-eta), which lies in [X,X²] eventually. Then RHS of (1) is O(X²(log X)^(1-2eta/3)) (the Y term is smaller for large X). Therefore

    #{n∈[X,2X]: L_Y(n) > X (log X)^(1-eta/3)}
          << X/(log X)^(eta/3).                     (2)

Thus outside o(X) rows, the total distinct-prime logarithmic mass below Y is o(log(n!)). This applies without any bound on the number of simple primes or on their height. For a per-row threshold y=n^(3/2)(log n)^(1-eta), replace Y by a sufficiently large fixed multiple of X^(3/2)(log X)^(1-eta), to cover all n in dyad; same asymptotic.

Consequences:
- Every actual singleton exact-depth-two row with log p=o(log(n!)) has full simple-prime log mass log S_n-2log p=(1-o(1))log(n!). On density-one ambient rows the simple factors above n^(3/2)(log n)^(1-eta) alone therefore carry (1-o(1))log(n!), regardless of their number. More generally this holds for log full repeated part=o(log(n!)).
- For every fixed bounded prime depth E, log S_n<=E sum_{p|S_n}log p. Therefore outside o(X) rows all such bounded-depth inputs have some prime >n^(3/2)(log n)^(1-eta); no claim it is simple unless one knows a simple-mass lower bound.
- Optional named input: the published independently kernel-checked cyclic height specialization ([factorial-cyclic-quadratic-pair-tail.md](factorial-cyclic-quadratic-pair-tail.md), normalized version) gives log R_1(S_n)>=(517/3750)log(n!)-O(n), where R_1 is product of exact-once exterior primes. For unit shifts all primes dividing S_n are exterior. Combining with (2) proves that on density-one actual rows the simple primes ABOVE n^(3/2)(log n)^(1-eta) carry at least (517/3750-o(1))log(n!). In particular such rows have a genuinely valuation-one prime beyond that scale. This last consequence depends on the named verified theorem and is not asserted as elementary.
- Elementary (2) alone implies the total distinct prime count omega(S_n)<=(2/3+o(1))n on density-one ambient rows, since small factors have log p>=log n and mass o(n log n), while high factors each cost >(3/2-o(1))log n from log S_n. This count does not control the square owner number.

For provenance: the earlier repo factorial-average-residue-multiplicity-resultants.md also proves a prime-averaged contact fibre estimate O(M+(MN)^(4/5)) for M primes, N row window, via triple resultants. It gives the same 3/2 threshold for total log mass when weighted by logs and specialized to these dyads. The new proof of (1) is independent and simpler in the present actual fixed interval/target setting, using integer D-1 sizes; the factor-mass consequence and the owner-cap transport below are the substantive new applications. Do not claim novel general fibre exponent.

## II. Many-simple-factor mass transport under bounded repeated-owner capacity

Now restrict to odd inputs n∈[X,2X]. Assume that at every sufficiently large odd output row r, there are at most J distinct repeated prime factors, for fixed J; eventual genuine singleton ownership is the J=1 special case. No height cap or lower floor on valuation-one primes. Fix delta>0, lambda>0. Suppose at least lambda X actual odd input rows in arbitrarily large dyads have

    t_n >= (1/2+delta)n,

where t_n=#valuation-one prime factors. Then these inputs produce Omega_{delta,lambda,J}(X²) distinct actual exact-once reflected contacts, with prime asymptotic to its output index, and Omega_{delta,lambda,J}(X log X) different actual output rows.

Proof: pick a fixed 0<epsilon<1 so small that 1/(2-epsilon)<1/2+delta/2, and take Y=X^(2-epsilon). Each input has at most log S_n/log Y <= (1/(2-epsilon)+o(1))n simple factors >Y. Thus at least (delta/2-o(1))n simple factors lie <=Y. Discard primes q<=KX where K=sqrt(log X); their number per input is at most pi(KX)=o(X), by prime counts. We retain Omega_delta(X) contacts (n,q) per profile input with KX<q<=Y, so Omega_{delta,lambda}(X²) contacts in total.

Reflect r=q-1-n; r is odd, r/q→1 uniformly (n<=2X, q>KX), and q ordinarily divides r!+s by Wilson. The map (n,q)→(r,q) is injective. If this reflected output is repeated, it consumes one of the at most J repeated-prime slots at r<=Y. Since r>=KX-2X-1→infinity, all such outputs are within the assumed eventual capacity. There are only O(JY)=o(X²) repeated slots total. All other contacts therefore are distinct actual exact-once reflected contacts, giving the asserted Omega(X²) lower bound. A fixed output r receives only p in [r+X+1,r+2X+1], an interval of length X; Brun–Titchmarsh gives O(X/log X) distinct primes in it. Hence Omega(X log X) distinct output rows. This is a near-linear simple-prime proliferation theorem for **many** simple factors, no repeated-mass bound at inputs.

More general weighted budget: for q∈(KX,Y] ordinary input contacts whose reflected outputs are repeated, their total logarithmic mass across the dyad is at most J times the sum over odd r<=Y of log(r+2X+1), i.e. O(JY log(Y+X)). If absence of any unbounded near-linear exact-once outputs (meaning no sequence of simple primes q at odd m→infinity with q/m→1) is assumed, then for large X every q>KX ordinary input factor must have square reflection, as q/r→1 uniformly. For K=sqrt(log X), the low primes q<=KX have total ordinary mass O(X^(2/3)KX)=o(X² log X) by the elementary uniform fibre bound, or by (1). Taking Y=X²/(log X)^eta, eta>0 fixed, the weighted repeated-output budget is also o(X² log X). Hence, under bounded repeated-output capacity and absence of near-linear exact-once outputs, density-one input rows have o(log S) ordinary mass below n²/(log n)^eta (replace Y by a fixed dyadic constant). In particular t_n<=(1/2+o(1))n for almost all such rows; any known simple-mass lower bound is almost entirely carried above this near-quadratic scale. This is a necessary structural profile, not a proved global absence/presence of near-linear exact-once outputs.

The hypotheses on owner capacity and/or many-simple-factor density are actual properties of fixed-shift rows but not established universally. No conclusion of squarefreeness of an output is made; it may still have one or many unrelated repeated primes.


## III. General fixed polynomial/rational shifts and prime-power layer truncation

Fix a nonzero integer b and nonzero polynomial f∈Z[X], take S_n=b n!+f(n) and use |S_n| for positive logarithmic size for all sufficiently large n. This includes fixed rational shifts after clearing the fixed denominator (b>0,f=a constant), and fixed nonzero integer shifts (b=1). The estimates below are elementary, independent of the cyclic theorem.

For any actual common prime-power divisor q=p^e of S_n and S_(n+h), we have

    q | D_{n,h} f(n) - f(n+h),   D_{n,h}=product_{j=1}^h(n+j),

since S_(n+h)-D S_n=f(n+h)-D f(n). For n,n+h in [X,2X] and h>=1 this marker is nonzero for all sufficiently large X: f has fixed sign eventually and the ratio |f(n+h)/f(n)| is bounded uniformly on this dyad, while D>=X+1. Its log absolute size is O_f((h+1)log X). No p-unit cancellation assumption is needed, so the argument covers also primes dividing f(n) or b and cases n>=p. This local transfer marker is already present in Luca–Shparlinski/Lai (see Lai, Lemma 2.1).

Define the prime-power layer masses

    V_Y(n)=sum_{p^e<=Y, e>=1, p^e|S_n}log p,
    W_Y(n)=sum_{p^e<=Y, e>=2, p^e|S_n}log p.

The sums count each distinct power p^e as a layer with weight log p. For a fixed power q=p^e, order its actual contacts in [X,2X]; same first/long/short gap argument as section I, weighting by log p. In an individual short-gap marker, the sum of weights over ALL prime-power divisors q of the marker is <=log|marker| (prime-by-prime this is at most its exact valuation times log p). Thus across q in any band [P,2P] the weighted short pair charge summed over n and h<=H is O_f(X H² log X) for H>=1.

For V, weighted inventory of first contacts in [P,2P] is <=psi(2P)=O(P) by the Chebyshev bound (sum of log p over every prime power <=2P). Long gaps weighted O(XP/H). Optimize H~(P/log X)^(1/3) where P>=log X; smaller powers can be counted directly via psi(log X)=O(log X) per row. For Y<=X², summing the dyadic bands yields

    sum_{X<=n<=2X} V_Y(n)
       <<_f X log X + Y + X Y^(2/3)(log X)^(1/3).       (6)

This includes the ordinary mass bound even for general polynomials/rational shifts, but also counts actual prime-power layers. For W (exclude e=1), the weighted inventory is

    sum_{e>=2} theta((2P)^(1/e)) << sqrt P,

because e=2 dominates, and e>=3 bounded by O(P^(1/3) log P)=O(sqrt P). Long gaps weighted O(X sqrt P/H); short charge unchanged. Optimize H~(sqrt P/log X)^(1/3) for P>=log² X, count smaller directly O(log X) per row. For Y up to X³(log X)^3, H<X eventually. Hence

    sum_{X<=n<=2X} W_Y(n)
       <<_f X log X + sqrt Y + X Y^(1/3)(log X)^(1/3).  (7)

In particular for any fixed 0<eta<1, take Y_1=X^(3/2)(log X)^(1-eta), Y_2=X³(log X)^(2-eta). By (6), total V_{Y_1} << X²(log X)^(1-2eta/3); by (7), total W_{Y_2} << X²(log X)^(1-eta/3), lower-order terms negligible. Markov yields outside o(X) rows (e.g. O(X/log^(eta/6)X)), both V_{Y_1}(n) and W_{Y_2}(n) are o(log|S_n|). Fixed multiples cover per-row scales n instead of X.

Consequences:
- Density-one rows have negligible **all-layer** log mass from prime powers <=n^(3/2)(log n)^(1-eta), and negligible **repeated-layer** log mass from prime powers p^e<=n³(log n)^(2-eta), e>=2. This controls actual values with arbitrary large valuations, not just simple factors.
- Elementary dichotomy on these rows: either there is an ordinary prime factor >n^(3/2)(log n)^(1-eta), or a repeated prime-power divisor p^e>n³(log n)^(2-eta) for some e>=2. If both fail, ordinary log mass V first layer plus repeated log mass W account for all log|S_n| but are o(log|S_n|), contradiction. This is NOT an unconditional ordinary LPF bound at n^(3/2) for arbitrary valuations. The high-depth alternative is real and not ruled out.
- If every repeated prime power of the actual input is <=n³(log n)^(2-eta), then its full radical deficit is W_{Y_2}=o(log|S_n|) on density-one ambient rows. For fixed constant/rational shifts, ordinary small factors divide the fixed shift for large n with fixed valuations, so the simple mass is then (1-o(1))log|S_n|; more generally for polynomial f, even without fixed primes, the entire repeated log part is at most twice the radical deficit, so again simple mass is (1-o(1))log|S_n|. By the ordinary truncation the high simple factors above Y_1 alone carry (1-o(1))log|S_n|. In particular all genuine singleton p² profiles with p<=n^(3/2)(log n)^(1-eta/2) and arbitrarily many other simple factors satisfy the hypothesis; many repeated owners also allowed provided their maximum prime power is within the cutoff.

### A base-size versus depth truncation

For 1<=T and Y>=2, define

    U_{Y,T}(n) = sum_{p<=Y} min(v_p(|S_n|),T) log p,

where T is an integer depth threshold (possibly growing). This is the weighted contact count for every (p,e) with p<=Y and 1<=e<=T. First contacts sum <=T theta(Y)=O(TY); long gaps weighted O(XTY/H). For each short marker the total weight over this entire layer family still <=log|marker|, hence aggregate O_f(X H² log X). Optimize H~(TY/log X)^(1/3) when TY>=log X; smaller TY trivial O(X log X). In range TY<=X² we obtain

    sum_{X<=n<=2X} U_{Y,T}(n)
       <<_f X log X + TY + X(TY)^(2/3)(log X)^(1/3).    (8)

Thus if TY<=X^(3/2)(log X)^(1-eta), this truncated log mass is o(log|S_n|) on density-one ambient rows, uniformly for chosen T,Y. In particular density-one actual inputs must have either a prime >Y or exponent >T, and more strongly almost all total log mass lies in bases >Y or the valuation excess beyond T at bases <=Y. Taking T fixed (all actual exponents <=T on a given row) yields the n^(3/2) log^(1-eta) LPF scale up to constant T. This is elementary and avoids a claimed bound for all arbitrary depths.

Remaining obstacle: first-contact budget for very high powers p^e above the cutoff, or high-depth layers e>T even at a polynomial-sized base, is uncontrolled. These may carry most of log|S_n|. The truncation theorems cannot be used to assert simple mass or ordinary largest-prime scale for all polynomial shifts with unbounded depth.

## IV. Primary literature comparison and named theorem status

Li Lai, *On the largest prime divisor of n!+1*, Bull. Aust. Math. Soc. 113 (2026), 390–403, DOI https://doi.org/10.1017/S0004972725100543 . Theorem 1.1 shows limsup ordinary P^+(n!+f(n))/n>=1+9 log2 and positive lower density above smaller linear constants; Lemma 2.1 gives the nonzero integer transfer marker and Lemma 2.2 the classical O(interval length^(2/3)) contact bound. His improvement controls aggregate p-adic valuations in the linear prime regime. We use a simpler weighted truncation across all prime-power layers and do not replace his unrestricted ordinary LPF statement.

F. Luca and I. E. Shparlinski, *Prime divisors of shifted factorials*, Bull. Lond. Math. Soc. 37 (2005), 809–817, DOI https://doi.org/10.1112/S0024609305004923 , primary PDF https://researchers.mq.edu.au/files/62140524/Publisher%20version%20%28open%20access%29.pdf . Theorem 1 improves ordinary limsup ratio to 5/2; Theorem 2 gives eventual ordinary P^+>n+(1/4+o(1))log n. Transfer marker and interval-contact ideas have this provenance.

convariance, *Distinct prime divisors of polynomially shifted factorials*, Dec 2026, https://hexagonmath.org/pdf/2612.01395v1 . Theorem 1.1 reports distinct ordinary prime assignments except o(N) rows; Corollary 1.2 reports ordinary P^+>c n log n on lower density >=1-c for 0<c<1. This is an AI-generated preprint; no independent referee review claim. Our truncated factor mass / prime-OR-high-power dichotomy is different and does not claim unrestricted ordinary LPF improvement over it without an additional depth/simple-mass hypothesis.

The optional unit-shift simple-mass consequence in section I uses the named externally kernel-verified cyclic height theorem specialization, not classical ABC and not an elementary consequence of (6)–(8). The earlier repo proof factorial-cyclic-quadratic-pair-tail.md explicitly uses theorem term global_of_spectral @Spectral.inequality localBridge in OpenAI math commit d8a83e95f2784780115951f4e26343f0de305676 and MIT external verification report https://math.mit.edu/~drew/beal/ . Conditional on this named theorem and the prior exact specialization, its proved inequality log R_1^ext>= (517/3750)log(n!/|c|)-O(n) supplies a genuine simple-factor lower bound for fixed nonzero integer shifts. This yields density-one simple prime mass above n^(3/2)log^(1-eta)n for those fixed shifts using our elementary truncation. No such simple mass is asserted for general polynomial shifts without a separate validated theorem. We are not independently rechecking the Lean theorem here.
