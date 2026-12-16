# Exact ideal orders for negatively shifted powers

*AI-assisted proof note, 16 December 2026. A theorem about actual parity kernels, not about squarefree infinitude. In particular the negatively shifted sequences here are not positive translates of \(2^j+1\).*

Let \(C,w\) be fixed positive odd integers with \(C\) squarefree. For sufficiently large \(n\), write
\[
 2^n-Cw^2=D_n y^2,\qquad D_n>0\text{ squarefree},
 \qquad K_n=\mathbb Q(\sqrt{-C D_n}).
\]
Then either prime above \(2\) has order \(2(n-2)\) in the class group if \(C>1\), and order \(n-2\) if \(C=1\). Consequently the parity kernels \(D_n\) are eventually pairwise distinct. The exceptions can be confined to a finite effective set. For two shifts the exact answers, starting at \(n=3\), are:

- \(2^n-1\): the order is \(n-2\) except at \(n=6\), where it is \(1\). The only repeated parity kernel is \(7\), at \(n=3,6\). The exact Mersenne ideal order was already proved by [de Weger](https://math.deweger.net/papers/%5B54%5DdW-RamNagSrg-Int%5B2014%5D.pdf); the argument below recovers it by the same descent used for other shifts.
- \(2^n-3\): the order is \(2(n-2)\) except at \(n=7,16\), where it is \(2,4\), respectively. The only collisions are the pairs \(3,7\) and \(4,16\), with kernels \(5\) and \(13\).

## Ramified ideal and the possible defect

Put \(D=D_n,\ L=n-2\). For \(n\ge3\) the discriminant \(-CD\) is squarefree and congruent to \(1\bmod8\): indeed \((C,D)=1\) and \(D\equiv-C\bmod8\). Thus \(2\) splits. The algebraic integer
\[
 \gamma=(Cw+y\sqrt{-CD})/2
\]
has norm \(C2^L\) and odd trace. Exactly one dyadic prime \(\mathfrak p\) occurs, and
\[
 (\gamma)=\mathfrak c\,\mathfrak p^L,\qquad
 \mathfrak c^2=(C),\quad \mathrm N\mathfrak c=C,
\]
where \(\mathfrak c\) is the product of the ramified ideals over \(C\). Indeed at each prime over \(C\) the radical term has valuation one and the rational term has valuation at least two; the odd denominator is a unit there. The norm and the odd trace determine the dyadic factor. We may discard bounded \(n\) with \(D=1\), by the [pointwise kernel bound](shifted-powers-pointwise-square-kernel.md); alternatively \(y^2+Cw^2=2^n\) reduces to a two-term effective \(S\)-unit equation in a fixed number field. In what follows the only units are \(\pm1\), since \(-CD\equiv1\bmod8\), \(D>1\).

For \(C>1,\ D>1\), the ideal \(\mathfrak c\) is not principal. A generator of norm \(C\) would have trace \(Cz\) (at every ramified prime over \(C\) both it and its conjugate vanish), and hence give \(Cz^2+Dv^2=4\) with \(z,v\in\mathbb Z\). Neither summand alone can equal \(4\) for odd squarefree \(C,D>1\), and if both are nonzero their sum exceeds \(4\). Thus if \(t\) is the order of \([\mathfrak p]\), then \(t\mid2L,\ t\nmid L\); the defect \(2L/t\) is odd.

If an odd prime \(s\) divides this defect, then \([\mathfrak p]^{L/s}\) is the same element of order two as \([\mathfrak p]^L\). Choose \(\beta\) generating the principal ideal \(\mathfrak c\mathfrak p^{L/s}\). Its norm is \(CT\), \(T=2^{L/s}\), and its trace is \(Cb\) with \(b\in\mathbb Z\). Comparison of ideals gives
\[
 \beta^s=\pm C^{(s-1)/2}\gamma .
\]
If \(C=1\) the same equation holds whenever an odd prime \(s\) divides the defect \(L/t\), taking \((\beta)=\mathfrak p^{L/s}\).

## Odd defects and Lehmer numbers

For odd \(s\), the power sum of the two roots with trace \(Cb\) and product \(CT\), divided by \(C^{(s+1)/2}\), is
\[
 W_{s,C,b}(T)=
 \sum_{j=0}^{(s-1)/2}
 (-1)^j\frac{s}{s-j}\binom{s-j}{j}
 C^{(s-1)/2-j} T^j b^{s-2j}.
\]
This identity also follows by the usual power-sum recurrence. The trace above gives \(W_{s,C,b}(T)=\pm w\), and all terms contain \(b\). Hence \(0\ne b\mid w\).

The pair \((\beta/\sqrt C,-\bar\beta/\sqrt C)\) is a Lehmer pair. Its squared sum is \(Cb^2-4T\), its product is \(-T\), and these are nonzero coprime integers since \(C,b\) are odd and \(T\) is a power of two. Its entries are algebraic integers: up to signs they satisfy \(Z^4+(2T-Cb^2)Z^2+T^2=0\). Their ratio is not torsion, since the ratio of the dyadic parts of the conjugate ideals is nontrivial. Its odd \(s\)-th Lehmer number is \(\pm w/b\).

By [Bilu–Hanrot–Voutier, Theorem 1.4](https://oskar-bordeaux.fr/handle/20.500.12278/166397), if \(s>30\) this term has a primitive prime divisor \(p\), so \(p\mid w\). In this case \(s\mid p-1\) or \(s\mid p+1\). For clarity, at a prime above \(p\) the two entries are units (their product is a power of two and \(w\) is odd), and primitivity excludes a zero denominator in the odd Lehmer term. Their ratio therefore has exact multiplicative order \(s\), since \(s\) is prime. The ratio and its inverse solve a quadratic with coefficients in \(\mathbb F_p\) because the sum of the ratio and its inverse is the reduction of \(((\alpha+\beta')^2-2\alpha\beta')/(\alpha\beta')\). Frobenius either fixes or inverts the ratio, giving the assertion. It follows that \(s\le\max(30,\max_{p\mid w}(p+1))\), omitting the inner maximum if \(w=1\).

There are only finitely many allowable \(s,b\); the nonconstant polynomial \(W_{s,C,b}(T)\) takes the values \(\pm w\) at finitely many integers \(T\), effectively searchable by a root bound. This confines every odd prime defect to a finite effective set of \(n\). For \(C>1\) it completes the argument. When \(C=1\), an even defect means \(\gamma=\pm\beta^2\) for a generator of \(\mathfrak p^{L/2}\). The trace then gives \(B^2-2^{L/2+1}=\pm w\) with integer \(B\). For an even exponent on the power of two use a difference of two squares. For an odd exponent write \(B^2-2X^2=\pm w\) with \(X\) a power of two: the factors \(B\pm X\sqrt2\) have fixed norm up to sign, and their difference is supported over 2. Dividing by their difference gives a two-term \(S\)-unit equation with support above \(2w\) in the fixed field \(\mathbb Q(\sqrt2)\). The [effective two-term \(S\)-unit theorem](https://matwbn.icm.edu.pl/ksiazki/aa/aa74/aa7416.pdf) bounds its solutions and hence \(L\). This disposes of even defects as well.

## The two exact cases

When \(w=1\), \(b=\pm1\). Changing \(b\) changes only the sign, so take \(b=1\). For \(C=3\), every candidate odd \(s\) belongs to \(\{3,5,7,11,13,17,19,23,29\}\); if \(W_{s,3,1}(T)=\pm1\) then \(T\) divides \(3^{(s-1)/2}\mp1\), a nonzero integer. The finite checks give \((s,T)=(5,2),(7,4)\), both with sign \(-1\). These give \(n=7,16\). Since \(2^7-3=5\cdot5^2\) and \(2^{16}-3=13\cdot71^2\), their ideals have the orders of the kernels at \(n=3,4\), namely \(2,4\).

For \(C=w=1\) and odd \(s\), \(W_{s,1,1}(T)-1\), divided by \(T\), has constant term \(-s\), an odd integer; it cannot vanish at an even \(T\). If \(W_{s,1,1}(T)=-1\), then \(T\mid2\) and we need only test \(T=2\) for those same primes \(s\); there is no solution. An even defect requires \(B^2=2^{L/2+1}\pm1\). For the plus sign factor \((B-1)(B+1)\); for the minus sign use \(B^2\equiv1\bmod8\). The only case with even positive \(L\) is \(B^2=9,\ L=4\), i.e. \(n=6\), with kernel \(7\) and a dyadic prime generated by \((1+\sqrt{-7})/2\) of norm \(2\).

The finite odd checks above can be reproduced with integer arithmetic:
~~~python
from math import comb
primes = (3,5,7,11,13,17,19,23,29)
def W(s, C, T):
    return sum((-1)**j * (s*comb(s-j,j)//(s-j))
               * C**((s-1)//2-j) * T**j
               for j in range((s-1)//2+1))
hits = []
for s in primes:
    for sign in (1,-1):
        z = abs(3**((s-1)//2)-sign)
        T = 2
        while z % T == 0:
            if W(s,3,T) == sign:
                hits.append((s,T,sign))
            T *= 2
assert hits == [(5,2,-1),(7,4,-1)]
assert all(W(s,1,2) != -1 for s in primes)
~~~

Equality of positive squarefree kernels gives equality of quadratic fields, so the two conjugate dyadic primes have equal orders at both indices. The stated exact collision lists follow from the order formulas.

An even negative shift \(-2^j Cw^2\) reduces to the odd shift at exponent \(n-j\), after factoring out \(2^j\). Its parity kernel is \(2^{j\bmod 2}D_{n-j}\); the ideal-order conclusion applies to the normalized field \(\mathbb Q(\sqrt{-C D_{n-j}})\) and still implies eventual distinctness for the original kernels.

## Fixed odd bases

For an odd fixed base \(A\ge3\) coprime to \(Cw\), write \(A^n-Cw^2=D y^2\). Use \(\gamma=Cw+y\sqrt{-CD}\), of norm \(CA^n\) and trace \(2Cw\). Every prime dividing \(A\) splits, since \(y\sqrt{-CD}\) reduces to one of \(\pm Cw\) there. Only one orientation occurs in \((\gamma)\) for each such prime. Put \(\mathfrak b=\prod_{p\mid A}\mathfrak p_p^{v_p(A)}\) with these orientations. Then \((\gamma)=\mathfrak c\mathfrak b^n\). The proof is unchanged with \(n\) in place of \(L\), trace \(2Cw\), \(b\mid 2w\), and \(T=A^{n/s}\). The Lehmer pair still has coprime integer data, since \(A\) is coprime to \(2Cw\). Primitive divisors of the finite numbers \(\pm 2w/b\) again bound odd defects by the same ratio argument, which also works in characteristic \(2\). When \(C=1\), an even defect reduces to \(B^2-2A^{n/2}=\pm2w\). Separating the parity of \(n/2\) gives the same effective two-term \(S\)-unit argument over \(\mathbb Q(\sqrt2)\) or \(\mathbb Q(\sqrt{2A})\). Hence eventually the order of \([\mathfrak b]\) is \(2n\) if \(C>1\), and \(n\) if \(C=1\). For any fixed kernel there are at most \(2^{\omega(A)-1}\) possible orientation choices up to conjugation, so this is also an upper bound on its eventual multiplicity. In particular for odd prime-power bases the kernels are eventually distinct.


For \(A\) odd and \(3\nmid A\), the shift \(-3\) has **no** defect on any row with \(D=\operatorname{sf}(A^n-3)>1\). Here \(b\mid2\) and \(T=A^{n/s}\) is odd and at least \(3\). If \(|b|=1\), the power sum recurrence at trace \(3\) and norm \(3T\) has residues \(0,1,1\) periodically modulo 2, so \(W_{s,3,1}(T)\) cannot equal \(\pm2\) unless \(s=3\). At \(s=3\) it is \(3-3T\), still impossible. If \(|b|=2\), division by \(b\) gives \(W_{s,12,1}(T)=\pm1\). Thus \(T\) divides \(12^{(s-1)/2}\mp1\). There are no roots among the divisors \(T\ge3\) for the listed odd \(s\), as an extension of the earlier exact check verifies:
~~~python
def divisors(x):
    ds = [1]
    p = 2
    while p*p <= x:
        if x % p == 0:
            old, power = ds[:], 1
            while x % p == 0:
                x //= p
                power *= p
                ds.extend(power*d for d in old)
        p += 1
    if x > 1:
        ds += [x*d for d in ds[:]]
    return ds
for s in primes:
    for sign in (1,-1):
        for T in divisors(12**((s-1)//2)-sign):
            assert T < 3 or W(s,12,T) != sign
~~~
The oriented ideal order is therefore exactly \(2n\) on these rows, and the multiplicity bound by orientation applies without a large-index cutoff once \(D>1\). In fact \(D=1\) cannot occur for \(n\ge2\): for \(n=2\), factor the difference of squares equal to \(3\); for \(n\ge3\) use [Cohn's resolution of \(x^2+3=y^n\)](https://doi.org/10.1017/S0017089500009757). Hence for an odd prime-power base coprime to \(3\) every parity kernel of \(A^n-3\) is distinct (including an index-one kernel equal to \(1\), when it occurs).

These conclusions constrain the kernel through a class-group order. They do not force the square part to be \(1\).
