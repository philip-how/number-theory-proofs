# Relative parity kernels and pointwise exact-once primes in small factorial cofactors

*AI-assisted proof note. Unconditional. The conclusions constrain the parity kernels or small square-divisor cofactors of actual shifted factorials. They do not exclude arbitrary square divisors.*

Fix nonzero \(c\). For large \(n\), put \(D_n=\operatorname{sf}(n!+c)>0\), where \(\operatorname{sf}\) keeps primes of odd valuation. Write \(t_n=\operatorname{sf}_{\pm}((n!+c)/c)\), where the signed convention keeps the sign of the argument. Thus in squareclasses \(t_n=cD_n\). For \(X\le n\le 2X\), any squarefree signed product \(t\) of these \(t_n\), with any subset of the rows, is \(1\bmod8\). It has no prime factor at most \(X\) and its Kronecker character is \(+1\) on all \(X\)-smooth integers.

Indeed \(1+n!/c\) is an integer congruent to \(1\bmod8\) and \(1\bmod\ell\) at each prime \(\ell\le X\): if \(\ell\mid c\), the factorial valuation eventually exceeds the fixed valuation of \(c\) there. Removing odd square divisors gives the character statements, and taking products preserves them. For \(t\ne1\) the character is nonprincipal and primitive of conductor \(q=|t|\), since the signed squarefree \(t\) is \(1\bmod4\). In particular \(-1\) does not occur as a signed product. These observations allow the following pointwise bounds with no size restriction on the original factorial kernels.

## Small relative conductors

