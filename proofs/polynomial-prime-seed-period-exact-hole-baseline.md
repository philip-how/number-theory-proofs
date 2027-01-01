# Polynomial true source-period cutoff by retaining the hole progression

1 January 2027. This advances the logarithmic cutoff to a positive power of the auxiliary scale, on a positive-density ordinary auxiliary bank and almost all prime seeds of a longer axis. The crucial improvement is to retain, not discard, every selected low-period source's hole in the periodic baseline. Only wild-depth exceptions need a prime-weighted estimate. The price is that the auxiliary's own base order must retain a large factor after removing the low-period palette. No fixed-shift squarefree conclusion is asserted.

Fix coprime multiplicatively independent \(a\ge2, |c|>1\), signed \(c\). Assume a positive-density ordinary auxiliary supply: for all sufficiently large \(L\) there are at least \(c_a L/\log L\) primes \(\ell\in[L,4L]\) with \(\beta_\ell(a)\ne0\bmod\ell\), with fixed \(c_a>0\). For base 2, this input follows from the lower density bound stated in [Ogarko, arXiv:2612.36233v2](https://arxiv.org/abs/2612.36233v2): a lower relative natural density exceeding 0.3367 gives a positive lower count in [L,4L], subtracting at most all primes up to L. The conclusion for base 2 uses that recent preprint as an explicit input. There is a fixed sufficiently small \(\delta>0\), depending on this supply, such that with
\[
 T=\lfloor L^\delta\rfloor,\qquad Y=\lfloor\exp(L^{1/4})\rfloor,\qquad
 \tau=(\log L)^{-1/4},
\]
a subbank of \(\gg_a L/\log L\) ordinary auxiliaries has the following property uniformly: all but \(o(Y/\log Y)\) prime seeds \(n\in(Y/2,Y]\) admit an actual prime \(q\ne\ell\) dividing \(\Phi_{2\ell}(a^n,c)\) with exact \(v_\ell(q-1)=1\), nonzero weighted summand in the elementary norm congruence, and true normalized order
\[
    e=\operatorname{ord}_q(a)/\ell^b>T,\qquad b=v_\ell(\operatorname{ord}_q(a))\in\{0,1\}.
\]
Their distinct-source union has size \(\gg_{a,c,\delta} L^{1+\delta}/(\log L\,\log\log L)\) at logarithmic height \(O_{a,c}(YL)\).

## 1. Large retained exponential order of the auxiliary

Put \(H=\operatorname{lcm}(1,\ldots,T)\); note \(H\le T^T\) and \(\ell\nmid H\), as \(T<L\). Write \(d_\ell=\operatorname{ord}_\ell(a)\). First exclude auxiliaries with \(d_\ell<L^{5/12}\). Their number is \(O_a(L^{5/6}/\log L)\), because each divides \(\prod_{j\le L^{5/12}}(a^j-1)\), whose log size is \(O_a(L^{5/6})\). This is \(o(L/\log L)\), with no order-distribution assumption.

Let \(D_\ell=(\ell-1)_{\le T}\) be the complete factor of \(\ell-1\) supported on primes at most \(T\). For every such auxiliary
\[
  \log D_\ell=\sum_{p\le T}\log p\sum_{\substack{k\ge1\\p^k\le4L}}1_{\ell\equiv1\bmod p^k}.
\]
Summing over all auxiliary interval primes, for \(p^k\le\sqrt L\) Brun–Titchmarsh bounds the number of hits by \(O(L/(\varphi(p^k)\log L))\). The sum of these contributions is
\[
 O\left(\frac L{\log L}\sum_{p\le T}\log p\sum_{k\ge1}\frac1{\varphi(p^k)}\right)
 =O\left(\frac L{\log L}\log T\right).
\]
Indeed \(\sum_{k\ge1}1/\varphi(p^k)=p/(p-1)^2\ll1/p\), and \(\sum_{p\le T}\log p/p\ll\log T\) by the elementary Chebyshev estimate and partial summation. For \(p^k>\sqrt L\), integer spacing bounds hits by \(4\sqrt L+1\); summing the weights \(\log p\) over at most \(\log(4L)/\log p\) exponents at each \(p\le T\) gives total \(O(T\sqrt L\log L)\). If \(\delta<1/8\) this is \(o(L)\). Therefore the total over all auxiliaries is \(O(\delta L)+o(L)\), with an absolute implied constant.

Markov's inequality discards at most \(C\delta L/\log L+o(L/\log L)\) primes having \(\log D_\ell>(1/12)\log L\), for an absolute \(C\). Choose fixed \(0<\delta<1/8\) so small that \(C\delta<c_a/4\). Together with the small-order deletion this retains a positive fraction of the ordinary supply. For every retained auxiliary, define
\[
 E_\ell=\frac{d_\ell}{\gcd(d_\ell,H)}.
\]
Because \(H\) is supported on primes \(\le T\), \(\gcd(d_\ell,H)\le D_\ell\). Hence \(E_\ell\ge L^{5/12-1/12}=L^{1/3}\). Also the order of \(a^{\ell H}\bmod\ell\) equals \(E_\ell\) exactly, since \(d_\ell\mid\ell-1\) is coprime to \(\ell\). This lower bound is the essential substitute for the former nonzero affine slope on progressions modulo \(H\).

## 2. Gcd pruning and the exact hole baseline

The quantitative gcd theorem of the companion proof, even in its earlier weaker form, gives at \(A=a,B=|c|^2\)
\[
 \#\{N:\log\gcd(a^N-1,|c|^{2N}-1)\ge\tau N\}=L^{o(1)}.
\]
Discard each auxiliary \(\ell\) for which one exceptional \(N=\ell e\), \(1\le e\le T<L\), exists. Each such integer contains at most one prime factor in \([L,4L]\). Thus the extra deletion is negligible and every remaining auxiliary has all these gcd bounds.

Every possible low-residue source of normalized period \(1\le e\le T\), of either type \(b=0,1\), divides \(\gcd(a^{\ell e}-1,|c|^{2\ell e}-1)\): use the exact order-\(\ell\) ratio \(z=-a^n/c\), the fact \(a^{\ell e}\equiv1\), and \(c^{2\ell e}\equiv1\). Let \(B_{\ell,e}\) count such distinct primes across the entire seed prefix. Then \(B_{\ell,e}\le\tau\ell e/\log(\ell+1)\). Crucially for BOTH types
\[
                 \ell e\mid q-1,\quad q\ge\ell e+1,
\]
because \(\ell\mid q-1\), \(e\mid q-1\), and \(\ell\nmid e\).

The elementary low-residue norm theorem gives one compatible residue class modulo \(e\), except for the one possible hole subprogression modulo \(\ell e\) in type \(b=1\). In type \(b=0\) there is no hole. On active indices \(n=r+ej\), the valuation of the norm equals that of the numerator \(a^{\ell n}+c^\ell\). The difference at two indices \(j,j'\) has exact depth \(v_q(a^{\ell e}-1)+v_q(j-j')\) by LTE; hence the valuations are constant on active indices except at most one \(j\)-class modulo \(q\), as in the prior long-grid proof. We retain the possible hole exactly as part of the *baseline* support indicator. For each prime this baseline, with a constant weight from its active valuation, is periodic modulo \(\ell e\), and the possible discrepancy is one class modulo \(qe\) (zero contribution at all inactive indices). Consequently the sum of all small-period baselines is periodic modulo \(\ell H\). We do not discard any whole hole progression.

