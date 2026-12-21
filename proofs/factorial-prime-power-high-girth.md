# Uniform and short-interval extensions of factorial prime-step girth

*AI-assisted proof note. The results below are unconditional. They concern the number of distinct actual factorial residues (including modulo prime squares) and finite-prime square-obstruction densities for varying shifts. They do not bound the occurrence of an individual prescribed residue strongly enough to resolve fixed-shift squarefree infinitude in Erdős #1102. No priority claim is made.*

The original [prime-step girth note](factorial-prime-step-girth-and-square-witnesses.md) already proved the fixed-depth exponent and the finite square-obstruction sieve. This note makes the graph bound uniform in depth with leading coefficient one at fixed depth, extends it to short intervals using private prime factors without a logarithmic loss, and records an interpolating finite-interval density tradeoff. The original exponent is not a new claim here.

For a prime \(p\) and integer \(e\ge1\), write
\[
 A_{p,e}=\{j!\bmod p^e:0\le j<p\},\qquad m_{p,e}=|A_{p,e}|.
\]
For every fixed \(e\ge2\), as \(p\to\infty\),
\[
                 m_{p,e}\ge (1-o(1))\left(\frac{p}{\log p}\right)^{e/(e+1)}. \tag{1}
\]
In particular, modulo \(p^2\) the lower bound is \((1-o(1))(p/\log p)^{2/3}\). There is also an absolute uniform lower bound
\[
                 m_{p,e}\ge \left(\frac{\pi(p)-1}{2}\right)^{e/(e+1)} \tag{2}
\]
for all \(p\ge5,\ e\ge1\). Here \(\pi(p)\) counts primes at most \(p\). For comparison, in the distinct problem at depth one, [Hu's point-line incidence argument](https://arxiv.org/abs/2608.01781v1) gives \(m_{p,1}\gg p^{8/15}\); (1) at depth one would be weaker.

## 1. High girth from distinct prime labels

More generally, let \(a_j=j!\bmod M\) for \(0\le j\le N\), where \(\gcd(M,N!)=1\) and \(M>N^e\) for some integer \(e\ge1\). All the residues \(a_j\) are units. Let \(A\) be their set of distinct values. Form a simple bipartite graph with two copies of \(A\). For every rational prime \(q\le N\), put an edge from \(a_{q-1}\) in the first copy to \(a_q\) in the second, labelled \(q\). The edges are distinct, since their endpoint ratio is \(q\bmod M\), and \(q\le N<M\).

If a simple cycle has length \(2k\le 2e\), multiply the endpoint-ratio identities on its alternate edges. Cancellation gives
\[
                  \prod_{\text{odd edges}}q\equiv
                  \prod_{\text{even edges}}q\pmod M .
\]
Both products are positive and at most \(N^k<M\), hence equal over the integers. But the two edge sets use disjoint, distinct prime labels, violating unique factorization. Consequently the graph has no cycle of length at most \(2e\).

Write \(m=|A|\), \(E=\pi(N)\). The graph has \(2m\) vertices and average degree \(D=E/m\). By the [Alon–Hoory–Linial irregular Moore bound](https://web.math.princeton.edu/~nalon/PDFS/ahl1.pdf), if \(D\ge2\) then
\[
                        m\ge \sum_{i=0}^{e}(D-1)^i.
\]
This also holds for an acyclic graph whenever the average-degree hypothesis can hold (a finite forest has average degree less than two). In particular \(m\ge(D/2)^e\), so \(m\ge(E/2)^{e/(e+1)}\). If \(D<2\), the same conclusion follows directly from \(m>E/2\) when \(E\ge2\).

For fixed \(e\) and \(E\to\infty\), either \(m/E\) is bounded away from zero along a subsequence, which is much stronger, or \(D\to\infty\). In the latter case \(m\ge(D-1)^e\) yields \(m\ge(1-o(1))E^{e/(e+1)}\). Taking \(N=p-1,\ M=p^e\) proves (1)–(2) by the prime number theorem. At \(e=2\) one can bypass the Moore theorem: absence of four-cycles implies \(\sum_x\binom{\deg x}{2}\le\binom m2\) over the first vertex part. Cauchy–Schwarz gives \(E^2/m-E\le m(m-1)\), thus \(E\le m^{3/2}+O(m)\).

The same argument works for any set of distinct transition labels for which two disjoint equal-cardinality subsets of at most \(e\) elements never have equal integer products. In particular a label with a prime factor private to that label in the selected set suffices.

## 2. Short intervals without a logarithmic loss

Let \(0<\alpha<1\) be fixed, \(u\to\infty\), and \(H\to\infty\) with \(H\le u^\alpha\). Assume \(\gcd(M,(u+H)!)=1\) and \(M>(u+H)^e\). Then
\[
 \left|\{j!\bmod M:u\le j\le u+H\}\right|
 \ge \left(\frac{(1-\alpha-o(1))H}{2}\right)^{e/(e+1)} \tag{3}
\]
uniformly in the positive integer \(e\), and for fixed \(e\) the factor \(1/2\) inside the parentheses can be replaced by \(1-o(1)\).

To see this, take transition labels \(a=u+1,\ldots,u+H\) possessing at least one prime divisor \(q>H\). A prime \(q>H\) cannot divide two different integers in this interval, so it is private to that label. Every alternating product equality on a simple graph cycle is impossible by that prime. The preceding graph argument applies with the number \(J\) of such labels replacing \(E\).

We count \(J\) without a theorem on primes in short intervals. For \(q\le H\),
\[
 v_q\left(\prod_{a=u+1}^{u+H}a\right)
 \le \frac H{q-1}+\left\lfloor\frac{\log(u+H)}{\log q}\right\rfloor
\]
by counting multiples of each prime power. The logarithmic contribution from the primes \(q\le H\) is therefore at most
\[
 H\sum_{q\le H}\frac{\log q}{q-1}+\pi(H)\log(u+H)
 =H\log H+O(H)+\pi(H)\log(u+H).
\]
The full product has logarithm at least \(H\log u\). Each label contributing a larger prime contributes at most \(\log(u+H)\) to the remaining logarithmic mass. Hence
\[
 J\ge\frac{H\log u-H\log H-O(H)}{\log(u+H)}-\pi(H)
       \ge(1-\alpha-o(1))H.
\]
This gives (3). In particular for an interval below \(p\), near \(p\), and of length \(p^\alpha\), the modulus \(p^2\) gives a local bound \(\gg_\alpha H^{2/3}\) with no prime-counting logarithmic loss. One still cannot conclude that any specified value is missing.

## 3. A consequence for fixed finite prime ranges and varying shifts

Let \(N\) be large. Among squarefree positive integers \(c\), the relative natural density of those admitting a row \(j\in[N,3N)\) and prime \(2N<p<3N\) such that \(v_p(j!+c)=2\) is at least
\[
                         \gg N^{-1/3}(\log N)^{-5/3}. \tag{4}
\]
The same assertion holds without restricting \(c\) to be squarefree.

Indeed for every such \(p\), apply the first graph construction to rows \(N\le j<p\) and the prime transition labels \(N<q<p\). There are \(\gg N/\log N\) such labels by the prime number theorem, uniformly in \(p\), and thus at least \(b_p\gg(N/\log N)^{2/3}\) distinct unit classes \(j!\bmod p^2\). For each of these choose one representative row. The class \(c=-j!\bmod p^2\) has \(p\) lifts modulo \(p^3\); exactly \(p-1\) give valuation exactly two at that row. The chosen classes for distinct original residues are disjoint, and all are units. The local density at \(p\), among all integers, is at least \(b_p(p-1)/p^3\). Conditioned on squarefreeness it is at least \(b_p(p-1)/(p^3-p)\), since precisely \(p\) residue classes modulo \(p^3\) are excluded by squarefreeness.

For this finite prime collection the local choices are independent by CRT; for the conditional version, each allowed residue class modulo the product of \(p^3\)'s has the same squarefree density, by the ordinary squarefree sieve at the remaining primes. Write \(\lambda_p\) for the displayed local lower bound. The probability of at least one qualifying row is at least \(1-\prod_p(1-\lambda_p)\ge1-\exp(-\sum_p\lambda_p)\). Summing over the \(\gg N/\log N\) primes in this range proves (4) (and \(\sum_p\lambda_p=O(1/\log N)\)). Taking a fixed number \(R\) of separated ranges at scales \(4^iN\), \(0\le i<R\), gives relative density \(\gg_R N^{-R/3}(\log N)^{-5R/3}\) of squarefree shifts with at least \(R\) distinct rows and distinct exact-square primes in the corresponding ranges. These are finite-range densities: the shifts may vary with \(N\), and no integer shift is shown to have infinitely many bad or good rows.

### Finite shift interval, using the entire guaranteed number of classes

The density lower bound also holds quantitatively without taking a limit in the shift interval first. For large \(N\), let
\[
 A_N\asymp (N/\log N)^{5/3},\qquad
             1\le L\le A_N,
\]
where the small implicit constant in \(A_N\) is chosen so that there are at least \(A_N\) distinct unit classes distributed over the primes \(2N<p<3N\), by Section 1. Select exactly \(L\) of those classes, with one physical row per selected class, and let \(L_p\) be the number at \(p\). There are constants independent of \(N,L,X\) such that whenever
\[
 X\ge C\,N^2\bigl(L+\pi(Z)+1\bigr),\qquad
 Z\log(2Z)\ge C'\frac{N^2}{L},
 \tag{5}
\]
with \(Z\ge2\), at least \(\gg X L/N^2\) squarefree positive shifts \(c\le X\) have valuation exactly two at a selected prime and its row. In particular, taking \(L\asymp(N/\log N)^{5/3}\), \(Z\asymp N^{1/3}(\log N)^{2/3}\) with a sufficiently large constant, gives
\[
 \#\{1\le c\le X:c\text{ squarefree, with an exact-square witness in these rows}\}
 \gg \frac X{N^{1/3}(\log N)^{5/3}},
 \quad X\gg\frac{N^{11/3}}{(\log N)^{5/3}} . \tag{6}
\]
This is the same density scale as (4), now uniformly in a polynomial search interval using only elementary counting.

To prove (5), count class incidences before exact-lift and squarefree tests. Their number is \(M+O(L)\), \(M=X\sum_p L_p/p^2\asymp XL/N^2\). The undesired single lifts modulo \(p^3\) cost \(O(M/N+L)\). For distinct primes the pair intersection correction is at most \(O(ML/N^2+L^2)\) by CRT; at one prime the classes are disjoint. To ensure the shift itself is squarefree, remove the incidences with \(q^2\mid c\) at prime \(q\le Z\). At \(q=p\) the class is a unit; for other \(q\), CRT gives total cost at most \(M\sum_q q^{-2}+O(L\pi(Z))\). The sum is less than \(3/4\) even when expanded to all integers \(q\ge2\). After forming the union, the remaining nonsquarefree shifts with some \(q>Z\) cost \(O(X/(Z\log(2Z)))\). The second condition of (5), with a large constant \(C'\), makes this less than \(M/16\), and the first condition, with large \(C\), makes all rounding costs less than \(M/16\). Also \(L/N^2=o(1)\) throughout the specified range. A positive constant fraction of \(M\) remains, as claimed. Formula (5) interpolates the lower-size/lower-density tradeoff in the earlier note and (6). No fixed \(c\) conclusion is inferred.

The prime-power value-set result is logically separate from upper or lower bounds on the repetitions of factorial residues modulo \(p\) (see the [density-one result](factorial-residues-density-one.md)). It improves the lower count of available square-obstruction classes in a finite modulus but does not give a cross-prime estimate for one fixed target.

## 4. Dickman constants, simultaneously in the interval length

The count of private edges has a sharper coefficient. Fix \(0<a<b<1\) and \(\eta>0\). Take primes \(p\to\infty\), integer starts \(ap\le N\le bp\), and positive integer lengths \(H\le p^{1-\eta}\), so that all rows of the interval lie below \(p\) eventually. Let \(h_{\min}(p)\to\infty\). Put
\[
 D(p,H)=1-\rho\!\left(\frac{\log p}{\log H}\right),\qquad
 U_e(N,H;p)=\#\{n!\bmod p^e:N\le n\le N+H\}
\]
where \(\rho\) is the Dickman–de Bruijn function. For all but \(o(p)\) starts \(N\), the number of transition labels with a private prime greater than \(H\) equals
\[
 [D(p,H)+o(1)]H,
 \qquad h_{\min}(p)\le H\le p^{1-\eta},                              \tag{7}
\]
**simultaneously in \(H\)**. Here the counted labels are precisely those not \(H\)-smooth, in the sense that their greatest prime factor exceeds \(H\); the prime chosen can be any such factor. In particular, at \(H=p^{\alpha+o(1)}\) this gives \(D_\alpha=1-\rho(1/\alpha)\), which strictly exceeds \(1-\alpha\) for fixed \(0<\alpha<1\): for \(u>1\) the identity \(u\rho(u)=\int_{u-1}^{u}\rho(t)\,dt\) has right side strictly below one. The graph argument in §1 therefore gives
\[
 U_e(N,H;p)\ \ge\
 \begin{cases}
   [D(p,H)-o(1)]^{e/(e+1)}H^{e/(e+1)} & \text{for fixed } e,\\[2mm]
   ([D(p,H)-o(1)]H/2)^{e/(e+1)} & \text{uniformly for integers } e\ge1.
 \end{cases}                                                       \tag{8}
\]
Here \(D(p,H)\) is bounded away from zero by the stated upper bound on \(H\). For every fixed \(\varepsilon>0\), the same label asymptotic and both graph bounds hold on **every** such interval in the range \(p^{17/30+\varepsilon}\le H\le p^{1-\eta}\), by [Younis, Theorem 1.1](https://arxiv.org/html/2409.05761v1#Thmtheorem1).

To see the uniform-in-length almost-all assertion, first fix \(t\in(0,1-\eta]\) and a micro-length \(h_0\to\infty\) with \(h_0=o(h_{\min})\). Apply [Matomäki–Radziwiłł, Theorem 1 and Corollary 6](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf) to the multiplicative indicator \(f_t(j)=1_{P^+(j)\le p^t}\) with interval length \(h_0\). The ordinary Dickman asymptotic on fixed dyadic intervals comparable to \(p\) gives long mean \(\rho(1/t)+o(1)\). The theorem's uniformity in the multiplicative function applies here despite the cutoff's dependence on \(p\). In particular
\[
 \sum_{N\asymp p}\left|
      h_0^{-1}\sum_{N<j\le N+h_0}f_t(j)-\rho(1/t)
                      \right|=o(p),                               \tag{9}
\]
where the sum can cover all starts in a fixed larger interval containing the required tilings.

For a nonnegative finite sequence, the number of starts where any forward interval average exceeds \(\delta\) is at most its total sum divided by \(\delta\): greedily take the interval for the earliest still uncovered bad start, skip the starts inside it, and repeat. The chosen intervals are disjoint and cover all bad starts. Apply this separately on the \(h_0\) residue classes of starts to the absolute discrepancies in (9), padded by zeros. Outside \(o(p)\) starts, for any fixed tolerance, every average of consecutive microinterval discrepancies is bounded by that tolerance. Tiling an \(H\)-interval takes care of its full microintervals, with an additional error \(O(h_0/H)\). Thus for each fixed \(t\) the smooth density is \(\rho(1/t)+o(1)\) for almost all starts simultaneously in the allowed \(H\). A finite grid in \(t\), using continuity of \(\rho(1/t)\) on \((0,1-\eta]\) and its limit zero at \(t=0\), lets one sandwich the \(H\)-smooth indicator between the grid cutoffs on either side of \(t=\log H/\log p\). For each fixed tolerance the union of exceptional sets is \(o(p)\); letting the tolerance decrease sufficiently slowly gives (7). For the every-interval assertion apply Younis with \(x=N,h=y=H\); here \(u=\log N/\log H\) ranges over a compact subset of \((1,\infty)\), differs from \(\log p/\log H\) by \(o(1)\), and the Dickman asymptotic is uniform there.

### A common physical interval for all the primes

Fix \(0<a<b<1<\lambda\), \(0<\alpha<1\), \(X\to\infty\), and \(H=\lfloor X^\alpha\rfloor\). For all but \(o(X)\) starts \(aX\le N\le bX\), one common interval \(I=[N,N+H]\) already supplies \((D_\alpha+o(1))H\) private-factor labels. This is the same assertion with scale \(X\) in place of \(p\) and is independent of the modulus. For **each** prime \(X<p\le\lambda X\) these same edges give at least \((D_\alpha^{2/3}-o(1))H^{2/3}\) distinct unit factorial classes modulo \(p^2\) on \(I\), with the error uniform in \(p\). For each of these classes the interval contains a representative row. Hence the relative natural density among squarefree positive integer shifts of admitting at least one exact depth-two witness in this one physical interval, with \(X<p\le\lambda X\), is at least
\[
 \left(D_\alpha^{2/3}(1-\lambda^{-1})-o(1)\right)
       \frac{H^{2/3}}{X\log X}.                                    \tag{10}
\]
Indeed, each selected residue contributes conditional mass \((p-1)/(p^3-p)=1/[p(p+1)]\) for the exact lift, and the conditions are independent over this finite prime set by the same CRT argument as in §3. Apply the prime number theorem to the sum of \(1/[p(p+1)]\). This is still a varying-shift finite-range result and gives no estimate of the unrestricted owners of a fixed translate.

The same finite-CRT consequence holds at every fixed exact depth \(e\ge2\). A chosen unit class modulo \(p^e\) gives \(p-1\) exact lifts modulo \(p^{e+1}\) out of \(p^{e+1}-p^{e-1}\) squarefree-admissible classes. The resulting lower bound for the relative density is
\[
 \left(D_\alpha^{e/(e+1)}\,\frac{1-\lambda^{1-e}}{e-1}-o(1)\right)
 \frac{H^{e/(e+1)}}{X^{e-1}\log X}.
\]
