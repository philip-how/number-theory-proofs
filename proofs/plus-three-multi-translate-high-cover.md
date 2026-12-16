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

**Theorem.** If \(2^n+3^j\) is eventually nonsquarefree for every odd prime \(j\), then \(V_J(H)/\log H\to\infty\) for every such \(J\). Thus (W) together with a finite \(\liminf V_J(H)/\log H\) is sufficient for a set of relative density one of odd primes \(j\) to give infinitely many squarefree \(2^n+3^j\) for each fixed \(j\).

Any successful fixed prime \(j\) gives the positive translating integers \(3^j-1\) for \(\{2^n+1\}\) and \(3^j+1\) for \(\{2^n-1\}\). A sufficient single condition for (W) is \(\sum_{p\in\mathcal W}\log\log p/\log p<\infty\), since \(r_p\gg\log p\). No bound on the raw count \(W(H)\) is needed for the theorem. Neither (W) nor the upper bound on \(V_J\) is asserted unconditionally.

## Proof

The nonzero integer \((-3)^{r_p}-2^{r_p}\) is divisible by \(p\), so \(r_p\gg\log p\) and \(\sum_{p\ge5}1/(p r_p)\) converges. Choose fixed \(Y\ge5\) so that the tails past \(Y\) of both \(\sum_p 1/(p r_p)\) and \(\sum_{p\in\mathcal W}1/r_p\) are less than \(1/100\). Let \(L\) be the least common multiple of the orders of 2 modulo \(p^2\) for \(5\le p\le Y\). All prime factors of \(L\) are at most \(Y\). Choose odd primes \(j>\max(Y^2,L)\), and use \(n=j+Lm\), \(1\le m\le X\). For \(5\le p\le Y\), the anchor has \(2^j+3^j\equiv0\bmod p^2\) only if the order of \(-3/2\) modulo \(p^2\) divides \(j\). That order is at most \(p(p-1)<j\), and it cannot be 1 because \(p^2\nmid 5\). Thus all anchor rows avoid these squares. The values are odd and nonzero modulo 3.

For \(p>Y\), a square hit solves \((2^L)^m\equiv(-3/2)^j\bmod p^2\). If solvable, the period \(t_p=\operatorname{ord}_{p^2}(2^L)\) is a multiple of \(r_p/\gcd(r_p,j)\). If \(p\) is ordinary to base 2, the period also has the coprime factor \(p\), by the order-lifting rule and \(p\nmid L\). If \(p\) is Wieferich to base 2 and \(p\ne j\), a hit forces \(p\in\mathcal W\) by raising to \(p-1\) modulo \(p^2\). Remove \(p=j\) separately, if it hits: its period is at least \(r_j\), because \(j\nmid r_j\), so its cost is at most \(X/r_j+1=o_j(1)X+1\) as \(j\to\infty\).

