# Macroscopic separation of very high actual square-owner contacts

*Partial result for actual shifted-factorial owners. The estimates in this note assume the exact effective rational abc inequality (ABC*) below; the cited verification report records an external kernel-checked proof of that statement. The deductions here are not themselves Lean-formalized. No claim of unrestricted squarefree infinitude is made.*

Fix a nonzero integer c. For X large write L=log X, L_2=log log X, A_X=L/L_2 (all logarithms natural). Consider physical rows X<=n<=2X and actual exterior owners p>n with p^e | n!+c, e>=2. If the same prime p occurs at depth at least e in two rows n,n+h in this interval, put U=(e-1)log p.

## Input (ABC*)

For every integer j>=0 and coprime positive integers a,b with a+b=d, assume

    d <= K_j rad(a b d)^(1+1/(j+1)),
    K_j = T_3(12j+90),   T_0(x)=x, T_{i+1}(x)=2^{T_i(x)}.

This is exactly the stated natural-integer rational abc inequality in Alpöge–Anonymous–Claude, [AbcInequalityRationals.lean](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean). Andrew V. Sutherland's [verification report](https://math.mit.edu/~drew/alpoge-anon-claude/) lists the matching proved statement in row 2 with all checks passing; the report says all checked targets depend only on the three standard Lean axioms. We use this external statement as an explicit input, not an independently established abc proof.

As in the [earlier effective radical-deficit calculation](factorial-radical-deficit-checked-abc.md), set x_0=log d and for large x_0 choose

    j = floor((log_2(log_2(sqrt(x_0)/log 2))-90)/12),

where log_2 inside this formula means logarithm to base two. Then log K_j<=sqrt(x_0), and

    tau_j=1/(j+2) = 12 log 2 / log log x_0
                         + O(1/(log log x_0)^2).

Taking logs in (ABC*) gives

    log rad(a b d) >= (1-tau_j)(x_0-log K_j)
      >= x_0 - ((12 log 2)/log log x_0
                + O(1/(log log x_0)^2)) x_0.

The sqrt(x_0) error is absorbed in the last O term.

## 1. An actual square-depth gap estimate from the transfer factorial

There is an absolute constant B_0 (and a sufficiently-large-X threshold depending on fixed c) such that every such pair satisfies

    U <= h [(12 log 2 + o(1)) A_X
                   + 2 log(2X/h) + B_0].             (1)

The o(1) is uniform in the gaps, primes and depths in the stated dyad. For h>=sqrt X one may replace the coefficient 2 of the logarithmic term by 1.

Indeed p does not divide c for late rows. Dividing the two factorial congruences gives p^e | D-1, where

    D = product_{j=1}^h(n+j).

Here D>1. The radical deficit of D-1 is at least (e-1)log p=U, since any prime of exponent at least e contributes at least e-1 copies of its logarithm. The consecutive product is divisible by h!, because D/h!=binomial(n+h,h) is an integer. For any prime dividing D, either it already appears in h! or it divides D/h!. Hence

    rad(D) <= rad(h!)*(D/h!).

By Chebyshev's theta bound and Stirling, uniformly for h<=X and n+h<=2X,

    log rad(D) <= O(h)+log D-log(h!)
               <= h log(2X/h)+O(h).                  (2)

Apply (ABC*) to the coprime triple D-1,1,D. Since rad(D(D-1))=rad(D)rad(D-1), the effective bound just derived gives

    U <= log(D-1)-log rad(D-1)
       <= ((12 log 2)/log log x_0
            +O(1/(log log x_0)^2)) x_0 + log rad(D),

with x_0=log D. For h>=sqrt X, x_0 lies in [h log X,h log(2X)], so log log x_0=L_2+O(1) uniformly. This gives the stated stronger coefficient-1 bound in (1). When h<sqrt X, use directly U<=log(D-1)<=h log(2X) and 2log(2X/h)>=L+2log2. This proves (1). The use of e-1 rather than e is essential: this argument controls a radical deficit and gives a new bound at square or higher depth, not at depth one.

In particular, if U>=(kappa+o(1)) X A_X with fixed kappa>0, the h log(2X/h) term is O(X)=o(X A_X), uniformly in 0<h<=X. Therefore

    h >= (kappa/(12 log 2)-o(1)) X.                   (3)

