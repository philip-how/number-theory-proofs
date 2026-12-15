# The exact dyadic ideal order for $2^{2m}+1$

Let $m\ge2$, write $2^{2m}+1=Ky^2$ with $K$ squarefree, and put $F=\mathbb Q(\sqrt K)$. **The two primes of $F$ over $2$ have ideal class order $m-1$, except at $m=5$, when their order is $1$.** In particular, for all large even $n$,
$$
\operatorname{sf}(2^n+1)\gg\frac{n^4}{(\log n)^2},
\qquad
b^2\mid 2^n+1\ \Longrightarrow\
b\ll\frac{2^{n/2}\log n}{n^2},
$$
where $\operatorname{sf}$ denotes the product of primes to odd valuation. This applies to Fermat exponents as well. It does not rule out intermediate square divisors, so it does not settle Fermat squarefreeness or the fixed-shift cases of Erdős #1102.

## Setup and the fundamental unit

Write $x=2^m,\ L=m-1,\ \alpha=x+y\sqrt K,\ \eta=(\alpha+1)/2$. We have $K>1$ and $K\equiv1\bmod8$, so $2$ splits. The element $\alpha$ has norm $-1$; $\eta$ is integral of norm $2^L$ and odd trace $x+1$. Consequently $(\eta)=\mathfrak p^L$ for one of the dyadic primes. The order $d$ of its class divides $L$.

Every unit of the maximal order belongs to $\mathbb Z[\sqrt K]$: its residue in $\mathcal O_F/2\mathcal O_F\cong\mathbb F_2\times\mathbb F_2$ must be $1$. If $\alpha=(a+b\sqrt K)^s$ for a positive fundamental unit, then $s$ is odd, the fundamental unit has norm $-1$, and $a,b>0$ are integers. Its real coordinate gives
$$
x=a\sum_{i=0}^{(s-1)/2}\binom{s}{2i}a^{s-2i-1}(a^2+1)^i.
$$
If $a$ is odd the result is odd. If $a$ is even the sum is odd, by its last term, and exceeds $1$ when $s>1$. Since $x$ is a power of two, $s=1$, and $\log\alpha\asymp m$ is the regulator.

For a generator $\beta$ of $\mathfrak p^d$, positivity at the chosen real embedding (choosing $\beta>0$ there) gives $\eta=\beta^{L/d}\alpha^a$ for some integer $a$.

## The 2-primary part

If $L/d$ is even, the positive norm of $\eta$ forces $a$ even. Thus $\eta=\gamma^2$ with $\gamma$ integral. Put $t=2^{L/2}$. Since $\operatorname{Tr}\eta=x+1=2t^2+1$ and $\mathrm N\gamma=\pm t$,
$$
(\operatorname{Tr}\gamma)^2=2t^2+1\pm2t=t^2+(t\pm1)^2.
$$
This is a primitive Pythagorean triangle with even leg $t$, a power of two. Its coprime parameters must be $1,t/2$; $t=2$ is impossible and otherwise the odd leg is $t^2/4-1$. This equals $t\pm1$ only when $t=4$, giving $m=5$. Then $K=41$ and $(7+\sqrt{41})/2$ has norm $2$, so both dyadic primes are principal.

## No odd-primary loss

Suppose an odd prime $\ell$ divides $L/d$. After absorbing a unit power into an integral element $\gamma$, we have
$$
\gamma^\ell=\eta\alpha^{-r},\qquad 0\le r<\ell.
$$
Put $t=2^{L/\ell}$, $T=t^\ell=2^L$, and $\sigma=(-1)^r$. Let $B=\operatorname{Tr}\gamma$ and $N=\mathrm N\gamma=\sigma t$. Write $U_j(B,N)$ for the power-sum polynomials given by $U_0=2$, $U_1=B$, and $U_j=BU_{j-1}-NU_{j-2}$. Then $U_\ell(B,N)=\operatorname{Tr}(\eta\alpha^{-r})$.

