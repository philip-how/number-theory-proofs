# Individual square hits at factorial sixths with a rational phase

*AI-assisted proof note, December 2026. This controls actual square hits with restricted phases, not generic squarefreeness of a fixed factorial translate.*

Fix a nonzero integer \(c\) and integer offset \(s\). Let \(p=6h+1>3\) be prime and \(n=h+s\). Set \(R=H_n-W_p\bmod p\), where \(H_n=\sum_{i=1}^n1/i\bmod p\) and \(W_p=((p-1)!+1)/p\). If a rational \(a/b\), in lowest terms with \(b>0\) and \(p\nmid b\), represents \(R\), write \(H=\max(2,|a|,b)\). We prove:

1. For \(p\equiv1\bmod12\), any \(p^2\mid n!+c\) requires \(H\gg_{c,s}(\log p)^{1/25600}\) for **every** representative. In particular, each fixed rational phase allows only finitely many primes in this class.
2. For \(p\in[X,2X]\) in that class, the count with some representative \(|a|\le X^\rho,\ b\le X^\delta\) is \(O_{c,s,\epsilon}(X^{\rho+2\delta+\epsilon})\) for \(0\le\rho,\delta\le1\). For \(p\equiv7\bmod12\) the same bound holds with an additional \(O_{c,s}(\sqrt X)\) from an explicit possible exception.

## Two norm equations at an individual hit

Write \(4p=L^2+27M^2\), with the cubic Jacobi trace convention \(L\equiv1\bmod3\), and let \(\sigma=(-1)^{h+1}\). Neither \(L\) nor \(M\) is zero when \(p>3\). Let \(C_s\) be the nominal factorial transfer from \(h\) to \(h+s\), replacing \(h+i\) by \((6i-1)/6\), using reciprocal products if \(s<0\). Write \(-c/C_s=u/v\) in lowest terms with \(v>0\), and set \(A=u^6,\ B=v^6\). For all sufficiently large \(p\), no denominator or fixed nonzero numerator used here is divisible by \(p\).

The [sixth-anchor congruence](factorial-jacobi-anchor-square-gates.md) at \(h\), together with the expansion of the transfer quotient \(n!/(h!C_s)\equiv1+(p/6)(H_n-H_h)\bmod p^2\), gives at an actual hit
\[
 A L^4\equiv\sigma B(1+p(R+4/L^2))\pmod{p^2}.
\]
Indeed the sixth power of the transfer quotient contributes \(p(H_n-H_h)\); inserting \(n!\equiv-c\bmod p^2\) leaves the stated normalized digit. Put \(K=(A L^4-\sigma B)/p\), so \(K\equiv\sigma B R+4A L^2\bmod p\). For \(R\equiv a/b\) this shows that
\[
 j=(27bA(LM)^2+\sigma b B+\sigma a Bp)/p^2
\]
is integral, using \(27M^2=4p-L^2\). Equivalently,
\[
 \begin{aligned}
 27bA(LM)^2&=jp^2-\sigma aBp-\sigma bB,\\
 bA(L^2-27M^2)^2&=(16bA-4j)p^2+4\sigma aBp+4\sigma bB.
 \end{aligned}
\]
These equations involve one actual contact; no reflected companion is assumed.

For \(j\ne0\), completing the square in the first gives
\[
 (2jp-\sigma aB)^2-108jbA(LM)^2=a^2B^2+4\sigma j bB.
\]
Its right side cannot vanish at a hit. If \(\sigma=+1\), a zero requires \(j<0\) and then the left side is positive. If \(\sigma=-1\), a zero gives \(108jbA=27a^2AB\), nonsquare because \(AB\) is a sixth power, again impossible since \(LM\ne0\). For \(j=0\), completion in the second equation gives
\[
 (8bAp+\sigma aB)^2-(2bA(L^2-27M^2))^2=a^2B^2-16\sigma b^2AB .
\]
A zero on its right requires \(\sigma=+1\) and \(|a|/b=4|u/v|^3\). The definition of \(j\) forces \(a<0\). The norm factors then show \(\min(L^2,27M^2)=|u/v|^{-3}\), for large \(p\). This forces one fixed trace or ordinate and accounts for \(O_{c,s}(\sqrt X)\) primes.

All other norm equations have at most \(O_\epsilon(X^\epsilon)\) possibilities per \((a,b,j)\) when coefficients and variables are polynomially bounded. In the nonsquare case use the ideal factorization of the nonzero right side in the maximal quadratic order: the number of principal ideals is at most divisor-function size, and the unit orbit of a generator has \(O(\log X)\) possible representatives at polynomially bounded height (real quadratic fundamental units are bounded away from one). The negative-discriminant case has finitely many units uniformly, and the nonzero square-discriminant case is ordinary integer factorization. In the parameter ranges of assertion 2, the definition of \(j\) gives \(j=O_{c,s}(b+1)\). Summing over \((a,b,j)\) proves the count.

## Effective exclusion of fixed rational phases at even sixths

Now let \(\sigma=-1\). If \(p\) is at most a fixed multiple of \(H+1\), the desired logarithmic lower bound is immediate. Otherwise \(0\le j\le4bA\); this follows from \(0\le27(LM)^2\le4p^2\) and \((|a|Bp+bB)/p^2<1\). Define
\[
 Q_1(P)=jP^2+aBP+bB,\qquad Q_2(P)=(16bA-4j)P^2-4aBP-4bB .
\]
Then \(3Q_1(p)Q_2(p)=[9bA\, LM(L^2-27M^2)]^2\). The polynomials are coprime because \(4Q_1+Q_2=16bAP^2\) and neither vanishes at zero. The completed norm excludes any double root of \(Q_1\) when quadratic, and the discriminant of a quadratic \(Q_2\) is positive. The product has degree 3 or 4: at an endpoint \(j=0\) or \(4bA\), the only possible degree drop would have \(a=0\). Then \(j=0\) would force \(27A(LM)^2=B\), impossible since \(B/A\) is a square, and \(j=4bA\) gives \(Q_2(p)<0\).

Thus \(p\) is an integral coordinate on a squarefree cubic or quartic with coefficient size \(O_{c,s}(H^2)\). Over \(\mathbb Q\) with integral coordinates, [Bérczes–Evertse–Győry, Theorem 2.2](https://arxiv.org/pdf/1301.7168) gives \(\log p\ll_{c,s}H^{25600}\) (the coefficient-height exponent is at most \(50\cdot4^4\) before substituting \(O_{c,s}(H^2)\)). This proves assertion 1, without a conjecture on how actual phases are distributed.
