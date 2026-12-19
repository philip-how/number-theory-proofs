# Higher perfect powers in normalized shifted factorials

*AI-assisted proof note. Unconditional. A perfect power is much more restrictive than an integer having some prime-square divisor.*

Write \(C\mid n!\) and \(N=n!/C\). Define the fixed constant
\[
 \kappa_4=\log2+\frac{L'(1,\chi_4)}{L(1,\chi_4)}
                   +2\sum_{p\equiv3\bmod4}\frac{\log p}{p^2-1}
             >\log2,
\]
where \(\chi_4\) is the nonprincipal character modulo \(4\). Fix \(\kappa<\kappa_4\). For every sufficiently large \(n\), uniformly for \(C\le\exp(\kappa n)\):
- \(N\) is not a sum of two coprime positive equal powers with exponent at least two.
- \(N\) is not a difference of two coprime positive equal powers with exponent at least three.

The classical case \(C=1\) goes back to [Erdős–Obláth](https://www.renyi.hu/~p_erdos/1937-09.pdf), with the fourth-power case completed by [Pollack–Shapiro](https://doi.org/10.1002/cpa.3160260303). The point here is uniformity over a class of moving factorial divisors, with a concrete sufficient fourth-power threshold. No sharpness of that sufficient threshold is asserted.

## Odd factors of the exponent

It is enough to take the exponent to be an odd prime \(r\) if the original exponent has any odd factor. Suppose \(N=x^r-y^r\) with \(x>y>0\), or \(N=x^r+y^r\), with \((x,y)=1\). A prime \(q\mid N\), \(q\ne r\), with \(q\not\equiv1\bmod r\), divides \(x-y\) in the difference case and \(x+y\) in the sum case. In either case its full valuation of \(N\) is in that linear factor: reduction of the cyclotomic quotient at the relevant root is \(r\) times a unit.

Uniformly for odd prime \(r\), the excluded primes \(q=r\) or \(q\equiv1\bmod r\) carry at most \((0.56+o(1))n\log n\) factorial valuation mass. For \(r>(\log n)^3\), the elementary sum over all integers \(q=1+jr\) gives \(\sum_{q\le n}\log q/(q-1)\ll(\log n)^2/r=o(\log n)\) on that progression. For \(r\le(\log n)^3\), primes up to \(n^{1/10}\) cost at most \((0.1+o(1))\log n\) in this sum without a progression restriction. Above that cutoff, Siegel–Walfisz and partial summation give \((0.9/(r-1)+o(1))\log n\), uniformly since the modulus is polylogarithmic in the summation range. The single prime \(r\) costs \(O(n)\) in full factorial mass. Multiplying the weight estimates by \(n\) bounds the excluded valuation mass by Legendre's formula.

Removing the divisor \(C\) costs only \(O(n)\) in log mass. The linear factor therefore has log size at least \((0.44-o(1))n\log n\). But \(x^r-y^r\ge(x-y)^r\), and \((x+y)^r\le 2^{r-1}(x^r+y^r)\); either linear factor has log size at most \(\log N/r+\log2\). This is a contradiction since \(r\ge3\).

## Square sums and fourth-power differences

A coprime sum of two even powers has no prime divisor congruent to \(3\bmod4\), by reducing to a sum of squares. The full factorial mass from those primes is \((1/2+o(1))n\log n\), far too much to remove using \(C\). This covers all remaining sums.

For a remaining difference with exponent greater than two, a power-of-two reduction leaves \(N=x^4-y^4=(x^2-y^2)(x^2+y^2)\). For the two possible parities, if \(N\) is even, the two variables are odd and \(v_2(x^2+y^2)=1\); if \(N\) is odd then its \(2\)-adic mass is zero. In either case all \(2\)-adic mass of \(N\) except at most \(\log2\) is in \(x^2-y^2\). Also every prime \(p\equiv3\bmod4\) has its full mass there, by coprimality.

For the fixed character \(\chi=\chi_4\), one has
\[
 \frac1n\sum_p\chi(p)v_p(n!)\log p\longrightarrow
 \sum_p\frac{\chi(p)\log p}{p-1}
   =-\frac{L'(1,\chi)}{L(1,\chi)}
            -2\sum_{\chi(p)=-1}\frac{\log p}{p^2-1}
   =:C_4.
\]
To justify the limit, for the powers \(p^j\) with \(j\ge2\), replacing floors by their arguments has total error \(O(\sqrt n\log n)\) plus a convergent tail \(o(n)\). For the first power the floor error is the sum against the fractional part of \(n/p\). Primes at most \(n/M\) cost \(O(n/M)\), and above \(n/M\) that function has bounded total variation for fixed \(M\); the prime number theorem in progressions makes the sum \(o_M(n)\). Then let \(M\to\infty\). The Euler product gives the identity for \(C_4\). Also \(L'(1,\chi)>0\): its alternating series after the zero term at 1 starts positively with \((\log3)/3\), and subsequent absolute terms decrease to zero. Thus \(C_4<0\).

The mass of the primes \(p\equiv3\bmod4\) together with 2 in \(N\) is at least
\[
                 \tfrac12\log N+\tfrac12\big((\log2-C_4)n-\log C\big)-o(n).
\]
Indeed their factorial mass is \(\tfrac12\log(n!)+\tfrac12(v_2(n!)\log2-C_4n)+o(n)\); removing \(C\) costs at most \(\log C\), and \(v_2(n!)=n+O(\log n)\). For \(\kappa<\kappa_4\) this forces \(\log(x^2-y^2)>\tfrac12\log N\) after allowing the possible \(\log2\) loss. That is impossible since \(x^2-y^2<x^2+y^2\).

## Shifted factorials themselves

If \(C=|c|\mid n!/\operatorname{rad}(n!)\) and \(C\le\exp(\kappa n)\) in the above range, then \(n!+c\) cannot be a perfect \(k\)-th power for any \(k>2\), for sufficiently large \(n\). Indeed the valuation at each prime dividing \(C\) is exactly its valuation in \(C\), by strict factorial divisibility. A perfect \(k\)-th power would therefore force \(C\) itself to be a \(k\)-th power and would reduce to \(N+1=z^k\) or \(N-1=z^k\), both excluded above. In particular this holds uniformly for all fixed signed nonzero shifts, and all polynomially bounded shifts in the strict-divisor range. A number which is not a pure higher power can still contain many prime-square factors, so this does not resolve the squarefree-infinitude question.
