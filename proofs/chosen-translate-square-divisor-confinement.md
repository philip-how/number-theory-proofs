# Two-sided square-divisor confinement in a chosen fixed translate

Fix an integer base $b\ge2$ and a real $\varepsilon>0$. There are a positive fixed integer $c>1$, a positive constant $\kappa$, and a set of exponents of positive lower natural density such that:
- no ordinary prime $p\le \kappa n\log n$ has $p^2\mid b^n+c$;
- every prime $p$ with $p^2\mid b^n+c$ satisfies $p<b^{\varepsilon n}$ for all sufficiently large $n$ in the set.

Here an ordinary prime means $p\nmid b$ and $b^{p-1}\not\equiv1\pmod {p^2}$. The upper bound holds for **all** primes, including Wieferich primes, and on the whole progression used in the proof. The chosen $c$ depends on $\varepsilon$. There is no exclusion here of intermediate ordinary square witnesses or of Wieferich witnesses above a fixed finite cutoff.

## The fixed translate and upper cutoff

Choose an odd squarefree $M$ prime to $b$ with $\varphi(M)/(2M)<\varepsilon$. Such $M$ exist by divergence of the sum of the reciprocals of the primes, omitting the finitely many primes dividing $2b$. Take a fixed $C>1$ coprime to $b$, divisible by every prime dividing $M$ and by every prime up to a threshold $P$ not dividing $b$. In particular choose $P\ge 2$. Put $c=C^{2M}$, $n=2Mr$, and $U=b^r$. Then
$$
 b^n+c=U^{2M}+C^{2M}=\prod_{d\mid M}\Phi_{4d}(U,C),
$$
where $\Phi_{4d}(U,C)=C^{\varphi(4d)}\Phi_{4d}(U/C)$ denotes the homogeneous cyclotomic polynomial. This is the factorization of $x^{2M}+1$ for odd $M$.

No prime dividing $2MbC$ divides the expression. At every other prime the factors are disjoint, since $x^{4M}-1$ is separable modulo $p$ and $C$ is a unit. Thus if $p^e$ divides the expression, it divides one layer. All factors $U-C\zeta$ in that layer have absolute value at most $b^r(1+C)$, and $\varphi(4d)=2\varphi(d)\le2\varphi(M)$. Hence
$$
 p\le (1+C)^{2\varphi(M)/e}\, b^{(2/e)\varphi(M)r}.
$$
For $e=2$ the exponent of $b$ is $n\varphi(M)/(2M)$, strictly less than $\varepsilon n$. This proves the assertion after increasing the starting exponent to absorb the fixed factor.

## A lower cutoff for ordinary squares on the same progression

For ordinary $p$, writing $t_p=\operatorname{ord}_p(b)$ gives $\operatorname{ord}_{p^2}(b)=pt_p$: the order can gain at most a factor $p$, and failing to gain it would imply $b^{p-1}\equiv1\pmod{p^2}$. The congruence $p^2\mid b^n+c$ either has no solution or selects one residue class modulo $pt_p$.

The sum of $1/(pt_p)$ over $p\nmid b$ converges. On a dyadic interval $[Y,2Y)$, primes with $t_p\le Y^{1/3}$ divide the product of $b^t-1$ for $1\le t\le Y^{1/3}$. The product has logarithm $O_b(Y^{2/3})$, so those primes contribute $O_b(Y^{-1/3}/\log Y)$. The remaining primes contribute $O(Y^{-1/3})$ even by counting integers rather than primes.

Choose the fixed cutoff $P$ in the construction so that the tail of this sum is less than $1/(8M)$. All primes through $P$ are already excluded, as primes dividing $b$ do not divide $C$ and the other primes divide $C$. For $n\le X$, the number of rows hit by some ordinary square at $P<p\le\kappa X\log X$ is at most
$$
 X\sum_{p>P,\,p\nmid b}\frac1{pt_p}+\pi(\kappa X\log X)
 < X/(8M)+(\kappa+o(1))X.
$$
With $\kappa=1/(16M)$, this leaves a lower density at least $5/(16M)$ from the original density $1/(2M)$ progression. A surviving row has no ordinary square at $p\le\kappa n\log n$. The stronger large-prime exclusion already holds on that progression.

For base two, $c>1$ makes this a positive fixed translate of each of $2^n-1$ and $2^n+1$. The two bounds only confine possible square witnesses; they do not establish squarefree values.
