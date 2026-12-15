# Simultaneous factorial prime divisors at nonsplit rational anchors

This note extends the [split rational-anchor argument](factorial-rational-anchor-corridors.md) to simultaneous divisibility across an orbit of anchors. It does **not** give a singleton nonsplit exclusion or settle squarefree values of a fixed shifted factorial.

Fix a denominator $k\ge3$ and a unit $r\bmod k$. Let $G=\langle r\rangle$, $f=|G|$, and $d=\varphi(k)/f$. For $p\equiv r\bmod k$, put $n_t=\lfloor tp/k\rfloor$ for $1\le t<k$. Given $j$, consider all distinct labels $t$ in the orbit $jG$, with fixed nonzero integers $c_t$. Define
$$
E_a=\sum_{b\in aG}(jb\bmod k)-\sum_{b\in G}(jb\bmod k),
\qquad a\in(\mathbb Z/k\mathbb Z)^\times,
$$
using least nonnegative residues. If some $E_a\ne0$, the number of pairs consisting of a prime $p\asymp X$ in the given class and an offset tuple $|h_t|\le H=o(X)$ for which
$$
p\mid (n_t+h_t)!+c_t\qquad\text{for every }t\in jG
$$
is $O_{k,c}(X^{1-1/d}(H+1)^{|jG|+1})$. For a single common offset the exponent of $H+1$ is $2$ instead. In particular these are density-one exclusions for genuine nonsplit *simultaneous* hits, for example at the three anchors $1/7,2/7,4/7$ when $p\equiv2,4\bmod7$ and $H=o(X^{1/8})$ (or $o(X^{1/4})$ at a common offset). At these three anchors there is also a pointwise exclusion for all independent offsets of absolute value at most $(\log p)/(12\log\log p)$.

## 1. Jacobi sums over the residue field

