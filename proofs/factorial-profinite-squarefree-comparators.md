# Opposite squarefreeness outcomes with the same factorial first digits

Work in the profinite integers \(\widehat{\mathbb Z}=\prod_p\mathbb Z_p\). Let \(U\) have components \(U_p\in1+p\mathbb Z_p\), and put \(F_n=Un!\). Every such sequence satisfies the exact factorial recurrence and
\[
 F_n\equiv n!\pmod p\quad\text{for every prime }p,\qquad
 F_n\equiv n!\pmod{p^2}\quad\text{if }p\le n.
\]
Call \(F_n+c\) squarefree if none of its local components is divisible by the corresponding \(p^2\). The normalization \(F_0=1\), which would force the true factorials, is **not** imposed.

There are two opposite outcomes even under these constraints:

1. For independent Haar-uniform \(U_p\) in \(1+p\mathbb Z_p\), with probability one each fixed nonzero squarefree shift \(c\) has only \(O_c(X^{2/3})\) square-witness incidences on the first \(X\) rows with \(p>n\). In particular, a density-one set of its rows is squarefree. Nevertheless each of \(c=\pm1\) has infinitely many nonsquarefree rows, eventually with an exact depth-two witness at those endpoint primes.
2. There is a single deterministic choice of \(U\) for which **every fixed nonzero integer shift** has a prime-square witness \(p>n\) of exact valuation two on a density-one set of rows. This holds simultaneously for all shifts in a slowly growing active menu on one common density-one set.

This is a comparison theorem, not a claim about actual squarefreeness of \(n!+c\). The two choices preserve all of the actual first-digit prime factor data, including the incidences at arbitrarily large primes.

## 1. A bound on weighted actual ordinary incidences

Fix \(c\ne0\) and a large block \([N,2N)\). At \(p>N\) let \(I_p\) consist of rows in the block with \(n<p\) and \(p\mid n!+c\). Write \(m_p=|I_p|\). For any consecutive pair \(n,n+h\) in \(I_p\), the prime divides
\[
 P_h(n)-1,\qquad P_h(n)=\prod_{j=1}^{h}(n+j).
\]
Indeed both endpoint factorials are the same nonzero residue modulo \(p\).

On a dyadic shell \(P\le p<2P\), with \(N\le P\le N^2\), charge a row with outgoing gap \(h\le H\) to its pair \((n,h)\). Distinct primes charged to this pair divide \(P_h(n)-1\) and have total reciprocal weight \(O(h\log N/(P\log P))\). All other rows, including the last row for each prime, number at most \(1+N/H\) per prime. Hence the total shell weight is
\[
 \sum_{p\sim P}\frac{m_p}{p}
 \ll \frac{NH^2\log N}{P\log P}
       + \frac{1+N/H}{\log P}.
\]
Here the reciprocal sum of primes on one shell is \(O(1/\log P)\). Choose \(H\asymp(P/\log N)^{1/3}\). The main term is \(O(N(\log N/P)^{1/3}/\log P)\). For \(p>N^2\), use \(\sum_p m_p\log p\le\sum_{N\le n<2N}\log|n!+c|=O(N^2\log N)\), giving \(O(1)\) for the reciprocal-weight tail. Thus
\[
                 \sum_{p>N}m_p/p\ll (N/\log N)^{2/3}.
\tag{1}
\]
Individually \(m_p\ll N^{2/3}\). For \(H=\lfloor N^{1/3}\rfloor\), at each fixed \(h\le H\) a short gap starts at one of at most \(h\) roots of the monic polynomial \(P_h(T)-1\bmod p\). The starting rows are distinct residues; long gaps and the last row contribute only \(1+N/H\).

## 2. Uniform second digits

