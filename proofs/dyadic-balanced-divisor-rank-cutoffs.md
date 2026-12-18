# Simultaneous rank cutoffs on balanced dyadic exponent products

*AI-assisted proof note for Erdős #1102. This rules out small actual prime factors and ordinary squares on the stated rows. It does not screen arbitrary Wieferich witnesses.*

Let \(X\) tend to infinity, let \(\mathcal P_X\) be the odd primes in \((X,2X]\), and form products \(n=q_1\cdots q_t\) of distinct primes from this one interval. The family under discussion is precisely this balanced box, not the set of all \(t\)-almost primes up to a numerical bound.

- For each fixed \(t\ge1\) there is an effective \(c_t>0\) such that a positive proportion of these products have the following property: for every divisor \(d>1\) of \(n\), no prime \(p\equiv1\pmod d\) satisfies \(p\le c_t d\log d\).
- More generally, fix \(0<\eta<1/2\). For a sufficiently small constant \(b_\eta>0\), uniformly for integers \(1\le t\le b_\eta\log_2 X/\log_3 X\), a proportion tending to one of the products have no prime \(p\equiv1\pmod d\) with \(p\le d(\log d)^{1-2\eta}\), simultaneously for every \(d>1\) dividing \(n\). The positive-proportion and density-one statements survive deletion of every exponent prime whose base-two order is a power of two.

Here and below \(\log_j\) denotes the \(j\)-fold iterated natural logarithm. Since an actual primitive factor of odd rank \(d\) in any dyadic color has order \(2^e d\), it necessarily satisfies \(p\equiv1\pmod d\). Thus both bounds apply simultaneously to **all** plus colors and the odd-order minus color, without a bound on the color index. No application of GRH is needed.

## 1. The product-box sieve

Fix \(s\in[1,t]\) and an integer \(h\ge1\). Count ordered \(s\)-tuples \(q_i\in\mathcal P_X\) for which \(1+h\prod_{i=1}^s q_i\) is prime. To obtain an upper bound, sieve all integers in the box \((X,2X]^s\) against
\[
  \left(\prod_{i=1}^s q_i\right)\left(1+h\prod_{i=1}^s q_i\right).
\]
For odd \(\ell\) the local proportion \(g_\ell\) of forbidden classes is given exactly by
\[
  1-g_\ell =
      \begin{cases}
       (1-1/\ell)^{s-1}(1-2/\ell),&\ell\nmid h,\\
       (1-1/\ell)^s,&\ell\mid h.
      \end{cases}
\]
Indeed all coordinates must first be nonzero. If \(\ell\nmid h\), precisely \((\ell-1)^{s-1}\) of the resulting tuples have the prescribed nonzero product. We omit the prime 2. In particular \(g_\ell\le(s+1)/\ell\).

Take \(z=X^{1/10}\) and write \(G(z)\) for the standard Selberg denominator
\[
   G(z)=\sum_{\substack{j\le z\ j\text{ odd, squarefree}}}
              \prod_{\ell\mid j}\frac{g_\ell}{1-g_\ell}.
\]
Put \(y=z^{1/(4(s+1))}\). In the Euler product restricted to odd primes at most \(y\), the weights correspond to independent Bernoulli selections with probabilities \(g_\ell\). The mean logarithm of the selected product is at most
\[
 (s+1)\sum_{\ell\le y}\frac{\log\ell}{\ell}\le 2(s+1)\log y = \tfrac12\log z
\]
for all sufficiently large \(X\), uniformly in the stated range of \(s\). Consequently at least half the Euler product lies in \(j\le z\). At each odd \(\ell\nmid h\) the reciprocal local factor is at least \((1-1/\ell)^{-(s+1)}\); at \(\ell\mid h\) it is that quantity multiplied by \(1-1/\ell\). Mertens' product bound therefore gives
\[
   G(z)\gg \left(\frac{c\log X}{s+1}\right)^{s+1}
                    \frac{\varphi(h)}h
\]
with an absolute \(c>0\).

