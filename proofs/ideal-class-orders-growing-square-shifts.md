# Ideal-class orders for growing square shifts

Fix a finite set of primes $S$, a constant $C>0$, and $0\le\theta<1/2$. Let $N$ be a sufficiently large positive integer supported on $S$, and let $c$ be an integer with $0<|c|\le C N^\theta$ and $(N,c)=1$. Write $K$ for the positive squarefree part of $4N-c^2$. If the upper-half-plane root $\alpha$ of $x^2-cx+N$ in $F=\mathbb Q(\sqrt{-K})$ can be written as $\alpha=\xi\beta^k$ with $\xi$ a unit of $F$ and $\beta$ an algebraic integer of $F$, then
$$
 k\le \left\lfloor\frac{1}{1-2\theta}\right\rfloor. \tag{1}
$$

For $N=A^L$ the root determines an ideal $I$ of norm $A$ by $(\alpha)=I^L$. If $d$ is the order of $[I]$ in the class group, (1) applies to $k=L/d$. The threshold in each step is sharp: for each fixed $A\ge2$, each integer $r\ge2$ and all large multiples $L$ of $r$, there are coprime $c$ of size $O_{A,r}(A^{(1-1/r)L/2})$ for which $d=L/r$.

In particular $d=L$ throughout $|c|\le C A^{(1/4-\epsilon)L}$ for fixed $0<\epsilon<1/4$. For $2^n-c^2$ use $A=2$ and $L=n-2$. Cohn proved the corresponding class-number divisibility for $c=1$ (with the exception $n=6$); the assertion here concerns growing shifts and the order of the displayed ideal. No priority claim is made.

## The ideal and the relative index

The roots $\alpha,\bar\alpha$ are algebraic integers of coprime principal ideals: any common prime ideal would lie over a rational prime dividing both $N$ and $c$. Thus every rational prime dividing $N$ splits in $F$, and for each such prime $p$ precisely one of its primes $\mathfrak p$ divides $(\alpha)$. Its exponent is $v_p(N)$. For $N=A^L$ take $I=\prod_{p\mid A}\mathfrak p^{v_p(A)}$.

For the class-order assertion, take $k=L/d$ and let $\beta$ generate $I^d$. Then $\alpha=\xi\beta^k$ for a unit $\xi$ of $F$. For the general power assertion, set $t=N_{F/\mathbb Q}(\beta)$, so $t^k=N$. In either setting $\xi$ is a root of unity of order at most six. The ideals of $\beta$ and $\bar\beta$ are nontrivial and coprime, so $\beta/\bar\beta$ is not a root of unity.

## Bounding the index, then ruling out bounded indices

Put $z=\beta/\bar\beta$, and write $\arg \xi=\eta$ and $\arg z=\psi$. We have
$$
|c|=t^{k/2}|1+\xi^2z^k|.
$$
Choose the odd multiple of $\pi$ nearest to $k\psi+2\eta$ and call the difference $w\in[-\pi,\pi]$. Since $c\ne0$, $w\ne0$. The linear form $6iw$ has the shape $6k\log z+b\log(-1)$ with an integer $b=O(k)$, using the indicated determinations of the logs. Both algebraic numbers are in a quadratic field and $h(z)\le h(\beta)+h(\bar\beta)=\log t$. The complex linear-form estimate of Baker and Wüstholz therefore gives, with an absolute constant $B$,
$$
|1+\xi^2z^k|=|1-e^{iw}|\gg \exp(-B\log t\log(2k)).
$$
Comparing with $|c|\le C t^{k\theta}$ shows that $k$ belongs to a fixed finite set depending on $C,\theta$.

Fix an index $k$ in that set and put $b_0=\operatorname{Tr}(\beta)$, $\varphi=\arg\beta$. The number $2\cos(k\varphi+\eta)$ has absolute value $|c|t^{-k/2}$. Since the zeros of cosine are simple and $\varphi$ lies in a bounded interval, there is an angle $\varphi_0$, one of finitely many rational multiples of $\pi$, with
$$
\left|b_0/\sqrt t-2\cos\varphi_0\right|\ll_k |c|t^{-k/2}.
$$
Indeed one can take $\varphi_0$ from the closest zero of $\cos(k\varphi+\eta)$ and use the Lipschitz bound for $\cos\varphi$.

Write $t=s q^2$ with $s$ squarefree. There are only finitely many possible $s$ since $t$ is supported on $S$. Multiplying the last approximation by $\sqrt s$ gives a rational approximation $b_0/q$ to one of finitely many real algebraic targets $\lambda$ with
$$
|b_0/q-\lambda|\ll_{S,C,k,\theta}q^{-k(1-2\theta)}.
$$
Equality is impossible: $b_0/\sqrt t=2\cos\varphi_0$ would give $\varphi=\pm\varphi_0$ modulo $2\pi$, so that $\beta/\bar\beta$ would be a root of unity. The fraction is reduced, since $(\beta)$ and $(\bar\beta)$ are supported on opposite primes over $t$ and hence $(b_0,t)=1$. For rational $\lambda$ the nonzero error is $\gg_\lambda 1/q$. For algebraic irrational $\lambda$, Ridout's theorem excludes error $O(q^{-1-\delta})$ for fixed $\delta>0$ along unbounded denominators supported on $S$. Thus $k(1-2\theta)>1$ is impossible for all large $N$, proving (1). The threshold in $N$ is ineffective.

