# Simultaneous lower envelopes on fixed dyadic prime-power rays

*AI-assisted proof note. These are exclusions of actual primitive divisors, including possible Wieferich square witnesses, below specified cutoffs. They do not rule out large isolated witnesses.*

Fix finitely many pairs \((r_i,C_i)\), where \(r_i\) is an odd prime and \(C_i\) is a fixed power of 2 with \(C_i\ge2\). A primitive prime \(p\) of the layer \(\Phi_{C_i r_i^j}(2)\) has \(\operatorname{ord}_p(2)=C_i r_i^j\), so
\[
                             p=1+C_i k r_i^j
                             \quad\text{for some }k\ge1.
\]
We give uniform large sets of actual \(j\) for which all candidates with small \(k\) are composite. All conclusions are simultaneous in the fixed list.

- In every sufficiently large dyad \(J\le j\le2J\), at least \(\gg J^{1-\varepsilon}\) indices in any fixed class \(j\bmod R\) exclude all \(k\le c_\varepsilon\log J\).
- For prime layer indices in any fixed **reduced** exponent class, infinitely many such prime \(j\) exclude all \(k\le c\sqrt{\log j\log\log j}\). Quantitatively, for every \(\varepsilon>0\), at least \(\gg X^{1/5-\varepsilon}\) prime \(j\le X\) in the prescribed class exclude all \(k\le c_\varepsilon\sqrt{\log X\log\log X}\).
- With the [checked Dedekind ERH input](https://math.mit.edu/~drew/erh/) for Dirichlet \(L\)-functions, the prime-index conclusion holds in every sufficiently large dyad on \(\gg_\varepsilon J^{1-\varepsilon}/\log J\) prime indices, with \(k\le c_\varepsilon\sqrt{\log J\log\log J}\).

Thus the cutoff on primitive prime size is respectively of order \(r_i^j\log j\) or \(r_i^j\sqrt{\log j\log\log j}\), with constants depending on the fixed data. The word primitive concerns the full rank \(C_i r_i^j\), not inherited smaller layers.

## Negative-index screening and a shared small-factor sieve

For \(1\le k\le K\), pick a prime \(q_{i,k}\ne r_i\) dividing \(r_i^M+C_i k\). If
\[
                         j\equiv -M\pmod{\operatorname{ord}_{q_{i,k}}r_i},
\]
then \(q_{i,k}\mid 1+C_i k r_i^j\). For \(j\) large enough compared with \(\log(\max q_{i,k})\), the latter is strictly larger than its divisor, hence composite. We now choose \(M\) and control the least common multiple \(L\) of all the orders.

A useful uniform preliminary sieve works for any \(M\). Set \(z=K^{1/4}\). For each pair \(i\), the values \(r_i^M+C_i k\) with prime \(q\le z\) not dividing \(C_i r_i\) vanish on one class of \(k\bmod q\). A standard upper-bound large sieve gives \(O_i(K/\log K)\) indices \(k\) avoiding all these classes, uniformly in the offset \(r_i^M\). Indeed the numerator is \(K+z^2\) and the sieve denominator is at least
\(\sum_{d\le z,\ (d,C_i r_i)=1}\mu^2(d)/\varphi(d)\gg_i\log z\)
by partial summation of the squarefree counting bound. The primes found at this preliminary step have orders dividing the universal \(\operatorname{lcm}(1,\ldots,\lfloor z\rfloor)\), with logarithm \(O(z)\). Thus only the \(O(K/\log K)\) unsieved classes for each of the fixed pairs need be charged individually.

## General layer indices, including different fixed rays

Choose the least \(M\) in the class opposite the prescribed \(j\bmod R\) such that \(r_i^M>C_iK\) for all \(i\). Then \(M=O(\log K)\) and \(r_i^M+C_i k\) is strictly between successive powers of \(r_i\). A non-\(r_i\) prime factor therefore always exists. For every unsieved \(k\) charge its chosen factor at most \(\log(r_i^M+C_i k)=O(\log K)\). The preliminary sieve gives
\[
                              \log L=O(K)
\]
for the whole fixed list, even when the \(r_i\) differ. Impose \(j\equiv-M\bmod\operatorname{lcm}(L,R)\). Taking \(K=c_\varepsilon\log J\) gives a progression of modulus at most \(J^{\varepsilon/2}\) for all sufficiently large \(J\), with the constants adjusted for the fixed \(R\). Its count in the dyad proves the first claim. The key point is that one does not pay for all integers up to the largest possible selected prime across the different rays.

## Prime layer indices

Now require the designated exponent class \(b\bmod R\) to be reduced. Choose \(M\) itself prime, congruent to \(-b\bmod R\), such that \(M>\max_i(r_i+C_iK)\) and \(M=O(K)\). This is possible by the prime number theorem in the fixed progression. We need \(M\nmid\operatorname{ord}_{q_{i,k}}r_i\) or the negative-index progression would no longer be reduced.

For each unsieved \(k\), write \(v=v_{r_i}(k)<M\). Fermat's congruence gives \(r_i^M+C_i k\equiv r_i+C_i k\bmod M\), and
\[
        1\le r_i^v\le k<r_i+C_i k<M,\qquad
        v_{r_i}(r_i^M+C_i k)=v.
\]
If every prime other than \(r_i\) dividing \(r_i^M+C_i k\) were 1 modulo \(M\), their product with multiplicities would make the entire residue \(r_i^v\bmod M\), a contradiction. Thus one can pick a prime \(q\ne r_i\) with \(q\not\equiv1\bmod M\). Its order is coprime to \(M\). At the preliminary sieve step \(q\le z<M\) is automatically eligible. Each unsieved prime costs \(O(K)\) on the log scale, so the combined result is
\[
        \gcd(M,L)=1,\qquad \log L=O(K^2/\log K).
\]
The progression \(-M\bmod D\), \(D=\operatorname{lcm}(L,R)\), is reduced.

For the quantitative count through \(X\), fix a small \(\eta>0\). Choose \(K=c_\eta\sqrt{\log X\log\log X}\) so that \(D\le X^\eta\). Choose one auxiliary prime \(T\asymp X^{1/5-2\eta}>D\), and for each nonzero class modulo \(T\), use CRT to combine it with \(j\equiv-M\bmod D\). By [Xylouris's Linnik bound](https://www.mathnet.ru/eng/cheb681), each class supplies a prime \(j\ll(DT)^5<X\) for large \(X\). They are distinct. Discard the \(O(K)\) primes too small for the selected divisors \(q_{i,k}\) to be proper divisors; all selected \(q_{i,k}\le\exp(O(K))\), so every \(j\) above a suitable constant multiple of \(K\) suffices. This leaves \(\gg X^{1/5-2\eta}\) good prime indices. Take \(\eta\) sufficiently small relative to \(\varepsilon\).

For the conditional dyadic count, choose \(K=c_\eta\sqrt{\log J\log\log J}\) so that \(D\le J^\eta\) and apply the Dirichlet-GRH weighted prime count directly in its one reduced class. The main term \(J/\varphi(D)\) dominates the square-root error for fixed \(\eta<1/2\); then use \(\eta\le\varepsilon\).


## Why larger squares remain

A genuine primitive Wieferich witness at a layer \(j\) costs only one prime \(p\ge C_i r_i^j+1\); choosing one per layer in a finite list uses \(O(\log Y)\) primes through \(Y\). No global density-one theorem about non-Wieferich primes would preclude such a pattern. More precisely, a model that preserves every order modulo \(p\), and any finite set of actual higher \(p\)-adic coordinates, can assign principal lift depth exactly two at one genuine primitive prime for each sufficiently high layer. Bang–Zsigmondy supplies the primitive primes, and different ranks use distinct primes (overlaps of ranks from duplicate rays can be merged). Replacing \(2\) at that coordinate by its Teichmüller lift plus \(p^2\) does the job without changing the residue modulo \(p\). All weighted reciprocal costs \(\sum(\log p)^a/p\) of these changes can be made arbitrarily small for any fixed \(a\). This is a limitation of rank-only and global-density arguments, not a construction for the actual integer base.
