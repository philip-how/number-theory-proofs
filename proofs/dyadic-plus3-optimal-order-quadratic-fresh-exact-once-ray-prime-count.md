# Optimal-order fresh exact-once prime count from actual +3 cofactor rays of small linear radius

31 December 2026. A stronger count, in place of seeking almost-full primitive-grid log mass: average over the entire grid, then deduplicate nonprimitive multiples of a primitive ray. This avoids the growing gcd sieve error. Uses the independently checked improved BT short-vector bound (10:46:43 and 10:47:15). Actual cofactor all heights, no abc. Does not assert primes divide original dyadic rows or forbid a singleton.

## Statement

There exists an absolute small constant c0>0 such that every sufficiently large actual p² owner of N=2^n+3, with primitive imaginary-cofactor coordinates u,v and H=max(|u|,|v|)≥c n/log n, has
    ≫ H²/log H
distinct fresh primes l>R², l∤N, occurring exactly once in distinct primitive cofactor projections with ray coordinate size ≤R=floor(c0 H). Constants are uniform over owner heights and ordinary/nonordinary p. Every projection has at most one such prime. In fact their distinct radical log product is ≫H². This distinct count is optimal in scale for radius c0 H, as all projections have size ≤2c0 H², which contain only O(H²/log H) possible rational primes.

More generally put L=log H, take any g=g(H)→∞ with g=o(L), and R=floor(H exp(−g)). Then the fresh exact-once private prime radical log product has lower bound ≫R² g exp(−g), and its count ≫R² g exp(−g)/L = H² exp(−3g)g/L. One can take g growing arbitrarily slowly; radius then o(H) while the count differs from H²/log H by an arbitrarily slowly decaying factor. Neither statement claims a positive proportion of all primitive rays at this radius.

## 1. All-grid mass without a coprimality sieve

As before use A=|u|, B=|v| after swapping so B=H, gcd(A,H)=1; each grid vector (s,t)∈[1,R]^2 gives actual sign-adapted cofactor projection U=A s+H t. Here allow ALL pairs, including nonprimitive ones. All U positive and ≤M0=2HR, with Ht≤U. Summing logs gives
    total log mass = R²(L+log R)+O(R²+R log R).
Indeed lower from sum_t R log(Ht) and upper from U≤2HR. The fixed O(R²) coefficient is absolute.

For a layer q=l^j≤R² let lattice Lambda_q have determinant q, shortest length lambda_q. The positive-grid count is R²/q+O(R/lambda_q) by the refined bound in 10:45:24. In the proof of that bound, if lambda_q>sqrt2 R the grid is empty and R²/q≪R/lambda_q by Minkowski; if smaller, the usual O(R/lambda_q+1) bound absorbs one. By the independently audited BT improved reciprocal theorem and coprimality cancellation (10:46:43,10:47:15),
    sum_{q=l^j≤R²} log l/lambda_q
       ≪ R sqrt(g+1)+H^(3/4)sqrt L.                     (1)
This estimate continues to hold for fixed g=g0 sufficiently large absolute: the proof only needs R=o(H) at two places, in fact C R<H for a fixed Minkowski shortest-length constant C and Y≤C sqrt Q, and R≤H; choosing g0>log(2C) suffices. The zero-kernel vector has length≥H, so no short vector vanishes. The same high bands ≥H^(3/2)/2 and BT coprime counting proof apply unchanged. Logs satisfy log(H/R)=g+o(1) whether g grows or is this fixed g0. Thus (1) has an absolute implied constant independent of such g0.

Summing the low layers q≤R² over the all-grid gives their total mass
    R²(2log R+O(1))
       +O(R² sqrt(g+1)+R H^(3/4)sqrt L),                 (2)
by Mertens and Chebyshev as before. There is no Möbius gcd sieve and therefore no reciprocal divisor sum penalty.

## 2. Nonprimitive grid at large layers: collinearity and distinct positive values

For any prime power q>R², any two vectors in the grid with U divisible by q have determinant zero modulo q, because at least one of A,H is invertible mod q. As its absolute value <R²<q, determinant is zero over Z. Thus all its valid vectors lie on a single primitive ray (possibly different scalar multiples). Along that ray the positive values U are distinct multiples of its positive primitive value. The count of values divisible by q and ≤M0 is at most floor(M0/q)≤2HR/q≤2H/R. Hence every such high layer can appear in at most O(exp(g)) all-grid projections. This argument does not assume primitive vectors and remains valid even if q divides a scalar multiple but not its primitive value.

If q=l^j>R² with l≤R² then j≥2 and l≤sqrt M0; each such l has at most log M0/log l layers. Their entire log mass in the all-grid is bounded by
    (2H/R) · pi(sqrt M0) log M0
       ≪ H exp(g/2) L = o(R²)
under g=o(L), and also for any fixed g0. Here a crude pi≤sqrt M0 suffices since R~H exp(−g). These are all high repeated layers based at small primes. Subtract (2) and this high-layer cost from total mass in §1. The remaining mass in bases l>R² is at least
    R²(log H−log R) − O(R²(1+sqrt(g+1)) + R H^(3/4)sqrt L)
       − o(R²).
If g→∞, g=o(L), this is ≥(1−o)R²g. For fixed g=g0, choose the absolute constant sufficiently large so that g0 exceeds twice the absolute O(1+sqrt(g0+1)) bound (possible with constants independent of g0 as in §1). Then remaining mass ≥(g0/2)R² for all large H. Set c0=exp(−g0).

Every l>R² occurs at exact depth one in any individual projection and is its only such prime, since l²>R^4>2HR for either radius. Removing the original N primes costs little even on the all-grid: there are at most log N/(2 log R) such prime factors >R², each in at most 2H/R projections by collinearity, each occurrence costing≤log M0. Thus total old-prime mass ≤O(n exp(g)), which is o(R²) uniformly at all actual owner heights because H≥c n/log n implies n≪H log H, and H logH exp(g)/R² ≪L exp(3g)/H→0. This step does not require the stronger actual norm support gcd; the regulator floor suffices.

## 3. Deduplicate to primitive projections

We now have weighted fresh mass in all-grid ≥(1−o)R²g (or ≥c R² for fixed g0). Each fresh prime l>R² occurs along a unique primitive ray direction by determinant argument and in at most 2H/R=O(exp(g)) scalar multiples as shown above. Since every primitive scaling integer d≤R<l, if l divides U at any scalar multiple it divides the primitive ray's actual projection too. It is still exact-once there by the size bound, and at most one such prime per primitive ray. Dividing all-grid mass by 2H/R thus gives a lower bound on DISTINCT fresh prime log product:
    ≫ R² g exp(−g)
in growing regime, and ≫R²≍H² for fixed g0. Every counted prime ≤M0 has logarithm≤(2+o(1))L. Divide to obtain the count in the statement. Actual primitive ray signs correspond to legitimate signed integer rays of u+v sqrt(−d), and all old N primes are excluded as shown. QED.

The novelty versus the prior conditional abc inventory is optimal H²/logH COUNT and ≫H² distinct log radical mass, all owner heights unconditionally, obtained using a two-dimensional ray box of radius a sufficiently small fixed multiple of H. It does not assert almost-full log mass on primitive rays (the previous sublinear-radius theorem does for its weaker product scaling), but shows much larger fresh exact-once inventory with elementary all-grid averaging plus collinearity. Since these are cofactor projections, not prescribed dyadic shifted values, no conclusion of fixed-shift squarefree infinitude follows.
