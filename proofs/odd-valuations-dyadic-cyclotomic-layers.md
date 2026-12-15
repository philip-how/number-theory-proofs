# Odd valuations in cyclotomic layers at 2-power anchors

**Partial result for Erdős #1102.** Every dyadic anchor has a large supply of layers containing a prime to odd valuation. A prime found this way can have valuation $3,5,\ldots$ rather than $1$, and other primes can still divide the layer to even valuation. The argument does not prove that a whole translate is squarefree.

## 1. The nonsquare layers

**Theorem.** If $A\ge2$ is an integer with $v_2(A)=1$ or $2$, and $d$ is odd and squarefree, then $\Phi_{2^k d}(A)$ is not a square for every $k\ge0$ with $2^k d>1$.

The cases $v_2(A)=1,\ k=0,1$ follow modulo $4$. In fact the index $m=2^k d>1$ is squarefree and the constant and linear coefficients of $\Phi_m(X)$ are $1,-\mu(m)$. Thus $\Phi_m(A)\equiv3\pmod4$. The linear coefficient identity follows by retaining only the factor for $e=1$ in the expansion $\Phi_m(X)=\prod_{e\mid m}(1-X^e)^{\mu(m/e)}$.

For the other cases with $d>1$, put $B=A^2,\ j=k-1$ if $v_2(A)=1$; put $B=A,\ j=k$ if $v_2(A)=2$. Then $B/4$ is odd. In the $2$-power cyclotomic field $F=\mathbb Q(\zeta_{2^j})$, write $\zeta=\zeta_{2^j}$ and $Z=\Phi_d(B\zeta)$. The convention for $j=0$ is $F=\mathbb Q,\zeta=1$. The cyclotomic norm identity gives
$$
N_{F/\mathbb Q}(Z)=\Phi_{2^j d}(B)=\Phi_{2^k d}(A).
$$
Indeed, for $j\ge1$, the roots of the product over conjugates on the left run through the primitive $2^j d$-th roots, with leading coefficient $1$ since $\varphi(d)$ is even. For $j=0$ the norm identity is immediate. When $B=A^2$ here, $j\ge1$, and $\Phi_{2^j d}(A^2)=\Phi_{2^{j+1}d}(A)$.

Suppose the rational norm were a square. At the unique dyadic place of $F$, the residue field is $\mathbb F_2$, and
$$
Z=1+4u,\qquad u\ \text{a dyadic unit},
$$
by the odd linear coefficient of $\Phi_d$. The polynomial $T^2+T-u$ reduces to $T^2+T+1$, so $F(\sqrt Z)/F$ is a nontrivial unramified quadratic extension at this place.

At every odd rational prime $p$ dividing the norm, some reduction of $B\zeta$ is a root of $\Phi_d$, hence its order divides $d$. This gives $B^d\zeta^d=1$ in the residue field. Since $d$ is odd and reduction at odd primes preserves the order of $\zeta$, the rational residue $B^d\bmod p$ has order $2^j$; thus $p$ splits completely in $F$ (automatically if $F=\mathbb Q$). At any one prime ideal above $p$, two distinct conjugate factors cannot vanish: the ratio of the two corresponding roots of $\Phi_d$ has odd order, whereas the ratio of the corresponding conjugates of $\zeta$ has nontrivial $2$-power order. Complete splitting and the transitive Galois action therefore imply that just one prime ideal above $p$ divides $Z$. Its valuation is the valuation of the norm, hence even. At an odd place, adjoining the square root of an element of even valuation is unramified. We have proved that $F(\sqrt Z)/F$ would be nontrivial and unramified at all finite places.

For completeness, no such quadratic extension of $F$ exists. Take the compositum of its conjugates over $\mathbb Q$. This is Galois over $\mathbb Q$, has a $2$-group as Galois group, and is unramified outside $2$. Any proper subgroup of a finite $2$-group lies in a normal subgroup of index $2$. Thus inertia at $2$ must be the entire group: otherwise an index-two subgroup containing inertia would give a nontrivial quadratic field over $\mathbb Q$ unramified at all finite primes, impossible from the quadratic discriminant. On the other hand, the compositum is unramified over $F$ at $2$, so the inertia order is at most $[F:\mathbb Q]$, strictly smaller than the degree of the compositum. Contradiction.

For $d=1$, the index is $2^k>1$. For $k\ge2$, $A^{2^{k-1}}+1$ lies strictly between consecutive squares. For $k=1$, $A+1\equiv3\pmod4$ when $v_2(A)=1$, and $A+1\equiv5\pmod8$ when $v_2(A)=2$.

## 2. Many distinct primitive odd-valuation primes

For each $m>1$ covered by the theorem, except the imprimitive indices described below, the nonsquare $\Phi_m(A)$ has an odd-valuation prime with $\operatorname{ord}_p(A)=m$. Primes obtained at distinct such indices are distinct.

