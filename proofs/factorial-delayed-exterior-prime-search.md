# Polynomial-size delay for the first exterior prime-square witness

AI-assisted note, 21 December 2026. The shift moves with the prefix length. The result concerns the size of the first exterior witnessing prime, not (except for the separate logarithmic prefix) the index of its first row.

## Theorem

Fix 0<κ<1/4 and 1/5−2/90935<θ<1/5. Put Q=N!, X=Q^θ, z=X^κ. For all large N, there are ≫_{κ,θ} X/(log X log N) shifts X/2<c≤X with both:
* c itself and every n!+c for 1≤n≤N are squarefree;
* no prime p≤z with p∤c has p²|n!+c for any n≥1.

Thus any exterior witness for such a c has p>X^κ≥c^κ (if there is any). Because n<p for an exterior witness, the result clears the entire set of rows 1≤n<p for each searched prime up to z. It does not prevent early rows from experiencing exterior witnesses at much bigger primes beyond the verified prefix. In any structurally restricted band p≤F(n), it does guarantee no exterior witness at rows with F(n)≤z.

## CRT and a dimension-one sieve

First put R=∏_{p≤N}p². For each p≤N forbid every class c≡−a_j modulo p² for a_0=0 and a_j=j!, 1≤j≤N. For 1≤j<p at most p−1 classes are units; for p≤j<2p there are at most p−1 nonzero multiples-of-p classes; for j≥2p the only class is zero. Including a_0 gives at most 2p−1 forbidden classes. Let V_N^0 be the CRT fraction of surviving residues modulo R. Since 1−(2p−1)/p²=(1−1/p)², Mertens' theorem gives V_N^0≫(log N)^−2, and R=exp(O(N))=X^{o(1)}. The small-prime screen in fact rules out every exterior p≤N at every row, not just n≤N: p≤N and p∤c imply n<p for such a witness, hence the row was already included.

For N<p≤z, forbid precisely the reduced classes −n! modulo p² for 1≤n<p and the class 0 (to protect c itself). Their number ν_p≤p−1+1=p, so local density g(p)=ν_p/p²≤1/p gives the dimension-one product bound by Mertens. The square-modulus sieve is a conventional combinatorial sieve on sets indexed by p; for squarefree d supported on these primes the intersection has ν(d)=∏_{p|d}ν_p≤d classes modulo d². On the CRT-filtered shifts in (X/2,X], its count is (X/2)V_N^0 ν(d)/d²+O(R ν(d)). Use the Rosser–Iwaniec linear sieve, e.g. Tao's 254A Supplement 5, Theorem 2, https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/. Choose a fixed 2κ<η<1/2 and level D=X^η; s=log D/log z>2 and the lower sieve function is positive. The combinatorial weights have absolute value ≤1, so the total rounding error is O(R∑_{d≤D}d)=O(R D²). This is negligible. The main term is at least a fixed positive constant times
 X V_N^0 ∏_{N<p≤z}(1−g(p)) ≫ X V_N^0 (log N)/(log z) ≫ X/(log X log N).
Every sifted shift is safe against all exterior owner primes p≤z. It also passes all square tests through z in each early row n≤N: the remaining p>N satisfy n<p, so any witness there has p∤c and was forbidden, and c passes its own square tests by the added zero class.

## Removing large squares on the early rows

For each row n≤N, and for c itself, use the same positive majorant on its translated interval of length L=X/2+O(1). The number of integers there passing all p≤z square tests is at most
 ∑_v (∑_{b≤floor(z), b²|v} μ(b))²
 = (6/π²)L+O(L z^−1/2+z²).
Indeed each survivor has inner sum one. Expanding gives main density 1/lcm(b,e)² for each pair and O(z²) rounding. The convergent infinite signed sum is 6/π²; its absolute tail is O(z^−1/2), as insertion of b^1/2 or e^1/2 gives an absolutely convergent Euler product with local factor 1+p^−2+2p^−3/2.

The actual squarefree count on each translated interval is (6/π²)L+O(XQ^−τ), uniformly for some fixed τ>0: choose θ_0 in the allowed explicit exponent range just above 1/5−2/90935 with θ_0<θ, apply Mayank Pandey, “Squarefree numbers in short intervals: explicit and formalized,” Theorem 1.1, https://arxiv.org/html/2608.06682v1, on consecutive local blocks of length u^θ_0 at integer starts u. Here every start lies between X/2 and Q+X, so the complete-block total saves a power of Q, and the terminal incomplete block of length O(Q^θ_0) is also power-saving compared with X. Use floor(u^θ_0)+1 for each full inclusive integer block; the resulting O(1) per-block differences save a power as well.

Subtracting the actual count from the upper bound shows that the number of row-compliant shifts whose row still has some p>z square factor is O(X z^−1/2+z²+XQ^−τ). Sum over N+1 rows: each term has a fixed power saving versus the sieve main term. This proves the two conclusions simultaneously. In particular N=(1/θ+o(1))log c/loglog c throughout this dyadic shift range.

## Optional all-small-primes version

