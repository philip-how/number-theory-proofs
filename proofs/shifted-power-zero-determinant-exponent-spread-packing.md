# Zero-determinant amplification of high-owner packing by exact exponent valuations

This is an unconditional sharpening of the [all-center divided-difference packing](shifted-power-divided-difference-owner-packing.md). Rather than requiring the determinant to be nonzero, exploit a forced zero determinant: all scaled actual cofactors then lie on a rational polynomial graph. The original shifted-power identity makes its residual values exact powers of the fixed base, and a p-adic interpolation argument limits how far apart the corresponding exponents can be. This gains one full power of the prime height in the corridor-width budget, at the cost of a controlled final exponent cluster. It does not force arbitrary owners into a narrow prime-coordinate interval.

## 1. Exact zero-determinant condition

Fix B≥2, c≠0 and integer h≥2. In an exponent window N≤n=N+t≤N+H, 0≤t≤H integers, consider actual depth-h prime divisors p^h|B^n+c≠0, with p in a fixed arbitrary interval [P,P+Δ], P>1, Δ≥1, and congruence class p≡a mod g, g≥1. For odd primes one may take g=2,a=1. Choose a finite set of DISTINCT primes p_i satisfying these conditions, and one actual witnessing offset t_i per prime. Define the integral scaled cofactors
    b_i=B^(H−t_i)(B^(N+t_i)+c)/p_i^h
       = Q/p_i^h + c B^(H−t_i)/p_i^h,    Q=B^(N+H).
Put A=log_B P and
    r=floor(N/A)+1,    d=r+h−1,
    C_{r,h}=binom(r+h−1,h−1),
    F_r=prod_{j=0}^{r−1} j!.

Assume
    B^H [C_{r,h}+|c| 2^r/(g^r r!)] Δ^(r(r+1)/2)
                 ≤ P^h g^(r(r−1)/2) F_r.             (1)
Then every r+1 selected points has zero determinant with columns 1,p,...,p^(r−1),b. Unlike the previous nonzero-packing criterion, no lower bound for the main divided difference or assumption Δ≤P/(r+h) is needed.

Proof. For any r+1 sorted distinct selected primes, the monomial determinant is Vandermonde times the divided difference of b. As proved in the cited note, the main divided difference of Q/x^h has absolute value at most Q C_{r,h}/P^(r+h), and residual error at most |c| B^H 2^r/(P^h g^r r!), by integer spacing in the fixed congruence class. Since r> N/log_B P, we have Q/P^r<B^H. Thus the determinant's absolute value is strictly less than
    (B^H/P^h)[C_{r,h}+|c| 2^r/(g^r r!)] Δ^(r(r+1)/2).
The integer-valued basis binom((p−a)/g,j), 0≤j<r, gives the exact nonzero integer determinant divisor g^(r(r−1)/2) F_r, by the same triangular column transformation. Under (1) the determinant is therefore zero. This is why the right side of (1) has P^h instead of P^(h−1) in the earlier theorem: allowing a zero determinant lets us take r one larger than the floor N/log_B P.

If there are at least r points, interpolate the first r to obtain a polynomial S(T) in Q[T], degree at most r−1. Every other selected point lies on the same polynomial, since the determinant of those r plus that point is zero and their p-coordinates are distinct. If there are fewer than r points all conclusions below are automatic. Thus the exact polynomial
    G(T)=T^h S(T)−Q,   deg G≤d                       (2)
takes the actual nonzero residual values
    G(p_i)=c B^(H−t_i)                              (3)
on every selected point. Its coefficients may be huge or have nontrivial denominators; we do not need any coefficient-height estimate.

## 2. Valuation interpolation forces a final exponent cluster

Fix any prime q|B and write b=v_q(B)>0, M=Δ/g. For integers d≥1 define the finite capacity
    E_q(d,M)=sum_{k≥1} min(d, floor(M/q^k)).
