# A girth bound for distinct factorials modulo prime powers

*AI-assisted proof note. It concerns the actual residues of $n!$ below the base prime, not the depleted factorial. It does not give a square witness at a prescribed fixed shift.*

For a prime $p$, integer $e\ge2$, and indices $1\le n<p$, let
$$
 A_{p,e}=\{n!\bmod p^e:1\le n<p\}.
$$
Then
$$
 |A_{p,e}|\gg (p/\log p)^{e/(e+1)} .
 \tag{1}
$$
The implied constant is absolute, even if $e$ varies with $p$. The same lower bound holds using only indices $\lceil p/2\rceil\le n<p$. In particular the square-modulus exponent is $2/3$, with a logarithmic loss. The proof uses both the large modulus and the exact consecutive-factorial recurrence; it is not an improvement to the recent [prime-modulus bound of Agustín-Aquino and Hernández Santiago](https://hexagonmath.org/pdf/2612.00593v1).

## An elementary labeled-graph lemma

Let $M\ge2$ be a modulus, let $I$ be an interval of factorial indices all below the smallest prime factor of $M$, and put $A=\{n!\bmod M:n\in I\}$. Let $\mathcal R$ be any set of ordinary integer primes $r$ such that both $r-1$ and $r$ lie in $I$. Suppose $\prod_{r\in S}r<M$ for every subset $S$ of $\mathcal R$ of size at most $t$. Then
$$
 |A|\ge c\,|\mathcal R|^{t/(t+1)}
 \tag{2}
$$
with an absolute $c>0$.

Take left and right copies of $A$ and insert just the actual adjacent edge $((r-1)!,r!)$ for each $r\in\mathcal R$, interpreted modulo $M$. Each vertex is a unit. Its ordered endpoint ratio is the integer label $r$ modulo $M$, so distinct primes give distinct edges and the graph is simple. If there were a simple cycle of length $2s\le2t$, multiplying the edge ratio congruences around the cycle would equate the products of two disjoint sets of $s$ prime labels modulo $M$. Both products are positive and less than $M$, so they would be equal as integers, contradicting unique prime factorization.

For completeness, let $m=|A|$ and $E=|\mathcal R|$. Pruning all vertices of degree less than $E/(2m)$ leaves a nonempty subgraph of minimum degree at least $E/(2m)$: deleting all vertices would remove strictly fewer than $E$ edges. If $E/(2m)\le2$, then $m\ge E/4$. Otherwise a non-backtracking search to depth $t$ in this subgraph has no repeated vertices, because a repetition would give a cycle of length at most $2t$. Hence $2m\ge(E/(2m)-1)^t\ge(E/(4m))^t$, which proves (2) with an absolute constant. Disconnected components cause no problem.

For (1), take only prime labels $r$ between $\lceil p/2\rceil+1$ and $p-1$, and use $t=e$: each product of at most $e$ labels is strictly smaller than $p^e$. There are $\gg p/\log p$ such labels by the prime number theorem. More generally, restricting to indices up to $B<p$ allows $t=\lfloor e\log p/\log B\rfloor$ when the labels are strictly below $B$; the lemma also applies to composite moduli with the same product condition. At square depth the prime-only choice is natural: a larger set of distinct labels with no multiplicative pair collisions is not available at linear scale (see [Liu and Pach, on multiplicative Sidon sets](https://arxiv.org/abs/1808.06182)). This observation does not preclude better estimates using the actual geometry of the factorial edges.

## What this says about shift coverage

Let $A_{p,2}^{\rm late}$ be the factorial residue set with $\lceil p/2\rceil\le n<p$. The exact density of shifts $c$ for which at least one prime in a fixed finite set of primes gives
$$
 p^2\mid n!+c,\qquad \lceil p/2\rceil\le n<p,
$$
is $1-\prod_p(1-|A_{p,2}^{\rm late}|/p^2)$ by CRT. If one could show $\sum_p|A_{p,2}^{\rm late}|/p^2=\infty$, then for each fixed $K$ almost every shift, in natural density, would have at least $K$ distinct late witness rows and primes. To see the distinctness, use $K$ disjoint finite prime blocks with each block's smallest prime more than twice the preceding block's largest prime, and use divergence to make the missed fraction in each block arbitrarily small. The row ranges are then disjoint. This conditional density statement for every fixed $K$ would still not by itself give infinitely many witnesses for any **prescribed** shift. The lower bound (1) at $e=2$ does not prove the required divergent series.


## A count of squarefree shifts with several late witnesses

For every fixed integer $K\ge1$, if $N$ tends to infinity and $N^{2(K+1)}\ll_K\sqrt X$, then
$$
 \#\{c\in[X,2X]\text{ squarefree}:\text{at least }K
       \text{ distinct late rows with distinct square-prime witnesses}\}
 \gg_K \frac{X}{N^{K/3}(\log N)^{5K/3}}.
$$
Here all witness primes lie in $[N,2N]$ and all their rows satisfy $\lceil p/2\rceil\le n<p$. In particular all the rows tend to infinity with $N$. The shift $c$ is varying.

At each $p\in[N,2N]$ choose $R\asymp(N/\log N)^{2/3}$ distinct residues from (1) at depth 2, with one late representative row for each residue. For any collection of $K$ distinct primes, at least $R(R-1)\cdots(R-K+1)\gg_K R^K$ assignments have distinct representative rows. Each assignment specifies a distinct unit congruence for $c$ modulo $Q=\prod p^2$. The squarefree count in this class in $[X,2X]$ is
$$
 \frac{X}{Q}\prod_{\ell\nmid Q}(1-\ell^{-2})+O(\sqrt X)
$$
by elementary Möbius inversion; the main term dominates uniformly under the given size condition as $N\to\infty$ since $Q\ll_K\sqrt X/N^2$. Summing gives a first moment of order at least $X[N^{-1/3}(\log N)^{-5/3}]^K$ for the number $u(c)$ of suitable $K$-prime assignments.

To remove multiplicity, let $m(c)$ count how many of the primes selected through this construction have any chosen residue matched by $c$. The representative is unique for each prime, and $u(c)\le\binom{m(c)}K$. Pointwise
$$
 \mathbf 1_{u(c)>0}\ \ge\ u(c)-K\binom{m(c)}{K+1}.
$$
This is immediate for $m(c)\le K$, and for $m(c)\ge K+1$ follows from $\binom mK-K\binom m{K+1}\le1$. The second sum over $c$ is $O_K(X[N^{-1/3}(\log N)^{-5/3}]^{K+1})$: for $K+1$ primes there are at most $R^{K+1}$ compatible CRT classes modulo their product of squares, and each contains $O(X/Q)$ integers, without any squarefree requirement. This is smaller than the first moment by a factor tending to zero. The argument counts many large shifts but cannot make a single shift recur indefinitely.
