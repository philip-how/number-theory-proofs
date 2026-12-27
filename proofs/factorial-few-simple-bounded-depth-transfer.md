# Few-simple-prime transfer from bounded-depth actual factorial rows, without simple-factor floors

*AI-assisted proof note, 27 December 2026.* Unconditional per-input transfer. No fixed-shift squarefree-infinitude theorem. In particular no a priori bound on a singleton square owner's height is needed.

Fix s=±1, odd n>=3, S=n!+s>1 and H=H_n-w_s (w_s=0 plus, 1 minus). Write R for the *full* repeated prime-power part product_{p^e||S,e>=2}p^e and list the distinct valuation-one primes q_1<...<q_t. Let

    C_rep = product_{p^e||S,e>=2} p^max(e-v_p(H),0),
    L = lcm(1,...,n),
    B0 = log C_rep + log L + log(t+|H|+1)+1.

All valuations v_p(H) at p|S are nonnegative (p>n). The prime number theorem gives log L~n, also log|num(H)|<=log L+O(loglog n)=(1+o(1))n. The [exact denominator compression theorem](factorial-reflected-double-square-harmonic-gap.md#exact-harmonic-denominator-compression-strengthened-27-dec-2026) proves that if a set G of simple primes has both actual square companions, then

    B = n!H/S - sum_{q in G}1/q

has denominator <= C_rep product_{q simple, q not in G}q, and H−B=sum_{q in G}1/q+sH/S. Since H has negative 2-adic valuation (unique largest power-of-two denominator in the harmonic sum, subtracting integer w_s does not affect it), and B has odd denominator, this difference is nonzero.

## 1. Exact suffix obstruction

Suppose for some 1<=j<=t that

    log q_j > B0 + sum_{i<j}log q_i.                      (1)

Take G={q_j,...,q_t}. If all these actual simple primes have square companions, the nonzero H−B has denominator dividing L C_rep prod_{i<j}q_i, giving absolute value at least its reciprocal. On the other hand, S>=q_j, so

    |H−B| <= (t+|H|)/q_j < 1/[L C_rep prod_{i<j}q_i],

by (1) and definition of B0, contradiction. Hence some q>=q_j in this suffix has a companion of exact valuation one. It has q>exp(B0)>=exp(log L) = exp((1+o(1))n), so q/output→1.

If no index violates (1), elementary doubling induction on partial sums gives

    log(S/R)=sum_i log q_i <= (2^t−1)B0.                 (2)

This also holds for t=0. Unlike earlier full-repeated-part suffix arguments, B0 here uses the exact harmonic-denominator residual C_rep, not R.

## 2. General bounded-depth theorem

Fix E>=1. Consider an input n in which every prime exponent of S is at most E. Fix K>1 (possibly depending on n slowly, as below). If any repeated prime p>Kn in the input fails a square companion, there is already an exact-once output at p>Kn, done. Otherwise every repeated p>Kn has both square companions, so the actual Wilson phase with U=S/p≡0 mod p gives p|num(H). Their distinct product divides |num(H)|. Low repeated primes lie in (n,Kn]. Thus

    log R <= E [ theta(Kn)-theta(n) + log|num(H)| ],
    log C_rep <= E[theta(Kn)-theta(n)] + (E−1)log|num(H)|.

The latter uses v_p(H)>=1 for every high repeated p. For fixed K, these imply

    log R <= (EK+o(1))n,    B0 <= (EK+o(1))n,

using theta(y)~y, log L~n, and t=O(n), |H|=O(log n). In particular log(S/R)~n log n. If (1) fails for every j, inequality (2) implies

    2^t >= (1-o(1)) log n/(EK), or
    t >= log_2 log n − log_2(EK) + o(1).                (3)

If (1) holds, the selected simple q_j>exp((1+o)n)>Kn for fixed K and gives an exact-once companion. Thus (3) is necessary if no input prime >Kn supplies an exact-once companion.

For fixed epsilon>0 (epsilon<1), suppose t <= (1-epsilon) log_2 log n. Choose K=(log n)^(epsilon/2)→infinity. The same argument uses uniform bounds theta(Kn)=O(Kn), log|num(H)|=O(n), giving log R=O_E(Kn)=o(n log n), B0=O_E(Kn), and

    2^t B0 = O_E(n(log n)^(1-epsilon/2)) = o(n log n),

contrary to (2). Hence a transfer prime p>Kn exists (either a repeated input p or a simple prime from the suffix). Both candidate outputs are actual ordinary contacts (reflected r=p-1-n or signed endpoint p-1/p-2), and since p/n→infinity each is asymptotically p. The stronger variable threshold t <= log_2 log n - omega(1) also suffices: choose K=sqrt(log n/2^t)→infinity, bounded above by sqrt(log n), giving 2^t K=o(log n) and K=o(log n). No fixed-shift simple-factor floor and no ABC are used.

Consequently, if infinitely many odd rows have bounded depths and t<=log_2 log n-omega(1), there are infinitely many unbounded actual outputs with a valuation-one prime p=(1+o(1)) times the output index. Contrapositively, absent any such near-linear exact-once outputs, eventual bounded-depth rows must have t>=log_2 log n-O(1) (for each fixed K use (3) with K sufficiently large so all output ratios <1+delta, where delta is a positive lower bound forced by absence of near-linear simple primes). This last statement is a necessary factor-count profile, not an assertion that t is actually small.

## 3. Genuine singleton depth-two sharpening with exponential transfer scale

Suppose S has exactly one repeated prime, of exact depth two: R=p². There is no owner-height assumption. If p>exp(n/2) and has an exact-once companion, we are done with transfer prime >exp(n/2). Otherwise:

- If p<=exp(n/2), log C_rep<=log p²<=n and log R<=n.
- If p>exp(n/2) and both companions square, p divides num(H), so log p<=(1+o(1))n; effective denominator exponent at most one, log C_rep<=(1+o(1))n, log R<=(2+o(1))n.

In both cases B0<=(2+o(1))n and log(S/R)~n log n. For any fixed eta>0, if

    t <= log_2 log n − 1 − eta,

then 2^t B0 <= (2^(-eta)+o(1)) n log n, contradicting (2). Hence some suffix index violates (1), giving an exact-once companion at q >= q_j > exp(B0)>=exp((1+o(1))n)>exp(n/2). (If transfer happens already at the owner p, its bound was imposed directly.) Therefore every sufficiently large odd genuine singleton depth-two row with that few simple factors supplies an actual companion exact-once prime at least exp(n/2), and its output index is asymptotic to the prime. This is a per-input unconditional result allowing an unbounded growing number of simple primes, without any polynomial bound on the owner or lower bound on the simple factors.

A closely related finite-count variant works for singleton p^e, 2<=e<=E, with high owner cutoff exp((e−1)n/e): if no high-owner transfer then C_rep<=exp((e−1+o(1))n), B0<=(e+o(1))n and log R=O_E(n); t<=log_2 log n−log_2 e−eta forces a transferred prime beyond that cutoff. The p² case is highlighted.

The proof uses the actual reciprocal/endpoint Wilson identity and exact harmonic denominator obstruction, but does not assume eventual unique owners or any output owner profile. It improves the earlier repo few-simple transfer relying on effective abc and t up to (1−epsilon)log_2 loglog n: bounded depths replace ABC here, and the loglog n threshold is larger. The conclusion is exact-one transferred primes, not squarefree outputs; another repeated prime can occur at any output.
