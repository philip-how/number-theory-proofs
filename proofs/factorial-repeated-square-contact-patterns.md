# Reused square divisors of shifted factorials

These restrictions concern actual values $n!+c$ for a fixed nonzero integer $c$. They exclude several patterns in which one prime square recurs, not isolated square factors and not an entire case of Erdős #1102. Research and proof drafting were AI-assisted.

## Widening midpoint classification

Put $m=(p-1)/2$, and suppose first that $p\equiv3\bmod4$. Write $\sigma=m!\bmod p$ as $1$ or $-1$ and $T_p=W_p+2q_p(2)\bmod p$, the Wilson quotient plus twice the base-2 Fermat quotient. For each fixed $c\ne0$ and $\epsilon>0$, throughout
$$
 |n-m|\le(1-\epsilon)\frac{\log p}{\log\log p}
$$
and for all sufficiently large $p$, the only possibilities for $p^2\mid n!+c$ are:
- $n=m,\ c=-\sigma,\ T_p=0$;
- $n=m-1,\ c=2\sigma,\ T_p=2$.

To prove this, for $h\ge1$, the residues of $(m-h)!$ and $(m+h)!$ are respectively $\sigma(-1)^h2^h/(2h-1)!!$ and $\sigma(2h-1)!!/2^h$. After clearing denominators, their putative equality to $-c$ is an equality over the integers, since its difference has size less than $p$ in the stated strip. The odd denominator on the lower side and the power-of-two denominator on the upper side leave just $c=-\sigma$ at the midpoint and $c=2\sigma$ one place below. Wilson reflection and $H_m\equiv-2q_p(2)\bmod p$ give
$$
 (m!)^2\equiv1-pT_p\pmod {p^2}.
$$
The correct sign of $m!\bmod p$ selects a unique lift from its square. At the midpoint its required lift is $\sigma$; one below it is $\sigma(1-p)$. This gives the two exact tests. If $p\equiv1\bmod4$, Wilson reflection instead gives $(m!)^2=-1\bmod p$; compare the squared rational residues to $c^2$, clearing denominators. In the strip with $1/2-\epsilon$ in place of $1-\epsilon$, the resulting positive integer is less than $p$, excluding all fixed $c$. No infinitude of the mixed Wilson-quotient atoms is assumed.

## Pairs and triples

Write $P_h(X)=\prod_{j=1}^h(X+j)$. Two contacts of the same $p^s$ at $n,n+h<p$ imply $P_h(n)=1\bmod p^s$. Fix integers $0<a<b$ coprime, and $2\le s\le h$ with $h$ fixed. There can be no such contact for all sufficiently large $p$ if
$$
 |bn-ap|\le c_{a,b,h,s}p^{1/(h-s+1)}
$$
with the constant sufficiently small. In fact if $J=bn-ap,\ u_j=J+bj$, then
$$
 \prod_{j=1}^h(u_j+ap)-b^h\equiv0\pmod {p^s}.
$$
Truncate the expansion after the term in $p^{s-1}$; the resulting integer has modulus strictly below $p^s$ by the chosen bound on $J$. If $|J|\le2bh$, already the congruence modulo $p$ forces $\prod_j u_j=b^h$ as integers, impossible because each $u_j$ is coprime to $b$. Otherwise all $u_j$ have one sign. The ratio of each successive absolute term to the preceding one is $\gg_{a,b,h} p/(|J|+bh)$, so the final retained term dominates the others and $b^h$, contradicting integer vanishing. For $s>h$ the congruence is impossible because $1<P_h(n)<p^h$.

Now let $n,n+h,n+h+k<p$ be three contacts of $p^2$. Gaps 1 and 2 are impossible by the preceding magnitude bound. For $h,k\ge3$, the polynomials $P_h(X)-1$ and $P_k(X+h)-1$ have no common complex root. Their real-part strips force $-1<\operatorname{Re}(X+h)<0$ at any common root. If $u=-\operatorname{Re}(X+h)$, the two moduli respectively exceed $u(h-1)!$ and $(1-u)(k-1)!$, which cannot both be less than 1. The first polynomial's roots all have modulus at most $h+1$, so the nonzero resultant has absolute value at most $((2h+k+1)^k+1)^h$. A common root modulo $p^2$ makes it divisible by $p^2$; comparing sizes rules out both gaps at most $(2-\epsilon)\sqrt{\log p/\log\log p}$.

