# Quantitative distribution and exact support of the ordinary extra part in both actual dyadic rows

28 December 2026. AI-assisted proof note. Unconditional (no Ogarko input), no control of Wieferich factors or full squarefree rows. Improves the tail constant in the published [simultaneous ordinary-square avoidance note](fermat-simultaneous-ordinary-square-avoidance.md), which obtained exp(−(1/2−o(1))sqrt(T log T)) for the ordinary square-root part across all levels. Here we bound the potentially larger ordinary extra part with twice the coefficient, and identify the exact support of the two-sign limiting law.

For each odd ordinary prime p (base-2 non-Wieferich, i.e. v_p(2^(p−1)−1)=1), write d_total=ord_p 2=2^(r_p) d_p with d_p odd. Write n=2^s u, u odd. Define the ordinary extra part of each actual row by

    E_±(n)=∏_{p ordinary} p^max(v_p(2^n±1)−1,0).

By elementary LTE, the exact formulas are
    E_+(2^s u)=∏_{p ordinary, r_p=s+1, d_p|u} p^v_p(u),
    E_−(2^s u)=∏_{p ordinary, r_p≤s, d_p|u} p^v_p(u).
The two products are coprime, and both divide the all-level maximum ordinary extra part
    E_*(u)=∏_{p ordinary, d_p|u} p^v_p(u),
which equals E_−(2^s u) for every sufficiently large s for the fixed u, and divides u. The earlier square-root part L(u) divides E_*(u); the latter may strictly exceed it. These are extra valuations beyond the first; omitting Wieferich primes and dividing by E_± gives the exact squarefree ordinary prime component, a structural identity only.

## 1. Uniform rank-tail inventory

We recall the elementary rank inventory and give a complete estimate. On Q≤p<2Q, for any exact order m=ord_p 2, the number of such primes is O(min(m/log Q,Q/m)). The first bound follows because all p divide 2^m−1, the second from p≡1 mod m and m≤2Q. Fix an odd rank d. Sum over the geometric sequence m=2^r d, splitting at sqrt(Q log Q), to obtain O(sqrt(Q/log Q)) primes for that d, uniformly even if one ignores the ordinary condition. Therefore

    Σ_{Q≤p<2Q} 1/(p d_p) << sqrt(log Q)/sqrt Q,
    Σ_{p>Y} 1/(p d_p) << sqrt(log Y)/sqrt Y.             (1)

Finite small Q,Y absorbed into the constants. A p contributes to E_*(u) only if p d_p|u, since p∤d_p. In the finite sample of odd u≤X, a fixed odd divisor b has proportion ≤2/b: the number of odd multiples is at most X/(2b)+1 and the denominator is at least X/2 (if b>X there are none, otherwise use the extra 1 absorbed by a constant, or the exact floor formula gives 2/b). Thus (1) immediately bounds the probability of any contributor p>Y, uniformly X. This reproduces the earlier summable tail (and gives O(X sqrt(log Y)/sqrt Y) absolute tail over all n≤X by the odd-part mixture).

For the two actual signs alone one can sharpen this elementary suffix using total order rather than odd rank. In a dyadic p∼Q, #p with total order≤D is O(D²/log Q), by the product ∏_{m≤D}(2^m−1); also O(Q/log Q). Summing 1/m over dyadic m bins gives Σ_{p∼Q}1/ord_p2 << sqrt Q/log Q. An actual repeated ordinary p requires n divisible by p ord_p2 for minus, or p ord_p2/2 for plus, so there is no +1 counting loss. Hence

    #{n≤X: some ordinary p>Y has p² | (2^n+1)(2^n−1)}
       << X /(sqrt Y log Y).                           (2)

In particular on n in [X,2X], the ordinary prime suffix above n^δ is squarefree outside O_δ(X^(1−δ/2)/log X) rows for every fixed δ>0. This is not a statement about nonordinary primes.

## 2. Sharper upper tail by conditioning on the largest contributor

For odd v≤N, let S_q(v)=∏_{p≤q}p^{v_p(v)}, including only odd p automatically. For 0<θ≤1/4, the positive divisor expansion gives uniformly in N

    E_N S_q(v)^θ ≤ 2 ∏_{3≤p≤q}(1−1/p)/(1−p^(θ−1)).

