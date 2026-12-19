# Global separation of untwisted shifted-factorial power classes

*AI-assisted proof note related to Erdős #1102.* The greatest-common-divisor estimate below is abc-free. The conclusions about large private primes and parity kernels use the independently checked abc theorem as stated in [Sutherland's verification report](https://math.mit.edu/~drew/abc/). They are about the actual shifted integers \(n!+c\), not the twisted products \(n!(n!+c)\). Distinct large parity classes do not mean the shifted integers themselves are squarefree.

Fix \(0<\kappa<\log 2\). Call \((n,c)\) eligible if \(n\) is sufficiently large and \(0<|c|\le\exp(\kappa n)\). If only positive shifts are allowed, one can instead fix any \(\kappa<\log3\). Write \(F_n=n!\), \(L_n=\log F_n\), \(V_{n,c}=F_n+c>0\), and call \(c/F_n\) the normalized shift. For distinct normalized shifts and \(m\ge n\),
\[
 \log\gcd(V_{n,c},V_{m,d})\ll_\kappa m\sqrt{\log m}.
 \tag{1}
\]
This is a bound on the **whole gcd**, uniform even when the ratio \(m/n\) is unbounded.

With checked abc it follows, uniformly as \(n,m\to\infty\), that distinct normalized shifts satisfy
\[
 \log\operatorname{sf}(V_{n,c} V_{m,d})
       =(1-o_\kappa(1))(L_n+L_m),
 \tag{2}
\]
where \(\operatorname{sf}\) denotes the positive squarefree part. Moreover, a collection of \(o_\kappa(\sqrt{\log N})\) labels with pairwise distinct normalized shifts and indices all at least \(N\) is multiplicatively independent modulo every integer exponent \(r\ge2\): a product of their values with integer exponents is an \(r\)-th power of a rational only if every exponent is a multiple of \(r\). Here the indices have no upper limit relative to \(N\).

In particular, for a fixed \(r\ge2\), the complete collision rule for power classes of eligible labels, once the indices are sufficiently large, is:
- identical label;
- \(m=n+1\), \(m\) itself an \(r\)-th power, and \(d=m c\).

For fixed nonzero shifts in a finite menu, the second case is eventually impossible. Hence the untwisted squarefree parts are globally distinct for that menu.

## Whole-gcd bound

If \(m=n\), the gcd divides \(d-c\ne0\), so (1) is immediate. Otherwise put \(R=F_m/F_n\) and \(x=m/n\).

We first exclude zero determinants at these shift heights. If \(F_n/|c|\) is a positive rational \(u\)-th power with \(u\ge2\), then in any fixed band \(n/(j+1)<p\le n/j\), for large \(n\) we have \(v_p(F_n)=j\), so \(v_p(c)\ge j\bmod u\). Weighted by the prime number theorem over finitely many such bands, this gives
\[
 \log |c|\ge \left(\sum_{j\le M}\frac{j\bmod u}{j(j+1)}-o_M(1)\right)n
\]
for every fixed integer \(M\). For fixed \(u\), the infinite sum is \(\log u\), by differencing \(j\bmod u\) and subtracting \(H_{\lfloor M/u\rfloor}\) from \(H_M\), with an endpoint error \(O(u/M)\). The lower bound is uniform enough over \(u\): for \(u>M\) the finite sum is \(H_{M+1}-1\), which can be made larger than any fixed threshold. It follows that for sufficiently large \(n\), this rational power condition is impossible for any \(u\ge2\) when \(\kappa<\log2\), and for any odd \(u\ge3\) when \(\kappa<\log3\).

Adapt the Dirichlet determinant from [the prime matching note](factorial-exact-once-matchings.md). For an integer \(Q\ge2\), use \(1\le u\le Q\) and an integer \(v\ge1\) with \(|u m-v n|\le n/Q\) and \(v\le Qx+1\). Divide \(u,v\) by their gcd so that they are coprime, preserving the bounds. Let
\[
 G=\gcd(F_m^u,F_n^v),\qquad A=F_m^u/G,\qquad B=F_n^v/G.
\]
The identity \(A F_n^v=B F_m^u\) implies that the **entire** gcd of \(V_{n,c},V_{m,d}\) divides \(A(-c)^v-B(-d)^u\). If this determinant vanished, the absolute values and coprimality of \(u,v\) would give \(F_n/|c|=W^u\), \(F_m/|d|=W^v\) for a positive rational \(W\), by comparing prime valuations. In the unrestricted-sign case the previous paragraph forces \(u=v=1\). For positive \(c,d\), the determinant can vanish only if \(u,v\) have the same parity, so both are odd and the higher threshold again forces \(u=v=1\). The signed equality then says \(c/F_n=d/F_m\), contrary to the hypothesis.

