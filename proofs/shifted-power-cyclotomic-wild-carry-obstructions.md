# Exact wild-carry obstructions to short cyclotomic complement recurrences

AI-assisted unconditional partial result, 27 December 2026. This constrains the genuine repeated-cyclotomic branch of [the Mahler-saturated local-rank theorem](shifted-power-mahler-saturated-local-rank.md) by the actual ordinary lifted orbit, not just by formal cyclotomic degree. It uses exact integer carries, and one strengthening uses the Bourgain--Konyagin subgroup bound. Arbitrarily complicated complements and unrestricted singleton square owners remain open.

Fix an ordinary odd prime \(p\) to base 2. Put \(N=p^2\) and \(d=\operatorname{ord}_p(2)\), so \(v_p(2^d-1)=1\). For any fixed integer \(R_0\) not divisible by \(p\), write the canonical remainders
\[
              R_i=2^i R_0\bmod N,\qquad 1\le R_i<N
\]
for \(i\ge0\). These are the actual long-division remainders in the canonical cofactor prefix when \(p^2\mid2^n+c\), as verified in the cited rank theorem. We consider an interval of \(W\) consecutive true remainders, and a monic integral polynomial \(Q\) annihilating them wherever its entire recurrence window is inside this interval. For applications to the cited rank theorem \(Q\) is the integral stable cyclotomic characteristic and \(W=M+1\) on the matching remainder interval. All finite differences below are on starts where their whole support lies inside the given interval.

Use the forward shift \(S\) and \(\Delta_h=S^h-1\). If \(Q\mid P\) in \(\mathbb Q[T]\), then \(P(S)R_i=0\) whenever its larger recurrence window is inside the interval, by polynomial multiplication of the \(Q\)-relations. We use this transfer even if the annihilator \(P\) has large degree.

## 1. Actual wild step and binary carry

Let \(D>0\) be any multiple of \(d\) with \(p\nmid D/d\), so \(v_p(2^D-1)=1\) by LTE. Decompose
\[
 R_i=A_i+p B_i,\qquad 1\le A_i<p,\quad 0\le B_i<p,
 \qquad s_i=\frac{2^D-1}{p} A_i\bmod p\ \in\{1,\dots,p-1\}.
\]
Then \(s_{i+1}\equiv2s_i\bmod p\), \(s_{i+D}=s_i\), and
\[
 B_{i+D}=(B_i+s_i)\bmod p=B_i+s_i-p C_i,\quad C_i\in\{0,1\}.
\]
These are exact canonical ordinary wild carries:
\[
                            \Delta_D R_i=p s_i-p^2 C_i.       \tag{1}
\]
In particular for every integer \(L\ge1\),
\[
          \left|\sum_{j=0}^{L-1} C_{i+jD}-\frac{L s_i}{p}\right|<1,        \tag{2}
\]
by telescoping the \(B\)'s, and all the identities use the actual fixed-base remainders.

## 2. A sparse complement annihilator must itself see the tame phase

Let \(a\ge2\), and \(P\in\mathbb Z[T]\) be nonzero with \(A=\|P\|_1\ge1\). Suppose
\[
                          Q\mid(T^D-1)^a P(T).
\]
Take \(K=\lceil\log_2p\rceil+2\), and any integer \(L\) with
\[
                    L\ge a,\quad
                    L>(2A+1)(a-2),\quad L>4A.
\]
If the window size satisfies
\[
                              W\ge K+LD+\deg P,              \tag{3}
\]
then necessarily
\[
                                      p\mid P(2).             \tag{4}
\]

Proof. From the annihilator and (1), using the \(D\)-periodicity of \(s_i\) and \(a\ge2\), obtain
\[
                           \Delta_D^{a-1} P(S)C_i=0.
\]
For each of the first \(K\) consecutive phase starts \(i\), the integers \(X_j=P(S)C_{i+jD}\), \(0\le j<L\), satisfy the ordinary forward-difference equation \(\Delta_j^{a-1}X_j=0\) wherever the \(a\) involved carry shifts fit. Condition (3) ensures all these equations: the last one has original remainder start \(i+(L-a)D\), and its full support reaches at most \(i+LD+\deg P\). Thus \(X_j\) agrees on these \(L\) integer arguments with a polynomial of degree at most \(a-2\) (Newton finite differences). Its values are integers in \([-A,A]\). If nonconstant, each value has at most \(a-2\) inverse images, contradicting the specified size of \(L\). Hence it is constant, an integer.