Indeed the generalized Jordan function J_θ has J_θ(p^a)=p^(θa)−p^(θ(a−1))≥0, and S_q(v)^θ=Σ_{d|S_q(v)}J_θ(d); bound the probability of odd d|v by 2/d and extend the sum. If z=θ log q, the logarithm of this bound is O(e^z) uniformly: the logarithm of each ratio is O((p^θ−1)/p), and p^θ−1≤θ(log p)p^θ; Chebyshev summation gives θ Σ_{p≤q}log p / p^(1−θ) << q^θ. The constants are absolute.

Now condition on q being the largest prime contributor to E_*(u). Necessarily u=q d_q v for odd v. On this event

    log E_*(u) ≤ log S_q(u)
               ≤ log(q d_q) + log S_q(v)
               ≤ 2 log q + log S_q(v).

For every such q, simply retain the condition q d_q|u and discard all other contributor conditions after imposing this upper bound. Markov in the remaining sample of odd v≤X/(q d_q), together with its uniform smooth moment bound, gives

    Pr_X(q largest contributor and log E_*(u)>T)
       << 1/(q d_q) · exp(−θ(T−2log q)+O(exp(θ log q))).       (3)

A q with q d_q>X contributes no rows. The key is that the reciprocal-rank cost and smooth-moment cost multiply, rather than being separate union-bound terms.

Let S=sqrt(T log T) as T→∞. Split the primes into three ranges:
* Small log q≤(log T)^2: use θ=min(1/4,1/(2log q)); exp(θ log q) is bounded, and θ(T−2log q) >> T/(log T)^2. Sum the finite reciprocal weights (1). This gives exp(−ω(S)).
* Large log q≥2S: the unconditional contributor bound (1) is exp(−S+O(log S)).
* Intermediate (log T)^2< l=log q<2S: choose θ=log(T/l)/l. It lies in (0,1/4) uniformly for large T. The logarithmic factor in (3) is at most
    −(T/l)(log(T/l)−C)+2log(T/l)
    ≤ −(1/2−o(1)) T log T/l + o(S),
since l≤2sqrt(T log T) and hence log(T/l)≥(1/2−o(1))log T uniformly. On each dyadic q-block Q≤q<2Q, l=L+O(1), L=log Q≫(log T)^2 near the lower endpoint (one can enlarge the interval by log 2 harmlessly). Combine this factor with the reciprocal weight in (1), whose logarithm is −L/2+O(log L). The resulting decay exponent is at least
    L/2 + (1/2−o(1)) T log T/L − o(S)
        ≥ (1−o(1)) S
by AM–GM, uniformly over the intermediate blocks. There are O(S) such blocks, so summing does not change the leading exponent. Endpoint blocks can be assigned by splitting at the exact cutoffs; the same bounds apply to their subsets.

Combining all three ranges proves, uniformly for X and odd u≤X,

    Pr_X(log E_*(u)>T) ≤ exp(−(1−o(1))sqrt(T log T)).      (4)

This doubles the coefficient 1/2 in the earlier union-of-smooth-and-large-prime argument, and bounds a larger divisor than its square-root part. The constant in the o(1) and the threshold are absolute. Every fixed logarithmic moment has uniformly vanishing tails: by layer-cake integration (4), for any fixed k≥0, E[(1+log E_*)^k 1_{log E_*>T}]→0 uniformly in X. The distribution for unrestricted n≤X is a mixture of the odd samples u≤X/2^s, so the same uniform bound holds for E_*(oddpart n), for E_±, and for E_+E_−. In particular the whole ordinary extra part is small for almost all n, but this does not constrain Wieferich square factors.

## 3. Exact joint limiting law and logarithmic moments

Let (V_ell)_ell over all rational primes be independent random variables with geometric valuations Pr(V_ell=j)=(1−1/ell) ell^(−j), j≥0. Put S_2=V_2, and interpret d_p|U to mean V_ell≥v_ell(d_p) for all odd ell|d_p (U here is just the valuation vector, not an ordinary finite random integer). Define random products by the same formulas as E_± with s=S_2 and v_p(u)=V_p. Borel–Cantelli with Σ1/(p d_p)<∞ proves they, and the all-level maximum E_*, have finitely many contributors almost surely.

