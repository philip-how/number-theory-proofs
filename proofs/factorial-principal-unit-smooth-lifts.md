# Small smooth perturbations realize factorial lifts independently

*December 2026. AI-assisted proof note; no priority claim.*

Let \(p_1,\ldots,p_r>n\) be pairwise distinct primes, \(e_i\ge2\), and \(Q=\prod_i p_i^{e_i}\). Suppose \(u_i\) is a residue modulo \(p_i^{e_i}\) with \(u_i\equiv n!\pmod {p_i}\). We can realize **all** the prescribed lifts by the same \(n\)-smooth integer multiple \(A=n!R\), with \(A\equiv u_i\pmod {p_i^{e_i}}\) and a small multiplier \(R\):

- If \(Q\le n^K\) for fixed \(K\), then \(\log R=O_K(\log n)\).
- Write \(L=\log n\) and \(\ell=\log\log n\). For any fixed \(0\le\gamma<1\), if
\[
 \log Q\le\left(1+\frac{\gamma}{\ell}\right)\frac{L^2}{\ell},
\]
then uniformly in \(Q\) and the targets, there is a multiplier with
\[
 \log R\le n\exp\!\left[-(1-\gamma+o(1))L/\ell\right]=o(n).
\]

Here \(n\)-smooth means every prime factor is at most \(n\). In both cases \(R\) may additionally be taken to be an integer \(M\)-th power for any fixed positive integer \(M\); the asserted bounds continue to hold. Thus the sum of the weighted differences between the prime valuations of \(A\) and \(n!\) is exactly \(\log R\), and all those differences can be made divisible by \(M\).

## A bounded product argument in the unit group

Put \(G=(\mathbb Z/Q\mathbb Z)^\times\) and let \(H\) be the kernel of reduction to \((\mathbb Z/\operatorname{rad}(Q)\mathbb Z)^\times\), where \(\operatorname{rad}(Q)=\prod_i p_i\). By the Chinese remainder theorem, the targets \(u_i(n!)^{-1}\) define a member \(h\) of \(H\). All prime factors of \(|H|\) are among the \(p_i\).

Let \(S\subset G\) be the residues of the \(n\)-smooth positive integers at most \(Q\). These integers are all units and give distinct residues. The identity is in \(S\), and its density \(d=|S|/|G|\) is at least \(\Psi(Q,n)/Q\), where \(\Psi(x,y)\) counts the \(y\)-smooth positive integers up to \(x\).

For a positive integer \(k\), let \(J\) be the stabilizer of the product set \(S^k\). Iterating [Kneser's theorem](https://arxiv.org/abs/1303.3539) in \(G/J\) gives
\[
 |S^k|\ \ge\ k|S|-(k-1)|J|.
\]
Indeed the image of the final product set is aperiodic, and any stabilizer of a prefix also stabilizes the final product. Thus each stage in the quotient satisfies the aperiodic Kneser bound. Multiplying by \(|J|\) gives the displayed estimate.

Take \(k=\lceil2/d\rceil+1\). If \(|J|\le|S|/2\), the bound exceeds \(|G|\). Therefore \([G:J]<2/d\). Provided \(2/d<\min_i p_i\), the image of \(H\) in \(G/J\) has order one: its order divides both \(|H|\) and \([G:J]\). Hence \(H\subseteq J\subseteq S^k\), the second inclusion following from \(1\in S^k\). We obtain \(h\) as a product of \(k\) members of \(S\). Multiplying their positive integer representatives gives the required \(n\)-smooth \(R\le Q^k\). To require an \(M\)-th power, first do this for the unique \(M\)-th root of \(h\) in \(H\), then take the \(M\)-th power of the integer product. For large \(n\), \(M\) is coprime to \(|H|\), so the root exists.

## Sizes

At fixed \(K\), the smooth-number density is bounded away from zero, and \(k=O_K(1)\), giving the first bound. For the growing range use [Hildebrand's uniform smooth-number estimate](https://doi.org/10.1016/0022-314X(86)90013-2),
\[
 \Psi(Q,n)/Q=(1+o(1))\,\rho(u),\qquad
 u=\frac{\log Q}{L},
\]
where \(\rho\) is the Dickman function. Its uniformity condition \(n\ge\exp((\log\log Q)^{5/3+\epsilon})\) holds throughout the specified range for, say, \(\epsilon=1/3\). The [de Bruijn estimate, in the form of Corollary 2.3 here](https://jtnb.centre-mersenne.org/item/10.5802/jtnb.101.pdf), gives
\[
 \log\rho(u)=-u\left(\log u+\log\log u-1+
                        O\left(\frac{\log\log u}{\log u}\right)\right).
\]
Since \(\rho\) decreases, it suffices to evaluate this at \(u=(1+\gamma/\ell)L/\ell\). There the bracket is \(\ell-1+o(1)\), so
\[
 d\ \ge\ n^{-1}\exp\bigl((1-\gamma+o(1))L/\ell\bigr).
\]
In particular \(2/d<n<\min_i p_i\), and \(k\log Q\le n\exp(-(1-\gamma+o(1))L/\ell)\); the factor \(\log Q\) and any fixed \(M\) are absorbed by the \(o(1)\).

## Consequence for squared prime factors

Suppose \(p_i\mid n!+c_i\) at the selected primes. Given any positive depths \(h_i\), choose \(e_i=h_i+1\) and \(u_i=-c_i+p_i^{h_i}\pmod {p_i^{e_i}}\). Whenever the product bound on \(Q\) holds, the same smooth integer \(A\) has \(v_{p_i}(A+c_i)=h_i\) simultaneously. Taking \(h_i=1\) removes a squared divisor and taking \(h_i\ge2\) creates one, without changing the first residue at any selected prime. In particular, with \(p_i\in(n,2n]\), the growing range permits arbitrary first lifts modulo \(p_i^2\) at \((1/2-o(1))L/\ell\) selected primes. No claim is made that this many primes are tame hits for a specified shift.

This is a limitation of arguments based only on smoothness, a close logarithmic height, weighted valuation proximity, and the first residues. It makes no assertion about which lifts are actually attained by \(n!\) itself and does not settle Erdős #1102.