At such actual depths, two contacts have macroscopic separation. The ordinary transfer-size estimate from log(D-1) would only give separation of order X/L_2.

## 2. A general improved high-height fibre estimate

Fix p,e and let M be its number of actual contacts in [X,2X]. Then

    M << 1 + (X/U) [ A_X + log(2+X/U) ],             (4)

with an absolute implied constant and the same fixed-c late-row threshold.

To prove (4), if M<=1 there is nothing to show. Otherwise let m=M-1 and h_1,...,h_m be the successive gaps, with total H<=X. Sum (1) over these exact gaps, using for convenience log(2e X/h) in place of log(2X/h) where e in this logarithm denotes Euler's number, not the owner exponent. Concavity of t log(2e X/t) gives

    sum_i h_i log(2e X/h_i) <= H log(2e X m/H)
                                      <= X log(2e m).

For the last inequality, the function H↦H log(2e Xm/H) is increasing on 0<H<=X for m>=1. Consequently

    m U << X [ A_X + log(2m) ].

Put t=X/U. The function m/(A_X+log(2m)) is increasing for m>=1, since A_X>=1 for late X. Evaluating it at m_0=K[1+t(A_X+log(2+t))], with K a sufficiently large absolute constant, yields m_0/(A_X+log(2m_0)) larger than the implied constant times t: indeed log(2m_0) <= O(1+log K)+O(A_X+log(2+t)), uniformly in t>0, and K/(1+log K) can be made arbitrarily large. This proves (4). In contrast, the elementary high-depth transfer gives only O(1+X log X/U); near the top range the new bound saves a factor of log log X.

## 3. Uniform high-height intervals and density-one avoidance of actual listed owners

Let theta=theta(X)>=1 satisfy log(2theta)=o(L_2), and put

    U_0=X A_X/theta.

If two genuine contacts at depth e have U>=(U_0), the elementary estimate U<=log D gives h>=X/(2 theta L_2) for large X. In particular h>=sqrt X eventually, and log(2X/h)=O(log(theta L_2))=o(A_X). Applying (1) then gives the uniform leading estimate

    h >= (1/(12 log 2)-o(1)) U/A_X
      >= (1/(12 log 2)-o(1)) X/theta.                 (5)

This holds for every high prime in the specified height region, without any cofactor or residue-class hypothesis.

On the dyad choose arbitrary lists of candidate primes for each physical row, all above that row and satisfying (e-1)log p>=U_0 for a fixed depth e>=2 (one may use e=2). For each prime, split its row membership into maximal intervals of consecutive integer rows. Let J be the total number of nonempty intervals and T the sum of their integer lengths across all primes (counting a slot for each listed row/prime pair). Then the number of actual listed incidences is

    I << J + theta T/X.                              (6)

Indeed each interval contains at most one first encounter and each further actual encounter costs gap at least c_0 X/theta by (5). Thus if J=o(X) and T=o(X^2/theta), every listed actual prime-power owner is absent on a density-one set of rows. This is a new, larger high-height aperture for arbitrary lists, which counts their isolated hits as well as repeated ones. It uses no assumption that the lists are chosen independently of the actual factorial values. It does not cover the unrestricted collection of all eligible exterior primes.

For example theta=L_2^k with any fixed k>=0 gives gap >= const * X/L_2^k and allows lists with almost X/L_2^k average slots per row, subject to J=o(X); at these heights the earlier elementary transfer size cap was smaller by a factor L_2.

## 4. Sparse log-height alphabets in the highest owner band

Let P be a **fixed** prime set satisfying

    M_P(V)=# {p in P : log p <= V}
                       << V/log(2V)                  (7)

for V>=2. For any fixed nonzero integer c and theta as above, the number of rows X<=n<=2X with a genuine p^2 | n!+c from p in P and

    log p >= U_0 = X log X/(L_2 theta)

is

    O( X(1+log theta)/L_2 ) = o(X).                   (8)

