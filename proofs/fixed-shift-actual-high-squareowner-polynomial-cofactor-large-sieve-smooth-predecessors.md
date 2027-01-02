# Polynomial cofactor exclusion for actual high prime squareowners of EVERY fixed signed shifted-power sequence

2 January 2027. This substantially strengthens the primitive-order CRT/cofactor-injection theorem: the cofactor lower cutoff is now a genuine power of the exponent rather than n times a stretched-log exponential. It uses the arithmetical large sieve and Lichtman's unconditional smooth-shifted-prime lower bound as named classical/research inputs. The result is for literal fixed-shift prime-squareowners, not moving shifts and not merely pair spacing; it remains a high-height sector only.

## Theorem

Fix integer base b≥2 and fixed signed integer c≠0. Put
    β0=15/(32 sqrt(e)) = 0.2843...,
    δ0=(1−β0)/(1+β0) = 0.557... .
For each fixed 0<δ<δ0, there exists κ>0 such that the number of integer n∈[X,2X] with any actual prime p satisfying
    b^n+c=A p²,     1≤A≤n^(1+δ)
is O_(b,c,δ)(X^(1−κ)). In particular for relative density one of integer exponents AND of prime exponents,
    p² | b^n+c, p prime  ==>  (b^n+c)/p² > n^(1+δ).
This excludes genuinely near-maximal high square-prime divisors for a fixed literal shift, even without rank/coindex information. It includes independent and homogeneous shifts, positive and negative signs, every b≥2, and every possible actual depth above two. No conclusion is claimed for the unrestricted lower-height owner sector or for squarefree infinitude.

## 1. A large prime palette with one small exponent modulus

Choose fixed numbers α>1 and β>β0 with
    αβ<1,       δ<(α−1)/(α+1).
These are possible precisely because δ<δ0: choose α between (1+δ)/(1−δ) and 1/β0, then β slightly above β0 with αβ<1. Write Q=(log X)^α.

Use Lichtman, *Primes in arithmetic progressions to large moduli, and shifted primes without large prime factors*, arXiv:2211.09641, Theorem 1.1, primary PDF https://arxiv.org/pdf/2211.09641 (the quantitative statement has been directly checked). For fixed nonzero a and β>15/(32 sqrt(e)), it gives for some fixed C>1 at all sufficiently large Q at least
    ≫ Q/(log Q)^C
primes q in (Q,2Q] whose predecessor q−a has all prime factors at most Q^β. Apply with a=1 and let the palette consist of these primes, discarding q|b and q=2 (irrelevant for large Q). Denote its size t≫Q/(log Q)^C. This named theorem is used as input, not re-proved here.

Define the common exponent modulus
    M=prod_(ell prime, ell≤Q^β) ell^(floor(log(2Q)/log ell)).
Then every actual q−1 from the palette divides M, and hence ord_q(b)|M. In particular b^n modulo q depends only on n modulo M. The modulus is even and
    log M ≤ π(Q^β) log(2Q) = O_β(Q^β)
          = O((log X)^(αβ)) = o(log X),
by Chebyshev's prime bound. Thus M=X^o(1). Crucially we do NOT require the product of the palette primes themselves to be smaller than X or the cofactor cutoff.

## 2. Literal same-shift cofactor multiplicity

This elementary step is unchanged from the primitive-order CRT proof. Take integer X and normalize actual n∈[X,2X] to common scale F=b^(2X). With K=b^(2X−n)=f w², actual b^n+c=A p² gives
    N_n=F+cK=(fA)(w p)².
All such N_n lie within O_c(sqrt(F)) of F and are distinct as n varies. For a fixed original cofactor integer A and a fixed residue class n mod M, the parity of n is fixed (M even), so f is fixed as either 1 or sf(b). Consecutive integer square multiples of fA near F have gap ≫sqrt(fA·F)≥sqrt(F). Thus O_c(1) actual distinct n at most can use a particular original A in this residue class, uniformly even for small A. No prime condition is needed in the normalization.

For the cofactor cutoff A≤A0=(2X)^(1+δ), the actual original prime p satisfies p²≥b^X/X^O(1); consequently p exceeds every q in the palette by a vast margin. It is a unit modulo all q. This gives the exact cofactor residue exclusion: for fixed exponent class a mod M,
    A p² ≡ b^a+c (mod q).
If b^a+c≡0 mod q, the cofactor is in the single class 0; otherwise it is in one specified coset of the nonzero squares, with (q−1)/2 residue classes. In either case the number ν(q) of allowed residue classes is ≤(q−1)/2 for q≥3, and the excluded-to-allowed ratio g(q)=(q−ν(q))/ν(q) is at least 1. This also handles q|c and either sign of c; no independence assumption enters.