The actual wild-only discrepancies are charged at prime seeds by Brun–Titchmarsh for \(qe\le\sqrt Y\): a reduced class has \(O(Y/(\varphi(qe)\log Y))\) prime hits, a nonreduced class at most one. For \(qe>\sqrt Y\) use integer spacing \(1+\sqrt Y\). Since \(q>T\ge e\), \(\varphi(qe)=(q-1)\varphi(e)\ge\ell e\varphi(e)\). The total source inventory \(B=\sum_{e\le T}B_{\ell,e}=O(L T^2)\) is polynomial in \(L\); thus
\[
 \begin{aligned}
 \#\text{wild-exception prime seeds}
 &\ll B(1+\sqrt Y)+\frac{Y}{\log Y}\sum_{e\le T}\frac{B_{\ell,e}}{\ell e\varphi(e)}\\
 &\ll o(Y/\log Y)+\frac{Y}{\log Y}\frac{\tau}{\log L}\sum_{e\le T}\frac1{\varphi(e)}
 =o(Y/\log Y).
 \end{aligned}
\]
Here \(\sum_{e\le T}1/\varphi(e)\ll\log(2T)\) follows from \(e/\varphi(e)=\sum_{d\mid e}\mu^2(d)/\varphi(d)\): write \(e=dm\), sum \(\sum_{m\le T/d}1/m\ll\log(2T)\), then sum the convergent series \(\sum_d\mu^2(d)/(d\varphi(d))=\prod_p(1+1/[p(p-1)])\). Thus the relative error is \(O(\tau\delta)=o(1)\). This is the improvement over treating both residue holes and wild anomalies as exceptions.

