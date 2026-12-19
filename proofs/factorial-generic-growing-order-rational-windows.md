# Growing-order factorial residue tests on almost all split primes

*AI-assisted partial proof, 19 December 2026. This is a prime-specific obstruction in rational windows, not a theorem about all square divisors of a factorial row.*

Fix a nonzero polynomial \(C\in\mathbb Z[T]\) and any integer radius \(H=H(X)\to\infty\) with \(\log H=o(\log X)\). Let
\[
 W=\left\lfloor\min\left\{\exp((\log(2H))^{1/3}),
                 \left(\frac{\log X}{\log(2H)}\right)^{1/2},
                 (\log X)^{1/10}\right\}\right\rfloor .
\]
Thus \(W\to\infty\), \(W\le H^{1/2}\) for large \(X\), and \(\log H\gg(\log W)^3\). Choose a prime \(\ell\in[W^{1/5},2W^{1/5}]\), put \(E=\lfloor W^{1/5}\rfloor\), and consider primes \(p\in[X,2X]\) with \(p\equiv1\bmod\ell\).

For all but a vanishing relative proportion of these primes the following holds simultaneously for *every* order-\(\ell\) character \(\chi\) on \(\mathbb F_p^\times\). Take all reduced rational anchors \(\lfloor ap/e\rfloor\), \(0<a/e<1,\ e\le E\), and endpoints \(0,p-1\). Around each anchor take its radius-\(H\) interval intersected with \([0,p-1]\). On every integer subinterval \(I\) of length at least \(HW^{-1/20}\), the values
\[
                         \chi\bigl(n! / C(n)\bigr)
\]
are uniform on the \(\ell\)th roots of unity up to \(o(1/\ell)\) in relative frequency, omitting the at most \(\deg C\) values with \(C(n)\equiv0\bmod p\). In particular at most \((1/\ell+o(1/\ell))|I|\) rows in \(I\) can have \(p\mid n!\pm C(n)\) for either sign, since \(\ell\) is odd. When \(C=1\), the frequency conclusion also gives the same exclusion bound uniformly for **each** arbitrary residue \(c\) in place of \(C(n)\), with its own permitted set of offsets.

This improves the quantitative growing-order result for [Kummer-phase-selected primes](factorial-subpolynomial-growing-order-residue-tests.md): no small-prime phase conditions remain, \(\ell,E\) can be fixed powers of \(W\), and a polynomial shift is allowed. At fixed \(\ell,e\) the [older unconditioned result](factorial-character-distribution-over-primes.md) works in a greater range, extending to some linear windows. The present proof uses the subpolynomial range to keep a uniform effective Chebotarev error.

## 1. Rare steps without a large prime of nonzero exponent

Put \(D=\deg C\), \(Y_0=W^{D+2}\). Fix a compatible class of \(p\bmod \ell M\), where \(M=\operatorname{lcm}(1,\ldots,E)\). Then each anchor has fixed remainder \(r=ap\bmod e\), and its step at offset \(i\) is \((ei-r)/e\) modulo \(p\). At the two endpoints use \((e,r)=(1,0)\) and \((1,1)\), respectively, with one-sided offsets. Relevant step numerators are nonzero. In the interior this follows from \(1\le r<e\), and the endpoint steps are taken only between consecutive valid factorial rows.

Call a step a separator if some prime \(q>Y_0\) has exponent nonzero modulo \(\ell\) in its numerator. All but \(O_A(HW^{-A})\) steps in each whole window are separators for any fixed \(A>0\), uniformly over anchors and residue classes. Indeed a positive integer \(m\le N:=O(E(H+1))\) with no such exponent has the form \(u v^\ell\), where \(u\) is \(Y_0\)-smooth. For \(s=1-1/(2\log Y_0)\), the number of such integers is at most
\[
 \sum_{v\le N^{1/\ell}}\Psi(N/v^\ell,Y_0)
    \le N^s\zeta(\ell s)\prod_{q\le Y_0}(1-q^{-s})^{-1}
    \ll N^s(\log Y_0)^{O(1)} .
\]
The last bound follows from the prime harmonic sum, since \(q^{-s}\le e^{1/2}/q\) for these primes and the higher powers contribute \(O(1)\). Each magnitude \(|ei-r|\) occurs at most twice. Now \(\log N/\log Y_0\gg_D(\log W)^2\), whereas \(N/H=O(E)\); dividing by \(H\) proves the claim.

A block of \(W\) consecutive offsets has each prime \(q>Y_0\) dividing at most one numerator, since \(q>W\) and \(q\nmid e\). For two offsets \(i<j\), their ratio in the character (up to inversion) is the rational number
\[
 U_{i,j}=\prod_{i<t\le j}(t-r/e)\,
                         \frac{C(i-r/e)}{C(j-r/e)} .
 \tag{2}
\]
A separator step \(t\) between \(i,j\) gives an exponent nonzero modulo \(\ell\) in this ratio unless its witnessing prime also divides an endpoint polynomial value in (2). If it does, the congruence \(et-r=0\bmod q\) would give \(C(i-t)=0\bmod q\) or \(C(j-t)=0\bmod q\). For large \(X\), all such values with \(|i-t|,|j-t|\le W\) have absolute value less than \(Y_0\), so at least one of them must be an exact integer zero. There are at most \(2D\) positions \(t\) of this kind. Therefore a pair crossing more than \(2D\) separators yields a rational radicand (2) that is not an \(\ell\)th power, with a witnessing prime exceeding \(Y_0\). Remove offsets where \(C(i-r/e)=0\), at most \(D\) per anchor. Conversely a nonzero evaluated rational here cannot vanish modulo \(p\) for sufficiently large \(X\), because its cleared height is \(X^{o(1)}\).

