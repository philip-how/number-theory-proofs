# Positive factorial products modulo prime powers

*AI-assisted proof note. Product representation is not a single-factorial square-divisor theorem.*

Unconditional. For every sufficiently large odd prime \(p\), every unit modulo \(p^2\) is a product of at most **16 pairwise distinct factorial values** with indices below \(p\). More strongly, every unit with reduction \(+1\) or \(-1\) modulo \(p\) is a product of **14** such factorials whose indices lie in any fixed symmetric central window \([\delta p,(1-\delta)p]\), \(0<\delta<1/2\). Distinct positive indices are used; all are \(\ge 2\) for large \(p\). Consequently one can force actual \(p^2\mid\prod_{i=1}^{14}n_i!+1\) for every sufficiently large prime \(p\) with all fourteen indices proportional to \(p\). This does not force \(p^2\mid n!+1\) for even one new index.

## Reflection produces genuine wild digits

Put \(H_n=\sum_{j=1}^n j^{-1}\in\mathbb F_p\) for \(0\le n<p\). For \(W_p=((p-1)!+1)/p\), the fixed-prime identity
\[
 F(n)=n!(p-1-n)!\equiv(-1)^{n+1}(1+p(H_n-W_p))\pmod{p^2}
\]
comes from factoring \((p-1)!=n!\prod_{i=n+1}^{p-1}i=n!(-1)^{p-1-n}(p-1-n)!(1-pH_{p-1-n})\), using \(H_{p-1-n}=H_n\) in \(\mathbb F_p\). Treat \(F(n)\) as a sequence in \(G=\{+1,-1\}\times\mathbb F_p\) with the indicated sign and digit. Restrict \(n\) to the interval \(I=\{n:\delta p\le n\le p-1-\delta p\}\), of size \(m\asymp_\delta p\).

## Uniform gap from maximal Fourier magnitude

Write \(S_{\eta,a}=\sum_{n\in I}(-1)^{\eta(n+1)} e_p(aH_n)\). The absent constant \(W_p\) has no effect on magnitudes. For \(a\ne0\) and \(1\le h<p\), the \(h\)-lag correlation has phase
\[
 a(H_{n+h}-H_n)=a\sum_{j=1}^h(n+j)^{-1}.
\]
The parity twist contributes only the constant sign \((-1)^{\eta h}\). On completion in \(n\), every additive-twist rational function \(a\sum_{j=1}^h(X+j)^{-1}+bX\) has distinct simple poles at all \(-j\); it is therefore not Artin–Schreier-degenerate. The standard Weil bound for complete additive rational sums gives \(O((h+1)\sqrt p)\) uniformly in \(a\ne0,b\). Null at poles, Fourier completion of an interval gives lag correlation \(O((h+1)\sqrt p\log p)\). Van der Corput with \(J=\lfloor p^{1/4}\rfloor\) now yields
\[
 |S_{\eta,a}|^2\ll p^2/J+(p/J)\sum_{h\le J}(h+1)\sqrt p\,\log p
 \ll p^{7/4}\log p.
\]
For \(a=0,\eta=1\), the alternating sum is at most 1. Thus every nontrivial Fourier coefficient normalized by \(m\) is \(O_\delta(p^{-1/8}(\log p)^{1/2})\).

## L2 bound and seven-fold positivity