Put
    K=floor(E_q(d,M)/b)+1.                           (4)
If M<d, there cannot be d+1 distinct integer coordinates (p−a)/g in the interval and the following statement is automatic. Otherwise
    E_q(d,M) ≤ d log_q(M/d) + qd/(q−1).              (5)
Indeed the first floor(log_q(M/d)) terms cost at most d each, and the geometric remaining sum is less than qd/(q−1). In particular the valuation capacity measures the interval width relative to the number of distinct points, not just the raw log width.

Let t*=max_i t_i and choose a selected p* with offset t*. Under (1), at most d selected distinct primes can have t_i≤t*−K. Hence all others are represented in the last K offsets t*−K+1,...,t*.

Proof. If there were d+1 such early selected distinct primes, interpolate the polynomial (2) at these d+1 points and evaluate at p*:
    G(p*) = sum_i G(p_i) prod_{j≠i} (p*−p_j)/(p_i−p_j).
Use normalized integer coordinates x_i=(p_i−a)/g, x* similarly; the factors g cancel. Their interval length is M. For fixed i, at most floor(M/q^k) other distinct x_j can be congruent to x_i modulo q^k: on each side of x_i, count multiples of q^k and sum, bounded by the floor of the total interval length divided by q^k. There are only d other points, so the denominator's q-adic valuation is at most E_q(d,M). All numerator products are integers and have nonnegative valuation. Thus each term on the right has valuation at least
    v_q(c)+(H−t*+K)b − E_q(d,M)
          > v_q(c)+(H−t*)b,
using (3) and (4). Their sum has at least the same lower bound, contradicting the exact valuation of G(p*) in (3). No integrality assumption on coefficients of G is necessary; it is precisely the interpolation denominators that the capacity controls. The chosen p* is distinct from the early points because K≥1.

In particular for ordinary primes p∤B (ord_{p²}(B)=p ord_p(B)), if P>H and h≥2, each selected prime can hit at most one exponent in the window. Therefore to count rows admitting these owners choose one owner per row; all are distinct and the early/late bound yields **at most d+K rows** under (1). For nonordinary primes this is a statement on any chosen representatives of distinct primes, not a bound on all rows (one prime may repeat). If counting distinct primes themselves, even ordinary ones, one row may have multiple selected primes; however each such row has at most floor(log|B^n+c|/(h log P)) distinct primes ≥P by their depth-h product. Thus the last-K contribution to the distinct-prime count is at most K times this trivial per-row bound, with at most d outside. The strongest d+K assertion is for number of represented rows in the ordinary P>H branch, selecting one owner per row.

For the usual actual-owner case there is a stronger shortcut. When all selected p_i are coprime to B and N v_q(B)>v_q(c), the original scaled cofactor itself has exact valuation v_q(b_i)=v_q(c)+(H−t_i)v_q(B). Interpolate S rather than G: the proof above applies with d replaced throughout by r−1, since deg S≤r−1. Define E_q(0,M)=0, in which case K=1 and a constant S forces all selected valuations and hence offsets equal. Thus at most r−1 distinct early primes occur, with K=floor(E_q(r−1,M)/v_q(B))+1; ordinary rows number at most r−1+K. The G version remains available without the additional coprimality and base-depth condition. For M<r−1 there are at most floor(M)+1≤r−1 distinct coordinates, so the bound is automatic.

## 3. Wider high-prime corridor than the nonzero-determinant theorem

For fixed h,c,B,g let A=log_B P→∞, A=o(N), r=floor(N/A)+1. Then (1) permits
    log Δ ≤ [2(h log P−H log B−log(C_{r,h}+|c|2^r/(g^r r!)))]/[r(r+1)]
             + [(r−1)/(r+1)] log g + [2 log F_r]/[r(r+1)].
