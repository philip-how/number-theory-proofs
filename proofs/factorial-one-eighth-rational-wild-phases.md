# Fixed and critical wild phases at the one-eighth factorial anchor

*AI-assisted proof note.* This concerns actual square contacts for fixed shifts at specified wild phases, not arbitrary intermediate witnesses. Let $p=8r+1$ and choose the positive coordinates of $p=a^2+2b^2=g^2+d^2$ as in the [octic square gate](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-octic-anchor-square-test.md). In particular $a,g$ are odd and $4\mid d$. Let $n=r+s$, and let $U,V$ be the integer transfer factors defined in that note. Let $c$ be a fixed nonzero integer (or rational after clearing its fixed denominator), and $E=H_n-W_p\bmod p$ the physical harmonic–Wilson phase. Fix any rational phase $z$.

**Result.** For a fixed signed offset $s$, the number of actual $p^2\mid n!+c$ with $P\le p\le2P$ and $E=z\bmod p$ is $O_{c,s,z,\epsilon}(P^{1/2+\epsilon})$. Simultaneously for forward offsets $0\le s\le\alpha\log P/\log\log P$, the bound is
\[
O_{c,\alpha,z,\epsilon}\left(P^{1/2+\max(0,4\alpha-1/2)+\epsilon}\right).
\]
For the genuine critical phase $z=0$ it improves to
\[
O_{c,\alpha,\epsilon}\left(P^{1/2+\max(0,4\alpha-3/2)+\epsilon}\right).
\]
Thus the critical window gives a density saving for all $\alpha<1/2$, with exponent $1/2+\epsilon$ through $\alpha=3/8$. The result reflects to the seven-eighths anchor with a reciprocal signed shift and the phase coefficient changed as stated below.

## Exact arithmetic
For integral $c$, set $C=c^4U^4$, $V_0=V^4$. If $c=c_0/c_1$, use $C=c_0^4U^4,V_0=c_1^4V^4$. At an actual square contact the octic gate supplies a sign $\varepsilon$ and integer $k$ with $8Ca^2d=\varepsilon V_0+kp$ and
\[
2\varepsilon k/V_0\equiv z+1/a^2-1/(2g^2)\pmod p .
\]
Since $1/a^2\equiv8\varepsilon Cd/V_0$ and $g^2\equiv-d^2$, this implies
\[
4d^2(k-4Cd)\equiv\varepsilon V_0(1+2z d^2)\pmod p.
\]
Put $\ell=8Cd-k=(16Cb^2d+\varepsilon V_0)/p$. Substituting the tame relation and dividing by $4d$ gives $d(4Cd-\ell)-2Ca^2-(\varepsilon/2)zV_0d=jp$ for $j$ in a fixed rational denominator lattice. Eliminate $\ell$ to obtain the exact integer/rational equality
\[
C(2a^2-p)(4d^2-p)=(j+C)p^2+\varepsilon V_0d(1+zp/2).
\tag{1}
\]
In particular $|j|\ll C+V_0P^{-3/2}$ when $z=0$, and $|j|\ll_z C+V_0P^{-1/2}$ in general. At forward logarithmic offsets $C=P^{o(1)},V_0\le P^{4\alpha+o(1)}$, giving the stated menu lengths.

## Geometry for $\kappa=j/C\ne-1$
Consider the affine variety in $(a,b,g,d)$ defined by (1), the relation $a^2+2b^2=g^2+d^2$, and the substitution $p=a^2+2b^2$. Its two leading forms are quadratic and quartic. On the projective chart $b\ne0$, put $x=(a/b)^2$, $u=d/b$, $w=g/b$. The leading equations become
\[
u^2=\frac{(x+2)((\kappa+2)x+2\kappa)}{4(x-2)},\qquad
w^2=\frac{(x+2)((2-\kappa)x-2(\kappa+4))}{4(x-2)}.
\]
The two right sides are independent squareclasses over $\mathbb C(a/b)$. Each has a simple pole at $a/b=\pm\sqrt 2$. The product has a simple zero from at least one of their private zero factors: their private roots in $x$ coincide only at $\kappa=-1$, collide with neither $x=-2$ nor $x=2$ otherwise, and at $\kappa=-4,-2,0,2$ the other private root remains simple in $a/b$. Thus the chart defines a geometrically integral curve (generic degree four over the $a/b$ line). The boundary $b=0$ gives finitely many points: there $a^2=g^2+d^2$ and the quartic is $a^2(4d^2-(\kappa+2)a^2)=0$. The excluded chart locus $x=2$ is impossible for $\kappa\ne-1$. The projective leading complete intersection is consequently an integral degree-eight curve. Its generic separability also ensures multiplicity one.
No projective surface component is contained at infinity, and each such component cuts infinity in a degree-preserving curve. Hence the full affine intersection is geometrically integral of degree eight. It is not cylindrical over a curve, since any such cylinder gives a line at infinity and the integral degree-eight boundary has no line. [Vermeulen's affine dimension growth theorem](https://doi.org/10.1093/imrn/rnae137) with coordinates $O(\sqrt P)$ gives $O_\epsilon(P^{1/2+\epsilon})$ candidates uniformly for given $j,C,V_0,z,\varepsilon$.

## Degenerate branch $\kappa=-1$
Put $t=4d^2-p$. Then $t\ne0$ and $\gcd(t,d)=1$. Equation (1) gives $C(2a^2-p)t=\varepsilon V_0d[1+2zd^2-zt/2]$. After clearing the fixed denominator of $z$, $t$ divides a fixed numerator of $V_0(1+2z d^2)$. For each $d=O(\sqrt P)$ this leaves $P^{o(1)}$ choices of $t$ by the divisor bound. At the at most one positive $d$ for which $1+2z d^2=0$, cancel $t$ and obtain $C(2a^2-p)=-\varepsilon V_0zd/2$, a nonzero fixed value of the quadratic norm $C(a^2-2b^2)$. Factorization of ideals and units in $\mathbb Q(\sqrt 2)$ gives $O_\epsilon(P^\epsilon)$ bounded pairs, uniformly in the polynomial-sized right side. This proves the same count in the degenerate branch.

## Unit shifts at the exact anchor and reflection
If $c=\pm1,s=0,z=0$, then $C=V_0=1$ and the range of the bilinear form in $a^2/p,d^2/p$ gives $-4<j<2$: all the representation coordinates are nonzero, giving a margin $\gg1/p$ at the two extreme corner values; the error term is at most $p^{-3/2}$. Parity leaves $j=-2,0$, while modulo 8 one has $j\equiv-2-\varepsilon d$, so $j=-2$ and $8\mid d$. Consequently
\[
(2a^2-p)(4d^2-p)=-p^2+\varepsilon d,\qquad
4[a^2(b^2+d^2)+2b^2(b^2-d^2)]=\varepsilon d.
\]
Dividing the first identity by $p^2$ forces $a^2<p/2$ (otherwise its product cannot approach $-1$ within $p^{-3/2}$ given $p-a^2\gg1$), then $a^2/p\le1/3+o(1)$ and $d^2/p\ge1/2-o(1)$.

At the reflected row $n'=p-1-n$ a square contact gives $n'!\equiv (-1)^{n'} c^{-1}(1+pE)\pmod{p^2}$ and $H_{n'}=H_n\bmod p$. In the lower-anchor eighth-power identity the resulting factor $1+8pE$ divides the original factor $1+pE$, replacing its phase by $-7E$. Thus apply the same proof with the reciprocal signed shift and $z$ replaced by $-7z$. No statement here addresses unrestricted phases.