Sum its \(L\) values using (2) for every shifted term in \(P(S)\). With \(P(T)=\sum_\ell P_\ell T^\ell\), we get
\[
          \left\|\frac{\sum_\ell P_\ell s_{i+\ell}}{p}\right\|
                                        < A/L <1/4.           \tag{5}
\]
Here \(\|\cdot\|\) denotes distance to the nearest integer. The numerator modulo \(p\) is \(P(2)s_i\). If \(p\nmid P(2)\), these are nonzero residues doubling at each of the \(K\) consecutive starts. By (5) their centered representatives all lie in \((-p/4,p/4)\). Doubling a centered representative in this interval does not wrap past the centered interval of length \(p\), so the representatives must double exactly at each successive step. A nonzero integer cannot do so for more than \(\log_2p\) steps while remaining in this small interval. This contradiction proves (4). No exponential-sum distribution is used.

In particular suppose \(s=\deg Q<p-1\) and \(Q=\prod_m\Phi_m^{b_m}\) is a cyclotomic characteristic of a genuine ordinary square denominator, as in the preceding rank theorem. No index \(m\) is a multiple of \(p\), since then \(\varphi(m)\ge p-1\), and \(b_d\ge2\) follows from its genuine \(p^2\mid Q(2)\). Let
\[
 D_*=\operatorname{lcm}\{m:b_m>0,\ d\mid m\},\quad
 a_*=\max\{b_m:d\mid m\},\quad
 f=\sum_{d\nmid m}b_m,\quad u=\sum_{d\nmid m}b_m\varphi(m).
\]
The first index set is nonempty, \(a_*\ge2\), and \(D_*/d\) is coprime to \(p\). Choose
\[
                        P(T)=\prod_{d\nmid m}(T^m-1)^{b_m}.
\]
Then \(Q\mid (T^{D_*}-1)^{a_*}P\), \(p\nmid P(2)\), \(A\le2^f\), and \(\deg P=\sum_{d\nmid m} m b_m\ll u(1+\log\log(3s))\). The last bound uses the elementary totient lower bound and \(m\le2\varphi(m)^2\) for these indices. The empty complement has \(P=1,A=1\). Choosing \(L\ll a_*2^f\) in (3) gives the necessary inequality
\[
                W\ll \log(3p)+a_*2^f D_*+
                                          u(1+\log\log(3s)). \tag{6}
\]
This is a genuine additional restriction on the cyclotomic complement. It is not the earlier order-by-order valuation count.

For example, assume polynomial-height \(X<p\le X^B\), a local window \(W\ge X^\nu\) for fixed \(B,\nu>0\), and a low stable rank \(s\ll W(1+\log\log(3W))^3/(\log(3W))^4\) in the setting of the previous theorem. Since \(W\le n+1=O(X)\), \(\log\log p\asymp_{B,\nu}1+\log\log W\) and the first and last terms of (6) are \(o(W)\). Also \(a_*\varphi(d)\le s\) (if the maximum multiplicity occurs at an index \(m\) multiple of \(d\), use \(\varphi(m)\ge\varphi(d)\)). Hence \(a_*d\ll s(1+\log\log p)\). We obtain the explicit alternative
\[
           2^f\frac{D_*}{d}\gg_{B,\nu}
                              \frac{W}{s(1+\log\log W)}.      \tag{7}
\]
In particular if there are no additional indices multiple of \(d\) besides \(d\) itself, then \(D_*=d\) and the complement multiplicity sum \(f\) grows at least on the scale
\[
                          4\log_2\log W-4\log_2(1+\log\log W)-O_{B,\nu}(1).
\]
Alternatively one can group indices of the complement into lcm blocks which each omit some required prime-power factor of \(d\), replacing their individual binomials with powers of the same lcm binomial. Provided \(p\nmid P(2)\), (3)--(4) apply with the actual \(\deg P\) and \(\|P\|_1\) of any such short multiple. No assertion of universal small degree/norm for such a multiple is made.

## 3. A two-period annihilator: the second period must carry the *full* wild order

