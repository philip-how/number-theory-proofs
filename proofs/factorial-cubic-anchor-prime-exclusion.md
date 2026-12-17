# Prime divisor exclusion near the cubic factorial anchors

*Research note, 17 December 2026. AI-assisted derivation. This is a local theorem for shifted factorials, not a solution to Erdős #1102.*

Let \(p\equiv1\pmod3\) be prime and \(r=(p-1)/3\). Fix a nonzero integer \(c\) with \(3\nmid c\). For \(X\le p\le2X\) consider the condition \(p\mid n!+c\) at one of the four forms below, with \(1\le s\le\alpha\log X/\log\log X\) and \(\alpha>0\) fixed. The number of primes admitting such an \(s\), in each indicated direction, is at most
\[
\begin{cases}
X^{\max(0,3\alpha-1)+o(1)}, & n=r+s\ \text{or}\ 2r-s,\\
X^{\max(0,3\alpha-1/2)+o(1)}, & n=r-s\ \text{or}\ 2r+s.
\end{cases}
\]
In particular these are density-zero exceptions for \(\alpha<2/3\) in the first pair and \(\alpha<1/2\) in the second. In the narrower ranges \(\alpha<1/3\) and \(\alpha<1/6\), respectively, there are no hits for sufficiently large \(X\). At either exact anchor the number of hits is \(O_c(\sqrt X)\); at \(n=r\) and \(c=1\) there are no hits for \(p\ge7\).

## Cubic factorial congruences

For a primitive cube root of unity \(\zeta\) choose a reduction \(\mathbf Z[\zeta]\to\mathbf F_p\) and a cubic character \(\chi\) that reduces to \(x^{2r}\), with \(\chi(0)=0\). Set \(J=J(\chi,\chi)=a+b\zeta\) and \(L=J+\overline J\). The classical Jacobi norm gives \(J\overline J=p\) and hence
\[
4p=L^2+3b^2,\qquad |L|\le2\sqrt p.
\]
In the trace sum, each nonzero term has trace 2 if it is 1, and \(-1\) otherwise, so \(L\equiv -(p-2)\equiv1\pmod3\). Expanding \(x^{2r}(1-x)^{2r}\), only degree \(3r\) contributes to its sum modulo \(p\), yielding \(J\equiv-\binom{2r}{r}\), nonzero modulo \(p\) in the chosen reduction. Thus \(\overline J\equiv0,\ J\equiv L\pmod p\). Wilson and \(r\) even give \((2r)!\,r!\equiv-1\pmod p\). Consequently
\[
(r!)^3\equiv 1/L,\qquad ((2r)!)^3\equiv-L\pmod p.
\]
The binomial input is classical; see [Cosgrave–Dilcher, Theorem 4](https://www.impan.pl/shop/en/publication/transaction/download/product/83968).

## From factorial contacts to a norm equation

Write \(n!/\mathrm{anchor}!\equiv v/u\pmod p\). For a forward offset the ratio is \(\prod_{i=1}^s(3i-d)/3^s\), where \(d=1\) at \(r\) and \(d=2\) at \(2r\). For a backward offset it is \(3^s/\prod_{i=0}^{s-1}(-3i-d')\), where \(d'=1\) at \(r\) and \(d'=2\) at \(2r\). Each numerator and denominator here is nonzero modulo \(p\) in the indicated ranges.

A hit forces \(FL+B=kp\) with
\[
(F,B)=(c^3u^3,v^3)\quad\text{at }r,\qquad
(F,B)=(v^3,-c^3u^3)\quad\text{at }2r.
\]
This is a necessary condition, not a converse obtained by cubing. For \(s\ge1\) precisely one of \(u,v\) is divisible by 3, while \(3\nmid cL\); thus \(k\ne0\). Completing the square gives
\[
(kL-2F)^2+3(kb)^2=4F^2+4kB.
\]
The right side is positive for a hit: \(b=0\) would force \(4p=L^2\), impossible for a prime. It is of size \(X^{O_{\alpha,c}(1)}\). For each \(s,k\), the number of representations of this integer as \(x^2+3y^2\) is \(X^{o(1)}\) uniformly, by unique factorization in the Eisenstein integers and the ordinary divisor bound. Each representation determines at most one \(p\), since \(k\ne0\) and it determines \(L,b\).

The factorial-like member of \(u,v\) is at most \(\exp(s\log s+O(s))=X^{\alpha+o(1)}\) and the other is \(X^{o(1)}\). In directions \(r+s,2r-s\), \(F=X^{o(1)}\) in absolute value, giving \(|k|\le X^{-1/2+o(1)}+X^{3\alpha-1+o(1)}\). In directions \(r-s,2r+s\), \(B=X^{o(1)}\) in absolute value, giving \(|k|\le X^{3\alpha-1/2+o(1)}+X^{-1+o(1)}\). Summing over the \(X^{o(1)}\) possible offsets proves both conclusions. At an exact anchor \(F,B\) are fixed, so \(k=0\) for large \(X\); this fixes \(L\), and the norm gives \(O_c(\sqrt X)\) possibilities. For \(c=1,n=r\), the congruence \(L\equiv-1\pmod p\) forces \(L=-1\) for \(p\ge7\) since \(2\sqrt p<p-1\), contradicting \(L\equiv1\pmod3\).

The theorem excludes even first-power divisors in the covered strips and therefore excludes prime squares there as well. It gives no conclusion for primes away from the two cubic anchors.