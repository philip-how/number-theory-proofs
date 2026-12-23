# Genuine rational approximation compression of shifted factorial lift targets

*AI-assisted partial result, 23 December 2026. The factorization and all congruence tests below are identities for actual integers. They reduce the target but do not exclude an unrestricted actual square owner.*

Let \(n\to\infty\), \(p>n\) be a prime, and \(c\ne0\) a fixed integer. Choose a positive integer \(B<p\) and set
\[
 D=\max(B,R),\qquad R=\lfloor p/(B+1)\rfloor.
\]
We will generally choose \(B\ge\lfloor\sqrt p\rfloor\), in which case \(R\le B\) and \(D=B\). Let \(v_\ell=v_\ell(n!)\) for rational primes \(\ell\).

## 1. Exact compression identity

For each prime \(D<\ell\le n\), the \(B+1\) distinct residues \(0,\ell,\ldots,B\ell\pmod p\) have a shortest circular gap \(r_\ell\) with
\[
 1\le r_\ell\le R.
\]
Taking the positive difference of their two indices gives integers
\[
 1\le k_\ell\le B,\quad 0\le a_\ell\le k_\ell,quad
 \epsilon_\ell\in\{\pm1\},\qquad
 k_\ell\ell=a_\ell p+\epsilon_\ell r_\ell.                       \tag{1}
\]
The bound on \(a_\ell\) follows from \(0<k_\ell\ell<k_\ell p\) and \(r_\ell<p\). In this range \(a_\ell\ne0\), since \(\ell>D\ge R\). Circular wrap-around merely determines the sign in (1). Neither \(k_\ell\) nor \(r_\ell\) is divisible by \(p\).

Put
\[
 U=\prod_{\ell\le D}\ell^{v_\ell}
     \prod_{D<\ell\le n}(\epsilon_\ell r_\ell/k_\ell)^{v_\ell},
 \qquad t_\ell=\epsilon_\ell a_\ell/r_\ell .
\]
This is a signed nonzero rational number with numerator and denominator supported on primes \(\le D\), and is a \(p\)-unit. Equation (1) gives the exact rational identity
\[
                  n!=U\prod_{D<\ell\le n}(1+pt_\ell)^{v_\ell}.       \tag{2}
\]
In particular \(n!\equiv U\pmod p\). Write the true first principal correction
\[
                       S=\sum_{D<\ell\le n}v_\ell t_\ell .
\]
For sufficiently large \(n\), so \(p\nmid c\), the exact **actual square-owner test** is
\[
 p^2\mid n!+c
 \iff U\equiv-c\pmod p\ \text{and}\ 
                \frac{U+c}{cp}\equiv S\pmod p.                    \tag{3}
\]
Indeed (2) modulo \(p^2\) reads \(n!+c\equiv U+c+pUS\); under the first condition \(U\equiv-c\). The ratio in (3) is a \(p\)-integral rational number because the first condition is imposed before dividing by \(p\). No synthetic character or uncontrolled normalized phase appears in this identity.

The denominator of \(S\) divides \(\operatorname{lcm}(1,\ldots,R)\), and \(|S|\le B\sum_{\ell>D}v_\ell\le Bn\log_2(n+1)\). Here the elementary last bound follows from \(\sum v_\ell\le\log_2(n!)\). Thus if a rational height is defined by \(H(x)=\max(|\operatorname{num}x|,\operatorname{den}x)\) for a reduced fraction, with \(H(0)=1\), then
\[
                  \log H(S)=O(R+\log n+\log B),                  \tag{4}
\]
using Chebyshev's bound on \(\log\operatorname{lcm}(1,\ldots,R)\).

For every fixed or growing depth \(E\ge2\) one can instead take the finite rational correction
\[
 S_E=\sum_{\ell>D} v_\ell
       \sum_{j=1}^{2E-1}\frac{(-1)^{j+1}p^{j-1}t_\ell^{\,j}}{j}.
\]
Every term is \(p\)-integral; all omitted terms have \(p\)-adic valuation at least \(E-1\), since for \(j\ge2E\), \(v_p(j)\le j/2\). Consequently
\[
 p^E\mid n!+c\iff U\equiv-c\pmod p\ \text{and}\
                 p^{-1}\log(-U/c)+S_E\equiv0\pmod{p^{E-1}}.       \tag{5}
\]
The logarithm is taken on \(1+p\mathbb Z_p\) after the tame condition; the equivalence uses its valuation-preserving property. The correction has denominator dividing \(\operatorname{lcm}(1,\ldots,R)^{2E-1}\operatorname{lcm}(1,\ldots,2E-1)\) and magnitude bounded by a sum of \(2E-1\) terms of size at most \(n\log_2(n+1)(pB)^{2E-1}\). Hence \(\log H(S_E)=O(E R+E\log(pB)+\log n+\log E)\). At fixed \(E<p\), the usual shorter truncation through \(j=E-1\) is valid too; the longer truncation handles the uniform possibility \(E\ge p\).

