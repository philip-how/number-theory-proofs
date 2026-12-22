# Prime shifts with logarithmic-size banks at fixed rows and recurrent prime rows

This gives an explicit construction of some fixed prime shifts of powers of two and of factorials. It is not a statement for every fixed shift, and it gives no squarefree-infinitude result.

Fix a reduced exponent class `b mod h`, a reduced shift class `a mod m`, a fixed finite list of distinct positive factorial indices `j_1,…,j_t` (possibly empty), and a fixed integer `E≥2`. There is one fixed prime exponent `r_0≡b mod h` and arbitrarily large primes `c≡a mod m` with pairwise disjoint prime banks `B_D,B_1,…,B_t`, each consisting of
```
≫ log c / log log c     primes p ≍ log c.
```
One may prescribe any anchor depths in `[2,E]) for the banks before constructing c. The bank `B_D` has these exact valuations in the single value `2^(r_0)+c`; for each i, the bank `B_i` has them in `j_i!+c`. All factorial witnesses are exterior; among the listed anchor values none of the chosen primes divides a value to which it was not assigned. Moreover the **same** (B_D) allows any new assignment of exact depths `e_p≥2` simultaneously on infinitely many prime exponents `n≡b mod h` for the fixed chosen c. With a bounded new depth assignment their progression modulus is polynomial in c.

This order of bank size at the fixed anchor rows is optimal up to constants, since the product of their prime squares divides the corresponding integer of size `c+O(1)`. It differs from [the typical-shift result](dyadic-shifts-simultaneous-prime-depths.md): here the shifts are constructed, the owners are logarithmic rather than about square-root size, and there is an assigned fixed initial prime exponent. No effective abc or Dedekind ERH is needed for this construction.

## An unconditional bank from Bachmann's determinant

Call p ordinary if `2^(p−1)≠1 mod p²`. We need only a weak positive ordinary relative density, which follows directly from [Bachmann, *There are infinitely many non-Wolstenholme and non-Wieferich primes*, Lemmas 2–4 and §4](https://arxiv.org/html/2612.09531v1), without the sharper density refinements in this repository. Here are the quantitative details.

Given large Y, look at primes `q≡1 mod24` in `(Y/2,Y]`. If all are ordinary, the fixed-modulus prime number theorem supplies `(1/16+o(1))Y/log Y` ordinary primes. Otherwise use one Wieferich such q, and write `q=24u+1`. The Wieferich assumption at q guarantees the nonzero integral determinant in Lemmas 3–4. Its log absolute value is at most `(13+o(1))u²`. For each Wieferich p in `(6u,24u)`, Lemma 2 yields a matrix rank at most `p/12+1` modulo p, hence divisor exponent at least `2u-p/12-1` in this determinant where the bound is positive. The sum of these exponents times log p **over all primes** in the interval is `(27/2+o(1))u²` by the prime number theorem, as in Bachmann's proof. Each omitted ordinary prime costs at most `2u log(24u)` in this sum. Therefore at least `(1/4+o(1))u/log u` primes in that interval must be ordinary. Since `u≥(1/48-o(1))Y`, this gives lower relative natural density at least `1/192`. The two cases cover every sufficiently large Y.

Choose a fixed prime `r_0>400` in the progression `b mod h` by Dirichlet. Removing primes `p≡1 mod r_0` costs only `(1/(r_0-1)+o(1))Y/log Y`; thus a fixed positive proportion of all primes through Y remain ordinary. Remove also finitely many small primes, including those dividing `mh r_0`, those at most all j_i, and those not exceeding the largest nonzero difference between two of the fixed integers `2^(r_0),j_1!,…,j_t!`. (These integers are distinct because `r_0>400` is prime and no factorial from 3 onward is a power of two.) Removing primes below a sufficiently small fixed fraction of Y leaves a positive proportion. Divide the remaining interval into a fixed number of dyadic bins; some bin `[U,2U)`, with U comparable to Y, contains `≫U/log U` retained odd primes. Split a fixed positive proportion of them into each of the `t+1` banks.

## Prime shift and anchor depths

For each selected prime p let `H_p=2^(r_0)` in the dyadic bank and `H_p=j_i!` in factorial bank i. Prescribe any integer `a_p∈[2,E]` and impose
```
c ≡ p^(a_p)−H_p        mod p^(a_p+1).
```
This is a reduced class at each selected p. Together with `c≡a mod m` it gives a single reduced class by CRT. Put `J=product_p p^(a_p+1)`; the total modulus is mJ. The uniform [Linnik theorem](https://arxiv.org/abs/0906.2749) gives a prime c in this class with `c≪(mJ)^L` for an absolute constant L. Conversely, the positive integer `c+2^(r_0)` is divisible by `product_(p∈B_D) p^(a_p)`. As every bank has `≫U/log U` primes in `[U,2U)`, these upper and lower estimates give `log c≍U` and therefore c tends to infinity and the claimed sizes hold. The CRT classes give the exact valuations and the excluded small-difference primes ensure no cross-anchor divisibility. Each p in a factorial bank exceeds its given row index and cannot divide c, so these are genuine exterior witnesses.

## Recurring exact depths on prime exponents

Let `d_p=ord_p(2)` for `p∈B_D` and `L_0=lcm(h,{d_p:p∈B_D})`. Each d_p divides p−1. Since no selected p is 1 modulo r_0, and `gcd(r_0,h)=1`, it follows that `gcd(r_0,L_0)=1`. Also each bank prime p is coprime to L_0: no two odd primes p,q in the same half-open dyadic bin have p dividing q−1 (as `q<2p`, the only possible positive multiple would give `q=p+1`), and p∤h.

Take any new depth assignments `e_p≥2`. Write `n=r_0+L_0 s`. Since p is ordinary and p∤L_0, the unit `2^L_0` generates the full principal-unit group modulo every p-power. The unit `−c/2^(r_0)` is 1 modulo p² from the anchor depth. The equation `(2^L_0)^s≡−c/2^(r_0) mod p^e_p` therefore specifies one class of s modulo `p^(e_p−1)` and this class has `s≡0 mod p`. Avoid its single lift to the next depth to get some class modulo `p^e_p` with exact valuation `e_p`. Combining these classes by CRT gives an exponent progression modulo `L_0 product_(p∈B_D) p^e_p`. It is reduced at every prime dividing L_0 by the r_0 condition, and at every selected p because `n≡r_0 mod p`. It remains inside `b mod h`. Dirichlet yields infinitely many prime n in it. If the new depths are bounded, its modulus has logarithm `O(sum_(p∈B_D) log p)=O(log c)` (with h fixed), as claimed.