Put $K=\mathbb Q(\zeta_k)$, $L=K^G$, and choose a prime $\mathfrak P$ over $p$. The primes split completely in $L$ and the residue field in $K$ is $\mathbb F_{p^f}$. Use the character $\chi=\omega^{(p^f-1)/k}$ there, for the Teichmüller character $\omega$. Set $U_i=J(\bar\chi^i,\bar\chi)$ for $1\le i\le k-2$. These sums lie in $L$: $\sigma_r$ permutes the summation by Frobenius. The [Gross–Koblitz formula](https://annals.math.princeton.edu/1979/109-3/p06), applied to the Gauss-sum quotient, gives the valuation at coset $aG$ as
$$
v_a(U_i)=\sum_{b\in aG}\left(\left\lfloor\frac{(i+1)b}{k}\right\rfloor-\left\lfloor\frac{ib}{k}\right\rfloor\right).
$$
Indeed the fractional-part digit sum in a Gauss factor at exponent $j$ is $\sum_{b\in aG}\{jb/k\}$; subtract the denominator digit sum and use $\pi^{p-1}=-p$ in the formula.

Put $f_t=n_t!$, $A_j=\prod_{b\in G} f_{jb\bmod k}$, with multiplicities, and $V_i=U_i/(-p)^{v_1(U_i)}$. The normalized Gauss quotient modulo $\mathfrak P$ is
$$
V_i\equiv-\frac{A_{i+1}}{A_i A_1}.
$$
For the gamma factor at $x=t/k$, take $b=tr^{-1}\bmod k$ in $[1,k-1]$. Its residue argument is $a=p-n_b$. By Wilson, $\Gamma_p(a)=(-1)^a(a-1)!\equiv f_b^{-1}$; the $b$'s traverse the same orbit as the $t$'s. This proves the quotient formula.

Write $C_j=\prod_{i<j}V_i$. Telescoping and complementary Wilson $A_1 A_{k-1}\equiv\pm1$ eliminate $A_1$, giving
$$
A_j^k C_{k-1}^j\equiv \epsilon C_j^k\pmod{\mathfrak P},
\qquad\epsilon\in\{-1,1\}. \tag{1}
$$
The difference between the valuations of the two monomials in the $C$'s at a coset $aG$ is $E_a$. Indeed the unnormalized sum is $j\sum_{b\in aG}(b-1)-k\sum_{b\in aG}\lfloor jb/k\rfloor$; subtract its value at $G$. If $-1\in G$, all orbit sums are $fk/2$, so this eliminant does not give a restriction.

## 2. Counting when the exponent vector is nonzero

A prescribed hit at $t$ determines $f_t\bmod p$ to be a fixed rational short product times $-c_t$, with coefficient heights $\exp(O_{k,c}((H+1)\log(H+2)))$. To see this put $b=tr\bmod k$: shifting $n_t$ by offset $h$ applies the product of $(ki-b)/k$, $1\le i\le h$ for $h\ge0$, or the reciprocal of the product for $h<i\le0$ when $h<0$. Thus all the hits prescribe $A_j\equiv\lambda$ for a rational of the same height order.

Use a balanced generator $\alpha$ of the chosen prime of $L$ times a fixed inverse ideal-class representative, as in the split argument. Each $V_i$ is a Laurent monomial in the $d$ conjugate linear forms of $\alpha$, times one of finitely many coefficients: its fractional ideal exponents are the fixed normalized coset valuations above, its archimedean absolute values are $p^{f/2-v_1(U_i)}$, and the remaining unit is bounded at every embedding after balancing. In (1), replace $A_j$ by $\lambda$ and cancel the coordinatewise common Laurent monomial; it is a unit at the chosen prime. The two monomials remaining are distinct by $E\ne0$. On each conjugate-coordinate hyperplane at least one survives, and if both survive they are still distinct because both had zero exponent in that coordinate. Thus the polynomial norm of the cleared binomial is coprime to the field norm polynomial of $\alpha$.

The [monic resultant count](factorial-rational-anchor-corridors.md#counting-by-a-resultant) now applies, with $d$ coordinates of size $O_k(X^{1/d})$. For a fixed offset tuple it gives $O_{k,c}(X^{1-1/d}[1+(H+1)\log(H+2)/\log X])$ primes. Summing the tuples proves the count.

## 3. Pointwise obstructions at quadratic residue orbits

Take $\ell\in\{7,11,19,43,67,163\}$ and $k=\ell$. Suppose $p\bmod\ell$ generates the quadratic-residue subgroup $G$. The fixed field is $L=\mathbb Q(\sqrt{-\ell})$ of class number one, as follows from the Minkowski bound and the inertness of the primes below it. The nonresidue sum minus the residue sum is $\ell$ in each case (the residue sums are $7,22,76,430,1072,6520$, respectively). For $j=1$, (1) therefore has $C_1=1$ and $C_{\ell-1}=\pm\alpha^\ell$, where $\alpha$ is an integral generator of the conjugate prime of norm $p$, a unit at the chosen prime.

For exact labels at all residue anchors, (1) gives $\alpha^\ell A_1^\ell\equiv\pm1$. Because $\ell\nmid p-1$, extraction of the $\ell$-th root gives $\alpha\equiv\pm1/A_1$. Its conjugate vanishes modulo the chosen prime, so the integer trace satisfies
$$
\operatorname{Tr}\alpha\equiv \pm1/\prod_{t\in G}c_t\pmod p.
$$
The rational height here is fixed and $|\operatorname{Tr}\alpha|\le2\sqrt p$; after clearing denominators this is equality for sufficiently large $p$. Thus every label is $\pm1$ and the trace is $\pm1$. The norm identity gives $4p=1+\ell B^2$ with $B$ odd. For $\ell=7$ this is impossible modulo $8$ for odd $p$. For $\ell=43$, it gives $p\equiv1/4\bmod43$, a class of order $7$, not the required $21$. This proves the exact tame exclusions in the two indicated denominators.

For $\ell=7$ and varying offsets, define
$$
S_b(h)=
\begin{cases}
\displaystyle\prod_{i=1}^{h}\frac{7i-b}{7},&h\ge0,\\[4pt]
\displaystyle\left(\prod_{i=h+1}^{0}\frac{7i-b}{7}\right)^{-1},&h<0.
\end{cases}
$$
Index the offsets by $b=tr\bmod7\in\{1,2,4\}$. When every $|h_b|\le(\log p)/(12\log\log p)$, the same trace argument gives the exact rational trace
$$
\operatorname{Tr}\alpha=\pm\frac{\prod_b S_b(h_b)}{\prod_t c_t}.
$$
Indeed the numerator and denominator have size at most $p^{1/4+o(1)}$, so clearing denominators still gives an integer difference of size $o(p)$. The trace must be an even integer: if it were odd, the quadratic norm identity $4p=(\operatorname{Tr}\alpha)^2+7B^2$ makes $B$ odd and is impossible modulo $8$. Dividing by an integer label product cannot turn a non-even-integer product of short factors into an even integer.

If $\sum_b h_b>0$, the product already has negative $7$-adic valuation. Otherwise put $M=\max(0,\max_b(-h_b))$; each positive offset is at most $2M$. For a deepest negative offset at residue $b$, we claim that if $M\ge29$ there is a prime $q=7i+b$ with $0\le i<M$ and $3q>14M$. For $M\ge747$ use [Cullinan and Hajir, Theorem 1 and Table 1](https://faculty.bard.edu/cullinan/papers/prescribed_submitted.pdf) at $x=5M$; for $29\le M<747$ the short finite check below suffices. The prime $q$ occurs in a denominator and cannot occur in a positive numerator $7i-b'$: such a numerator is below $14M<3q$, so it would have to be $q$ or $2q$. The residues of $q,2q$ are squares modulo seven, whereas $-b'$ is a nonsquare. Thus the product is nonintegral. For $M\le28$, every $h_b\in[-28,56]$; the following complete integer check handles all these tuples.

~~~python
from fractions import Fraction as Q
from math import isqrt, prod

def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n)+1))

