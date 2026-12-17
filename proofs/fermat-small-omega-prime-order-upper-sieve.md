# A log-log saving for tame prime-order and almost-prime-order candidates

*AI-assisted proof note, December 2026. No priority claim.*

This concerns actual orders of 2 modulo primes. The sieve does not evaluate the Wieferich lift, and its bound is much too large to rule out a Wieferich rank cover.

## Theorem
For each fixed integer K≥1, the number of primes p≤X for which the odd part d_p of ord_p(2) has Ω(d_p)≤K (counting multiplicity, and including d_p=1) is
\[
 \ll_K \frac{X(\log_3 X)^{K-1}}{\log X\,\log_2 X}.
\]
In particular all exact prime odd ranks, across every dyadic color, satisfy the upper bound for K=1. The reciprocal sum of all prime odd-rank candidate primes up to X is O(log_3 X), by partial summation. This is an upper bound on tame eligible primes, not on genuine repeated divisors. A stronger estimate using checked Dedekind ERH, as well as actual-rank deletion criteria in restricted cones, is given in the [reciprocal-rank note](fermat-reciprocal-rank-cutoffs.md).

## Proof
Fix K and choose y=(log X)^(1/[100(K+5)]), D=y^4. For each odd prime q≤y let E_q(p) be p≡1 mod q and 2 not a q-th power in F_p. This is a sufficient condition for q|ord_p(2). Disregard p≤y (O(y) primes). The fields L_q=Q(ζ_q,2^(1/q)) are linearly disjoint across odd q. Their degree is q(q−1), maximal abelian subfield Q(ζ_q), and their inertia at q surjects to the cyclotomic quotient. The normal closure of inertia contains the translation subgroup by conjugating a lift of a nonidentity cyclotomic unit. Hence no nontrivial Galois subfield of L_q unramifies q, while the compositum of the other fields is unramified there. See the [tame rank density calculation](fermat-minimal-wieferich-rank-cover.md#2-exact-tame-prime-densities) for the same ramification argument.

For each squarefree odd d (product of q≤y), set L_d=∏_{q|d} L_q and F_d=Q(ζ_d). Simultaneous E_q for q|d means Frobenius lies in H=Gal(L_d/F_d)=∏ C_q with every coordinate nonidentity. This is a conjugacy-invariant subset and has relative density 1/d in Gal(L_d/Q). For d≤y^(K+4), uniformly log(D_F Q n_F^{n_F})≪d² log d and n_F≤d: use [L_d:Q]≤d² and root discriminant ≤∏(2q²), and bound all relative conductor norms by the norm of the relative discriminant via conductor-discriminant. Theorems 1.4 and 3.1 of [Thorner–Zaman](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf) then give exponentially decaying relative errors exp(−(log X)^c) for fixed K, including after summing classes by additive density.

The one possible exceptional real Hecke character belongs to the character group of H. This has odd order, so only the trivial H-character is real. Its L-function is ζ_{F_d}, whose Euler product factors into primitive Dirichlet L-functions of conductors dividing d; a nonreal conjugate pair cannot supply the simple real zero. Fix small effective c_0; any zero at distance at least c_0/log_2 X from one makes a negligible relative contribution to the prime count. Closer zeros lie in the simple-real-zero region and Landau–Page permits at most one relevant real Dirichlet character across all the d≤y^(K+4). If such a character occurs, omit an odd prime q_* dividing its conductor from the sieve; all fields actually used thereafter have d coprime to q_*, so cannot supply this exception. This costs at most 3/2 in the sieve product. If there is none, omit no prime. The resulting simultaneous E_q count is Li(X)/d with uniform relative exponentially small error, for d in the used range. At d=1 invoke the effective ordinary prime number theorem. The fields discard only p≤y or p=2; allowing a uniform additive O(y+1) per sieve evaluation is harmless at this level. Use true uniform errors; this argument does not require the norm fields with d>range.

Remove primes with 2^{v_2(ord_p2)}>(log X)^1/20: all lie in one nested progression p≡1 mod the smallest dyadic number exceeding that threshold and contribute O(X/(log X)^(1+1/20)) by Brun–Titchmarsh. In the remaining range, if Ω(d_p)≤K and all prime factors of d_p are ≤y, then ord_p(2)≤(log X)^1/20 y^K. Such p are divisors of ∏_{n≤T}(2^n−1), T=(log X)^1/20 y^K, numbering O(T²), negligible. Otherwise at least one prime factor of d_p exceeds y, and hence p can belong to at most K−1 of the events E_q used in the sieve (each event supplies a distinct small prime divisor).

For each exact hit set S of size j≤K−1 among used primes q≤y, impose all corresponding E_q and upper-sieve against the rest. The multiplicative local density for any subset of further tests of squarefree product d≤D is (∏_{q∈S}1/q)/d. S and d are disjoint; their product is at most y^(K+4), and has no q_*. Upper linear-sieve weights at level D are bounded and have standard dimension-one main product, since g(q)=1/q and log D/log y=4. The upper bound is
\[
 \ll \frac{\operatorname{Li}(X)}{\log y}\prod_{q\in S}\frac1q.
\]
Remainder sum ≤exp(−(log X)^c) Li(X)(∏_{q∈S}1/q)∑_{d≤D}1/d is uniformly negligible. The Euler product loss from removing S and q_* is bounded depending only on K. Sum over S, using ∑_{q≤y}1/q≪loglog y, giving Li(X)(loglog y)^(K−1)/log y and the assertion.