This strengthening uses the actual carry differences, not just their weighted sum. Take \(D=d\) in (1). Let \(a\ge2,\ b\ge1,\ h\ge1\), and suppose
\[
                         Q\mid(T^d-1)^a(T^h-1)^b.             \tag{8}
\]
Choose the fixed integer \(L_0=32768\), and
\[
 \begin{split}
 L&=\max\{L_0,a,(2^b+1)(a-2)+1,4\cdot2^b+1\},\\
 U&=\max\{2,b+1,3(b-1)+1\},\qquad
 K_0=\max\{d,\lceil\log_2p\rceil+2\}.
 \end{split}
\]
Suppose
\[
                              W\ge K_0+Ld+(U+b)h.             \tag{9}
\]
Then \(d\mid h\) unconditionally. Further, for any fixed \(\sigma>0\), if \(d\ge p^\sigma\) and \(p\) is sufficiently large depending on \(\sigma\), one has the **full lifted divisibility**
\[
                                        pd\mid h.             \tag{10}
\]
In particular at true rows \(p>X,\ n\le2X\), for the large ordinary tame ranks of interest this is impossible within any window of actual remainders in the length-\(n\) cofactor prefix satisfying (9).

To prove the first assertion use (3)--(4) with \(P=(T^h-1)^b\), of coefficient 1-norm \(2^b\), and \(D=d\).

For the stronger assertion, the same local finite-difference argument used for (5) gives not just a weighted inequality but the exact constancy
\[
                   \Delta_h^b C_{i'+jd}=\Delta_h^b C_{i'},
                                         \qquad 0\le j<L
\]
for every starting phase \(i'\) for which the required grid is inside the remainder window. In particular, by (9), take any of the first \(K_0\) consecutive starts \(i\), and \(i'=i+u h\), \(0\le u<U-b\). For any fixed \(j<L\), the sequence
\[
                            F_u=C_{i+u h+jd}-C_{i+u h},
                                          \qquad 0\le u<U
\]
has \(b\)-th forward difference zero throughout the allowed \(u\)'s. Its values are integers in \(\{-1,0,1\}\) and it is polynomial of degree \(\le b-1\) on this grid. Since \(U>3(b-1)\), or because \(b=1\) gives zero first differences directly, it is constant. In particular \(F_1=F_0\). We conclude
\[
                C_{i+h+jd}-C_{i+jd}=C_{i+h}-C_i
                      \quad(0\le j<L),                        \tag{11}
\]
for every one of the \(K_0\) phase starts. The window (9) deliberately overbounds each rectangle: for the two finite-difference steps use at most \(L-1\) strides \(d\), \(U-1\) strides \(h\), plus the original carry/annihilator boundary, all covered by the displayed size exactly as in (3).

Since \(d\mid h\), the slopes of these two phase sequences coincide. Summing (11) and applying (2) shows its constant integer is zero (the sum differs by \(<2\) in absolute value, whereas a nonzero constant would give magnitude at least \(L>2\)). Thus all \(L\) actual binary carries at the paired phases coincide.

Suppose now \(h=dH_0\) with \(p\nmid H_0\). The initial wild coordinates are related by
\[
                         B_{i+h}\equiv B_i+H_0 s_i\bmod p.
\]
Since the carries coincide, iterating \(B_{i+d}=B_i+s_i-pC_i\) yields
\[
                      B_{i+h+jd}-B_{i+jd}=B_{i+h}-B_i
                                 \quad(0\le j\le L).          \tag{12}
\]
If \(H_0s_i\bmod p\) has its representative in \([p/3,2p/3]\), the absolute value of the constant difference in (12) is at least \(p/3\). Because both wild coordinates always lie in \([0,p-1]\), the rotation orbit \(B_{i+jd}/p\) then misses an interval on the real circle of length at least \(1/3\).

We exhibit an \(i\) for which this is impossible. Call a slope \(\theta=s/p\) good if
\[
                          \|q\theta\|\ge32/L_0
                                  \quad(1\le q\le16).
\]
The complement of good slopes in the real unit circle is a fixed finite interval union of total measure at most \(16\cdot64/L_0=1/32\). A good slope has the property that the first \(L_0\) rotations of any initial point have maximal circle gap at most \(1/16\). Indeed Dirichlet's elementary approximation with denominator at most 16 gives some \(1\le q\le16\) with \(\delta=\|q\theta\|\le1/16\). Goodness makes \(\delta\ge32/L_0\); the indices \(0,q,\ldots,\lfloor(L_0-1)/q\rfloor q\) contain at least \(\lfloor1/\delta\rfloor\) positive steps of size \(\delta\) in one orientation. Those points alone have maximal gap at most \(\delta\), by going around one complete circle up to the last step. Translation and reversal of orientation leave this gap unchanged.