The full absolute weighted error in replacing \(v_q(F_t)\) by \(t/(q-1)\) over primes \(q\le t\) is \(O(t)\) by Legendre's formula. If the sum is extended from primes \(\le n\) to primes \(\le m\) for \(t=n\), its error is \(O(n(1+\log x))\): the added valuations are zero, and by partial summation the added sum of \(\log q/(q-1)\) is \(O(1+\log x)\). Thus
\[
 \log A+\log B
 =\sum_{q\le m}|u v_q(F_m)-v v_q(F_n)|\log q
 \ll \frac{n\log m}{Q}+Qm(1+\log x).
\]
The shift factors add only \(O_\kappa(Qm)\) to the determinant's log upper bound. Set \(Q=\lfloor\sqrt{n\log m/(m(1+\log x))}\rfloor\) if this is at least \(2\). The resulting bound is \(O_\kappa(\sqrt{nm(1+\log x)\log m})=O_\kappa(m\sqrt{\log m})\), because \((1+\log x)/x\le1\). If \(Q<2\), then \(x(1+\log x)>\log m/4\) and hence \(x\gg\log m/(1+\log\log m)\). The trivial bound by \(\log V_{n,c}=O(n\log n)\) then suffices. This proves (1).

The exponential rates are sharp for a uniformly sublinear bound in \(L_m\). Put \(m=k n\), \(B=F_m/F_n^k\), a multinomial coefficient \(<k^m\), and take \(c=1\), \(d=(-1)^{k+1}B\). The normalized shifts are distinct for large \(n\), but \(V_{m,d}=B(F_n^k+(-1)^{k+1})\) is divisible by \(F_n+1\). Thus the gcd has log \((1+o(1))n\log n\). Take \(k=2\) if both signs are allowed (\(d<0\)) and \(k=3\) if both shifts are positive, so the example reaches the respective endpoint shift height \(\exp((\log k)m)\).

## Actual prime exponents and the collision rule

By the [checked-abc radical deficit bound](factorial-radical-deficit-checked-abc.md), the total log weight of primes of valuation exactly one in \(V_{n,c}\) is
\[
 L_n-O_C(L_n/\log_3 n).
 \tag{3}
\]
This is uniform in the eligible shifts: the common gcd of the additive triple is at most \(|c|\), the primes of \(c\) cost \(\log|c|=O_C(n/\sqrt{\log n})\), and the effective height is asymptotic to \(L_n\). Equivalently (3) follows from the radical bound because a valuation \(v\ge2\) costs \(v-1\) in the radical deficit and \(v\le 2(v-1)\).

Retain only valuation-one primes private to one of the two terms in (2). Their total weight is at least the sum in (3) less twice the logarithm of the gcd in (1); their parity survives in the product. The upper bound by \(\log(V_{n,c}V_{m,d})\) gives (2), including when \(m/n\) is unbounded. For the growing-set independence assertion, consider a purported rational \(r\)-th power relation and a largest-index label whose exponent is nonzero modulo \(r\). Say its index is \(m\). The union of common primes with all other active terms costs at most \(s O_\kappa(m\sqrt{\log m})\) if there are \(s\) labels, which is \(o(L_m)\) under the stated bound. By (3) there is a valuation-one prime in the chosen label and not in any other active label. The valuation at that prime contradicts the relation. This also gives a private prime \(>(1-o(1))m\log m\) for that pivot, by the prime number theorem.

