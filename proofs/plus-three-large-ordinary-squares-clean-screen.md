# The least ordinary square divisor of \(2^n+3\) can be large (GRH)

*AI-assisted proof note. Conditional on GRH for Dedekind zeta functions. This constructs nonsquarefree terms, not squarefree terms.*

Call a prime \(p\ge5\) ordinary if \(2^{p-1}\not\equiv1\bmod p^2\). Fix \(e\ge2\) and \(\epsilon>0\). For every sufficiently large \(X\), there are a prime \(p\asymp X\) and an exponent \(1\le n\ll_{e,\epsilon}X^{e+1+\epsilon}\) such that
\[
 v_p(2^n+3)=e,\qquad
 q^2\nmid 2^n+3\quad\text{for every ordinary }q<p.
\]
Thus the least ordinary square-dividing prime can exceed \(n^\kappa\) for any \(\kappa<1/(e+1)\), infinitely often. A smaller Wieferich prime is not excluded.

## 1. Selecting the marker prime

For an ordinary prime \(q\) with \(-3\in\langle 2\bmod q\rangle\), set \(d_q=\operatorname{ord}_q(2)\), \(h_q=q d_q\), and let \(r_q\bmod h_q\) be the unique square-hit class. Uniqueness follows from \(\operatorname{ord}_{q^2}(2)=q d_q\). These are the only ordinary primes that need screening. For a candidate marker \(p\) in the first-level support, write \(\ell_p\bmod d_p\) for the tame hit class and call \(q<p\) **blocked** if \(q\mid d_p\) and \(\ell_p\equiv r_q\bmod q\). It is **locked** if \(h_q\mid d_p\) and \(\ell_p\equiv r_q\bmod h_q\).

If \(q\) is blocked, \(p\) splits completely in
\[
 K_q=\mathbb Q(\zeta_q,((-3)2^{-r_q})^{1/q}).
\]
Indeed \(p\equiv1\bmod q\) and \((-3)2^{-r_q}\equiv 2^{\ell_p-r_q}\bmod p\) is a \(q\)-th power. The degree is \(q(q-1)\), by the valuation at 3 over the cyclotomic field. For two different \(q,t\), the joint splitting density is \(\beta_q\beta_t\), where \(\beta_q=1/[q(q-1)]\): over \(\mathbb Q(\zeta_{qt})\), the valuations of the two radicands at 3 are 1, and the two extensions have coprime degrees \(q,t\). If \(q\) is locked, use \(h_q\) in place of \(q\) as the radical and cyclotomic exponent. Its splitting density is at most
\[
 \lambda_q=\frac{\gcd(h_q,\varphi(3^{v_3(h_q)}))}{h_q\varphi(h_q)}.
\]
The normalized valuation of the radicand is \(\varphi(3^{v_3(h_q)})\) in the cyclotomic field, so the radical extension's ramification degree is at least the denominator obtained by dividing this valuation by \(h_q\).

Fix \(Q=1000\) and \(1/3<\eta<1/2\), with \(Y=X^\eta\). Discard candidates with a locked \(q\le Q\), two blocked \(q,t\le Q\), or a blocked \(Q<q\le Y\). These exclusions have total relative prime weight less than \(0.016+o(1)\) on every fixed scaled interval. For the finite ranges see the certificate below. The remaining sum of splitting densities is at most \(\sum_{j>Q}1/[j(j-1)]=1/Q\). To sum the errors over \(q\le Y\), the radical may be represented by an integral binomial with constant term \(3\cdot 2^u\), \(0\le u<q\); ramification is limited to \(2,3,q\). The local different bound \(v(\mathfrak D)/g\le1+v_\ell(g)\), where \(g\) is the ramification degree, gives \(\log\operatorname{rd}(K_q)=O(\log q)\) since \(g\mid q(q-1)\). The bound follows by taking the derivative of an Eisenstein polynomial of a uniformizer over the maximal unramified subfield: the leading monomial has valuation \(g-1+g v_\ell(g)\), and nonzero derivative monomials have distinct valuations modulo \(g\). The Dedekind-GRH prime ideal theorem, divided by the degree in this Galois field (prime ideals of degree one come in complete splitting packets), gives error \(O(\sqrt X\log^2 X)\) per field on a fixed scaled interval. Prime ideals of higher residue degree and prime powers contribute \(O(\sqrt X\log^2 X)\) or less after this division. The sum is \(o(X/\log X)\); partial summation also gives the corresponding bound for a fixed continuous piecewise linear weight.