For the first \(d\) consecutive phase starts, \(s_i\) runs through one full multiplicative coset of \(\langle2\bmod p\rangle\); so does \(H_0s_i\bmod p\). The [Bourgain--Konyagin subgroup exponential sum theorem](https://doi.org/10.1016/S1631-073X(03)00281-4) (or the expanded Bourgain--Glibichuk--Konyagin theorem) gives uniform cancellation \(\left|\sum_{x\in G}e^{2\pi i ax/p}\right|\ll_\sigma |G|p^{-\eta_\sigma}\) at all \(a\not\equiv0\bmod p\) if \(|G|\ge p^\sigma\), some fixed \(\eta_\sigma>0\). The same holds for every coset; interval Fourier completion or Erdős--Turán gives asymptotic normalized interval counts uniformly over cosets, and hence over the fixed finite union defining nongood slopes. Thus a proportion at most \(1/32+o(1)\) of these starts has a nongood \(s_i/p\); a proportion \(1/3+o(1)\) has \(H_0s_i\bmod p\) in the central third. There is a start with both required properties. Since \(K_0\ge d\), it is among those tested in (11)--(12).

At this start (12) says the orbit of its **actual** initial \(B_i/p\) misses an interval of length at least \(1/3\), whereas goodness gives maximal gap at most \(1/16\) over the first \(L_0\le L\) steps. This contradicts \(p\nmid H_0\) and proves (10). Notice that no equidistribution of the wild initial intercepts or of variable-prime Fermat quotients is assumed: the coset selection uses only the tame slopes across a complete period, and the rotation-net property is uniform over initial intercepts.

For polynomial-height ordinary owners in the density-one actual rows of the cited Mahler rank theorem, we have \(d>X^{2/3-\epsilon}\) and \(p\le X^B\), so a fixed \(\sigma>0\) is available. Applying this with \(h\) the lcm of all indices of the complementary cyclotomic factors and \(b\) their maximum multiplicity now gives a second restriction stronger than (6) in many small-lcm menus. If \(s=\deg Q\ll W(1+\log\log(3W))^3/\log^4(3W)\), \(W\ge X^\nu\), then \(a d\ll s(1+\log\log p)=o(W)\) for \(a=b_d\), and \(d=o(W)\). With \(b\) bounded, (9) would hold if \(h\) were sufficiently small compared with \(W\). Yet \(pd\ge p d>W\) at these high ordinary owners and (9) implies \(h<W\). Thus the complement must either have growing multiplicity or period lcm \(\gg_b W\). In particular a single distinct complementary index with bounded multiplicity is impossible in this low-rank regime, because its period \(h\ll s(1+\log\log s)=o(W)\). (The pure factor case is already excluded by (6) with empty complement.) Here the small-rank regime includes the actual Mahler-cyclotomic low-rank branch; no claim that all actual owners have low rank is made.

## Exact consistency checks

For primes \(5,7,11,13,19,937\) with actual fixed \(+3\) square contacts, all canonical residues in their complete ordinary lifted periods \(20,21,110,156,342,109629\) were generated exactly. For ordinary step \(D=d\), every carry identity (1) was checked, as was
\[
 (R_{i+2d}-2R_{i+d}+R_i)/p^2=-(C_{i+d}-C_i).
\]
Both the binary carry sequence and its ternary first \(d\)-difference have exact period \(pd\) in all six examples, checked by prefix-function period extraction. For the actual \(p=937,n=395\) contact, the longest consecutive matching spans of the ternary difference with its shifts \(1,117,234,351,585,36543\) on the full orbit were respectively \(15,6,7,20,13,10\).

A separate genuine fixed \(+3\) ordinary prime \(p=536870909\), \(d=p-1\), \(n=1745640161045622899\) from the joint modulus--cofactor proof, was tested at four values \(H_0=1,2,1234567,p-1\). In each case an actual slope \(s_i\) satisfying all 16 good-slope inequalities and the central-third condition on \(H_0s_i\bmod p\) occurred in the first two phase starts. The exact wild coordinates at \(i\) and \(i+dH_0\), obtained by modular powering, gave different carries already at the first compared step (and over the entire \(L_0\)-step comparison). This illustrates (12)'s obstruction without an assumed distribution of initial intercepts. The check does not enter the proof or replace the stated subgroup bound.

These results exclude specified short cyclotomic complement descriptions of the actual cofactor, not arbitrary long and complex descriptions, and not a generic fixed-shift singleton square.

### Symmetric grid order: avoid an exponential cost in the complement multiplicity

In the two-period theorem above one may instead choose
\[
 L'=\max\{L_0,a,3(a-2)+1,12\},\qquad
 U'=\max\{2,b+1,(2^{a-1}+1)(b-1)+1\}
\]
and replace (9) by
\[
                         W\ge K_0+L'd+(U'+b)h.               \tag{13}
\]
The same conclusion \(pd\mid h\) holds under the same fixed-polynomial tame-order hypothesis \(d\ge p^\sigma\), for sufficiently large \(p\). This variant needs no preliminary application of the sparse polynomial bound, which in its original ordering could be expensive for large \(b\).

