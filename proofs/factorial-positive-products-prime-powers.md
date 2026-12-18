# Positive factorial products modulo prime powers

*AI-assisted proof note. Product representation is not a single-factorial square-divisor theorem.*

The following initial bounds are unconditional; the final section sharpens sixteen to fourteen and fourteen to twelve. For every sufficiently large odd prime \(p\), every unit modulo \(p^2\) is a product of at most **16 pairwise distinct factorial values** with indices below \(p\). More strongly, every unit with reduction \(+1\) or \(-1\) modulo \(p\) is a product of **14** such factorials whose indices lie in any fixed symmetric central window \([\delta p,(1-\delta)p]\), \(0<\delta<1/2\). Distinct positive indices are used; all are \(\ge 2\) for large \(p\). Consequently one can force actual \(p^2\mid\prod_{i=1}^{14}n_i!+1\) for every sufficiently large prime \(p\) with all fourteen indices proportional to \(p\). This does not force \(p^2\mid n!+1\) for even one new index.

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


## Fixed higher powers: logarithmically many distinct positive factors

**Theorem.** Fix \(e\ge2\). For every sufficiently large odd prime \(p\), every unit modulo \(p^e\) is a product of \(O_e(\log p)\) **pairwise distinct** ordinary factorials with positive indices below \(p\). All but at most two indices may be restricted to endpoint windows of width \(O_e((\log p)^2)\); if the target reduces to \(+1\) or \(-1\) modulo \(p\), all indices may be so restricted. The endpoint indices may be drawn from a single fixed (target-independent) palette of size \(O_e(\log p)\). The preceding constant-length result is stronger for \(e=2\), without the endpoint restriction.

### Prouhet blocks lift a single digit using only swaps

For an even \(m\) with \(2\le m<p/2\), put
\[
 A_m=(p-m)!(m-1)!,\quad B_m=(p-m-1)!\,m!,\quad
 U_m=1-p/m=-A_m/B_m.
\]
The two pairs are disjoint, \(A_m\equiv1\bmod p\), and \(B_m\equiv-1\bmod p\), by Wilson reflection.

At depth \(1\le r<e\) use a block of \(2^r\) distinct positive odd integers \(j=a+2u\), \(0\le u<2^r\), \(a\) odd, with weights \(\epsilon_u=(-1)^{s_2(u)}\). The elementary generating identity
\[
 \sum_{u=0}^{2^r-1}\epsilon_u e^{(a+2u)z}
          =e^{az}\prod_{j=1}^r (1-e^{2^j z})
\]
shows that the signed moments vanish below degree \(r\), and at degree \(r\) equal \((-1)^r r!2^{r(r+1)/2}\), independent of the starting point \(a\). If every \(a+2u\) divides the even integer \(n\), form \(V_{r,a}(n)=\prod_u U_{n/(a+2u)}^{\epsilon_u}\). Expanding the \(p\)-adic logarithm to degree \(r\) gives
\[
       V_{r,a}(n)\equiv1+\alpha_r p^r/n^r\pmod{p^{r+1}},
       \qquad \alpha_r=(-1)^{r+1}(r-1)!2^{r(r+1)/2}.
\]
There is no leftover sign in the factorial quotient: \(\sum_u\epsilon_u=0\). In the baseline product put \(B_m\) at each positive-weight position and \(A_m\) at each negative-weight position. Activating a block **swaps** that pair to the other pair at every position; leaving it inactive changes nothing. This implements the quotient \(V_{r,a}(n)\) while preserving positivity and using distinct indices, provided the positions assigned to different blocks do not overlap. The tame residue of a baseline block is \((-1)^{2^{r-1}}\).

### A target-independent, disjoint palette

Take \(Y=\lceil3\log p\rceil\), and \(J\) with \(Y+3<2^J\le2(Y+3)\). At depth \(r\), let \(B=2^r\) and choose \(B-1\) disjoint blocks of the odd coefficients above with fixed starts, so a digit \(d\in\{0,\ldots,B-1\}\) can activate the first \(d\) blocks. Let \(J_r\) be the odd lcm of all the \(j\)'s at this depth. Assign a different fixed odd marker prime \(P_r\) at each depth and for each of three copies of the palette, avoiding every \(J_r\). Let \(\mathcal L\) contain 1 and all primes at most \(Y\) above a fixed constant larger than all markers and all prime factors of the \(J_r\). Create menu entries
\[
              n=P_rJ_r\,\ell\,2^i,\qquad \ell\in\mathcal L,\quad 1\le i\le J.
\]
For each entry and block, \(m=n/j\asymp_e \ell 2^i\) is even, lies in \(2\le m\le O_e(Y^2)<p/2\), and determines its parameters uniquely: the marker determines the copy and depth, the other prime above the fixed cutoff determines \(\ell\) (or there is no such prime and \(\ell=1\)), and \(v_2(m)=i\). Then \(m\) determines \(j\). Thus all positions \(m\) are distinct even integers, including across copies; the four factorial indices \(\{m-1,m,p-m-1,p-m\}\) are consequently disjoint. The full palette size is
\[
                      O_e(|\mathcal L|J)=O_e(\log p).
\]
If the number of depth-one blocks in one copy is odd, add one permanently inactive \(B_m\) pair at an extra marker \(m=2P_*\), with its own fixed marker prime larger than all coefficients. Each baseline then has tame residue 1 and retains the same endpoint size and disjointness. The index \(p-1\) is never used in the menus.