To see the exceptions, let an odd $p\mid\Phi_m(A)$ and set $r=\operatorname{ord}_p(A)$; then $r\mid m$. In the Möbius formula for the valuation of $\Phi_m(A)$, only divisors of $m$ divisible by $r$ contribute. Writing $m=r w$, the lift-the-exponent formula gives
$$
v_p(\Phi_m(A))=\sum_{e\mid w}\mu(w/e)\,[v_p(A^r-1)+v_p(e)].
$$
If $w>1$, this is $1$ when $w$ is a positive power of $p$, and otherwise zero. Since $m$ has squarefree odd part, an imprimitive divisor requires $m=p\,\operatorname{ord}_p(A)$. Thus at most $\pi(X)$ indices $m\le X$ of the allowed shape have any imprimitive divisor. No even prime divides $\Phi_m(A)$.

The identity $\log\Phi_m(A)=\varphi(m)\log A+O_A(1)$ follows from the same Möbius product and the convergent sum of $|\log(1-A^{-e})|$. For each fixed $k\ge0$, there are $\gg_{k,H} X$ indices $m=2^k d\le X$ with $d$ odd squarefree divisible by any prescribed odd squarefree $H$. After the $O(\pi(X))$ exceptions, each such index gives a distinct odd-valuation primitive prime $p\ll_A A^X$, with $p\equiv1\pmod H$. Hence there are $\gg_{A,k,H}\log U$ such primes $p\le U$.

For $A=2$ one can select these primes in each of the four odd classes modulo $8$. At $k=0,1$, use $\Phi_m(2)\equiv3\pmod4$ to pick $p\equiv3\pmod4$ with odd valuation. The parity of its order forces respectively $p\equiv7,3\pmod8$, by the quadratic character of $2$. At $k=2$, $\Phi_{4d}(2)=\Phi_{2d}(4)\equiv5\pmod8$ by the odd linear coefficient, so choose a prime with $(2/p)=-1$ to odd valuation; its order forces $p\equiv1\pmod4$, whence $p\equiv5\pmod8$. At $k\ge3$, every primitive prime has $p\equiv1\pmod8$, and indeed $p\equiv1\pmod{2^{k+1}}$ since $2$ is then a square modulo $p$. Each chosen prime for $A=2$ is either non-Wieferich (valuation one) or has odd valuation at least three in $2^{p-1}-1$, since $p\nmid(p-1)/m$ and the lift-the-exponent formula preserves the valuation.

## 3. Pointwise and density-one consequences for the full values

Let $u>1$ be odd, $r=\operatorname{rad}(u)$, and $\omega=\omega(u)$. For $k\ge1$, the layers in $A^{2^{k-1}u}+1$ have indices $2^k d$ with $d\mid u$. Restrict to the $2^\omega$ squarefree $d\mid r$. At most $\omega$ of these layers contain any imprimitive prime: each such prime divides $u$ and determines the single possible index $p\,\operatorname{ord}_p(A)$. In each remaining layer choose an odd-valuation primitive prime. The selected primes are distinct, so at most $\omega$ choices lie in the support of $u$. For all other choices, the valuation stays odd in the full value, by the lift-the-exponent formula (multiply the exponent of the chosen plus factor by the odd quotient $u/d$, which is prime to the selected prime). Each selected prime is greater than its order $2^k d$. Consequently
$$
\log\operatorname{sf}(A^{2^{k-1}u}+1)
\ \ge\ \max\left\{0,\,
 2^\omega k\log2+
 (2^{\omega-1}-3)\log r\right\}.
$$
Indeed the sum of $\log(2^k d)$ over all squarefree $d\mid r$ is $2^\omega k\log2+2^{\omega-1}\log r$. The weight of every discarded imprimitive index $m=p\operatorname{ord}_p(A)$ is at most $2\log p$, for a distinct $p\mid u$, costing at most $2\log r$ in total. A discarded selected prime $p\mid u$ costs at most $\log p$, since its order is smaller than $p$, costing at most $\log r$ in total. For $A^{2^s u}-1$ with $s\ge0$, the same argument uses all $0\le k\le s$ and omits the index $1$. With the same total loss of weight at most $3\log r$ across the entire collection, it gives the lower bound
$$
\log\operatorname{sf}(A^{2^s u}-1)
\ \ge\ \max\left\{0,\,
 2^\omega\frac{s(s+1)}2\log2+
 \big((s+1)2^{\omega-1}-3\big)\log r\right\}.
$$
Here $\operatorname{sf}(m)$ is the product of primes of odd valuation in $m$.

For a density-one set of odd $u$, $\omega(u)=(1+o(1))\log\log u$ and $\log r=(1-o(1))\log u$. The first statement is the Hardy–Ramanujan normal-order theorem; for the second, $\log(u/\operatorname{rad}(u))$ has bounded mean, by summing $\sum_{p}\log p\sum_{j\ge2}p^{-j}$. Thus both bounds imply
$$
\log\operatorname{sf}(\text{full value})\ \ge\ (\log u)^{1+\log2-o(1)}
$$
on density-one odd $u$, simultaneously in all the stated dyadic anchors. The large odd part does not exclude isolated prime-square factors.