If instead one wants no square owner at *any* row from p≤z (including internal p|c), use all the factorial classes modulo p² from n≤2p−1, plus zero, in the second sieve too. Then ν_p≤2p−1 and g(p)≤2/p−1/p², so the dimension-two bound follows from (1−g(p))^−1≤(1−1/p)^−2. The same rounding sum is O(R D^(2+o(1))) because ν(d)≤2^ω(d)d. Any fixed sufficiently small κ>0 with η/κ above the dimension-two lower-sieve sifting limit works. The early-row cleanup and all-good prefix are unchanged; the count is ≫X/(log X)^2. This variant still does not exclude a witness at p>z and does not solve fixed-shift asymptotics.

## Prime-or-balanced-semiprime hard shifts (with some smaller fixed κ)

Fix 1/3<λ<1/2. There exists κ>0 such that ≫X/(log X)^2 of the shifts satisfying the two conclusions above can additionally be taken with no prime factor ≤W=X^λ. Thus each is prime or a product of two distinct primes lying between X^λ and X^(1−λ). This variant does not determine which possibility occurs infinitely often.

At initial CRT primes p≤N also require the shift to be a unit. There are at most p−1 excluded unit classes, so the initial surviving fraction still exceeds ∏_{p≤N}(1−1/p)^2. Sieve A at N<p≤z=X^κ forbids p|c and the exterior reduced classes. Their disjoint union has at most 2p−1 classes mod p², a dimension-two sieve. Sieve B at z<p≤W only forbids p|c, a dimension-one sieve. Their prime ranges are disjoint. If I_A,I_B are the indicators and l_A≤I_A≤u_A, l_B≤I_B≤u_B are pointwise lower/upper combinatorial weights, the elementary vector lower bound is
 I_A I_B ≥ l_A u_B+u_A l_B−u_A u_B,
 by expanding in the two nonnegative errors u_i−I_i. CRT supplies factorization of the main densities for each term because the prime ranges are disjoint.

Choose s_B with 2<s_B<1/λ, so f(s_B)>0 in the dimension-one linear sieve. Its upper function F(s_B) is finite. For sieve A, take s_A a sufficiently large fixed value so that the dimension-two fundamental lemma makes its lower/upper main-term ratio greater than 1−f(s_B)/F(s_B), with a fixed positive margin. The vector expression then gives a positive constant times the product of the two Euler factors. Set D_A=z^s_A, D_B=W^s_B and choose κ small enough that 2κs_A+λs_B<1. Among A divisors d, ν(d)≤d 2^ω(d), and B divisors e each select exactly one class mod e. The total vector rounding is therefore O(R D_A^(2+o(1))D_B)=o(X/log² X). The product of the initial CRT factor with both sieve Euler factors is ≫1/(log X)^2: from p≤z it is bounded below by ∏(1−1/p)^2, and from z<p≤W the product ∏(1−1/p) has a positive lower bound depending on κ,λ.

The same tail cleanup at every early row applies with this κ. All prime factors of a surviving shift exceed W, so at most two can occur since W³>X. The shift itself is squarefree from the early-row cleanup (or by discarding the O(sqrt X) possible prime squares), giving the stated balanced form. This is a weaker exponent in the hard-prime cut than the dimension-one result, but a much narrower arithmetic class of shifts.


## Prime hard shifts: \( \kappa<1/9 \)

The two conclusions of the theorem hold with \(c\) **prime** for every fixed \(0<\kappa<1/9\), with at least \(\gg_{\kappa,\theta} X/(\log X)^2\) such primes in \((X/2,X]\).

Use the dimension-one linear sieve on the nonnegative \(\Lambda\)-weighted shift sequence in \((X/2,X]\). For each \(p\le z=X^\kappa\), forbid only the reduced classes \(-n!\pmod {p^2}\), \(1\le n<p\). There are \(\nu_p\le p-1\) such classes, so their relative weight among units is at most \(1/p\). At composite square modulus \(d^2\) the intersection has \(\nu(d)\le d\) reduced classes. Instead of the integer rounding estimate, use the [weighted Bombieri–Vinogradov theorem for square moduli of Baier and Zhao, (2.8)](https://www.impan.pl/shop/en/publication/transaction/download/product/82297). At level \(D=X^\eta\), \(2\kappa<\eta<2/9\), it bounds the total sieve remainder by \(O_A(X/(\log X)^A)\) for any fixed \(A>0\), since each \(d\) weights the maximum discrepancy of \(\psi\) in modulus \(d^2\) by at most \(d\). Apply the theorem at the two endpoints of the shift interval. The sieve parameter exceeds two and the Euler product is \(\gg 1/\log X\); hence the surviving \(\Lambda\) weight is \(\gg X/\log X\). Removing prime powers other than the primes costs \(O(\sqrt X\log^2 X)\) in weight. The remaining primes, all larger than \(z\), pass every row's square tests at all \(p\le z\): if \(n\ge p\), their residue \(c\) at \(p\) is nonzero and already precludes a hit, whereas \(n<p\) was tested in the sieve. They pass their own squarefree test automatically.

Finally remove the shifts with a larger square in any of the early rows by the same positive-majorant subtraction as above. Its power-saving integer count remains negligible compared with \(X/(\log X)^2\). Thus primality is not lost to the linear sieve, and the conclusion holds for prime shifts themselves. The least witnessing prime for such a shift must exceed \(X^\kappa\), even if one allows internal witnesses as well, since the only internal prime is \(c>X/2\).