### Coding an arbitrary digit and completing the lift

For a fixed depth \(r\), put \(L=\prod_{\ell\in\mathcal L,\ \ell>1}\ell^r\), so \(L>p\) by the prime number theorem. To express any \(\lambda\bmod p\) as a combination of the coefficients \(1/(\ell 2^i)^r\), put \(m_0=\#(\mathcal L\setminus\{1\})\). Choose the unique integer \(s\in[m_0L,m_0L+p)\) with \(s\equiv \lambda\,2^{Jr}L\bmod p\). For each prime \(\ell\) choose \(0\le c_\ell<\ell^r\) with \(c_\ell(L/\ell^r)\equiv s\bmod\ell^r\). The integer
\[
                  c_1=s/L-\sum_{\ell>1}c_\ell/\ell^r
\]
is nonnegative and at most \(m_0+1\). Each \(c_\ell\), including \(c_1\), is less than \(2^{Jr}\). Expanding these integers in the even base \(B=2^r\) and dividing by \(2^{Jr}\) represents \(\lambda\) by the desired coefficients with digits \(0,\ldots,B-1\). The common nonzero multiplier \(\alpha_r/(P_rJ_r)^r\bmod p\) in the actual generators is absorbed by choosing the scaled residue. Thus one can reach every \(r\)-th digit using swaps at depth \(r\), after all previous (shallower) digits have been fixed. Later swaps preserve the digits already fixed.

For target \(u\), first choose a positive tame factor product \(T\). If \(u\bmod p\notin\{\pm1\}\), two factors \(n!,(p-n)!\) for \(n\equiv u\bmod p\), \(1\le n<p\), give \((-1)^n u\bmod p\); include \((p-1)!\) when needed. The pair is distinct and neither index is \(p-1\) or 1 in this case. Choose one of the three disjoint palettes avoiding those at most two arbitrary indices. Its baseline is \(1\bmod p\), so \(u/(T\cdot\text{baseline})\) is principal; match it by the successive digit swaps. If \(u\equiv\pm1\bmod p\), choose 1 or \((p-1)!\) directly and use any palette, with no unrestricted index. All factors in the final positive product are distinct.

The logarithmic length is of the correct order for representing all principal units with factors restricted to a fixed \(O_e(\log p)\)-size palette: choosing \(o(\log p)\) factors from such a palette gives only \(p^{o(1)}\) products, even allowing repetitions (by the binomial multiset count), whereas the principal subgroup has \(p^{e-1}\) elements.

### A separate bounded signed version

[Croot's inverse-power sum theorem](https://arxiv.org/abs/math/0403360), Theorem 2, expresses every residue as a sum of boundedly many \(x^{-r}\) with \(x\le p^{1/3}\). For each fixed \(r\), take one Prouhet block \(a+2u\) and an even common multiple \(J_r'\) of its coefficients. The generators \(V_{r,a}(J_r' x)\) therefore supply every \(r\)-th digit as a bounded product. Each generator is a signed factorial monomial with no leftover sign. This proves the \(O_e(1)\)-length signed representation, including the tame correction above, without asserting bounded positive length in the higher prime powers.

The higher-digit and swap identities were tested exactly for 21,120 blocks through depth 3 in three disjoint palettes at \(p=2^{256}-2^{32}-977\); the 15 digit-coding tests matched their principal-unit targets modulo \(p^4\). This checks the modular construction and its index disjointness, not a single factorial congruence.


## Prime squares in much shorter prescribed index windows

Fix \(\varepsilon>0\). For sufficiently large primes \(p\), **every unit modulo \(p^2\)** is a product of \(O_\varepsilon(1)\) pairwise distinct factorials with all indices in
\[
              [\,p/2-p^{1/2+\varepsilon},\ p/2+p^{1/2+\varepsilon}\,]\cap[2,p-1].
\]
More generally take any interval \(I\subset[2,p-2]\) of \(N\ge p^{1/2+\varepsilon}\) consecutive integers; the indices may be restricted to \(I\), its reflection \(p-I\), and the adjacent reflection \(p-1-I\). Only the constant bound on the number of factors changes with \(\varepsilon\).

For \(n\in I\), the reflected pair \(F(n)\) has sign and digit as above. Van der Corput with a shift parameter of size \(N^{1/2}p^{-1/4}(\log p)^{-1/2}\), and the same incomplete simple-pole Weil bound, gives the normalized Fourier bound
\[
  \frac1N\left|\sum_{n\in I}(-1)^{\eta(n+1)}e_p(aH_n)\right|
       \ll N^{-1/4}p^{1/8}(\log p)^{1/4}
       \le p^{-\varepsilon/4+o(1)}\qquad(a\ne0).
\]
The sign-only frequency still has bound \(1/N\). This is the parity-twisted version of the harmonic-sum estimate of Garaev–Luca–Shparlinski. Consequently any fixed sufficiently large \(k=k(\varepsilon)\), and also \(k-1,k-2\) after enlarging it once, gives uniform counts \((1+o(1))N^j/(2p)\) of reflected-pair tuples of length \(j\) for every sign and digit. This just uses the sup Fourier bound, summing over \(2p-1\) nontrivial characters.

Tame correction uses the interval \(I\) itself as a multiplicative basis modulo \(p\). The Pólya–Vinogradov bound (or Gauss-sum completion) gives normalized nonprincipal multiplicative character sums over \(I\) of size \(O(\sqrt p\log p/N)=p^{-\varepsilon+o(1)}\). Thus for fixed sufficiently large \(l=l(\varepsilon)\), and for \(l-1,l-2\), the number of ordered interval tuples of that length with any prescribed product modulo \(p\) is \((1+o(1))N^j/(p-1)\). For each chosen \(n\in I\) use the pair \(n!(p-n)!\), whose residue is \((-1)^n n\bmod p\). The sign can be absorbed by the reflected-pair correction, so take the target \(u\bmod p\) as the product of the unsigned \(n\)'s.

For distinctness it is important to use these uniform counts also **after removing two entries**, not a pointwise harmonic multiplicity bound. In either product family, fixing the one member of a linked pair determines the other when their factorial indices collide (one equation among \(n_i,n_j,p-n_i,p-1-n_i\)). There are at most \(N\) choices for the linked pair, and for each such choice the remaining \(j-2\) entries represent a specified target in \(O_\varepsilon(N^{j-2}/p)\) ways. The total \(O_\varepsilon(N^{j-1}/p)\) is \(o(N^j/p)\). A self-collision or collision with a previously used index restricts one entry to a bounded list and gives the same saving using the \(j-1\) bound. First select the distinct tame tuples. Then choose reflected pairs with the required quotient, avoiding all tame indices and internal collisions. This yields the stated distinct positive product, in the prescribed windows.


## Twelve central factors suffice for either unit sign

The six-fold harmonic argument in the [harmonic-power-sums note](../source/harmonic-power-sums.tex) can give **distinct positive factorial factors** without needing a parity-restricted version of its distinct-value theorem. For every fixed \(\epsilon>0\), a one-sided interval of length \(N\ge p^{33/34+\epsilon}\) below \((p-1)/2\) (inside \([2,p-2]\)), together with its reflection \(p-1-I\), suffices for **twelve** distinct factorial factors for every target of tame sign \(+1\) or \(-1\). In particular this improves the central-window count from fourteen to twelve, and the arbitrary unit count from sixteen to fourteen.

Partition the chosen one-sided interval into five disjoint consecutive blocks of comparable length. On one block the distinct harmonic-value theorem gives \(\gg N^{6/11}\) digits. Choose one representative per distinct digit, and split by parity. One parity contains at least half the representatives; split that rich parity into two disjoint representative sets of sizes \(K_1,K_2\asymp K\), \(K\gg N^{6/11}\). On each of the other four blocks choose a parity in advance. The product of the six signs of \(F(n)\) can be set to either target, since the two representatives from the rich parity have sign product \(+1\) and the other four parities are selectable.

Use additive orthogonality on the six digits. The zero frequency is \(\gg N^4 K^2/p\). On nonzero frequencies, the four parity-restricted blocks each have unnormalized bound \(O(N^{3/4}p^{1/8}(\log p)^{1/4})\), by the parity-twisted interval bound above and expressing each parity indicator as half the sum or difference of the two twists. The two representative-set transforms have squared norms \(pK_1,pK_2\) by Parseval, since the digits in each set are distinct. Cauchy--Schwarz bounds the total error by \(O(N^3p^{1/2}\log p\,K)\). The main term wins when \(NK\gg p^{3/2}\log p\), which holds with the stated positive margin in the exponent. Every index comes from a different block or a disjoint representative set, and working on one side of the midpoint prevents reflection collisions. Deleting any fixed finite number of forbidden indices and their reflections changes the Fourier sums and support sizes by only \(O(1)\). For a general unsigned tame target, the earlier two-factor correction leaves a sign and can therefore be followed by this twelve-factor construction, avoiding its two used indices. A fixed symmetric central window always contains enough one-sided room for the twelve-factor step. The much shorter \(p^{1/2+\epsilon}\) window theorem above still uses a larger \(\epsilon\)-dependent number.