For equal even gaps $h=k$, reflection $X\mapsto-2h-1-X$ interchanges the two polynomials. The two resulting common roots are distinct modulo $p$ unless the middle row is $m=(p-1)/2$. In that case the first product at $n=m-h$ is $(2h-1)!!/2^h\bmod p$, not 1 since $h$ is even and the two positive, bounded integers have different parity. With two distinct common roots the resultant is divisible by $p^4$, improving the constant to $2\sqrt2-\epsilon$. One justification for the divisibility is that simultaneous evaluation at these two roots gives independent row functionals modulo $p$ on the multiplication matrix in $\mathbb Z_p[X]/(P_h-1)$; both corresponding rows are zero modulo $p^2$.

## Equally spaced runs

Suppose $s\ge4$ square contacts are spaced by $h$, all before $p$. With $t=s-3$, the polynomial $\Delta_h^tP_h$ vanishes at $n,n+h\bmod p^2$. A run of $s\ge h+2$ already makes the nonzero constant $\Delta_h^hP_h=h^h h!$ zero modulo $p^2$, impossible. Otherwise put $D=h-t>0$.

The first difference has all roots on $\operatorname{Re}X=-h-1/2$: pair the roots $-h-j$ and $-(h+1-j)$ in the two product terms and compare each modulus on either side of their common bisector. Once the roots lie on a vertical line, a further difference moves the line left by $h/2$, by comparing each factor with its translate. Thus the two shifted polynomials have disjoint complex zero sets. The monic normalized first of them can be written
$$
 Q(X)=D![z^D](1+z)^{X+h}
        \left(\frac{(1+z)^h-1}{hz}\right)^t .
$$
Its denominator divides $(2D)!$: in any term of degree $j$, the nonconstant inner factors contribute factorial denominators whose arguments sum to at most $2j$, and the outer factor contributes $(D-j)!$. Also $|[X^i]Q|\le\binom D i(h^2+h)^{D-i}$, by the bounds $h^j$ on the inner degree $j$ factor and $\binom{t+j-1}{j}\le h^j/j!$. Hence every root has modulus $O(Dh^2)$, and the resultant after clearing the displayed denominator has log magnitude $O(D^2\log(2h))$. In particular an equally spaced run is impossible if $D^2\log(2h)$ is below a sufficiently small absolute constant times $\log p$.

The last few degrees admit exact exclusions without that asymptotic inequality. Center the variable at $-(h+1+th)/2$, calling its new value $Y$. The polynomial is the average of the monic normalized $t$-th derivative over the sum of $t$ independent centered uniforms on $[-h/2,h/2]$, by the integral identity for repeated differences. Its explicit forms at the needed degrees are:
$$
\begin{aligned}
 D=2:\quad&Y^2+(h^2t-h-1)/12,\\
 D=3:\quad&Y^3+(h^2t-h-1)Y/4,\\
 D=4:\quad&Y^4+A Y^2+B,\quad A=(h^2t-h-1)/2,\\
 &240B=h^4t(5t-2)-10h^2t(h+1)+(h+1)(5h+7).
\end{aligned}
$$
These follow by differentiating the centered rising factorial (its roots are the centered consecutive integers) and using the second and fourth centered moments $t h^2/12$ and $t(5t-2)h^4/240$.

For $D=2,\ t=h-2$, two roots separated by $h$ would force $Y=-h/2$ and $(h-1)(h+1)^2/12=0\bmod p^2$, impossible. For $D=3,\ t=h-3$, write $Q=Y(Y^2+A)$. If either $Y$ or $Y+h$ is zero modulo $p$, the other is a unit and forces $A$ to be a unit; the former must then be zero modulo $p^2$, again requiring the impossible factor $A+h^2=(h-1)(h+1)^2/4$. If both are units their squares agree modulo $p^2$, so the required $4A+h^2=h^3-2h^2-h-1$ is nonzero and smaller than $p^2$ for $p>h(h-1)$.

For $D=4,\ t=h-4,\ h\ge5$, if $Y=-h/2\bmod p$, reflection and first-order expansion force $Q(h/2)=0\bmod p^2$. But
$$
 240Q(h/2)=(h-1)(h+1)^2(5h^3-17h^2-5h-7).
$$
If $Y\ne-h/2\bmod p$, then $Y^2,(Y+h)^2$ are distinct roots of $Z^2+AZ+B\bmod p^2$, so their sum and product are $-A,B$. This gives $(A+h^2)^2-4B=0\bmod p^2$, whereas
$$
 60((A+h^2)^2-4B)=(h-1)(h+1)^2(10h^3-28h^2-10h-8).
$$
The factors $h\pm1$ and all denominators are units since $p>h(h-2)$. The first cubic is positive and smaller than $p^2$ for $h\ge5$, and the second for $h\ge11$. At $5\le h\le10$ the second cubic takes values $492,1084,1980,3240,4924,7092$, none divisible by $p^2$ for $p>h(h-2)$. This proves that a run with spacing $h\ge5$ has at most $h-2$ contacts.
