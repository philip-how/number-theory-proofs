# Exact rank-separating native bank denominator on arbitrary signed row sets

31 December 2026. AI-assisted research note, checked in a separate proof review; no priority or peer-review claim. An arbitrary-row, overlapping-pair refinement of the consecutive [circle moment filter](native-circle-unweighted-two-sided-moment-cover.md). It uses actual factorization and base-two native depth under the hypothetical all-good positive odd shift. The marker is an lcm of row Vandermonde difference products rather than a product over all row pairs. A native prime disappears from the resulting denominator whenever its order fails to separate **any** pair of selected signed exponents, even if it divides just one physical row and the collided pair is elsewhere. This is an exact finite capacity, not a proof eliminating the unrestricted rank-separating bank.

## 1. Arbitrary signed physical rows

Fix positive odd c>1 and suppose 2^n+c squarefree for every sufficiently large n, hence for every positive n by periodicity. The reciprocal rows c2^n+1 are also squarefree for every positive n, because a square hit would transfer by exponent inversion modulo the base order at that prime square. Every prime of either actual bank is odd, coprime to 2c, base-two Wieferich and ordinary to c.

Choose any finite set of s≥2 distinct **nonzero signed integer exponents** n_1,…,n_s. Put X_i=2^{n_i} (a positive rational). The physical odd integer row is
\[
 F_i=\begin{cases}2^{n_i}+c,& n_i>0,\\
 1+c2^{-n_i},& n_i<0.
 \end{cases}
\]
Thus X_i+c is F_i if n_i>0, and 2^{n_i}F_i if n_i<0. Every F_i is an actual positive squarefree integer. At any odd actual prime q, contact is the genuine phase condition 2^{n_i}≡-c mod q, including at negative exponents via inversion. Write d_q=ord_q(2).

Define the positive odd lcm marker
\[
 \boxed{K=\operatorname{lcm}_{1≤i≤s}\ 
                \prod_{j\ne i}(2^{|n_i-n_j|}-1).}
\tag{1}
\]
All factors are positive integers. In particular K depends only on the selected exponent differences, not on a common translation of the indices.

A prime q is called rank-separating for this set if all n_i are distinct modulo d_q; equivalently d_q divides none of the pair differences. Call q actual if it divides at least one F_i.

**The exact denominator identity is**
\[
 \boxed{
 \frac{\prod_{i=1}^s F_i}{\gcd(K,\prod_{i=1}^s F_i)}
   =\prod_{\substack{q\text{ actual}\\ q\text{ rank-separating}}} q .
 }
\tag{2}
\]
In particular the quotient is squarefree, its primes are private to one physical row, and each surviving prime separates the entire selected signed exponent set.

### Direct local proof

Let C_q be the number of physical rows hit by q. Since all F_i are squarefree, this is its valuation in their product. If q is rank-separating, C_q≤1 and q∤K, since a factor 2^{|n_i−n_j|}−1 is divisible by q exactly when d_q divides that difference. Thus any actual separating q survives once.

If q is not rank-separating and C_q=1, some pair difference (not necessarily involving the hit row) is divisible by d_q. Since q is native, LTE gives q²|2^{|n_i−n_j|}−1 for that pair, so v_q(K)≥2≥C_q. Hence even a private factor can be canceled if its rank collides two other physical exponent labels.

If C_q≥2, choose one of its hit rows i. Every other hit j has d_q|n_i−n_j, and each corresponding factor in the i-th product defining K is divisible by q². Thus v_q(K)≥2(C_q−1)≥C_q. In either case every non-separating actual q is removed to its full product depth. This proves (2).

The essential lcm rather than product operation is valid because a single chosen hit row provides all needed overlapping prime-depth factors simultaneously.

## 2. Genuine circle-polynomial realization

This exact same denominator can be obtained by an actual signed-row rational interpolation combination of the inverse-Fermat-quotient circle identity. For a nonzero signed index n_i the earlier original and reciprocal identities together give
\[
 \sum_{q\mid F_i}w_q/q=1/(X_i+c)\pmod1,
\]
with the same genuine w_q=(-c q_q(c))^{-1} mod q. For negative n_i, the right side is 2^{|n_i|}/(c2^{|n_i|}+1), exactly the reciprocal identity. Index zero is omitted because its even denominator need not match the odd physical bank.

