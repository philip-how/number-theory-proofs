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

## Arbitrarily large lower cutoffs by repulsion between fixed shifts

The constant in the lower cutoff can be prescribed if we use upper rather than lower density. More precisely, fix $A,\varepsilon>0$ and $0<\delta<1$. There are a positive fixed shift $c$, a fixed progression $2M\mid n$, and a subset of that progression of upper relative natural density at least $1-\delta$ such that, for all sufficiently large $n$ in the subset,
$$
 \begin{split}
 &p^2\mid b^n+c,\ p\text{ ordinary}\quad\Longrightarrow\quad p>A n\log n,\\
 &p^2\mid b^n+c\quad\Longrightarrow\quad p<b^{\varepsilon n}.
 \end{split}
$$
Both cutoffs hold for the **same** shift, chosen once. The shifts here are $c>1$ coprime to $b$ (in particular odd, non-Fermat shifts in base two). The separate [Fermat confinement argument](fermat-square-witness-confinement.md) uses the special shift $c=1$ to remove every ordinary square on some rows. The fixed-menu argument here does not give a single non-Fermat shift working for unbounded $A$.

Choose $M$ as before, then choose $C$ as before using a sufficiently large $P$ that
$$
 \sum_{p>P,\,p\nmid b}\frac1{p\operatorname{ord}_p(b)}<\frac{\delta}{16M}.
$$
Choose $m$ distinct odd primes $\ell_j>8/\delta$, none dividing $2M$, and form the fixed shifts
$$
 c_j=C^{2M\ell_j}.
$$
In the row set for shift $j$ require $2M\mid n$ and $\ell_j\nmid n$. This discards a relative $1/\ell_j$ from that progression. The cyclotomic proof applies with $C^{\ell_j}$ in place of $C$, so it gives the asserted upper cutoff for every one of these shifts on the whole progression.

For $n\le X$, ordinary primes $p\le X$ remove at most
$$
 X\sum_{p>P,\,p\nmid b}\frac1{p\operatorname{ord}_p(b)}+\pi(X)
$$
rows for each shift, since $p\le P$ cannot divide any term. It remains to handle $X<p\le AX\log X$. Each such ordinary prime can remove **at most one row across the whole menu**. Indeed $p\nmid bC$, and two witnesses at rows $n_i,n_j\le X$ for distinct shifts would give
$$
 b^{\ell_j n_i}\equiv b^{\ell_i n_j}\pmod {p^2}.
$$
Here the two signs agree because both $\ell_i,\ell_j$ are odd. The order modulo $p^2$ is $p\operatorname{ord}_p(b)$, which exceeds $2(\max_j\ell_j)X$ for sufficiently large $X$, since $\operatorname{ord}_p(b)\ge\log_b(p+1)$. Therefore $\ell_jn_i=\ell_i n_j$ as integers, contradicting $\ell_i\nmid n_i$. Two rows for the same shift are likewise impossible because the period is greater than $X$.

The total number of removals from all shifts due to these large primes is at most $(A+o(1))X$ by the prime number theorem. Taking $m>8MA/\delta+1$ makes the average loss per shift from those primes less than $\delta X/(8M)$ for sufficiently large $X$. Combining with the small-prime loss and the omitted multiples of $\ell_j$, the average number of survivors is greater than $(1-\delta)X/(2M)$ for all large $X$. The finite menu does not depend on $X$, so at least one fixed shift has upper relative natural density at least $1-\delta$ of survivors. Passing from $AX\log X$ to the claimed $An\log n$ only weakens the removal criterion.

### A cofinite family for each prescribed cutoff

One can fix $M,C$ as above for prescribed $\varepsilon,\delta$ and take an *infinite* sequence of distinct odd primes $\ell_j>8/\delta$ with $\ell_j\nmid 2M$. For every fixed $A$, at most finitely many of these shifts have upper relative density of surviving rows less than $1-\delta$. Indeed the proof works for any finite subfamily of size $m>8MA/\delta+1$ and its constants for the small-prime deletion are uniform in the indices; only the threshold for the high-period repulsion depends on the maximum selected $\ell_j$. A finite subfamily consisting entirely of counterexamples would contradict the summed bound. Thus for each $A$ there is even a cofinite set of choices within one family independent of $A$. The exceptional sets can grow with $A$ and may exhaust the family, so this is not a fixed shift valid for all cutoffs.

The same repulsion counts nonordinary square witnesses whenever their order modulo $p^2$ exceeds $2(\max_j\ell_j)X$. Thus, if the counting is run on $X/2\le n\le X$ and the finite menu is enlarged by a constant factor to cover the smaller row count, the finite-menu conclusion also excludes nonordinary witnesses below $An\log n$ that have order greater than $4(\max_j\ell_j)n$. Nonordinary primes with smaller order are not covered by this argument.

## The fixed shift can be a pure power of 3

In base two one can require $c=3^j$ with $j$ a positive even integer. The two prescribed cutoffs still hold together on a set of positive upper density, although this argument does not give the preceding $1-\delta$ relative density.

Choose $M$ using only odd primes $3\bmod4$, with $\varphi(M)/(2M)<\varepsilon$. Such a choice is possible by divergence of the prime reciprocal sum in that progression. Use shifts $c_j=3^{2M\ell_j}$ and rows $2M\mid n$. Every prime dividing $2M$ is already safe: the term is odd, and for odd $p\mid M$ the congruence would make $-1$ a square from the ratio of two squares, unless $p=3$, which cannot divide the term in the first place. The cyclotomic upper bound is unchanged.

To replace the primorial-based deletion of small primes, sieve the ordinary primes up to a fixed $P$ in increasing order. For $p\nmid 2M$ the forbidden residue class modulo $p\operatorname{ord}_p(2)$ removes at most a proportion $1/p$ of the surviving progression: the $p$ coordinate is free in all earlier sieving periods, and also in the tame factor $\operatorname{ord}_p(2)$. The finite surviving natural density is therefore $\gg 1/(M\log P)$, uniformly over the shifts. With $M$ fixed, choose $P$ so that the uniform order tail $O(P^{-1/3})$ is smaller than half that lower bound. The floors from ordinary primes in $(P,X]$ cost $O(\pi(X))=o(X)$. Take the distinct primes $\ell_j$ so large that dropping rows with $\ell_j\mid n$ loses less than a quarter of the remaining lower-density bound. The same high-period repulsion then costs only $(A+o(1))X$ rows across the entire menu. Taking a sufficiently large finite menu leaves positive upper density in at least one fixed pure-power shift. The argument works with any fixed odd integer $>1$ in place of 3.
