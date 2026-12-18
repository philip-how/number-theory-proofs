# High square owners can change while the pure Kummer tower stays fixed

*AI-assisted research note. This is a comparison between actual integer shifts of different heights, not a result ruling out owners of fixed \(+3\).*

Fix \(P>X\ge2\). Select primes \(P<p\le2P\), \(p>3\), ordinary for both bases 2 and 3. A *tame row* at \(p\) is an integer \(1\le n\le X\) with \(2^n\equiv-3\bmod p\). Independently for every selected prime, either choose one such row and prescribe any exact depth \(k_p\ge2\), or require that every tame row have depth one. There are arbitrarily large prime exponents \(t\) for which the integer shift \(c_t=3^t\) realizes all the prescriptions. The same \(t\) can preserve:

- every tame mask of \(2^n+3\), for all exponents \(n\), at every prime at most \(2P\);
- the individual orders of \(-3\) modulo \(q^j\) at every prime \(q<t\), \(q\ne3\), and every \(j\ge1\);
- the actual fields \(\mathbb Q(\zeta_R,(-3)^{1/R})\) at **all** levels \(R\) prime to \(t\), as well as their composita with fixed base-2 Kummer fields.

The prime support of the shift stays \(\{3\}\). It is only the relative lifted phase, not the tame mask, individual order, or unlabeled mixed compositum, that changes. A [separate calculation](plus-three-labeled-mixed-kummer-discriminants.md) shows exactly where the phase resides in labeled mixed subfields.

## Choosing the owner at a prime

Use odd \(t\equiv1\bmod E\), where
\[
 E=2\operatorname{lcm}_{\substack{q\le2P\\q\nmid 6}}
                         \operatorname{ord}_q(-3).
\]
Then \(3^t\equiv3\bmod q\) for all relevant \(q\); at 2 and 3 there are no tame divisors to match. No selected \(p\) divides \(E\): \(p\mid q-1\) with odd \(q\le2P<2p\) would require \(q=p+1\), impossible. One may also pin any specified higher prime powers at primes below the band other than 3 by adding their \(\operatorname{ord}_{q^j}(-3)\) to the lcm; its prime factors are at most \(q\).

For each tame row at a selected prime, raising \(2^n/(-3)^t\) to \(p-1\) and using the logarithm on \(1+p\mathbb Z_p\) gives the exact integer valuation
\[
 v_p(2^n+3^t)
 =v_p\left(n\log(2^{p-1})-t\log(3^{p-1})\right)
 =1+v_p(t-n\mu_p),
 \qquad
 \mu_p=\frac{\log(2^{p-1})}{\log(3^{p-1})}\in\mathbb Z_p^\times .
\]
The first equality uses that powers prime to \(p\) and the logarithm preserve the valuation of the difference from 1. If \(p\) is ordinary for 2 but Wieferich for 3, the first term has valuation exactly one since \(1\le n<p\), and the second has valuation at least two; such a prime automatically has depth one at every tame row for all these choices.

To prescribe depth \(k_p\), take \(t\equiv n\mu_p+p^{k_p-1}\bmod p^{k_p}\). This is a reduced class; no other physical row in the window has the same value of \(n\mu_p\bmod p\). To remove every owner at \(p\), simply choose a nonzero class avoiding these values. It exists: the tame rows are in at most one class modulo \(\operatorname{ord}_p(2)\ge3\), and their count is at most \(\lceil X/3\rceil<p-1\). CRT with the condition modulo \(E\), then Dirichlet, provides arbitrarily large prime \(t\). For example \(p=67,n=6,t=1277\) gives \(2^6+3=67\) of depth one, while \(2^6+3^{1277}\equiv 9\cdot67^2\bmod67^3\) has depth two; \(t\equiv1\bmod\operatorname{ord}_{67}(-3)=11\).

## Field equality, height, and several bands

At every \(R\) prime to \(t\), choose \(\alpha^R=-3\); then \((\alpha^t)^R=-3^t\). Bézout recovers \(\alpha\) from \(\alpha^t\) and \(-3\). This gives equality of the fields, not just equality of their ideal splitting counts. Individual prime-power orders are also preserved when \(q<t\), \(q\ne3\), since \(t\) is prime to \(q^{j-1}(q-1)\); at the same primes the intrinsic Wieferich depths from base 3 agree by LTE. If a finite collection of Kummer levels is specified in advance, take \(t\) larger than all of them.