The first-level support has GRH density \((879/920)\prod_\ell(1-\ell/(\ell^3-1))>0.549\), by [Moree–Stevenhagen](https://arxiv.org/abs/math/9912250) and the [correction-factor computation](plus-three-ordinary-square-cutoff.md). The finite product through 1000 loses relative mass at most \(1/1000\) on completing the product. The [weighted ordinary-prime criterion](non-wieferich-density-asymmetric.md) needs mass fraction only \(0.52683\) on its fixed scaled interval. In that criterion subtract the complement of the support, then the upper weights of the exclusions. Since \(0.549-0.016>0.52683\), a positive weighted mass of ordinary markers remains, provided we discard only \(o(X/\log X)\) further primes within that fixed interval. Write \(CX\) for an upper endpoint of the interval.

## 2. Making the large blocked primes escapable

Write \(v(q)\) for \(d_q\) with all factors 2 and 3 removed. Discard any \(p\) with
\[
 qv(q)\mid p-1\quad\text{for some prime }Y<q\le CX.
\]
This costs \(o(X/\log X)\), without GRH. First, for \(d\ge2\) the primes of exact order \(d\) divide \(2^d-1\) and are \(1\bmod d\); there are at most \(d\) of them, so their reciprocal sum is \(O(\log(2d)/d)\) by the distinct quotients \((q-1)/d\). Summing with \(d=2^a3^b v\) proves
\[
 \sum_q\frac1{q\varphi(v(q))}
 \ll\sum_{(v,6)=1}\frac{\log(2v)}{v\varphi(v)}<\infty.
\]
Since \(q\nmid v(q)\), Brun–Titchmarsh counts the deletions for \(qv(q)\le X^{9/10}\) by \(O(X/\log X)\) times a vanishing tail of this convergent series.

For \(qv(q)>X^{9/10}\), each \(q\) deletes \(O_C(X^{1/10})\) candidates by counting multiples, and \(q\le X^{4/5}\) costs altogether \(O_C(X^{9/10})\). Otherwise \(v(q)\le CX^{1/5}\) (ignore moduli \(>CX\)). There are \(O_C(X^{1/5}\log^2 X)\) possible \(d_q\). Those \(d_q\le X^{1/3}\) give at most \(O(X^{2/3})\) primes \(q\) in total by the product bound \(2^{d_q}-1\). For \(d_q>X^{1/3}\), each possible \(d_q\) gives \(O_C(X^{2/3})\) primes \(q\) since they are \(1\bmod d_q\). Including the cost per \(q\), the latter range removes at most \(O_C(X^{29/30}\log^2 X)\), as required.

For any surviving \(p\), there are at most two blocked primes \(q>Y\), since they divide \(d_p\le CX\) and \(3\eta>1\). For each, \(v(q)\nmid d_p\), because \(q\mid d_p\), \(q\nmid v(q)\), and \(d_p\mid p-1\). Thus some prime \(\ell\ge5\) has \(v_\ell(h_q)>v_\ell(d_p)\). The possible one small blocked prime is not locked; it is either already avoided by the tame phase or also admits a missing prime-power digit (which may be at 2 or 3).

## 3. Sieve on the exact large-prime progression

First fix the parity of the exponent: if \(d_p\) is even, its tame class does so; if \(d_p\) is odd, impose a parity by doubling the final progression modulus. In the latter case, if the only missing prime-power digit for the possible blocked small prime is at 2, choose parity opposite its square-hit class. (As \(d_p\) is odd, the first missing digit is parity itself.) The large blocked primes have odd missing digits, unaffected by this parity choice.

Here is a uniform half-dimensional sieve bound for either chosen parity. As in the [finite support supersets](plus-three-ordinary-square-cutoff.md), choose a fixed finite collection of the prime-power index tests for \(-3\in\langle2\bmod q\rangle\) whose joint Chebotarev set \(\mathcal U\) has density \(<0.551\); its existence follows from the limiting density \(<0.55030\) of those supersets. For a given exponent parity, remove from \(\mathcal U\) the following incompatible residue classes: \(q\equiv3,5\bmod 8\) and the choice of \(q\bmod3\) for which \((-3/q)\) is opposite the Legendre symbol of \(2^n\) at the chosen parity. The latter is \((-1)^n\) since \(2\) is a nonsquare. The residue classes being removed have density \(1/4\) before intersection with \(\mathcal U\). In these classes the index of 2 is odd. The conditional fraction where a tested odd prime \(\ell\ge5\) divides this index is \(1/[\ell(\ell-1)]\): its splitting field \(\mathbb Q(\zeta_\ell,2^{1/\ell})\) has maximal abelian subfield \(\mathbb Q(\zeta_\ell)\), disjoint from \(\mathbb Q(\zeta_{24})\). For \(\ell=3\) it is at most \(1/3\) (zero if \(q\equiv2\bmod3\), and the cubic Kummer condition over \(\mathbb Q(\zeta_{24})\) otherwise). If no tested \(\ell\) divides the index, all the finite tests pass. Since \(\sum_{j\ge5}1/[j(j-1)]=1/4\), the fraction removed from \(\mathcal U\), in the space of all primes, is at least \((1/4)(1-1/3-1/4)=5/48\). The remaining finite Chebotarev set has density \(<0.551-5/48<1/2\), and includes all ordinary square-supporting primes compatible with the chosen parity. For either fixed Chebotarev set the prime number theorem and partial summation give an inverse Mertens product on \([w,z)\) bounded by \((\log z/\log w)^{1/2}(1+O(1/\log w))\). The constants are uniform over the two parities.

At the selected ordinary marker \(p\), choose the unique class \(a\bmod M\), \(M=p^{e-1}d_p\), for which \(p^e\mid 2^a+3\), using the ordinary order lift at each power. Impose the parity above, taking the resulting modulus \(M'\in\{M,2M\}\). Write \(n=a+M't\) with \(a\) the least nonnegative representative of this refined class, and sieve \(1\le t\le T=\lfloor p^{1+\epsilon}\rfloor\). For each nonblocked \(q<p\) dividing \(d_p\), no \(t\) gives a square hit; for each \(q<p\) not dividing \(d_p\) with a square-hit class, forbid the single class \(a+M't\equiv r_q\bmod q\). For each of the at most three blocked primes not already avoided by the tame phase, take a missing prime \(\ell\) as above; avoid \(a+M't\equiv r_q\bmod\ell^{v_\ell(d_p)+1}\). This removes at most one class of \(t\bmod\ell\), because \(\ell\ne p\) and \(v_\ell(M')=v_\ell(d_p)\). Every such \(\ell\) is \(<p\). The total multiplicity of extra classes is at most three, the number of forbidden classes at any \(\ell\ge5\) is at most four, and at 2 and 3 it is at most one (with at most one such extra class combined).

The [half-dimensional lower-bound sieve](https://www.impan.pl/shop/publication/transaction/download/product/102606?download.pdf=#page=4) (Iwaniec, §2.2, Table 2, \(\beta_{1/2}=1\)) with level \(D=p^{1+\epsilon/2}\) leaves \(\gg_\epsilon T/(\log p)^{1/2}\) exponents. Indeed, the inverse Mertens bound just proved holds uniformly for the one-class restrictions. At most three additional classes increase its factor by \(1+O(1/w)\) above \(w\), with a uniform constant as each prime retains at least a fifth of its residues. This gives condition (1.3), a local product \(\gg(\log p)^{-1/2}\), and \(s=\log D/\log p>1\). For squarefree moduli \(d\le D\), each progression-count remainder is at most \(4^3\) by the Chinese remainder theorem, so even with divisor-function weights of fixed degree their sum is \(O(D(\log D)^{O(1)})\). The next lift \(p^{e+1}\mid 2^n+3\) excludes at most \(T/p+1\) values of \(t\), which is smaller than the sifted set. Finally \(n\le M'(T+1)\ll X^{e+1+\epsilon}\). Each fixed \(n\) has only finitely many square-dividing primes, so this produces infinitely many distinct exponents.

## Finite constants certificate

~~~python
from fractions import Fraction as F
from math import gcd, isqrt

def prime(n):
    return n > 1 and all(n % j for j in range(2, isqrt(n)+1))

def phi(n):
    ans, k = n, n
    for j in range(2, isqrt(n)+1):
        if k % j == 0:
            ans -= ans // j
            while k % j == 0: k //= j
    if k > 1: ans -= ans // k
    return ans

lock, B, B2, product = F(0), F(0), F(0), F(1)
for q in filter(prime, range(2, 1001)):
    product *= 1-F(q,q**3-1)
    if q < 5: continue
    d, t, supported = 1, 2 % q, False
    while t != 1:
        supported |= t == q-3
        d, t = d+1, (2*t) % q
    if not supported or pow(2,d,q*q) == 1: continue
    h, a = q*d, 1
    while h % (3*a) == 0: a *= 3
    lock += F(gcd(h,phi(a)),h*phi(h))
    b = F(1,q*(q-1))
    B += b
    B2 += b*b
assert lock + (B**2-B2)/2 + F(1,1000) < F(16,1000)
assert F(879,920)*product*F(999,1000) > F(549,1000)
~~~
