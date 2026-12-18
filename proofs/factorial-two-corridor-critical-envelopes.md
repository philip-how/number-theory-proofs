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
In the charge, \(\log n\le\log p\) for all sufficiently large rows in this corridor; the finitely many earlier rows cost at most the displayed error. The asymptotic follows from \(\log P_h=h\log h+(\log2-1)h+O(1)\). At \(H(n)=(1+\kappa/\log n)\sqrt n\), \(\kappa<1-\log2\), at least
\[
                     (1-\log2-\kappa+o(1))\,X/\log X
\]
even rows have no such contact for a fixed sign (tame), or neither sign (square level). A row with at least \(k\) contacts costs \(k\log n\); in particular if \(H(n)=C\sqrt n\) with \(C<\sqrt k\), a positive density of even rows has fewer than \(k\) contacts. With \(k=2\) both signs may be pooled at the square level, giving rows on which at least one sign is free of squares in this corridor.

## Simultaneous endpoint and midpoint exclusion

For \(n!-1\) on the even rows both arguments have no canonical exceptions. Use \(G(n)=C_E\sqrt n\), \(H(n)=C_M\sqrt n\) with fixed \(C_E,C_M>0\). Add the two budgets. A positive density of even rows has **neither** endpoint nor midpoint tame prime when \(C_E^2/4+C_M^2<1\). In fact on the entire boundary \(C_E^2/4+C_M^2=1\), the same simultaneous exclusion holds for at least
\[
 \bigl(1-(C_E^2/4)\log C_E-C_M^2\log(2C_M)+o(1)\bigr)\,X/\log X
\]
even rows. The coefficient is at least \(1-\log2>0\): putting \(x=C_E^2/4\), the subtracted expression equals \(\log2+\frac12(x\log x+(1-x)\log(1-x))\). More generally replacing \(C_E,C_M\) by \(C_E+\kappa_E/\log n,\ C_M+\kappa_M/\log n\) costs \(C_E\kappa_E/4+C_M\kappa_M\) from this coefficient, by expansion of the leading ellipse. These conclusions concern just the indicated two prime corridors. Intermediate primes and all large isolated witnesses outside them are untouched.
