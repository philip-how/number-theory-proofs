# Actual shifted-power square owners by tame-rank complexity: logarithmic period improvements

*AI-assisted proof note, 23 December 2026. Uses the [named independently checked Dedekind ERH](https://math.mit.edu/~drew/erh/). These are genuine actual-owner exclusions in specified rank and residual-index branches, not a fixed-shift squarefree-infinitude result.*

Fix an integer \(A>1\) and a nonzero integer \(c\) with \(\gcd(A,c)=1\), multiplicatively independent of \(A\) in absolute value, for example \(A=2,c=\pm3\). A supporting prime \(p\nmid Ac\) is one with \(-c\in\langle A\bmod p\rangle\). Write
\[
d=d_p=\operatorname{ord}_p A,\qquad k=k_p=(p-1)/d.
\]
The true square-hit period, if such a hit exists, is \(pd\) for an ordinary prime \(p\) (one where \(\operatorname{ord}_{p^2}A=pd\)), and \(d\) for a base-\(A\) Wieferich prime. A nonordinary prime which actually hits at square depth is also Wieferich for \(|c|\), but we need not assume any rarity of these common Wieferich primes.

Fix \(0<a<1\) and set \(\Delta=1-a+a\log a>0\). Work in the low-complexity rank branch
\[
 \omega(d)\le a\log\log p,\tag{1}
\]
where \(\omega\) counts distinct prime divisors. This includes the corresponding bound on \(\Omega(d)\), but requires no smoothness of \(d\).

**Theorem.** In each result below, restrict actual square owners to \(p>B\), where \(B\) is a fixed cutoff. The relative upper proportion of rows \(X<n\le2X\) having an owner in the stated branch is \(o_B(1)+o(1)\), first as \(X\to\infty\) for fixed \(B\), then as \(B\to\infty\). Relative proportion means dividing by the number of integer rows, or by the number of prime rows, respectively.

| Branch, always with (1) | Additional condition | Integer-row cutoff | Prime-row cutoff |
|---|---|---|---|
| Ordinary, by prime size | **None** (Section 7) | \(p\le o(X(\log X)^{1+\Delta})\) | \(p\le o(X(\log X)^\Delta)\) |
| Ordinary, by **true lifted period** | \(k\le p^\alpha,\ 0<\alpha<1/3\) fixed | \(pd\le o(X^2(\log X)^{2+2\Delta})\) | \(pd\le o(X^2(\log X)^{2\Delta})\) |
| Nonordinary, by **true tame period** | \(k\le p^\alpha,\ 0<\alpha<1/4\) fixed | \(d\le o(X(\log X)^{1+\Delta})\) | \(d\le o(X(\log X)^\Delta)\) |

Here the little-oh cutoffs mean any positive functions bounded by the displayed scales times a quantity tending to zero. All constants may depend on the fixed bases, \(a,\alpha\), and not on the prime's height. There is **no smooth-residual-index restriction**, and no upper bound on the index \(j=(p-1)/\operatorname{ord}_p(-c)\) of the target. The second row gives logarithmically growing multiples of the quadratic lifted-period scale on prime rows, whereas a general smooth-index quadratic-period cutoff has only a fixed constant. The third row bounds the common-Wieferich branch directly by its true square-hit period, with no separate height cutoff. Section 5 below gives the complementary high-complexity branch with a further positive gain. Section 7 removes the base-index restriction in the first row, and gives unconditional large-index height and lifted-period cutoffs without a rank-complexity restriction. Section 6 gives an unconditional separate unequal-order endpoint on prime exponents, with an additional radical-deficit sharpening under the explicitly named rational abc conjecture. Typical rank complexity, higher indices, and the untruncated high tail remain open. None of these estimates excludes all square owners on a row.

## 1. A mixed Kummer count using only the base index

For each fixed index \(k\), every supporting prime with this index splits completely in
\[
K_k=\mathbb Q(\zeta_k,A^{1/k},(-c)^{1/k}).
\]
Indeed \(k\mid p-1\), \(A\) is a \(k\)-th power modulo \(p\), and \(-c\) lies in its subgroup, so is also a \(k\)-th power. We only use this necessary condition; no exact-density formula is needed.

The degree is \(\gg_{A,c}k^2\varphi(k)\). For clarity, a dependency between the two radicals over the cyclotomic field yields a positive rational radical \(|A^r(-c)^s|^{2/k}\) in an abelian cyclotomic field (multiply a \(k\)-th root by its complex conjugate). Such a positive pure radical can have degree at most two: after reducing its valuation denominator to lowest terms, the binomial criterion gives the exact pure degree, and a degree at least three would generate a nonnormal real field, which cannot be a subfield of an abelian extension. Hence \(k\mid4(r v_\ell(A)+s v_\ell(|c|))\) for each rational prime \(\ell\). Choose two prime-valuation rows with fixed nonzero determinant by multiplicative independence; the adjugate then bounds the kernel modulo \(k\) by a constant depending only on the two fixed bases. This is also the fixed-index Kummer argument in [the mixed-index period note](plus-three-mixed-index-period-summability.md).

For a squarefree integer \(t\) coprime to \(2Ack\), the extra condition \(t\mid (p-1)/k\) is equivalent (inside these complete-split primes) to \(p\equiv1\bmod t\) and hence complete splitting in \(K_k(\zeta_t)\). The extra degree is \(\varphi(t)\): \(K_k\) is unramified at every prime dividing \(t\), while every nontrivial subfield of \(\mathbb Q(\zeta_t)\) is ramified at some prime dividing \(t\). Indeed this cyclotomic field is abelian with discriminant supported on primes dividing \(t\), and a nontrivial number field cannot have absolute discriminant one. The log root discriminant of the mixed field is \(O_{A,c}(\log(2kt))\), by adjoining the two fixed-base integral radicals to the cyclotomic field. Specifically, the total degree lower bound forces each successive radical extension to have degree \(\gg_{A,c}k\); the discriminant of its minimal polynomial divides that of the corresponding monic integral binomial. Dividing the log norm of that binomial discriminant by the absolute extension degree thus contributes \(O_{A,c}(\log(2k))\) to the log root discriminant. The cyclotomic contribution is \(O(\log(2kt))\). This agrees with the degree and root-discriminant estimates in the preceding mixed-index note and [the log-efficient split count](shifted-powers-smooth-index-lifted-order-cutoffs.md).

For the sharp prime-ideal interval use [Grenié–Molteni, Corollary 1.4](https://arxiv.org/abs/1312.4463), under the named Dedekind ERH. Its prime-ideal count error on \([P,2P]\) is \(O(\sqrt P(\log|\mathrm{Disc}(K)|+[K:\mathbb Q]\log P))\). In a Galois field the degree-one unramified primes occur exactly at completely split rational primes, with \([K:\mathbb Q]\) prime ideals above each. The prime ideals of residue degree at least two contribute \(O([K:\mathbb Q]\sqrt P(\log P)^C)\) before division, and finitely many ramified rational primes contribute at most the field degree times the number of prime divisors of \(2Ack t\). Dividing by the degree gives the uniform sharp formula
\[
 \#\{P\le p<2P:p\text{ splits completely in }K_k(\zeta_t)\}
 =\frac{\operatorname{Li}(2P)-\operatorname{Li}(P)}
 { [K_k:\mathbb Q]\varphi(t)}
 +O(\sqrt P(\log P)^C).
\]
The remainder is uniform for \(k,t\le P^{O(1)}\). The common sharp main term is needed for the signed Selberg expansion, not merely a smoothed upper bound.

## 2. Rank complexity screening

Choose a sufficiently small fixed \(\beta>0\); let \(D=P^\beta,\ z=P^{\beta/C_0}\) for a large absolute constant \(C_0\). Inside the completely split primes of \(K_k\), sieve \(d=(p-1)/k\) by any selected subset \(\mathcal Q\) of primes \(\ell\le z,\ \ell\nmid 2Ack\). This is the one-base-index specialization of the random Selberg upper sieve in [mixed-index period summability, Section 2](plus-three-mixed-index-period-summability.md); the local sieve factor is \(g(\ell)=1/(\ell-1)\) by the disjoint cyclotomic extension just proved. The resulting bound, uniform in the selected subset, is
\[
 \ll \frac{P}{k^2\varphi(k)\log P}
       \prod_{\ell\in\mathcal Q}(1-g(\ell))
       +P^{1/2+2\beta}(\log P)^C.
\]
For completeness, the Selberg denominator sums the multiplicative weights \(\prod_{\ell\mid t}g(\ell)/(1-g(\ell))\) over squarefree \(t\le D\) supported on the selected primes. The normalized full product has mean logarithmic divisor size \(\sum g(\ell)\log\ell=O(\log z)\), so at least half its mass lies below \(D\) by Markov for large \(C_0\). The upper Selberg coefficients are bounded by \(\prod_{\ell\mid t}(1-g(\ell))^{-1}\ll(\log P)^C\) and supported on \(t\le D\). Expanding the square of the weights therefore costs at most \(D^2E(\log P)^C\). Fixed excluded support primes only affect the constants.

Retain each available sieve prime independently with probability \(\theta=1-a\). A rank satisfying (1) survives the random selection with probability at least \(a^{a\log\log p}\gg_a(\log P)^{a\log a}\). The expected product upper bound satisfies
\[
 \prod_{\ell\le z,\,\ell\nmid2Ack}\left(1-\frac{\theta}{\ell-1}\right)
 \ll \left(\frac{k}{\varphi(k)}\right)^\theta(\log P)^{-\theta}
\]
by Mertens and removal of the finitely many coefficient support primes, and the possible divisors of \(k\). Dividing by the survival probability yields the uniform count of low-complexity supporting primes of exact base index \(k\) on \(P\le p<2P\):
\[
 C(P,k)\ \ll\
 \frac{P\,(k/\varphi(k))^\theta}
      {k^2\varphi(k)(\log P)^{1+\Delta}}
 +P^{1/2+2\beta}(\log P)^C .\tag{2}
\]
Here \(\Delta=\theta+a\log a=1-a+a\log a\). We deliberately discarded exact-index conditions in the sieve main term, so this is an upper bound, not an asserted distribution of actual wild digits. Neither the sieve nor (2) assumes the target index \(j\) is small. It also does not require the target and base orders to coincide.

The function \(f(k)=(k/\varphi(k))^{1+\theta}\) has bounded mean, since its divisor expansion has a prime weight \(O(1/\ell)\) and the weighted reciprocal divisor sum converges. In particular
\[
 \sum_{k\ge K}f(k)/k^3\ll K^{-2},\qquad
 \sum_{k\ge1}f(k)/k^2<\infty.
\tag{3}
\]

## 3. Ordinary-owner prime and period counts

If \(0<\alpha<1/2\), sum (2) through \(k\le O(P^\alpha)\), with \(\beta>0\) sufficiently small that \(1/2+\alpha+2\beta<1\). By (3) and a power-saving remainder, the count of candidate primes in one dyad is \(O(P/(\log P)^{1+\Delta})\). Summing dyads up to \(Y\) gives \(O(Y/(\log Y)^{1+\Delta})\). This proves the candidate height count for the small-index portion of the first row; Section 7 handles the remaining indices.

For the period cutoff put \(T=U^2\). Its condition \(pd=p(p-1)/k\le U^2\) imposes \(k\gg (P/U)^2\), in addition to \(k\le O(P^\alpha)\); hence necessarily \(P\ll U^{2/(2-\alpha)}\). Summing the first term of (2) over \(k\gg (P/U)^2\) gives
\[
 O\left(\frac{P}{(\log P)^{1+\Delta}}
              \min(1,(U/P)^4)\right)
\]
by (3). Summing dyadic \(P\) yields \(O(U/(\log U)^{1+\Delta})\); the geometric sums at \(P<U\) and \(P>U\) converge, and \(P\le\sqrt U\) may simply be bounded trivially. The error term summed over \(k\le O(P^\alpha)\) and dyads costs at most
\[
 O\left(U^{\,2(1/2+\alpha+2\beta)/(2-\alpha)}
                    (\log U)^C\right),
\]
which saves a fixed power of \(U\) if \(0<\alpha<1/3\) and \(\beta\) is chosen sufficiently small. Hence the true ordinary lifted-period candidate count is \(O(U/(\log U)^{1+\Delta})\).

For actual integer rows, each such prime costs at most \(X/(pd)+1\) because there is at most one square-hit class modulo its actual period \(pd\). Since \(d\gg p^{1-\alpha}\), the sum of \(1/(pd)\) for \(p>B\) over this branch tends to zero as \(B\to\infty\) even by comparison to an integer sum of \(p^{-2+\alpha}\). The endpoint loss is bounded by the height or period candidate count above; it is \(o(X)\) at the stated cutoffs.

On prime rows, separate \(p\le X^{1/5}\), whose period \(pd\le p^2\le X^{2/5}\). A hit class that is not reduced cannot contain any prime \(n>X\) here: its gcd with the period would have to be the prime \(n\), larger than the modulus. For reduced classes Brun–Titchmarsh gives \(O(X/(\varphi(pd)\log X))\) rows per prime. The sum of \(1/\varphi(pd)\) over \(p>B\) tends to zero by \(d\gg p^{1-\alpha}\) and the elementary \(\varphi(m)\gg m/\log\log(3m)\). For \(p>X^{1/5}\) use the integer count \(X/(pd)+1\), whose multiplicity part sums to \(O(X^{1-(1-\alpha)/5})=o(X/\log X)\). The endpoint part is \(o(X/\log X)\) for the prime-row cutoffs in the table, giving the result. No assumption relating \(d\) to a divisor of the prime exponent has been made.

## 4. Nonordinary true-period count and transfer

Now fix \(0<\alpha<1/4\). For ranks \(D\le d<2D\), each exact \(k\) gives \(p=1+kd\asymp kD\), and \(k\ll D^\kappa\) with \(\kappa=\alpha/(1-\alpha)<1/3\). Apply (2) on the bounded number of appropriate prime dyads for each \(k\), whose logarithms are comparable with \(\log D\). Their main terms total \(O(D/(\log D)^{1+\Delta})\) by \(\sum f(k)/k^2<\infty\). Their errors total
\[
 O\left(D^{\,1/2+2\beta+\kappa(3/2+2\beta)}
                 (\log D)^C\right).
\]
Choose \(\beta\) sufficiently small that this exponent is below one; this is possible exactly because \(\kappa<1/3\). We obtain the rank count
\[
 \#\{p\text{ supporting with (1)},\ k\le p^\alpha,\ D\le d<2D\}
             \ll D/(\log D)^{1+\Delta}.\tag{4}
\]
In particular \(\sum1/d\) and \(\sum1/\varphi(d)\) over this family converge (the latter adds at most a factor \(\log\log D\) on each dyad). The tails as \(p>B\) tend to zero, since \(d\gg p^{1-\alpha}\).

At a base-\(A\) Wieferich prime a genuine square hit, if any, has a single class modulo \(d\), without the extra \(p\) factor. For integer rows use \(X/d+1\) per candidate and combine the convergent \(1/d\) tail with the endpoint count (4) summed through the rank cutoff. This is \(o(X)\) for the table's integer cutoff.

For prime rows with \(d\le X/2\), the hit class must be reduced because \(n>X\) is prime and \(d<n\). For \(d\le\sqrt X\) Brun–Titchmarsh yields \(O(X/(\varphi(d)\log X))\) per prime, costing \(o_B(1)X/\log X\). For \(\sqrt X<d\le X/2\), group by dyadic rank \(D\) and use the bound \(O(X/(\varphi(d)\log(X/d)))\) per prime. Since \(\log D\asymp\log X\), (4) and the elementary totient lower estimate bound the loss by
\[
 O\left(\frac{X\log\log X}{(\log X)^{1+\Delta}}
                    \sum_D\frac{1}{\max(\log 2,\log(X/(2D)))}\right)
 =O\left(\frac{X(\log\log X)^2}{(\log X)^{1+\Delta}}\right)
 =o(X/\log X).
\]
The dyadic harmonic sum costs \(O(\log\log X)\); the top interval uses \(\log2\). Finally \(d>X/2\) can hit at most three rows per prime, and (4) bounds their number through the rank cutoff by \(O(T/(\log T)^{1+\Delta})\). This is \(o(X/\log X)\) at the table's prime-row cutoff for \(d\), completing the proof.

These bounds, extended to all indices for the first row in Section 7, use actual ordinary or nonordinary hit periods and a rank-conditioned candidate count. They are not results about the unrestricted typical-complexity rank, and they do not transfer the dependent identities \(d\mid n\) or \(\Omega(d)\le\Omega(n)\) to an independent fixed target.

## 5. High rank complexity

There is a complementary theorem for the upper tail of the number of distinct prime factors of the rank. Fix \(b>1\) and require instead \(\omega(d)\ge b\log\log p\). Under the same named ERH, all three conclusions in the table hold with a positive constant \(\Delta_b\) replacing \(\Delta\), and the same strict residual-index thresholds \(\alpha<1/2,1/3,1/4\). One admissible value is
\[
 b'=(1+b)/2,\quad \rho=\min(b'/16,(b'-1)/4),\quad
 \Delta_b=\tfrac{\rho}{2}\log(b'-\rho)>0.
\]
In particular the log-power gain can be made arbitrarily large by taking the fixed complexity threshold \(b\) sufficiently large.

Here is a separate elementary moment sieve for the upper tail (not the random lower-tail sieve). Put \(L=\log\log P\), and choose a fixed \(H>\Delta_b+1\). First consider \(k\le(\log P)^H\). Then \(\omega(k)=o(L)\) uniformly, by the usual product lower bound for distinct primes. Omitting primes dividing \(2Ac k\) leaves at least \(w\ge b'L\) distinct prime divisors of \(d\). Write \(r=\lfloor\rho L\rfloor\). Among its \(\binom{w}{r}\) subsets of size \(r\), a uniform subset has average log product
\[
 \frac r w\sum_{\ell\mid d,\ \ell\nmid 2Ac k}\log\ell
 \le \frac{\rho}{b'}\log(2P)\le \tfrac18\log P
\]
for sufficiently large \(P\), since \(\rho\le b'/16\). At least half these subsets therefore have product \(t\le P^{1/4}\) by Markov's inequality. For each \(p\) in the branch there are at least \(\tfrac12\binom{\lfloor b'L\rfloor}{r}\) such \(t\). Count these pairs using the same exact sharp split-prime interval estimate for \(K_k(\zeta_t)\) as above. The total main coefficient from admissible \(t\), divided by \(\binom{\lfloor b'L\rfloor}{r}\), is at most
\[
 \frac{(\sum_{\ell\le P^{1/4}}1/(\ell-1))^r}
 {r!\binom{\lfloor b'L\rfloor}{r}}
 \le \left(\frac{L+O(1)}{(b'-\rho)L+O(1)}\right)^r
 \ll_b(\log P)^{-\Delta_b}.
\]
The summed errors before division are \(O(P^{3/4}(\log P)^C)\), using simply at most \(P^{1/4}\) positive integers \(t\). This gives the fixed-\(k\) upper bound
\[
 \ll_{A,c,b,H}\frac{P}{k^2\phi(k)(\log P)^{1+\Delta_b}}
       + P^{3/4}(\log P)^C,\qquad k\le(\log P)^H.
\]
For larger \(k\), discard the complexity condition and use the unsieved exact split count
\[
 \ll_{A,c}\frac{P}{k^2\phi(k)\log P}+P^{1/2}(\log P)^C.
\]
All field moduli are bounded by a fixed power of \(P\), so these uniform errors apply. The field degree and root-discriminant constants do not depend on \(t,k\).

Let \(F(k)=k/\phi(k)\); this function has bounded mean, so
\(\sum_{k\ge K}F(k)/k^3\ll K^{-2}\) and \(\sum_{k\ge K}F(k)/k^2\ll K^{-1}\).
For a height count, summing the small-\(k\) bound costs at most a polylogarithm in the error; summing the large-\(k\) main terms gives \(O(P/\log^{1+2H}P)\); the large-\(k\) error saves a power for \(\alpha<1/2\).

For the ordinary lifted-period count with \(pd\le U^2\), \(p\asymp P\) forces \(k\gg (P/U)^2\) and \(P\ll U^{2/(2-\alpha)}\). For small \(k\), the main bound is as in the lower-tail case with \(\Delta_b\), and \(P\ll U(\log P)^{H/2}\) ensures that the summed small-\(k\) errors over all dyads are \(O(U^{3/4+o(1)})\). For large \(k\), the main bound on each dyad is
\[
 \ll\frac P{\log P}\max((\log P)^H,(P/U)^2)^{-2}
 \ll\frac P{(\log P)^{1+H}}\min(1,(U/P)^2).
\]
The displayed inequality follows by the separate cases \(P\le U\) and \(P>U\), using \(\max(a,b)^2\ge ab\). The dyadic sum is \(O(U/\log^{1+\Delta_b}U)\); the large-\(k\) error sums to at most \(U^{2(1/2+\alpha)/(2-\alpha)}(\log U)^{O(1)}\), a power saving for \(\alpha<1/3\).

For the common nonordinary branch with \(d\asymp D\), use \(p=kd+1\asymp kD\), \(k\ll D^\kappa\), \(\kappa=\alpha/(1-\alpha)\). Since \(\log(kD)\asymp\log D\), the small-index main terms sum to \(O(D/\log^{1+\Delta_b}D)\) by \(\sum 1/(k\phi(k))<\infty\); small-index errors cost \(D^{3/4+o(1)}\). The large-index main terms sum to \(O(D/\log^{1+H}D)\) by the tail \(\sum F(k)/k^2\); large-index errors are \(O(D^{1/2+3\kappa/2}(\log D)^C)\), a power saving for \(\alpha<1/4\). This proves the same three count estimates with \(\Delta_b\) in place of \(\Delta\). All weighted period sums, reduced prime class restrictions, and integer or prime row transfers in Sections 3–4 then apply verbatim. The theorem bounds the upper complexity tail only; it does not bound the typical-complexity band or remove the residual-index hypotheses. In particular it is not a proof of fixed-shift squarefree infinitude.

## 6. An unconditional unequal-order exclusion on prime exponents

The previous restrictions are not needed for one particular branch on prime rows, where the base and target have different ranks. The unconditional order-drop argument here is the general fixed-base version of the earlier [all-height exclusions in selected order families](shifted-powers-smooth-orders-all-heights.md#the-order-drop-branch-on-prime-exponents). The true lifted-period formulation and the sharper checked-abc rate are recorded separately, with no claim of novelty for that earlier order-drop bound.

Retain the notation \(d=\operatorname{ord}_p A\), and put \(e=\operatorname{ord}_p(-c)\). Let \(n\) be prime, \(X<n\le2X\), for sufficiently large \(X\). Suppose \(p^2\mid A^n+c\). Then \(p\nmid Ac\), and \(p\ne n\): Fermat would otherwise give \(p\mid A+c\), a fixed nonzero integer by multiplicative independence. More generally for any depth \(h\ge2\) attained by this owner,
\[
 \operatorname{ord}_{p^h}(-c)=
 \frac{\operatorname{ord}_{p^h}(A)}
 {\gcd(n,\operatorname{ord}_{p^h}(A))}.
\]
In particular \(e=d/\gcd(n,d)\); the two lifted orders have the same \(p\)-part because \(p\ne n\). Thus an ordinary square owner is ordinary for both bases, and a nonordinary square owner is Wieferich for both.

If \(d\ne e\), primality of \(n\) forces \(d=ne\). The prime \(p\) uniquely determines \(n=d/e\) and satisfies \(p\ge d+1>X\). For any \(L\ge1\), consider this unequal-order branch with \(d\le XL\). Then \(e<L\), and each of its distinct owner primes divides the nonzero integer
\[
 \prod_{1\le m\le L}|(-c)^m-1| .
\]
The log of this product is \(O_c(L^2)\), so it has only \(O_c(L^2/\log X)\) distinct prime factors larger than \(X\). Since each such prime can hit at most one of these prime rows, the number of prime rows with this type of actual owner is
\[
 O_c(L^2/\log X).
\]
Consequently, with no ERH, complexity or residual-index assumption, the unequal-order branch has relative density zero through \(d\le o(X^{3/2})\). This also holds through \(p\le o(X^{3/2})\) and through ordinary true lifted periods \(pd\le o(X^3)\), since \(d<p\) and \(d^2<pd\).

Under classical rational abc, an actual nonordinary square owner in the branch gives \(p^2\mid(-c)^e-1\) (equal rank \(e\) modulo \(p\) and \(p^2\) for the target), and the coprime abc equation with \(|c|^m\) and \(1\) gives radical deficit \(o_c(m)\). Summation yields a prime-row loss \(o_c(L^2/\log X)\), extending the nonordinary unequal-order cutoff to \(d\le C X^{3/2}\) for every fixed \(C\). The earlier note using the weaker checked effective radical rate also gave a growing factor of order \(\sqrt{\log_3 X}\).

With the **sharper explicitly named kernel-checked rational abc theorem** of Alpöge--Anonymous--Claude, as optimized in [the signed-depth rank note](shifted-powers-explicit-abc-signed-depth-ranks.md#1-exact-external-input) and linked verifier, the corresponding deficit is \(O_c(m/\log\log m)\) (use a harmless lower truncation for small \(m\)). Summing these budgets over \(m\le L\), every distinct qualifying owner prime contributes \(\log p>\log X\) to at least one of them. Consequently the prime-row loss is
\[
 O_c\left(\frac{L^2}{\log X\,\max(1,\log\log L)}\right).
\]
In particular \(L=o(\sqrt{X\log\log X})\) suffices: at \(L\le X^{1/4}\) the estimate is trivially \(o(X/\log X)\), and at \(L>X^{1/4}\) one has \(\log\log L\asymp\log\log X\). Thus actual nonordinary unequal-order owners are negligible through \(d\le o(X^{3/2}\sqrt{\log\log X})\), and through the same prime-height cutoff. This explicit improvement over the former triple-log radical-deficit rate depends only on the named checked input; ordinary unequal-order bounds remain unconditional.

This entirely excludes neither the equal-order branch \(d=e\) nor unequal-order owners above these cutoffs. In particular, prime exponents cannot be treated as a proof of fixed-shift squarefree infinitude.

## 7. Removing the base-index restriction in the ordinary height cutoff

The first row of the theorem, based on prime height \(p\), actually needs **no restriction at all on \(k\)**, in either the low- or high-complexity branch. This follows by combining the preceding counts with a purely elementary independent-base rank bound.

For \(P\ge3,\ D\ge1\), the number of supporting primes \(p\in[P,2P]\) of rank \(d\le D\) is
\[
 O_{A,c}(D^{3/2}/\log P). \tag{5}
\]
Indeed take \(M=\lceil\sqrt D\rceil\). The \((M+1)^2>D\) elements \(A^u(-c)^v\) for \(0\le u,v\le M\) all lie in one subgroup of order \(d\le D\), so two agree modulo \(p\). This makes \(p\) divide the numerator of \(A^i(-c)^j-1\) for a nonzero pair \((i,j)\) with \(|i|,|j|\le M\). By independence in absolute value each numerator is a nonzero integer of absolute value at most \(\exp(O_{A,c}(M))\). The product of their absolute values has log \(O_{A,c}(M^3)\). Its distinct prime factors in \([P,2P]\) each contribute at least \(\log P\), proving (5).

Choose a fixed \(\alpha_0\) between \(1/3\) and \(1/2\). On \(k\le p^{\alpha_0}\), the lower- and upper-complexity sieve counts from Sections 2–3 and 5 give the height bounds already proved. On \(k>p^{\alpha_0}\), we have \(d\ll P^{1-\alpha_0}\); (5) bounds the count by \(O(P^{3(1-\alpha_0)/2}/\log P)\), a power saving, regardless of rank complexity. Therefore the total height count in either atypical complexity branch is still \(O(Y/(\log Y)^{1+\Delta_*})\), with \(\Delta_*=\Delta\) or \(\Delta_b\), without bounding \(k\).

The multiplicity transfer also holds without a \(k\) restriction. On dyadic \(p\asymp P\) with \(d\ge P^{1/2}\), the sum of \(1/(pd)\) is \(O(P^{-1/2})\), even using the trivial prime count \(O(P)\). On dyadic ranks \(D\le P^{1/2}\), use (5) to bound that sum by \(O(D^{1/2}/(P\log P))\); the geometric sum over ranks gives \(O(P^{-3/4}/\log P)\). This proves the convergent ordinary weight tail, and adding \(O(\log\log P)\) gives the same for \(1/\varphi(pd)\). For prime rows \(p\le X^{1/5}\) the reduced-class Brun–Titchmarsh argument applies as before. For \(p>X^{1/5}\), the sum of \(X/(pd)\) is \(O(X^{9/10})\), so only the endpoint count remains. Thus the integer and prime height cutoffs hold in full generality for these atypical ranks.

The same rank bound yields a separate unconditional large-index branch, even for typical rank complexity. Suppose \(k\ge p^\alpha\) for a fixed \(1/3<\alpha<1\). The candidate height count through \(Y\) is \(O(Y^{3(1-\alpha)/2}/\log Y)\). Consequently ordinary owners in this branch on integer rows through height \(p\le o((X\log X)^{2/(3(1-\alpha))})\), or on prime rows through \(p\le o(X^{2/(3(1-\alpha))})\), have the same vanishing two-limit upper proportion.

For lifted period \(pd\le U^2\) the rank is bounded by \(\min(O(P^{1-\alpha}),U^2/P)\). Its upper bound balances at \(P\asymp U^{2/(2-\alpha)}\), so dyadic summation of (5) (geometric decay away from this balance, and \(\log P\asymp\log U\) near it) gives
\[
 O\left(U^{3(1-\alpha)/(2-\alpha)}/\log U\right)
\]
candidate primes. This yields the unconditional ordinary true-period cutoffs \(pd\le o((X\log X)^{2(2-\alpha)/(3(1-\alpha))})\) on integer rows and \(pd\le o(X^{2(2-\alpha)/(3(1-\alpha))})\) on prime rows in that large-index branch. For \(\alpha>1/2\) these exceed the respective quadratic scales even on prime rows. The intermediate ranges of index and typical complexity, and unbounded owner heights, are not thereby settled.
