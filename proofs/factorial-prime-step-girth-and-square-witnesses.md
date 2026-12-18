# Prime-step girth for actual factorial residues modulo prime powers

*AI-assisted proof note. Unconditional. The finite shift counts below concern many different shifts; they do not establish infinitely many square-divisor hits or infinitely many squarefree values for any fixed shift.*

For a prime \(p\) and an integer \(e\ge2\), the actual factorials \(n!\) for \(1\le n<p\) take
\[
 \gg_e (p/\log p)^{e/(e+1)}
\]
different residues modulo \(p^e\). The same bound holds using only \(p/2-1<n<p\). In particular this gives exponent \(2/3\) at the square modulus. It does not improve a result at modulus \(p\), which is a different question; see [Grebennikov et al.](https://ems.press/journals/rmi/articles/10143992) and [Hu](https://arxiv.org/abs/2608.01781) for that case.

## Proof by prime steps

Take two copies of the set of \(u\) factorial residues in the indicated interval, all units. For each prime \(q\in(p/2,p)\), add the edge from the left residue \((q-1)!\) to the right residue \(q!\). Its label is \(q\), equal to the right endpoint divided by the left modulo \(p^e\). In particular the graph is simple and labels are distinct. If a simple cycle has length \(2j\), alternate its edges into two sets of \(j\) labels. The two products are congruent modulo \(p^e\), because every vertex appears once in each product with the same exponent. If \(j\le e\), both products are positive and less than \(p^e\), so they are equal as integers. Unique prime factorization and distinct edge labels contradict this.

Write \(E\) for the number of edges. There is a nonempty subgraph of minimum degree at least \(E/(2u)\), by repeatedly deleting vertices of smaller degree. In a bipartite graph with no cycles of length at most \(2e\), the nonbacktracking paths of length at most \(e\) from one starting vertex have distinct endpoints: two paths reaching one endpoint would yield a cycle of length at most \(2e\). Consequently \(2u\gg_e (E/u)^e\), with the case \(E/u=O(1)\) immediate as well. The prime number theorem gives \(E\gg p/\log p\), yielding the claimed bound.

## Exact square divisors at physical indices with shifts of polynomial size

There are absolute constants \(C,c_0>0\) such that, for every sufficiently large integer \(H\) and every \(X\ge C H^3/\log H\), at least
\[
                 c_0 X/(H\log H)
\]
**squarefree** positive shifts \(c\le X\) satisfy \(p^2\parallel n!+c\) for some \(2H+2<p<4H\) and \(H\le n<p\). In particular the index need not be kept fixed while sending the shift interval to infinity.

For each prime in that band, retain any chosen subset \(B_p\) of the distinct unit classes \(-n!\bmod p^2\) from \(p/2-1<n<p\). Choose one actual \(n\) per retained class. The proved lower bound and the prime number theorem provide more than enough classes to select a total
\[
 S=\sum_p |B_p|,\qquad H/\log H\le S\le2H/\log H .
\]
Write \(A_p\) for the integers \(c\in[1,X]\) in the selected classes and let \(M=X\sum_p |B_p|/p^2\), so \(M\asymp XS/H^2\). There are \(M+O(S)\) incidences \((c,p)\). Since each retained class has one specified \(n\), exactly one of its \(p\) lifts modulo \(p^3\) violates the exact-depth condition. The total incidences lost by discarding those lifts are \(O(M/H+S)\).

For distinct \(p,r\), ordinary CRT bounds the intersection of the original sets by \((X/(p^2r^2)+1)|B_p||B_r|\), so the total correction for double counting is \(O(MS/H^2+S^2)\). To ensure the shifts themselves are squarefree, first remove incidences \(q^2\mid c\) for primes \(q\le Z=K H\), with \(K\) a large fixed constant. If \(q=p\) no removal occurs because the retained class is a unit. Otherwise CRT bounds the total lost by
\[
 M\sum_q q^{-2}+O(S\pi(Z)).
\]
Here \(\sum_q q^{-2}<3/4\), even with the sum taken over all integers at least two instead of primes, by comparison with the integral after the first term. After forming the union using the pair correction, remove the still-exceptional shifts with \(q^2\mid c\) for a prime \(q>Z\). Their number is at most
\[
 X\sum_{q>Z}q^{-2}\ll X/(Z\log Z)
\]
by the usual prime-count upper bound and partial summation. Choose \(K\) first so the last loss is less than \(M/16\). Then choose the absolute constant \(C\) in the size of \(X\) sufficiently large: \(S^2+S\pi(Z)=O_K(H^2/(\log H)^2)\), while \(M\gg X/(H\log H)\). All errors together fit within the remaining slack. Each retained shift has a physical witness at its assigned \(n\), and \(p/2-1>H\). This proves the count.

The same proof at depth \(e=3\) chooses \(S\asymp H^{3/2}/\log H\) classes modulo \(p^3\) and \(Z=K H^{3/2}\). It gives \(\gg X/(H^{3/2}\log H)\) squarefree shifts carrying an exact cube divisor at such a physical index when \(X\gg H^{9/2}/\log H\). For each fixed \(e\ge4\), put \(\alpha=1+e/(e+1)\) and select \(S\asymp_e (H/\log H)^\alpha\) classes, which the graph bound supplies. With \(Z=K H^{e-\alpha}(\log H)^{\alpha-1}\), the same proof gives \(\gg_e XS/H^e\) squarefree shifts carrying an exact depth-\(e\) witness when \(X\gg_e H^{2e-\alpha}(\log H)^{\alpha-2}\). Indeed the small-square rounding term \(S\pi(Z)\) is covered by this threshold, which for \(e\ge4\) also dominates \(H^e S\) from pair rounding. The large-square estimate gives \(X/(Z\log Z)\ll_e XS/(K H^e)\). 

In these applications one can work with any one fixed arithmetic progression of shifts containing some squarefree integers, by first refining to a class that is nonzero modulo (q^2) for every (q) dividing the original modulus, then excluding those finitely many primes from the sieve; the constants can then depend on that progression.

## Finite all-index sieve and reproducible check

For a prime \(p\), the distinct forbidden residues \(c\bmod p^2\), conditional on \(c\not\equiv0\bmod p^2\), come from two disjoint sets:
- \(u_p\) unit residues \(-n!\bmod p^2\) for \(1\le n<p\);
- \(v_p\) nonzero multiples of \(p\) for \(p\le n<2p\). Wilson's theorem gives \((p+j)!\equiv-p\,j!\pmod{p^2}\) for \(0\le j<p\), so \(v_p\) is the number of distinct \(j!\bmod p\) in this interval.

For \(n\ge 2p\) the factorial is divisible by \(p^2\), so there are no more forbidden classes for squarefree \(c\). By CRT and the squarefree progression density (or Möbius inversion), the proportion of squarefree positive shifts avoiding every checked prime \(p\le B\) is exactly \(\prod_{p\le B}(1-(u_p+v_p)/(p^2-1))\) in natural density relative to the squarefree integers. For exact valuation two, group the factorials in \(1\le n<2p\) by their nonzero residues modulo \(p^2\). A group with one distinct lift modulo \(p^3\) supplies \(p-1\) allowable shifts modulo \(p^3\), and a group with two or more distinct lifts supplies all \(p\). The same product rule uses denominator \(p(p^2-1)\).

The following exact integer check at \(B=30000\) gives the two survival proportions, rounded down at nine decimal places. In particular more than \(99.0618\%\) of squarefree positive shifts have a square witness before \(n=60000\), and more than \(97.9717\%\) have a witness of exact valuation two. These are finite all-index exclusions only. The girth theorem by itself does not make the prime-square local masses have a divergent sum.

~~~python
from math import isqrt

B = 30000
sieve = bytearray(B + 1)
for p in range(2, isqrt(B) + 1):
    if not sieve[p]:
        sieve[p*p:B+1:p] = b'\1' * ((B-p*p)//p+1)
a = b = d = z = 1
for p in range(2, B + 1):
    if sieve[p]:
        continue
    p2, p3 = p*p, p*p*p
    first, multiple = {}, set()
    f = 1
    for n in range(1, 2*p):
        f = (f*n) % p3
        residue = f % p2
        if not residue:
            continue
        if residue not in first:
            first[residue] = f
        elif first[residue] != f:
            multiple.add(residue)
    total = len(first)
    a *= p2-1-total
    b *= p2-1
    d *= p*(p2-1) - ((p-1)*total + len(multiple))
    z *= p*(p2-1)
assert a*10**9//b == 9381595
assert d*10**9//z == 20282781
~~~

## Requiring the shifts themselves to be prime

Unconditionally, use one prime \(p\in(2H+2,4H)\) and the \(\gg(H/\log H)^{2/3}\) different unit classes supplied by the graph. For each selected class and its assigned physical row, choose one allowed unit lift modulo \(p^3\) (only one lift is forbidden). [Linnik's theorem](https://arxiv.org/abs/0906.2749) supplies a prime in each selected lift class below \(C H^{3L}\), for absolute constants \(C,L\). Shifts assigned to different classes are distinct. Thus the existence of polynomially bounded prime shifts with actual exact square witnesses does not require analytic hypotheses beyond the usual unconditional prime results.

A denser count follows from the [independently checked Dedekind ERH](https://math.mit.edu/~drew/erh/). For each fixed \(\delta>0\) and \(X\ge H^{4+\delta}\), there are
\[
         \gg_\delta \frac{X}{H^{1/3}(\log H)^{5/3}\log X}
\]
prime shifts \(c\le X\) with \(p^2\parallel n!+c\) at some \(2H+2<p<4H\) and \(H\le n<p\). Use all primes in the band and keep a set \(B_p\) of at least a constant times \((p/\log p)^{2/3}\) unit classes modulo \(p^2\), one chosen row per class. Write \(S_1=\sum_p |B_p|/\varphi(p^2)\). The progression prime number theorem under ERH gives the expected number \(\operatorname{Li}(X)S_1\) of incidences, with relative error \(o_\delta(1)\): per class the error is \(O(\sqrt X\log^2 X)\), negligible uniformly compared with \(X/(H^2\log X)\) in this range. The one forbidden lift modulo \(p^3\) costs \(O_\delta(X S_1/(H\log X))\) by Brun–Titchmarsh. For \(p\ne r\), the pair intersections are bounded by the same inequality modulo \(p^2r^2\). The logarithms in both applications are \(\gg_\delta\log X\); hence the total pair correction is \(O_\delta(X S_1^2/\log X)\). Since
\[
 H^{-1/3}(\log H)^{-5/3}\ll S_1\ll 1/\log H ,
\]
Bonferroni yields the claim. Once again the shift changes across the count; there is no fixed-shift recurrence conclusion.