The constants may depend on P and c. This improves the previous [global sparse-set criterion](factorial-residue-fibre-average.md#excluding-prime-sets-sparse-on-the-logarithmic-height-scale) specifically on the high logarithmic-height band: the earlier global critical condition M_P(V)=o(V/log^2(2V)) did not give (8) for the larger class (7). No conclusion for all heights of P is claimed here.

For completeness check the upper cutoff used in the shell count. Apply (ABC*) to the reduced coprime triple from n!+c, moving -c to the other side if c<0. The gcd with c is bounded (in fact fixed eventually) and log rad(n!)=theta_Chebyshev(n)=O(n). The earlier radical-deficit proof, or the same effective input calculation in this note, gives for an actual square owner

    log p <= (12 log 2 + o(1)) n log n/log log n <= C_1 X A_X,

where C_1 is a fixed positive constant. One may also use only the coarse O(X A_X) bound. At e=2 our U above is log p itself. This cutoff depends on the square depth; merely using p|n!+c would not give it.

Partition [U_0,C_1 X A_X] into dyadic logarithmic-height shells [S,2S] plus a truncated final shell. The number of shells is O(1+log theta); their lower endpoints sum to O(X A_X). For each such shell, log S >= log X+log A_X-log theta >= (1-o(1))log X because log theta=o(L_2). By (7) the number of candidate primes in the shell is O(S/L). The contact fibre bound from (5), or (4), is O(1+ X A_X/S) per prime, uniform across the shell. Thus the total incidence count is bounded by

    sum_shell O((S/L)(1+X A_X/S))
      = O(X A_X/L + (1+log theta) X A_X/L)
      = O(X(1+log theta)/L_2),

as required. The relative-density-zero conclusion follows because log(2theta)=o(L_2). For a fixed choice such as theta=L_2^k the natural density conclusion on all indices follows by dyadic summation.

Examples of (7) include:

- The set of Mersenne primes, since 2^k-1 prime for k>=2 requires k prime and the height bound implies k=O(V).
- Repunit primes of any fixed integer base b>=2, since (b^k-1)/(b-1) prime for k>=2 requires k prime by the elementary factorization at any proper divisor of k.
- Primes of the form m!+d for any fixed finite menu of nonzero d, since their log-height bound implies m=O(V/log V) by Stirling (small indices can be ignored). Finite unions of such classes also satisfy (7).

For these classes this proves a density-one top-band square-owner exclusion even though their standard counting bound is only (7), and no distribution conjecture for their primality is needed.

## 5. A finite signed shift menu and very high valuations at small primes

All gap and incidence estimates above remain valid simultaneously for any fixed finite menu of nonzero integer shifts. To see this, let the earlier contact target n!+c and the later contact target (n+h)!+d. For large X the exterior prime divides neither c nor d, so p^e | cD-d. The positive abc triple, obtained by moving negatively signed summands to the other side of cD-d+d=cD and dividing out the common gcd, has largest term of order D uniformly in the finite menu. Its gcd divides |d|, hence does not consume a factor p. Both log of the largest reduced term and log |cD-d| equal log D+O_menu(1), while log rad(cD) <= log rad(D)+O_menu(1). The same abc calculation therefore gives (1), with the bounded term allowed to depend on the menu. There is at most one shift per prime and physical row for sufficiently large X, since p cannot divide a nonzero difference between two shifts. All fibre and shell arguments go through with these constants; the row cutoff follows from the single-row abc argument for each member of the finite menu.

There is also an unrestricted-prime consequence for very high valuations in the lower prime-size range. Fix 0<=a<1 and theta as in Section 3. The number of rows having any exterior owner p<=X L^a with (v_p(n!+c)-1)log p >= U_0 is O(theta X L^(a-1))=o(X). For each candidate prime put e(p)=1+ceil(U_0/log p). Every qualifying row is a contact for this common prime-dependent depth e(p). Thus (5) gives O(theta) qualifying rows per prime, and the elementary prime-counting upper bound gives O(X L^(a-1)) eligible primes. Since theta=L^{o(1)}, the stated estimate follows. This applies simultaneously to any fixed finite shift menu by the preceding extension. It is a very-high-valuation exclusion, not a square-depth exclusion at polynomial prime heights.

## Limitations

This note obtains new gap bounds from the actual repeated factor of a consecutive product and uses them to exclude listed **individual** square owners in the specified high-height ranges, including any isolated contacts in those candidate lists. It does not bound the number of all eligible primes in that band, much less at intermediate logarithmic heights. Ordinary prime factors and unconstrained isolated square factors outside the tested sets remain possible. In particular neither of the fixed-shift cases of Erdős #1102 is settled by this argument.
