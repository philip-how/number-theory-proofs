# Ordinary square witnesses in every exponent progression for almost all shifts

*AI-assisted proof note. The parameter here is the shift \(t\), not the exponent. This is an exceptional-set bound for eventually squarefree translates; it is not squarefree infinitude for a fixed shift.*

There is an absolute \(\eta>0\) such that, outside at most \(X^{3/4+o(1)}\) integers \(1\le t\le X\), the following holds simultaneously for both choices of \(s\in\{-1,1\}\). In every residue class \(b\bmod m\), for every \(1\le m\le\exp((\log X)^{1+\eta})\), at least \(X^{1/4-o(1)}\) distinct primes \(p\le\sqrt X\) each give infinitely many exponents \(j\equiv b\bmod m\) with
\[
                         p^2\mid 2^j+t+s .
\]
Each prime used is base-2 non-Wieferich. For each such \(p\) a first positive solution can be taken at \(j\le mX\). In particular the shifts for which either translate is eventually squarefree form a density-zero exceptional set.

## A common set of primes

Write \(Q=\sqrt X\), \(y=\log X/\log\log X\), \(K=\operatorname{lcm}(1,\ldots,\lfloor y\rfloor)=X^{o(1)}\), and \(D=\exp((\log X)^{1/3})\). By the [positive lower density of base-2 non-Wieferich primes](non-wieferich-density-fourth-digit.md), there are \(\gg Q/\log Q\) such primes in \([aQ,Q]\) for some fixed \(a>0\). Discard those with \(r_p=\operatorname{ord}_p(2)\le \sqrt Q/(\log Q)^2\): each divides \(\prod_{j\le\sqrt Q/(\log Q)^2}(2^j-1)\), so their number is \(o(Q/\log Q)\). Also discard those with \(\gcd(p-1,K)>D\). Brun–Titchmarsh bounds their number by
\[
 \ll (Q/\log Q)\sum_{d\mid K,\ d>D}\frac1{\phi(d)}
 \le (Q/\log Q)D^{-1/6}\prod_{\ell^a\parallel K}
 \left(1+\sum_{j=1}^a\frac{\ell^{j/6}}{\phi(\ell^j)}\right)
 =o(Q/\log Q).
\]
Indeed the logarithm of the product is \(O(y^{1/6})\). The remaining fixed set \(P\) has \(|P|\ge c_0Q/\log Q\) for an absolute \(c_0>0\), and its primes do not divide \(K\).

## Uniform concentration across all powers that might divide a modulus

For any \(b_0\bmod K\) and sign \(s\), write \(I_p(t)\) for membership of \(-(t+s)\) in \(2^{b_0}\langle2^K\rangle\bmod p\). It has mean \(\rho_p=r_p/(p\gcd(r_p,K))\ge Q^{-1/2-o(1)}\). Set \(J_p=I_p/\rho_p\) and \(g_p=J_p-1\). If \(I_p=1\), the exponent matches modulo \(r_p\) and \(K\); adding multiples of \(\operatorname{lcm}(r_p,K)\) runs over all lifts mod \(p^2\), because \(p\nmid K\) and \(\operatorname{ord}_{p^2}(2)=pr_p\). So \(p^2\) is an actual witness on the \(b_0\) progression.

For any \(V\subseteq P\), dual additive large sieve for the distinct \(Q^{-2}\)-separated frequencies \(h/p\), \(1\le h<p\), and Parseval give
\[
 \sum_{t\le X}\left|\sum_{p\in V}g_p(t)\right|^2
 \ll X\sum_{p\in V}(1/\rho_p-1).
\]
Apply it to \(V=P\) and to \(V=P_q=\{p\in P:p\equiv1\bmod q\}\) for all prime powers \(y<q\le Q\). Each \(p\) occurs in \(O(\log Q)\) of the latter sets. Thus the sum over \(t\) of the squared baseline error plus all squared errors \(A_q(t)=\sum_{p\in P_q}g_p(t)\) is \(XQ^{3/2+o(1)}\). With threshold \(Q\exp(-(\log Q)^{3/4})=Q^{1-o(1)}\) on the square root of this total error **at one \(t\)**, the exceptional count is at most \(XQ^{-1/2+o(1)}\). Union over the two signs and \(K=X^{o(1)}\) residues \(b_0\) still costs at most \(X^{3/4+o(1)}\).

## Removal of the prime powers of an arbitrary modulus

Fix any good \(t\), \(m\le\exp((\log X)^{1+\eta})\) and a representative \(b\) of any class mod \(m\). Use \(b_0=b\bmod K\). Discard primes \(p\mid m\), at weight cost \(O((\log m)Q^{1/2+o(1)})=o(Q/\log Q)\). For each prime \(\ell\mid m\) whose least power \(q_\ell>y\) divides \(m\), discard primes \(p\equiv1\bmod q_\ell\). Only powers \(q_\ell\le Q\) matter, and there are at most \(\log m/\log y\) of them. The sum of their removed \(J_p\)-weights is bounded above by
\[
 \sum_\ell |P_{q_\ell}|+
 \sqrt{\log m/\log y}\,Q\exp(-(\log Q)^{3/4}).
\]
The second term is \(o(Q/\log Q)\) uniformly, as is the part of the first from \(q_\ell>\sqrt Q\) using \(Q/q_\ell+1\). For the first part with \(q_\ell\le\sqrt Q\), Brun–Titchmarsh gives \(\ll (Q/\log Q)\sum_\ell1/\phi(q_\ell)\). Set \(z=(\log X)^{1+2\eta}\). For \(y<q_\ell\le z\), even summing all primes and higher prime powers in the interval gives at most \(\log(1+2\eta)+o(1)\) by prime Mertens; powers of exponent at least two contribute \(O(y^{-1/2})\) by geometric summation. For \(q_\ell>z\), its contribution is \(O(\log m/(z\log z))=o(1)\) since these powers are pairwise coprime divisors of \(m\). Choose \(\eta\) a sufficiently small fixed positive constant relative to \(c_0\). Then less than half the baseline \(J\)-weight is discarded.

Since \(J_p\le Q^{1/2+o(1)}\), at least \(Q^{1/2-o(1)}\) distinct actual witness primes survive. For each, \(\gcd(pr_p,m)\mid K\): \(p\nmid m\), and any common prime power of \(r_p,m\) is at most \(y\) by construction. The witness class mod \(pr_p\), compatible with \(b\bmod K\), is therefore compatible with \(b\bmod m\). CRT gives the desired infinite exponent progression, and a first positive solution no larger than \(\operatorname{lcm}(pr_p,m)\le mX\).

For \(m=1\) alone, a sharper bound on the exceptional count follows from [Erdős–Murty's typical-order estimate](https://www.impan.pl/shop/en/publication/transaction/download/product/83856): using the unweighted \(I_p\) in large sieve gives \(O(X^{3/4}\log X\exp(-c(\log X)^\delta))\) for some \(c,\delta>0\). The uniform argument above is what avoids a union over the far larger family of moduli.