for M in range(29, 747):
    for b in (1, 2, 4):
        assert any(3*(7*i+b) > 14*M and prime(7*i+b) for i in range(M))

def short(b, h):
    if h >= 0:
        return Q(prod(7*i-b for i in range(1, h+1)), 7**h)
    return Q(7**(-h), prod(7*i-b for i in range(h+1, 1)))

S = {b: {h: short(b, h) for h in range(-28, 57)} for b in (1, 2, 4)}
for a in range(-28, 57):
    for b in range(-28, 57):
        for c in range(-28, min(56, -a-b)+1):
            assert (S[1][a]*S[2][b]*S[4][c]/2).denominator != 1
~~~

Thus all independent offsets in the stated logarithmic window are excluded for the three denominator-seven anchors, of either sign.

## 4. Both complementary orbits cannot have simultaneous square hits

Keep the six denominators of Section 3. Write $D_t=H_{n_t}-W_p$ in $\mathbb F_p$, where $W_p=((p-1)!+1)/p$ is the Wilson quotient. Complementary Wilson modulo $p^2$ gives
$$
n_t!\,(p-1-n_t)!\equiv(-1)^{n_t+1}(1+pD_t)\pmod{p^2}.
$$
If all exact anchors in both complementary orbits have square hits with fixed integer labels, the tame product forces the labels to be $\pm1$ and the square product then forces every $D_t=0$.

At each argument $x=t/k$ and $a=p-n_b$ as in Section 1, the gamma lift is
$$
\Gamma_p(x)\equiv f_b^{-1}(1+(b/k)pD_b)\pmod{p^2}.
$$
For a direct check, $\Gamma_p(a) f_b\equiv1+pD_b$ by complementary Wilson. Each block of length $p$ in the gamma product contributes a factor $1+p(H_{a-1}-W_p)$ modulo $p^2$: expand the nonmultiple factors in the block and use $\sum_{i=1}^{p-1}1/i=0\bmod p$. The same formula with exponent $z\in\mathbb Z_p$ follows by continuity for a shift $pz$. Here $x-a=-(1-b/k)p$ and $H_{a-1}=H_{n_b}\bmod p$, giving the stated lift. Thus when all $D_t=0$, every normalized Jacobi congruence used to get (1) is valid unchanged modulo $\mathfrak P^2$.

We obtain $\alpha^\ell\equiv\pm1\bmod\mathfrak P^2$ because the labels are $\pm1$. Extraction is still unique, since the local unit group has order $p(p-1)$, coprime to $\ell$ for large $p$ in the indicated classes. Then
$$
\operatorname{Tr}\alpha=\alpha+p/\alpha\equiv\pm(1+p)\pmod{p^2},
$$
impossible for an integer of absolute value at most $2\sqrt p$ when $p$ is large. This is an obstruction to simultaneous actual square divisibility, not an exclusion for a generic individual anchor.
