# Growing prime-power rank cutoffs and structured cofactor exclusions

*AI-assisted proof note, December 2026. Both restrictions are on actual primitive prime factors. They do not establish squarefreeness of a Fermat slice.*

For an eligible prime \(p\), write its exact base-two order as \(Qd\) with \(Q=2^{s+1}\) and \(d\) odd. Thus \(p=1+Qmd\) for a normalized cofactor \(m\ge1\). An actual square in a primitive factor of \(2^{2^s d}+1\), at \(p>Qd\), requires the same exact order and the Wieferich property. We exclude certain ranges or cofactor shapes even for first-power primitive factors.

## Growing pure prime-power ranks

Fix an odd prime \(r\), a color \(s\), and a fixed positive initial height \(a_0\) (either parity may be chosen). There are infinitely many growing heights \(a\) for which every integer \(1+Qmr^a\) with
\[
 1\le m\le c\,\frac{\log a\,\log\log a}{\log\log\log a}
\tag{1}
\]
is composite, for some \(c>0\) depending on \(r,s,a_0\). The same bound can hold simultaneously for any prescribed finite set of pairs \((r,s)\) with a common \(a_0\). This differs from increasing \(r\) with a fixed layer: the prime \(r\) is fixed while the layer height \(a\) grows.

For an integer cutoff \(M\), let \(H=Qr^{a_0}\) and inspect the markers \(N_m=1+Hm\), \(m\le M\). If \(N_m\) is composite, a prime divisor \(\ell\le\sqrt{HM+1}\) is prime to \(r\), and \(\operatorname{ord}_\ell(r)\) divides \(\ell-1\). If \(N_m\) is prime, \(\operatorname{ord}_{N_m}(r)\mid Hm\). Consequently it is enough to take the height \(a\equiv a_0\bmod A\), where
\[
 A=2H\operatorname{lcm}(1,\ldots,\lfloor\sqrt{HM+1}\rfloor)
       \operatorname{lcm}\{m\le M:1+Hm\text{ is prime}\}.
\]
Then each \(1+Qmr^a\) with \(a>a_0\) has a proper divisor from the corresponding marker, and the parity of \(a_0\) is preserved.