For each fixed \(\eta>0\) and large enough \(X\), every such \(q>1\) satisfies
\[
                        q>X^{4\sqrt e-\eta}.
\]
This is the classical Burgess least quadratic nonresidue argument. At conductor \(q\le X^{4\sqrt e-\eta}\), apply the [Burgess character-sum bound for cubefree modulus](https://doi.org/10.1112/plms/s3-13.1.524) up to \(N=\lfloor q^{1/4+\epsilon}\rfloor\), with fixed \(\epsilon>0\) small enough. The sum is \(o(N)\) as \(q\to\infty\). But \(\log N/\log X\) is bounded below \(\sqrt e\) by a fixed margin. The Dickman formula \(\rho(u)=1-\log u\) for \(1\le u\le2\) shows that more than half of \(n\le N\) are \(X\)-smooth, by a fixed margin (all if \(N\le X\)). Since \(\chi(n)=+1\) on these and \(\chi(n)\ge-1\) elsewhere, this is a contradiction. Here and below monotonicity permits applying smooth-number asymptotics only at fixed exponents. In particular distinct kernels \(D_n,D_m\) cannot differ by a squarefree product smaller than \(X^{4\sqrt e-\eta}\), as their signed quotient corresponds to \(t_n t_m\).

For fixed polynomial cap \(q\le X^A\) there is a more precise support restriction, with \(P_1\ge P_2\) the two largest distinct prime factors (take \(P_2=1\) for a prime):
\[
            P_1>X^{2\sqrt e-\eta}\quad\hbox{or}\quad P_2>X^{\sqrt e-\eta}.
\]
Suppose not, and choose \(N=\lfloor X^\gamma\rfloor\) with \(\gamma<\sqrt e\) sufficiently close to \(\sqrt e\), so the same smooth majority applies. If \(q\le N\), the Pólya–Vinogradov bound contradicts that majority because \(q>X\) and \(\sqrt q\log q=o(N)\). Otherwise use [Cochrane–Granville–Zheng, Theorem 1](https://arxiv.org/html/2601.10927v1#Thmtheorem1) with \(f=x,g=0\). The exponent \(\delta\) can be chosen from one fixed finite set so \(y=q^\delta\) has both \(P_2\le y,\ P_1\le y^2\), and \(y^{1+\epsilon}\le N\), with fixed slack. To see this, place \(\delta(\log q/\log X)\) in a fixed compact interval strictly between \(\max(\sqrt e-\eta,\sqrt e-\eta/2)\) and \(\gamma\); a finite grid suffices for \(\log q/\log X\in[\gamma/2,A]\). The modulus is squarefree and all primes dividing it exceed \(X\), avoiding every fixed exceptional prime of the theorem. The induced conductor there is exactly \(q\). Thus the character sum is \(o(N)\), again impossible.

## A growing support lower bound

For fixed \(\eta>0\) and \(\beta<1/\log2\), the same alternative in the previous display holds for **any** such product \(t\) if \(\omega(q)\le\beta\log\log\log X\), without a polynomial cap. Apply [Cochrane–Granville–Zheng, Theorem 3](https://arxiv.org/html/2601.10927v1#Thmtheorem3) in place of Theorem 1. Put \(Q=P_1\) and write the remaining primes individually as \(q_1,\dots,q_k\). Choose \(\gamma<\sqrt e\) as above and a sufficiently small fixed \(\epsilon>0\); the assumed bounds give \(q_i\le N^{1-\epsilon}\) and \(Q<N^{2-\epsilon}\). For \(k=0\) use Pólya–Vinogradov at the prime \(Q<N^{2-\epsilon}\). For \(k\ge1\), the exceptional primes for \(f=x,g=0\) are \(O(k+1)\) and so do not divide \(Q>X\). The completed conductor is \(Q^*=Q\). In this application the theorem's degree parameter is \(2^{k+1}\) and its saving exponent is \(\epsilon/(16\cdot4^k)\). The hypotheses
\[
 k\,2^k=o(\log\log Q),\qquad Q\ge(\log Q)^{12\cdot2^{k+1}},\qquad
 k<N^{\epsilon/(16\cdot 4^k)}
\]
hold because \(k\le\beta\log\log\log X\), \(X<Q\le N^2\), and \(\beta\log2<1\). The saving \(Q^{-\epsilon/(16\cdot4^k)}\) is \(o(1)\), giving the same contradiction. For example the binary subgroup of signed kernel products restricted to prime support in \((X,X^{\sqrt e-\eta}]\) has minimum nonzero support size at least \((1/\log2-o(1))\log\log\log X\): apply the bound for every fixed \(\beta<1/\log2\). This is a statement about actual factorial-derived classes.

## Exact-once primes in polynomially small cofactors

Let \(b<8\sqrt e\). For every sufficiently large \(n\), any positive integer cofactor \(Q=(n!+c)/w^2\le n^b\) with \(\operatorname{sf}_{\pm}(cQ)\ne1\) has a prime \(p>n^{\sqrt e-\epsilon}\) of valuation exactly one in \(Q\), for any fixed sufficiently small \(\epsilon>0\). Here the conductor \(q=|\operatorname{sf}_{\pm}(cQ)|\) divides \(Q\), since its prime support is above \(n\) and all these primes have odd valuation in \(Q\).

Indeed by the first two restrictions, \(\log q>(4\sqrt e-\epsilon)\log n\), and the primes dividing \(q\) that exceed \(n^{\sqrt e-\epsilon}\) carry combined logarithmic mass greater than \((2\sqrt e-2\epsilon)\log n\): either a single prime exceeds \(n^{2\sqrt e-\epsilon}\), or two exceed \(n^{\sqrt e-\epsilon}\). If none of these primes had valuation one in \(Q\), each would have odd valuation at least three. Then
\[
 \log Q\ \ge\ \log q+2\sum_{\substack{p\mid q\\p>n^{\sqrt e-\epsilon}}}\log p
              >(8\sqrt e-5\epsilon)\log n,
\]
contradicting the cap for small enough \(\epsilon\). If \(w\) is prime, then \(w>Q\) for large \(n\); the prime has valuation exactly one in \(n!+c\) as well. For composite \(w\), this last inference requires \(p\nmid w\). Separately, for \(b<4\sqrt e\) the Burgess restriction rules out a cofactor \(Q\le n^b\) entirely outside the principal class.

More quantitatively, the product of the primes \(p>n^{\sqrt e-\epsilon}\) that occur exactly once in \(Q\) exceeds \(n^{(8\sqrt e-b-5\epsilon)/2}\). In the displayed mass argument, subtract at most \((\log Q-\log q)/2\) for primes of valuation at least three; every remaining large prime of the conductor has valuation one. A prime above \(n^{2\sqrt e-\epsilon}\) in the large-prime branch must itself occur exactly once when \(b<8\sqrt e\) and \(\epsilon\) is small. In the two-prime branch both selected primes must occur exactly once when \(b<6\sqrt e\), since even one repetition would already add more than \((2\sqrt e-2\epsilon)\log n\) to \(\log q\).

The pointwise claims in this section, up to but not including the count of principal exceptions, also hold uniformly for an adaptive nonzero signed shift \(|c|\le n^\alpha\) with any fixed \(\alpha<1\). For \(p\mid c\), the bound \(p\le n^\alpha\) gives \(v_p(n!)\gg n^{1-\alpha}\gg v_p(c)\), uniformly. Thus \(1+n!/c\) still has the same small-prime and \(2\)-adic residues for all sufficiently large \(n\); the conductor and all character-sum hypotheses are unchanged.

The principal exception does not occur for \(c<0\). For \(c>0\) it means \(D_n=\operatorname{sf}(c)\) and is sparse by the elementary common-kernel bound below. This pointwise polynomial result is separate from the [larger, density-one cofactor bound](factorial-small-cofactor-exact-once.md).

## A common-kernel bound without character sums

For any fixed \(c\) and sufficiently small absolute \(\delta>0\), every specified \(D\le\exp(\delta X)\) is realized as \(D_n\) by at most \(O_c(\log^2 X)\) rows in a dyad \(X\le n\le2X\). This bound does not require smoothness of \(D\).

Write \(n!+c=D u_n^2\), \(z_n=D u_n\), \(cD=t w^2\) with signed squarefree \(t\). For fixed \(D\), \(t,w\) are fixed; \(w=O_c(1)\), since \(D\) is squarefree. In a window \([M,M+H]\) with \(H\le\sigma X/\log(2X)\), each \(z_n^2=D n!+t w^2\). All primes at most \(M\) split in \(t\), in the sense that \(t\) has a local square root at them (for \(2\) use \(t\equiv1\bmod8\)). Fix one local square root at each prime, and choose a sign for each \(n\) such that \(z_n\) agrees with the corresponding signed \(w\sqrt t\) to valuation at least \(v_p(M!)-v_p(2w)\), treating a nonpositive lower bound as vacuous. For primes with \(v_p(M!)>2v_p(2w)\) this follows by factoring the difference of squares; the remaining primes only cost \(O_c(1)\) total logarithmic mass and can be omitted.

For different \(i,j\), primes where the signs agree divide the nonzero integer \(z_i-z_j\) to at least those orders, and where they disagree they divide \(z_i+z_j\). Both integers have logarithmic magnitude at most
\[
 \tfrac12\log M!+\tfrac12(\delta+\sigma)X+O_c(1).
\]
Hence each of the two sign masses is at most half the total \(W=\log M!+O_c(1)\), plus \((\delta+\sigma)X/2+O_c(1)\). Form the Gram matrix of the row sign vectors with normalized weights \(v_p(M!)\log p/W\) on retained primes. Its diagonal is one and its off-diagonal entries have absolute value \(O((\delta+\sigma)/\log X)\) with an absolute constant. Its largest eigenvalue is at least the contribution from the \(2\)-column, namely \(\asymp r/\log X\) for \(r\) rows, since \(v_2(M!)\asymp M\). The row-sum upper bound is \(1+O((\delta+\sigma)r/\log X)\). Taking small fixed \(\delta,\sigma\) gives \(r=O_c(\log X)\). Cover the dyad by \(O(\log X)\) such intervals.

For example, in a fixed multiplicative squareclass ball of radius \(R\le X^{4\sqrt e-\eta}\) about a realized kernel (distance is the squarefree product of the unsigned kernels), there is only one realized kernel by the first restriction. Within the exponential height cap that ball therefore accounts for at most \(O_c(\log^2 X)\) rows. There is no assertion that a bounded collection of these balls covers the possible cofactors.


## Quadratic-log redundancy of the endpoint parity subspace

Fix a finite set \(\mathcal P\) of primes in \((X,X^A]\) for fixed \(A>1\), with \(R=|\mathcal P|\ge X^\theta\) for fixed \(\theta>0\). Let \(C\subset\mathbb F_2^{\mathcal P}\) be the space of actual signed factorial-kernel products whose supports lie in this set, represented by their prime-coordinate bits. This representation is injective because a signed class in the subgroup is \(1\bmod8\) and the sign is determined by the unsigned support. For every fixed \(B<1/(4A\log2)\),
\[
                   R-\dim C\ \ge\ (B\theta/\log2-o(1))(\log X)^2.
\]
In particular, the endpoint-coordinate contribution to a factorial parity rank can fall short of the number of available primes by a quadratic logarithm, even for products of arbitrarily many rows.

To prove this, use Hamming radius \(r=\lfloor B\log X\rfloor\) in the ambient \(R\)-cube. If a coset of \(C\) meets this ball, translate one of its points to zero. All other points of the intersection yield distinct elements of \(C\) with at most \(2r\) prime factors, hence conductor at most \(\exp(2AB(\log X)^2)\). The small smooth-character packing argument in [the earlier odd-prime note](factorial-odd-prime-distance-smooth-packing.md#small-smooth-kernel-packing) applies: its character-list estimate uses only that every primitive character in the list is \(1\) on \(X\)-smooth integers and has smooth conductor with all primes above \(X\). The strict cap \(2AB<1/(2\log 2)\) gives at most \(X^{a+o(1)}\) listed classes for some fixed \(a<1\); no factor from rows per class is needed here. Thus every coset covers at most that many points of the ball. There are \(2^{R-\dim C}\) cosets and the ball has at least \(\binom Rr\) points, whose logarithm is at least \((B\theta-o(1))(\log X)^2\). Compare these bounds and divide by \(\log2\).

For example, when projecting a parity-vector space of actual rows onto the coordinates above \(Z\), its kernel is an endpoint-supported space of this type with \(\mathcal P=(X,Z]\cap\mathbb P\), with an allowable fixed sign convention. The bound sharpens the raw subtraction of \(\pi(Z)-\pi(X)\) when this prime count has polynomial size. It does not on its own improve the leading \(\sqrt n\log n\) distance constant.
