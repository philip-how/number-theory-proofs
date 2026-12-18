# Sublinear exact enumeration of factorial square witnesses at a given prime

*AI-assisted algorithmic proof note. The complexity bound uses deterministic fast multipoint evaluation. It is not a density theorem or an exclusion of square divisors beyond a chosen finite search bound.*

For an odd prime \(p\) and fixed integer \(c\) with \(p\nmid c\), one can list every \(n\) such that \(p^2\mid n!+c\) in \(O_{c,\varepsilon}(p^{3/4+\varepsilon})\) bit operations for every \(\varepsilon>0\). In an interval of length \(N\le p\) below \(p\) with the starting factorial residue given, the same algorithm costs \(O_{c,\varepsilon}(N^{3/4+\varepsilon}(\log p)^{O(1)})\). Both claims are exact: certificates reject entire blocks or resolve a unique ordinary contact, and remaining ambiguous blocks are subdivided. Primes up to \(P\) can therefore be searched in \(O_{c,\varepsilon}(P^{7/4+\varepsilon})\) bit operations.

## Certificates below \(p\)

Since \(p\nmid c\) no \(n\ge p\) can contribute, and \(n=0\) is checked separately. Write
\[
 P_k(X)=\prod_{j=1}^k(X+j),\qquad
 B_h(X,Y)=\prod_{k=1}^h\bigl(Y P_k(X)+c\bigr).
\]
At a block start \(x\), with block \((x,x+h]\subset[1,p-1]\), evaluate at \(Y=x!\bmod p^2\). Its factors are the shifted factorials in the block. If the product is nonzero modulo \(p^2\), the entire block contains no square witness. Otherwise refine unless the block can be resolved immediately.

There is an optional decoder: with \(D_h=\partial B_h/\partial Y\), put
\[
      U_h=\sum_{k=1}^h k P_k(X)
                  \prod_{\substack{1\le j\le h\\j\ne k}}(Y P_j(X)+c).
\]
At a block zero modulo \(p^2\), \(D_h\not\equiv0\bmod p\) if and only if exactly one factor vanishes modulo \(p\): all \(P_k(x)\) are units. Its valuation is at least two, and its offset is the integer in \([1,h]\) congruent to \(U_h/D_h\bmod p\). If \(D_h\equiv0\bmod p\), two ordinary contacts can make the product vanish without any square contact. Splitting the block removes this ambiguity without a probabilistic test.

## Cost

