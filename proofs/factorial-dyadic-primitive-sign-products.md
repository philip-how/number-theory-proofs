# Dense two-sided dyadic exclusion windows and primitive factorial sign products

*AI-assisted proof note for [Erdős #1102](https://www.erdosproblems.com/1102). All exclusions are unconditional and concern the selected prime. They do not prove squarefree infinitude for a fixed factorial shift.*

Let \(p\equiv5\bmod8\) be prime, put \(\chi=(\cdot/p)\), \(h=(p-1)/2\), and let \(L\) be an admissible exponent in [Linnik's theorem](https://arxiv.org/abs/0906.2749). The quadratic character satisfies \(\chi(-1)=1,\ \chi(2)=-1\) and \(h/2\) is odd.

For \(0<x<1\), define
\[
 n_x=\lfloor px\rfloor,\quad t(x)=\chi(n_x!),\quad
 S(x)=\sum_{1\le j<px}\chi(j).
\]
Below, fractions with denominator coprime to \(p\) are nonintegral after multiplication by \(p\). Wilson reflection gives \(t(1-x)=t(x)\), and \(S(1-x)=-S(x)\). The factorial sign is \(t(x)=(-1)^{(n_x-S(x))/2}\).

## 1. Many complete windows for the unit shifts, on growing dyadic grids

Fix \(0<\delta<1\) and \(0<\kappa<1/L\). Choose an even integer \(D\) with \(E=2^D\asymp(\log X)^\delta\), and put \(H=\lfloor\kappa\log X/E\rfloor\). For all sufficiently large \(X\), there are at least \(X^{\kappa+o(1)}\) distinct primes \(p\le X\) for which:

* At least \((2/15-o(1))E\) distinct reduced dyadic anchors with even denominator exponent have an entire radius-\(H\) window rejecting \(p\mid n!+1\) and \(p\mid n!-1\).
* The other screened dyadic grids, those with odd denominator exponent, reject both targets at alternate offsets. They have \((E-1)/3\) distinct anchors.
* Together these supply at least \((3\kappa/5-o(1))\log X\) distinct physical rows rejecting the selected prime for both unit shifts. In fact, **using longer windows at the smaller denominators with the very same prime prescription**, the number is at least \((7\delta\kappa/(20\log2)-o(1))\log X\log\log X\).

In particular, the complete-window count is proportional to the largest denominator, not merely the number of its prime factors or doubling orbits. The same statements hold simultaneously for any fixed shifts \(\pm c\) with even \(v_2(|c|)\): the prescriptions below make each such \(c\) a quadratic residue for sufficiently large \(X\).

### The two-step sign rule

For a lower anchor \(x\in(0,1/2)\), its two lower children are \(x/2,(1-x)/2\). They are the two folded preimages under doubling. The dilation identity
\[
 S(x/2)+S((1+x)/2)=\chi(2)S(x)
\]
follows by splitting the inverse image of \((0,x)\) under multiplication by \(2\) modulo \(p\); \(S(1/2)=0\). The two **unfolded** floors sum to \(n_x+h\). Folding the upper preimage replaces its floor by \(p-1-n\), preserving its parity and factorial sign. Thus if \(u(x)=t(x)(-1)^{n_x}\), the children satisfy
\[
                       t_1t_2=-u(x),\qquad u_1u_2=-t(x).
\tag{1}
\]
Indeed the first follows by comparing the factorial-sign exponent \((n_x+h-\chi(2)S(x))/2\) to the parent's exponent; the second uses the parity of the combined child floors, equal to \(n_x\pmod2\).

If a parent has \(t=+1\), then \(u_1u_2=-1\). At least one child has \(u=+1\), and that child's two children have opposite \(t\)-signs. Hence a positive parent forces at least one negative grandchild. A negative parent already supplies a negative sign. The folding map is injective in this counting: every lower primitive anchor at denominator \(2^{d+1}m\) has exactly one lower primitive parent at \(2^dm\) (double it and reflect if required), for odd \(m\) and \(d\ge2\). Therefore, across the two grids \(2^dm\) and \(2^{d+2}m\), there are at least \(\varphi(2^dm)/2\) negative lower signs, and at least \(\varphi(2^dm)\) negative signs including upper reflections.

### From signs to full physical windows

Prescribe \(\chi(r)=+1\) for every odd prime \(r\le EH\). At a reduced anchor \(a/e\), \(e=2^d\mid E\), set \(r_a=ap\bmod e\), so
\[
 n_{a/e}+i\equiv(ei-r_a)/e\bmod p.
\]
For the forward steps \(1\le i\le H\) and backward removed factors \(0\ge i\ge-H+1\), the numerator has odd absolute value at most \(eH-1\). Its character is \(+1\) by the prescription (including negative numerators, since \(\chi(-1)=1\)). The step has character \((-1)^d\). Thus even exponent grids preserve the factorial sign throughout their two-sided windows, and odd ones alternate. A negative factorial sign rejects both \(\pm1\).

Use (1) on the disjoint pairs of even exponents \(d=D-2-4j,\ d+2\), with \(d\ge2\). The number of fully rejected windows is at least
\[
 \sum_{j:\,D-2-4j\ge2}\varphi(2^{D-2-4j})
   =\left(\frac2{15}-o(1)\right)E.
\]
At odd exponents \(1,3,\ldots,D-1\), including the single midpoint anchor of denominator 2, the count of reduced anchors is \((E-1)/3\), each with at least \(H\) rejecting offsets. All these reduced fractions lie on the common \(1/E\) grid, so the windows are disjoint and physical once \(p>2E(H+1)\). Summing the two contributions proves the row count.

The prime prescription is compatible with the fixed reduced class \(5\bmod8\) by quadratic reciprocity and CRT. If \(R\) is the product of the odd primes through \(EH\), then by PNT \(\log(8R)=(\kappa+o(1))\log X\). The number of allowed reduced classes is \(\prod_{r\mid R}(r-1)/2=X^{\kappa+o(1)}\). Linnik separately in each class supplies a distinct prime \(p\le X\) because \(\kappa L<1\). Remove \(O(E(H+1))\) small primes; this is negligible. This proves the stated population without assuming equidistribution in these polynomial-size moduli.


### Sharper row count by adapting the radius

Write \(M=EH=(\kappa+o(1))\log X\). With exactly the same modulus and sign prescription use radius \(H_d=\lfloor M/2^d\rfloor\) at denominator \(2^d\). Every step numerator still has magnitude at most \(M\). Discarding primes \(p\le 2E(H_1+1)\) suffices for all windows to be physical and disjoint; only \(O((\log X)^{1+\delta})\) primes are lost.

Let \(f_d\) be the fraction of negative signs among the \(2^{d-2}\) lower primitive anchors at even depth \(d\ge2\). Rule (1) gives \(f_d+4f_{d+2}\ge1\), so, summing over the \(D/2-1\) overlapping pairs, \(\sum_{d\ {\rm even}}f_d\ge(D/2-1)/5\). At depth \(d\), all these negative anchors and their reflections reject throughout their windows, a contribution at least \(Mf_d-O(2^d)\). Summing, the even grids therefore give at least \(DM/10-O(M+E)\) rows. At each odd depth all \(2^{d-1}\) anchors alternate, giving at least \(M/2-O(2^d)\) rows at that depth. The odd depths give \(DM/4-O(E)\) rows. Thus there are at least
\[
               (7D/20-O(1))M-O(E)
\]
distinct rejected rows. Since \(D=(\delta/\log 2+o(1))\log\log X\), this proves the claimed stronger count. One can even take \(E\asymp\log X/\log\log X\) (rounding to a power of four), so \(H\to\infty\), \(D\sim\log\log X/\log2\), and the coefficient becomes \(7\kappa/(20\log2)\). The population argument is unchanged, with only a polylogarithmic number of small primes discarded.

## 2. A complete product law at all dyadic depths

For odd \(m>1\) coprime to \(p\), let \(P_d(m)\) be the product of the signs at all reduced lower anchors of denominator \(2^d m\), for \(d\ge1\). Then
\[
 P_1(m)=
 \begin{cases}\chi(q)(-1/q),&m=q^s,\ q\text{ odd prime},\\1,&m\text{ has at least two prime factors},\end{cases}
\tag{2}
\]
where \((-1/q)\) is the Legendre symbol. At every higher dyadic depth,
\[
 P_d(m)=
 \begin{cases}\chi(q),&m=q^s,\ d\ge2,\\1,&m\text{ has at least two prime factors},\ d\ge2.\end{cases}
\tag{3}
\]

Here is a direct proof of the starting law. For \(k=(m-1)/2\), include all odd \(a<m\), even if nonreduced, and denote the lower product by \(T(m)\). For \(b=1,\ldots,h\) the exponent of \(\chi(b)\) is \(k-k_b\), where \(k_b=\lfloor mb/p+1/2\rfloor\). The folded residues \(z_b=|mb-pk_b|\) permute \(1,\ldots,h\), since \(p\nmid m\); further
\[
 k_b\equiv b+z_b\pmod2,\qquad \chi(b)=\chi(m)\chi(z_b).
\]
As \(h\equiv2\bmod4\), \(\sum z_b=h(h+1)/2\) is odd. Hence
\[
 \prod_b\chi(b)^{k_b}
 =\chi(m)^{\sum z_b}\left(\prod_b\chi(b)^b\right)
                              \left(\prod_z\chi(z)^z\right)=\chi(m).
\]
Wilson reflection of the half factorial or the doubling identity gives \(\chi(h!)=-1\) for \(p\equiv5\bmod8\) (equivalently its sign is \((-1)^{h/2}\) since \(S(1/2)=0\)). Thus \(T(m)=(-1)^k\chi(m)=\chi(m)(-1/m)\). Reducing the odd numerators decomposes \(T(m)=\prod_{d\mid m,d>1}P_1(d)\). The function \(T\) is completely multiplicative, so inversion yields (2).

Let \(A_d(m)\) be the sum of the floors over the **primitive** lower anchors at denominator \(2^dm\). At depth \(1\), the sum over all odd lower numerators is \(kh-\sum_b k_b\), even by the permutation and parity identity above. After reduction by divisors of \(m\), each \(A_1(m)\) is even. The child-pair rule implies that a group of \(J\) parents and combined floor sum \(A\) changes its product by \((-1)^{J+A}\); its doubled group has combined floor parity \(A\pmod2\). For depth \(1\) the parent count is \(J=\varphi(m)/2\). Hence \(P_2(m)=(-1)^{\varphi(m)/2}P_1(m)\). For a prime power \(q^s\), this extra sign is \((-1/q)\), and for multiple distinct primes it is \(+1\). After the first doubling the count is even and floor sum even, so all further lifts preserve the product. This proves (3), as well as the persistence of any negative product of an even-size subgroup having even floor sum.

### Growing rectangular families

Fix an odd prime \(q\), and prescribe \(p\equiv5\bmod8,\ \chi(q)=-1\). For integers \(D\ge2,\ K\ge1\), simultaneously screen the grids \(e=2^dq^s\), \(2\le d\le D,\ 1\le s\le K\), using \(\chi(r)=+1\) for all odd primes \(r\ne q\) through \(EH\), now \(E=2^D q^K\). Every reduced step numerator is odd and coprime to \(q\). By (3), every lower grid product is negative, and its number of signs is even. Both signs therefore occur. Whenever \(d+s\) is even the denominator character is \(+1\), so at least two complete reflected windows reject both signs of **any** fixed unit shift. For the other grids the signs alternate, so every anchor rejects at least \(H\) offsets. All windows are distinct when \(p>2E(H+1)\).

Write \(B=\#\{(d,s):2\le d\le D,\ 1\le s\le K,\ d+s\text{ even}\}\). This yields at least \(2B\) complete rejecting windows and at least
\[
 2B(2H+1)+H\sum_{d+s\ {\rm odd}}\varphi(2^dq^s)
\]
distinct rejected rows per selected prime. In particular one gets complete windows for every odd-prime-power level, using denominator \(4q^s\) at even \(s\) and \(8q^s\) at odd \(s\), with no restriction on \(q\bmod4\) or the shift character. With \(E\le(\log X)^{1-\delta}\), the same CRT/Linnik proof yields \(X^{\kappa+o(1)}\) primes for \(H=\lfloor\kappa\log X/E\rfloor\); the base modulus \(8q\) and its omitted prime factor have negligible cost. The parameters \(D,K\) can both grow proportionally to \(\log\log X\) for fixed \(q\).

## 3. Orbit products and their persistence

The following refinement counts negative subgroups at individual odd-denominator levels rather than just one sign product. For odd \(m>1\), put \(J=\{1\le j<m/2:(j,m)=1\}\), and \(a(j)=j\) for odd \(j\), \(a(j)=m-j\) for even \(j\). The map \(k(j)=(m-a(j))/2\) permutes \(J\), acting as multiplication by \(2^{-1}\) modulo sign. For an orbit \(O\), write \(B_j=S(j/m)\), \(F_a=S(a/(2m))\), \(t_j=\lfloor jp/m\rfloor\). Doubling and reflection give
\[
 F_{a(j)}=B_{k(j)}-(-1)^{j+1}B_j,\qquad
 \sum_{j\in O}F_{a(j)}=2\sum_{j\in O,\ j\ {\rm even}}B_j.
\]
If \(A_O=\sum_{j\in O}\lfloor a(j)p/(2m)\rfloor\), its sign product is \((-1)^{A_O/2-\sum_{j\in O,\ j\ {\rm even}} t_j}\); in particular \(A_O\) is even. This parity formula is valid for every fixed prime class modulo \(8m\).

An equivalent formula makes all-orbit constructions easier. Writing \(N_e,N_o\) for the even/odd counts inside \(O\), the identity \(a(j)=m-2k(j)\) gives \(\lfloor a(j)p/(2m)\rfloor=h+t_{k(j)}-\lfloor2k(j)p/m\rfloor\). The inverse permutation is signed doubling; an even destination gives \(\lfloor 2jp/m\rfloor=t_{k^{-1}(j)}\), an odd destination gives \(p-1-t_{k^{-1}(j)}\). Sum over the orbit to get
\[
 A_O=h(N_e-N_o)+2\sum_{j\in O,\ j\ {\rm odd}}t_j,\qquad
 \prod_{j\in O}t(a(j)/(2m))
     =(-1)^{|O|+\sum_{j\in O}t_j}.
\tag{4}
\]
If \(p\equiv2\bmod m\), signed multiplication by \(p\) permutes each orbit. Since \(p,m\) are odd, \(\sum t_j\) has the same parity as the number of negative representatives in this signed permutation (the two sums of lower reps cancel modulo 2). Its product of signs is \(2^{|O|}\bmod m\), as seen by multiplying the residue equations and cancelling units. Consequently whenever the quotient doubling orbit size \(\ell\) is even and \(2^\ell\equiv-1\bmod m\), every orbit product is negative. These even-size, even-floor-sum negative groups stay negative under every dyadic lift by (1).

For prime-power lifts there is a similar exact transfer. Suppose \(q\) is odd, \(q\mid m\), and \(x=a/(2m)\) is primitive and lower. Its \(q\) preimages \((x+j)/q,\ 0\le j<q\), folded into the lower half, are distinct primitive anchors of denominator \(2qm\); distinct parents have disjoint fibers. The dilation identity gives \(\sum S((x+j)/q)=\chi(q)S(x)\), since \(\sum S(j/q)=0\) by reflection. Also
\[
 \sum_{j=0}^{q-1}\lfloor p(x+j)/q\rfloor
 =n_x+(p-1)(q-1)/2 .
\]
This follows by writing \(pj=qk_j+r_j\), using the complete permutation of \(r_j\bmod q\), and summing the floors. The constant is divisible by four. Folding preserves factorial signs and floor parity; when \(\chi(q)=-1\), the lifted product is \(t(x)(-1)^{n_x}\). Thus a subgroup with even combined floor sum retains its product and floor parity under every lift. If it also has even size, the higher groups remain even.

### Arbitrarily many negative orbits, including growing prime denominators

For any prime \(q\equiv5\bmod8\), the order of \(2\) modulo \(q\) has 2-adic valuation \(2\), by Euler's criterion, and this valuation is unchanged modulo \(q^s\). At each level the signed quotient orbit size is half the order, even, with its half-order power equal to \(-1\) since the only element of order two modulo an odd prime power is \(-1\). Taking \(p\equiv2\bmod q^K,\ p\equiv5\bmod8\) ensures every orbit at every \(s\le K\) has negative product by (4). Their dyadic lifts supply at least \(2\varphi(q^s)/\operatorname{ord}_{q^s}(2)\) full rejecting windows in each parity-matched grid from Section 2. For example \(q=26317\) is prime and \(2\) has order \(68\), giving 387 negative lower orbits and at least 774 full windows already at denominator \(2q\).

The orbit count here is unbounded, even with \(q\) prime. For an integer \(J\to\infty\), let \(B_J\) be the product of the primes congruent to \(3\bmod4\) through \(4J\). Take a prime \(r\equiv-1\bmod B_J\); Linnik gives \(\log r\le(2L+o(1))J\) by prime number estimates in this progression, and \(r>5\) for large \(J\). Each \(4jr+1\) with \(1\le j\le J\) is composite: \(4j-1\) has a prime divisor \(\ell\equiv3\bmod4\), and \(r\equiv-1\bmod\ell\).

Use the auxiliary modulus \(4^r+1\) only to construct a suitable orbit length. It is congruent to \(1\bmod8\), divisible by 5 exactly once (the quotient by 5 is \(r\bmod5\)), and every prime divisor has \(2\)-order \(4\) or \(4r\). All its prime divisors are therefore \(1\bmod4\). The residue of the product mod 8 forces a prime divisor \(q\ne5\) with \(q\equiv5\bmod8\); its order is \(4r\). Thus \(q>4Jr+1\) and its quotient orbit count \((q-1)/(4r)>J\). Also \(\log\log q\le(2L+o(1))J\). In particular for any \(\eta<1/(2L)\), choosing \(J=\lfloor\eta\log_3 X\rfloor\) yields such a prime \(q=(\log X)^{o(1)}\). Screen denominator \(2q\) at \(H=\lfloor\kappa\log X/(2q)\rfloor=(\log X)^{1-o(1)}\), using the CRT prime prescription from Section 2 with base \(p\equiv2\bmod q\). At least \(X^{\kappa+o(1)}\) distinct primes each yield more than \(2J\) full windows for both shifts of any fixed magnitude. No squarefree property of the auxiliary modulus was used.


## 4. A sparse single-denominator tower with \(q=257\)

Here is a second simultaneous construction that does not need to switch the factor of two in the denominator at even prime-power levels. Fix \(q=257\), \(p\equiv5\bmod 8q\), so \(\chi(q)=-1\). Four disjoint signed doubling orbits modulo \(q\), listed as lower representatives, are
\[
\begin{array}{c|l|rrr}
 &O&A_O&\sum_{j\in O,\ j\ {\rm even}}t_j&A_O/2-\sum_{\rm even}t_j\\\hline
 R_1&1,128,64,32,16,8,4,2&12&3&3\\
 R_2&23,46,92,73,111,35,70,117&6&2&1\\
 N_1&5,126,63,97,80,40,20,10&8&3&1\\
 N_2&19,38,76,105,47,94,69,119&6&2&1
\end{array}
\]
The arithmetic columns use the representative \(p=5\) of its class and determine the parities for all primes in the class. Each orbit is closed under signed halving, has even size, and has negative factorial-sign product by (4). The \(R\) orbits lie in the quadratic-residue group modulo \(q\), the \(N\) orbits in the nonresidue group, as follows either by Euler's criterion or by the fact that \((2/q)=1\) and the starting labels have the indicated characters.

By the prime-power lift identity at the end of Section 3, the four corresponding groups of lower anchors at denominator \(2q^s\), specified by their signed numerator residues modulo \(q\), each have negative product for all \(s\ge1\), and each contains \(8q^{s-1}\) signs. In particular both signs occur in every lifted group.

Change the step-prime prescription: for every odd prime \(r\ne q\) needed for the selected windows, prescribe \(\chi(r)=(r/q)\). This still permits half of the reduced residue classes modulo \(r\) and is compatible with the fixed class modulo \(8q\). For \(e=2q^s\), a signed step numerator congruent to \(-ap\bmod q\) then has character \(-(a/q)\); the denominator has character \((-1)^{s+1}\). Therefore take the two \(N\) groups for odd \(s\) and the two \(R\) groups for even \(s\). Every step in the two groups has character \(+1\), in both directions. Each mixed group supplies one lower and one upper full window rejecting both signs of any unit shift. This gives at least **four complete windows per level** at denominator \(2q^s\), for *every* \(s\), using one common prime prescription.

One can use a much smaller modulus than the full interval of potential step primes. At the highest level \(K\), let \(B_K\) be the odd residue classes modulo \(2q\) whose reductions modulo \(q\) lie in the selected two pairs of signed orbits, multiplied by 5. They are closed under negation. Across the selected lower anchors and reflections, the numerator magnitudes through \(eH-1\), \(e=2q^K\), are exactly the integers in these classes. For a prime residue \(r\in(\mathbb Z/2q\mathbb Z)^\times\), let \(k(r)\) be the least positive odd integer with \(rk(r)\bmod 2q\in B_K\). Its distribution is
\[
\begin{array}{c|l}
K\text{ even}&
 k:\#=\{1:32,3:32,5:32,7:16,9:32,11:16,13:32,15:16,19:16,27:16,37:16\}\\
K\text{ odd}&
 k:\#=\{1:32,3:32,5:16,7:32,9:32,11:32,15:16,19:16,21:16,27:16,43:16\}.
\end{array}
\]
For reproducibility, the lists are obtained by enumerating \(r=1,3,\ldots,513,\ r\ne257\), and incrementing \(k=1,3,\ldots\) until the signed residue of \(5^{-1}rk\) belongs to the applicable pair of orbits from the table. The greatest multiplier is 43, less than \(q\). Therefore the prime thresholds from the top level, \((eH-1)/k(r)\), also cover every step prime appearing at any lower level (whose maximum numerator is at most \(eH/q\)).

By the prime number theorem in the fixed progressions modulo 514, the leading log modulus is \(C_K eH\), with
\[
 C_K=\frac1{256}\sum_{r\bmod514,\ (r,514)=1}\frac1{k(r)}
 =\begin{cases}0.241241474136\ldots&K\ {\rm even},\\
 0.236476968790\ldots&K\ {\rm odd}.
 \end{cases}
\]
Thus the prime prescription costs less than one quarter of the full cutoff. Linnik gives infinitely many selected primes with radius at least \(\kappa\log p/(C_K e)\) for any \(\kappa<1/L\), for fixed \(K\). The same population argument works with \(H=\lfloor\kappa\log X/(C_K e)\rfloor\), \(q^K\le(\log X)^{1-\delta}\), since the progression modulus stays fixed and all prime cutoffs grow proportionally to \(\log X\). Each prime then supplies at least \(4K\) full rejecting windows on disjoint grids. As above, this is a selected-prime theorem, not a squarefreeness theorem.
