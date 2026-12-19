# Growing-order factorial residue tests in subpolynomial windows

*AI-assisted partial proof, 19 December 2026. Every exclusion is for a specified prime in a factorial window, not for every prime divisor of any row.*

Let \(H=H(X)\to\infty\) be any integer radius with \(\log H=o(\log X)\). Put
\[
 W=\left\lfloor\min\left\{H^{1/2},
                  \left(\frac{\log X}{\log(2H)}\right)^{1/2},
                  (\log X)^{1/10}\right\}\right\rfloor ,
\]
choose a prime \(\ell\asymp \nu\log W/\log\log W\) with a sufficiently small absolute \(\nu>0\), and put \(E=\lfloor\exp(b\ell)\rfloor\) for a fixed \(0<b<\log 2\). Initially prescribe the prime phase conditions
\[
 p\equiv1\pmod\ell,\qquad
 \chi_p(2)=\zeta_\ell,\qquad
 \chi_p(q)=1\quad(3\le q\le Y,\ q\text{ prime}),
 \tag{1}
\]
where \(\chi_p\) is the unique order-\(\ell\) character normalized by the second condition (requiring the order-\(\ell\) value of \(2\) to be nontrivial), and \(Y=W\). One can instead prescribe the same conditions for any larger cutoff \(Y\) up to \(\log X/(\ell(\log\log X)^2)\).

There are \(X^{1-o(1)}\) primes in \([X,2X]\) satisfying (1). For all but a vanishing proportion of these primes the following holds simultaneously, with an absolute \(c_0>0\). At every reduced rational anchor \(\lfloor ap/e\rfloor\), \(0<a/e<1,\ e\le E\), and at \(0,p-1\), take the radius-\(H\) interval intersected with \([0,p-1]\). In every integer subinterval \(I\) of these windows with
\[
                     |I|\ge H\exp(-c_0\log W/\log\ell)
\]
the values \(\chi_p(n!)\) each have frequency \(1/\ell+o(1/\ell)\), uniformly. Hence for each \(c\not\equiv0\bmod p\), the proportion of \(n\in I\) permitting \(p\mid n!+c\) or \(p\mid n!-c\) is at most \(1/\ell+o(1/\ell)\). The two signs have the same target character. The set of permitted offsets can depend on that target. Any prescribed compatible residue of \(p\) modulo \(\operatorname{lcm}(1,\ldots,E)\) can also be imposed, with the same assertions for the resulting family.

This differs from the [fixed-order unconditioned distribution](factorial-character-distribution-over-primes.md) in providing explicit growing order and denominators, simultaneous moving subintervals, and persistence under the local phase conditions (1). The [direct digital argument](factorial-simultaneous-digital-residue-corridors.md) has a narrower radius but applies to every prime in its selected family rather than almost all. Neither theorem excludes uncontrolled owners of shifted factorials.

## 1. Uniform conditional Frobenius estimates

Write \(K=\mathbb Q(\zeta_\ell)\), \(M=\operatorname{lcm}(1,\ldots,E)\), and \(F=\mathbb Q(\zeta_{\ell M})\). In the analysis we may condition on each compatible residue \(p\bmod\ell M\) separately, so for an anchor with denominator \(e\) the remainder \(r=ap\bmod e\) is fixed. There is no union bound over these residue classes in the final measure: each has the same relative estimates, which may simply be averaged over the classes.

The rational radicands \(q\le Y\) are independent in \(F^\times/F^{\times\ell}\). To see this, if a positive rational product of distinct prime powers with at least one exponent not divisible by \(\ell\) acquired an \(\ell\)-th root in \(F\), its positive real \(\ell\)-th root would belong to \(F\) as well. The valuation at a rational prime where its exponent is nonzero modulo \(\ell\) gives a field degree of at least \(\ell\) by its ramification index, and the degree is at most \(\ell\). That real degree-\(\ell\) radical field is not normal (its nonreal conjugate roots are absent), whereas every subfield of abelian \(F/\mathbb Q\) is normal. This contradiction also proves independence of any *one* added rational radicand whose exponent at a prime \(q>Y\) is nonzero modulo \(\ell\).

The base Kummer extension over \(K\), joined to \(F\), is abelian over \(K\). Over \(\mathbb Q\), conjugation in the Kummer coordinates multiplies every exponent by the same unit modulo \(\ell\), given by the action on \(\zeta_\ell\); the cyclotomic coordinate is unchanged. Therefore the base conditions (1) at a fixed rational residue form one conjugacy class. After adjoining the root of an independent rational radicand \(U\), prescribing \(\chi_p(U)=\zeta_\ell^j\) gives \(\ell\) conjugacy classes of equal size partitioning that base class. Here normalization by \(2\) makes \(j\) precisely the ratio of the \(U\) and \(2\) radical exponents.

