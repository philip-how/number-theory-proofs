# Few near-square factorial rows with small kernels in exponentially wide windows

There is an absolute \(\delta>0\) with the following property. For every fixed \(A>0\), the number of labels
\[
X\le n\le2X,\quad 0<|s|\le e^{\delta X},\quad n!+s=z^2,\quad
|\operatorname{sf}_{\pm}(s)|\le X^A
\]
is at most \(O_A((\log X)^{B_A})\) for some constant \(B_A\). Here \(\operatorname{sf}_{\pm}\) denotes the signed squarefree kernel, and a label is \((n,s)\), not a choice of square root sign. This extends the shift height in the [polylogarithmic near-square count](factorial-squares-polylogarithmic-count.md) for the indicated class of residuals. It does not count arbitrary square divisors of \(n!+c\).

## A common inventory and local signs

The [residual-kernel inventory argument](factorial-residual-kernel-inventory.md#a-sparse-inventory-up-to-polynomial-height) applies with the **same** prime shells to the whole dyadic range. Indeed on shells inside \([X^{a_0},X^{a_1}]\) for any fixed \(0<a_0<a_1<1\), uniformly \(v_p(n!)\ge(1-o(1))n/p\). The bad weighted prime mass is therefore at most \((1+o(1))\delta X/n=O(\delta)\), dwarfed by the total \((a_1-a_0+o(1))\log X\). The same large sieve proof yields a common inventory of \(O_A((\log X)^{O_A(1)})\) possible \(t=\operatorname{sf}_{\pm}(s)\). We bound the number of labels for each \(t\) by \(O((\log X)^2)\), uniformly.

Write \(s=t w^2\) with \(w>0\), and always use \(z>0\). Split the rows into windows \([M,M+H]\) of width at most \(H=\lfloor\sigma X/\log(2X)\rfloor\), with \(\sigma>0\) a small absolute constant. Put \(e_p=v_p(M!)\) and \(W_0=\log M!\). For \(\delta\) small enough, \(v_2(s)<v_2(n!)-3\); the square congruence forces even \(v_2(s)\) and \(t\equiv1\bmod8\). Thus 2 splits if \(t\ne1\).

For \(t\ne1\) work in \(K=\mathbb Q(\sqrt t)\) and use coordinates only at split primes. At an inert \(p\), \(v_p(z^2-tw^2)\le 2v_p(w)\), and at a ramified odd \(p\) the same upper bound with an added 1 follows by the unequal parity of the two terms' valuations. Hence for any nonempty window the omitted log mass is at most \(\log |t|+2\log w=\log|s|\le\delta X\). For \(t=1\) omit no primes. In either case write \(W\) for the retained log mass, so \(W_0-\delta X\le W\le W_0\).

At each retained prime select one place (the rational place for \(t=1\)). Of \(z-w\sqrt t,z+w\sqrt t\), choose the sign with the higher valuation at that place. Its valuation is at least \(e_p-v_p(2w)\), since their product is \(n!\) and their difference has valuation \(v_p(2w)\) at a split prime. Give the label a unit vector with these signs and weights \(\sqrt{e_p\log p/W}\).

## Pair bounds and the Gram matrix

For two distinct labels at rows \(i\le j\), set \(P=j!/i!\) and for signs \(\alpha,\beta\in\{1,-1\}\) set
\[
E_{\alpha\beta}=(z_j-\beta w_j\sqrt t)^2
                   -P(z_i-\alpha w_i\sqrt t)^2 .
\]
First group labels with equal normalized value \(n!/w^2\), taking one representative per group. Any such group has at most two labels: there is at most one per row, and if \(i<j\) share a normalized value, \(j!/i!=(w_j/w_i)^2\) is an integer square. The [Erdős–Selfridge theorem](https://www.renyi.hu/~p_erdos/1975-46.pdf) excludes \(j-i\ge2\).

Each \(E_{\alpha\beta}\) for distinct representatives is nonzero. For \(t\ne1\), equality would imply \(\sqrt P\in K\) since the two unsquared factors are nonzero. If \(\sqrt P\) is rational, comparison in the basis \(1,\sqrt t\) gives \(w_j^2=P w_i^2\) and equal normalized values. Otherwise \(\sqrt P\) is a rational multiple of \(\sqrt t\), forcing \(|z_j|=\sqrt P\,|w_i\sqrt t|\), impossible because the right side is \(\exp(O(X))\) whereas \(\log z_j\asymp X\log X\). For \(t=1\) both \(z-w\) and \(z+w\) are positive for large \(X\). Equality would scale the chosen factor by \(\sqrt P\), and their factorial products then force the complementary factor to scale by \(\sqrt P\) as well. Taking the absolute half-difference forces \(w_j=\sqrt P\,w_i\), again giving equal normalized values. This proves nonvanishing in all cases.

At either real or complex embedding, expanding after the factorial terms cancel gives
\[
\log |E_{\alpha\beta}|\le W_0/2+O(H\log X+\delta X+1).
\]
Indeed \(|w\sqrt t|\le e^{\delta X/2}\), \(P\le(2X)^H\), and \(z\le\sqrt{M!}\exp(O(H\log X+1))\). For \(t\ne1\), the agreeing-sign primes contribute to the norm of \(E_{++}\) at the chosen place for \(++\) and the conjugate place for \(--\). Their total doubled baseline mass is therefore at most \(\log|\mathrm N E_{++}|+O(\log(2w_i)+\log(2w_j))\): the valuation at a contributing place is at least \(2e_p-2\max(v_p(2w_i),v_p(2w_j))\). Likewise the disagreeing primes contribute to the norm of \(E_{+-}\). This bounds each of the agreeing and disagreeing log masses by \(W/2+O(H\log X+\delta X+1)\). For \(t=1\), use the two separate rational integers \(E_{++}\), \(E_{--}\) to bound the two agreeing quadrants, and \(E_{+-}\), \(E_{-+}\) for the others; the same bound results.

Thus the absolute inner product of distinct representatives is at most
\(O((H\log X+\delta X+1)/W)\). All constants in these bounds can be taken absolute. Choose \(\sigma,\delta\) so small that it is at most half the 2-coordinate weight \(w_2=e_2\log 2/W\), which is asymptotic to \(\log 2/\log M\). For \(m\) unit vectors their Gram matrix has top eigenvalue at least \(m w_2\) from this single coordinate, and at most \(1+(m-1)w_2/2\) by the absolute row sums. Hence \(m=O(\log X)\) per window. Restoring bounded multiplicities and \(O(\log X)\) windows gives the asserted per-kernel count. Summing over the common inventory proves the theorem.

This squeezes the small-kernel cases for shifts much larger than a fixed polynomial. Residuals with large signed kernels, and actual shifted factorials with a square divisor and an unrestricted cofactor, are not excluded.


**Cofactor consequence.** Fix a nonzero \(c\) and consider any actual \(p>n\) with \(p^2\mid n!+c\), putting \(q=(n!+c)/p^2\). For all but \(O_A((\log X)^{B_A})\) rows in \(X\le n\le2X\), uniformly over these primes and integers \(r\), the implication
\[
|c-p^2(q-r^2)|\le e^{\delta X}
\quad\Longrightarrow\quad
|\operatorname{sf}_{\pm}(c-p^2(q-r^2))|>X^A
\]
holds. Indeed the residual is \((pr)^2-n!\), which cannot vanish since \(p>n\). Thus the near-square cofactor with an additionally small residual kernel is excluded on almost all rows. No assertion is made for cofactors outside these simultaneous conditions.
