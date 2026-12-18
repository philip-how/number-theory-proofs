# Ordinary square witnesses in every exponent progression for almost all shifts

*AI-assisted proof note. The parameter here is the shift \(t\), not the exponent. This is an exceptional-set bound for eventually squarefree translates; it is not squarefree infinitude for a fixed shift.*

Outside at most \(X^{3/4+o(1)}\) integers \(1\le t\le X\), the following holds simultaneously for both choices of \(s\in\{-1,1\}\). In every residue class \(b\bmod m\), for every \(1\le m\le\exp((\log X)^{3/2})\), at least \(X^{1/4-o(1)}\) distinct primes \(p\le\sqrt X\) each give infinitely many exponents \(j\equiv b\bmod m\) with
\[
                         p^2\mid 2^j+t+s .
\]
Each prime used is base-2 non-Wieferich. For each such \(p\) a first positive solution can be taken at \(j\le mX\). In particular the shifts for which either translate is eventually squarefree form a density-zero exceptional set. More generally, any lower relative natural density bound \(d\) for the ordinary primes permits the exponent \(3/2\) above to be replaced by any \(1<B<1/(1-d)\).

## A common set of primes

Write \(Q=\sqrt X\), \(y=\log X/\log\log X\), \(K=\operatorname{lcm}(1,\ldots,\lfloor y\rfloor)=X^{o(1)}\), and \(D=\exp((\log X)^{1/3})\). By the [positive lower density of base-2 non-Wieferich primes](non-wieferich-density-fourth-digit.md), the number of such primes in \([aQ,Q]\) is at least \((d-a-o(1))Q/\log Q\) for any fixed small \(a>0\). Discard those with \(r_p=\operatorname{ord}_p(2)\le \sqrt Q/(\log Q)^2\): each divides \(\prod_{j\le\sqrt Q/(\log Q)^2}(2^j-1)\), so their number is \(o(Q/\log Q)\). Also discard those with \(\gcd(p-1,K)>D\). Brun–Titchmarsh bounds their number by
\[
 \ll (Q/\log Q)\sum_{d\mid K,\ d>D}\frac1{\phi(d)}
 \le (Q/\log Q)D^{-1/6}\prod_{\ell^a\parallel K}
 \left(1+\sum_{j=1}^a\frac{\ell^{j/6}}{\phi(\ell^j)}\right)
 =o(Q/\log Q).
\]
Indeed the logarithm of the product is \(O(y^{1/6})\). The remaining fixed set \(P\) has \(|P|\ge(d-a-o(1))Q/\log Q\), and its primes do not divide \(K\).

## Uniform concentration across all powers that might divide a modulus

For any \(b_0\bmod K\) and sign \(s\), write \(I_p(t)\) for membership of \(-(t+s)\) in \(2^{b_0}\langle2^K\rangle\bmod p\). It has mean \(\rho_p=r_p/(p\gcd(r_p,K))\ge Q^{-1/2-o(1)}\). Set \(J_p=I_p/\rho_p\) and \(g_p=J_p-1\). If \(I_p=1\), the exponent matches modulo \(r_p\) and \(K\); adding multiples of \(\operatorname{lcm}(r_p,K)\) runs over all lifts mod \(p^2\), because \(p\nmid K\) and \(\operatorname{ord}_{p^2}(2)=pr_p\). So \(p^2\) is an actual witness on the \(b_0\) progression.

For any \(V\subseteq P\), dual additive large sieve for the distinct \(Q^{-2}\)-separated frequencies \(h/p\), \(1\le h<p\), and Parseval give
\[
 \sum_{t\le X}\left|\sum_{p\in V}g_p(t)\right|^2
 \ll X\sum_{p\in V}(1/\rho_p-1).
\]
Fix \(B<B'<1/(1-d)\) and put \(z=(\log X)^{B'}\). Apply the estimate to \(V=P\), to the single set \(P_*=\{p\in P:q\mid p-1\ \text{for some prime power }y<q\le z\}\), and to \(V=P_q=\{p\in P:p\equiv1\bmod q\}\) for all prime powers \(z<q\le Q\). Each \(p\) occurs in \(O(\log Q)\) of the latter sets. Thus the sum over \(t\) of the squared baseline and \(P_*\) errors plus all squared errors \(A_q(t)=\sum_{p\in P_q}g_p(t)\) is \(XQ^{3/2+o(1)}\). With threshold \(Q\exp(-(\log Q)^{3/4})=Q^{1-o(1)}\) on the square root of this total error **at one \(t\)**, the exceptional count is at most \(XQ^{-1/2+o(1)}\). Union over the two signs and \(K=X^{o(1)}\) residues \(b_0\) still costs at most \(X^{3/4+o(1)}\).

