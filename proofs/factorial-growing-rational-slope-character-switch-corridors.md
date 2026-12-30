# Character-switch corridors at all slowly growing rational slopes of factorials
30 December 2026. Unconditional selected-prime result, using the real-character sign prescription consequence of Lau–Wu's Graham–Ringrose argument. It is an ordinary-prime exclusion, hence also excludes prime-square owners, but not arbitrary owners.

## Theorem
Fix any \(0<\theta<1/2\). There is an absolute \(\delta>0\) and an unbounded sequence of real \(X\), with
\[
L=\log_3 X,\quad y=\delta\log X\,L,\quad K=\lfloor L^\theta\rfloor,
\]
such that at least \(X^{1-o(1)}\) primes \(p\in[\sqrt X,X\log X]\), all \(p\equiv1\pmod4\), have the following simultaneous property. For every reduced rational slope \(0<a/d<1\) with \(2\le d\le K\), there is a contiguous integer interval \(I_{a,d,p}\) within
\[
 [\lfloor ap/d\rfloor,\ \lfloor ap/d\rfloor+\lfloor y/d\rfloor]
\]
of length \(\gg_\theta \log X\,L^{1-2\theta}/\log L\) such that for every \(n\in I_{a,d,p}\) and every integer \(c\) with \(1\le |c|\le y/2\),
\[
 p\nmid n!+c.
\]
The implied constant may depend on \(\theta\). In particular every such p has a growing family of mutually disjoint superlogarithmic corridors of rows avoiding it for a growing signed shift menu. The individual subintervals are adaptive: their location depends on the actual factorial character at the baseline. No assertion about all primes p is made.

For any fixed finite collection of rational slopes the same method, keeping the denominators fixed, gives the stronger length \(\gg_{\mathrm{slopes}}\log p\log_3p\) simultaneously for the same signed menu. Thus the construction does not require a Jacobi-sum factorial congruence or a known baseline character.

## 1. Real-character sign prescription input

