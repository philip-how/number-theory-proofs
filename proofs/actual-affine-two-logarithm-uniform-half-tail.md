# Two-logarithm height bound improves the uniform actual affine full squarepart tail to exponent one half

2 January 2027. AI-assisted partial proof. Fix coprime a≥2, |c|>1 and a primitive fixed affine form un+v with u≥1. For odd p∤ac set d_p=ord_p(a), W_p(n)=v_p(a^n+c), w_p=v_p(a^{d_p}−1), h_p=min(W_p,w_p), L_p=max(0,W_p−w_p). Omit the zero affine row. Define the actual above-native surplus and full odd squarepart
    T(n)=∏_{p|un+v}p^{L_p(n)},    S(n)=∏_{p|un+v}p^{floor(W_p(n)/2)}
over odd primes. Then, uniformly integer X≥1 and sufficiently large L,
    X^−1 #{n≤X: log T(n)>L} ≪ L^(-1/2) (log L)^(-1/2),
    X^−1 #{n≤X: log S(n)>L} ≪ L^(-1/2) (log L)^(-1/2).
The same bound holds including p=2, and for any fixed finite menu with menu-dependent constants. In particular all log-moments of order t<1/2 are bounded uniformly in X. This strengthens the exponent 1/3 in the [earlier uniform complete actual affine tail](actual-affine-full-uniform-log-tail.md), and removes any empirical total-variation error. It concerns only the actual affine-sharing sector.

## 1. Uniform p-adic two-logarithm bound at true supporting primes