For an odd squarefree modulus \(j\le z^2\) the number of forbidden residue classes is at most \((s+1)^{\omega(j)}j^{s-1}\). The count in each Cartesian residue class differs from \((X/j)^s\) by \(O(s(X/j)^{s-1})\), since \(sj/X=o(1)\) uniformly. Thus the remainder is \(O(s(s+1)^{\omega(j)}X^{s-1})\). The usual Selberg coefficients have absolute values at most one; there are at most \(3^{\omega(j)}\) coefficient pairs with least common multiple \(j\). The total remainder is bounded by
\[
  O\left(sX^{s-1}z^2(C\log z)^{3(s+1)}\right)=X^{s-4/5+o(1)}
\]
in the stated growing range. Here one can use \(\sum_{j\le Z}M^{\omega(j)}\le Z(C\log Z)^M\), by expanding \(M^{\omega(j)}=\sum_{d\mid j}\mu^2(d)(M-1)^{\omega(d)}\). All counted prime coordinates and prime product values exceed the sieve level. We conclude that for each \(h\) the number of counted tuples is at most
\[
  \frac{X^s}{(\log X)^{s+1}}
               (C(s+1))^{s+1}\frac h{\varphi(h)} + X^{s-4/5+o(1)}.
\]
This uses only the elementary upper-bound Selberg sieve and Mertens' theorem.

## 2. Every divisor rank of the same exponent

Write \(P_X=|\mathcal P_X|\sim X/\log X\). In the full \(t\)-dimensional box, impose the previous exclusion for each nonempty subset of coordinate positions and every \(1\le h\le H\). The unfixed coordinates contribute at most \(P_X^{t-s}\). Since \(\sum_{h\le H}h/\varphi(h)\ll H\) by its convergent divisor expansion, the relative fraction of bad tuples is
\[
 \ll \frac{H}{\log X} 2^t(C(t+1))^{t+1} + X^{-4/5+o(1)}.
\]
The error is uniform here; summing over the indicated polylogarithmic \(H\) and over the subsets does not change it beyond \(X^{o(1)}\).

For fixed \(t\) choose \(H=c_t'\log X\) sufficiently small to leave a positive fraction. Alternatively \(H=\log X/f(X)\), with any \(f(X)\to\infty\), gives density one at that companion cutoff. Since \(\log d\le t\log(2X)\), this proves the claim with \(c_t=c_t'/(2t)\). For growing \(t\) take \(H=(\log X)^{1-\eta}\). The factor \(2^t(C(t+1))^{t+1}\) is at most \((\log X)^{\eta/2}\) if \(b_\eta\) is small enough, and \(d(\log d)^{1-2\eta}\le dH\) eventually. A contact prime in either range would have \(h=(p-1)/d\le H\) and be caught by the sieve. Tuples with repetitions have relative size \(O(t^2/P_X)=o(1)\), and each remaining product is counted exactly \(t!\) times, so the fractions transfer to distinct exponents.

## 3. Ordinary squares and the seed caveat

Remove from \(\mathcal P_X\) every prime \(q\) for which \(\operatorname{ord}_q(2)\) is a power of two. There are \(O(\sqrt X)\) such primes in the interval: those of order at most \(\sqrt X\) divide the product of \(2^{2^j}-1\) over \(2^j\le\sqrt X\), whose logarithm is \(O(\sqrt X)\); the others belong to the single residue class 1 modulo the smallest power of two exceeding \(\sqrt X\). The loss in the tuple box is \(O(t\sqrt X/P_X)=o(1)\). This deletion prevents exponent primes from increasing the depth of a fixed seed divisor by LTE, uniformly over colors.

For an exponent prime \(q_j\) to own an ordinary square at some rank \(d>1\), one would need \(d\mid(q_j-1)\). A rank here is a product of other exponent primes; two of them already exceed \(q_j-1\). A single such prime \(q_i\) in \((X,2X]\) cannot divide \(q_j-1\) either: the quotient would be one, making \(q_j\) even. Finally an ordinary square owner must divide the exponent by the standard order-lifting formula. Hence no ordinary squares occur, except for any squares already present intrinsically in the seed. In every color with squarefree seed, all remaining squared primes are genuine Wieferich primes of odd rank dividing \(n\), and the nontrivial ranks obey the proven cutoffs. The argument does not assert the squarefree status of unverified seeds or clear larger Wieferich primes.

For comparison, [the earlier supported and almost-prime cutoff](dyadic-kummer-selberg-primitive-factor-cutoffs.md) stages primes in separated size ranges to obtain full Landau order and, with stronger analytic inputs, polynomial cutoffs. Here the relevant novelty is the simultaneous cutoff in boxes where **every factor is comparably large**, including growing \(t\), by a direct \(s\)-dimensional product sieve. Neither construction proves fixed-shift squarefree infinitude.