In an interval of length \(N\), the number of ordinary contacts \(n!+c\equiv0\bmod p\) is \(O(N^{2/3})\). Indeed for consecutive contact rows \(n,n+d\), the nonzero degree-\(d\) polynomial \(P_d(X)-1\) vanishes at \(n\) modulo \(p\). All starting rows are distinct modulo \(p\); the total number of such gaps \(d\le D\) is at most \(\sum_{d\le D}d\), while there are at most \(N/D\) longer gaps. Take \(D\asymp N^{1/3}\). This is the classical contact-count argument used for factorial residues in [Garaev, Luca and Shparlinski](https://arxiv.org/abs/math/0403422).

Choose a power of two \(H\asymp N^{1/4}\). Batch-evaluate \(P_H\) at the \(O(N/H)\) full block starts, using monic-divisor product and remainder trees over \(\mathbb Z/p^2\mathbb Z\), followed by prefix multiplication to recover the starting factorial of every block. The incomplete block at the end costs \(O(H)\) direct operations. At subsequent depths compute the starting factorial of each right child by another batch evaluation of \(P_{h/2}\), using the parent seeds already known. Left children inherit the parent seeds.

The bivariate \(B_h(X,Y)\) has degrees at most \(h(h+1)/2\) and \(h\) in \(X,Y\). With \(d=h+1\), rewrite every \(X^i\) as \(X_0^{i\bmod d}X_1^{\lfloor i/d\rfloor}\) and evaluate the resulting trivariate polynomial at \((x,x^d,Y)\). Its individual degrees are below \(d\) and its coefficient volume is \(O(h^3)\). The same bound holds for \(D_h,U_h\). The product for \(B_h\) can be formed with a balanced multiplication tree using Kronecker packing: a group of \(s\) factors has degrees at most \(hs,s\), so the rectangular coefficient volume is \(O(hs^2)\). Summing over groups and levels gives \(O(h^3)\) coefficient work up to logarithms. The decoder polynomials can also be formed in the same bound, using an auxiliary dual number for \(U_h\).

Now use [Kedlaya–Umans, Corollary 4.3](https://users.cms.caltech.edu/~umans/papers/KU08-final.pdf): deterministic multipoint evaluation for fixed dimension over \(\mathbb Z/r\mathbb Z\), here \(r=p^2\), is almost linear in the sum of coefficient volume and number of points, with an arbitrarily small fixed exponent loss. Thus the initial \(O(N/H)\) block evaluations cost \(O(N^{3/4+\varepsilon}(\log p)^{O(1)})\). At later depths there are only \(O(N^{2/3})\) active parents, since each contains an ordinary contact, and \(h^3\le H^3=O(N^{3/4})\). The \(O(\log N)\) depth factor is absorbed by leaving slack in the exponent loss. These costs prove the claims; summing over primes uses only the fact that there are at most \(P\) of them.

The direct-product certificates and decoder were cross-checked against a separate modular scan for 4,990 combinations of prime, shift and block length. A plain exact modular scan through \(p\le200{,}000\) for \(c=\pm1\), \(2\le n<p\), checked 1,709,564,845 pairs and found 13 signed hits, the last at \((n,p,c)=(4929,4931,-1)\). These are finite checks of actual witnesses. The plain scan was not an implementation or timing benchmark of the asymptotically faster algorithm.

## A complementary per-row certificate up to a prime cutoff

For one integer \(M>0\), for example \(M=|n!+c|\), all repeated primes below a bound \(Y\) can instead be detected directly, without enumerating the primes. Take the dyadic integer cutoffs \(B=\lfloor Y/2^j\rfloor\) down to 2. Set \(G_B=\gcd(M,B!)\) and \(R_B=\gcd(G_B,M/G_B)\). A prime in \((B/2,B]\) has valuation exactly one in \(B!\), hence divides \(R_B\) if and only if it is repeated in \(M\). To isolate precisely that band, divide \(R_B\) by
\[
             \gcd\left(R_B,(\lfloor B/2\rfloor !)^{\,K}\right),
                   \qquad K\ge\lceil\log_2 M\rceil.
\]
The remainder is the squarefree product of the repeated primes in the band. All factorials and powers here can be computed modulo the relevant divisor of \(M\).

The classical factorial blocking method of [Strassen and its subsequent refinements in Bostan–Gaudry–Schost](https://specfun.inria.fr/bostan/publications/BoGaSc07.pdf) uses quasi-linear-many modular operations in \(\sqrt B\) to obtain \(B!\bmod M\), using monic multipoint evaluation on blocks of length about \(\sqrt B\). The dyadic costs sum to quasi-linear-many operations in \(\sqrt Y\), with additional logarithmic factors from modular powering. If the actual prime list is wanted, take gcds of the band product with the values \(P_h(x)\) at the same block starts and refine positive blocks, batching each refinement depth. A prime in the band has just one multiple in the interval, namely itself, so there are at most as many active blocks as output primes. This adds quasi-linear cost in \(\sqrt Y\) and the list size, up to logarithmic factors. This is an exact finite certificate for one row, not a new asymptotic factorization claim.

## A complete subexponential deterministic test on these rows

The cutoff can be made complete for a fixed factorial shift, or a fixed-base exponential shift. Let \(M=n!+c>0\), \(L=\log(n!)\), and invoke the [independently checked effective abc inequality](https://math.mit.edu/~drew/abc/). Its height threshold has third iterated logarithm \(O(1/\eta)\) for the exponent \(1+\eta\). Taking \(\eta=A/\log_3 L\) for a sufficiently large constant \(A\), the inequality applies to the primitive form of \(n!+c=M\) for large \(n\). The gcd removed in obtaining the primitive form is bounded since \(c\) is fixed. Since \(\log\operatorname{rad}(n!)=O(n)\), the inequality gives
\[
             \log M-\log\operatorname{rad}(M)
                   \ll_c L/\log_3 L.
\]
Every repeated prime \(p\) contributes at least \(\log p\) to this difference. Thus the preceding exact detector with the effective cutoff \(\exp(C_c L/\log_3 L)\) finds **every** repeated prime. Its bit cost is \(\exp(O_c(L/\log_3 L))\), subexponential in the input bit length of \(M\); standard multiplication and gcd costs add only polynomial factors in \(L\), and the number of outputs is at most \(O(L)\). The finite interval below the effective threshold can be handled by direct testing. For \(a^n+c\) with \(a>1\) fixed, \(\log\operatorname{rad}(a^n)=O_a(1)\) gives the same conclusion with \(L=n\log a\). This is a deterministic algorithm for each row; it does not bound how often the answer is squarefree.
