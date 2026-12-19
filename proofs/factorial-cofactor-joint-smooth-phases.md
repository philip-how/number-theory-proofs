# Joint phase distribution for actual shifted-factorial square cofactors

*AI-assisted proof note. The distribution is over smooth divisors of the actual factorial, with the row and its actual prime-square witnesses fixed. It does not bound the number of such witnesses.*

## Statement

Fix A>1, 0<eta<1/3, fixed nonzero shift c (or a finite menu), and let X→∞. There exists R=floor(kappa log X/loglog X), k=O((log X/loglog X)^2), with kappa>0 small depending on A,eta. Except for O(X^(2/3+eta)) starting indices n∈[X,2X], every subset of at most R distinct actual squared owner primes X<p_i<= (2X)^A with p_i>n and p_i²|n!+c has the following property. Write q_i=(n!+c)/p_i². Across uniformly weighted DISTINCT squarefree divisors D obtained as products of k primes in (X/2,X], labels a_i determined by
    {q_i/D} = a_i/p_i²+c/(p_i² D),  a_i∈(Z/p_i²Z)^×,
are jointly uniform on the whole independent unit grid with relative error O_B(X^−B), for any fixed B>0 (choose k accordingly). This is an automatic statement about arbitrary true cofactors, no polynomial-profile assumption. The same holds for cofactor tuples on possibly different good rows in the dyad with distinct primes.

Stronger real-resolution variant: choose positive tau,rho,sigma with sum < eta/10, and a in any fixed compact subinterval of (−log 2,0). Keep only D with log(D/X^k)∈[k a−w/2,k a+w/2], w=X^(−tau). The same independent unit grid law holds, now with relative error O(k X^(−rho)), on this unweighted band centered at (X exp(a))^k and of relative width O(X^−tau). A common good prime set works for every such center. In either variant every cell is realized. The digital label law is exact up to the counting error. For ordinary boxes in [0,1]^r, uniform grid discrepancy and boundary displacement add O(R X^−2).

## Moment sieve and squarefree products

