# Shifted factorials in six interior prime windows

*AI-assisted proof note. This rules out a sparse part of the prime range on almost all rows, not all square divisors of a fixed shift.*

Fix nonzero integer c. For (h,d) in {(1,4),(3,4),(1,3),(2,3),(1,6),(5,6)}, count pairs X≤n<2X, p prime, p≡1 mod d, |n−h(p−1)/d|≤H≤X/10, p|n!+c. The count is O_c(√X[(H+1)+(H+1)^2 log(2+H)/log X]). This counts even ordinary owners, hence true square owners, unconditionally. It gives density zero at H=o(X^1/4) and a power saving at H≤X^(1/4−ε), the latter sufficient even among prime physical rows. This does not cover other p residue classes, most other intermediate p, or solve a fixed shift.

## Shifts

For p=dm+1 and n=km+t, let A/B=n!/(km)! in F_p, as a product or inverse product of the factors (dj−k)/d. Choose nonzero integers A,B of logarithmic size O_d((1+|t|)log(2+|t|)); they depend only on k,d,t, not p. Then at an owner F=(km)!≡−cB/A. For n=p−1−km+t use the same shift integers (with d−k in place of k), and Wilson gives (p−1−km)!·F≡(−1)^(km+1). Thus at an owner F≡(−1)^(km) A/(cB). In each case denote the ratio E/G, allowing both possible parity signs.

## Quartiles

For p=4m+1 choose π above p in Z[i] and quartic χ reducing to x^m, χ(0)=0. J=J(χ,χ)=a+ib has norm p by the classical Jacobi–Gauss norm identity (see [Lemmermeyer’s account of Jacobi’s method](https://arxiv.org/abs/1108.6066)), and J≡0 mod π by summing the polynomial of degree 2m. Its conjugate reduces to a single power-sum term x^(4m) of x^(3m)(1−x)^(3m), giving −(−1)^m binom(3m,m)=−binom(2m,m). So 2a≡−binom(2m,m). Wilson gives ((2m)!)²≡−1; hence 4a²F^4≡−1 for F=m!. With F≡E/G, we get p|(2E²a)²+G⁴. Since p=a²+b², this yields p|2E²b±G² for one sign. Each b has |b|≪√X. An integer factor that vanishes exactly gives a single b per t and sign, thus at most O(√X) p through their representation a²+b².

## Thirds and sixths

For p=6m+1 choose π above p in Z[ζ₆] and sextic χ reducing to x^m. Put J₃=J(χ²,χ²), J₆=J(χ,χ). Both have norm p and vanish at π (their reduced polynomial sums have degrees 4m and 2m), so the principal ideals coincide and J₆=εJ₃ for a unit ε with ε⁶=1. Let U=Tr J₃, T=Tr J₆. The reductions of the conjugates at π have unique contributing exponent 6m. For J₃ this gives U≡−binom(4m,2m)≡((2m)!)^(−3), since (4m)!(2m)!≡−1 by Wilson. For J₆, T≡−(−1)^m binom(5m,m)=−binom(2m,m). Also T≡εbar U so T³≡±U³.
* Thirds (and reflections): F=(2m)!, p|E³U−G³.
* Sixths (and reflections): F=m!, UT³≡−F^(−6), so p|E⁶U⁴±G⁶.
In all cases |U|≤2√p; a fixed exact-zero U gives O(√X) possible p because writing J₃=a+bω gives 4p=U²+3b². There are at most one or four such U per sign, respectively.

## Count

For fixed t the b or U menu has O(√X) integers, as p≍X. Each nonzero integer expression contributes O_c(1+(1+|t|)log(2+|t|)/log X) possible primes p≍X by the prime divisor size bound; exact-zero contributions are included by the separate norm arguments. One p determines n for fixed t. Sum over |t|≤H. Negative and positive t are both included without an effective-H assumption beyond H≤X/10. At nearby d=8, even a descended Q(√−2) Jacobi trace linking (2m)!/(m!)² still leaves a separate Gaussian trace controlling (2m)!, so this one-dimensional count does not directly extend.

## Logarithmic windows: exact trace constraints

The divisibilities become integer equalities in thinner windows. Write \(t=n-h(p-1)/d\), \(u=|t|\), and fix \(c\).
In both quartile bands, if \(|t|\le\eta\log X/\log\log X\) for fixed \(\eta<1/4\), then
\[
 |2E^2 b\pm G^2|\ll_c X^{1/2+2\eta+o(1)}=o(p).
\]
Hence the selected expression is zero, so \(|b|=G^2/(2E^2)\). This sharply limits possible offsets:
- First quartile \(n=(p-1)/4+t\). For \(t\ge0\), \(A/B=\prod_{j=1}^t(4j-1)/4^t\), so \(G^2/(2E^2)=A^2/(2c^2 B^2)\) is not an integer. For \(t=-u<0\), \(A/B=(-4)^u/\prod_{j=0}^{u-1}(4j+1)\). If \(u\ge2\), the denominator is divisible by 5 and again the ratio is not integral. The only remaining possibility is \(t=-1\), \(|c|\in\{1,2\}\) and \(|b|=8/c^2\).
- Third quartile \(n=3(p-1)/4+t\). The required value is \(c^2B^2/(2A^2)\). For \(t>0\) this requires \(\prod_{j=1}^t(4j-3)\mid c\). For \(t=0\) it requires \(2\mid c\). For \(t<0\), it requires \(v_2(c)\ge 2u+1\) since \(A\) is a signed \(4^u\) and \(B\) is odd.

Thus for any fixed \(c\) only a finite list of explicit offsets and Gaussian traces can support owners in the two quartile windows. In the first quartile, the list is empty when \(|c|\notin\{1,2\}\).

For the two thirds bands the same proof applies with \(\eta<1/6\), since \(|E^3U-G^3|\ll_c X^{1/2+3\eta+o(1)}\). The exact condition is \(U=G^3/E^3\).
- First third \(n=(p-1)/3+t\). For \(t>0\), \(A/B=\prod_{j=1}^t(3j-1)/3^t\), which cannot make \(G^3/E^3=(A/(-cB))^3\) integral. For \(t=-u<0\), \(A/B=(-3)^u/\prod_{j=0}^{u-1}(3j+1)\), so \(u\ge2\) is impossible because the denominator is divisible by 4. The remaining possibilities are \(t=0, |c|=1\) or \(t=-1, |c|\in\{1,3\}\).
- Second third \(n=2(p-1)/3+t\). At \(t>0\) the exact trace requires \(\prod_{j=1}^t(3j-2)\mid c\); at \(t<0\) it requires \(v_3(c)\ge u\). At \(t=0\) it simply forces \(U=(c/E_0)^3\) where \(E_0=\pm1\) is the Wilson sign in the expression for \(F\).

These are necessary conditions, not assertions that any of the exceptional Gaussian or Eisenstein prime families actually attain the factorial residue.