Indeed (8) still gives the exact mixed difference relation \(\Delta_h^b\Delta_d^{a-1}C=0\). Reverse the two orders of polynomial propagation. For each of the first \(K_0\) starting phases \(i\), and each \(0\le j\le L'-a\), the sequence on the \(h\)-grid
\[
                         Z_u=\Delta_d^{a-1} C_{i+u h+j d},
                                         \quad 0\le u<U'
\]
has \(b\)-th forward differences zero when the entire window fits. Condition (13) guarantees this by the same degree/window count as above. The integer values lie in \([-2^{a-2},2^{a-2}]\), because positive and negative binomial coefficient sums in \(\Delta_d^{a-1}\) are each \(2^{a-2}\). The sequence is polynomial of degree at most \(b-1\) on the grid; by \(U'>(2^{a-1}+1)(b-1)\), it is constant. In particular at \(u=0,1\) these differences coincide. Hence the sequence
\[
                              C_{i+h+jd}-C_{i+jd},
                                              \quad 0\le j<L'
\]
has \((a-1)\)-th forward differences zero, with values in \(\{-1,0,1\}\). By \(L'>3(a-2)\) it is constant in \(j\). This is exactly (11) with \(L'\) in place of \(L\).

For clarity the preliminary conclusion \(d\mid h\) now follows directly by summing this constant comparison over \(L'\) terms using (2): the centered size of \((2^h-1)s_i\bmod p\) is \(<2p/L'<p/4\) for \(K_0\ge\lceil\log_2p\rceil+2\) consecutive starts, and the same doubling argument as (5) applies. The full-order conclusion then follows from the identical BGK coset and good-net argument, since \(K_0\ge d,\ L'\ge L_0\). No estimates for the wild intercepts are added.

The two alternatives (9) and (13) have respective size requirements of order
\[
         (L_0+a2^b)d+b h+\log p,\qquad
         (L_0+a)d+2^a b h+\log p.
\]
Thus if the ordinary compulsory factor \(\Phi_d\) has its minimum multiplicity \(a=2\), the second form avoids any exponential dependence on the complement's multiplicity, whereas the first is useful when the complement is simple. In the setting of the low-rank polynomial-height branch of the Mahler theorem with \(a=2\), this also rules out a single distinct complementary cyclotomic index \(\Phi_h^b\) **even with growing \(b\)**: here \(bh\ll s(1+\log\log(3s))=o(W)\), and \(d=o(W)\), so (13) holds for large rows. Its conclusion \(pd\mid h\) is then incompatible with \(h<W\le n+1\) at ordinary high primes. As before, this concerns the described cyclotomic characteristic rather than a generic actual owner.

For the same minimal-multiplicity branch \(Q=\Phi_d^2\prod_{i=1}^{r}\Phi_{m_i}^{b_i}\), suppose the \(m_i\ne d\) are distinct, \(r\ge1\) is fixed, and retain the preceding low-rank polynomial-height hypotheses (in particular \(s=\deg Q<p-1\), \(d\ge p^\sigma\), \(d=o(W)\)). Put \(u=\sum_i b_i\varphi(m_i)=s-2\varphi(d)\), \(h=\operatorname{lcm}_i m_i\), \(b=\max_i b_i\). The symmetric bound now forces \(bh\gg W\), since otherwise (13) holds (its \(L'\) is fixed, \(K_0=o(W)\)) and \(pd\mid h\) contradicts the short window. On the other hand
\[
 bh\le\prod_i (m_i b_i)
       \le\left(\frac{C u(1+\log\log(3s))}{r}\right)^r.
\]
The first inequality uses \(b\le\prod b_i\) and \(h\le\prod m_i\); the second is AM--GM and the same inverse-totient bound as in (6). Hence the extra complementary degree satisfies
\[
                 u\gg_r \frac{W^{1/r}}{1+\log\log(3s)}.       \tag{14}
\]
In particular two distinct complementary indices require extra degree of order at least \(\sqrt W/(1+\log\log(3s))\), even with growing multiplicities. This corollary is for a fixed number \(r\) of complementary indices in the minimal \(\Phi_d^2\) branch; it does not bound arbitrary growing lists or larger tame-factor multiplicities.