## 2. Asymmetric height compression and the optimum

Assume \(\log p/\log n\to\kappa\in[1,2)\). Fix \(\gamma\) with \(\kappa/2<\gamma<1\), and choose \(B=\lfloor n^\gamma\rfloor\). Then \(R=n^{\kappa-\gamma+o(1)}\le B\), so \(D=B\). The elementary (or prime number theorem) weighted sum
\[
 \sum_{\ell\le B}v_\ell\log\ell=n\log B+O(n)
\]
holds uniformly here: write Legendre's formula, use \(v_\ell=n/\ell+O(n/\ell^2+\log n/\log\ell)\), and use \(\sum_{\ell\le B}(\log\ell)/\ell=\log B+O(1)\) and \(\pi(B)\log n=o(n)\). For \(\ell>B>\sqrt n\) one has \(v_\ell=\lfloor n/\ell\rfloor\), whence
\[
 \sum_{B<\ell\le n}v_\ell
   =n\log(\log n/\log B)+O(n/\log B)
   =n\log(1/\gamma)+o(n).
\]
The first equality follows from the prime harmonic asymptotic with the usual \(O(1/\log B)\) error and the total rounding cost \(\pi(n)=O(n/\log n)\). Equation (2) therefore gives
\[
 \log |\operatorname{num}U|
   \le n\log B+\log R\sum_{\ell>B}v_\ell+O(n),
 \qquad
 \log \operatorname{den}U\le\log B\sum_{\ell>B}v_\ell.
\]
These are unreduced bounds, so remain valid after cancellation. As \(\gamma\ge1/2\), the denominator coefficient \(\gamma\log(1/\gamma)<\gamma\) is smaller than the numerator bound. Consequently
\[
 \boxed{\quad\log H(U)\le
  \left(\gamma+(\kappa-\gamma)\log(1/\gamma)+o(1)\right)n\log n .\quad} \tag{6}
\]
Meanwhile (4) has \(\log H(S)=O(n^{\kappa-\gamma+o(1)}+\log n)=o(n)\) whenever \(\kappa-\gamma<1\), which holds here as \(\kappa<2\) and \(\gamma>\kappa/2\).

The symmetric choice \(B=\lfloor\sqrt p\rfloor\) gives the coefficient \(\frac\kappa2(1+\log(2/\kappa))\), e.g. \((1+\log2)/2=0.84657\ldots\) when \(\kappa=1\). It is not the optimal height tradeoff. The function in (6) has derivative
\[
 2+\log\gamma-\kappa/\gamma,
\]
strictly increasing, negative at \(\gamma=\kappa/2\) and positive at \(\gamma=1\) for \(\kappa<2\). Its unique minimum occurs at \(\gamma_\kappa\in(\kappa/2,1)\) satisfying
\[
 \gamma_\kappa(2+\log\gamma_\kappa)=\kappa.
\]
At \(\kappa=1\), \(\gamma_1=0.6422\ldots\) and the coefficient is approximately \(0.800654\); the rational correction now has log height only \(n^{0.3578\ldots+o(1)}\). These are upper bounds on the height of a constructed rational witness, not claimed optimal over all possible rational factorizations.

There is another useful tradeoff for a fixed-comparison linear prime band \(n<p\le Cn\). Take \(B=\lfloor n/(\log n)^A\rfloor\) with fixed \(A>0\), so \(R=O_C((\log n)^A)\). Then
\[
 \log H(S)=O_C((\log n)^A+\log n),\qquad
 \log H(U)\le\log(n!)-(A+o(1))n\log\log n.                     \tag{7}
\]
For the second assertion, the small-prime sum is \(n\log B+O(n)\); the large-prime valuation weight is \(O_A(n\log\log n/\log n)\), which multiplied by \(\log R=O_A(\log\log n)\) is \(o(n\log\log n)\). The denominator bound is \(O_A(n\log\log n)\), much smaller than \(n\log n\). For example \(A=1\) yields a polynomial-height *rational correction* despite compressing the original factorial logarithmic height by \((1+o(1))n\log\log n\). The smooth rational \(U\) itself is still exponentially large in \(n\).

