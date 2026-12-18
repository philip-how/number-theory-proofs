# Square witnesses in exponent progressions with moduli as large as \(\exp(X^\beta)\)

*AI-assisted proof note. The exceptional set concerns the shift \(t\). The result does not give squarefree infinitude for a fixed shift.*

For any \(\epsilon>0\) there is a fixed \(\beta_0>0\) such that, outside \(O_\epsilon(X^{3/4+\epsilon})\) integers \(t\) in any interval of length \(X\), the following holds simultaneously for \(s=\pm1\): for **every** \(m\le\exp(X^{\beta_0})\) and every residue class \(b\bmod m\), at least \(X^{1/4-\epsilon}\) distinct base-2 non-Wieferich primes \(p\le\sqrt X\) each produce infinitely many exponents \(j\equiv b\bmod m\) with
\[
                               p^2\mid 2^j+t+s .
\]
Each such prime has a first positive witness at \(j\le mX\). The bound is uniform in the interval's starting point. In particular the eventually squarefree shifts have zero upper Banach density, with a power-saving bound in every interval of shifts. This does not rule out all such shifts.

## Partition by the small-prime-power part of the order

Use any fixed certified \(0<\delta\le1/4\) for the lower relative natural density of base-2 non-Wieferich primes, for example the [determinant density theorem](non-wieferich-density-optimized-fourth-digit.md). Put \(Q=\sqrt X\), \(\kappa=\min(\epsilon/12,1/100)\), \(\lambda=\min(\epsilon/8,1/100)\), \(\beta=\delta\kappa/8\), \(\beta_0=\beta/2\), \(z=X^\beta\), \(D=X^\kappa\), and \(K=\operatorname{lcm}(1,\ldots,\lfloor z\rfloor)\). The actual size of \(K\) will not enter the large sieve.

Keep non-Wieferich primes \(p\in[(\delta/4)Q,Q]\) with \(r_p=\operatorname{ord}_p(2)\ge\sqrt Q/(\log Q)^2\). Only \(o(Q/\log Q)\) primes in this interval can have lower order, by counting the prime divisors of \(\prod_{j\le\sqrt Q/(\log Q)^2}(2^j-1)\). Let \(d_p=\gcd(r_p,K)\) and discard primes with \(d_p>D\). Indeed
\[
 \sum_{p\le Q}\log\gcd(p-1,K)
 \le\sum_{\ell^j\le z}\log\ell\,\pi(Q;\ell^j,1)
 \le (3+o(1))\frac Q{\log Q}\log z .
\]
The second step is Brun–Titchmarsh (\(z\ll\sqrt Q\)); the sum of \(\log\ell/\varphi(\ell^j)\) through \(z\) is \(\log z+O(1)\) by prime Mertens, since the higher powers and the \(\ell\)-to-\(\ell-1\) correction cost \(O(1)\). As \(d_p\mid\gcd(p-1,K)\), Markov's inequality discards at most \((3\delta/8+o(1))Q/\log Q\) primes. The remaining fixed set \(P\) has \(\gg Q/\log Q\) elements. Partition it as \(P_d\) by \(d_p=d\), \(d\le D\). All its \(p\) exceed \(z\), so \(\gcd(pr_p,K)=d_p\).

## A single large-sieve bound for all relevant frequencies

For each cell \(d\), residue \(b_0\bmod d\) and sign \(s\), let \(I_p(t)\) for \(p\in P_d\) indicate that \(-(t+s)\) is in the coset \(2^{b_0}\langle2^K\rangle\bmod p\). Its mean is \(\rho_p=r_p/(pd)\). Put \(J_p=I_p/\rho_p\), \(g_p=J_p-1\). A positive \(I_p\) gives a compatible exponent class mod \(r_p\) and \(K\); increasing the exponent by multiples of \(\operatorname{lcm}(r_p,K)\) traverses the \(p\) lifts, because \(\operatorname{ord}_{p^2}(2)=pr_p\) and \(p\nmid K\). Consequently there is a class mod \(pr_p\) giving square witnesses and compatible with \(b_0\bmod d\).

For an arbitrary subset \(V\subseteq P_d\), the dual additive large sieve on the distinct frequencies \(h/p\), \(1\le h<p\), spaced by at least \(Q^{-2}\), gives
\[
 \sum_{t\text{ in interval}}\Big|\sum_{p\in V}g_p(t)\Big|^2
 \ll X\sum_{p\in V} (1/\rho_p-1)
\]
by Parseval. Use tests \(V=P_d\) and \(V=\{p\in P_d:p\equiv1\bmod q\}\) for each prime power \(z<q\le Q\). For a given \(t\), let \(E(t)\) sum the squared errors across all tests, both signs, every \(d\le D\), and \(b_0\bmod d\). A prime \(p\) appears in \(d_p\) choices of \(b_0\) and in only \(O(\log Q)\) prime-power tests, while \(1/\rho_p\le d_p\sqrt Q(\log Q)^2\). Therefore
\[
 \sum_t E(t)\ll X Q^{3/2}D^2(\log Q)^{O(1)}
              =X^{7/4+2\kappa+o(1)} .
\]
In particular, except for \(X^{3/4+3\kappa+\beta_0+2\lambda+o(1)}=O_\epsilon(X^{3/4+\epsilon})\) shifts, we have \(\sqrt{E(t)}\le X^{1/2-(\kappa+\beta_0)/2-\lambda}\).