Use the classical multiplicative large sieve for primitive Dirichlet characters, in the translated interval form with bound (N+Q²)sum|a_m|² for coefficients supported on M<m≤M+N. See [the translated character-sieve statement](https://www.cambridge.org/core/journals/compositio-mathematica/article/smooth-numbers-in-arithmetic-progressions-to-large-moduli/D8E4EE07BDAA6D41CCD8C5455D81CD7A), Lemma 3.4, and [Montgomery–Vaughan](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf).

Let I be primes in (X/2,X], L=|I|∼X/(2 log X), Q=floor((2X)^(2AR)), and h=ceil((4A+3)R). Choose kappa so h≤(eta/1000)log X/loglog X eventually, and delta=eta/(10h). For real t let S_chi(t)=sum_{ell∈I}chi(ell)(ell/X)^(it). Expand S_chi(t)^h as a character polynomial of length X^h. Unique factorization bounds coefficient multiplicities by h!, also with the twist, and sum squares is at most h! L^h. The large sieve, with X^h≫Q², gives total over primitive characters of modulus ≤Q: sum |S_chi(t)|^(2h)≤O(X^h h! L^h). Thus at fixed t the number with |S_chi(t)|>(L/2)X^(−delta) is O(4^h (X/L)^h h! X^(2h delta)) = O(X^(0.21 eta)) for sufficiently large X (loosening constants easily); overhead log at most about 3h loglog X, plus 2h delta log X=eta log X/5.

For the untwisted result only t=0 needed. For the thin-band result take T=X^(tau+rho+sigma) and mesh t in [−T,T] at spacing X^(−delta)/(4 log 2). Since |S'_chi(t)|≤L log2, characters good at all mesh points have |S_chi(t)|≤L X^(−delta) uniformly. Union bound costs O(T X^delta) and still leaves O(X^(eta/2)) bad primitive characters. Restrict to nonprincipal primitive conductors supported on at most R primes >X with exponents ≤2, and mark their prime factors. This is O(R X^(eta/2))=O(X^eta) bad primes. If M=prod p_i² for an eligible tuple of good primes, every nonprincipal character mod M induces a good primitive character; since all p_i>X≥ell, induced and primitive values agree on I.

For character chi mod M and z_ell=chi(ell)(ell/X)^(it), the sum over distinct squarefree products equals e_k(z). The identity k! e_k=Σ_{pi∈S_k}sgn(pi) prod_{cycles C} S_{|C|} follows by expanding prod(1+z_ell z)=exp(Σ_{j≥1}(−1)^(j−1)S_j z^j/j) and the permutation cycle-index formula. For a term with f fixed points, normalize by L^k; its magnitude is at most X^(−delta f)L^(−(k−f)/2)≤X^(−delta k) for delta<1/3. Thus with V=binom(L,k), since (L)_k∼L^k and k≪R², relative character sum ≤2 k! X^(−delta k). Here delta log X≥100 loglog X at the chosen kappa, while log k≤3 loglog X. This decay dominates any exp(C k log k) loss with C as needed below. For untwisted case choose k≥2(2AR+B+3)/delta; orthogonality gives D residue classes uniform relative O(X^−B) across (Z/MZ)^×.

## Polynomially thin prescribed real product bands

Use [Huxley’s prime number theorem in short intervals](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0015/PPN356556735_0015.pdf#page=173) at lengths at least x^(7/12+fixed margin). Here all short prime intervals used have lengths ≫X^(1−tau−rho) or ≫X/k, safely above the threshold. Define u(D)=log(D/X^k), u0=k a, band J0=[u0−w/2,u0+w/2], w=X^−tau. Let V0=#products in J0 and v=X^(−tau−rho).

Lower bound: choose k−1 distinct primes with log(ell/X) within a fixed-small constant divided by k of a. There are ≫L/k options for each, and the final prime hits the target log band in an interval of width w with center within a fixed interior margin of [−log 2,0], giving ≫Lw options; exclusion of the previous primes is negligible. Dividing ordered tuple count by k! proves V0/V≥w(c0/k)^k for fixed c0>0. Thus log(V/V0)≤tau log X+O(k log k).

Boundary bound: let U be products with u(D) within 2v of either boundary of J0. For each product near the lower boundary some factor has log(ell/X)≤a+κ0/2, where κ0>0 is a fixed interior margin; choose one deterministically and increase it by replacing with a prime in a log interval of width w/2 so the new product lies in the central half of J0. Replacement prime interval lies in [X/2,X] by the margin room and has ≫Lw options before excluding previously used primes. Similarly choose a downward replacement at the upper boundary. Conversely each product after replacement has at most k choices of the changed factor and O(Lv) choices of inverse prime, by the short-interval upper bound in the known original boundary band. Counting edges gives #U ≪ k(v/w) V0 ≪ k X^−rho V0. This argument is uniform in the prescribed interior center a.

For the Fourier sandwich, let K_J be convolution of J normalized indicators of [−v/(2J),v/(2J)], so support of K_J is [−v/2,v/2]. Convolve the indicator of J0 expanded by v at each end, and the indicator contracted by v, giving f_+, f_- respectively; 0≤f_-≤1_{J0}≤f_+≤1 and only the counted boundary buffer differs. Each Fourier transform obeys absolute bound O(min(w,1/|t|) min(1,(2J/(v|t|))^J)), with L1 norm O(1+log(Jw/v)) and tail beyond T bounded by O((2J/(vT))^J). Choose J sufficiently large O_{A,eta,tau,rho,sigma}(R), since vT=X^sigma and k log k/log X=O(R), to dominate φ(M), V/V0, and X^rho with a power margin. Fourier inversion now gives uniform nonprincipal weighted sums ≤O(V [(log X)k! X^(−delta k)+(2J/(vT))^J]). Choose k a sufficiently large constant multiple of (2AR+tau+rho+5)/delta: the loss exp(O(k log k)) from V/V0, with the explicit lower bound above, is absorbed since delta log X≫log k by kappa small. Relative weighted scalar error after orthogonality is o(X^−rho), uniformly for each unit class mod M. Since sums of f_+ and f_- both equal V0(1+O(k X^−rho)), the same relative accuracy O(k X^−rho) holds for the original unweighted D in the band. D lies in positive relative real width exp(w)−1=O(X^−tau) around the prescribed center, despite R growing.

A short-input variant without Mellin inversion: take prime I in [Y,Y+H] with Y≈X/2 and H=Y X^(−omega/h), 0<omega<eta/10. Huxley gives L≍H/log X, and in the bad-character count the only new cost is (X/L)^h=(X/Y)^h X^omega (log X)^h. The character polynomial is supported in a translated interval of length O(h H Y^(h−1)) when hH/Y=o(1) (the translated large sieve is valid), although the cruder X^h bound already suffices. Product relative width is O(k X^(−omega/h)), a fixed negative power of log X for growing R when kappa is small; the Mellin argument above gives genuinely polynomial relative width even with growing tuples.

## Phase transfer, exceptional rows, and unrestricted additive gaps

If D divides n! and p_i>n, then D is prime to p_i, as is the fixed nonzero c for n large. Set z_i=q_i mod D, 0≤z_i<D. The integer a_i=(p_i² z_i−c)/D has a_i≡−c D^(−1) mod p_i². Since D>|c| and a_i is a unit, 1≤a_i≤p_i²−1. Thus z_i/D equals a_i/p_i²+c/(p_i²D) exactly, no wrap. CRT maps a unit D mod M bijectively onto the tuple of a_i units. Each unit grid in [0,1] has interval discrepancy O(p_i^−2) by subtracting multiples of p_i, and the tiny perturbation shifts a box count by O(sum p_i^−2). This phase result uses no cofactor profiles at all.

Any fixed exceptional prime p owns O(X^(2/3)) rows in the dyad, since all its considered rows n have n<p. Ordered short gaps h≤H0 between its rows start at distinct modulo-p roots of c∏_{j≤h}(n+j)−c, at most h per h. Long gaps account for O(X/H0). Take H0≈X^(1/3); a finite shift menu increases root counts by a fixed factor. O(X^eta) exceptional primes therefore affect O(X^(2/3+eta)) rows.

Independent arithmetic gap for arbitrary true cofactors (not requiring good primes): Take distinct owner primes p_i>n_i≥X, p_i≤(2X)^A, q_i=(n_i!+c_i)/p_i², and integer weights b_i, at least one not divisible by its p_i². With W0=floor(X)! and M=prod p_i²,
 sum b_i q_i − sum b_i c_i/p_i² = (W0/M) sum b_i (n_i!/W0)(M/p_i²).
The integer rightmost sum is nonzero modulo some p_i² using its surviving term, since p_i>n_i. Therefore its magnitude is ≥1, giving absolute gap W0/M around the tiny rational offset, allowing up to (1/(2A)−epsilon)X distinct owner primes before the gap ceases to be exponentially large. This is a deterministic linear-spacing constraint, not a singleton count.

## Checks and limitations

Exact BigInt tests at ten genuine n!±1 owner pairs n≤400,p≤25,000 passed 1,154 cofactor phase identities over squarefree dividing moduli and 528 two-owner gap identities in intersecting dyads. These do not prove the asymptotic estimates. The law samples many smooth denominators D far below n!. It does not upper-bound the probability that a specified prime becomes a witness in the first place. Large residue diversity is compatible with every row having a distinct owner; no unrestricted p² exclusion or fixed-shift breakthrough.
## Polynomial spacing for actual cofactors

The additive spacing statement extends to polynomial expressions, without any phase hypothesis. Take actual cofactors \(q_i=(n_i!+c_i)/p_i^2\), let \(n_0=\min_i n_i\), and put \(W=n_0!\), \(A_i=n_i!/W\). Let \(P\in\mathbb Z[T_1,\dots,T_r]\) have total degree \(d\), coordinate degrees \(d_i\), and coefficient \(\ell^1\)-norm \(\lVert P\rVert_1\). Put \(\mathcal M=\prod_i p_i^{2d_i}\). Then
\[
 \mathcal M\left(P(q_1,\dots,q_r)-P(c_1/p_1^2,\dots,c_r/p_r^2)\right)
    \in W\mathbb Z .
\]
This follows by expanding the integer polynomial
\[
 G(t)=\mathcal M P\big((A_1t+c_1)/p_1^2,\ldots,(A_rt+c_r)/p_r^2\big)
\]
and using \(t=W\). In particular if \(P(c_i/p_i^2)\) is not an integer, its distance to the actual integer polynomial value is at least \(W/\mathcal M\). Even if it is integral, either the two values coincide or the same gap holds. This congruence needs no bound on the distances between the rows.

There is full rigidity on short blocks. If \(n_0\le n_i\le n_0+H\), \(C=\max_i|c_i|\), and
\[
                  \mathcal M\lVert P\rVert_1(C+(n_0+H)^H)^d<W/4,
 \tag{6}
\]
then any exact relation \(P(q_1,\dots,q_r)=0\) is already an identity on the rational affine line \(((A_i t+c_i)/p_i^2)_i\). More quantitatively, if \(G\) has degree \(j\ge1\), the sign of \(P(q_i)\) is its leading sign and
\[
                         |P(q_i)|\ge\frac{3 W^j}{4\mathcal M}.
\]
Indeed the sum of the absolute coefficients of \(G\) is bounded by the left side of (6); the nonzero leading coefficient is an integer of absolute value at least one and the lower terms at \(W\) have total absolute value less than \(W^j/4\). The degree-zero case is exact and gives the value \(G(0)/\mathcal M\).

For example, for a multilinear \(P\) the denominator is only \(\prod_i p_i^2\), regardless of its total degree. At \(X\le n_i\le 2X\) and \(p_i\le(2X)^A\), (6) holds if \(2A r+dH\le(1-\epsilon)X\), the shifts are bounded, and \(\log \lVert P\rVert_1=o(X\log X)\), for any fixed \(\epsilon>0\). Thus the exact statements concern growing tuples of actual cofactors as well as fixed tuples. This rules out accidental low-height algebraic relations, not arbitrary isolated prime-square divisors.