## Removal of the prime powers of an arbitrary modulus

Fix any good \(t\), modulus \(m\le\exp((\log X)^B)\) and representative \(b\) of any class mod \(m\). Use \(b_0=b\bmod K\). Discard primes \(p\mid m\), at weight cost \(O((\log m)Q^{1/2+o(1)})=o(Q/\log Q)\). For each prime \(\ell\mid m\) whose least power \(q_\ell>y\) divides \(m\), discard primes \(p\equiv1\bmod q_\ell\). Treat the two ranges separately.

**Powers between \(y\) and \(z\).** Discard all of \(P_*\), independently of \(m\). Its \(J\)-weight is \(|P_*|+o(Q/\log Q)\) by the concentration inequality. Among all primes up to \(Q\), the count with \(q\mid p-1\) for some *proper* prime power \(y<q\le z\) is \(o(Q/\log Q)\): Siegel–Walfisz for \(q\le z\) and the convergent tail \(\sum_{y<\ell^j,\,j\ge2}1/\varphi(\ell^j)=O(y^{-1/2})\) suffice. For primes \(\ell\) between \(y,z\), fixed-order Bonferroni bounds and Siegel–Walfisz give that the relative density of the union of the residue conditions \(p\equiv1\bmod\ell\) is
\[
 1-\prod_{y<\ell\le z}\left(1-\frac1{\ell-1}\right)+o(1)
 =1-\frac1{B'}+o(1).
\]
For details: in an intersection of \(j\) distinct conditions the modulus is at most \(z^j\), polylogarithmic for fixed \(j\), so the main relative term is the product of the \(j\) reciprocals \(1/(\ell-1)\), with negligible aggregate error at every fixed truncation. The difference between a truncation and the full independent product is controlled by \((\sum_{\ell}1/(\ell-1))^{j+1}/(j+1)!\), and the reciprocal sum tends to \(\log B'\). Let \(j\) tend to infinity after \(X\); the product evaluation is prime Mertens and \(\log y\sim\log\log X\). In particular the loss is at most \((1-1/B'+o(1))Q/\log Q\).

**Powers above \(z\).** Only \(q_\ell\le Q\) matter, their number is at most \(\log m/\log z\), and Cauchy–Schwarz bounds the error in their total \(J\)-weight by
\(\sqrt{\log m/\log z}\,Q\exp(-(\log Q)^{3/4})=o(Q/\log Q)\).
Their total mean is \(o(Q/\log Q)\) as well. For \(q_\ell>\sqrt Q\), use \(|P_{q_\ell}|\le Q/q_\ell+1\); for \(z<q_\ell\le\sqrt Q\), use Brun–Titchmarsh and \(\sum_\ell1/\phi(q_\ell)\ll\log m/(z\log z)=o(1)\).

Because \(1-1/B'<d\), choose \(a>0\) small enough to leave a fixed positive proportion of the baseline \(J\)-weight. The checked lower bound \(d>1/3\) permits \(B=3/2\).

Since \(J_p\le Q^{1/2+o(1)}\), at least \(Q^{1/2-o(1)}\) distinct actual witness primes survive. For each, \(\gcd(pr_p,m)\mid K\): \(p\nmid m\), and any common prime power of \(r_p,m\) is at most \(y\) by construction. The witness class mod \(pr_p\), compatible with \(b\bmod K\), is therefore compatible with \(b\bmod m\). CRT gives the desired infinite exponent progression, and a first positive solution no larger than \(\operatorname{lcm}(pr_p,m)\le mX\).

For \(m=1\) alone, a sharper bound on the exceptional count follows from [Erdős–Murty's typical-order estimate](https://www.impan.pl/shop/en/publication/transaction/download/product/83856): using the unweighted \(I_p\) in large sieve gives \(O(X^{3/4}\log X\exp(-c(\log X)^\delta))\) for some \(c,\delta>0\). The uniform argument above is what avoids a union over the far larger family of moduli.
