# Squarefree factorial windows in growing prime-parameter neighborhoods

*AI-assisted proof note. The base shift is fixed, but the approximating shifts in the theorem vary. This distinguishes finite squarefree windows from eventual squarefreeness at an individual integer.*

Let \(c_0\) be a fixed integer for which \(c_0-1\) and \(c_0+1\) are nonzero and squarefree. Let \(J\to\infty\), \(J\le H\), and \(H!\le X^{5+\eta/2}\) for sufficiently small absolute \(\eta>0\). Let \(M\) have precisely the primes \(p\le J/2\), all with exponent at least two, and suppose \(M=X^{o(1)}\). For a prime \(q\equiv1\bmod M\), take \(c=c_0+2(q-1)\). For any interval \(I\subset[X,2X]\) of length \(h\ge X^{1-\delta}\), where \(\delta>0\) is a sufficiently small absolute constant, the fraction of those primes \(q\in I\) for which
\[
          n!+c-1,\ n!+c+1\quad\hbox{are squarefree for every }J\le n\le H
\]
is \((1+o(1)) P_{J,H}\), uniformly, where
\[
          P_{J,H}=\prod_{p>J/2}\left(1-\frac{u_p}{p(p-1)}\right)
\]
and \(u_p\) counts reduced \(q\bmod p^2\) violating any one square test at that prime. In particular
\[
          P_{J,H}\ge (1-o(1))\left(\frac{\log(J/2)}{\log H}\right)^4 .
\]
For \(\log J/\log H\to1\), the fraction tends to one inside the specified growing progression. This is unconditional even if that progression contains a possible exceptional conductor. It strengthens the earlier [Dirichlet-GRH version](squarefree-translation-windows-at-primes.md#growing-prime-parameter-progressions).

## Local and analytic details

The primes in \(M\) are automatically safe: \(p^2\mid n!\) when \(n\ge2p\) and \(c\equiv c_0\bmod p^2\). In particular the choice \(M=\prod_{p\le J/2}p^2\) satisfies \(\log M=O(J)=O(\log X/\log\log X)\), using the factorial-height bound. For \(p>J/2\), \(u_p\le4p-2\) because the factorial residue is zero from \(2p\) onwards, and \(u_p\le2H\) as well; these primes are odd for large \(X\). Mertens' theorem gives
\(\sum_{J/2<p\le H}1/p=\log(\log H/\log(J/2))+o(1)\) uniformly as \(J\to\infty\). The quadratic errors in the logarithms are \(O(\sum_{p>J/2}1/p^2)=o(1)\). Above \(H\) the log loss is \(O(H\sum_{p>H}1/p^2)=o(1)\). This proves the product bound, in particular \(P_{J,H}\gg(\log(2H))^{-4}\).

Write \(L=\log X\) and use the same [sieve for power-short prime intervals](unconditional-factorial-windows-at-prime-shifts.md#power-short-intervals-with-slightly-sparser-local-exclusions), now preserving \(q\equiv1\bmod M\) in every progression. For clarity, take \(y=L^{1/4}\), \(z=L\), and \(W=\exp(2\log M+\sqrt L)\). Only primes \(p>J/2\) need to be included as forbidden events, with the direct small CRT for \(p\le y\). Thorner–Zaman's progression moduli remain bounded by \(\exp(O(\log M+\sqrt L))=X^{o(1)}\), even after acquiring the extra \(M\) and one modulus \(p^2\) for \(p\le W\). Apply [their Theorem 1.1](https://arxiv.org/pdf/2108.10878) at the actual length \(h\), with the larger real-zero threshold \(32/37+\epsilon\) throughout. Their bound (1.7) and \(1-\beta\gg D_*^{-1/2}\) ensure the length hypothesis for small \(\delta\); the uniform relative error tends to zero. As in the earlier proof, use Landau–Page with the common upper modulus bound to identify a possible global exceptional conductor \(D_*\). Any individual exceptional term outside that common threshold is \(o(1)\) relative to the ordinary main-term scale, and a zero inside it is exceptional at every multiple of its conductor in range.

There are two cases.

1. **No global exception, or \(D_*\nmid M\).** If the conductor has 2-adic valuation 3 and \(v_2(M)=2\), then it divides none of the sieve moduli (all later events are at odd primes) and is immaterial. Otherwise, if \(D_*\nmid M\), choose the largest prime \(p_*\mid D_*\) absent from \(M\); it is \(>J/2\). Omit it from the core small/medium sieve to erase the exception there. Restore its bad event, if \(p_*\le W\), by the nonnegative even Bonferroni average weighted by \(1-\chi_*(a)t^{\beta-1}\in[0,2]\), as in the previous proof. Its local density is \(O(1/p_*)=o(1)\). The denominator progression alone has no correction from this global exception.
2. **\(D_*\mid M\).** The exceptional character is constant, equal to \(+1\), on every relevant reduced class. Thus at every stage all progression main terms share the same factor
   \[
      {\mathcal L}(I)=\int_I (1-t^{\beta-1})\,dt ,
   \]
   instead of \(h\); divide the final log-weighted count by \(\log X\). The relative Thorner–Zaman errors share this factor too. Their (1.7) gives \(\mathcal L(I)/h\gg\min(1,(1-\beta)\log X)\gg M^{-1/2}\) for large \(X\). Because this correction occurs also for primes in the denominator progression with no square tests, it cancels in the stated fraction.

In both cases the sum of medium bad-event densities is \(O(\sum_{y<p\le z}1/p)=O(1)\). Thus summing relative progression errors over Bonferroni intersections costs only a bounded multiplicative factor compared with the local product. An even upper truncation and the neighboring lower truncation, of orders tending to infinity sufficiently slowly (for example \(O(\log\log X)\)), have relative gap \(o(1)\). Imposing one extra event at \(z<p\le W\) costs a total relative \(O(H/(z\log z))=o(1)\); this bound also applies in the exceptional case \(D_*\mid M\) because the main factor \(\mathcal L(I)\) stays constant, and in the other case the upper weighted argument costs at most a factor two. The small-to-medium product ratio remains bounded by the \(O(1)\) first moment.

For \(W<p\le X^{1/4}\), Brun–Titchmarsh in the small-prime classes retaining \(q\equiv1\bmod M\) yields a sum of losses
\[
   \ll\frac{hP_{\rm small}}{\varphi(M)\log X}\frac{H}{W\log W}.
\]
This estimate drops the exceptional suppression, but \(W\ge M^2\exp(\sqrt L)\) and \(\mathcal L(I)/h\gg M^{-1/2}\) make the loss negligible in either case. Above \(X^{1/4}\) the unconditional integer large-square estimate in the earlier proof is power-small in \(X\), relative to \(h/(\varphi(M) M^{1/2}\log X)\) times the local product because \(M=X^{o(1)}\). The main term thereby obtained is \((1+o(1))P_{J,H}\) times the true prime progression count. No limiting argument at \(c=c_0\) is made.

## Power-size precision when the late window is mostly beyond the cutoff

If \(\log J/\log H\to1\), the conclusion that the fraction tends to one also holds uniformly for \(M\le X^b\), for a sufficiently small fixed absolute \(b>0\), with the same support and exponent conditions on \(M\). This can enforce much more than one prime square of agreement at each small prime.

The exceptional classification is unchanged. All moduli with at most one extra event \(p\le W=M^2\exp(\sqrt L)\) are at most \(X^{6b}\) for large \(X\). In this range Thorner–Zaman and the common exceptional threshold give a uniformly small fixed relative error, of size \(O(\exp(-c/b))\) after reducing \(b\); their interval-length condition, (1.8), is satisfied for small \(b,\delta\). In particular the denominator progression count is bounded below by a fixed positive multiple of its main term (with \(\mathcal L(I)\) in the exceptional case). It suffices here to use a union bound, with no small CRT or alternating truncation: impose one bad event for each \(p>J/2\) up to \(W\), and use the individual progression upper estimates, bounded by a fixed multiple of the corresponding ordinary local mass times the denominator count. In case \(D_*\mid M\), every progression has the same suppressed main factor; otherwise each has exceptional weight at most two and the denominator has no global correction. The sum is \(O(\sum_{p>J/2}v_p)=o(1)\) by Mertens and \(\log J/\log H\to1\). Beyond \(W\) the Brun–Titchmarsh bound with \(q\equiv1\bmod M\) has the same relative suppression comparison as above. For the integer large-square errors choose \(b\) sufficiently small relative to their power saving (and in particular \(3b/2<\delta\) for the intermediate range); then they are still negligible against the denominator even with \(\mathcal{L}(I)/h\gg M^{-1/2}\). This proves the claimed density-one result in the much thinner neighborhoods, but still concerns varying shifts.