For fixed Y, all factors p≤Y are determined by finitely many valuation variables (primes dividing p or d_p, and 2). Truncate their valuations at a fixed H above all needed thresholds; the joint limiting distribution of this finite truncated vector is exactly the independent geometric law by CRT. The probability any of these valuations exceeds H is bounded uniformly by a finite sum of ell^(−H) up to an absolute constant. The probability of any omitted contributor p>Y is bounded by (1) uniformly in finite samples and in the limit. First let X tend to infinity for fixed Y,H, then H,Y tend to infinity; this proves convergence in total variation of the actual discrete pair (E_+(n),E_−(n)) under uniform integers 1≤n≤X to the random products just defined. The same holds jointly with E_*(oddpart n), or conditional on any fixed s (uniform odd parts). The stronger tail (4) and uniform integrability permit expectation convergence for every fixed function bounded in absolute value by a polynomial in the logarithms of these variables. This refines the prior all-color square-root part law.

For instance, since p∤d_p and Pr(d_p|U)=1/d_p, E V_p=1/(p−1), Pr(S_2=r_p−1)=Pr(S_2≥r_p)=2^(−r_p) for r_p≥1, we get the exact limiting logarithmic means

    E log E_+ = Σ_{p ordinary, r_p≥1} log p/[ord_p(2)(p−1)],
    E log E_− = Σ_{p ordinary} log p/[ord_p(2)(p−1)],
    E log E_* = Σ_{p ordinary} log p/[d_p(p−1)].

All converge by (1) with the harmless log p weight. The minus mean is strictly larger than the plus mean, for example p=7 is ordinary and has odd order 3. The full pair law is not asserted independent. They are coprime pointwise. If desired, pairwise second logarithmic moments follow explicitly: for p≠q put D=lcm(d_p,d_q), A=v_p(D), B=v_q(D). The odd-input factor equals

    E[V_p V_q 1_{D|U}] = (A+1/(p−1))(B+1/(q−1))/D,

by geometric memorylessness. Multiply by the joint 2-adic rank event: for plus-plus, probability 2^(−r_p) if r_p=r_q≥1 and zero otherwise; minus-minus 2^(−max(r_p,r_q)); plus-minus 2^(−r_p) if r_p>r_q and zero otherwise. For p=q the mixed plus-minus term is zero, and same-sign uses d_p^(−1)(p+1)/(p−1)^2 times its rank probability. The double sums converge by the proven moments.

## 4. Every realizable ordinary extra pair is a positive-density atom; finite support test

Fix s≥0 and positive odd integers A,B proposed as the pair (E_+,E_−). The pair is impossible unless A,B are coprime and every prime dividing AB is ordinary. Assume these conditions, and put

    D = lcm(A,B, d_p for p dividing AB).

Then the pair is realizable on an actual exponent with v_2(n)=s if and only if its actual value at the single exponent n=2^s D equals (A,B). The forward implication: if a witness is n=2^s u, all rank divisibility conditions force D|u. For fixed s the two E products are monotone under divisibility of odd input (the local rank condition persists, and valuations increase). Thus E_±(2^s D) divide the corresponding E_±(2^s u). Conversely D contains A and B, and contains all needed d_p, so each assigned prime occurs at its assigned exponent at least its prescribed multiplicity in E_±(2^s D). Equality follows. The reverse implication is immediate.

This is an effective finite test using only ordinary status and orders of primes dividing D, not factorizing any exponential row: these local quantities can be computed by modular powering and factoring the finite numbers p−1. If s is unrestricted, only finitely many s need be tested: s=0 through 1+max_{p|D}r_p (empty max treated as0); at all larger s every relevant p is minus-eligible and none plus-eligible.

Every realizable pair at the fixed s has strictly positive natural density among the exponents of that 2-adic valuation, not just one occurrence. To see this fix the above D. For a large cutoff L containing all prime factors of D, restrict to odd inputs u=D v with v odd and coprime to every odd prime ≤L. Their relative density among odd inputs is

    (1/D)∏_{3≤p≤L}(1−1/p) >> 1/(D log L)

by Mertens. For every p≤L, the valuation v_p(u) equals v_p(D). If p divides D, all prime factors of d_p are <p≤L, so d_p|u iff d_p|D. If p does not divide D, it cannot contribute because v_p(u)=0. Hence all contributions up through L are fixed exactly at the desired pair. Subtract the unconditional exceptional density of inputs with any contributor p>L, bounded by C sqrt(log L)/sqrt L from (1), which is o(1/(D log L)) for fixed D large L. This leaves a positive lower density of the exact pair. The total variation limiting law already proves its natural density exists. The same argument also applies to any value of the all-level maximum E_*, by testing D=lcm(A,d_p:p|A).