Let \(E=\#\{i,j\in I:H_i=H_j\}\). Partition \(I\) into \(B\ll p/L+1\) consecutive blocks of length at most \(L=\lfloor\sqrt p\rfloor\). For each harmonic residue, Cauchy in the block counts bounds its total square multiplicity by \(B\) times the sum of its block square multiplicities. At a fixed nonzero lag \(h<L\), a zero of \(H_{n+h}-H_n\) must be a root of the numerator of \(\sum_j(X+j)^{-1}\), a nonzero polynomial of degree \(h-1\); hence at most \(h-1\) solutions. Thus \(E\le B(m+2\sum_{h<L}(h-1))\ll p^{3/2}\). In particular one digit has multiplicity \(O(p^{3/4})\).

If \(\mu\) is the probability measure of \(F(n)\) for uniform \(n\in I\), Parseval gives \(\sum_{\chi}|\widehat\mu(\chi)|^2\le 2pE/m^2\ll_\delta p^{1/2}\). Therefore
\[
 \sum_{\chi\ne1}|\widehat\mu(\chi)|^7
 \ll_\delta p^{1/2} \big(p^{-1/8}(\log p)^{1/2}\big)^5=o(1).
\]
For each \(g\in G\) there are \((1+o(1))m^7/(2p)\asymp_\delta p^6\) ordered seven-tuples giving \(g\). Requiring distinct factorial indices discards \(o(p^6)\): self-collision \(n_i=p-1-n_i\), collision \(n_i=n_j\) or \(n_i=p-1-n_j\), or conflict with any fixed constant-size set of forbidden indices fixes one variable in terms of other variables. Fix five independently free variables first, then the last independent variable has \(O(p^{3/4})\) choices by the digit multiplicity bound. This is \(O(p^{23/4})\) per forbidden type, so it cannot exhaust the representations. In a pair collision, pick the last free variable outside the two linked positions (possible because there are seven positions). The same count applies to singleton constraints. All chosen indices are \(\gg_\delta p\).

## The remaining tame classes

For a unit \(u\) whose tame reduction is not \(\pm1\), choose the unique even representative \(v\in[2,p-1]\) of \(u\) or \(-u\) modulo \(p\). Put \(n=v\). Then \(n!(p-n)!\equiv(-1)^n n=v\bmod p\) by Wilson, so the quotient of \(u\) by this two-factor product has tame part \(\pm1\) and is supplied by fourteen central factors avoiding the two used indices. The two extra indices are distinct because \(p\) is odd; if \(p-n=1\), then \(n=p-1\), which would mean \(u\equiv\pm1\), excluded. Thus factorial values are indeed distinct.

## Scope and source check

The result is a positive-product analogue, not a single-row theorem. The famous primary paper of Garaev–Luca–Shparlinski, [Character Sums and Congruences with n!](https://arxiv.org/abs/math/0403422), gives seven positive factorials for all units modulo \(p\). The checked primary papers by these authors on products use prime modulus, not \(p^2\). I did not certify exhaustive priority for the prime-square extension. The harmonic-sum estimates in the proof are the parity-twisted version of the framework of [Garaev–Luca–Shparlinski, Distribution of harmonic sums and Bernoulli polynomials modulo a prime](https://doi.org/10.1007/s00209-006-0939-5). The four additional ingredients are the factorial reflection, the parity coordinate, the distinctness count, and the two-factor tame correction. The method succeeds for bounded products because Fourier errors are suppressed by a power, but leaves even \(\#\{n<p:n!\equiv-1\bmod p^2\}>0\) unsupported at a typical prime, let alone its infinitude across primes.


## Fixed higher powers: logarithmically many positive factors near the endpoints

**Theorem.** Fix \(e\ge2\). For every sufficiently large odd prime \(p\), every unit modulo \(p^e\) is a product of \(O_e(\log p)\) ordinary factorials with indices below \(p\), with repetitions allowed. All but at most two of the indices may be required to lie within \(O_e((\log p)^2)\) of either endpoint \(0,p-1\). If the unit is \(+1\) or \(-1\) modulo \(p\), every index may lie in those endpoint windows. There is also a bounded-length signed representation (a ratio of two products) modulo \(p^e\). The constant-length positive result above is stronger for \(e=2\).

**A single digit.** For \(1\le r<e\) let \(J_r=\operatorname{lcm}(1,\ldots,r)\), and define
\[
 U(m)=1-p/m=-\frac{(p-m)!(m-1)!}{(p-m-1)!\,m!},
 \qquad
 V_r(n)=\prod_{j=1}^{r}U(n/j)^{(-1)^{r-j}\binom rj}
 \quad(J_r\mid n,\ n<p).
\]
The factorials in this identity are ordinary ones with indices below \(p\); \(0!\) can be replaced by \(1!\). The \(p\)-adic logarithm or its finite geometric expansion gives
\[
 V_r(n)\equiv1-\frac{(r-1)!}{n^r}p^r\pmod{p^{r+1}}.
\]
Indeed the alternating binomial moment at degree \(m\) vanishes for \(1\le m<r\) and equals \(r!\) at \(m=r\). The sign supplied by the displayed factorial expression for \(V_r(n)\) is \(-1\), since the sum of its integer binomial weights, omitting \(j=0\), is odd. Thus a combination of these generators with even coefficient sum is an exact **signed factorial monomial with no extra sign factor**.

**A fixed menu of logarithmic size.** Choose \(Y=\lceil3\log p\rceil\) and an integer \(J\) with \(2^J\asymp Y\) and \(2^J>Y+3\). For each \(r\), \(L_r=\prod_{\ell\le Y,\ \ell\ {\rm prime}}\ell^r>p\) for large \(p\), by the prime number theorem. Given any desired residue \(\lambda\bmod p\), pick \(0\le s<p\) with \(s\equiv \lambda\, 2^{Jr} L_r \bmod p\). Ordinary CRT gives the exact rational identity
\[
 \frac{s}{L_r}=c_0+\sum_{\ell\le Y,\ \ell\ {\rm prime}}\frac{c_\ell}{\ell^r},
 \qquad 0\le c_\ell<\ell^r,\quad |c_0|\le1+\pi(Y).
\]
Specifically choose \(c_\ell(L_r/\ell^r)\equiv s\bmod\ell^r\), so the sum differs from \(s/L_r\) by the displayed integer. Divide by \(2^{Jr}\) and expand each signed numerator in base \(2^r\). The result represents \(\lambda\bmod p\) as a linear combination of \((\ell 2^i)^{-r}\) with \(\ell=1\) or prime \(\ell\le Y\), \(1\le i\le J\), using bounded coefficients. If the total coefficient sum is odd, add the exact zero
\[
                 (2^{J-1})^{-r}-2^r(2^J)^{-r}=0.
\]
Its coefficient sum is odd, so the adjusted sum is even and all coefficient bounds still depend only on \(r\).

Apply these linear combinations to the generators \(V_r(J_r\ell 2^i)\), absorbing their nonzero common multiplier \(-(r-1)!J_r^{-r}\) into the desired digit. These generators start at depth \(r\), so selecting digits successively for \(r=1,\ldots,e-1\) represents any principal unit modulo \(p^e\). For each \(r\) there are \(O(\pi(Y)J)=O(\log p)\) generator entries on the fixed menu, and each is a signed product of \(O_e(1)\) factorials. Their indices are within \(O_e(Y^2)\) of the endpoints. Negative multiplicities are uniformly bounded **per generator entry**; no bound on multiplicity after merging identical indices is needed.

**Removing all negative factorial multiplicities.** Form one fixed positive product \(C_p\) that contains, for every generator entry in the menu and every digit, enough copies of its factorials to cover the maximum possible negative multiplicities contributed by that entry. The total number of factors is \(O_e(\log p)\). If wanted, replace this product by the square of the product of it and its complementary factors \((p-1-j)!\) for each occurrence of \(j!\). By reflection the enlarged baseline is \(1\bmod p\), has the same order of size, and still clears every possible negative multiplicity. For the target \(u\), choose a tame correction \(T\): the two factors \(n!(p-n)!\) for \(n\) representing \(u/C_p\bmod p\) achieve either the desired reduction or its negative, and a factor \((p-1)!\) changes the sign if needed. For reductions \(\pm1\) one simply uses 1 or \((p-1)!\). The only possible unrestricted indices are the pair \(n,p-n\). Now \(u/(C_p T)\) is principal; represent it using the signed wild correction just proved. Multiplying by \(C_pT\) clears every negative multiplicity. This proves the positive claim. The construction was checked by exact arithmetic on all digits and direct multiplication for 45 test units, at primes 10007, 20011 and 100003 and depths \(e=2,3,4\).

**Bounded signed representation.** For each fixed \(r\), [Croot's reciprocal-power sum theorem](https://arxiv.org/abs/math/0403360), Theorem 2, represents every residue modulo \(p\) as the sum of a bounded number of \(x^{-r}\) with \(1\le x\le p^{1/3}\). Use \(V_r(J_r x)\) for those terms. If their coefficient sum has the wrong parity, the zero digit \(2^r(2)^{-r}-1=0\) changes it by the odd number \(2^r-1\). Thus the principal correction requires only \(O_e(1)\) signed factorial factors. The same tame correction completes the proof. The signed assertion and the positive assertion are distinct because clearing denominators on this larger Croot menu need not preserve bounded length.

None of these representations isolates a single factorial, even for the particular unit \(-1\). The modulus can therefore be met at every fixed depth with controlled products even though the recurring single-row square question remains open.