For a quantitative bound, if the combined CRT modulus is \(M\) and \(B\) bounds the scan, the prescribed levels and all prime factors of \(M\), take an auxiliary prime \(\ell\in(B+2,2B+4)\) and also require \(t\equiv-1\bmod \ell\). Then \(t>B\) and Linnik gives \(t\ll(BM)^6\) with an absolute implied constant (any exponent larger than 5.5 suffices; see [Xylouris's account and improvement](https://arxiv.org/abs/0906.2749)). The tame-only \(E\) has \(\log E=O(P)\) since \(E\mid2\operatorname{lcm}(1,\dots,2P)\). This still allows the shift \(3^t\) to grow dramatically; it is not a small-height perturbation.

For a general finite range \([P_{\min},P_{\max}]\), with tame pins only at the selected primes (and optional lower primes), join two selected primes \(p<q\) if \(p\mid \operatorname{ord}_q(-3)\). Each vertex has at most \(\lfloor\log P_{\max}/\log P_{\min}\rfloor\) earlier neighbors, because their product divides \(q-1\). Greedy coloring yields an independent set retaining at least the reciprocal of one plus this bound of any given nonnegative weight. The same construction works within that set. For a full set without thinning, the exact issue is simply compatibility of the chosen local residue classes with \(t\equiv1\bmod E\), including any extra scan-wide pins.

## What the comparison does not preserve

This does not preserve the **label** of each mixed line: raising the radical of \(-3\) to \(t\) relabels the \(-3\) coefficient by multiplication by \(t\) on the exponent lattice. Labels carry the missing relative phase.

Nor does the comparison preserve height or every pure Kummer level including \(t\). In fact the fields at all prime levels together identify the positive integer 3. For any \(\ell\ne q\), if \(q\ne3\) divides a competing integer \(c\), equality of the two prime-level fields forces \(\ell\mid v_q(c)\): the original field is unramified at \(q\), whereas an \(\ell\)-th root of \(-c\) has fractional \(q\)-adic valuation otherwise. Thus equality for prime levels at most \(H\) already forces \(v_q(c)\) to be divisible by the product of those levels other than \(q\). If there is no extra prime in \(c\), write \(c=3^t\). Level 2 forces \(t\) odd, and any odd prime \(\ell\mid t\) collapses the \(c\)-field at level \(\ell\) to the cyclotomic field, unlike the original. Noncollapse for \(\ell\ne3\) follows from the valuation at 3; for \(\ell=3\) it follows because a real pure cubic field is nonnormal and cannot lie in an abelian extension. Consequently agreement at every prime level gives \(t=1\). The finite and prime-to-\(t\) masks above isolate a limitation of using tame or unlabeled field data alone, not a limitation on approaches that exploit actual height or labeled wild information.


## Quantitative cost of matching even the tame mask

There is a height obstruction to preserving the mask in the reverse direction. Suppose a positive integer \(c'\ne3\) agrees with the tame mask of \(3\) for all exponents at all odd primes \(p\le Y\). The same argument applies if just exponents \(1\le n\le H\) are compared, with \(Y\) replaced by \(\min(Y,H+1)\). At every prime in
\[
                 D_3=\{p\nmid6:\ -3\in\langle 2\bmod p\rangle\}
\]
there is a tame hit, of least positive exponent at most \(\operatorname{ord}_p(2)\le p-1\). Agreement at that hit forces \(p\mid c'-3\). The [Artin–Stephens support calculation](dyadic-every-fixed-shift-recurring-squares-grh.md), using the independently checked Dedekind ERH as explained in the [main note](dyadic-every-fixed-shift-recurring-squares.md), gives \(D_3\) natural relative density greater than \(0.55\). Consequently
\[
                  \log|c'-3|\ge(0.55+o(1))Y.
\]
Thus even raw tame incidences, without requiring equality of residues at the primes where the original mask is empty, distinguish fixed \(3\) from all bounded-height competitors once the scan is large enough.

For a competitor with the same sole prime support, \(c'=3^t,\ t>1\), the penalty is larger: in this situation \(\log t\gg Y^{0.53}\). Here is one way to obtain the exponent. In the [moving-shift sieve proof](eventual-squarefree-shifts-large-sieve.md), the prime-predecessor strip estimate and the clipped covariance argument apply to the full initial prime interval as well (or first to fixed-ratio bands and then let the lower endpoint shrink). With the same clipping parameters, at proportion \(b=0.45\) the covariance upper bound on the log-mass above the cutoff is less than \(0.423\). Xi's bound \(U\) used there has integral less than \(0.069\) over \([0.5,0.53]\), for instance by the increasing upper Riemann sum of mesh \(10^{-4}\), whose rational upper certificate is \(687859107321483/10^{16}\) (use the same twenty-term log series and directed rounding as in the linked sieve note, now with 300 mesh points). Hence the log-mass above \(0.53\) is at least \(0.5-0.069-o(1)>0.423\), forcing a relative proportion strictly above \(0.45\) for \(P^+(p-1)>p^{0.53}\). Intersect with \(D_3\) in a sufficiently wide fixed-ratio interval below \(Y\), leaving \(\gg Y/\log Y\) primes. For all but \(o(Y/\log Y)\) of them the large divisor \(q=P^+(p-1)\) actually divides \(\operatorname{ord}_p(3)\): otherwise \(p\) divides \(\prod_{d\ll Y^{0.47}}(3^d-1)\), whose logarithm is \(O(Y^{0.94})\). Each \(q\gg Y^{0.53}\) can occur for at most \(O(Y^{0.47})\) of the primes since \(q\mid p-1\). There are therefore \(\gg Y^{0.53}/\log Y\) distinct such \(q\), all dividing \(t-1\) by tame agreement. Taking their product proves the claimed lower bound. This constrains the height needed to preserve the mask; it does not constrain the wild label for the original fixed shift.


For shorter exponent scans there is an independent strengthening using checked \(abc\). If only \(1\le n\le H\) and \(p\le Y\) are tested, put \(T\) a small fixed constant times \(\min(H,\log Y)\). All prime divisors of the rows \(2^n+3\), \(T/2\le n\le T\), then lie below \(Y\). The [valuation-one incidence estimate](pure-power-fixed-shift-square-progressions-abc.md#logarithmically-many-distinct-witness-primes-and-a-general-shift-alternative) shows that their distinct high-order valuation-one primes have total logarithmic weight \(\gg T^2\): the smaller orders contribute \(O(\gamma T^2)\), and any larger order occurs only \(O(1/\gamma)\) times in this interval. All the distinct primes retained must divide \(c'-3\) if the tame masks agree. Therefore \(\log|c'-3|\gg\min(H,\log Y)^2\) in addition to the earlier bound. This is useful even when the exponent scan is too short to see every occupied tame class.