Write \(U_p\equiv1+pA_p\bmod p^2\). At an ordinary incidence the exact criterion for a square is
\[
         A_p=a_{n,p,c}:=c^{-1}(n!+c)/p\bmod p.
\]
Thus the expected number in a block is (1), even though all rows at one prime share the same \(A_p\). The random counts \(Z_p\) at distinct primes are independent, bounded by \(M=C N^{2/3}\) for an absolute \(C\). For \(Y=\sum_p Z_p/M\) and \(\mu=\mathbb EY\), convexity gives \(\mathbb E e^{sY}\le \exp((e^s-1)\mu)\). Since \(\mu\ll(\log N)^{-2/3}\), for fixed \(K>3/2\) the probability of \(Y\ge K\) is at most \((e\mu/K)^K\) when \(N\) is large (or zero if \(\mu=0\)). It is summable over \(N=2^j\), proving the claimed almost-sure bound by Borel–Cantelli and a geometric summation. Cubes at ordinary incidences have probability \(1/p^2\), so (1) bounds their expected number in a block by \(O(N^{-1}(N/\log N)^{2/3})\). The dyadic sums converge. A fixed squarefree shift has no witness at \(p\le n\) on sufficiently late rows, since \(p\mid c\) then implies \(p^2\mid n!\). The results apply simultaneously to all fixed squarefree shifts by a countable intersection.

Wilson gives the ordinary incidences at \(n=p-1,c=1\) and \(n=p-2,c=-1\). Each endpoint gives a square with probability \(1/p\), independently over primes; the reciprocal prime sum diverges. The cube bound shows there are infinitely many exact depth-two endpoints for each sign. More generally, infinitely many primes give a square for a fixed shift almost surely exactly when \(\sum_p\nu_{p,c}/p\) diverges, where \(\nu_{p,c}\) counts distinct atoms \(a_{n,p,c}\) over \(2\le n<p\) with \(p\nmid c\) and \(p\mid n!+c\).

## 3. One assignment forcing square divisibility for almost every row

