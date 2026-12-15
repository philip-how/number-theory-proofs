# Large prime divisors of nearby shifted factorials

This note proves a short-interval multiplicity bound for the same prime or prime power dividing several shifted factorials. It also rules out isolated large prime divisors near any fixed linear slope on a density-one set, not just at special rational anchors. It does not show that any fixed shifted factorial is squarefree infinitely often.

## A resultant obstruction to three hits

Let $c\ne 0$ be an integer, $a,b,e\ge1$, and $p>n+a+b$ a prime. Suppose $p^e$ divides one of the two shifts $m!\pm c$ at each of $m=n,n+a,n+a+b$, with signs allowed to vary. Then
$$
 e\log p\le ab\log(a+b+1).
$$
Indeed $p\nmid c$ (the factorials are units), and cancelling the shifts between successive rows gives
$$
 P(x)=\prod_{j=1}^{a}(x+j)-\epsilon,\qquad
 Q(x)=\prod_{j=1}^{b}(x+a+j)-\eta,\qquad
 P(n)\equiv Q(n)\equiv0\pmod {p^e},
$$
for some $\epsilon,\eta\in\{1,-1\}$. The integer resultant is an integer-polynomial combination of $P,Q$, so it is divisible by $p^e$.

To see that the resultant is nonzero, suppose $z$ is a common complex root. In each of the disjoint blocks of factors at least one has absolute value at most one. Their indices differ by at most two. If they differ by two, equality in the triangle inequality forces $z$ to be the negative of the intervening index, making one of the factors zero. Hence the indices are $a,a+1$. With $u=-z-a$, we have $|u|,|1-u|\le1$ and $0<\operatorname{Re}u<1$ (the endpoints $u=0,1$ would make a factor zero). The products then give
$$
 |u|\le 1/(a-1)!,\qquad |1-u|\le1/(b-1)!.
$$
The bounds are strict when the corresponding lengths exceed one. If both lengths are at least three, they contradict $1\le |u|+|1-u|$. If either is one, the corresponding factor has modulus one and equals $1$ or $-1$; no such non-endpoint lies in the lens for $u$ or for $1-u$ on the real line. If either is two, interchange $u$ and $1-u$ as needed. The equation for the length-two block is $u(u+1)=\pm1$. Only $t=(\sqrt 5-1)/2$ lies in the lens. For the other block, length at least four is impossible since $1-t>1/6$; lengths two and three give respective absolute products $3-4t$ and $13-19t$, neither equal to one.

Every root of $P$ lies within distance one of some $-j$ with $1\le j\le a$. Consequently at a root $z$ we have $|Q(z)|\le(a+b)^b+1\le(a+b+1)^b$. Multiplication over the $a$ roots proves the bound.

For every fixed $e\ge1$ and $0<K<\sqrt{8e}$, consider an interval of factorial indices of length at most
$$
 H=K\sqrt{\log X/\log\log X}
$$
with all indices at least $X$. Any prime $p$ can meet at most two indices in that interval at which $p$ exceeds the index and $p^e\mid m!\pm c$. Otherwise the three indices supply $p>X$ and
$$
 ab\log(a+b+1)\le (H^2/4)\log(H+1)
   =(K^2/8+o(1))\log X< e\log p.
$$
In particular a prime need not exceed the *entire* interval, only each index that it hits.

## A simultaneous finite menu of shifts

Fix an integer $B\ge1$, and allow any nonzero shift with $|c|\le B$ at each row. Choose an integer $L=L(B)$ such that $B4^{d-1}/(d-1)!<1/3$ for every $d\ge L$. The same intervals have at most $2L$ hits per prime, uniformly over the whole menu, once $X$ is large enough.

For the proof, if a rising product of length $d$ equals a complex number of absolute value at most $B$, pick a nearest index $i$ to its argument $-z$. For every $j\ne i$, $|z+j|\ge |j-i|/2$. It follows that
$$
 |z+i|\le \frac{B\,2^{d-1}}{(i-1)!(d-i)!}
 \le \frac{B\,4^{d-1}}{(d-1)!}.
$$
If both adjacent block lengths are at least $L$, the complex roots for the two blocks lie in disjoint disks of radius $1/3$ around their respective negative indices. For shifts $c_0,c_1,c_2$ at the three rows, use the integral polynomials $c_0\prod_{j=1}^a(x+j)-c_1$ and $c_1\prod_{j=1}^b(x+a+j)-c_2$. Their nonzero resultant has absolute value at most
$$
 B^{a+b}(a+b+B+1)^{ab}.
$$
Indeed the first polynomial has leading coefficient of modulus at most $B$ and its roots are within distance $B$ of a negative index; the second polynomial evaluated at any such root has modulus at most $B(a+b+B+1)^b$. The resulting extra term $H\log B$ is $o(\log X)$. With $2L+1$ hits, use hits numbered $1,L+1,2L+1$ to make both gaps at least $L$.

## Exclusion around a general slope

Fix $\lambda\ge1$ and the finite shift menu above. Let $w=w(X)\ge1$, and consider $n\in[X,2X]$ for which there is a prime $p>n$ with
$$
 |p-\lambda n|\le w,\qquad p^e\mid n!+c
$$
for some allowed $c$. Partition the exponent interval into blocks of length $\lfloor H\rfloor$. In each block all such primes lie in an interval of length $O_\lambda(H+w)$. The uniform short-interval upper bound $\pi(u+v)-\pi(u)\ll v/\log v$ (the $q=1$ case of [Montgomery–Vaughan's Brun–Titchmarsh inequality](https://doi.org/10.1112/S0025579300004708)) and the hit cap give
$$
 \#\{n\in[X,2X]:\text{a hit}\}
 \ll_{\lambda,B,e,K}\frac{X}{H}\frac{H+w}{\log(H+w)}.
$$
Thus there are $O(X/\log\log X)$ exceptions when $w=O(H)$, and $o(X)$ exceptions whenever $w=o(\sqrt{\log X\,\log\log X})$. The argument uses neither integrality nor rationality of $\lambda$. It also works for a different center function in each dyadic interval, provided its oscillation in each length-$H$ block is at most $DH$ and $DH+w=o(H\log H)$, where $D$ bounds the center's local slope. These are exclusions along prescribed narrow regions, not control of all primes $p>n$.

## Slowly growing shift menus

The bound also holds simultaneously over all nonzero integer shifts of absolute value at most $B=B(X)$ when
$$
 \log(2B)=o(\log\log X\,\log\log\log X).
$$
Use $H=k\sqrt{\log X/(\log\log X+\log(2B))}$ with a sufficiently small positive fixed $k$. Then $\log H\sim\frac12\log\log X$; the resultant estimate is less than $\log X$ on taking logarithms, since the $H\log B$ term is $o(\log X)$ and the other term is bounded by $(H^2/4)\log(H+B+1)$. By Stirling one can take $L\ll 1+\log(2B)/\log\log(3B)=o(\log H)$. With width $w=O(H)$, the prime-counting argument now gives $O(XL/\log H)=o(X)$ exceptional rows, uniformly over the whole growing menu. For instance, $B=(\log X)^C$ for any fixed $C>0$ gives $O_C(X/\log\log\log X)$ exceptions for width $O(\sqrt{\log X/\log\log X})$. As before, the assertion concerns $p>n$; it also applies without change to a shift chosen separately at every row within the allowed range.
