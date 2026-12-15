# A 33.04% lower density of base-2 non-Wieferich primes

Using a second digit in the low-prime blocks of the [determinant proof](non-wieferich-density.pdf), and retaining the five-scale tail estimate of the [previous supplement](non-wieferich-density-tail-certificate.md), gives
$$
 \liminf_{X\to\infty}
 \frac{\#\{p\le X: p>2,\ 2^{p-1}\not\equiv1\pmod {p^2}\}}{\pi(X)}
 >0.33045769.
$$
This is an absolute lower bound, not an assertion about the existence of the density. It does not bound the Wieferich primes at prescribed multiplicative ranks.

## The second digit of a complete block

Use $n,J_1,J_2,K,L,A_n$ from the [determinant proof](../source/non-wieferich-density.tex). Fix an odd prime $\epsilon n<p\le n$ for fixed $\epsilon>0$ and large $n$. At $p$, remove the unit parts of the row and column scalers and apply the row normalization $L_{ab}=K_{ab}/(-2a)$ wherever $p\nmid a$. This gives $p^2L$ there and leaves the determinant valuation unchanged. The zero-residue block is kept in its original row normalization and is independent of the other blocks modulo $p$.

Put $J=\lfloor n/p\rfloor$ and $d=\operatorname{dist}(n/p,\mathbb Z)$. For each *odd* $x$ with $0<x<pd$, the block of indices congruent to $\pm x\bmod p$ is complete: it consists of $x$ and $jp-x,jp+x$ for $1\le j\le J$. Index it by $k=-J,\dots,J$ using
$$
 a_k=s_k(x+kp),\qquad s_k=\operatorname{sgn}(k)\ (k\ne0),\quad s_0=1.
$$
Set $U_k=pJ_1(a_k)$ and $V_k=p^2J_2(a_k)$. The pole-count rule in the determinant proof shows that the retained pole sums agree between $jp-x$ and $jp+x$. Since $x$ is odd, the possible third-integer endpoints $j\pm1/3$ have the wrong parity and are not retained. The half-integer endpoints are not crossed because $x<p/2$. Thus $V_k=V_{-k}\bmod p^2$; the nonpole terms have a factor $p^2$. Also $V_0=0\bmod p^2$.

For $U_k$, one needs the nonpole terms as well. Write
$$
 f_\xi(a)=(a+\xi)^{-1}+(a+2-\xi)^{-1}.
$$
The difference of $J_1$ between $jp-x$ and $jp+x$ is the sum of $f_{1/2}(a)-f_{1/3}(a)$ at $a=jp-x+2r$, $0\le r<x$. All denominators in these increments are units: for $\xi=1/2$ the numerators of the fractional parts have magnitude $<p$ after subtracting the $jp$ part; for $\xi=1/3$ they are even (since $x$ is odd) and have magnitude $<2p$. For each $\xi$, pairing the first summand at $r$ with the second at $x-1-r$ gives denominators opposite modulo $p$. Thus the increment sum vanishes modulo $p$, giving $U_k=U_{-k}\bmod p^2$.

Multiply row and column $k$ in this block by the unit $1+kp/(2x)$. Off the diagonal, the formula for the unscaled entry is
$$
 \frac{U_k-U_l}{(k-l)(2x+(k+l)p)}.
$$
The two unit factors cancel the $(k+l)p$ term modulo $p^2$. On the diagonal, the square of the unit factor cancels the $kp$ term in $-s_kV_k/(2(x+kp))$ to the same precision. The reduced entries are therefore
$$
 \frac{U_k-U_l}{2x(k-l)}\quad(k\ne l),\qquad
 -\frac{s_kV_k}{2x}\quad(k=l),
 \pmod {p^2}.
$$
Reflection $k\mapsto-k$ negates the block, including to this second digit.

## Coupling between blocks

Modulo $p$, all these odd-$x$ blocks have the same profile up to the unit factor $1/(2x)$: their pole contributions depend on $k$ and parity, not on $x$ inside the stated range. Reflection has $+1$-eigenspace of dimension $J+1$ and $-1$-eigenspace of dimension $J$, so there is a nonzero $+1$ kernel vector for the common profile. Fix one such vector and lift it evenly in $\mathbb Z_p$ in all the odd blocks. Its quadratic pairing within one block is zero modulo $p^2$ by the reflection calculation.

Between distinct blocks $x,y$ the first digit is zero, and after division by $p$ the entries modulo $p$ have form
$$
 \frac{U_k^{(0)}-U_l^{(0)}}{x^2-y^2}
$$
where $U^{(0)}$ is the common mod-$p$ pole profile. Multiplying by the coordinates of the same vector on both sides gives zero, since the summed numerator is antisymmetric in $k,l$. Thus the $N$ chosen vectors, one for each selected block, give left and right null subspaces of the first digit with zero pairing in the second digit.

For clarity, if the full first digit has nullity $\nu$, eliminate an invertible complement over $\mathbb Z_p$. The remaining $\nu$-square matrix is divisible by $p$. After division by $p$, its reduction is the second-digit form between the full left and right kernels: the eliminated cross terms between lifted kernel vectors and the complement are divisible by $p^2$. In bases extending the chosen vectors its upper $N$-square block is zero, so this second matrix has rank at most $2(\nu-N)$. Therefore
$$
 v_p(\det A_n)\ge\nu+\max(0,2N-\nu)\ge 2N
                  =p\,\operatorname{dist}(n/p,\mathbb Z)+O(1).
$$
This uses only a lower bound on the first nullity and does not require any unselected block to have full rank.

## The new height budget

The integrated low-prime contribution is now
$$
 G_2=\int_0^1u\,\operatorname{dist}(1/u,\mathbb Z)\,du
     =\frac32-2\log 2.
$$
This is twice the $b=1/2$ component of the integral evaluated in the determinant proof. As before, first restrict to $p>\epsilon n$ to use the prime number theorem, then let $\epsilon$ tend to zero. Subtracting $G_2$ and the same 2-adic contribution from the original height bound gives $H_2=7/4+\log 2$. The high-prime pivots and kernel $v(t)$ are unchanged, so the lower weighted mass in equation (11) becomes
$$
 \Delta_2=\frac{50}{11}-\frac74-\log 2.
$$

The previous five-scale supplement gives the lower relative density
$$
 \frac{500}{327}\left(
 \frac{\Delta_2}{12}\frac{5287}{3456}
 -\frac{121}{4080}
 -\frac{142294539}{6400000000}\right)
 >\frac{33045769}{10^8}.
$$
The final strict inequality is rationally certified below using the series for $\log 2$; the exact integral and tail fractions are verified in the previous supplement.

~~~python
from fractions import Fraction as Q

ln2_upper = 2*sum(Q(1, (2*j+1)*3**(2*j+1)) for j in range(20))
ln2_upper += Q(2, 41*3**41) / Q(8,9)
assert ln2_upper < Q(693147180560, 10**12)
delta_lower = Q(50,11) - Q(7,4) - ln2_upper
density = (delta_lower*Q(5287,3456)/12
           - Q(121,4080) - Q(142294539,6400000000)) / Q(327,500)
assert density > Q(33045769, 10**8)
~~~
