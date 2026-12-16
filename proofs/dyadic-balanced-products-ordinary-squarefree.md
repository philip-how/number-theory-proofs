# Balanced dyadic exponent products with ordinary squares absent

*AI-assisted proof note, 16 December 2026. The large primitive Wieferich squares are not excluded.*

For each fixed \(B\ge2\) there are arbitrarily large \(R\) and sets \(\mathcal R\) of at least \(R^\delta\) distinct primes in \([R,2R)\), with a fixed \(\delta>0\), having the following properties. For **every** product \(n\) of \(B\) distinct primes in \(\mathcal R\), and for every fixed \(s\ge0\):

1. \(2^n-1\) has no ordinary prime-square divisor of any size. The same holds for \(2^{2^s n}+1\) if the fixed Fermat seed \(2^{2^s}+1\) is squarefree.
2. At **every** nontrivial odd-rank limb \(d\mid n\), the primitive prime divisors of order \(d\) for the minus sign, or \(2^{s+1}d\) for the plus sign, exceed
\[
 c_B\, d\log d\,\frac{\log_2 d\,\log_4 d}{(\log_3 d)^2}.
\]
In particular any remaining square divisor belongs to a Wieferich prime above its own limb's cutoff.

There are at least a fixed positive power of \(R^B\) distinct such exponent rows in \([R^B,(2R)^B)\). The proof does not assume a count or distribution theorem for Wieferich primes.

## Simultaneous prime-factor gaps

Take the simultaneous finite-menu cover for powers \(1,\ldots,B\) in the [prime-rank gap proof](dyadic-prime-rank-rankin-gaps.md). Let \(u\bmod M\) be its reduced CRT class **before** adding any large auxiliary prime; \(\log M=O_B(y)\), and for every \(j\le B\) and every multiplier \(k\le L\) some forcing prime in \(M\) divides \(1+2u^j k\). Here
\[
 L\asymp_B y\log y\,\frac{\log_3 y}{(\log_2 y)^2}.
\]
Vary the large auxiliary prime \(Q\in(e^y,2e^y]\) while keeping this same class. Linnik supplies primes \(r\equiv u\bmod M,\ r\equiv1\bmod Q\) with \(e^y<r\le e^{C_B y}\). A given \(r\) works for at most \(O_B(1)\) choices of \(Q\), because all such primes divide \(r-1\). Thus there are \(\gg_B e^y/y\) primes in the same main class. Partition into \(O_B(y)\) dyadic size intervals; one has \(\gg_B e^y/y^2\) of the primes. Use it as \(\mathcal R\). Now \(\log R\asymp_B y\).

For a divisor \(d>1\) of one of the prescribed products, if \(d\) has \(j\) prime factors then \(d\equiv u^j\bmod M\). All \(2dk+1\), \(1\le k\le L\), are therefore composite by the original forcing primes, which are polynomial in \(y\) and smaller than the targets. A primitive prime of order \(d\) or \(2^{s+1}d\) must be \(1\bmod2d\), so it exceeds \(2dL\). Since \(B\) is fixed, \(\log d\asymp_B y\), giving the stated bound.

## Excluding every ordinary square

Call an odd prime \(p\) ordinary if its base-2 order modulo \(p^2\) is \(p\) times its order modulo \(p\). First consider \(2^n-1\), with \(n\) odd. If \(p^2\) divides it and \(p\) is ordinary then the exact order \(d=\operatorname{ord}_p(2)\) is an odd divisor of \(n\) and \(p d\mid n\). In particular \(p\) is a factor of \(n\) and \(d\mid n/p\). The same conclusions hold for the odd rank \(d\) at a square dividing \(2^{2^s n}+1\): its ordinary lifted order would be \(p\,2^{s+1}d\), which can give the plus sign only if \(pd\mid n\).

If \(d>1\), it contains one of the prime factors of \(n\), so \(d\ge R\). But \(p\equiv1\bmod 2d\) would then give \(p\ge2R+1\), impossible since every prime factor of \(n\) is below \(2R\). The minus case \(d=1\) is impossible because no prime divides \(2-1\). For the plus sign \(d=1\) is a fixed seed prime, whereas a square would require that prime to divide \(n\) or be squared already in the seed. For large \(R\) and squarefree seed neither occurs.

This argument in fact allows repetitions among the factors of \(n\) as long as the total multiplicity does not exceed the menu size: the ordinary lifting condition still forces \(p\mid n\), and any nontrivial rank \(d\) still has a prime factor at least \(R\). We took distinct primes to count many distinct squarefree exponent rows. The size estimate follows from \(\binom{|\mathcal R|}{B}\). It remains possible that every resulting value has a larger Wieferich square.