## 3. Arithmetic large sieve instead of full CRT product

Use the standard unconditional arithmetic large sieve inequality in the following exact form. For integer A0 and sieve level D_s, and a set of integers in [1,A0] confined to ν(q) allowed residue classes at each prime q≤D_s, its size is at most
    (A0+D_s²)/G(D_s),
    G(D_s)=sum_(d≤D_s, d squarefree) prod_(q|d) (q−ν(q))/ν(q),
where primes with no restriction have ν(q)=q and hence zero weight. A primary explicit statement is E. Kowalski, *Amplification arguments for large sieve inequalities*, equation (1), page 1, https://people.math.ethz.ch/~kowalski/two-remarks-large-sieve.pdf ; its harmonic bound may use A0+D_s²−1 by Montgomery–Vaughan/Selberg. The source's statement has been checked. Apply separately to the cofactors in each fixed exponent residue a mod M, with the exact palette constraints just shown, and D_s=floor(sqrt(A0)).

Palette primes satisfy q≤2Q≪D_s. Let
    k=floor(log D_s/log(2Q))
      = ((1+δ)/(2α)+o(1)) log X/log log X.
Every product of k distinct palette primes is a squarefree modulus ≤D_s. Its weight is at least 1 since all g(q)≥1. Their number is binom(t,k), and t/k→infinity since α>1 despite the log denominator in Lichtman's lower bound. Hence
    G(D_s) ≥ binom(t,k) ≥ (t/k)^k.
The lower bound on t yields
    log(t/k) ≥ (α−1)log log X − O(log log log X),
so
    G(D_s) ≥ X^((1+δ)(α−1)/(2α)−o(1)).
Since A0+D_s²≪X^(1+δ), the number of possible A in this residue class is at most
    X^((1+δ)(α+1)/(2α)+o(1)).
This bound is uniform across the exponent classes, including those for which some residues are zero.

Finally by the actual multiplicity bound of §2, one candidate cofactor A can supply only O_c(1) distinct exponents in a fixed class. Sum over M=X^o(1) classes. Total bad n are at most
    X^((1+δ)(α+1)/(2α)+o(1)).
The exponent is strictly less than 1 by our choice of α,δ. Take any fixed κ smaller than the positive gap. This proves the theorem, and division by X/log X proves relative-density-zero among prime exponents.

## 4. Scope and ingredients

The q palette has polylogarithmic primes with smooth predecessor, regardless of actual owner rank; the actual high prime p need not belong to any particular arithmetic progression. The smooth-predecessor exponent modulus is small enough to freeze all residue tests, and the arithmetic large sieve replaces the too-large full CRT product. Both are essential to the genuine positive power improvement. For reference one could instead invoke Baker–Harman, *Shifted primes without large prime factors*, Acta Arith. 83 (1998), Theorem 1, yielding exponent 0.2961 and hence δ below (1−0.2961)/(1+0.2961); Lichtman's explicit dyadic theorem gives the stronger stated constant.

The argument also works whenever the chosen (possibly composite) square root is coprime to all palette primes. It does not automatically cover arbitrary composite square roots, nor squareowners with cofactor greater than n^(1+δ). No claim that all fixed-shift rows have been handled or that Erdős 1102 is solved.


## 5. Density-one extension to ALL actual integer square roots (including maximal square part)

One can remove the prime-root restriction entirely for a density-one conclusion, with a quantitative exceptional count for the zero-palette sector as well. Let the fixed palette of §1 have t primes. Call an exponent bad-zero if at least 3t/4 of them divide b^n+c. Two distinct bad-zero exponents n_1,n_2 share at least t/2 such primes. All q in the palette are coprime b; subtraction gives
    q | b^|n_1−n_2|−1
at each shared prime. The product of these distinct q exceeds Q^(t/2), while b^|n_1−n_2|−1 is smaller than b^|n_1−n_2|. Therefore the spacing of bad-zero exponents is at least t log Q/(2 log b), so
    #{bad-zero n in [X,2X]} ≪_b 1+ X/(t log Q)
                            ≪ X/(log X)^(α−o(1)) = o(X/log X).
Here t≫Q/(log Q)^C and Q=(log X)^α, α>1. This elementary spacing handles integer AND prime exponents simultaneously without Brun–Titchmarsh or an assumption on distribution of exponent residue classes. The primes dividing c cannot contribute to the zero set since they are coprime b.