Use Lau and Wu, *On the least quadratic non-residue*, [primary paper](https://hkumath.hku.hk/~yklau/p/34.pdf), Lemmas 4.1–4.3 and proof of Proposition 5.1. We need the following signed form, with arbitrary signs allowed to depend on \(X\): for sufficiently small absolute \(\delta>0\), infinitely many unbounded X at y=δ log X log_3 X permit at least
\[
 \gg X/(2^{\pi(y)+1}\log X)=X^{1-o(1)}
\]
primes in [√X,X log X] with any prescribed signs of the real primitive character modulo 4 and all the prime quadratic characters ψ_q up to y (ψ_2=χ_8, ψ_q=(·/q) for odd q). The Fourier proof is unchanged by signs: the real character family is precisely the products of ψ_q and their products with χ_4, the principal coefficient is +1, and all other coefficients have modulus one before dividing by 2^{π(y)+1}. With the nonnegative smooth weight log p(e^{−p/(2X)}−e^{−p/X}), the principal term is X, and the sum of absolute near-one zero bounds is o(X) on their zero-free subsequence by their Lemmas 4.1–4.3 and the T_1,T_4 estimates of the Proposition 5.1 proof. Far zeros, truncation and prime-power errors remain o(X) after summing over the X^{o(1)} characters. Both discarded prime tails p≤√X and p>X log X cost O(√X log²X), and the retained weight is at most log(X log X). This gives uniformity in the signs and the count above; no characters of new nonreal conductors are imported. For a more detailed signed derivation, see the [companion optimized nonsplit twelfth screen proof](factorial-nonsplit-twelfth-singleton-character.md).

## 2. Switch-prime bank

Put m=ceil(8K log(2K)). Allocate m disjoint intervals inside (y/2,3y/4) of length y/(16m) with gaps at least y/(16m). For example use consecutive intervals of that length separated by gaps of that length, starting at 9y/16; the final endpoint is below 3y/4.

Each interval contains asymptotically y/(16m log y) primes, and in each interval the proportion of primes in any prescribed unit class b modulo any 2≤d≤K is at least 1/(2φ(d))≥1/(2K) for sufficiently large X. Indeed the classical Siegel–Walfisz bound is uniform for d≤(log y)^A with fixed A. The weighted count main term for that class is y/(16m φ(d)), and the difference of endpoint errors is O_A(y exp(−c_A√log y)); the main term dominates uniformly because K,m are powers/logarithms of L=O(log log y). Removing the log weights changes relative proportions by 1+O(1/log y). This uses only standard prime distribution for very small moduli, not a uniform short-interval theorem.

Independently choose one uniformly random prime from each interval. The probability of missing any one given unit class (d,b) in all m choices is at most (1−1/(2K))^m≤exp(−m/(2K))≤(2K)^(−4). There are at most K² possible unit-class labels (d,b) with d≤K. The union bound is <1, so a deterministic choice exists meeting every one. Denote the m selected distinct switch primes by S. By their interval allocation any two differ by at least y/(16m), and all lie in (y/2,3y/4).

A fixed finite denominator menu can instead be handled with constant K,m in this same argument.

Apply the signed Lau–Wu input choosing χ_4(p)=+1, χ_8(p)=+1, and ψ_q(p)=+1 for all odd primes q≤y except q∈S, where prescribe −1. By quadratic reciprocity on p≡1 mod4, the Legendre character χ=(·/p) then satisfies
\[
 \chi(-1)=1,\qquad \chi(q)=\begin{cases}-1&q\in S,\\1&q\le y,\ q\notin S.\end{cases}
\]
In particular every nonzero integer c with |c|≤y/2 has χ(c)=1. More generally every positive integer A≤y has χ(A)=−1 exactly when A lies in S: a switch prime is >y/2 and no larger multiple of it is ≤y. The input supplies at least X^{1-o(1)} p; each is >y and >K for large X.

## 3. A character flip for every rational slope

For a selected prime p and a reduced a/d with 2≤d≤K, put r=ap mod d in {1,…,d−1}, n0=(ap−r)/d, J=floor(y/d). Since p is prime to d and a is reduced, r is a unit mod d. For large X every n0+j lies in (0,p) for 0≤j≤J (use min(a,d−a)≥1 and y≪p). For j=1,…,J,
\[
 \chi(n_0+j)=\chi((dj-r)/d)=\chi(dj-r),
\]
where χ(d)=1 since all prime factors of d≤K are smaller than y/2. The integer dj−r lies in [1,y]. Therefore χ(n0+j)=−1 exactly when dj−r=ℓ∈S, equivalently ℓ≡−r mod d, and +1 otherwise.

At least one switch prime has the required residue by the simultaneous unit-residue coverage construction in §2. Every such ℓ belongs to (y/2,3y/4); the corresponding j=(ℓ+r)/d satisfies j≤J for sufficiently large X, and is bounded away from both 0 and J by ≫ y/d. Distinct switch positions differ by ≥y/(16dm). Thus the character of (n0+t)! is constant on the consecutive blocks separated by these positions and changes sign at each position. Each block contains ≫ y/(dm) consecutive integers, accounting for endpoint rounding. Since at least one sign flip occurs, at least one of the blocks has factorial character −1 regardless of the unknown baseline χ(n0!). Choose it as I_{a,d,p}.

For n∈I and 1≤|c|≤y/2, χ(−c)=1 and χ(n!)=−1, proving n!≠−c mod p. The length is uniformly
\[
 \gg y/(dm)\gg y/(K^2\log K)\gg_\theta \log X\,L^{1-2\theta}/\log L.
\]
Distinct reduced slopes of denominators ≤K differ by ≥1/K², so the surrounding right windows are disjoint for p≥√X and y≪p/K². Since log p≍log X and log_3p∼L over the prime interval, this is a superlogarithmic width uniformly at all growing-menu slopes.

For a fixed finite denominator menu, take fixed K and m instead, and the same prime selection supplies width ≫_{K} y ≍ log p log_3p. In either version the intervals are permitted to move within their stated windows; the theorem does not imply exclusion at every offset, a definite baseline character, or squarefree infinitude of any fixed shift.