If two different labels have equal normalized shifts, then \(V_{m,d}=R V_{n,c}\). Their power classes are equal exactly when \(R\) is a perfect \(r\)-th power. By the [Erdős–Selfridge theorem](https://old.renyi.hu/~p_erdos/1975-46.pdf) a product of at least two consecutive positive integers is never a perfect power; thus only \(m=n+1\) is possible, and then \(R=m\). If their normalized shifts differ, the larger term has a private valuation-one prime by (1) and (3), excluding equality for every \(r\ge2\), even if \(r\) varies. This proves the exact rule.

## Larger independent families in short windows

There are two complementary private-prime ranges.

- **One factorial row, many shifts.** Fix \(\epsilon>0\). At any \(n\), take all nonzero eligible shifts in any interval of width at most \((1-\epsilon)n\log n\). Each \(V_{n,c}\) has valuation-one prime weight at least \((\epsilon-o_\kappa(1))n\log n\) above that width, by (3) and the prime number theorem. No prime exceeding the width can divide two of the values, since it would divide their nonzero difference. Hence the entire set, of size potentially \((1-\epsilon)n\log n\), has private primes and is independent modulo every exponent.
- **Consecutive indices, fixed finite shift menu.** For a fixed menu of size \(k\), let \(n\in[N,N+H]\) with \(H\le (1-\epsilon)\sqrt{2N/k}\), where \(0<\epsilon<1\). For a single label at \(n\) the common log prime weight with all other terms is at most
  \[
   k \sum_{m=N}^{N+H}|m-n|\log(N+H)+O_k(H+1)
      \le \tfrac{k}{2}H(H+1)\log(N+H)+O_k(H+1),
  \]
  by the direct ratio determinant \(cR-d\) in the appropriate direction, and the fixed difference at equal indices. This leaves private valuation-one mass at least \((1-kH^2/(2N)-o(1))N\log N\) in each term. Thus one can assign each term a prime of valuation one, private across the entire block, exceeding \((1-kH^2/(2N)-o(1))N\log N\). This gives a constant-scale refinement of the earlier \(o(\sqrt N)\) private-block argument.


## Independence for arbitrarily many separated labels

The proof of (1) in fact gives the uniform bound
\[
 \log\gcd(V_{n,c},V_{m,d})
   \ll_\kappa \sqrt{n m(1+\log(m/n))\log m}\quad(n\le m).
 \tag{4}
\]
For the short-gap case \(n\) and \(m\) are comparable, so this is equivalent to the earlier bound. For the long-gap case it is the uncollapsed optimized bound; if the optimal \(Q\) is below \(2\), then \(n\log m<2\sqrt{n m(1+\log(m/n))\log m}\), so the trivial bound suffices here as well.

In particular, for each shift bound there is a fixed \(\kappa_0>0\) such that any collection with distinct normalized shifts, sufficiently large indices, and at most \(\kappa_0\sqrt{\log(2^j)}\) labels in each dyadic interval \([2^j,2^{j+1})\) is independent modulo every exponent. There is no global bound on the number of labels; for infinite collections this means all finite relations. To see this, choose a largest-index active label \(m\) in a finite relation. The contribution to its forbidden log mass from a label \(j\) dyadic scales below it is \(O_\kappa(m\sqrt{\log m}\,2^{-j/2}\sqrt{1+j})\) by (4), with the first two scales bounded by \(O_\kappa(m\sqrt{\log m})\). The series of weights converges. Each scale has at most \(\kappa_0\sqrt{\log m}\) labels, up to an absolute constant for its own dyad. Thus a sufficiently small \(\kappa_0\) leaves positive private valuation-one mass at the pivot by (3). In particular, the conclusion holds for any fixed number of labels per dyadic interval beyond a large enough threshold.


## Exact collision rule for considerably larger shifts

For the collision rule alone there is a direct argument with larger shifts; it does not give the near-full relative-kernel estimate (2). Suppose \(0<|c|\le F_n^\alpha\), \(0<|d|\le F_m^\alpha\), with a fixed
\[
 0\le\alpha<\frac{5-\sqrt{17}}4.
\]
For unequal normalized shifts and \(m\ge n\), write \(u=L_n/L_m\le1\). The direct determinant \(cR-d\), together with the smaller value's own size, gives
\[
 \log\gcd(V_{n,c},V_{m,d})
 \le\big(\min\{u,1-(1-\alpha)u\}+o(1)\big)L_m
 \le\big(1/(2-\alpha)+o(1)\big)L_m .
\]
This applies also at \(m=n\). The exact-valuation bound from checked abc gives log weight \(\ge(1-2\alpha-o(1))L_m\) at primes of valuation one in the larger row. Since \(1-2\alpha>1/(2-\alpha)\), a positive proportion of this log weight is private to the larger row. The smaller row also has a valuation-one prime. Thus the two values are independent modulo every exponent as before, even with this enlarged shift allowance. Equal normalized shifts have exactly the same factorial-ratio collision rule.

If \(|c|\mid F_n\) and \(|d|\mid F_m\), one can take any fixed \(0\le\alpha<(3-\sqrt5)/2\) instead. The high-prime radical of the shifts is then one. The reduced triple after dividing by the shift magnitude has log height at least \((1-\alpha-o(1))L_m\), and the exact-valuation-one bound for primes above \(m\) is at least \((1-\alpha-o(1))L_m\). The same comparison uses \(1-\alpha>1/(2-\alpha)\). These are separate two-label bounds, not growing-family rank assertions in this larger shift range.


## Local untwisted parity independence without abc

This section uses the [abc-free small-kernel count](factorial-squares-polylogarithmic-count.md#an-explicit-exponent-from-burgess-packing) instead of checked abc. Fix \(B>0\) and \(0<b<2\), and write \(\mathcal L_X=(\log X)^2/\log\log X\). Outside \(O_{B,b}(X^{1-\delta})\) rows in \([X,3X]\), for some \(\delta>0\), **every** nonzero integer shift \(|c|\le n^B\) has
\[
 \log\operatorname{sf}(n!+c)> b\mathcal L_X.
 \tag{5}
\]
Indeed the cited count has exponent \((a+b)/2+\epsilon\), and the polynomial shift cutoff lies below \(\exp(a\mathcal L_X)\) for every fixed \(a>0\) eventually. Choose \(a,\epsilon\) small enough that the exponent is below one, applying the count in two dyads if needed. A polylogarithmic window following \(n\) consists entirely of good rows (5) for all but \(o(X)\) base indices, by summing over the possible offsets.

This gives three consequences.
1. In one good row \(n\), every polynomial-height shifted value has parity log weight \(\ge b\mathcal L_X-O_B(\log X)\) at primes \(>n\): a prime at most \(n\) dividing \(n!+c\) must divide \(c\). Hence all shifted values in *any* interval of shift width at most \(n\), or in at most \(n+1\) consecutive terms of an arithmetic progression of fixed step, have private parity primes above \(n\). A prime \(>n\) cannot divide two such values because their difference is the step times an integer of absolute value at most \(n\). Thus with \(B>1\) the untwisted parity rank can be \(n+1\) in a density-one set of rows with no use of abc.
2. Fix \(k\ge1\) and \(0<\kappa<2\). For all but \(o(X)\) base indices, in \(H+1\) consecutive rows with \(H=\lfloor\kappa\sqrt{\log X/(k\log\log X)}\rfloor\), take any at most \(k\) polynomial-height shifts per row with pairwise distinct normalized shifts. These values have private odd-valuation primes and are linearly independent modulo squares. By the elementary ratio determinant, the union of common prime divisors of a single value with all other selected values has log weight at most
   \[
     \tfrac{k}{2}H(H+1)\log(3X)+O_{B,k}(H\log X)
         =(\kappa^2/2+o(1))\mathcal L_X.
   \]
   Choose \(b\) in (5) larger than \(\kappa^2/2\). The difference leaves a positive multiple of \(\mathcal L_X\) of private parity weight. One may also require these primes to exceed the last index of the block: the additional primes above that row's own index but in the block have log mass at most \(H\log(3X)=o(\mathcal L_X)\).
3. Fix \(0<\sigma<2\). At all but \(o(X)\) base indices, every pair of polynomial-height labels in the following \(\lfloor\sigma\log X/\log\log X\rfloor+1\) rows, with distinct normalized shifts, has relative squarefree log weight \(\gg_{\sigma,B}\mathcal L_X\). Each parity class has weight at least \(b\mathcal L_X\) for any chosen \(\sigma<b<2\), whereas the log gcd from the direct determinant is at most \((\sigma+o(1))\mathcal L_X\). Subtract twice the common weight to get the assertion.

These are parity and cofactor constraints. In particular, a large parity kernel still allows a single repeated prime.


## The exact large-gcd exception at higher exponential shift heights

For any fixed \(\kappa>0\), allow \(0<|c|\le e^{\kappa n}\), \(0<|d|\le e^{\kappa m}\). The determinant proof still gives \(\log\gcd(V_{n,c},V_{m,d})\ll_\kappa m\sqrt{\log m}\), **unless** there are coprime positive integers \(u,v\), bounded in terms of \(\kappa\), and a signed rational \(W\) such that
\[
 -F_n/c=W^u,\qquad -F_m/d=W^v.
 \tag{5}
\]
Indeed if the primitive Dirichlet determinant vanishes, the two signed ratios \(X=-F_n/c\), \(Y=-F_m/d\) satisfy \(X^v=Y^u\). Take integers \(j,l\) with \(ju+lv=1\) and set \(W=X^jY^l\), proving (5), including signs. The valuation argument above bounds both exponents, since the sums \(H_{M+1}-1\) from a fixed number of bands can be made larger than any fixed \(\kappa\).

In the exceptional case write \(W=a/b\) in lowest terms, \(b>0\). Then \(b^u\mid c\), \(b^v\mid d\), and the two values have the forms
\[
 V_{n,c}=(-c/b^u)(a^u-b^u),\qquad
 V_{m,d}=(-d/b^v)(a^v-b^v).
\]
As \(u,v\) are coprime and \((a,b)=1\), the Euclidean identity gives
\(\gcd(a^u-b^u,a^v-b^v)=|a-b|\), for either sign of \(a\). Consequently their whole gcd is bounded below by \(|a-b|\) and above by \(|c d|\,|a-b|\). Since \(|W|\to\infty\) as the indices grow, this gives the quantitative resonance formula
\[
 \log\gcd(V_{n,c},V_{m,d})
      =\frac{L_n}{u}+O_\kappa(n+m)
      =\frac{L_m}{v}+O_\kappa(n+m).
\]
The resonance itself forces \(n,m\) comparable for fixed \(\kappa\), by comparing the two expressions for \(\log|W|\) and the bounded exponents. Thus (5) really gives gcd of factorial logarithmic size, whereas nonresonant pairs have subfactorial logarithmic gcd. The sharp examples in the threshold result are the cases \(u=1,v=2\) or \(3\).


The resonance requirements on the row-by-row exponential heights are themselves sharp. For fixed coprime \(1\le u<v\), take \(n=u j\), \(m=v j\) and \(W=\pm j!\). The shifts prescribed by (5) have magnitudes
\[
 \frac{(u j)!}{(j!)^u},\qquad \frac{(v j)!}{(j!)^v}.
\]
These multinomial coefficients are bounded by \(u^n\) and \(v^m\), respectively, and their logarithms are \(n\log u+o(n)\) and \(m\log v+o(m)\). The lower bounds forced by factorial valuation residues are exactly these exponential rates. Their gcd has log \((1+o(1))\log(j!)\).

This gives one further sign refinement of the uniform threshold. With \(n<m\), every nontrivial resonance has \(u<v\) for large indices: the exponents are bounded, and \(L_n/u\) and \(L_m/v\) differ only by \(O(n+m)\), so \(u>v\) is impossible and \(u=v\) gives \(u=v=1\). If the earlier shift is negative and the later shift positive, (5) needs \(W<0\), \(u\) even and \(v\) odd. The smallest possible pair is \((2,3)\), so \(\log 3\) is the sharp common exponential threshold also in this sign direction. For earlier positive and later negative the smallest pair is \((1,2)\); both negative allows \((1,2)\) with \(W>0\). Between the finitely many permitted rational index ratios \(v/u\), the whole-gcd bound remains subfactorial even above the corresponding common threshold.


For actual prime-power divisors the private-prime proof also controls the reduced ratio of the corresponding cofactors. If \(V_{n,c}=P^r q\) and \(V_{m,d}=R^k q'\) with primes \(P,R\), \(r,k\ge2\), then every valuation-one prime private to the later value must divide \(q'\) but not \(q\). Hence, at distinct normalized shifts within the sharp gcd range, checked abc gives
\[
 \log\operatorname{num}(q'/q)\ge (1-o(1))L_m.
\]
Here the numerator is in lowest terms. For comparable indices the analogous denominator bound \((1-o(1))L_n\) holds as well. In particular the cofactors cannot be equal, or even have a ratio of polynomial height, in this range. This does not exclude either of the original prime-power divisors.