The factorial basis term is log r−3/2+o(1) as before, but the P budget is now h rather than h−1. In particular at A=N^α with 2/3<α<1, take H=floor(η A) for any fixed 0<η<h, and choose
    Δ=floor(B^(κ N^(3α−2)))   with 0<κ<2(h−η).
Then (1) holds for all sufficiently large N, by r∼N^(1−α). Also P>H and
    d+K = O(N^(1−α)+N^(2α−1)) = o(H),
using (4)–(5) with d∼N^(1−α), logΔ=O(N^(3α−2)), and fixed q,b. Thus a single arbitrary-center high-prime corridor of this larger width can cover only
    O(N^(1−2α)+N^(α−1))
fraction of the window via ordinary actual owners. At h=2, this extends the permissible window from η<1 to η<2, and diameter exponent κ from 2(1−η) to 2(2−η). The earlier nonzero-determinant theorem retains its stronger r-point packing in the narrower corridor, including distinct-prime counts irrespective of ordinary status. Here the widened window/diameter comes with the controlled final exponent cluster instead of total distinct-prime packing.

Even when A is near N^(2/3), using the exact capacity (5) can remove an artificial log r loss from the exponent cluster: if Δ/g is comparable to d, then E_q=O(d), so K=O(d), not O(d log d). The exact criterion (1), rather than an unspecified asymptotic error, should be used near the boundaries.

This argument uses true cofactor integrality, an exact forced polynomial relation under clustering, and exact valuations of the residual powers. It does not cover scattered arbitrary singleton owners or settle fixed-shift squarefree infinitude.


## 4. Two-stage distinct-prime packing in a wider exponent window

The final exponent cluster can itself be processed by the [nonzero determinant criterion](shifted-power-divided-difference-owner-packing.md), recovering the stronger distinct-prime count in much of the expanded regime. Keep \(A=N^\alpha\), \(2/3<\alpha<1\), \(H=\lfloor\eta A\rfloor\), \(0<\eta<h\), and now assume
\[
 0<\kappa<2\min(h-\eta,h-1),\qquad \Delta=\lfloor B^{\kappa N^{3\alpha-2}}\rfloor .
\]
All primes in this corridor are coprime to \(B\) for large \(N\). Choose exactly one actual offset for each distinct prime; §2 in its sharper form puts all but at most \(r-1\) representatives in the last \(K\) offsets, with \(K=o(A)\) by §3. Re-anchor the exponent window there, putting
\[
 N'=N+\max(0,t_*-K+1),\qquad 0\le H'\le K-1.
\]
Then \(r'=\lfloor N'/A\rfloor=r+O(1)\), \(H'=o(A)\), and \(\Delta\le P/(r'+h)\). The old nonzero determinant lower bound is valid for large \(r'\) by \(C_{r',h}r'!>e|c|2^{r'}\). Its upper criterion holds because
\[
 H'\log B+\log C^*_{r',h}+\tfrac12r'(r'+1)\log\Delta
      \ =\ (\kappa/2+o(1))N^\alpha\log B
      \ <\ (h-1)\log P
\]
and the other determinant divisor terms are nonnegative. (Here \(C^*_{r',h}=C_{r',h}+|c|2^{r'}/r'!\).) Thus at most \(r'\) distinct primes have their chosen representative in that final window. Including the at most \(r-1\) earlier representatives, there are at most \(r-1+r'=O(N^{1-\alpha})\) distinct owners in the entire original window. This conclusion concerns all distinct actual owners in the specified corridor, including nonordinary ones; for ordinary owners it also bounds the number of represented rows.

In particular at depth two, any fixed \(\eta<2\) and \(\kappa<2\min(2-\eta,1)\) now give the stronger \(O(N^{1-\alpha})\) packing, whereas the original nonzero criterion required \(\eta<1\) and \(\kappa<2(1-\eta)\). This gains a genuinely wider window while preserving the distinct-prime packing scale. No conclusion is drawn about unrestricted prime-coordinate coverage.
