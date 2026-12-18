# Weighted critical envelopes for two factorial prime corridors

*AI-assisted research note. The bounds are unconditional but concern only two short prime corridors, not squarefree infinitude for fixed factorial shifts.*

The method charges a bad row by \(\log n\), rather than replacing \(\log p\) by a coarse minimum across a block. This both locates the critical square-root-sized cutoffs and yields explicit secondary terms.

## The corridor above \(n\)

For \(n!+1\) use odd \(n\); for \(n!-1\) use even \(n\). For any other fixed nonzero shift \(c\) with \(|c|\ge2\), one may use all rows. Suppose an odd prime \(p>n\) divides \(n!+c\), and put \(s=p-1-n\). Wilson gives
\[
                     c\,s!\equiv(-1)^s\bmod p.
\]
For the chosen parity and \(c=\pm1\), this just tests divisibility of \(s!+1\), a nonzero integer even at \(s=0,1\). For \(|c|\ge2\) the marker \(c\,s!-(-1)^s\) is always nonzero. In these cases there are no zero markers corresponding to the short canonical possibilities.

Let \(G\) be eventually nondecreasing and call a row bad if it has such a prime \(n<p\le n+G(n)\). Choose one witness prime per bad row. Its weight \(\log n\le\log p\), and at a given \(s\) every selected prime fixes a unique row \(n=p-1-s\). For \(n\le X\), \(s<G(n)\le G(X)\). Thus the total bad-row weight on one chosen parity is at most
\[
 \sum_{\substack{s\le G(X)\\s\text{ in that parity}}}
          \log\lvert c\,s!-(-1)^s\rvert
 =\frac{G(X)^2}{4}\big(\log G(X)-3/2\big)+O_c(G(X)\log G(X)).
\]
The parity matches because \(p-1\) is even. The estimate follows from Stirling and summation with step size 2; changing the final endpoint by bounded amounts costs \(O_c(G\log G)\). The available row weight is \(\frac X2(\log X-1)+O(\log X)\). For \(|c|\ge2\) with both parities, both leading expressions simply double. The same bounds apply for a fixed shift of size at most \(X^b\) uniformly on the block, with constants depending on \(b\), since the additional marker height is \(O_b(G\log X)\) for \(G\) comparable to \(\sqrt X\).

Set \(a_0=1-\log 2\). For every \(\kappa<2a_0\), the corridor
\[
                 p-n\le\left(2+\frac{\kappa}{\log n}\right)\sqrt n
\]
is free of **all tame primes** on at least
\[
                   (a_0-\kappa/2+o(1))\,X/\log X
\]
rows of the chosen parity up to \(X\). At the critical first coefficient, put instead \(G(n)=(2+2a_0/\log n+\beta/\log^2 n)\sqrt n\) with \(\beta<3a_0^2\). There are then at least
\[
                   \big((3a_0^2-\beta)/2+o(1)\big)\,X/\log^2X
\]
such rows. To verify both expansions put \(G(X)=C\sqrt X\), \(L=\log X\); the budget divided by \(XL/2\) is
\[
          \frac{C^2}{4}\left(1+\frac{2\log C-3}{L}\right),
\]
while the available expression is \(1-1/L\). Subtract the bad weight bound and divide by at most \(\log X\) per clean row. For \(|c|\ge2\) both-parity counts are twice the displayed lower bounds.

One can avoid expansions entirely: define \(G_*(X)\) as the large positive solution of
\[
 \frac{G_*^2}{4}(\log G_*-3/2)=\frac X2(\log X-1).
\]
It grows monotonically and is asymptotic to \(2\sqrt X\). Taking \(G(n)=G_*(n)-K\) with a sufficiently large fixed \(K\) leaves \(\gg_c\sqrt X\) clean rows. The derivative of the left side in \(G_*\) is comparable to \(\sqrt X\log X\), so this change dominates the Stirling and parity errors with \(K\) fixed large enough. If \(K\) is replaced by a slowly growing \(o(\sqrt X)\) function \(\omega(X)\), and the cutoff remains eventually nondecreasing, the lower bound is \(\gg_c\omega(X)\sqrt X\).