The trace and norm of $\alpha^{-1}$ are $-4T$ and $-1$. Its even power traces are $2\bmod 2T^2$ and the odd power trace at exponent $i$ is $-4iT\bmod 2T^2$, by the recurrence. For $r\ge1$ take half the sum of its traces at exponents $r,r-1$; for $r=0$ use $\operatorname{Tr}\eta$ directly. This yields
$$
U_\ell(B,N)\equiv1+(1-2r+\sigma)T\pmod{T^2}.
$$
On the other hand, for $B_0=1+\sigma t$ the two roots defining the power sum are $1,\sigma t$, so $U_\ell(B_0,N)=1+\sigma T$. Since $N$ is even, $U_\ell(B,N)\equiv B^\ell\bmod2$, so $B$ is odd. The divided difference of $U_\ell$ in its first variable at the odd integers $B,B_0$ is also odd, reducing to the divided difference of $B^\ell$. Hence $T\mid B-B_0$. Taylor expansion modulo $T^2$ uses the derivative at $B_0$,
$$
\frac{\partial U_\ell}{\partial B}(B_0,N)=\ell\frac{1-\sigma T}{1-\sigma t},
$$
as follows by differentiating the two roots at fixed norm. Multiplying by $1-\sigma t$ gives the integer congruence
$$
\ell B\equiv Y:=\ell(1+\sigma t)+(1-2r)(1-\sigma t)T\pmod{T^2}. \tag{1}
$$

At the real embeddings, $|\operatorname{Tr}\gamma|<6t^{\max(1,r)}$. For $r=0$ the two roots are positive and have magnitudes less than $2t,1$. For $r\ge1$ the first has magnitude less than $1$, and the second is bounded by $(5T)^{r/\ell}\le5t^r$, using $4T<\alpha<5T$. For $L\ge7$, this makes (1) an equality: dividing $|\ell\operatorname{Tr}\gamma-Y|$ by $T^2$ gives an upper bound
$$
\frac{3L}{T}+L(1+T^{1/3})\left(\frac{2}{T}+\frac1{T^2}\right)<1,\qquad T=2^L.
$$
The right side is less than $1$ at $L=7$ and decreases thereafter term by term after expansion.

For $t\ge4$ and $r\ge2$, equality in (1) contradicts the real bound:
$$
\frac{|\operatorname{Tr}\gamma|}{t^r}
\ \ge\ \frac{(2r-1)t^{\ell-r}(t-1)}{\ell}
      -\frac{t+1}{t^r}
\ \ge\ \frac{(2\ell-3)t(t-1)}{\ell}
      -\frac{t+1}{t^2}>6.
$$
The middle inequality uses that $(2r-1)t^{\ell-r}$ decreases with $r$ for $r\ge2$. For $r=0,1$, integrality of $Y/\ell$ requires $\ell\mid 1-\sigma t$. At $r=0$, (1) then gives a negative trace, impossible. At $r=1$, it gives trace at most $1-t-T$, again violating the real bound.

If $t=2$ and $L\ge7$, then $L=\ell\ge7$. Integrality requires $2r-1\equiv0\bmod\ell$, since $\ell\nmid1-\sigma t$. Thus $r=(\ell+1)/2$, and
$$
 |\operatorname{Tr}\gamma|/t^r\ \ge\ 2^{(\ell-1)/2}-3/2^r>6 .
$$
The small odd-primary cases are $L=3,5,6$. If $3\mid L$, the mod-nine test takes care of these directly: for $m\equiv1,4\bmod6$, respectively, use $T_0^2=5\bmod9$ and
$(\alpha,\eta)=(2+T_0,6+5T_0)$ or $(7+T_0,4+5T_0)$. Both give $\alpha^8=1,\ \eta^8=1+3T_0$. A missed $3$-part would make the eighth power of the generator relation equal to $1\bmod9$ (every unit modulo $3$ has eighth power $1$). For $L=5$, formula (1) alone suffices: the centered residues for $\operatorname{Tr}\gamma\bmod1024$, as $r=0,1,2,3,4$, are $-413,-225,227,-97,-157$. Their magnitudes exceed the respective real bounds $12,12,24,48,96$.

Thus $L/d$ has no odd prime divisor. Together with the 2-primary argument this proves the theorem.

## Consequence and related work

The class number $h_F$ is divisible by $m-1$ for $m\ne5$. The real quadratic class number formula and the elementary bound $L(1,\chi_K)\ll\log(2K)$ give
$$
m^2\ll h_F\log\alpha\ll \sqrt K\log(2K).
$$
If $K\ge m^5$ the asserted lower bound is immediate; otherwise use $\log(2K)\ll\log m$. This gives the upper bound on every square-divisor root.

[Mollin (1999)](https://geodesic.mathdoc.fr/articles/10.1017/S0017089599970799/) gives related cyclic class-group results for real quadratic orders; the order in a nonmaximal order need not survive in the maximal order. [Yi Yu's December 2026 preprint](https://doi.org/10.5281/zenodo.24804037) studies the same ideal and proves the 2-primary conclusion and a conditional bound when an odd-order defect occurs. The odd-primary congruence above rules out that defect. This proof note makes no claim about the priority of results beyond that comparison.