To bound the last lcm, contributions from prime powers at most \(Y=M/\log M\) have total at most \(\psi(Y)\ll Y\), and powers of exponent at least two above \(Y\) cost \(O(\sqrt M\log M)\). A prime \(\ell>Y\) in that lcm gives \(m=k\ell\), \(k\le\log M\), where \(\ell\) and \(Hk\ell+1\) are both prime. The [two-linear upper-bound sieve](https://www.ford126.web.illinois.edu/wwwpapers/HR_shift.pdf) gives \(O((Hk/\varphi(Hk))(M/k)/\log^2 M)\) choices for each \(k\), since \(M/k\ge M/\log M\). Weighting by \(\log M\) and summing over \(k\le\log M\) gives \(O_H(M\log\log M/\log M)\), using \(\sum_{k\le Z}1/\varphi(k)\ll\log(2Z)\). Therefore \(\log A\ll_H M\log\log M/\log M\). Choose \(a=a_0+A\) to obtain (1); for finitely many \((r,s)\) take a common multiple, whose log costs at most the sum of the individual bounds. At any large height cutoff \(X\), choosing \(M\) a sufficiently small constant times \(\log X\log\log X/\log\log\log X\) makes \(A\le X^\kappa\) for any fixed prescribed \(0<\kappa<1\), giving at least a constant times \(X^{1-\kappa}\) heights \(a\le X\) with this \(M\)-cutoff. It is only a top-layer statement: an earlier square in the same ray can still divide the full term.

## Higher residue characters for structured cofactors

Write \(d=d_0 z^2\) with \(d_0\) squarefree and odd.

- **Cubic.** If \(3\nmid d\) and \(Q m d_0=3v^2\) with \(3\nmid v\), no such \(p\) is primitive. Indeed \(p=1+3(vz)^2\), and \(\operatorname{ord}_p(2)=Qd\) would force 2 to be a cube as \(3\mid p-1\) but \(3\nmid Qd\). By [Gauss's cubic criterion, as recorded by Alderson](https://doi.org/10.1017/S030500410007715X), 2 is a cube exactly when \(p=x^2+27y^2\). The integral representation of a prime as \(x^2+3y^2\) is unique up to signs; this follows by comparison of the two prime factors in the Eisenstein integers, where the nontrivial unit rotations from integral coordinates of opposite parity give half-integral coordinates. Here the coefficient \(vz\) is not divisible by \(3\), excluding the required representation.
- **Dyadic square shapes.** Suppose \(Qm d_0=2^{2b}v^2\) with \(v\) odd and \(b\ge1\), so \(p=1+(2^b v z)^2\) with \(vz\) odd. Then \(v_2(\operatorname{ord}_p(2))\) is exactly \(2,3,4\) for \(b=1,2,3\), respectively, and is at most \(2b-3\) for \(b\ge4\). Indeed the quadratic character at \(b=1\) is negative; the [quartic Gauss rule and octic Reuschle rule in Whiteman, Theorems 1 and 2](https://doi.org/10.4153/CJM-1954-035-8) give quartic but not octic at \(b=3\), quadratic but not quartic at \(b=2\), and octic when \(b\ge4\). Compare the resulting value or upper bound with the required \(s+1\).
- **Sixteenth-power refinement.** If \(p=1+w^4\) with \(4\mid w\), then 2 is a sixteenth power modulo \(p\). Use \(p=1+(w^2)^2=(1-w^2)^2+2w^2\). The octic hypothesis of [Whiteman's Theorem 3](https://doi.org/10.4153/CJM-1954-035-8) holds and its parity condition compares \(w^2/16\) with \(w/4\); they have the same parity. Thus at these shapes \(v_2(\operatorname{ord}_p 2)\le 4v_2(w)-4\), a stricter bound than the octic condition. Conversely take \(v\equiv0\bmod4\), \(v\equiv\pm3\bmod17\), and \(B=(v^2+144)/17\). Then \(p=1+B^2=(B-17)^2+2v^2\). One has \(16\mid B\), and \(B/16+v/4\) is odd, by reducing \(17B=v^2+144\) modulo 32. If \(p\) is prime, 2 is octic but not a sixteenth power, so \(v_2(\operatorname{ord}_p(2))=2v_2(B)-3\) exactly. This gives a second explicit parametrized family with an exact required color.

These restrictions can apply at unbounded values of \(m\); they are restrictions to thin cofactor shapes and do not assert that primes exist in every listed shape. They also do not remove a square inherited from an earlier layer.

## A complementary cutoff valid at every height of the ray

For each fixed \(S\ge0\) there are arbitrarily large odd primes \(r\) such that, for all colors \(0\le s\le S\) and **every** height \(a\ge1\), no primitive factor has normalized cofactor \(m\le c_S\log r\). To see this, for all \(m\le M\) take the product without repetition of a prime divisor of \(1+2^{s+1}m\), choosing that number itself when prime, and call the product \(L\). If \(r\equiv1\bmod L\), every \(1+2^{s+1}mr^a\) is a strictly larger multiple of the corresponding marker prime. For each fixed \(S\), \(\log L=O_S(M)\). [Linnik's least-prime theorem](https://encyclopediaofmath.org/wiki/Linnik_theorem) therefore supplies a prime \(r\equiv1\bmod L\) with \(\log r=O_S(M)\). Since the prime markers include all odd primes at most \(2M+1\), these \(r\) grow unboundedly with \(M\).

For precision, \(\log L=(S+2+o(1))M\) with the least-divisor choices. Composite markers contribute only the primes through \(\sqrt{2^{S+1}M+1}\). The union of prime markers counts the odd primes through \(2M+1\), and on each subsequent interval \((2^sM+1,2^{s+1}M+1]\), \(1\le s\le S\), it counts exactly the primes congruent to \(1\bmod 2^{s+1}\). The prime number theorem in these fixed progressions gives the constant. This bound is narrower than (1), but it is simultaneous through all ancestor and descendant heights; a low-cofactor primitive factor cannot be inherited from another height on these rays.