## The corridor about \(2n+1\)

Use even \(n\) and a fixed sign \(c=\pm1\), or count both signs as labeled contacts. Let \(p=2M+1\), \(h=|n-M|\). At \(h=0\), \(n=M\) even gives \((n!)^2\equiv-1\bmod p\), hence neither sign is tame. At \(h\ge1\), if an even member of the reflected pair \(M-h,M+h\) hits either sign, Wilson says the other hits the opposite sign modulo \(p\). With \(P_h=(2h-1)!!\), the exact factorial ratio obeys
\[
 \frac{(M+h)!}{(M-h)!}
   =4^{-h}\prod_{j=1}^h\bigl(p^2-(2j-1)^2\bigr)
   \equiv (-1)^h P_h^2/4^h \pmod{p^2}.
\]
Modulo \(p\) the ratio is \(-1\), so \(p\mid K_h=P_h^2-(-1)^{h+1}4^h\), a nonzero integer. At a fixed \((p,h)\) at most one reflected row can have a given sign even tamely. If pooling the two signs and both reflected rows are square-owned, the ratio is \(-1\bmod p^2\), so \(p^2\mid K_h\) and the two square contacts can both be charged. Thus one may count either fixed sign at the tame level or the two signs jointly at the square level.

Fix an eventually nondecreasing \(H(n)\) on the scale of \(\sqrt n\) and test \(\lvert p-(2n+1)\rvert\le2H(n)\). The total contact weight over even \(n\le X\) is bounded by
\[
 \sum_{1\le h\le H(X)}\log|K_h|
 =H(X)^2\bigl(\log H(X)+\log 2-3/2\bigr)+O(H(X)\log H(X)+\log X).
\]
The asymptotic follows from \(\log P_h=h\log h+(\log2-1)h+O(1)\). Charge a contact by \(\log(2n)\), losing at most \(O(n^{-1/2})\) against \(\log p\) because \(p=2n+O(\sqrt n)\). For one selected contact per row the total error is \(O(\sqrt X)\); for \(k\) selected contacts it is \(O_k(\sqrt X)\). The available weight for one contact per even row is \((X/2)(\log X+\log2-1)+O(\log X)\). Thus at \(H(n)=(1+\kappa/\log n)\sqrt n\), \(\kappa<b_0=1-(\log2)/2\), at least
\[
                     (b_0-\kappa+o(1))\,X/\log X
\]
even rows have no such contact for a fixed sign (tame), or neither sign (square level). At \(H(n)=(1+b_0/\log n+\beta/\log^2 n)\sqrt n\), the same count is at least \((2a_0b_0-b_0^2/2-\beta+o(1))X/\log^2 X\) when this coefficient is positive. A row with at least \(k\) contacts can be charged \(k\log(2n)\); in particular if \(H(n)=C\sqrt n\) with \(C<\sqrt k\), a positive density of even rows has fewer than \(k\) contacts. With \(k=2\) both signs may be pooled at the square level, giving rows on which at least one sign is free of squares in this corridor.

## Simultaneous endpoint and midpoint exclusion

For \(n!-1\) on the even rows both arguments have no canonical exceptions. Use \(G(n)=C_E\sqrt n\), \(H(n)=C_M\sqrt n\) with fixed \(C_E,C_M>0\). Add the two budgets. A positive density of even rows has **neither** endpoint nor midpoint tame prime when \(C_E^2/4+C_M^2<1\). In fact on the entire boundary \(C_E^2/4+C_M^2=1\), the same simultaneous exclusion holds for at least
\[
 \bigl(1-(C_E^2/4)\log C_E-C_M^2\log(2C_M)+o(1)\bigr)\,X/\log X
\]
even rows. The coefficient is at least \(1-\log2>0\): putting \(x=C_E^2/4\), the subtracted expression equals \(\log2+\frac12(x\log x+(1-x)\log(1-x))\). More generally replacing \(C_E,C_M\) by \(C_E+\kappa_E/\log n,\ C_M+\kappa_M/\log n\) costs \(C_E\kappa_E/4+C_M\kappa_M\) from this coefficient, by expansion of the leading ellipse. These conclusions concern just the indicated two prime corridors. Intermediate primes and all large isolated witnesses outside them are untouched.


