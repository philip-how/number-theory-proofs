# Separation of two factors of a shifted factorial with small cofactor

*AI-assisted proof note, 22 December 2026. The character-sum result is unconditional; the subsequent exponential improvement assumes Dirichlet GRH. Two square-lift primes at one reflected factorial parent are covered by this ordinary-divisor restriction only when their remaining cofactor is small.*

Fix a positive integer \(c\). Suppose
\[
m!+c=kab,\qquad k\ge1,\quad a,b\text{ distinct positive odd integers}.
\]
Write \(s=(a+b)/2,\ \delta=|a-b|/2\ge1\) and \(D=k^2\delta^2+kc\). Then
\[
(ks)^2=km!+D.
\tag{1}
\]
Whenever \(D\) is nonsquare, for every fixed \(\epsilon>0\) and all sufficiently large \(m\),
\[
D>m^{4\sqrt{\mathrm e}-\epsilon},
\qquad
k|a-b|>m^{2\sqrt{\mathrm e}-\epsilon}.
\tag{2}
\]
Here \(\mathrm e=\exp(1)\), and the threshold may depend on \(c,\epsilon\). For \(c=1\) or \(2\) the nonsquare condition always holds. Under Dirichlet GRH, the stronger conclusion is
\[
\log\big(k|a-b|\big)\gg_c\sqrt m.
\tag{3}
\]

## Square exceptions

If \(D\) is a square, it is \((k\delta+j)^2\) with \(j\ge1\), and
\[
c=2\delta j+j^2/k,\qquad k\mid j^2.
\]
Consequently \(2\delta\le c-1\) and \(j\le(c-1)/(2\delta)\), so both \(k\) and \(\delta\) are bounded in terms of \(c\). There are no such exceptions for \(c=1,2\). This describes the possible square exceptions at the level of the discriminant; it does not assert that any of the corresponding factorizations actually occur for arbitrarily large \(m\).

## Unconditional bound

Suppose to the contrary that \(D\le m^B\) on an unbounded sequence, for some fixed \(B<4\sqrt{\mathrm e}\). Put \(y=m/(4B+10)\). For every prime \(\ell\le y\), for sufficiently large \(m\),
\[
v_\ell(m!)\ge v_\ell(D)+3.
\]
For \(\ell\le\sqrt m\) this follows from \(v_\ell(m!)\ge\lfloor\sqrt m\rfloor\) and \(v_\ell(D)\le B\log m/\log2\). For larger \(\ell\le y\), it follows from \(\lfloor m/\ell\rfloor\ge4B+9\) and \(v_\ell(D)\le2B\).

By (1), the valuation of \(D\) at such a prime is even, and its unit part is a local square. At 2 the valuation gap of at least three ensures that its odd unit part is a square modulo 8. Therefore the positive squarefree part \(q\) of \(D\) is an odd squarefree integer congruent to 1 modulo 8, and the nonprincipal primitive quadratic character \(\chi\) of conductor \(q\) has \(\chi(\ell)=1\) for all primes \(\ell\le y\). Here \(q>1\) since \(D\) is nonsquare. In particular \(q\) tends to infinity along the putative sequence: any fixed nonprincipal character has some prime on which it is not 1.

Choose a small fixed \(\eta>0\) and \(x=q^{1/4+\eta}\). Since \(q\le D\le m^B\), we may choose \(\eta\) so that \(\log y/\log x>1/\sqrt{\mathrm e}+\nu\) for a fixed \(\nu>0\) and all sufficiently large \(m\). Every \(y\)-smooth integer at most \(x\) has character 1. If \(x>y\), the number of the other integers is at most
\[
x\sum_{y<\ell\le x}\frac1\ell
=x\left(\log\frac{\log x}{\log y}+o(1)\right)
\le(1/2-\rho)x
\]
for fixed \(\rho>0\), by Mertens' theorem for primes. If \(x\le y\), all integers at most \(x\) have character 1. In either case the character sum up to \(x\) is bounded below by a fixed positive multiple of \(x\). Burgess's character-sum bound for primitive characters of cube-free modulus gives \(o(x)\) when \(x=q^{1/4+\eta}\), a contradiction. This is the classical argument yielding the exponent \(1/(4\sqrt{\mathrm e})\) in the least quadratic nonresidue problem; see Granville and Soundararajan, [Large character sums, pretentious characters, Burgess's theorem and the location of zeros](https://dms.umontreal.ca/~andrew/PDFpre/burgess.pdf), introduction. The conductor here is squarefree, as required for the indicated Burgess range.

This proves the bound on \(D\). Since \(k,\delta\ge1\) and \(c\) is fixed, \(D\le(1+c)(k\delta)^2\), so the stated slightly slack exponent for \(k|a-b|\) follows, by first using a smaller exponent slack for \(D\).

## Exponential bound under Dirichlet GRH

Let \(q>1\) now denote the fundamental discriminant of the positive nonsquare \(D\), so \(q\le4D\). Let \(\chi\) be its primitive quadratic character. For every odd prime \(\ell\le m\) not dividing \(D\), (1) implies \(\chi(\ell)=1\). The prime divisors of \(2D\) have total log weight at most \(\log(2D)\).

Use the fixed smooth weight \(w(t)=t(1-t)^2\) on \(0\le t\le1\) and zero for \(t>1\). Its Mellin transform is
\[
\widehat w(z)=\frac{2}{(z+1)(z+2)(z+3)} .
\]
The prime number theorem gives \(\sum_{\ell\le m}\log\ell\,w(\ell/m)=(\int_0^1 w(t)\,dt+o(1))m\). The prime powers with exponent at least two contribute \(o(m)\), and all primes for which the character may differ from 1 cost \(O(\log(2D))\). Thus
\[
\sum_{n\le m}\Lambda(n)\chi(n)w(n/m)
\ge(1/12-o(1))m-O(\log(2D)).
\tag{4}
\]
Under Dirichlet GRH the same sum is \(O(\sqrt m\log(2q))\). Indeed, integrate \(-L'/L(z,\chi)\,m^z\widehat w(z)\) on a line to the right of 1 and shift to \(\Re z=-1/2\). The primitive nonprincipal character has no pole at 1. On GRH each nontrivial zero contributes \(O(\sqrt m/(1+|\gamma|)^3)\); the standard unit-height zero count is \(O(\log(q(2+|\gamma|)))\), making the total \(O(\sqrt m\log(2q))\). The trivial zero at zero, if present, has bounded contribution, and the left-line integral is \(O(m^{-1/2}\log(2q))\) by the functional equation and the decay of the Mellin transform. Contour shifts can be taken at heights away from zeros before passing to the limit.

If \(\log D\) is already a fixed positive multiple of \(m\), (3) follows immediately. Otherwise comparing (4) with this upper bound, using \(q\le4D\), yields \(\log D\gg\sqrt m\). The elementary inequality between \(D\) and \((k\delta)^2\) then gives (3).

## Scope for Erdős #1102

Both prime factors attached to a common reflected factorial parent divide the parent's ordinary shifted factorial, so they obey this bound. For intermediate primes, however, the remaining cofactor \(k\) can be far larger than either bound requires. This proves no scarcity of double-lift parents in the relevant unrestricted range, and no fixed-shift squarefreeness result.