The radicands needed below are products of at most \(W\) rational step factors \((ei-r)/e\) with \(|i|\le H+1\); for the endpoints use the corresponding steps at \(0\) or \(p-1\). None of their relevant prime factors is as large as \(p\). At the primes outside \(\ell\) the Kummer conductor is tame, with log norm \(O(\ell(\vartheta(Y)+W\log(2EH)))\), since its ramification outside the base primes is supported in the numerator or denominator of the one added radicand. At \(\ell\) the local logarithm bound from the [direct digital argument](factorial-simultaneous-digital-residue-corridors.md#1-select-one-higher-residue-character-with-only-one-small-exceptional-prime) gives conductor exponent at most \(\ell+1\). The cyclotomic contribution comes by restricting Dirichlet characters of modulus \(\ell M\) to \(K\), with conductor norm at most \((\ell M)^{[K:\mathbb Q]}\). Combining characters multiplies these conductor bounds, by abelian character extension and the conductor divisibility under products. The logarithm of the resulting parameter \(D_KQ\, [K:\mathbb Q]^{[K:\mathbb Q]}\) is therefore at most
\[
 O\!\left(\ell Y+\ell W\log(2EH)+\ell E+\ell\log\ell\right).
 \tag{2}
\]
The same bound holds with no extra radicand. Since \(W^{o(1)}\) bounds \(E\), \(W\le H^{1/2}\), and \(W^2\le\log X/\log(2H)\), the [uniform Chebotarev error of Thorner–Zaman, Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf) from (2) is \(o(W^{-A})\) for any fixed \(A\), relative to its main term including any exceptional correction. More explicitly the first error exponent divided by \(\log W\) tends to infinity, since \((\log\log X)^2/\log W\to\infty\) and \(\log X/(\ell W\log(2H))\ge W/\ell\gg\log W\); the second error term is smaller still.

Any real character of these abelian groups over \(K\) is trivial on the odd-order Kummer part; the real Hecke \(L\)-functions are therefore the same for all the extensions being compared. If one exceptional zero is included in one theorem range but not another, its effect in the latter comparison is \(O(\exp(-c\log X/G))\) relative to the unsuppressed main term, with \(G=\log(D_KQ [K:\mathbb Q]^{[K:\mathbb Q]})\) for that latter range. This follows because being outside the exceptional interval there gives \(1-\beta\gg1/G\). One can thus use the common zero and sign, or omit it throughout at the stated error. The sign of a real character on a given residue is the same in the base and all extended classes. The passage from endpoint counts to the dyad preserves their relative error also in the suppressing case: the dyadic increment of \(\operatorname{Li}(x)-\operatorname{Li}(x^\beta)\) is a fixed positive fraction of its value at \(2X\) for \(\beta\) near one, by differentiating this difference. These observations yield the uniform conditional expectation
\[
 \left|\mathbb E_{p\mid\text{base class}}\chi_p(U)^j\right|
     =o(W^{-A})\qquad(1\le j<\ell)
 \tag{3}
\]
for all the independent ratios just described. The base prime count summed over rational residue classes follows already by omitting \(F\) and applying the same abelian-subgroup estimate to the base Kummer field. Even a suppressing real zero there belongs to \(\zeta_K\), with negligible correction as in the direct proof. Its class-to-group ratio is \(\ell^{-\pi(Y)}\), and \(\pi(Y)\log\ell=o(\log X)\), giving \(X^{1-o(1)}\). For an individually prescribed cyclotomic residue the class fraction is still \(X^{-o(1)}\); an exceptional real zero is induced by a real Dirichlet character of conductor dividing \(\ell M\), by abelian factorization and simplicity of the exceptional zero. The quadratic-field form of Stark's effective bound quoted in the same paper gives \(1-\beta\ge\exp(-O(\log(\ell M)))=X^{-o(1)}\). Thus the dyadic count for the prescribed residue also has the asserted exponent.

## 2. Block energy separates digital cancellation from new primes

Fix an anchor, one residue class of \(p\), and a block of at most \(W\) consecutive offsets. In the interior the step at offset \(i\) is \((ei-r)/e\bmod p\), and \(q>Y\) cannot divide the numerators of two different steps in the block: \(q>W\) and \(q\nmid e\). Cut the block at every step with some \(q>Y\) of exponent nonzero modulo \(\ell\). Two offset values in different segments have an independent ratio \(U\) for (3), as a nonzero new prime exponent cannot cancel. Within a segment the relative phases are precisely those of (2) from the [direct digital argument](factorial-simultaneous-digital-residue-corridors.md#2-a-uniform-binary-digit-discrepancy-estimate): a binary factorial valuation for odd \(e\), or a linear cycle for even \(e\), since \(v_2(e)<\ell\). The same holds at the initial endpoint, and at the final endpoint by Wilson reflection.

Thus, if \(\tau=b_0/\log\ell\) for a small absolute \(b_0>0\), the mean squared sum of
\(\chi_p((\lfloor ap/e\rfloor+i)!)^j\) on that block is \(O(W^{2-2\tau})\), uniformly for \(1\le j<\ell\), all anchors, and all compatible residue classes. Indeed each segment of length \(s\) has squared sum \(O(s^{2-2\tau})\) by the dyadic digit bound or linear cycle, and cross-segment pairs contribute only \(o(W^{-A})\) individually by (3). The segment costs sum to \(O(W^{2-2\tau})\) by convexity. Averaging this bound over residue classes proves it on the full base family without imposing any extra residue.

Partition each radius-\(H\) window into such blocks. The mean of its total squared block sums is \(O(HW^{1-2\tau})\). By Markov's inequality the probability it exceeds \(HW^{1-\tau}\) is \(O(W^{-\tau})\). There are \(O(E^2)\) anchors and \(\ell-1\) nonzero Fourier modes. Taking \(\nu\) sufficiently small makes \(E^2\ell\,W^{-\tau}=o(1)\), so all these bounds hold simultaneously for all but a vanishing fraction of the base primes. For each such prime, Cauchy–Schwarz on complete blocks in any \(I\) bounds the normalized mode sum by \(O((H/|I|)^{1/2}W^{-\tau/2}+W/|I|)\), including partial blocks at the ends. If \(c_0\) is small enough, this is \(o(1/\ell)\) throughout the stated subinterval range. Fourier inversion and \(\chi_p(-1)=1\) give the claimed rejection. All estimates are for prime divisibility itself, so they apply automatically to rejection of its square, without making any assertion about the remaining primes.