For a sharper simultaneous coefficient, keep the endpoint weight \(\log n\) and convert midpoint prime weights into it. Uniformly for \(n\ge\sqrt X\) with a midpoint contact, 
\[
 \frac{\log n}{\log p}\le 1-\frac{\log2}{\log X+\log2}+O(X^{-1/4}/\log X).
\]
The omitted small rows have \(o(X)\) total weight. Multiplying the midpoint budget by this bound increases the coefficient on the ellipse by \(C_M^2\log2/2\). The same improvement applies when adding the two \(1/\log n\) corrections, since they do not change the leading budgets.

## Discrete critical offsets

For the endpoint and shifts \(\pm1\) in their chosen parities, one can resolve the constant offset to the implicit critical curve. Let \(S\) be the last admissible parity index in the sum. Euler summation with step 2 and Stirling give
\[
 \sum_{\substack{s\le S\\s\text{ in the chosen parity}}}\log(s!+1)
   =\frac{S^2}{4}(\log S-3/2)+\frac34 S\log S
             +\frac{\log(2\pi)-3}{4}S+O(\log S).
\]
Take the gap cutoff \(G(n)=G_*(n)-1/2+\gamma/\log n\), so the complement cutoff on \(s=p-n-1\) is \(G_*(n)-3/2+\gamma/\log n\). In the marker budget the terminal \(S\) can be bounded above by this number at \(X\). Expanding at \(G_*(X)\) cancels the \(S\log S\) correction and leaves excess weight at most \(\big((\gamma+\log(2\pi))/2+o(1)\big)\sqrt X\) over the total available row weight.

There is also a compulsory gain from the prime weights. If the number of clean rows is not \(o(X)\) there is nothing to prove at the claimed smaller scale; otherwise order the selected complements \(s_i\) and the selected row indices \(n_i\) separately in increasing order. Any charged \(s\) has \(p\gg s^2\) by the endpoint cutoff, so its marker has at most \((1+o(1))s/2\) possible selected primes. Summing over one parity implies \(s_i\ge(1-o(1))\sqrt{8i}\) away from \(i=o(X)\). The negligible clean proportion gives \(n_i\le2i+o(X)\). For each actual owner,
\[
 \log(p/n)\ge (p-n)/p\ge s/(n+O(\sqrt X)).
\]
Rearrangement minimizes the sum of these lower bounds when the smallest \(s\) is matched with the smallest \(n\). Summing only \(i\ge\delta X\) and then letting \(\delta\downarrow0\) gives total gain at least \((2-o(1))\sqrt X\). Subtracting the excess marker budget proves that the number of clean rows is at least
\[
 \left(2-\frac{\gamma+\log(2\pi)}2+o(1)\right)
             \frac{\sqrt X}{\log X}
 \quad\text{for }\gamma<4-\log(2\pi).
\]

For the midpoint, put \(F_M(H)=H^2(\log H+\log2-3/2)\), and let \(H_*(X)\sim\sqrt X\) solve \(F_M(H_*)=(X/2)(\log X+\log2-1)\). The sharper Stirling expression \(\log|K_h|=2h\log h+2(\log2-1)h+\log2+O(1/h)\) gives a sum through integer \(H\) of \(F_M(H)+H\log H+(2\log2-1)H+O(\log H)\). Take \(H(n)=H_*(n)-1/2+\gamma/\log n\). The excess marker budget is at most \((\gamma+\log2+o(1))\sqrt X\); cumulative loss from charging \(\log(2n)\) instead of \(\log p\) on one contact per bad row is at most \((1+o(1))\sqrt X\), by summing \(1/\sqrt n\) on the even rows. Thus at least \((-1-\log2-\gamma+o(1))\sqrt X/\log X\) rows are clean if \(\gamma<-1-\log2\). All these calibrated curves remain confined to the two original corridors.


## Removing forced but unusable diagonal factors

