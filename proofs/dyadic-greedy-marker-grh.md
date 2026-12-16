# Sharp-scale ordinary-square-free dyadic support, assuming Dedekind GRH

Assume GRH for the Dedekind zeta functions of the number fields used below. There is one set \(S\) of odd primes of prime density one such that
\[
 \#\{n\le X:n\text{ is supported on }S\}
                  \asymp \frac{X}{\log\log X},
\]
and for every \(S\)-supported \(n\), **no prime in \(S\)** divides \(2^{2n}-1\). In particular neither sign \(2^n\pm1\) has an ordinary prime-square witness on this semigroup. This matches the scale of the [unconditional hereditary ceiling](dyadic-all-squarefree-semigroup-ceiling.md), but it does **not** rule out exact-order Wieferich square witnesses.

## 1. A greedy marker set

As in the [moving-marker sieve](dyadic-moving-marker-selberg.md), let \(K_q=\mathbb Q(\zeta_q,2^{1/q})\) for odd prime \(q\). Say \(q\) marks \(p\) if \(p\equiv1\bmod q\) and \(p\) does not split completely in \(K_q\). In that case \(q\mid\operatorname{ord}_p(2)\).

Fix a small \(\varepsilon>0\). In ascending order of odd primes \(p\), put \(p\) into \(Q\) if it has no marker \(q\in Q\) with \(q\le p^\varepsilon\), and into \(S\) otherwise. The test only involves smaller primes, so this defines both sets. For \(n\) supported on \(S\) and any \(p\in S\), some \(q\in Q\) divides \(\operatorname{ord}_p(2)\) but not \(2n\). Thus the order cannot divide \(2n\). An ordinary square witness would need \(p\mid n\), hence \(p\in S\), and is impossible.