Let D_i=∏_{j≠i}(X_i-X_j) be the rational Vandermonde row denominator. Its odd prime valuations are exactly those of the i-th integer difference product in (1), since X_i-X_j is up to sign a rational power of 2 times 2^{|n_i−n_j|}−1. Choose a nonnegative fixed integer b large enough that
\[
 a_i=2^bK/D_i\in\mathbb Z\quad\text{for every }i .
\]
Such b exists because K clears all odd denominators of these reciprocals. These are nonzero signed integer coefficients, with no size restriction needed for the circle denominator. The standard partial fraction identity for distinct X_i gives
\[
 \boxed{\sum_i\frac{a_i}{X_i+c}
  =\frac{(-1)^{s-1}2^bK}{\prod_i(X_i+c)}.}
\tag{3}
\]
For example, obtain the identity by evaluating the partial fractions of 1/∏_i(Z-X_i) at Z=−c. All X_i+c differ from F_i by powers of 2, so the odd part of the reduced denominator in (3) is exactly the left side of (2). In fact the denominator is odd, since the left sum has integer coefficients and each 1/(X_i+c) has odd denominator.

By the circle CRT identity its reduced denominator is also the product of actual distinct primes q for which q∤Σ_i a_i 1_{q|F_i}. Thus (2) identifies those genuinely visible prime coefficients exactly. This does not use a hypothetical distribution of coefficient residues.

## 3. Lcm and native cyclotomic capacity bounds

The exact unweighted log-mass consequence is
\[
 \boxed{\sum_{q\text{ actual rank-separating}}\log q
 \ge\sum_i\log F_i-\log K.}
\tag{4}
\]
The logarithmic physical row size is |n_i| log 2+O_c(1) on both signs.

For a positive integer d put
\[
 m_d=\max_{z\bmod d}\#\{i:n_i\equiv z\bmod d\}-1 .
\]
Only d dividing at least one pair difference can have m_d>0. At each row i, its product in (1) factors via cyclotomic Φ_d(2) with exponent #{j≠i:d|n_i−n_j}≤m_d. Consequently
\[
 K\mid \prod_{d:m_d>0}\Phi_d(2)^{m_d},
 \qquad
 \log K\le\sum_{d:m_d>0}m_d\log\Phi_d(2).
\tag{5}
\]
This divisibility does not require distinct cyclotomic integer values to be coprime; every row product divides the same displayed integer, hence so does their lcm. Thus the bound involves **largest residue-class multiplicity at each rank**, not a sum over all colliding pairs.

There is also a native-depth capacity directly on the total non-separating actual mass. If a contacting native q has rank d, its full native depth w_q≥2 lies in Φ_d(2): q∤d, and it divides none of the proper-index factors. For a fixed nonseparating d, q can occur in at most m_d+1 selected physical rows, and
\[
 \sum_{q\text{ actual},d_q=d}\log q
 \le\tfrac12\log\Phi_d(2).
\]
Summing weighted by physical hit multiplicities yields the alternative upper bound
\[
 \log\gcd(K,\prod_i F_i)
 \le\frac12\sum_{d:m_d>0}(m_d+1)\log\Phi_d(2).
\tag{6}
\]
The left side is exactly the total non-separating actual log mass by (2). This can improve (5) when some residue classes have size above two; no raw coefficient strength beyond this local comparison is asserted. Both right sides are fixed finite sums on the chosen exponent set.

For a consecutive progression n_i=n+L(i−1), all positive, (1) simplifies exactly to
\[
 K=\prod_{k=1}^{s-1}(2^{Lk}-1).
\]
Indeed a row product is the product of the first i−1 and first s−i terms of the same geometric factorial; it divides the full product by the integrality of the Gaussian binomial coefficient (or its usual polynomial recurrence proof). The endpoint row gives equality. Rank-separating then means compressed order d_q/gcd(d_q,L)≥s. This recovers the preceding consecutive circle denominator formula.

The arbitrary-set lcm can be strictly smaller than a product over all pairs because shared rank collisions are covered by one row's actual marker. The theorem thus gives an exact finite rank filter and unweighted mass capacity for any selected positive or direct/reciprocal cohort, including sparse or moving exponents. It does not show that the remaining rank-separating private bank is too small for (4). No fixed-shift squarefree-infinitude or all-good exclusion is claimed.