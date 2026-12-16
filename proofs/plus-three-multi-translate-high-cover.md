# A multi-translate obstruction to square coverage for shifted powers

*AI-assisted conditional proof related to [Erdős #1102](https://www.erdosproblems.com/1102), extending the [single-shift anchor criterion](plus-three-early-square-hits.md).*

Let \(\mathcal W\) be the primes \(p\ge5\) Wieferich to both bases \(2\) and \(3\), and set \(r_p=\operatorname{ord}_p(-3/2)\). Assume
\[
 \sum_{p\in\mathcal W}\frac{\log(2r_p)}{r_p}<\infty. \tag{W}
\]
For any function \(J(H)\to\infty\), let \(V_J(H)\) count primes \(5\le p\le H\) for which there is a genuine hit
\[
 p^2\mid 2^n+3^j,\qquad 1\le n<p,\quad j\text{ an odd prime with }j\le J(H),
 \quad \gcd(n,j)=1 .
\]
One may require \(j<p\) without affecting the conclusion.

**Theorem.** If \(2^n+3^j\) is eventually nonsquarefree for every odd prime \(j\), then \(V_J(H)/\log H\to\infty\) for every such \(J\). More strongly, (W) together with a finite \(\liminf V_J(H)/\log H\) guarantees infinitely many fixed odd primes \(j\), each giving infinitely many squarefree \(2^n+3^j\).

The same prime \(j\) then gives the fixed positive translating integers \(3^j-1\) for \(\{2^n+1\}\) and \(3^j+1\) for \(\{2^n-1\}\). A sufficient single condition for (W) is \(\sum_{p\in\mathcal W}\log\log p/\log p<\infty\), since \(r_p\gg\log p\). No bound on the raw count \(W(H)\) is needed for the theorem. Neither (W) nor the upper bound on \(V_J\) is asserted unconditionally.

## Proof

The nonzero integer \((-3)^{r_p}-2^{r_p}\) is divisible by \(p\), so \(r_p\gg\log p\) and \(\sum_{p\ge5}1/(p r_p)\) converges. Choose fixed \(Y\ge5\) so that the tails past \(Y\) of both \(\sum_p 1/(p r_p)\) and \(\sum_{p\in\mathcal W}1/r_p\) are less than \(1/100\). Let \(L\) be the least common multiple of the orders of 2 and 3 modulo \(p^2\) for \(5\le p\le Y\). All prime factors of \(L\) are at most \(Y\). Choose odd primes \(j\equiv1\bmod L\), and use \(n=j+Lm\), \(1\le m\le X\). For \(p\le Y\) no square can hit: the value is \(5\bmod p^2\) for \(p\ge5\), is odd, and is nonzero modulo 3.

For \(p>Y\), a square hit solves \((2^L)^m\equiv(-3/2)^j\bmod p^2\). If solvable, the period \(t_p=\operatorname{ord}_{p^2}(2^L)\) is a multiple of \(r_p/\gcd(r_p,j)\). If \(p\) is ordinary to base 2, the period also has the coprime factor \(p\), by the order-lifting rule and \(p\nmid L\). If \(p\) is Wieferich to base 2 and \(p\ne j\), a hit forces \(p\in\mathcal W\) by raising to \(p-1\) modulo \(p^2\). Remove \(p=j\) separately, if it hits: its period is at least \(r_j\), because \(j\nmid r_j\), so its cost is at most \(X/r_j+1=o_j(1)X+1\) as \(j\to\infty\).

The ordinary reciprocal-period tail is uniformly small for large prime \(j\). Its excess over the base sum is bounded by
\[
 j\sum_{p\equiv1\ (j)}\frac{1}{p r_p}
 \ll j\sum_{p\equiv1\ (j)}\frac{1}{p\log p}
 \ll \frac{\log\log j}{\log j}.
\]
For the last bound, split \(p\) into bands \([2^h j,2^{h+1}j]\) for integers \(h\ge0\). Brun–Titchmarsh gives a contribution \(O(1/((h+1)(\log j+h)))\) on each band (the initial band has at most one candidate). Sum over \(h\). For common-W primes the excess is at most \(j\sum_{p\in\mathcal W,\ j\mid r_p}1/r_p\). Average this over primes \(j\equiv1\bmod L\) in \([Z,2Z]\). The number of these primes is \(\asymp_L Z/\log Z\), while
\[
 \sum_{\substack{Z\le j\le2Z\\ j\ {\rm prime},\ j\mid r}}j
 \ \le\ 2Z\frac{\log r}{\log Z}.
\]
Thus the mean excess is \(O_L(\sum_{p\in\mathcal W,\ r_p\ge Z}(\log r_p)/r_p)=o(1)\) by (W). In particular infinitely many large primes \(j\) in the progression have both reciprocal-period tails below \(1/50\). Also removing the nonprimitive pairs \(j\mid n\) costs at most \(X/j+1\) since \(j>L\).

Fix any \(K\) such primes \(j\) for which the corresponding translate is eventually nonsquarefree, and put \(J_0=\max j\) in the chosen list. All implied constants may now depend on this finite list. Pick a fixed \(b>0\) small enough that \(\pi(bX\log X)\le X/50\) for all large \(X\). Among the ordinary \(p\le bX\log X\), at most \(X/50+\pi(bX\log X)\le X/25\) rows are hit for each chosen \(j\). Among common-W \(p\) with \(t_p\le X\), the losses are at most \(2X\) times the reciprocal-period sum, hence at most \(X/25\). Fix \(C>2J_0(L+J_0)\). For common-W \(p\) with \(t_p>X\) and \(d_p=\operatorname{ord}_{p^2}(2)\le CX\), one has \(p>X\), since \(p>d_p\ge t_p\). Also \(t_p\le CX\), so
\[
 \sum_{\substack{p\in\mathcal W\\X<t_p\le d_p\le CX}} (X/t_p+1)
 \le (1+C)X\sum_{p>X,\ p\in\mathcal W}\frac{j}{r_p}=o_j(X)
\]
for each fixed \(j\). This handles the moderately long common-W periods without any assumption on their raw number.

After these deletions, and ignoring at most finitely many initial exponents under the hypothesized eventual nonsquarefreeness, at least \(X/2\) rows remain per chosen \(j\). Each must have a high witness \(p\): either \(p\) ordinary with \(p>bX\log X\), or common-W with \(d_p>CX\). In both cases \(n,j<p\) for large \(X\), and \(d_p>CX\) (ordinary order is divisible by \(p\)). One prime cannot serve two different surviving primitive pairs. Indeed, raising \(2^n\equiv(-3)^j\bmod p^2\) and \(2^{n'}\equiv(-3)^{j'}\bmod p^2\) to powers \(j'\) and \(j\) gives \(d_p\mid j'n-jn'\); its absolute value is smaller than \(CX\). Equality of ratios forces equality of the primitive positive pairs.

For large \(H\), take \(X=\lfloor(2\log_2 H-J_0-3)/L\rfloor\). Every surviving witness is less than \(H\), since \(2^n+3^j\le H^2/8+3^{J_0}<H^2\). And \(J(H)\ge J_0\) eventually. Consequently \(V_J(H)\ge KX/2\), so \(\liminf V_J(H)/\log H\ge K/(L\log 2)\). The fixed modulus \(L\) was chosen before the cohort. A finite liminf therefore allows only finitely many eventually nonsquarefree translates among the infinite set of primes passing the reciprocal-tail tests. In particular, if every fixed odd prime were an eventual failure, the liminf would be infinite.