Put \(J(X)=\sum_{q\le X,\ q\in Q}1/q\), \(U=\log\log X\), and \(H(U)=e^{J(X)}\). The proof of the [hereditary ceiling](dyadic-all-squarefree-semigroup-ceiling.md#harmonic-mass-on-good-scales) already gives \(H(U)\gg U\) for this particular \(Q\). Indeed its only arithmetic input is that a prime of one fixed mod-8 class with no \(Q\)-prime divisor of \(p-1\) must belong to \(Q\) (there it is enough to require the odd part squarefree). Here this is immediate from the greedy rule: such a prime has no marker in \(Q\).

## 2. Uniform control of the greedy increments

Take \(p\in(x/2,x]\), put \(u=\log\log x\), \(L=u^3\), and \(y=(x/2)^\varepsilon\). Every prime in this band that enters \(Q\) has no marker among \(q\in Q\) up to \(y\). We count such primes by conditioning first on the absence of small markers and then on the absence of large congruences, allowing for the split exceptions.

Let \(E\) be the compositum of the \(K_q\) for \(q\in Q,\ q\le L\). For \(M=\prod_{q\in Q,\ q\le L}q\), it is \(K_M=\mathbb Q(\zeta_M,2^{1/M})\): Bézout gives the radical generator and Eisenstein at any prime over the unramified prime 2 gives degree \(M\varphi(M)\). Thus its Galois group is the direct product of the individual groups. The conjugacy-invariant condition \(C\) of having no small marker has density
\[
           D_E=\prod_{\substack{q\in Q\\q\le L}}(1-1/q).
\]
The degree and the logarithm of the discriminant of \(E\) are \(\exp(O(L))=x^{o(1)}\), by the discriminant bounds in the moving-marker argument. The condition and these bounds are fixed before considering \(p\) in the band.

For a squarefree \(d\) composed of \(q\in Q\cap(L,y]\), use \(E\mathbb Q(\zeta_d)\). The two fields are linearly disjoint: their finite ramification supports are disjoint, so their intersection is unramified at every finite prime and hence is \(\mathbb Q\). Thus the combined condition \(C\) and \(p\equiv1\bmod d\) has density \(D_E/\varphi(d)\). For \(d\le x^b\) with a small fixed \(b>0\), the degree \(n\) of this compositum is at most \(x^{b+o(1)}\), and \(\log|\Delta|\ll n\log x\) by the tower/compositum discriminant bound. Under the assumed GRH, [Lagarias–Odlyzko, Theorem 1.1](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf#page=4) gives a per-class error \(O(\sqrt{x}(\log|\Delta|+n\log x))\). Summing at most \(n\) classes, then all index errors \(d\le x^b\), is \(O(x^{1/2+3b+o(1)})\), negligible for fixed \(b<1/6\).

Apply the dimension-one upper fundamental lemma with level \(x^b\), taking \(\varepsilon\) small enough relative to \(b\). For \(p\) satisfying \(C\), the count also avoiding \(p\equiv1\bmod q\) for all \(q\in Q\cap(L,y]\) is
\[
 \ll \frac{x}{\log x}\,
       D_E\prod_{\substack{q\in Q\\ L<q\le y}}\left(1-\frac1{q-1}\right)
       +O(x^{1/2+3b+o(1)})
 \ll \frac{x}{\log x}e^{-J(y)}+O(x^{1/2+3b+o(1)}).
\]
The local densities \(1/(q-1)\) satisfy the sieve dimension condition by Mertens. See [Ford's sieve notes](https://ford126.web.illinois.edu/sieve2023.pdf) for a standard formulation. If a prime has no marker but fails the large-congruence avoidance, it must split completely in at least one \(K_q\) for \(L<q\le y\). Applying the same GRH Chebotarev estimate to the identity class in \(K_q\) bounds this union by
\[
 \ll \frac{x}{\log x}\sum_{q>L}\frac1{q(q-1)}
          + O(x^{1/2+\varepsilon}\log x+x^{3\varepsilon}\log x)
 \ll \frac{x}{L\log x}+o\!\left(\frac{x}{L\log x}\right).
\]
The two error terms follow from \(\log|\Delta_{K_q}|/[K_q:\mathbb Q]\ll\log q\) and the form of the identity-class error; choose \(\varepsilon<1/6\). Finally \(J(x)-J(y)=O_\varepsilon(1)\) by prime Mertens. Therefore the proportion of the band entering \(Q\) is
\[
               \ll e^{-J(x)}+u^{-3}.
\tag{1}
\]

## 3. Growth and the size of the semigroup

For dyadic endpoints \(x_j=2^j\), the increments of \(u_j=\log\log x_j\) satisfy \(\Delta u_j\asymp1/\log x_j\). Equation (1), weighted by \(1/p\), yields
\[
 \Delta J(x_j)\ll(H(u_j)^{-1}+u_j^{-3})\Delta u_j.
\]
Since \(H(u_j)-H(u_{j-1})=H(u_j)(1-e^{-\Delta J})\le H(u_j)\Delta J\), this gives a linear discrete Grönwall inequality with a summable coefficient \(O(u_j^{-3}\Delta u_j)\). More explicitly, for large \(j\) move that multiple of \(H(u_j)\) to the left; the resulting multiplicative factors have bounded product, while the additive terms sum to \(O(u_j)\). Hence \(H(u)\ll u\), and the lower bound from Section 1 shows \(H(u)\asymp u\). By (1), \(Q\) has prime density zero.

Finally [Wirsing's mean-value theorem](https://doi.org/10.1007/BF01351892) applied to the multiplicative indicator of the \(S\)-supported integers gives an asymptotic of the form
\[
 c_S\frac{X}{\log X}\prod_{\substack{p\le X\\p\in S}}(1-1/p)^{-1}
       \asymp X e^{-J(X)} \asymp X/\log\log X.
\]
The first Euler-product comparison uses the ordinary prime Mertens theorem and convergence of the reciprocal higher-prime-power terms. The proof uses GRH only in the uniform Chebotarev estimates of Section 2.

*AI-assisted proof note. This is an ordinary-square result, not an actual squarefree-infinitude statement.*