The ordinary reciprocal-period tail is uniformly small for large prime \(j\). Its excess over the base sum is bounded by
\[
 j\sum_{p\equiv1\ (j)}\frac{1}{p r_p}
 \ll j\sum_{p\equiv1\ (j)}\frac{1}{p\log p}
 \ll \frac{\log\log j}{\log j}.
\]
For the last bound, split \(p\) into bands \([2^h j,2^{h+1}j]\) for integers \(h\ge0\). [Montgomery–Vaughan's Brun–Titchmarsh bound](https://doi.org/10.1112/S0025579300004708) gives a contribution \(O(1/((h+1)(\log j+h)))\) on each band (the initial band has at most one candidate). Sum over \(h\). For common-W primes the excess is at most \(j\sum_{p\in\mathcal W,\ j\mid r_p}1/r_p\). Average this over primes \(j\) in \([Z,2Z]\). The number of these primes is \(\asymp Z/\log Z\), while
\[
 \sum_{\substack{Z\le j\le2Z\\ j\ {\rm prime},\ j\mid r}}j
 \ \le\ 2Z\frac{\log r}{\log Z}.
\]
Thus the mean excess is \(O(\sum_{p\in\mathcal W,\ r_p\ge Z}(\log r_p)/r_p)=o(1)\) by (W). By Markov's inequality, all but a relative \(o(1)\) of the primes \(j\in[Z,2Z]\) have both reciprocal-period tails below \(1/50\). Call these good primes. Also removing the nonprimitive pairs \(j\mid n\) costs at most \(X/j+1\) since \(j>L\).

Fix any \(K\) such primes \(j\), and put \(J_0=\max j\) in the chosen list. All implied constants may now depend on this finite list. Pick a fixed \(b>0\) small enough that \(\pi(bX\log X)\le X/50\) for all large \(X\). Among the ordinary \(p\le bX\log X\), at most \(X/50+\pi(bX\log X)\le X/25\) rows are hit for each chosen \(j\). Among common-W \(p\) with \(t_p\le X\), the losses are at most \(2X\) times the reciprocal-period sum, hence at most \(X/25\). Fix \(C>2J_0(L+J_0)\). For common-W \(p\) with \(t_p>X\) and \(d_p=\operatorname{ord}_{p^2}(2)\le CX\), one has \(p>X\), since \(p>d_p\ge t_p\). Also \(t_p\le CX\), so
\[
 \sum_{\substack{p\in\mathcal W\\X<t_p\le d_p\le CX}} (X/t_p+1)
 \le (1+C)X\sum_{p>X,\ p\in\mathcal W}\frac{j}{r_p}=o_j(X)
\]
for each fixed \(j\). This handles the moderately long common-W periods without any assumption on their raw number.

After these deletions, and ignoring at most finitely many initial exponents under the hypothesized eventual nonsquarefreeness, at least \(X/2\) rows remain per chosen \(j\). Each must have a high witness \(p\): either \(p\) ordinary with \(p>bX\log X\), or common-W with \(d_p>CX\). In both cases \(n,j<p\) for large \(X\), and \(d_p>CX\) (ordinary order is divisible by \(p\)). One prime cannot serve two different surviving primitive pairs. Indeed, raising \(2^n\equiv(-3)^j\bmod p^2\) and \(2^{n'}\equiv(-3)^{j'}\bmod p^2\) to powers \(j'\) and \(j\) gives \(d_p\mid j'n-jn'\); its absolute value is smaller than \(CX\). Equality of ratios forces equality of the primitive positive pairs.

For large \(H\), take \(X=\lfloor(2\log_2 H-J_0-3)/L\rfloor\). Every surviving witness is less than \(H\), since \(2^n+3^j\le H^2/8+3^{J_0}<H^2\). And \(J(H)\ge J_0\) eventually. Consequently \(V_J(H)\ge KX/2\), so \(\liminf V_J(H)/\log H\ge K/(L\log 2)\). The fixed modulus \(L\) was chosen before \(K\). If the liminf is finite, at most \(\lfloor L(\log 2)\liminf V_J(H)/\log H\rfloor\) good primes can fail to give squarefree infinitude, since any \(K\) failing good primes would give this same bound. Good primes have relative density one, proving the stated stronger conclusion.


## A global uniqueness observation and finite census

For a prime \(p\) ordinary to base 2, there is at most one primitive actual hit with \(1\le n<p\), \(1\le j\le J\) when \(\operatorname{ord}_p(2)\ge J\). For two such hits, \(\operatorname{ord}_{p^2}(2)=p\operatorname{ord}_p(2)\) divides \(j'n-jn'\), whose absolute value is less than \(pJ\). Thus the determinant is zero, and primitivity forces the pairs equal. In particular ordinary duplicate hits for this finite \(J\) can only occur for \(p<2^J\).

A finite scan through \(20,000,000\), restricting to \(j=1\) and odd primes \(j\le31\), found nine primitive actual early hits \((p,j,n)\):
\[
 (7,5,1),(13,7,10),(103,19,18),(139,7,80),(439,23,427),
 (937,1,395),(1091,17,665),(2659,29,1952),(176089,29,35923).
\]
Two nonprimitive hits were \((325421,5,257795),(951749,7,197771)\). The scan required \(j<p\). There were \(1,270,603\) ordinary primes \(p\ge5\), with remaining base-2 Wieferich primes \(1093,3511\) neither common with base 3.

For the scan, compute \(q_p(b)=(b^{p-1}-1)/p\bmod p\) via modular exponentiation modulo \(p^2\). At an ordinary prime the unique candidate is \(n=[j q_p(3)/q_p(2)]_p\). Discard \(n=0\). The mod-\(p^2\) test can then be replaced by \(2^n+3^j\equiv0\bmod p\): the candidate equation ensures the ratio \(2^n/(-3)^j\) has \((p-1)\)-st power 1 modulo \(p^2\), so if the ratio is 1 modulo \(p\), it must also be 1 modulo \(p^2\). The computation used exact carry digit arithmetic \(a+bp\) with \(p<2\cdot10^7\); all intermediates are integers of magnitude less than \(2^{53}\). A [second implementation](../code/plus-three-multi-translate-census.js), using direct BigInt arithmetic modulo \(p^2\), matched the entire scan, including both hit lists and both Wieferich sets. This finite census does not bound the high tail.


## Positive upper density and an abc transfer for the individual shift +3

The multi-translate proof actually gives a uniform positive upper density, for all except finitely many good choice primes \(j\), under the finite-liminf hypothesis. For example take \(1/(4L)\). The low sieve retains at least \(X/2\) rows per fixed good \(j\). If its squarefree rows have upper density less than \(1/(4L)\) in all exponents, there are at most \(X/4+o(X)\) squarefree rows among the first \(X\) multipliers. The remaining rows produce at least \(X/4-o(X)\) distinct high witnesses per such \(j\), still with global injection across \(K\) fixed \(j\). A finite liminf therefore allows only finitely many good \(j\) below that upper-density threshold.

Separately, classical abc improves the individual-shift anchor criterion already published in [the early-hit note](plus-three-early-square-hits.md). Keep the original single-shift notation \(U(H)\) for ordinary early-hit primes and \(W(H)\) for common Wieferich primes. Assume \(\sum_{p\in\mathcal W}1/r_p<\infty\) and \(\liminf (U(H)+W(H))/\log H<\infty\), replacing the prior zero liminf by finite liminf. Under abc one still gets positive upper density of squarefree \(2^n+3\), and positive lower density if the limsup is finite. Indeed abc for \((2^n,3,2^n+3)\), using \(\operatorname{rad}(6(2^n+3))\le6(2^n+3)/p\) at a squared prime, gives \(\log p=o(n)\) uniformly over all squared primes. After fixing the same finite anchor \(n=1+Lm\) and reciprocal tails, choose a fixed \(\epsilon>0\) as small as needed. All witnesses at \(m\le X\) then satisfy \(p\le\exp(\epsilon X)\) for large \(X\); the finitely many initial exponents only contribute bounded primes. At \(X=\lfloor\log H/\epsilon\rfloor\) along the subsequence where the count is at most \(C\log H\), high-hit floors contribute at most \(C\epsilon(X+1)\), arbitrarily small by choice of \(\epsilon\). Low ordinary and common reciprocal losses are unchanged. For finite limsup take \(H=\exp(\epsilon X)\) for all large \(X\). The abc input here is available in the [December 12 proof release](https://github.com/openai/math/tree/0a7d702ba75d/preprints/The-abc-conjecture-December-11-2026), whose Lean proof passed [independent verification](https://klein.mit.edu/~drew/abc/). The required support hypotheses remain open.


## Rank-two order and a finite duplicate certificate

For $p\ge5$ let $d=|\langle 2,-3\rangle\bmod p|$. There is an elementary bound $\log p\ll\sqrt d$, and in fact
$$
 \log p=o(\sqrt d)\qquad(p\to\infty).
 \tag{5}
$$
The exponent vectors $(a,b)$ with $2^a(-3)^b=1\bmod p$ form a lattice of index $d$ in $\mathbb Z^2$. A nonzero vector of length $O(\sqrt d)$ follows from a box with more than $d$ elements, and supplies a nonzero integer marker divisible by $p$ after clearing denominators. Its logarithmic size is $O(\sqrt d)$. For the little-oh bound, if $\log p\ge\epsilon\sqrt d$, every nonzero relation vector has norm $\gg_\epsilon\sqrt d$ by the same integer-size comparison. Minkowski's second theorem on successive minima then gives two independent relations of norm $O_\epsilon(\sqrt d)$. The associated multiplicatively independent rational $S$-units $u,v$ have heights $O_\epsilon(\sqrt d)$ and both reduce to $1\bmod p$. [Corvaja–Zannier, Corollary 1 and (1.3)](https://arxiv.org/abs/math/0311030) bounds the logarithm of the common divisibility by an arbitrarily small constant times the maximum height, outside finitely many translated proper subtori. A fixed translate $u^a v^b=C$ with $C=1$ is impossible by independence. If $C\ne1$, any such $p$ must divide the fixed numerator of $C-1$, so it cannot occur for arbitrarily large $p$. The common divisibility has logarithm at least $\log p$, giving (5).

Now suppose $p$ is ordinary and has two distinct primitive actual early hits for $j,j'\in\{1\}\cup\{\text{odd primes}\le J\}$, with $n,n'<p$. The same $j$ cannot occur twice because the order modulo $p^2$ is at least $p$. Thus $\gcd(j,j')=1$, and Bézout applied to the two hit equations gives $-3\in\langle2\rangle\bmod p$. The determinant $j'n-jn'$ is nonzero by primitivity, smaller than $pJ$ in absolute value, and divisible by $p\operatorname{ord}_p(2)$. Therefore $d=\operatorname{ord}_p(2)<J$; (5) restricts all duplicates in this prime-menu case to $p\le\exp(o(\sqrt J))$ as $J\to\infty$, with an elementary effective bound $\exp(O(\sqrt J))$.

For $J=31$ one can certify uniqueness at every ordinary prime for the census convention $j<p$, independently of the upper prime cutoff. Factor the integers $\gcd(2^d-1,(-3)^d-1)$ for $1\le d<31$ and retain only primes for which the order of 2 is exactly $d$. The candidate $(p,d)$ pairs are $(5,4),(7,3),(11,10),(13,12),(19,18),(29,28)$. Direct testing of $1\le n<p$ for the indicated $j<p$ gives only the single hit $(p,j,n)=(7,5,1)$ at 7 and $(13,7,10)$ at 13. Thus no duplicate survives. An exact short check is:

~~~python
from math import gcd

def prime_factors(v):
    out = set()
    a = 2
    while a * a <= v:
        while v % a == 0:
            out.add(a)
            v //= a
        a += 1
    if v > 1:
        out.add(v)
    return out

cand = {(p, d) for d in range(1, 31)
        for p in prime_factors(gcd(2**d - 1, (-3)**d - 1))
        if p >= 5 and all(pow(2, r, p) != 1 for r in range(1, d))}
assert cand == {(5,4),(7,3),(11,10),(13,12),(19,18),(29,28)}
menu = [1,3,5,7,11,13,17,19,23,29,31]
hits = {(p, j, n) for p, d in cand for j in menu if j < p
        for n in range(1, p) if gcd(n, j) == 1
        and (pow(2, n, p*p) + pow(3, j, p*p)) % (p*p) == 0}
assert hits == {(7,5,1),(13,7,10)}
~~~

Finally the same rank-two mechanism bounds *cross-row* prime repetitions for the individual translate $2^n+3$. Write $h_p=\#\{1\le n\le X:p\mid2^n+3\}$. A repeated prime has $d=\operatorname{ord}_p(2)\le X$ and $-3\in\langle2\rangle\bmod p$. All such primes with $d\le D$ divide a product of nonzero integer markers from $O(D)$ vectors of size $O(\sqrt D)$, so their summed $\log p$ is $O(D^{3/2})$. Since $h_p-1\le X/d$ when $h_p>0$, grouping by dyadic $d$ gives
$$
 \sum_p\max(h_p-1,0)\log p=O(X^{3/2}).
$$
No repeated prime exceeds $\exp(o(\sqrt X))$ by (5). Conversely, under Dedekind ERH, Hooley's positive density of primes with 2 a primitive root implies the left side is $\gg X\log X$: sum $(X/(p-1)-2)\log p$ over those primes up to $\sqrt X$, omitting 2 and 3. Thus simply applying a radical estimate to $\prod_{n\le X}(2^n+3)$ must first account for cross-row repetitions even if every individual term were squarefree. Neither other rows nor rank-two repetitions constrain a large prime that hits just one row.


The same argument gives a total multiplicity bound as the early-hit menu grows. For each ordinary prime with multiple primitive hits in the prime menu, $\gcd(j,j')=1$ gives $-3\in\langle2\rangle\bmod p^2$. Set $D=pd$, and write $a\in[0,D)$ for its discrete logarithm. A hit satisfies $ja=kD+n$, $0<n<p$, and $\gcd(k,j)=1$ by primitivity. The reduced fraction $k/j$ lies below $a/D$ within $1/(jd)$. For $B\le j<2B$ distinct such fractions are separated by at least $1/(4B^2)$, and so there are at most $1+4B/d$ hits. The group of denominators $j<d$ contributes at most one by the determinant argument. Dyadically summing the rest gives $O(1+J/d)$ hits at this prime.

For $U\le d<2U$, the integer-marker product used in (5) bounds the summed $\log p$ over possible primes by $O(U^{3/2})$, and $p>d$. The total surplus of primitive ordinary hit pairs over their count of distinct primes, across the menu and with $n<p$, is therefore
$$
 O\!\left(\sum_{\substack{U\le J\\ U\ {\rm dyadic}}}
 \frac{J}{U}\frac{U^{3/2}}{\log(2U)}\right)
 =O\!\left(\frac{J^{3/2}}{\log(2J)}\right).
$$
There is no upper prime cutoff in this estimate (duplicates require $d<J$); restricting to $p>Y$ also permits replacing the denominator by $\log(2Y)$. In a rectangle $n,n'\le X$ with $p>X$, a duplicate instead requires $pd<JX$; the rank-two lower bound $d\gg(\log p)^2$ makes all primes $p>CJX/(\log p)^2$ injective on that early rectangle. These are controls on duplicates, not upper bounds for the total number of early-hit primes.


For an arbitrary odd-power menu rather than only primes, use $g$, the order of the coset of $-3$ in $(\mathbb Z/p^2\mathbb Z)^\times/\langle2\rangle$. Every hit has $g\mid j$; write $j=gk$ and run the fraction argument with the logarithm of $(-3)^g$ and denominators $k\le J/g$. At an ordinary prime $\langle2\rangle$ contains the kernel of reduction modulo $p$, so $gd=|\langle2,-3\rangle\bmod p|$, with $d=\operatorname{ord}_p(2)$. The same multiplicity and summed bounds follow with group size $gd$ in place of $d$. If one also restricts $n\le X$ and $p>Y\ge X$, the fraction window has width $X/(kpd)$ and duplicates require $p\,gd<JX$. In bands $p\asymp P$, $gd\asymp U$, the marker count is $O(U^{3/2}/\log P)$ and the per-prime surplus is $O(JX/(PU))$. Summing for $U<JX/P$ and $P\ge Y$ bounds all high ordinary surplus by $O((JX/Y)^{3/2}/\log Y)$.

There is also a true single-prime sub-tail bound, independent of duplicate analysis. For the fixed shift $+3$, let $p>Y\ge X$, $p$ ordinary, and $p^2\mid2^n+3$ for $1\le n\le X$. This forces $-3\in\langle2\rangle\bmod p$. The number of such primes with $d=\operatorname{ord}_p(2)\le U$ is at most $O(U^{3/2}/\log Y)$ by the rank-two marker product. Each accounts for at most one row because its depth-two period is at least $p$. Thus at $Y=X\log X$, the high witnesses with order at most $X^{2/3}(\log X)^{2/3-\epsilon}$ hit only $o(X)$ rows for every fixed $\epsilon>0$. Higher-order ordinary witnesses and common Wieferich witnesses are not controlled by this bound.


## Arbitrarily large coefficients in the ordinary cutoff

**Unconditionally**, there are absolute $\delta_*>0$ and $j_*$ with the following property. For each fixed $B>0$, all but $O(B+1)$ odd primes $j>j_*$ have a set of exponents of upper natural density at least $\delta_*$ for which $2^n+3^j$ has no **ordinary** squared prime factor $p\le Bn\log n$. In particular a successful fixed $j$ can be chosen $O((B+1)\log(B+2))$. This statement does not assert one $j$ working for all $B$, or anything about the larger witnesses at that $j$.

By the [uniform interval sieve](dyadic-ordinary-prime-runs.md), for every such shift at least $\delta X$ rows in $[X,2X]$ avoid ordinary prime squares for $p\le bX\log X$, with absolute $b,\delta>0$. Discard $j\mid n$; for $j$ beyond an absolute threshold at least $\delta X/2$ rows remain. Suppose $K$ fixed prime values $j$ all fail the upper-density threshold $\delta_*=\delta/16$. For all sufficiently large $X$ each contributes at least $\delta X/4$ primitive rows that must be struck by an ordinary $p$ in
$$
 bX\log X<p\le B(2X)\log(2X).
$$
A prime in this region cannot serve two distinct primitive pairs in the finite menu: the Fermat-quotient congruence at depth two gives $p\mid j'n-jn'$, and this nonzero integer would have absolute value less than $2X\max j<p$ for all sufficiently large $X$. Equivalently, the same follows from the lifted order dividing the determinant. Therefore $K\delta X/4$ is at most the number of primes through $B(2X)\log(2X)$, which is $O((B+1)X)$. This bounds the size of any finite failing set and hence the entire exceptional set. Taking more than that many of the first eligible primes gives the asserted size of a successful choice.


### Simultaneous ordinary avoidance for arbitrary fixed menu size

For every fixed $k\ge1$ there are constants $\delta_k>0$ and $j_k$ such that the following holds. For every fixed $B>0$, one may delete a set of $O_k(B+1)$ odd primes from the primes $j>j_k$ so that **every** list of at most $k$ distinct remaining primes has a set of exponents of upper natural density at least $\delta_k$ avoiding ordinary squares $p^2$ with $p\le Bn\log n$ in every term $2^n+3^j$ on the list.

For the low sieve, the combined constraints at ordinary $p\le k$ are jointly admissible uniformly over all such lists, without an arithmetic progression restriction on $j$. Indeed impose $2^n=1\bmod p^2$ by fixing $n$ to be $0$ modulo the least common multiple of the corresponding periods. For $p\ge5$, $(-3)^j\ne1\bmod p^2$ when $j>k^2$ is prime: the order of $-3$ is nontrivial and at most $p(p-1)<j$. The primes 2 and 3 cause no square constraints on these values. The independent-digit part of the uniform sieve above gives constants $\rho_k,b_k>0$ such that in any $[X,2X]$ at least $\rho_k X$ rows of each fixed list are free of ordinary squares through $b_k X\log X$.

Take $\delta_k=\rho_k/16$, and enlarge $j_k$ so excluding the rows divisible by any of the $k$ primes on a list costs at most $\rho_kX/4+O(k)$. Consider the $k$-uniform hypergraph whose edges are lists failing the stated upper density threshold. A matching of $T$ disjoint edges has a common sufficiently large $X$ at which each edge contributes at least $\rho_k X/4$ distinct primitive row–shift witness incidences above the low cutoff. A witness prime can serve only one incidence across the matching by the determinant argument, since the union is a fixed finite prime menu. Thus $T=O_k(B+1)$. The vertices of a maximal matching, at most $kT$ primes, meet all bad edges. After deleting them all lists of size $k$ succeed; smaller lists can be extended to size $k$ among the remaining primes.

There is also a simple conditional all-prime version. One sufficient hypothesis is
$$
 \sum_{\substack{p\ge5\\q_p(2)=q_p(3)=0}}
 \frac{\log(2r_p')}{r_p'}<\infty,
 \qquad r_p'=\operatorname{ord}_p(-3).
 \tag{6}
$$
Here the hypothesis uses the order of $-3$ itself, not the order of $-3/2$ used earlier. Fix the initial modulus $L$ to contain the small-prime periods $\operatorname{ord}_{p^2}(2)$ through a large fixed cutoff $Y$, and use $n=Lm$ for each shift on a list. The small primes are safe by the same anchor $2^n=1$, for $j>Y^2$. For $p>Y$, a possible congruence in $m$ has period $t$ divisible by $r_p'/\gcd(r_p',j)$; if $p$ is ordinary it has the extra coprime factor $p$. If $p$ is base-2 Wieferich and $p\ne j$, a square hit forces it to be common Wieferich. The exceptional prime $p=j$ is harmless at density scale: if compatible its period is at least $r_j'$, which tends to infinity with $j$, since $\lvert(-3)^{r_j'}-1\rvert\ge j$.

The reciprocal tails for ordinary primes are uniformly small for large prime $j$, by the same Brun–Titchmarsh average used earlier (now $r_p'\gg\log p$). The common-prime tails are small on a relative density-one set of prime $j$, by the same average with (6). Choose the base tails sufficiently small for a union over $k$ members. For each fixed finite group of lists, on $m\in[X,2X]$ remove common periods $t\le X$ by the reciprocal tail, and remove $X<t\le d\le C X$ as $o(X)$, where $d=\operatorname{ord}_{p^2}(2)$ and $C$ is a sufficiently large constant for the fixed union. Indeed $p>d>X$ in that common-prime range and $1+X/t\le(1+C)X/t$. The remaining common primes with $d>CX$ inject along with the high ordinary primes by the exact lifted determinant, not necessarily its divisibility by $p$. Counting only primes through $Bn\log n$ gives the same disjoint-edge argument and finite deletion, now within the density-one set of eligible primes and with constants depending on $k,L$. This conditional conclusion still leaves open all witnesses beyond the stated cutoff.


### A budget for the loss from the exact local density

Let $\delta_T$ denote the limit of finite-prime survival densities for the ordinary sieve on a finite tuple $T$ of prime exponents $j$. This is the density in the periodic limit, not an assertion of a natural density after removing every ordinary prime. Let $U_T(B)$ be the upper natural density of rows surviving the actual cutoff $p\le Bn\log n$ jointly. Then $U_T(B)\le\delta_T$, because every fixed finite sieve is eventually included. For any finite collection of pairwise disjoint tuples,
$$
 \sum_T\left(\delta_T-U_T(B)-\sum_{j\in T}\frac1j\right)_+\le B .
 \tag{7}
$$
Indeed, for any $\epsilon>0$, the periodic finite-prime approximation and summable reciprocal-period tail give at least $(\delta_T-\epsilon)X$ low survivors through $bX\log X$ among $n\le X$, by choosing a sufficiently large fixed finite cutoff and then a sufficiently small $b>0$, common to this finite collection. Remove up to $(U_T(B)+\epsilon)X$ surviving the full cutoff, and at most $X\sum_{j\in T}1/j$ nonprimitive rows. All remaining deficits are witnessed by distinct ordinary primes in $(bX\log X,BX\log X]$, using the primitive determinant injection across the disjoint tuples. The prime number theorem bounds their total by $(B+o(1))X$. Let $\epsilon\downarrow0$. Thus deleting $O(B/\epsilon+1)$ vertices (the constant may depend on tuple size) from sufficiently large prime indices makes **every** remaining tuple of that fixed size have $U_T(B)\ge\delta_T-\epsilon$.

For singletons write $\delta_j,U_j(B)$. The baseline for large prime $j$ is the one for the fixed shift $+3$:
$$
 |\delta_j-\delta_1|\ll\frac{\log\log j}{j\log j}.
 \tag{8}
$$
At every prime $p$ with $j\nmid p(p-1)$, multiplication of the exponent by $j$ conjugates the two forbidden congruences for $2^n+3$ and $2^n+3^j$, since the $j$-th power map is an automorphism of the entire unit group modulo $p^2$. On these primes the finite periodic densities agree exactly, as the periods are also prime to $j$. The cost of restoring $p=j$ or $p\equiv1\bmod j$ in either sieve is at most the sum of $1/(p d_p)$ over these primes. The bound $d_p\gg\log p$ and Brun–Titchmarsh in the bands $[2^h j,2^{h+1}j]$ give (8), by summing $O(1/[j(h+1)(\log j+h)])$ over $h\ge0$.

In particular for every fixed $B>0$,
$$
 \lim_{j\to\infty,\ j\ {\rm prime}}U_j(B)=\delta_1 .
$$
The positive deficits in (7) are summable over singletons. On a relative density-one set of prime $j$ they are $o(\log j/j)$: in a dyadic prime interval use Markov's inequality with threshold $\epsilon\log J/J$ and the tail of the convergent sum, then use a diagonal choice of $\epsilon\downarrow0$. Together with (8) this gives $\delta_1-U_j(B)=o(\log j/j)$ on such a set. These statements concern each fixed coefficient $B$ and upper natural density only.

An explicit baseline bound is $0.877<\delta_1<0.887$. For the lower bound, sum $1/(p d_p)$ over $5\le p\le10^6$ satisfying $(-3)^{d_p}=1\bmod p$ (including nonordinary primes pessimistically). The sum is at most $121221575236/10^{12}$ by rounding each contribution upwards. It can be checked with the sieve and order loop in [the ordinary-run certificate](dyadic-ordinary-prime-runs.md#5-explicit-density-bounds-at-square-depth), keeping a prime exactly when the modular-power test passes. The one-offset tail from that same explicit bound is less than $0.000785$. For the upper bound the five ordinary primes $5,7,11,13,19$ alone have forbidden residue and period pairs
$$
 (17,20),\ (17,21),\ (33,110),\ (46,156),\ (310,342).
$$
Finite enumeration gives $3036170$ surviving classes modulo $3423420$. All these numerical computations only concern the ordinary baseline; none asserts full squarefreeness.

### Weaker common-Wieferich summability for the existence transfer

The single-shift existence transfer at the beginning can use the weaker assumption
$$
 \sum_{p\in\mathcal W}1/r_p<\infty,\qquad r_p=\operatorname{ord}_p(-3/2),
 \tag{9}
$$
in place of its logarithmically weighted hypothesis, if the conclusion about the set of eligible prime shifts is weakened from full relative natural density to full reciprocal-prime density. Here full reciprocal-prime density means the omitted primes have reciprocal sum of size $o(\sum_{j\le X,\ j\ {\rm prime}}1/j)$, and in fact the omitted sufficiently large primes in this argument have convergent reciprocal sum.

Keep the original anchor $n=j+Lm$ and delete $j\mid n$. For a common Wieferich prime let $g_p$ be the order of the coset of $-3/2$ modulo the subgroup generated by $2$ in the units modulo $p^2$. If $g_p=1$ and $j\mid r_p$, then $j\mid d_p=\operatorname{ord}_{p^2}(2)$ and the hit congruence forces $j\mid n$; it does not hit the surviving rows. If $g_p=1$ and $j\nmid r_p$, the same period bound $t_p\ge r_p$ holds. If $g_p>1$, a hit for prime $j$ forces $g_p=j$, and only this one shift can suffer the reduced period $r_p/j$ at this prime. Consequently the one possible excess is bounded by $E_j=j\sum_{p\in\mathcal W,\ g_p=j}1/r_p$, and $\sum_{j\ {\rm prime}}E_j/j<\infty$ under (9). The shifts with $E_j$ exceeding a fixed small constant have convergent reciprocal sum. The prime $p=j$ is still handled separately as before.

Thus one may still choose arbitrarily many fixed good prime shifts with one common $L$ in the original proof. Its distinct-prime counting, and the [effective abc refinement](effective-abc-high-square-witnesses.md#3-weaker-early-hit-hypotheses-for-3), are unchanged. In particular the corresponding finite-liminf support assumption still yields infinitely many fixed shifts with positive upper density of wholly squarefree rows; neither support assumption is proved here.