Some factors in the marker budget provably cannot be charged to a physical row. In the endpoint argument for \(n!-1\) on even rows, every prime \(q=s+1\) divides \(s!+1\) by Wilson, but its putative row would be \(n=q-1-s=0\). Remove at least its weight \(\log q\) from the corresponding marker. Through \(S\sim2\sqrt X\) this gains \((2+o(1))\sqrt X\). Thus on those even rows the calibrated endpoint lower bound improves to
\[
    \left(4-\frac{\gamma+\log(2\pi)}2+o(1)\right)\frac{\sqrt X}{\log X},
                            \qquad\gamma<8-\log(2\pi).
\]
More generally for the fixed shift \(c=-m!\), a prime \(q=s+m+1\) of the proper parity always divides its marker but corresponds only to the fixed row \(n=m\). For the positive shift \(c=1\) and odd \(s\), the candidate \(q=2s+1\) has \(s!\equiv-1\bmod q\) just when the imaginary quadratic class number is \(1\bmod4\) for \(q>3\), by [Mordell's formula](https://doi.org/10.2307/2312481). No density for that class number condition is needed or asserted.

In the midpoint argument for either fixed sign, every prime \(q=2h+1\) divides \(K_h\), but would correspond to \(n=0\) or \(2h\). The latter violates \(h\le H(n)\asymp\sqrt n\) for all sufficiently large \(h\). Thus through \(H\sim\sqrt X\) remove another \((2+o(1))\sqrt X\) from the budget. The discrete midpoint bound above becomes
\[
               (1-\log2-\gamma+o(1))\frac{\sqrt X}{\log X},
                                     \qquad\gamma<1-\log2.
\]
These improvements also hold at the tame level.

The unusable diagonal has a stronger Wilson identity. At \(q=2h+1>3\) the displayed exact factorial ratio, with the rows \(0,2h\), gives
\[
    (q-1)!\equiv (-1)^h P_h^2/4^h\pmod{q^3},\qquad
    (-1)^h K_h/4^h\equiv(q-1)!+1\pmod{q^3}.
\]
Indeed the first correction is a multiple of \(q^2\sum_{j=1}^h(2j-1)^{-2}\); the sum is \(0\bmod q\) by pairing complementary odd and even representatives and using \(\sum_{x=1}^{q-1}x^{-2}=0\bmod q\). Thus the unused diagonal weight is exactly one or two copies when the Wilson number has that depth, and has at least three copies exactly when the Wilson number does. The estimates above subtract only one copy unconditionally.

## One-sided midpoint envelopes for general fixed shifts

Keep even \(n\) and now any fixed nonzero integer \(c\). Away from the finitely many primes dividing \(c\), reflection sends \(n!\equiv-c\bmod p\) to the unit \(s!\equiv c^{-1}\bmod p\). The factorial quotient therefore gives necessary divisibility by the following markers, with \(h=|n-(p-1)/2|\):
\[
 \begin{array}{ll}
 p<2n+1:&P_h^2-(-1)^{h+1}4^h c^2,\\
 p>2n+1:&c^2P_h^2-(-1)^{h+1}4^h .
 \end{array}
\]
The center is excluded for all large \(p\), since it would require \(c^2\equiv-1\bmod p\). The lower marker is always nonzero; the sole upper zero for integer \(c\ne0\) is \(|c|=2,h=1\), because \(P_h\) is odd and exceeds 1 once \(h\ge2\). Apply the upper envelope below with that contact omitted when \(|c|=2\).

Write \(H_*\) for the midpoint critical function above and \(H(n)=H_*(n)-1/2+\gamma/\log n\). For the lower side at least
\[
                     (-1-\log2-\gamma+o(1))\sqrt X/\log X
\]
even rows \(n\le X\) are clean when the coefficient is positive. For the upper side at least
\[
                     (1-\log2-2\log|c|-\gamma+o(1))
                                         \sqrt X/\log X
\]
are clean when its coefficient is positive. These are separate one-sided bounds. The lower log-marker asymptotic agrees with the original, and the upper adds \(2\log|c|\) per \(h\), hence \((2\log|c|+o(1))\sqrt X\) through the critical frontier. If nearly every even row is bad on the upper side, enumerate the selected \(h_i\) and \(n_i\) in increasing order. Since \(p\gg h^2\) and a marker has logarithm \(2h\log h+O_c(h)\), each \(h\) supplies at most \((1+o(1))h\) charged primes. Thus \(h_i\ge(1-o(1))\sqrt{2i}\) and \(n_i\le2i+o(X)\) on \(i\ge\delta X\). Rearranging the gain \(\log(p/(2n))\ge h/(n+O(\sqrt X))\) gives \((1-o(1))\sqrt X\), by sending \(\delta\to0\). This reverses the loss that is allowed on the lower side. If \(c=-m!\) with \(m\) even, the upper marker contains the forced unused prime \(q=2h+2m+1\) whenever prime (its row is the fixed \(m\)); removing its weight improves the upper coefficient by 2.

Finally, in the omitted canonical case let \(p=2n+3=2M+1>3\) be prime and \(n\) even. Since \(n!=M!/(M)\), one has \(n!\equiv-2M!\bmod p\), and exactly one of the shifts \(+2,-2\) has a tame contact. It has a square contact precisely when
\[
                          W_p+2q_p(2)\equiv2\bmod p,
              \quad q_p(2)=(2^{p-1}-1)/p .
\]
Indeed \(M=(p-1)/2\), hence \(n!\equiv -2M!(1+p)\bmod p^2\). The required square of the target lift is \((M!)^2\equiv1-2p\bmod p^2\). Wilson expansion gives \((M!)^2\equiv1+p(H_M-W_p)\), and the binomial expansion of \(2^p\) supplies the classical \(H_M\equiv-2q_p(2)\bmod p\). Combining them proves the exact condition. The tame sign is still the actual half-factorial sign, and no frequency estimate for this mixed Wilson–Fermat digit is asserted.


### Equivalent classical tests for the canonical \(+2,-2\) diagonal

Let \(p\equiv3\bmod4\), \(p\ge7\), \(M=(p-1)/2\), and \(n=M-1\). The one possible sign \(c\in\{2,-2\}\) is \(c\equiv2M!\bmod p\), given explicitly by \(c=2(-1)^{(h(-p)+1)/2}\) via [Mordell's congruence](https://doi.org/10.2307/2312481). For this sign \(v_p(n!+c)=v_p((n!)^2-4)\). Multiplying the latter difference by \(M^2\binom{p-1}{M}\) gives exactly \((p-1)!-(p-1)^2\binom{p-1}{M}\). Dividing by \(p-1\) and applying classical Morley shows the exact identity of truncated valuations
\[
 \min(3,v_p(n!+c))
       =\min(3,v_p((p-2)!+(p-1)4^{p-1})).
\]
The [refined Morley congruence](https://citeseerx.ist.psu.edu/document?doi=d26bd1da8e6a8b101cd1bf8a3c36396d90128c15&repid=rep1&type=pdf) permits truncation at 4 if one adds \((p-1)p^3B_{p-3}/12\) inside the right-hand valuation.

Using the classical Lerch and Glaisher congruences (see [Sauerberg–Shu–Thakur–Todd](https://www.impan.pl/shop/publication/transaction/download/product/83829)), the square condition for the chosen sign is equivalently
\[
       \sum_{a=1}^{M}q_p(a)\equiv1\pmod p,
       \qquad B_{p-1}(1/2)+1/p\equiv3\pmod p,
\]
where the two displayed targets are equivalent to each other as well. Indeed \(q_p(p-a)\equiv q_p(a)+1/a\bmod p\), so Lerch and \(H_M\equiv-2q_p(2)\) give \(W_p+2q_p(2)\equiv2\sum_{a\le M}q_p(a)\). Glaisher and \(B_{p-1}(1/2)=(2^{2-p}-1)B_{p-1}\) give the second equality of targets, using \(pB_{p-1}\equiv-1\). These are alternative exact tests, not independent probability inputs.

A direct modular computation for the 4,807 eligible primes \(7\le p\le100000\) agrees with the mixed Wilson–Fermat test at every prime. After the zero shift value \(2!-2=0\) at \(p=7\) is omitted, the only hit in that range is \(p=71,\ n=34,\ c=2\), with \(34!+2\equiv38\cdot71^2\bmod71^3\), of exact depth two. This is a finite check only.
