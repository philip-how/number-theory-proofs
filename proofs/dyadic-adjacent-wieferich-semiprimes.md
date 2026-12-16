# Adjacent dyadic failures force squared-modulus pseudoprimes

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

An unconditional implication: if both $2^{4r}+1$ and $2^{8r}+1$ are nonsquarefree for an odd prime $r\ne17,257$, then there is a squarefree semiprime $N=pq$ with
$$
 N^2\mid2^{N-1}-1,\qquad \operatorname{ord}_{N^2}(2)=16r,\qquad
 \log N\le 6r\log2+O(1).
$$
Thus an $o(\log Y/\log\log Y)$ bound on these mixed-order semiprimes up to $Y$ would imply that for a relative density-one set of prime $r$, at least one of the two powers is squarefree. Even a limit inferior for the normalized semiprime count strictly below $1/(6\log2)$ implies infinitely many squarefree values. No bound of this strength is proved here.

## Proof and general form

More generally fix $s\ge2$ for which both seeds $F_s=2^{2^s}+1$, $F_{s+1}=2^{2^{s+1}}+1$ are squarefree. Discard prime $r$ dividing either seed. If a prime square divides $2^{2^s r}+1$, it cannot come from the seed, since its valuation there is unchanged by lifting along the odd multiplier $r$. A remaining witness $p$ has
$\operatorname{ord}_{p^2}(2)=\operatorname{ord}_p(2)=2^{s+1}r$: the order at either modulus divides $2^{s+1}r$ but not $2^sr$, and a pure power-of-two order is exactly the seed case modulo $p$. Similarly a witness $q$ for the next color has both orders equal to $2^{s+2}r$. Both witnesses are Wieferich primes, and their orders make them distinct.

The lower-color order implies $p\equiv1\bmod8$ because $s\ge2$. Hence 2 is a quadratic residue modulo $p$, so its order divides $(p-1)/2$, and $p\equiv1\bmod 2^{s+2}r$. The same congruence follows immediately for $q$ from its upper-color order. Thus $pq-1$ is divisible by $2^{s+2}r$, the least common multiple of the two orders modulo the prime squares. The remainder theorem gives the claimed squared-modulus relation, and
$$
 pq\le\sqrt{(2^{2^s r}+1)(2^{2^{s+1}r}+1)}
      \le\exp(3\cdot2^{s-1}r\log2+O(1)).
$$
The order modulo $N^2$ recovers $r$ and $s$, so choices for different prime $r$ cannot yield the same semiprime. For any fixed $s,r$, the number of these mixed-order semiprimes equals the product of the two numbers of square-witness primes. The proof does not select witnesses from a special residual-size range.

For $s=2$ both seeds are prime, namely 17 and 257. If every sufficiently large prime $r$ gave a failure at both colors, the bound on $N$ and the prime number theorem would force at least $(1/(6\log 2)-o(1))\log Y/\log\log Y$ such semiprimes up to $Y$. The same injection bounds the proportion of bad prime rows by $o(1)$ under the stated little-oh assumption.

An infinitude of squarefree $2^m+1$ would refute property $P$ for both signed families with **positive** shifts: shift 2 for $2^m-1$, and shift 1 for $2^{m+1}+1$, since $2^{m+1}+2=2(2^m+1)$. Those conclusions here remain conditional on the semiprime count. The count concerns the exponent $N-1$, not the Euler-quotient condition studied by [Agoh, Dilcher and Skula](https://doi.org/10.1006/jnth.1997.2162); and polynomial upper bounds for [ordinary semiprime pseudoprimes](https://doi.org/10.1007/s13370-025-01338-1) do not give the required logarithmic bound.

## The two-prime criterion within a fixed odd rank

Among Wieferich primes with a common odd part $d$ of their base-2 orders, attach to $p$ the interval $[e_p,v_p]=[v_2(\operatorname{ord}_p(2)),v_2(p-1)]$. The integer $d$ divides every $p-1$. Two distinct primes of the same $e_p$ always give a squared-modulus pseudoprime. For two with $e_p<e_q$, their product does so exactly when $v_p\ge e_q$: the odd part of the order already divides $pq-1$, and if $v_p<e_q\le v_q$, then $v_2(pq-1)=v_p$.

If no pair works, all $e_p$ are distinct and these intervals are disjoint in order. In any product of at least two of the primes, the smallest $v_p$ is unique, so it is also the exact valuation of the product minus one. This is below the largest $e_p$ in the product. Thus no larger product works either. In this common-odd-rank setting, any squared-modulus pseudoprime with several distinct Wieferich factors contains a two-prime one. This is a structural restriction, not a bound on how many such pairs exist.