## 2. A uniform prime correlation bound

Condition on any compatible residue modulo \(\ell M\) and use \(F=\mathbb Q(\zeta_{\ell M})\), \(K=\mathbb Q(\zeta_\ell)\). For a rational \(U=U_{i,j}\) with a prime exponent nonzero modulo \(\ell\) as above, \(U\) is not an \(\ell\)th power in the abelian field \(F\): for odd \(\ell\) its real radical would otherwise generate a nonnormal real extension of degree \(\ell\) inside \(F\). In \(F(U^{1/\ell})\), among primes in the conditioned rational residue, the property that \(U\) is an \(\ell\)th power modulo \(p\) consists of the trivial coordinate on the radical over \(K\). It has relative Chebotarev density \(1/\ell\). The remaining \(\ell-1\) coordinates together form its complement. These statements follow by conjugation scaling the radical coordinate by units modulo \(\ell\), and by the compatibility of the rational residue with \(p\equiv1\bmod\ell\).

The required quantitative version is the same as in the [conditional Frobenius argument](factorial-subpolynomial-growing-order-residue-tests.md#1-uniform-conditional-frobenius-estimates), with no base Kummer radicands beyond the single \(U\). Its proof applies verbatim to (2): the log height is \(O_C(W\log(2EH))\); the relative abelian base has degree \(\ell-1\), tame conductor away from \(\ell\), and the same local bound at \(\ell\). The cyclotomic conductor contributes \(O(\ell E+\ell\log\ell)\). Thus the logarithm of the Chebotarev parameter is \(O_C(\ell W\log(2EH)+\ell E+\ell\log\ell)\). With \(W\le(\log X/\log(2H))^{1/2}\) and \(\ell\ll W^{1/16}\), the theorem's relative error is smaller than any fixed inverse power of \(W\). The only possible exceptional real Hecke factors come from the common cyclotomic group (the extra radical group is odd); use their correction uniformly in the numerator and denominator of conditional prime counts, or omit it in both if outside the narrower exceptional range. The dyadic increment preserves this relative precision as in the cited argument. This works uniformly even when the fixed rational residue used for conditioning varies with \(X\).

For any one such \(p\), averaging \(\chi(U)\) over its \(\ell-1\) nontrivial order-\(\ell\) characters gives \(1\) when \(U\) is an \(\ell\)th power modulo \(p\) and \(-1/(\ell-1)\) otherwise. By the relative count just proved, the joint average over the conditioned primes and their characters is \(O_A(W^{-A})\). There is no need to normalize a character by the value of a fixed small prime. The same estimate can be used after partitioning into all compatible rational residues, since its error is uniform.

## 3. Sum the block energies

Within a block, divide the offsets into segments cut by separator steps. Pairs that cross at most \(2D\) separators contribute at most a constant depending on \(D\) times the sum of squares of segment lengths (use \(uv\le(u^2+v^2)/2\) for the finitely many neighboring segment index gaps). That segment sum is at most the number of offsets in the block plus \(W\) times the number of its nonseparator steps. All other pairs have the small joint mean from Section 2. Over all blocks of a window, Section 1 therefore bounds the expected total squared block sum, averaged over both primes and their order-\(\ell\) characters, by \(O_C(H)\). The same holds across different residue classes, even though the positions of the separator steps may depend on the class.

For one prime sum these block energies over all \(\ell-1\) characters. Its expectation is \(O_C(H\ell)\). By Markov, the fraction for which this exceeds \(HW^{2/3}\) is \(O_C(\ell W^{-2/3})\). Union over \(O(E^2)\) anchors gives an exceptional relative fraction \(O_C(E^2\ell W^{-2/3})=o(1)\). On each other prime, Cauchy–Schwarz on the complete blocks in any \(I\) gives the sum over all nontrivial characters of squared normalized character sums bounded by \(O_C((H/|I|)W^{-1/3})\). In Fourier inversion use Cauchy–Schwarz once more, now over the characters, so the uniform frequency error from these complete blocks is
\[
 O_C\!\left(\sqrt{\frac{H}{\ell |I|}\,W^{-1/3}}\right)
            =o(1/\ell) .
\]
The incomplete blocks can change any frequency by \(O(W/|I|)=o(1/\ell)\). This proves the claim since \(|I|\ge HW^{-1/20}\) and \(\ell\asymp W^{1/5}\). The same argument gives the tradeoff \(\ell\asymp W^a,\ E=\lfloor W^b\rfloor,\ |I|\ge HW^{-d}\) for positive fixed \(a,b,d\) with \(2a+2b+d<1\): choose an energy threshold \(HW^{1-q}\) with \(a+d<q<1-a-2b\). The conductor estimates remain valid since \(a<1/2\) and \(a+b<1/2\). Finally \(\chi(-1)=1\) for odd \(\ell\), so the same frequency estimate rejects both signs. No step infers anything about primes outside these local windows.
