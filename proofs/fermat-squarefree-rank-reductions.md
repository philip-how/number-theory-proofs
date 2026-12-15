# Squarefree values of \(2^n+1\): exact order-rank reductions

Put $F_s=2^{2^s}+1$. On the slice $n=2^s u$ with $u$ odd, $F_s$ always divides $2^n+1$. Thus a nonsquarefree $F_s$ eliminates the slice. Suppose for the rest of the slice argument that $F_s$ is squarefree.

For an odd prime $p$ dividing some term in the slice, write $\operatorname{ord}_p(2)=2^{s+1}d_p$ with $d_p$ odd. Then $p\mid2^n+1$ precisely when $d_p\mid u$. In that case the lifting-the-exponent formula gives
$$
v_p(2^{2^s u}+1)=v_p(2^{2^s d_p}+1)+v_p(u/d_p).
$$
The first term is at least two precisely when $p$ is a base-$2$ Wieferich prime. In fact, writing $p-1=2^{s+1}d_p m$ with $p\nmid m$ shows that first valuation equals $v_p(2^{p-1}-1)$. Also $p\nmid d_p$. Consequently the square-witness exponent set is exactly the union of multiples, restricted to odd $u$, of
$$
\mathcal B_s=\{d_p:p\text{ Wieferich}\}\ \cup\
    \{p d_p:p\text{ not Wieferich}\},
$$
where all primes in the union have the indicated dyadic order factor. These moduli are odd; none is one in a squarefree seed slice.

## Density

The [Davenport–Erdős theorem](https://users.renyi.hu/~p_erdos/1936-04.pdf) says that sets of multiples have logarithmic density equal to their lower asymptotic density, and to the supremum of finite-multiple-union densities. This also gives the relative version on odd integers for $\mathcal B_s$. Indeed the even part of a union of odd-modulus multiples is its dilation by two, so the relative logarithmic density on odd integers agrees with the full logarithmic density. Finite unions give the matching lower bound for the relative lower asymptotic density, and partial summation gives the opposite inequality. Taking complements, the squarefree set on this slice has relative logarithmic density equal to its relative upper asymptotic density, both equal to the infimum of finite-square-sieve survival densities. No summability hypothesis is required for this equality.

The ordinary coefficients $p d_p$ satisfy $\sum_p 1/(p d_p)<\infty$: for fixed $s$, $p\le2^{2^s d_p}+1$ gives $d_p\gg_s\log p$, and $\sum_p 1/(p\log p)$ converges. Their multiples alone leave positive density. To see this, in a finite sieve the prime-adic valuations of the trial integer are independent under uniform residues modulo a common multiple. The events of avoiding multiples of a specified modulus are decreasing in these valuations, so Harris's inequality bounds their joint probability below by the product of their separate probabilities. The infinite product for the ordinary moduli is positive. The same inequality, grouping all ordinary conditions into one event and all Wieferich conditions into another, gives
$$
\delta_{\rm ordinary}\,\delta_{\rm W}\ \le\ \delta_{\rm squarefree}\ \le\ \delta_{\rm W},
$$
where the symbols denote logarithmic survival densities among odd $u$. Thus positivity in a squarefree seed slice is **equivalent** to the Wieferich rank set $\{d_p:p\text{ Wieferich}\}$ not being a Behrend set (its multiples do not have full logarithmic density). In particular convergence of $\sum_{p\ {\rm Wieferich}}1/d_p$ in that slice suffices but is not required.

Over all $n$, the logarithmic density of squarefree values also exists, with value $\sum_{s\ge0}2^{-s-1}\delta_s$, assigning zero to a nonsquarefree seed. The lower asymptotic density of the bad set is at least the same weighted sum of bad slice densities, by retaining finitely many slices and using their individual lower bounds. Partial summation gives the opposite inequality. Thus the full logarithmic density of good exponents is again their upper asymptotic density.

## Infinitude

Infinitude can instead be tested on prime-power rays. In each slice the good odd integers $u$ form a set closed under divisors, since $2^{2^s d}+1$ divides $2^{2^s u}+1$ for $d\mid u$ odd. Such a set is infinite only if it contains infinitely many primes or contains every power of at least one prime: if the prime set were finite and all exponents bounded, it would be finite. Therefore $2^n+1$ is squarefree infinitely often if and only if good exponents of the form $2^s$ or $2^s r^a$ (an odd prime $r$, $a\ge1$) occur infinitely often.

For a squarefree seed and an odd prime $r$, if $r\mid F_s$ then the ray fails starting at $a=1$, by the extra $r$ in the exponent. Otherwise an ordinary prime witness is impossible on the ray: any such modulus $p d_p$ dividing $r^a$ would force $p=r$, $d_p=1$ and $r\mid F_s$. The first bad exponent is exactly the smallest $b\ge1$ for which some base-$2$ Wieferich prime has order $2^{s+1}r^b$, if such a prime exists. This isolates a different obstruction from the density criterion; zero logarithmic density does not imply finiteness.

Neither criterion proves infinitude. If it were established, the two base-two families in Erdős #1102 would both fail property P: the translate by $2$ of $2^n-1$ gives $2^n+1$, and the translate by $1$ of $2^n+1$ gives $2(2^{n-1}+1)$.