For every remaining exponent at least t/4 palette primes see b^n+c nonzero modulo q. This nonzero condition is fixed within the exponent residue class modulo M. For ANY actual integer root x of a factorization N=A x², at every nonzero palette prime x is automatically a q-unit (as is A). Thus use just these ≥t/4 primes in the large sieve proof for that residue class; each still has g(q)≥1. Replacing t by t/4 does not change any binomial exponent, and the per-A normalized multiplicity bound never used primality. Consequently among the retained exponents, those having ANY actual square divisor x² with cofactor A≤n^(1+δ) still number O(X^(1−κ)). Combining with the zero-discard set proves the following unconditional density-one statement for every fixed b,c and δ<δ0:

    the squarefree kernel of b^n+c is > n^(1+δ)
for relative density one of integer exponents AND of prime exponents. Here the squarefree kernel means the cofactor after removing the maximal integer square; this equivalence is exact because every other square divisor gives a cofactor at least as large. The total exceptional count for arbitrary roots is O(X/(log X)^(α−o(1))) plus the surviving power-saving term O(X^(1−κ)); this is relative-density-zero even on prime exponents. The full polynomial exceptional count of §1 remains a prime-root result. This kernel lower bound is a genuine stronger fixed-shift conclusion but remains far short of squarefreeness of the original number.

## 6. Every fixed power depth m≥2 using the smooth-predecessor AP extension

The same conclusions hold for any fixed integer depth m≥2: the count of exponents having a prime p with A p^m=b^n+c and A≤n^(1+δ) is O(X^(1−κ)), and for relative-density-one integer and prime exponents the cofactor after removing the maximal integer m-th power exceeds n^(1+δ). The constant threshold δ0 is unchanged.

For this use the unconditional fixed-modulus smooth shifted prime theorem of A. Jha, A. Nath and E. Tron, Theorem 5.1, primary publisher PDF https://www.impan.pl/shop/en/publication/transaction/download/product/116623#page=12 (the theorem's displayed equation (5.1) was checked in the indexed publisher text). It is an explicitly stated extension of Lichtman's result: for fixed nonzero integer a and β>15/(32 sqrt(e)), there exists C≥1 giving ≫Q/(log Q)^C primes Q<q<2Q with P^+(q−1)≤Q^β and a|q−1. Apply with a=m. Thus each palette prime has q≡1 mod m and its nonzero m-th power subgroup contains exactly (q−1)/m elements. For a prime root p in the relevant cofactor range, p≫Q since m is fixed. At any palette prime the cofactor is confined to one residue at a zero, or one coset of the subgroup of size (q−1)/m at a nonzero. Hence sieve weights are at least m−1≥1 (or even larger at zeros), and the same binomial count suffices. For general integer roots first discard exponents with many zeros exactly as in §5, then use the nonzero-prime subpalette and automatic units.

For the actual injection, write b^(2X−n)=f_n w_n^m with f_n m-free; the normalized actual row is F+cK=(f_n A)(w_n x)^m. The modulus M covers q−1 of each palette prime and therefore is divisible by m, making f_n fixed in an exponent class (it depends only on 2X−n modulo m). Consecutive integer m-th power multiples of f_n A near F have gap ≫F^(1−1/m)≥sqrt(F), so only O_(c,m)(1) actual rows can use the same A per class. This proves the multiplicity step, after which the same arithmetic large sieve count gives the result.

For clarity the new fixed-depth theorem is for each fixed m, not a simultaneous theorem at unbounded m. It gives an unconditional m-power-free-kernel lower bound on density-one fixed-shift exponent rows, not actual m-power-freeness.

## 7. Optional conditional improvement from the recent smooth-shifted-primes preprint

If one assumes the stronger smooth-predecessor lower bound claimed in the unrefereed 2026 OpenAI preprint *Weighted dilation graphs, smooth shifted primes and totient fibers*, primary manuscript folder https://github.com/openai/math/tree/main/preprints/Weighted-Dilation-Graphs-Smooth-Shifted-Primes-and-Totient-Fibers-September-24-2026 , the same large-sieve argument for squares would give every fixed δ<1, i.e. squarefree kernel > n^(2−ε) on relative-density-one integer and prime exponents for each ε>0. The claimed input is t≥Q^(1−o(1)) primes in (2Q,5Q] with Q^β-smooth predecessor, for any fixed β>0; then choose α as large as desired, with β<1/α, and the binomial exponent is unchanged. This is explicitly conditional on the correctness of that preprint, NOT asserted as an independently established unconditional improvement here. The present unconditional sections instead rely on the named Lichtman (and fixed-modulus Jha–Nath–Tron) theorems. The local consequence remains partial even under the stronger smooth-prime assumption.