We invoke Bugeaud–Laurent's bound for two p-adic logarithms, in the explicit formulation of M. A. Bennett and Y. Bugeaud, “Effective results for restricted rational approximation to quadratic irrationals”, Acta Arithmetica 155 (2012), 259–269, Theorem 2.1, author PDF https://personal.math.ubc.ca/~bennett/BeBu-Acta-2012.pdf (pp. 262–263; the theorem cites Théorème 3 of Y. Bugeaud and M. Laurent, J. Number Theory 61 (1996), 311–342). In the rational case D=1, if alpha_1,alpha_2 are multiplicatively independent p-adic units, g is their joint order modulo p, b_1,b_2 positive integers, log A_i≥max(h(alpha_i),log p), and b'=b_1/log A_2+b_2/log A_1, their theorem states the bound
    v_p(alpha_1^{b_1}−alpha_2^{b_2})
      ≤ [24 p g/((p−1)(log p)^4)]
          max(log b'+log log p+0.4,10 log p,10)^2 log A_1 log A_2.
Here the valuation convention is v_p(p)=1 and h is the logarithmic Weil height.

Apply it with alpha_1=a, alpha_2=−c, b_1=n, b_2=1. The fixed bases are independent modulo sign by coprimality and |c|>1. At any actual supporting p|a^n+c the joint subgroup is <a> modulo p, so g=d_p; both bases are p-units and the expression is nonzero. Choose log A_i=max(h(alpha_i),log p), so log A_i≪_{a,c}log p. With n≤X and p|un+v on a nonzero affine row, p≤C X. Consequently the maximum logarithm in the theorem is O_{a,c,u,v}(log(C' X)), where C' is a suitably enlarged positive constant. Multiplying the resulting valuation bound by log p gives
    W_p(n) log p ≪ d_p log²(C'X)/log p
                       ≤ p log²(C'X)/log p.                 (1)
This uses the actual supporting rank, not the full p−1 unless those are equal. In particular it applies to above-native surplus even at an unknown nonordinary prime. We keep p=2 separate from this argument.

## 2. Improved uniform local surplus tail

For a local threshold R≫1, let E_X(R) be the event that some odd p|un+v satisfies L_p(n) log p≥R. We prove uniformly X≥1
    P_X(E_X(R)) ≪ R^(-1/2) (log R)^(-1/2).                   (2)

The event is impossible for X<c_0 R, for a suitable fixed c_0>0, since p^{L_p} divides |a^n+c| and log|a^n+c|≪n. For X≥R^{3/2}/(log R)^{3/2}, the earlier [local genuine surplus estimate](actual-affine-full-uniform-log-tail.md), §1, gives
    P_X(E_X(R)) ≪ exp(−R/2)+X^(-1/3)/log X
                 ≪ R^(-1/2)(log R)^(-1/2).
Its proof uses the exact lifted phase modulo d_p p^{ceil(R/log p)}, a Chebyshev count of low prime rounding terms, and the affine first-marker high count. It does not impose any native ordinariness condition.

It remains to treat c_0 R≤X<R^{3/2}/(log R)^{3/2}. Here log(C'X)≍log R. On the local event, (1) implies p≥c_1 R/(log R)^2 by using log p≥log 3. Hence log p≫log R for large R, and applying (1) again gives
    p≥c_2 R/log R.                                           (3)
Take Y=(c_2/2)R/log R. There are only finitely many n with un+v≤0 (the zero is omitted); since their actual N_n are fixed, they cannot contribute at sufficiently large R. For each positive-affine contact p>Y write un+v=p k with 1≤k≤C X/Y. The tame contact and Fermat reduction give
    a^{k−v}≡(−c)^u mod p.
The fixed-form integer marker after clearing negative powers of a is nonzero by independence and has logarithmic height O(1+k). Thus each such k accounts for O((1+k)/log Y) distinct prime divisors above Y, and each p,k determines at most one n. Summing over k yields relative count O(X/(Y² log Y)) (if Y>CX there are no such primes). Since log Y≍log R,
    P_X(E_X(R)) ≪ X log R / R² ≤ R^(-1/2)(log R)^(-1/2),
by the present upper bound on X. This completes (2). Unlike the older exponent, the low-X regime is handled by a p-adic height-to-prime-size restriction followed by an actual first-marker census, not the +1 rounding over all intermediate primes.

## 3. Uniform total genuine surplus

Again a total log T>L implies X≥c_3 L by T divides |a^n+c|. On each nonzero affine row the product of distinct supported primes divides |un+v|≤CX; hence the support count is O(log X). For X≤L², define a cutoff P_0=L/(log L)^4. At primes p≤P_0, (1), with log p≥log 3 and log(C'X)≪log L, bounds each local surplus mass by O(p log²L)=O(L/(log L)^2). Their total over O(log L) possible support primes is o(L). At most three supported primes can exceed P_0 for large L, since the product of four primes exceeding P_0 is >L^4/(log L)^16≫CX. Thus log T>L forces some local surplus mass >L/8 for large L. Apply (2).

For X>L², the uniform affine index-factor Kim tail bounds the number K of affine squareowner primes by
    P_X(K>k)≪exp(−b k log_2 k)
for fixed b>0. This follows from the index-factor J tail and the fact the product of k distinct primes is at least k!. All genuine surplus primes are squareowners because w_p≥1, so K dominates their count. With k=ceil(C_0 log L/log_3 L) and sufficiently large C_0 the large-K event costs O(L^-2). On K≤k, total log T>L forces E_X(L/k). Use the earlier local estimate (rather than (2), to preserve the logarithmic gain):
    P_X(E_X(L/k)) ≪ exp(−L/(2k))+X^(-1/3)/log X
                  ≪ L^(-2/3)/log L.
Combining both X ranges proves the uniform total surplus tail.

## 4. Full squarepart and scope

Let A=∏_{p|un+v,W_p≥2}p^{h_p}. The already-proved [contacting native plateau tail](weighted-native-plateau-bank-extra-log-tail.md) gives P_X(log A>L)≪L^(-3/2)(log L)^(-1/2) uniformly X. At each prime floor(W_p/2)≤h_p+L_p, and a squarepart factor only occurs on W_p≥2. Hence S≤AT and a union bound at L/2 gives the asserted full tail. If p=2 is relevant, its large W_2 log 2>R event fixes at most one phase modulo an eventual order exponential in R, with rounding 1/X. The N_n height forces X≫R, giving uniform O(R^-1), negligible here. Fixed finite menus follow by a union bound at thresholds divided by their cardinality, and log-moments t<1/2 by integration.

None of these estimates applies to high actual squareowners that avoid the fixed affine form, nor to unconditioned native square contacts. No fixed-shift squarefree-infinitude conclusion follows.