## One sift works for an arbitrary modulus

Fix any good shift, any \(m\le\exp(X^{\beta_0})\), and any integer representative \(b\). In each \(d\)-cell select \(b_0=b\bmod d\). Discard \(p\mid m\). For each prime \(\ell\mid m\) whose least power \(q_\ell>z\) divides \(m\), discard the primes with \(p\equiv1\bmod q_\ell\). Ignore \(q_\ell>Q\), and denote the number of remaining tests by \(L\le\log m/\log z\). The difference between the baseline \(J\)-weight and \(|P|\), and all errors in the selected loss tests combined in absolute value, are at most \(\sqrt{D(1+L)}\sqrt{E(t)}=O(X^{1/2-\lambda})\). This uses Cauchy–Schwarz only over the selected entries of the common squared-error bound. It avoids a union over \(m\), \(b\), or \(K\).

The mean \(q_\ell\)-losses with \(z<q_\ell\le\sqrt Q\) sum to \(O((Q/\log Q)L/z)=o(Q/\log Q)\) by Brun–Titchmarsh; the larger powers cost only \(O(L\sqrt Q)=o(Q/\log Q)\). The \(p\mid m\) loss is at most \(O(\log m)\max 1/\rho_p=X^{\beta_0+1/4+\kappa+o(1)}=o(Q/\log Q)\). Thus \(\gg Q/\log Q\) witness weight survives, carried by at least \(X^{1/4-\kappa-o(1)}\) distinct primes. For each, \(\gcd(pr_p,m)\mid d_p\): \(p\nmid m\), and every prime power common to \(r_p,m\) is at most \(z\), since otherwise the least power exceeding \(z\) would have triggered a discard. The square-hit class mod \(pr_p\) compatible with \(b_0\bmod d_p\) is compatible with \(b\bmod m\); CRT gives infinitely many hits and its first positive representative is at most \(\operatorname{lcm}(pr_p,m)\le mX\).

The same result holds uniformly with \(t=t_0+h u\) for \(1\le u\le X\), any integer \(t_0\), and any nonzero integer step \(|h|\le\exp(X^{1/2-\eta})\) for fixed \(\eta>0\). Before partitioning, discard \(p\mid h\), at cost \(O(\log|h|/\log Q)=o(Q/\log Q)\). The frequencies \(h k/p\) just permute the distinct nonzero fractions with denominator \(p\), so the same spacing and proof apply.

For fixed \(m\), a different use of the unweighted \(I_p\), together with [Erdős–Murty's stronger typical-order bound](https://www.impan.pl/shop/en/publication/transaction/download/product/83856), gives the smaller exceptional count \(O_m(X^{3/4}\log X\exp(-c(\log X)^\gamma))\) for some absolute \(c,\gamma>0\). Use \(K=m\) for a single class, ignore \(p\mid m\), and apply the same large sieve with variance \(\le\sum_p\rho_p\) rather than \(\sum_p1/\rho_p\); union over the fixed \(m\) residues and both signs.


## A certified lower density of bad exponents

In every progression of the theorem the nonsquarefree terms have relative lower natural density \(\gg X^{-1/2-\kappa}/\log X\). To see this, join two surviving primes \(p,q\) if \(p\mid r_q\) or \(q\mid r_p\). Because all are in \([(\delta/4)Q,Q]\) and \(r_p\mid p-1\), this graph has bounded degree: a larger neighbor is \(kp+1\) with bounded \(k\), and there is at most one smaller prime divisor of \(p-1\) from this interval for large \(Q\). A color class has no joins and retains a constant fraction of the surviving \(J\)-weight.

In \(j=b+m n\), the witness from \(p\) in that class specifies one residue modulo \(p r_p/g_p\), where \(g_p=\gcd(r_p,m)\) (this \(g_p\) is a gcd, not the earlier centered function). Condition on \(n\bmod\operatorname{lcm}_p(r_p/g_p)\). For the primes whose tame residues match, the remaining congruences modulo the distinct \(p\)'s are independent, since no such \(p\) divides the common tame modulus. The sum of their conditional probabilities is at most \(\sum_{p\asymp Q}1/p=O(1/\log Q)\), so their conditional union has probability at least a constant times that sum. Average over the tame modulus to get relative density \(\gg\sum_p g_p/(p r_p)\). The contribution of a selected witness is at least \(J_p/(p^2d_p)=1/(p r_p)\); summing its weight gives \(\gg1/(D Q\log Q)\). These congruences themselves define a periodic subset, so no existence of a density for all nonsquarefree exponents is assumed.