Consequently the support of the limiting discrete pair law is exactly the set of actual realized pairs, every single realizable pair is a positive atom, and there is a finite effective realizability test. In particular the pair (1,1) is a positive atom (also follows from the stronger prior numerical ordinary-avoidance density certificate). This is a statement about ordinary extra factors only: a row with pair (1,1) can still have base-2 Wieferich square divisors in either sign.

## Scope

The upper tail coefficient in (4) is genuinely sharper than the earlier 1/2 union-bound coefficient; we count the rank cost together with the smooth-part cost conditional on the largest contributor. No matching lower tail or finite positive power moments are claimed (the prior note gives some infinite positive power moments for its smaller square-root product under named analytic inputs). The joint support characterization concerns exact extra valuations at ordinary primes; it must not be used to claim wholly squarefree rows, or recurrence of actual nonordinary owners.
## 5. More explicit exponent and finite-base multiplier extension

The proof of (4) in fact gives an absolute C such that for all sufficiently large T,

    Pr(log E_*>T) <= exp(−sqrt(T(log T−loglog T−C))).

Indeed in the intermediate range l≤2sqrt(T log T), the bound log(T/l)≥(log T−loglog T)/2−log 2 holds, and the smooth moment error is O(T/l). Thus the decay exponent after including rank cost is at least L/2+ T(log T−loglog T−C_0)/(2L)−O(log T), uniformly (replace l by L+O(1) and absorb the error in C_0 since L≫log²T). AM–GM gives the displayed square root with C_0; dyadic summation costs O(log T) in the log probability and this is absorbed by increasing the absolute constant C because the decrease of the square-root expression on increasing C by a fixed positive number has order sqrt(T/log T)≫log T. Small and large ranges are stronger as before.

More generally let S be any fixed finite set of primes containing 2, and let a_1,...,a_k be fixed integer bases ≥2 each divisible by every prime of S (they may have extra prime factors). Sample S-coprime positive u uniformly up to X. For a prime p∉S not dividing a_i that is non-Wieferich for that base, write ord_p(a_i)=A_{i,p}d_{i,p}, where A is S-smooth and d prime to S. Consider actual tests a_i^{m u}±1 for every S-smooth multiplier m. At an ordinary prime in a given test, its extra valuation is v_p(u) by LTE (p∉S), and maximum eligibility over all multipliers and both signs is exactly d_{i,p}|u. Indeed necessity follows from the order, and the minus test at multiplier A realizes it. Define the maximum product E_{S}(u) by retaining each prime p only once if it is ordinary for at least one eligible base i, exponent v_p(u); this bounds the ordinary extra part in every test (nonordinary for a particular base is not covered).

For p in [Q,2Q] and fixed d, there are O_S((log Q)^|S|) possible S-smooth A≤2Q/d. Each exact order A d supports at most O_{a_i}(min(Ad/log Q,Q/(Ad))) primes by the same product-height and progression bounds, hence O_{a_i}(sqrt(Q/log Q)). Summing over d and the finite bases gives

    Σ_{i} Σ_{p∼Q} 1/(p d_{i,p}) <<_{S,bases} (log Q)^(|S|+1/2)/sqrt Q.

This changes only the O(log log Q) logarithmic term in the rank cost. For the largest retained contributor q choose one eligible base tag i and write u=q d_{i,q} v; q d≤q² and v still S-coprime. The uniform S-coprime sample has divisibility probabilities ≤C_S/b for b coprime to S (by the elementary periodic count, with a constant covering bounded samples), so the smooth moment bound is unchanged up to a fixed factor and omits primes in S. Now the same conditioning and sum over finitely many base tags gives exactly the improved leading coefficient 1 in (4), even the refined displayed exponent with constants depending on S and the finite bases. This is a bound for the maximum over infinitely many multipliers, not merely a fixed finite test list, and retains each ordinary prime once even if eligible in more than one base. It is not a bound for nonordinary factors in those tests.

Finally for any fixed power-of-two shift ±2^k, n>k, the odd-prime factors of 2^n±2^k are those of 2^(n−k)±1, exactly at the same depths. Thus all single-shift ordinary extra-part and suffix bounds transfer to a translated interval of n, and the maximum over any finite fixed list of such translations retains the leading tail coefficient 1 by a finite union bound. No claim about the forced even factor or about arbitrary odd shifts is made.
