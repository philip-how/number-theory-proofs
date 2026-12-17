# Simultaneous nonsquarefree patterns at the logarithmic scale

For any \(L\) distinct nonnegative integer offsets \(h_1,\ldots,h_L\), there is an arithmetic progression of starting exponents \(N\) with modulus at most \(\exp(C L\log(2L))\) on which **both** \(2^{N+h_j}-1\) and \(2^{N+h_j}+1\) have an odd square divisor for every \(j\). The witnesses at the \(2L\) positions can be distinct, and one can prescribe bounded minimum valuations, with \(C\) depending only on that bound. The modulus bound is independent of the offsets' heights.

In particular, for all sufficiently large \(X\), every interval of \(X\) positive exponents contains a block of length \(\gg\log X/\log\log X\) on which both signs are nonsquarefree. Infinitely often, a block of this scale starts immediately after a prime exponent. These conclusions are unconditional, with a not necessarily effective threshold. They do not assert that either sequence eventually ceases to take squarefree values.

The starting point is [the effective two-sign construction](dyadic-nonsquarefree-exponent-patterns.md#8-effective-log-scale-blocks-by-canceling-the-exceptional-character). The improvement uses a separate, polynomial-size supply of primes for the common dyadic colors.

## A weak averaged estimate for the quartic color

Let \(F=\mathbb Q(i)\) and let \(\theta\) be the order-four Hecke character of \(F(2^{1/4})/F\), unramified away from \(2\). For \(v\ge5\), take \(a\equiv 1\bmod 8\) modulo \(2^v\), and count primes \(p\in[Y,2Y]\) with \(p\equiv a\bmod 2^v\), \(2\) not a fourth power modulo \(p\), and \(p\equiv1\bmod d\) for odd \(d\). For every fixed \(A,B>0\), uniformly for \(2^v\le(\log Y)^B\), the sum of absolute errors over odd \(d\le Y^{1/20}\) from the main term
\[
\frac{\operatorname{Li}(2Y)-\operatorname{Li}(Y)}
 {2\varphi(2^v)\varphi(d)}
\]
is \(O_{A,B}(Y(\log Y)^{-A})\).

Here are details establishing the needed uniformity in the dyadic modulus. Expand the dyadic congruence and the quartic condition over prime ideals using characters \(\psi=\theta^j(\xi\circ N_F)\), where \(0\le j<4\) and \(\xi\bmod 2^v\); the expansion has bounded total absolute coefficient mass. These are unit-invariant periodic characters on generators of Gaussian ideals (extended by zero at even ideals), with a rational period \(m=O(2^v)\). For each \(\psi\) the odd modulus expansion uses \(\chi\bmod d\). If the primitive character inducing \(\chi\) has conductor \(q\mid d\), the resulting ideal von Mangoldt sums differ by \(O(\log d\log(2Y))\), since the omitted terms are supported on powers of the finitely many prime ideals over primes dividing \(d\). After averaging and summing over \(d\) this is negligible. For each \(q\),
\(\sum_{d\le Y^{1/20},q\mid d}1/\varphi(d)\ll\log Y/\varphi(q)\).

Only \(q=1\) with principal \(\psi\) contributes a principal term. Indeed at a rational odd prime dividing \(q\), the norm on units of the local unramified quadratic algebra is onto, whether split or inert. Thus an odd primitive nonprincipal \(\chi\) has nontrivial norm pullback at an odd place, and it cannot be canceled by \(\psi\). For primitive \(q\le(\log Y)^H\), with \(H\) fixed but as large as needed, the fixed-field [Hecke Siegel–Walfisz estimate](https://doi.org/10.1090/S0002-9947-1970-0274416-6) applies: the conductor norms are polylogarithmic in \(Y\). It supplies arbitrary logarithmic savings after averaging, using the prime ideal main term for principal characters.

For completeness, apply Vaughan's identity on integral ideals for the remaining primitive conductors \(q\sim Q\), weighted by \(1/\varphi(q)\). With \(U=V=Y^{1/10}\), writing \(*\) for ideal convolution and subscripts for norm cutoffs, the identity is
\[
\Lambda=\mu_{\le U}*\log N_F+\Lambda_{\le V}
 -\mu_{\le U}*\Lambda_{\le V}*1
 +(\mu_{>U}*1)*\Lambda_{>V}.
\]
In Type I the long untapered sum up to norm \(T\) is a Gaussian lattice sum of a nontrivial multiplicative character of period \(mq\) in each coordinate. Complete squares of side \(mq\) cancel by character orthogonality, and the disk boundary gives \(O(mq\sqrt T+(mq)^2)\). Counting ideals by generators divides by four; a \(\log N_F\) factor costs a logarithm by partial summation. The short convolutions have outer norms at most \(UV\). Grouping the outer ideals by norm bounds coefficients by a fixed divisor-function power times a logarithm. Including the term \(\Lambda_{\le V}\), the Type I total on the block is
\[
\ll (\log Y)^{C_1}
 (mQ^2Y^{3/5}+m^2 Q^3Y^{1/5}+QY^{1/10}).
\]
Here \(\sum_{q\sim Q}\sum_{\chi\bmod q}^{*}1/\varphi(q)\ll Q\). This estimate has a power saving for \(Q\le Y^{1/20}\) and polylogarithmic \(m\).

For Type II group both sequences by rational norm; their squared coefficient sums on dyadic ranges \(M,N\) are bounded by \(M(\log Y)^{C_2},N(\log Y)^{C_2}\). We need only \(M,N\gg Y^{1/10}\) and \(MN\ll Y\). A truncated Perron integral at \(c=1/\log Y\), height \(Y^4\), and half-integer cutoff separates the constraint on the product at a cost \(O(\log Y)\). The absolute Perron majorant is uniform in the cutoff \(Y\le y\le2Y\), and the error is power-small because nonzero distances between the product and the half-integer are at least \(1/2\). Cauchy–Schwarz and the ordinary multiplicative large sieve give, on a dyadic block,
\[
 \ll\frac{(\log Y)^{C_3}}{Q}
       \sqrt{(M+Q^2)(N+Q^2)MN}
 \ll(\log Y)^{C_3}
 \left(\frac YQ+\frac{Y}{\sqrt{\min(M,N)}}+Q\sqrt Y\right).
\]
The replacement of \(1/\varphi(q)\) by the standard large-sieve weight \(q/\varphi(q)\) accounts for the factor \(1/Q\). Summing dyadic blocks and choosing \(H\) sufficiently large proves the claimed saving. Prime powers and inert prime ideals of norm a rational prime squared cost at most \(O(Y^{1/2}(\log Y)^2)\) per \(d\), harmless in this range. Partial summation removes the prime logarithmic weights. The density comes from the dihedral splitting field of \(T^4-2\): its intersection with the dyadic cyclotomic tower is the maximal abelian subfield \(\mathbb Q(\zeta_8)\). Within \(p\equiv a\bmod 2^v\) the two compatible quartic lifts therefore have equal density, with half the primes carrying central Frobenius \(-1\). Both conjugate ideals over a split \(p\) then count the same condition; division by two gives the rational prime count. The odd cyclotomic extension is disjoint from the field ramified only at \(2\). The same averaged input for plain dyadic congruences follows directly from ordinary Bombieri–Vinogradov applied at moduli \(2^v d\).

## Two prime scales and the CRT

Choose the residue of \(N\) one dyadic bit at a time. Of the surviving offsets for which \(N+h_j\equiv0\bmod 2^s\), keep at most half by the next bit. After \(K\) bits, with \(2^K>L\), none survive; at most \(L/2^s\) slots have color \(s=v_2(N+h_j)\). In the consecutive prime-anchor version use \(N\equiv1\bmod 2^K\) and \(1\le h_j=j\le L\) with \(2^K>L+1\). Multiples of any \(2^s\) among \(2,\ldots,L+1\) number at most \(1+L/2^s\); this suffices below.

Put \(z=L^3\), use the lower linear sieve at level \(z^4\), and require the odd part of \(p-1\) to have no prime factor at most \(z\). Minus slots use \(p\equiv7\bmod8\). Plus colors \(s=0,1\) use \(p\equiv3,5\bmod8\); all others use \(p\equiv 1+2^{s+2}\bmod 2^{s+3}\) and quartic Frobenius \(-1\). In the respective plus colors \(v_2(\operatorname{ord}_p2)=s+1\); in the minus color the order is odd.

For the minus color and plus colors \(2^s\le\log\log L\), take \(Y_0=L^{300}\). The averaged estimate above covers \(z^4<Y_0^{1/20}\); the sieve has local density \(1/(\ell-1)\) at each odd prime \(\ell\), and its lower main term is \(\gg Y_0/(2^s\log Y_0\log z)\) (put \(2^s=1\) for the minus color). Choosing a fixed large \(A\) makes the accumulated error smaller than this term. For the other colors use the [prime pools of the effective construction](dyadic-nonsquarefree-exponent-patterns.md#8-effective-log-scale-blocks-by-canceling-the-exceptional-character), at \(Y_1=\exp(C_0\log L\log\log L)\). Those pools have the corresponding lower bound with \(Y_1\). Only \(O(L/\log\log L)\) slots use this larger scale.

Use the smaller scale first. In either interval, previously chosen odd prime factors \(r>z\) of periods forbid \(p\equiv1\bmod r\). There are \(O(L\log\log L)\) such factors in total, including previous witnesses themselves. Even a trivial count in the combined modulus deletes \(O(Y_i/(2^s r)+1)\) candidates per factor, in comparison with the lower bound above. This is \(o(1)\) of the pool after summation, since \(2^s\ll L\) and \(\log Y_i\ll\log L\log\log L\). Previously selected primes themselves may be removed at negligible cost. The new prime \(p\) cannot divide a smaller-scale witness's \(p'-1\), and two distinct odd primes within the same dyadic interval cannot divide one another's predecessor. Thus the odd parts of all \(p(p-1)\) can be made pairwise coprime.

For each witness lift to the required exponent \(b\ge2\). The order modulo \(p^b\) divides \(p^{b-1}(p-1)\) and retains its dyadic valuation. In a minus slot require exponent zero modulo the order; in a plus slot require the half-order residue. Both residues are zero on the odd part, and the latter has exactly the already chosen dyadic color. CRT applies and the logarithm of its modulus is bounded by
\[
 O\left(L\log Y_0+\frac{L}{\log\log L}\log Y_1+\log L\right)
 =O(L\log L),
\]
with constants depending only on the bound on the prescribed valuations. This proves the arbitrary-offset claim, and taking \(L\) a sufficiently small constant times \(\log X/\log\log X\) gives the every-interval claim.

For the prime-anchor clause, the class of \(N\) is odd and its residues on every odd prime dividing the modulus are \(-j\) with \(1\le j\le L<z\); hence it is a reduced class. [Linnik's theorem](https://arxiv.org/abs/0906.2749) supplies a prime \(N\le\exp(O(L\log L))\). These anchors are unbounded, since already the witness for \(2^{N+1}+1\) tends to infinity. This gives the asserted order of block length in terms of the prime anchor as well.