## Sharpness and frequency of order loss

Fix $r\ge2$, write $L=rv$, and take $t=A^v$. Choose an interior root $\lambda_0=2\cos(\pi/(2r))$ of the monic trace polynomial defined by $T_r(2\cos x)=2\cos(rx)$. Pick an integer $b_0\equiv1\bmod A$ with $b_0=\sqrt t\,\lambda_0+O_A(1)$ and let $\beta$ be the upper-half-plane root of $x^2-b_0x+t$. Set $c=\operatorname{Tr}(\beta^r)$. Its trace recurrence gives $c\equiv b_0^r\bmod A$, and the polynomial estimate gives $|c|\ll_{A,r}t^{(r-1)/2}$. The number $\beta^r$ is nonreal by the same coprime ideal argument. Its conjugate pair defines the same quadratic field as $\beta$, and $(\beta)$ or its conjugate equals $I^v$. Thus $d\mid v$, while (1) at $\theta=(1-1/r)/2$ implies $d\ge v$. This proves sharpness at the stated scale.

For fixed $\theta<1/2$ the number of $c$ in the theorem's interval with $d<L$ is
$$
O_{A,C,\theta}\bigl(1+A^{(\theta-1/4)L}\bigr).
$$
For each of the bounded possible $k\ge2$, the trace approximation confines the integer $b_0$ to finitely many intervals of length $O(|c|t^{-(k-1)/2})$. Each $b_0$ determines the quadratic roots and at most six choices of $\xi$, hence only boundedly many $c$. The largest length occurs at $k=2$. For even $L$ and $\theta>1/4$ the order of this estimate is attained: let $t=A^{L/2}$ and take coprime positive traces $b_0$ near $\sqrt{2t}$, with $|b_0^2-2t|\le C A^{\theta L}$. This interval contains $\gg_{A,C} A^{(\theta-1/4)L}$ such traces, for large $L$. The corresponding distinct values $c=b_0^2-2t$ are traces of $\beta^2$ and have $d\mid L/2$.

Finally, $h(F)\ge d\gg L$ and the elementary bound $h(F)\ll\sqrt K\log(2K)$ give $K\gg L^2/\log^2 L$. Hence every positive integer $m$ with $m^2\mid4A^L-c^2$ satisfies $m\ll A^{L/2}\log L/L$. This excludes only a range near the largest possible square divisor. It does not prove squarefreeness or settle Erdős #1102.

### References

- J. H. E. Cohn, [On the Class Number of Certain Imaginary Quadratic Fields](https://www.researchgate.net/publication/261744334_On_the_Class_Number_of_Certain_Imaginary_Quadratic_Fields), 2001.
- A. Baker and G. Wüstholz, [Logarithmic forms and group varieties](https://geodesic.mathdoc.fr/item/JRAM_1993__442_153550/), J. Reine Angew. Math. 442 (1993), 19–62.
- D. Ridout, [Rational approximations to algebraic numbers](https://www.cambridge.org/core/journals/mathematika/article/abs/rational-approximations-to-algebraic-numbers/9B22B10EFDE4FFC405FCAAFB12C67D3C), Mathematika 4 (1957), 125–131.

### Repeated kernels across different exponents

For fixed $A,C,\theta$ as in the theorem, restrict to positive $c$ in the indicated interval. A single kernel $K$ occurs for at most
$$
2^{\omega(A)-1}\left\lfloor(1-2\theta)^{-1}\right\rfloor
$$
pairs $(L,c)$ with $L$ sufficiently large. To see this, work in the one field $\mathbb Q(\sqrt{-K})$. The oriented ideal $I$ has at most $2^{\omega(A)-1}$ choices up to conjugation. For any one choice its class order $d$ is fixed, so $L$ is one of at most $\lfloor(1-2\theta)^{-1}\rfloor$ multiples of $d$. For each such $L$, $(\alpha)=I^L$ fixes the generator up to units. For large $L$ the fields $\mathbb Q(i)$ and $\mathbb Q(\sqrt{-3})$ are excluded by $d\gg_\theta L$, so the generator is unique up to sign, and conjugation does not affect the trace. The trace $c>0$ is thus fixed.

In particular, for $A=2$ and $\theta<1/4$ the map $(L,c)\mapsto\operatorname{sf}(4\cdot2^L-c^2)$ is injective once $L$ is large. At any fixed $L$ only $O_A(D)$ shifts in the theorem's range have kernel at most $D$. For $\theta>0$, this implies that all but $o(A^{\theta L})$ shifts in the range have no square divisor $m^2$ with $m>A^{(1-\theta)L/2}\sqrt{g(L)}$, where $g(L)\to\infty$ is arbitrary, up to changing the threshold by an absolute constant. This is a moving-shift count, not a claim about any single shift.
