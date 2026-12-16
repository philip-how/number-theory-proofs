# Large square hits on prime exponents of \(2^r+3\)

*AI-assisted proof note, December 2026. A necessary condition restricted to the prime-exponent sample.*

Let \(p\ge5\), \(t_p=\operatorname{ord}_p(2)\), and \(v_p'=\operatorname{ord}_p((-3)/2)\), where the ratio is reduced modulo \(p\). Call \(p\) **ordinary** if \(2^{p-1}\not\equiv1\bmod p^2\). If \(p^2\mid 2^n+3\) has a solution, its exponent class is unique, modulo \(p t_p\) for an ordinary prime and modulo \(t_p\) otherwise. In either case let \(a_p\) be the phase of the reduced class modulo \(t_p\). Let \(\mathcal W_1\) be the set of supporting nonordinary primes with \(\gcd(a_p,t_p)=1\).

**Theorem.** Assume only for this subset of common-Wieferich primes that
\[
 \sum_{p\in\mathcal W_1}\frac{\log t_p}{\varphi(v_p')}<\infty.
\tag{1}
\]
If the squarefree \(2^r+3\) have upper relative density zero among prime exponents \(r\), there is a constant \(K\) with the following consequence. Put
\(\mathcal P_K=\{p\ge5:\text{the least positive square-hit exponent is prime and is }\le Kp\}\).
Then, using the checked effective abc theorem, for all sufficiently large \(Y\)
\[
\begin{aligned}
 \#(\mathcal P_K\cap[1,Y])&\gg \frac{\log Y\,L_4(Y)}{\log\log Y},\\
 \sum_{\substack{p\le Y\\p\in\mathcal P_K}}\frac1{\log p\,L_4(p)}
    &\gg L_3(Y),\\
 \sum_{\substack{p\le Y\\p\in\mathcal P_K}}\frac1{\log p}
    &\gg L_3(Y)L_4(Y).
\end{aligned}
\tag{2}
\]
Here \(L_j\) is the \(j\)-fold natural logarithm, truncated at \(1\). Without abc, the bounds are respectively \(\gg\log Y/\log\log Y\) and \(\gg L_3(Y)\) for the count and \(1/\log p\) sum. The hypothesis in (1) is not known. These are bounds on the mass that failure would require, not exclusions of prime-square owners.

More precisely, there are \(\gg X/\log X\) distinct selected owners in every sufficiently large dyadic prime block \(X<r\le2X\), with no selected owner repeated across blocks. For all selected ordinary primes \(r\le Kp\); the same bound holds for every selected nonordinary prime with constant \(1\). In particular nonordinary primes with nonunit tame phase require no summability assumption.

## Proof

Choose a large fixed integer \(U\), and set \(M=(U!)^2\). Inspect prime exponents \(r\equiv1\bmod M\). As \(2^1+3=5\) is squarefree, \(p\le U\) cannot supply a square witness: for every odd relevant \(p\le U\), \(p t_p\mid M\), and \(p=2\) cannot divide the terms. If \(p>U\) is compatible with the progression, \(g=\gcd(M,t_p)\) divides \(a_p-1\), so
\[
 T=\frac{t_p}{g}\quad\text{is a multiple of}\quad
 v_p'=\frac{t_p}{\gcd(t_p,a_p-1)}\gg\log p.
\]
The lower bound follows from \(p\mid(-3)^{v_p'}-2^{v_p'}\), a nonzero integer. The resulting congruence class for \(r\) has modulus \(MpT\) for ordinary primes and \(MT\) for other primes. In the variable \(j=(r-1)/M\), its period is respectively \(pT\) or \(T\). We use \(\varphi(MT)\ge\varphi(M)\varphi(T)\ge\varphi(M)\varphi(v_p')\); in the ordinary case \(p\) is coprime to \(MT\), giving the extra factor \(p-1\).

There are \((1+o(1))X/(\varphi(M)\log X)\) primes in the indicated progression in \((X,2X]\). For ordinary primes \(U<p\le X^{1/5}\), Brun–Titchmarsh bounds the primes in a reduced compatible phase by
\[
 O\!\left(\frac{X}{\varphi(M)\log X}\,
       \frac1{(p-1)\varphi(v_p')}\right),
\]
since the phase modulus is at most \(M X^{2/5}\). Nonreduced phases contribute at most \(\pi(X^{1/5})\) rows in total. The sum of the displayed coefficients can be made as small as desired by choosing \(U\) large, as \(\varphi(v)\gg\sqrt v\) and \(\sum_p[p\sqrt{\log p}]^{-1}<\infty\).
For \(X^{1/5}<p\le\epsilon_M X\) the count for integers gives a total at most
\[
 X\sum_{p>X^{1/5}}\frac1{p t_p}+\pi(\epsilon_M X).
\]
For completeness, in \((P,2P]\) there are \(O(P^{2/3}/\log P)\) primes with \(t_p\le P^{1/3}\), since they divide \(\prod_{d\le P^{1/3}}(2^d-1)\). The small-order contribution to the reciprocal sum on this block is \(O(P^{-1/3}/\log P)\), using \(t_p\ge1\); the large-order contribution is also \(O(P^{-1/3}/\log P)\) by the prime-counting bound. Thus the main term here is \(o(X/\log X)\), and the endpoint cost is made a small fraction of the progression's primes by choosing a fixed \(\epsilon_M>0\) small after fixing \(M\).

For a nonordinary prime with \(\gcd(a_p,t_p)=d>1\), any prime hit must be \(r=d\), so no such owner can hit two different prime rows. Moreover \(a_p\) lies in \((0,t_p)\) because \(-3\not\equiv1\bmod p\); \(\gcd(a_p,t_p)\mid a_p\), and the congruence is satisfied at \(r=d<t_p\) only if \(a_p=d\). Therefore \(r\) is the least positive square-hit exponent, with \(r<p\).

For \(p\in\mathcal W_1\) and \(T\le\sqrt X\), Brun–Titchmarsh is applicable with modulus \(MT\) when the phase is nonempty on prime rows. It is reduced because \(r\equiv1\bmod M\) and \(r\equiv a_p\bmod t_p\) with \(\gcd(a_p,t_p)=1\). The relative cost is at most a constant times the tail of \(\sum1/\varphi(v_p')\), which can be made small by (1) before fixing \(M\). For \(\sqrt X<T\le2X\), the integer bound \(X/T+1\le3X/T\) and \(\log t_p\ge\frac12\log X\) give a total bounded by
\[
 \frac{6X}{\log X}
    \sum_{\substack{p\in\mathcal W_1\\t_p>\sqrt X}}
      \frac{\log t_p}{\varphi(v_p')}
    =o(X/\log X).
\]
This estimate allows arbitrarily large \(p\), without a prime-counting endpoint cost. If \(T>2X\), every hit in the block has \(0<r<t_p\), so this owner can be assigned at most once over all the blocks and again its hit is the least positive exponent, with \(r<p\).

The remaining ordinary primes are \(p>\epsilon_M X\). For these \(p t_p>2X\) eventually since \(t_p\gg\log p\), and every selected \(r\) is thus the least positive square-hit exponent with \(r\le (2/\epsilon_M)p\). Each of those primes can again be assigned globally only once. The assumed relative upper density zero loses only \(o(X/\log X)\) squarefree rows in each block. Taking the small fractions above, for instance, to total less than half the progression's asymptotic count, the remaining \(\gg X/\log X\) rows are covered by globally distinct owners as asserted.

For any actual square owner, the [checked effective abc estimate](plus-three-early-hit-density-criterion.md#ordinary-and-common-wieferich-witnesses) gives \(\log p\ll X/L_3(X)\) in this block. Choose dyadic \(X\) up to a sufficiently small constant times \(\log Y\,L_4(Y)\), so that all selected primes lie below \(Y\). The largest block gives the count in (2). At \(X=2^k\), each block contributes \(\gg1/k\) to the smaller-weight sum and \(\gg L_2(k)/k\) to the larger. Summing up to \(k\asymp\log\log Y\) gives the remaining bounds. For the elementary version apply \(\log p\ll X\) and sum up to \(X\asymp\log Y\).

## A weaker reciprocal-order hypothesis for the count alone

The logarithm in (1) can be dropped if one asks only for a power-scale count. Suppose
\[
 \sum_{p\in\mathcal W_1}\frac1{\varphi(v_p')}<\infty
\]
and squarefree rows still have upper relative prime density zero. For some fixed \(K\) the set \(\mathcal P_K\cup\mathcal W_1\) then has at least \((\log Y)^{1-o(1)}\) primes through \(Y\), even using only the elementary size bound for witnesses. The claims in (2) retain the stronger hypothesis.

In fact, choose \(U,M\) as in the proof to control phases with \(T\le\sqrt X\) at a small fixed fraction of the progression. On the additional range
\[
 \sqrt X<T\le X^{1-1/B(X)}
\]
use Brun–Titchmarsh modulo \(MT\), where \(B(X)\to\infty\) can grow arbitrarily slowly. Choose it so that \(B(X)=o(\log X)\) and \(B(X)\sum_{t_p>\sqrt X,\,p\in\mathcal W_1}1/\varphi(v_p')=o(1)\), possible by convergence. The denominator \(\log(X/(MT))\) is then \(\gg\log X/B(X)\), and these additional phases cost \(o(X/\log X)\) rows. Each remaining unit-phase common-Wieferich prime covers at most \(O(1+X^{1/B(X)})=X^{o(1)}\) rows in the block by its relative period. Unlike the argument for (2), some such primes need not hit at their first positive phase, which explains the union with \(\mathcal W_1\). Ordinary and nonunit-phase owners have the unchanged one-hit bounds. Hence each block still needs \(X^{1-o(1)}\) distinct owners in the stated set. Take \(X\) a sufficiently small constant multiple of \(\log Y\), so that every owner of a block row lies below \(Y\).
