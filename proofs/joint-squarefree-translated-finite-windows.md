# Long simultaneous squarefree windows for translated powers and factorials

*AI-assisted proof note. The shift varies with the window; the result does not give a fixed translate with infinitely many squarefree terms.*

There is an absolute \(\eta>0\) such that for any fixed \(C>0\), uniformly over admissible finite sets \(S_X\subset[0,X^{5+\eta}]\) of size \(N\le C\log X\),
\[
 \#\{X\le t\le2X:\ t+a\text{ squarefree for every }a\in S_X\}
   =(1+o(1))X\prod_p(1-\nu_p/p^2), \qquad \nu_p=|S_X\bmod p^2|.
\]
Here admissibility means \(\nu_p<p^2\) for all primes \(p\). The estimate applies simultaneously in one translate to both signed \(4^j\) sequences and both signed factorial sequences starting at \(j=5\), taking all elements up to \(X^{5+\eta}\).

## The large-square tail

Use \(\eta>0\) sufficiently small in [Pandey, *Squarefree numbers in short intervals*, §2.1](https://arxiv.org/pdf/2401.13981). The proof there (in particular (6) and the critical-range bound that follows) shows that in \([T,T+H]\) with \(H\asymp T^{1/5-\eta}\), the number of integers with a square divisor \(d^2\) for \(d\ge H/T^\eta\) is \(O(H T^{-\eta}\log T)\). Indeed his number of such \(d\) per dyadic block is \(O(H/T^\eta)\); \(d\gg\sqrt H\) so each contributes at most one integer, and no \(d>2\sqrt T\) matters.

Put \(R=X^{1-2\eta}\). For each \(a\), cover \([X+a,2X+a]\) by intervals of this length, extending the final one if necessary. Their left endpoints are comparable to \(X+a\), and the lengths are \(o(X)\) since \((5+\eta)(1/5-\eta)<1\). The threshold \(H/T^\eta\) is everywhere less than \(R\). Thus altogether the number of shifts for which some \(t+a\) has a prime-square divisor with \(p>R\) is \(O(NX^{1-\eta}\log X)\).

## Exact small sieve and density

Take \(y=(\eta/4)\log X\) and \(M=\prod_{p\le y}p^2=X^{\eta/2+o(1)}\). The small sieve leaves exactly \(MP_y\) classes mod \(M\), \(P_y=\prod_{p\le y}(1-\nu_p/p^2)\). Their total population in \([X,2X]\) is \(XP_y(1+O(M/X))\). For a given \(y<p\le R\), each such class contains at most \(\nu_p(X/(Mp^2)+O(1))\) disqualified shifts. The relative loss after summing is
\[
 O(N/(y\log y)+MNR/X)=o(1).
\]
The first term also bounds the tail of the Euler product. Moreover \(P_y\ge\exp[-O(\sqrt N+1)]\): for \(p\le\sqrt{2N}\) use the lower bound \(1/p^2\) and the elementary prime log-sum, then for larger \(p\) use \(-\log(1-\nu_p/p^2)\ll N/p^2\). The large-square loss is therefore \(o(XP_y)\). This gives the claimed uniform relative asymptotic.

## One joint application

The union of \(\{4^j+1,4^j-1:j\ge1\}\) and \(\{j!+1,j!-1:j\ge5\}\) is admissible. For \(p\ge23\), at least \((p-5)/4\) classes \(a\bmod p\) have both \(\chi(a-1),\chi(a+1)=-1\), by expanding \((1-\chi(a-1))(1-\chi(a+1))/4\) and using \(\sum_a\chi(a^2-1)=-1\), omitting \(a=\pm1\). These classes give at least \(p(p-5)/4\) missing dyadic residues mod \(p^2\), more than the at most \(4p-2\) distinct residues from the two signed factorials. The latter bound follows from \(p^2\mid j!\) for \(j\ge2p\). At \(p=2,3,5,7,11,13,17,19\), respectively, one missed class mod \(p^2\) is \(0,7,9,4,7,6,4,9\): iterate the finite \(4^j\) orbit and the factorial values up through \(j=\max(5,2p)\). Starting the factorials at \(j=4\) fills the last missing class mod 9 for this union.

In consequence \(X^{1-o(1)}\) shifts support all four finite sequences through value \(X^{5+\eta}\). This means through exponents \((5+\eta')\log_4 X\) and factorial indices \((5+\eta')\log X/\log\log X\) for any fixed \(0<\eta'<\eta\). Each sign of the ordinary dyadic powers \(2^j\pm1\) also satisfies admissibility separately: for odd \(p\) the unit orbit omits classes, and mod 4 there are only odd values. Both signs of \(2^j\) together are not admissible, since their union covers every residue mod 9. [Van Doorn and Tao](https://arxiv.org/abs/2512.01087) already proved the separate property \(Q\), which asks only about values below the shift. The quantitative finite-window count here is different and cannot be passed to a fixed \(t\).


## Positive limiting proportion for long factorial tails

Fix integer offsets \(s_1,\ldots,s_\ell\), and \(N\) with \(N!\le X^{5+\eta}\), \(N=O(\log X/\log\log X)\). Let \(J\to\infty\), \(J\le N\), and \(\log J/\log N\to1\). Then outside \(o(X)\) shifts \(X\le t\le2X\),
\[
 [\,j!+t+s_i\ \text{squarefree for every }J\le j\le N,\ i\le\ell\,]
 \quad\Longleftrightarrow\quad
 [\,t+s_i\ \text{squarefree for every }i\le\ell\,].
\]
If all \(t+s_i\) are squarefree, any new square divisor at row \(j\) must have prime \(p>j/2\), since \(p^2\mid j!\) for \(p\le j/2\). Up to \(R=X^{1-2\eta}\), the union bound over each \(j,i\) costs
\(O(X\sum_{J\le j\le N}1/(j\log j)+NR)=o(X)\). Above \(R\), the large-square tail already proved gives \(o(X)\); if necessary reduce \(\eta\) slightly in the stated bound on \(N!\) to absorb the finitely many offsets \(s_i\). Conversely a nonsquarefree \(t+s_i\) with a square-prime divisor \(p\le J/2\) forces every factorial row of that color to be nonsquarefree, and the number of shifts with a larger such prime is \(O(X/(J\log J)+\sqrt X)=o(X)\). The asymptotic density is thus exactly the usual finite-offset squarefree product. In particular, at the two offsets \(s=\pm1\), it is \(\prod_p(1-2/p^2)>0\), even at factorial horizons \(N\sim (5+\eta')\log X/\log\log X\) for fixed \(0<\eta'<\eta\).
