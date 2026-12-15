# Nearby reflected high-power divisors of shifted factorials

Fix an odd prime $p$ and the reflection $n'=p-1-n$. Say that $n$ starts a reflected pair at depth $e\ge2$ if both $n!+c$ and $n'!+d$ are divisible by $p^e$, with nonzero integer shifts and $p>|cd|+1$. Then necessarily $c,d\in\{1,-1\}$ with $cd=(-1)^{n+1}$.

Two distinct reflected pairs cannot have starting rows at distance at most $e$. If $e$ is odd, distance $e+1$ is also impossible. Here the two orientations of the same reflected pair are not considered distinct. In particular distinct reflected cube pairs cannot start within four rows of one another. These restrictions concern actual divisibility at intermediate primes, but require both reflected hits; they do not exclude isolated prime powers.

## The finite-difference obstruction

Wilson reflection gives the exact identity
$$
 (p-1)!=(-1)^n n!\,n'!\prod_{j=1}^n(1-p/j).
$$
Reduction modulo $p$ gives $cd=(-1)^{n+1}$ because of the size restriction. Reduction modulo $p^e$ then shows that $\prod_{j\le n}(1-p/j)\equiv-(p-1)!\bmod p^e$ at every start. For two starts $n,n+h$, with $n+h\le p-1$, divide these congruences to obtain
$$
 P_h(n-p)\equiv P_h(n)\pmod{p^e},\qquad
 P_h(z)=\prod_{j=1}^h(z+j). \tag{1}
$$
For $h=1$ the difference is $-p$, impossible. For $h\ge2$, put $u_j=(n+j)/p\in(0,1)$. Then $\prod u_j+\prod(1-u_j)<1$, by bounding each product by its first factor. Thus $|P_h(n-p)-P_h(n)|<p^h$. For $h\le e$ the difference in (1) must vanish exactly. It cannot vanish for odd $h$ because the two products have opposite signs. For even $h$, one product increases and the other decreases with $n$, so equality occurs only at $n=(p-h-1)/2$, in which case the two starts are reflections of each other.

For even $h\ge4$ this argument reaches $h=e+1$. Put $t=n-(p-h-1)/2$ and $A_j=(p-h-1)/2+j$. Write $F(t)=\prod_j(A_j+t)$. Now (1) is $F(t)\equiv F(-t)\bmod p^e$. If $t=0$ the two rows are reflections. Otherwise $2t$ is a unit modulo $p$ and the positive integer
$$
 G(t)=\frac{F(t)-F(-t)}{2t}
$$
must be divisible by $p^e$. The $A_j$ have arithmetic mean $p/2$, so Maclaurin's inequality for elementary symmetric sums gives
$$
 G(t)\le \frac{(p/2+|t|)^h-(p/2-|t|)^h}{2|t|}<p^{h-1}.
$$
For the last inequality, the middle expression is an increasing polynomial in $t^2$ for even $h\ge4$, and its value at $|t|=p/2$ is $p^{h-1}$. Since $|t|<p/2$, this is a contradiction whenever $e\ge h-1$.

## A derivative constraint for reflected cubes

For $e\ge3$, divide the difference in (1) by $p$ and center at $z=n-p/2$. Expanding symmetrically shows
$$
 \frac{P_h(z+p/2)-P_h(z-p/2)}p\equiv P'_h(z)\pmod{p^2}.
$$
All the discarded terms contain $p^2$, since the Taylor coefficients have denominators that are powers of two after centering. Thus $P'_h(n-p/2)\equiv0\bmod p^2$. For any fixed gap $h$ this congruence excludes two distinct reflected pairs with $|n-p/2|\le c_h p^{2/(h-1)}$, for sufficiently small $c_h>0$: the cleared integer $2^{h-1}P'_h(n-p/2)$ has absolute value less than $p^2$ and would have to vanish. The only half-integral root is the center $-(h+1)/2$ for even $h$. Indeed away from a pole a root of $P'_h$ makes the sum of the reciprocals of $z+j$ zero. For a strict half-integer $z$ the positive and negative magnitudes on the two sides are consecutive half-integers starting at $1/2$, so their reciprocal sums agree only when there are equally many. The center again corresponds to the same reflected pair. For even $h>2$ one may first factor out this center (a $p$-unit away from reflection), giving the wider window $c_h p^{2/(h-2)}$ by the same size argument.

For three starting rows $n,n+h,n+h+l$, these derivative constraints give a common root of $P'_h(z)$ and $P'_l(z+h)$ modulo $p^2$. The case $h=1$ or $l=1$ is already excluded. These polynomials are coprime over $\mathbb C$: their derivative roots are real and lie between consecutive roots of their respective linear factors, in disjoint intervals. Their resultant is nonzero and has logarithmic size $O(hl\log(h+l+2))$ by the Sylvester determinant. Distinct starting values modulo $p$ each contribute at least two to its $p$-adic valuation: evaluating the image of the Sylvester map at the common roots gives independent coordinates by Vandermonde, all divisible by $p^2$. This gives a prime-averaged restriction on short clusters of reflected cube hits, not on singleton hits.