## 3. Cancelling the entire first principal correction in a proportional band

Fix \(\epsilon>0\) and assume \((1/2+\epsilon)p<n<p\). Choose \(B=\lfloor(1/2+\epsilon/2)p\rfloor\), so \(B>n/2\) and \(n-B\gg_\epsilon p\). Every prime \(\ell\in(B,n]\) has \(v_\ell=1\). There is always a centered inverse approximation with remainder \(1\): if \(u\in[1,p-1]\) is the inverse of \(\ell\) modulo \(p\), at least one of \(u,p-u\) is \(\le B\). If both are \(\le B\), then the two possibilities in (1) are
\[
 u\ell=a_+p+1,\qquad (p-u)\ell=a_-p-1,\qquad a_++a_-=\ell.
\]
The two corresponding contributions to \(S\) are \(a_+\) and \(-a_-\); switching changes the integer \(S\) by exactly \(\ell\) up to sign. Use these approximations (so every remainder is one) for the large primes.

There are \(\gg_\epsilon p/\log p\) primes \(\ell\in(B,n]\) whose inverses satisfy \(p-B\le u\le B\). For completeness [the Fouvry–Shparlinski estimate, as reported in Baker, *Kloosterman sums with prime variable*, (1.3)](https://doi.org/10.4064/aa156-4-4) ([paper](https://www.impan.pl/shop/en/publication/transaction/download/product/82065)) bounds the sum of \(e_p(h\bar\ell)\) on each dyadic prime interval of scale \(x\asymp p\) by \(O(p^{1-\eta})\) for a fixed \(\eta>0\), uniformly \(h\ne0\). Prefix sums up to a scale \(\asymp p\) are also \(O(p^{1-\eta'})\): split into dyadic intervals down to \(p^{9/10}\), apply (1.3) on those, and bound smaller arguments trivially. Differences give the same saving for the stated prime interval; Fourier completion of the inverse-interval indicator costs only \(O(\log p)\). Thus its count has main term \(((2B-p+1)/p)\#\{B<\ell\le n:\ell\text{ prime}\}\gg_\epsilon p/\log p\) with an error \(o(p/\log p)\).

Start each ambiguous prime at its negative sign. All possible switches then add distinct positive residues \(\ell\) to the baseline integer sum. The restricted sumset theorem of [Dias da Silva and Hamidoune](https://doi.org/10.1112/blms/26.2.140) implies that if their count is \(M\), the sums of exactly \(j=\lfloor M/2\rfloor\) different switch residues occupy at least \(\min(p,j(M-j)+1)=p\) field elements, because \(M\gg p/\log p\). Hence the sign choices can arrange **any prescribed value of \(S\bmod p\)**, in particular zero.

With \(S\equiv0\pmod p\), the exact rational identity now yields
\[
                    U\equiv n!\pmod{p^2}.
\]
This holds at every actual row in the proportional band, without presuming an owner. The numerator of \(U\) before cancellation is \(\prod_{\ell\le B}\ell^{v_\ell}\) up to sign, and its logarithmic height is
\[
 \log(n!)-\sum_{B<\ell\le n}\log\ell
    =\log(n!)-(n-B)+o(p).
\]
Its denominator has logarithm at most \(\pi(n)\log B=O(p)\), so the numerator bound controls \(\log H(U)\). Thus all rows in this band admit an exact square-depth congruence compression to a rational number supported on primes \(\le B\), with logarithmic height saving at least \(n-B+o(p)\). The earlier [signed-neutral decomposition](factorial-inverse-class-neutral-blocks.md) obtains an integer smooth residual in an interior band by consuming original factorial labels. The present construction instead uses independently selected rational inverse approximants and extends the general explicit rational-correction identity. Neither construction proves exclusion of an isolated square owner.

The exact compression (3), (5), and the height tradeoffs (6), (7) are constraints and reformulations of the real fixed-shift target. They do not prove nonvanishing of the remaining smooth rational target modulo \(p^2\). No claim of squarefree infinitude is made.
