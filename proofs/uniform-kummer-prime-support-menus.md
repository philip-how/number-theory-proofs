# A uniform Kummer sieve for prime divisors of fixed shifted powers

*AI-assisted proof note. These bounds count possible prime divisors and give an ordinary-square cutoff on a growing progression. They do not settle squarefreeness of an individual fixed translate.*

Fix integers \(b>1\) and \(c\ne0\) for which \(b,|c|\) are multiplicatively independent; in particular \(b=2,c=3\) is allowed. Let \(S\) be **any** nonempty set of positive exponents, finite or infinite. Write \(s_\ell=|S\bmod\ell|\). There is an effective constant \(\eta>0\) such that, putting \(z=(\log Y)^\eta\),
\[
 \#\{Y<p\le2Y:\ p\mid b^n+c\text{ for some }n\in S\}
 \ \ll_{b,c}\ \frac{Y}{\log Y\,\log z}
 \exp\!\left(\sum_{\substack{\ell\le z\\\ell\ {\rm prime}}}
                    \frac{s_\ell-1}{\ell^2}\right).
 \tag{1}
\]
The right side may always be capped by \(O(Y/\log Y)\). The [checked Dedekind ERH](https://math.mit.edu/~drew/erh/) permits \(z=Y^\eta\). The estimates are uniform in the exponent set and its magnitudes. For a finite menu of size \(m\), (1) gives the factor \(\log(2m)/\log\log Y\) unconditionally, and \(\log(2m)/\log Y\) with the Dedekind ERH input. This improves a union bound over the \(m\) separate exponent rows. The same bound covers the union of both signs \(b^n\pm c\) with the same exponent set, since \(-1\) is an \(\ell\)-th power for odd \(\ell\).

This extends the [conditional Kummer sieve for exponent sets](polynomial-exponents-sparse-prime-support.md) to an effective unconditional saving, records the dependence on growing finite menus, and uses the full bad-prime set including the zero base character. The effective Chebotarev input below is [Lagarias and Odlyzko, Theorems 1.1, 1.3 and 1.4](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf).

## Kummer density and uniform error

Avoid a fixed finite set of auxiliary primes: 2, 3, primes dividing \(bc\), and primes dividing one fixed nonzero two-by-two minor of the rational-prime valuation vectors of \(b,c\). Take a squarefree product \(d\) of allowed auxiliary primes, and use
\[
           K_d=\mathbb Q(\zeta_d,b^{1/\ell},(-c)^{1/\ell}:\ell\mid d).
\]
The two radicands are independent modulo \(\ell\)-th powers over \(\mathbb Q(\zeta_d)\): the two rational primes used in the valuation minor are unramified there, and reduction of that minor modulo \(\ell\) is invertible. Kummer theory gives relative degree \(\ell^2\) for that layer, and distinct auxiliary primes give relatively prime layer degrees, hence linear disjointness over the cyclotomic base. Thus \([K_d:\mathbb Q]=d^2\phi(d)\). Its root discriminant is at most \(C_{b,c}d^3\): the cyclotomic root discriminant is at most \(d\), at each auxiliary \(\ell\) the two degree-\(\ell\) unit radical layers cost at most \(\ell^2\) in root discriminant using their polynomial discriminants, other auxiliary radical layers are unramified there, and primes dividing \(bc\) are tame in the relative extension.

At \(p\equiv1\bmod\ell\), let \((u,v)\in\mathbb F_\ell^2\) be the Kummer character values of \(b,-c\) in additive notation. A hit requires \(v=nu\) for some \(n\in S\). Of the \(\ell^2\) pairs, \(1+(\ell-1)s_\ell\) are compatible: when \(u=0\) only \(v=0\) is allowed. Define a bad prime at \(\ell\) by \(p\equiv1\bmod\ell\) and incompatibility. Its density is
\[
        g(\ell)=\frac{\ell^2-1-(\ell-1)s_\ell}{(\ell-1)\ell^2}
                =\frac{\ell+1-s_\ell}{\ell^2}.
\]
Intersections of the bad conditions have density \(g(d)=\prod_{\ell\mid d}g(\ell)\) by the Kummer direct product over the identity in the cyclotomic part. These are Frobenius unions of conjugacy classes, since the cyclotomic group acts by scaling each Kummer pair. Primes \(p\in(Y,2Y]\) exceed every modulus used below, so no ramification at \(p\mid d\) affects the sieve; primes dividing \(bc\) can also be ignored for large \(Y\).

Uniformly for \(d\le(\log Y)^{1/12}\), effective Chebotarev gives these counts as \(g(d)(\operatorname{Li}(2Y)-\operatorname{Li}(Y))+O_A(Y/(\log Y)^A)\), for any fixed \(A>0\). In the stated range, writing \(n_d=[K_d:\mathbb Q]\), one has \(n_d(\log|\Delta_{K_d}|)^2\ll_{b,c} d^9\log^2(2d)=o(\log Y)\), and summing the standard exponential error over the Frobenius classes is harmless. The possible exceptional term is negligible as well: Lagarias–Odlyzko's stated Stark bound for a normal field bounds \(1/(1-\beta)\) by a constant times \(\max(\log|\Delta_{K_d}|,|\Delta_{K_d}|^{1/n_d})\), which here is \(O_{b,c}(d^3\log(2d))\). Under Dedekind ERH the effective error for the whole union is at most \(O_{b,c}(\sqrt Y\,d^7\log(2Yd))\); this is a conservative polynomial bound obtained also by summing the class estimates.

## Actual prime-support upper bound

Use the Selberg upper-bound sieve with \(R=(\log Y)^{1/24}\) unconditionally or \(R=Y^{1/100}\) under Dedekind ERH. The main term for primes surviving all allowed bad events through \(R\) is bounded by the total prime mass divided by
\[
 G(R)=\sum_{d\le R}\mu^2(d)\prod_{\ell\mid d}\frac{g(\ell)}{1-g(\ell)} .
\]
Only allowed primes are used. The weights are supported on \(e\le R\), with \(|\lambda_e|\le\prod_{\ell\mid e}(1-g(\ell))^{-1}\le e\). For example, diagonalize the main quadratic form using \(y_r=\sum_{r\mid e}\lambda_e g(e)\) and take \(y_r=\mu(r)\prod_{\ell\mid r}(g(\ell)/(1-g(\ell)))/G(R)\); inversion gives the stated bound. Pair terms require \(d=[e,f]\le R^2\), and the summed error is bounded by \(R^4\) times the largest individual error, negligible in both ranges.

Put \(z=R^{1/10}\). In the Euler product over \(\ell\le z\), regard a prime as included with independent probability \(g(\ell)\). Its log product has expected value at most \(\sum_{\ell\le z}(\log\ell)/\ell=(1+o(1))\log z\), since \(g(\ell)\le1/\ell\). Markov leaves a positive proportion of the Euler-product mass at products at most \(R\). Hence
\[
 G(R)\gg\prod_{\ell\le z}(1-g(\ell))^{-1}
         \asymp_{b,c}\log z\cdot
              \exp\!\left(-\sum_{\ell\le z}\frac{s_\ell-1}{\ell^2}\right),
\]
with the fixed omitted primes changing only constants. This proves (1). If \(|S|=m\), bound \(s_\ell-1\le\min(m-1,\ell-1)\) and sum separately below and above \(m\); the exponential factor is \(O(\log(2m))\).

## Ordinary square exclusion on a growing progression for \(+3\)

Take \(L=(\log J)^{1/10}\), \(M=\operatorname{lcm}(1,\ldots,\lfloor L\rfloor)\), and \(n=1+Mj,\ 1\le j\le J\). All primes \(p\le L\) are square-clear since the order of 2 modulo \(p^2\) divides \(p(p-1)\) for odd \(p\), both coprime factors divide \(M\), and the anchor \(2^1+3=5\) is squarefree. At \(p=2\) the values are odd. For an ordinary prime \(p>L\) (meaning \(2^{p-1}\not\equiv1\bmod p^2\)), \(p\nmid M\). A possible tame hit requires \(-3/2\in\langle 2^M\bmod p\rangle\), so \(t_p=\operatorname{ord}_p(2^M)\ge \operatorname{ord}_p(-3/2)\gg\log p\), independently of \(M\). The last inequality follows because \(p\) divides the nonzero integer \((-3)^e-2^e\) at the latter order \(e\). Lifting the order gives at most one square-owner class of \(j\) modulo \(p t_p\).

For all auxiliary primes \(\ell\le z\le L\) in the sieve, this whole progression has \(s_\ell=1\). On the dyadic prime intervals of size at least \(\sqrt Y\), with \(Y\asymp J\log J\log\log J\), (1) bounds the total number of prime candidates by \(O(Y/(\log Y\log\log Y))\); the smaller primes add only \(O(\sqrt Y)\). The aggregate period loss is at most
\[
    \sum_{\substack{L<p\le Y\\p\ {\rm candidate}}}
               \left(1+\frac{J}{p t_p}\right)
      \ll\frac{Y}{\log Y\,\log\log Y}
                +J\sum_{p>L}\frac1{p\log p}
      \ll\frac{Y}{\log Y\,\log\log Y}+\frac{J}{\log L}.
\]
Therefore for a sufficiently small absolute \(a>0\), a positive absolute proportion of these actual rows have no **ordinary** square prime through \(aJ\log J\log\log J\). The cutoff is in the progression index \(J\), not in the original exponent \(n\), and no Wieferich-tail bound is asserted.

One can additionally restrict the original exponent to be prime. Use \(L=c_0\log\log J\) with a small fixed \(c_0>0\), so \(M\) is polylogarithmic in \(J\). Siegel–Walfisz gives \(N_J\sim MJ/(\phi(M)\log J)\asymp J\log L/\log J\) prime exponents. The same sieve, using \(s_\ell=1\) only for \(\ell\le L\) and ignoring other prime exclusions, bounds the candidate prime count on a dyadic interval of size \(V\ge J^{1/3}/2\) by \(O(V/(\log V\log L))\). For \(L<p\le J^{1/3}\), Brun–Titchmarsh applied in the modulus \(Mpt_p\) bounds the prime rows lost by \(O(N_J/\phi(pt_p))\); a nonreduced progression contributes at most one prime, and all such exceptions total \(o(N_J)\). Since \(\phi(t_p)\gg\sqrt{\log p}\), the sum of these proportions is \(o(1)\). For bigger \(p\), count all integer rows per period and use the restricted support bound on dyadic intervals. The weighted period loss is \(O(J/(\log J\log L))=o(N_J)\), and the number of candidate primes up to \(aJ(\log L)^2\) is \(O(aN_J)\). Hence a positive proportion of the genuine prime rows in this growing progression avoid all ordinary squares through that cutoff, again in \(J\), with the same limitations.


## Exact joint sieving density and its limitation

The preceding upper bound separately checks each auxiliary prime against the projected exponent menu. The following formula enforces the stronger condition that a **single exponent** passes all tests. Fix a finite allowed set \(\mathcal L\) of auxiliary primes, put \(D=\prod_{\ell\in\mathcal L}\ell\), and let \(S\subseteq\mathbb Z/D\mathbb Z\) be any nonempty menu, not necessarily a CRT rectangle. For \(J\subseteq\mathcal L\) write \(D_J=\prod_{\ell\in J}\ell\) and \(S_J=S\bmod D_J\).

At each \(\ell\), uniformly in its local Galois group, the test either rules out the prime (probability \(1/\ell^2\)); prescribes one uniformly random residue of the exponent (total probability \(1/\ell\)); or imposes no condition. Indeed the first two alternatives occur only with cyclotomic multiplier 1 and are exactly \(u=0,v\ne0\) and \(u\ne0\), respectively. The local groups are jointly independent: the compositum has degree \(\prod_{\ell}\ell^2(\ell-1)\) as proved above. All conditions are conjugacy-invariant. Therefore the exact relative prime density passing the joint test is
\[
     \left(\prod_{\ell\in\mathcal L}(1-\ell^{-2})\right)
                            \mathbb E\!\left[\frac{|S_J|}{D_J}\right],       \tag{2}
\]
where the auxiliary primes are put in \(J\) independently with probabilities \(\lambda_\ell=\ell/(\ell^2-1)\). These are conditional probabilities of prescribing a residue given that a prime is not ruled out. Chebotarev proves (2) for a fixed auxiliary set, not for arbitrary growing sets at a fixed prime scale.

If \(\delta=|S|/D\), projection always has relative density at least \(\delta\). Thus dividing the joint-admitted prime density by the exponent density can never give a factor tending to zero, **even for correlated CRT thinning**. There is a stronger universal inequality
\[
           \text{density in (2)}
                       \gg \frac1{\log(2+\log(1/\delta))}.                  \tag{3}
\]
For a proof, let \(X\) be uniform on \(S\) in CRT coordinates and order the coordinates. Put \(a_\ell=\log\ell-H(X_\ell\mid X_{\rm previous})\), where \(H\) denotes entropy using natural logarithms. Then \(0\le a_\ell\le\log\ell\) and \(\sum a_\ell=\log(1/\delta)\). By the chain rule and the fact that conditioning reduces entropy,
\[
              \log(|S_J|/D_J)\ge-\sum_{\ell\in J}a_\ell .
\]
The expectation in (2) is at least \(\prod_\ell(1-\lambda_\ell+\lambda_\ell e^{-a_\ell})\). For \(\ell\le y\) the individual factors are at least \(\ell/(\ell+1)\), whose product is \(\gg1/\log(2y)\). For \(\ell>y\), weighted arithmetic-geometric mean bounds their product below by \(\exp(-\sum_{\ell>y}\lambda_\ell a_\ell)\ge\exp(-2\log(1/\delta)/y)\). Take \(y=\max(2,\log(1/\delta))\); the prefactor in (2) is bounded below absolutely. This proves (3). The order in (3) is attained by menus fixing one residue at every allowed prime through \(y\) and allowing all other coordinates: their exponent density is \(\exp(-(1+o(1))y)\), and the exact tested prime density is of order \(1/\log y\).

For a menu of \(m\) **consecutive** integer exponents and all allowed auxiliary primes through \(z\), the joint-tested density is of order
\[
                              \min\{1,\log(2m)/\log z\}.
\]
The upper bound follows already from the separate prime tests. For the lower bound, the projection modulo \(D_J\) of an interval of \(m\) integers has size \(\min(m,D_J)\). In (2), require that \(J\) contain no prime above \(y=\min(m,z)^\theta\) for small fixed \(\theta>0\); for bounded \(m\) require \(J=\varnothing\) instead. The probability of the no-large-prime requirement is of order \(\log(2y)/\log z\). Conditional on it, the expectation of \(\log D_J\) is at most \(O(\log y)\), by summing \(\lambda_\ell\log\ell\); for \(\theta\) small, Markov's inequality therefore gives a fixed positive probability that \(D_J\le m\). This supplies the lower bound. In particular the logarithmic menu dependence in (1) cannot be uniformly removed merely by enforcing all the joint conditions from the small Kummer characters. These tested primes need not divide any actual row, much less divide it to square depth.


### Dense prime-index sets and large auxiliary primes

For prime indices in \([X,2X]\), all sufficiently small auxiliary coordinates are units. In (2) there is an extra rejection event at each \(\ell\): the prescribed residue is 0, also with probability \(1/\ell^2\). Thus for menus of units the base factor is \(\prod(1-2/\ell^2)\), and conditional on no rejection the probability of imposing a uniformly random unit residue is \((\ell-1)/(\ell^2-2)\).

Take only allowed auxiliary primes \(L<\ell\le z\), \(z\le(\log X)^a\) with a fixed \(a<1\), and take any subset of at least a fixed fraction \(\delta>0\) of the prime rows in \([X,2X]\). Its projection modulo their product \(D=X^{o(1)}\) contains a proportion \(\gg\delta\) of the units: Brun–Titchmarsh gives \(O(X/(\phi(D)\log X))\) rows per class. Entropy on the unit alphabets, in the same way as in (3), then gives exact joint Frobenius density at least \((1-O(1/L))(c\delta)^{O(1/L)}\). In particular for a fixed \(\delta\), letting \(L\) grow, these higher auxiliary primes alone reject only \(O(\log(2/\delta)/L)\) of the candidate density, even for an adversarial correlated subset of prime rows. This is a statement about the exact joint density in the finite field tower for each projection. It is not an effective prime count in windows growing with \(X\) if the full tower exceeds the Chebotarev range.