## 3. Constant matching on progressions modulo the auxiliary itself

The elementary norm congruence has right side
\[
 R(n)=
 \begin{cases}
 (n\beta_a x+\beta_c c)/(x+c),&x\ne-c\bmod\ell,\\
 (n\beta_a+\beta_c)/2,&x=-c\bmod\ell,
 \end{cases}
 \quad x=a^n\bmod\ell,\quad\beta_a=\beta_\ell(a),\ \beta_c=\beta_\ell(c).
\]
In a progression \(n=r+\ell H j\), the small-period baseline is constant, and \(n\beta_a\bmod\ell\) is also constant. Exclude the unique class \(n\beta_a=\beta_c\bmod\ell\), possible because \(\beta_a\ne0\). It contains \(O(Y/(\ell\log Y)+1)=o(Y/\log Y)\) prime seeds by Brun–Titchmarsh if reduced, or at most one if nonreduced.

In every other progression the regular fractional-linear map \(x\mapsto(n\beta_a x+\beta_c c)/(x+c)\) is injective on \(x\ne-c\), since its determinant \(c(n\beta_a-\beta_c)\ne0\bmod\ell\). A given constant therefore matches at most one regular \(x\), and possibly the single singular \(x=-c\) as well. The progression's \(x\)-values repeat with exact period \(E_\ell\), by Section 1. Hence the number of integer matches in a progression of length \(M\) is at most \(2(1+M/E_\ell)\). Across the entire prefix this gives
\[
  O(\ell H+Y/E_\ell)=o(Y/\log Y).
\]
Indeed \(E_\ell\ge L^{1/3}\), \(\log Y\asymp L^{1/4}\), and \(\ell H\le4L T^T=\exp(O(L^\delta\log L))=Y^{o(1)}\). Combined with the degenerate-class and wild-only prime exceptions, this proves that all but \(o(Y/\log Y)\) prime seeds require a genuine nonzero low-residue source with \(e>T\). Higher residue-depth primes again have zero weighted contribution. The proof uses the actual weighted integer norm identity throughout.

## 4. Capacity and source lower bound

Use the [general long-grid capacity](prime-weighted-seed-period-log-three-halves.md): a source occurring at \(m\ge2\) distinct auxiliary colors obeys \(m\le2+\log Y/\log L\), and supplies \(O(1+\log Y/\log L+Y/L)\) incidences. This is \(o(Y\log\log(3T)/(T\log Y))\), as \(T\log Y=L^{\delta+1/4+o(1)}=o(L)\). A monochromatic source of period \(e>T\) has its prime seeds in one class modulo \(e\); for \(e\le\sqrt Y\) use Brun–Titchmarsh plus \(\varphi(e)\gg e/\log\log(3e)\), and for larger \(e\) elementary spacing. The total maximum capacity is \(O(Y\log\log(3T)/(T\log Y))\). All retained ordinary auxiliaries supply together \(\gg (L/\log L)(Y/\log Y)\) surviving prime incidences by the prime number theorem for the seed interval, so their distinct-prime union has size
\[
 \gg \frac{L}{\log L}\frac{T}{\log\log(3T)}
 \gg \frac{L^{1+\delta}}{\log L\,\log\log L}.
\]
Each source divides a homogeneous cyclotomic norm at a seed \(\le Y\) and auxiliary \(\le4L\), hence has log height \(O_{a,c}(YL)\). As in that capacity theorem, any reuse across distinct low-residue auxiliary colors forces both intrinsic derived colors equal to 1, hence a true unbounded contact in at least one direction of the two original fixed shifts. No claim of actual multi-color reuse or a bound on unrestricted high-period primes is made.