Use the [simultaneous factorial prime matching theorem](sublinear-factorial-shift-largest-primes.md#one-matching-for-several-shifts-at-each-row), which is based on the Taylor-order method of the [factorial prime divisor preprint](https://hexagonmath.org/2612.01395v1). For a fixed finite menu, in the first \(N\) rows all but \(o(N)\) labelled pairs \((n,c)\) can be matched to distinct primes \(p>N\) with \(p\mid n!+c\).

Here is how to pass from those finite statements to one assignment. Enumerate the nonzero integer shifts. At row \(n\), include the first \(r(n)\) shifts, with \(r(n)\) nondecreasing and tending to infinity sufficiently slowly. Indeed, for each fixed \(j\) choose a threshold \(N_j\) such that the full menu of \(j\) shifts has matching deficiency at most \(N/j\) for every \(N\ge N_j\). Choose the thresholds strictly increasing with \(N_j\ge j^4\) and large enough that each included pair has \(|c|<n\) and \(n!+c>1\), and let \(r(n)\) increase by one at these thresholds. The pairs included through \(N\) are a subset of the first \(r(N)\) shifts through \(N\), so their total matching deficiency remains \(o(N)\) by restricting any matching of that full block. We may use any prime \(p>n\) dividing \(n!+c\) as a neighbor; the finite bound only used \(p>N\).

Process these pairs in row order. Retain a pair if it and all previously retained pairs can be matched. Matchable subsets in a finite prefix are the independent sets of a transversal matroid: augmenting along an alternating path between two matchings proves that a smaller matchable set can be extended by a member of a larger one. Thus in every prefix the retained set has maximum cardinality, and only \(o(N)\) pairs in the first \(N\) rows are rejected. Each pair has finitely many available prime neighbors. The tree of matchings of initial segments of retained pairs is finitely branching with a vertex at every depth, and König's lemma gives a single matching on the infinite retained set.

At each matched prime \(p\) take \(A_p=a_{n,p,c}\) for its unique assigned pair, and lift to a unit \(U_p\in1+p\mathbb Z_p\). No conflict is possible. Every retained pair now has a prime-square witness. A row on which any active pair is rejected uses at least one of the \(o(N)\) rejections; hence outside a common density-zero set every active pair is retained.

We may choose the third digit to avoid all cubes at active pairs with \(n<p\) as soon as \(p\) is large. There are at most \(p^{1/4}\) shifts active below \(p\), and for each shift there are \(O(p^{2/3})\) ordinary incidences on \(n<p\), by the same short-gap polynomial argument with interval length \(p\). Given the fixed second digit, each ordinary incidence either cannot lift to a cube or forbids just one third digit because \(n!\) is a unit. This excludes only \(O(p^{11/12})<p\) third digits in total. A remaining choice leaves all the forced square witnesses at exact depth two for sufficiently late rows.

## The true factorial phase

For the actual factorial, \(A_p=0\) at every prime. If \(m_{p,N}(0)\) counts occurrences of this atom in \(I_p\), the remaining problem is to bound its aggregate anchored excess over the model mean \(m_p/p\). For example, a bound
\[
 \sum_{p\sim P}m_{p,N}(0)
       \ll P^\delta\sum_{p\sim P}m_p/p
       \quad\text{uniformly in each shell, for some }0\le\delta<1/3,
\]
would already give \(o(N)\) actual incidences. For \(P\le N^2\) sum the shell estimate above, giving \(O(N^{2/3+\delta}/(\log N)^{2/3}+N^{2\delta}\log N)\). For \(p>N^2\) the factorial size bound gives \(O(N^{2\delta})\) after weighting by \(p^{\delta-1}\). This is only a sufficient condition, not a bound established for the true phase. The opposite constructions demonstrate why first digits and the recurrence alone cannot give such a bound without using the normalization at prime-square depth.

*AI-assisted proof note. Compare the [nearby integer constructions](factorial-close-squarefreeness-comparators.md), which impose a different collection of constraints.*


## 4. Opposite eventual behavior, deterministically

There is also a single deterministic $U$ for which **every fixed $j$-free shift is eventually $j$-free**, simultaneously for all $j\ge2$. For one prime $p$, a nonzero ordinary residue class of $n!$ on $0\le n<p$ has at most $(3/2+o(1))p^{2/3}$ occurrences. Sort the hit indices. Short successive gaps $h\le H$ each come from a root of the degree-$h$ monic polynomial $\prod_{i=1}^h(T+i)-1\bmod p$, so their number is at most $H(H+1)/2$. The long gaps number at most $p/H$. Take $H=\lfloor p^{1/3}\rfloor$.

For each ordinary hit for a shift $0<|c|\le p^{1/3}/4$, one second digit $U_p\equiv1+p\lambda_p\bmod p^2$ is forbidden. The union from this menu has size at most $(3/4+o(1))p<p$, so choose an admissible digit, independently for each sufficiently large prime. For any fixed $c$ and sufficiently large $n$, all $p>n$ then avoid $p^2$. For $p\le n$, divisibility of $F_n+c$ by $p$ implies $p\mid c$; eventually $p^j\mid n!$ for each such $p$, so a $j$-free $c$ cannot yield a $p^j$ hit. Higher digits may be arbitrary.

Conversely one can choose a single $U$ for which **no fixed nonzero shift is eventually $j$-free**, for any $j\ge2$, even without the density-one matching theorem above. Enumerate every pair $(c,j)$ infinitely often. At each visit take $n$ beyond all previously selected primes and large enough that the prime factors of $|c|$ occur in $n!+c$ to exactly their valuations in $c$. The positive integer $(n!+c)/|c|>1$ is then coprime to all primes at most $n$. Choose a new prime divisor $p>n$ and prescribe $U_p\equiv-c/(n!)\bmod p^j$. Its first digit is still one. Choose the next digit so that the valuation is exactly $j$. This preserves the recurrence and all first digits and guarantees infinitely many such hits for every $(c,j)$. In both constructions all phases at any preassigned finite set of primes can be left equal to the actual phases.

## 5. Genuine integers with prescribed small-prime digits and arbitrary compatible squarefree statuses

Fix $J\ge2$ and $\eta>0$. There exist constants $\alpha,\kappa>0$ such that for every sufficiently large $n$ the following holds. Set $x=n!$, $P=\alpha n\log n$, and specify a squarefree/nonsquarefree status for every shift $0<|c|\le\kappa n$, subject only to this rule: a shift that already has a square divisor $p^2$ with $p\le P$ in the actual $n!+c$ must be declared nonsquarefree. Every such pattern is realized by a genuine integer $A$ satisfying
$$
x < A \le x+O(x^{1/2+\eta}),\qquad
A\equiv n!\pmod{p^J}\quad(p\le P).
$$
In particular all these integers have the **actual**, not merely modeled, prime-power digits through the prescribed range. Applying the construction at consecutive $n$ also preserves the recurrence modulo all the overlapping moduli $p^J$. It does not show anything about the squarefree outcomes for the actual integers after that range.

Take $0<\eta<1/2$ without loss of generality, and choose $\alpha$ sufficiently small that $\prod_{p\le P}p^J\le x^{\eta/4}$. For every declared nonsquarefree label not already settled, assign a distinct prime in $(P,2P]$ and impose $A\equiv-c\bmod p^2$ there. The prime number theorem supplies enough primes if $\kappa$ is small in terms of $\alpha$. These constraints do not force any declared squarefree shift bad at those primes: the shifts differ by a nonzero integer of absolute value at most $2\kappa n<p^2$. The extra modulus costs at most $\exp(O(\kappa n\log n))\le x^{\eta/4}$ by decreasing $\kappa$. Let $M$ be the total coprime product modulus. In the interval of length $L=x^{1/2+\eta}$ there are $L/M+O(1)$ candidates for the required CRT residue.

For each declared squarefree shift and unassigned prime $p>P$, at most $L/(M p^2)+1$ candidates fail the $p^2$ test. Only $p=O(\sqrt x)$ need testing. The total number discarded is therefore at most
$$
O\!\left(n\frac{L}{MP}+n\sqrt x\right)=o(L/M),
$$
since $M\le x^{\eta/2}$ and $n/P\to0$. The remaining candidates realize the whole pattern.

## Completely multiplicative comparators changing just one base prime

The opposite behaviors are possible even when the modification comes from a completely multiplicative map on the integers that fixes **every integer coprime to one prescribed prime** \(\ell\) exactly. Namely, for a profinite unit \(U=(U_p)_p\), with \(U_p\in1+p\mathbb Z_p\), define
\[
 \rho(k)=k\,U^{v_\ell(k)},\qquad F_n=\rho(n!).
\]
This map preserves every first prime digit of every integer, preserves all prime valuations of \(n!\), and satisfies \(F_n\equiv n!\bmod p^j\) whenever \(v_p(n!)\ge j-1\). In particular the actual second digits at all \(n\ge p\) are preserved. Choosing \(\ell\) arbitrarily large also fixes the initial factorials \(n<\ell\) exactly. The recurrence for this comparator is \(F_{n+1}=\rho(n+1)F_n\), rather than the unmodified multiplier \(n+1\); the unmodified recurrence with \(F_0=1\) would leave no freedom.

At an ordinary incidence with \(p>n\ge\ell\), we have \(1\le d=v_\ell(n!)<p\). Writing \(U_p=1+p\lambda_p\bmod p^2\) shows that \(F_n+c\equiv0\bmod p^2\) forbids or prescribes just one value of \(\lambda_p\), since the changing term is \(p d n!\lambda_p\) with \(dn!\) a unit modulo \(p\). The short-gap bound from Section 4 therefore permits one deterministic choice of \(U\) avoiding every active fixed shift of size below a sufficiently small constant times \(p^{1/3}\) at each large prime. Exactly as there, for this choice every fixed \(j\)-free shift is eventually \(j\)-free, simultaneously for all \(j\ge2\).

For the opposite choice use the distinct-prime matching of Section 3, ignoring the finitely many initial rows below \(\ell\). For each matched labelled pair \((n,c)\), prescribe in advance any exact depth \(j(n,c)\ge2\). At its assigned \(p>n\) choose
\[
 U_p^{\,v_\ell(n!)}\equiv -c/(n!) \pmod {p^{j(n,c)}} .
\]
This is possible because the target is 1 modulo \(p\), and raising to an exponent prime to \(p\) is an automorphism of the principal units at each finite depth. Of its possible next digits exactly one would raise the depth past \(j(n,c)\); choose any other. The matched primes are distinct, so these prescriptions coexist, yielding all the assigned exact depths on the common density-one set of retained rows for the growing menu. In both constructions only the image of the single prime \(\ell\) is modified. The comparison still concerns profinite lifts, not the true factorials.

## Opposite outcomes even with the exact midpoint and Wilson values pinned

There are also two completely multiplicative profinite comparators preserving the **full** local values of both \(((p-1)/2)!\) and \((p-1)!\) at every odd prime \(p\), not merely their first digits or their square tests. In both comparators all the actual first digits are preserved. In the first, for every fixed nonzero \(c\), sufficiently late rows have no square witness in the range \(p>6n\). In the second, every fixed nonzero integer \(c\) has infinitely many witnesses in that same range, and the assigned local translate can even be made zero in \(\mathbb Z_p\). Nothing here identifies the true factorial outcome in that range.

For each odd prime \(p\), let \(r=(p-1)/2\). Deform each prime \(\ell<p\) in the \(p\)-coordinate to \(\ell\exp(p t_{\ell})\), with \(t_\ell\in\mathbb Z_p\), and leave the other primes unchanged in that coordinate. The logarithm of the factorial's correcting unit divided by \(p\) is the linear form
\[
 L_n(t)=\sum_{\ell<p}v_\ell(n!)\,t_\ell .
\]
Impose \(L_r=L_{p-1}=0\) exactly; the midpoint and Wilson factorials are then pinned at all depths. For every \(2\le n<p/6\), the three rows \(L_n,L_r,L_{p-1}\) are independent even modulo \(p\). Indeed choose \(\ell_1=2\), a prime \(n<\ell_2<2n\le r\), and a prime \(r<\ell_3<2r=p-1\), using Bertrand's theorem in the nontrivial ranges. Their valuation matrix is triangular with diagonal entries in \([1,p-1]\). It follows that the pinned subspace surjects modulo \(p\) onto all values of \(L_n\bmod p\). The two constraints themselves have a unit minor, so every mod-\(p\) solution of the pinning equations lifts to an exact solution over \(\mathbb Z_p\).

For avoidance, for each ordinary contact in \(2\le n<p/6\) and \(|c|\le p^{1/3}/10\), the inappropriate second digit is a single affine hyperplane in the pinned mod-\(p\) space. By the short-gap estimate the entire menu furnishes fewer than \(p\) hyperplanes for large \(p\). Each excludes only a fraction \(1/p\) of that space, so one can avoid them all and lift while retaining the pins. Choosing these coordinates simultaneously gives the asserted lack of high witnesses for every eventually included fixed \(c\).

For recurrence, [Li Lai's largest-factor theorem](https://arxiv.org/abs/2103.14894) gives infinitely many \(n\) with a prime \(p>6n\) dividing \(n!+c\), for each fixed nonzero \(c\). Enumerate each shift infinitely often and take the next \(n\) larger than every previously chosen prime, ensuring distinct new \(p\)'s. At this \(p\), solve the three linear equations
\[
 L_r=L_{p-1}=0,\qquad
 L_n=p^{-1}\log(-c/n!).
\]
The logarithm is defined since the tame contact makes its argument a principal unit. The triangular minor is invertible over \(\mathbb Z_p\), so this gives the exact prescribed value at \(n!\) and retains both pins. The product of these local constructions defines one completely multiplicative map into \(\widehat{\mathbb Z}\). Like the earlier comparator it preserves true second digits for every \(n\ge p\), because the correcting unit is \(1\bmod p\) and \(p\mid n!\) then. These constructions isolate the need for more than canonical digit data when reasoning about far-interior witnesses.
