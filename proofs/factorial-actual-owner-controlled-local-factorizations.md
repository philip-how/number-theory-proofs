# Prescribing local ideal factorizations at actual exterior factorial prime powers

AI-assisted proof note, 22 December 2026. An elementary reciprocal-prime subset-sum mixing theorem allows simultaneous prescriptions of signed derivatives at actual owners of a fixed shifted factorial. Partial saturation of just the affected local quadratic factors then redistributes the genuine rational prime-power valuation among invertible prime ideals. In particular the same actual rational square factor can be represented by a repeated ideal, two distinct ideals, or one unramified degree-two ideal in different constructed orders. It is not an exclusion of a square divisor or a maximal-order theorem.

This is an extension of the [normalized simple-root construction](factorial-normalized-simple-root-order.md) and the [split-product monogenic factorization theorem](factorial-monogenic-order-fundamental-units.md). The main mixing argument below is unconditional and does not use abc.

## 1. Reciprocal-prime Bernoulli mixing at stretched-exponential modulus

For a large integer \(n\), let \(\mathcal L\) consist of the primes \(\ell\in[n/8,n/4]\), and let \(R=|\mathcal L|\). There are absolute constants \(c_0,c_1>0\) with the following property. Let \(q\ge2\) be any integer coprime to every prime in \(\mathcal L\), satisfying
\[
             \log q\le c_0(n/\log n)^{1/3}.                  \tag{1}
\]
For every \(x\bmod q\), the number of subsets \(T\subseteq\mathcal L\) with \(\sum_{\ell\in T}\ell^{-1}\equiv x\bmod q\) is
\[
 \frac{2^R}{q}\big(1+O(q\exp\{-c_1 n/((\log q+\log n)^2\log n)\})\big). \tag{2}
\]
Here inverses are taken modulo \(q\), the constants are absolute, and the relative error tends to zero uniformly in (1) if \(c_0\) is sufficiently small. In particular all residues occur. For odd \(q\), specifying the parity of \(|T|\) divides the main term by two, with the same type of relative error. If \(q\) is even, the parity of the subset sum of odd inverse labels is already \(|T|\bmod2\), so those two specifications cannot be independent.

**Proof.** Choose independent uniform Bernoulli indicators for the labels. The absolute Fourier coefficient of the resulting sum, at a residue \(r\ne0\bmod q\), is
\[
  \prod_{\ell\in\mathcal L}|\cos(\pi u_\ell/q)|,
\]
where \(0<r<q\) and \(u_\ell\in[-q/2,q/2]\) is a centered integer representative of \(r\ell^{-1}\). Write \(\ell u_\ell=r+k_\ell q\) with \(k_\ell\in\mathbb Z\).
For any \(H\ge1\), the label primes with \(|k_\ell|\le H\) divide the integer product of all nonzero \(r+kq\), \(|k|\le H\). No term is zero because \(0<r<q\). Hence their total log weight is at most
\[
 (2\lfloor H\rfloor+1)\log((H+1)q).
\]
The prime number theorem gives \(\sum_{\ell\in\mathcal L}\log\ell\asymp n\) and \(R\asymp n/\log n\). Choose \(H=\lfloor c n/(\log q+\log n)\rfloor\) with a sufficiently small absolute \(c>0\). Uniformly in (1), \(H\) tends to infinity, and the indicated primes account for at most half the bank's log weight. There remain \(\gg n/\log n\) labels satisfying
\[
 |u_\ell|/q=|k_\ell+r/q|/\ell\gg H/n.
\]
On the centered interval, \(|\cos(\pi t)|\le \exp(-c' t^2)\) for an absolute \(c'>0\). The uniform nonzero-frequency bound is therefore
\[
 |\widehat\mu(r)|\le \exp\{-c_1 n/((\log q+\log n)^2\log n)\}.
\]
Fourier inversion proves (2). To see the uniform relative error tends to zero, maximize the expression \(\log q-c_1 n/((\log q+\log n)^2\log n)\) over (1); for small enough \(c_0\) it tends to minus infinity.

For the joint parity assertion over odd \(q\), the extra Fourier character replaces the cosine factors by sine factors. For \(r\ne0\), apply the same counting to the nonzero doubled frequency \(2r\bmod q\): on its good labels the distance of \(2u_\ell/q\) from the integers is \(\gg H/n\). Then \(u_\ell/q\) is far on that scale from both integers and half-integers, bounding both sine and cosine by the same exponential type. At \(r=0\), the nontrivial parity coefficient is zero. Inversion on \(\mathbb Z/q\mathbb Z\times\mathbb Z/2\mathbb Z\) completes the proof.

## 2. Actual normalized values, labels and derivative prescriptions

Fix a nonzero signed integer shift \(c\), set \(d=|c|\), \(s=\operatorname{sgn}(c)\), and put \(F=n!/d\), \(S=F+s\) for sufficiently large \(n\). Then \(S>0\) and all its prime factors exceed \(n\). If \(d\) is squarefree, squarefreeness of \(S\) is equivalent to squarefreeness of \(n!+c=dS\) for such rows.

Delete the label \(d\) from \(1,\ldots,n\). We allow a single additional modification: remove two distinct labels \(a,b\asymp\sqrt n\), chosen so that \(n<ab<2n\), and replace them by the label \(ab\). The labels are still distinct positive integers of width \(O(n)\), and their product is exactly \(F\). They are all units at every exterior prime, even when the new label exceeds that prime, because the new label is a product of integers at most \(n\).

Let \(J\) denote the resulting unsigned labels, \(m=|J|=n+O(1)\), choose signs \(\epsilon_j\in\{1,-1\}\), and put
\[
 P(X)=\prod_{j\in J}(X-\epsilon_j j),\qquad
 \sigma=(-1)^m\prod_{j\in J}\epsilon_j,\qquad f(X)=P(X)+\sigma s .
\]
Then \(f(0)=\sigma S\). The signed power sums are
\[
 H_r=\sum_{j\in J}(\epsilon_j/j)^r,\qquad
 H_2=\sum_{j\in J}j^{-2}.
\]
Writing \(f(X)=A_0+A_1X+A_2X^2+\cdots\), one has exactly
\[
 A_0=\sigma S,\qquad A_1=-\sigma F H_1,\qquad
 A_2=\frac{\sigma F}{2}(H_1^2-H_2).                          \tag{3}
\]

Choose a packet of distinct actual exterior primes \(p_i\mid S\), and specify positive integers \(K_i\). Assume
\[
       q=\prod_i p_i^{K_i},\qquad \log q\le c_0(n/\log n)^{1/3}. \tag{4}
\]
All such primes exceed \(n\), so their number is \(O(\log q/\log n)=o(\sqrt n)\). The single merge described above can be chosen to make \(H_2\) a unit at every selected prime simultaneously. Fix an integer \(a\) in a fixed interval just above \(\sqrt n\), for example \([\sqrt n,1.1\sqrt n]\), and take \(b\in[1.2\sqrt n,1.3\sqrt n]\). Starting with the deleted-label list, the new second sum changes by
\[
                  (ab)^{-2}-a^{-2}-b^{-2}.
\]
For any selected prime \(p>n\), \(a^2-1=(a-1)(a+1)\not\equiv0\bmod p\). The requirement that the new sum vanish therefore forbids at most two possible residues \(b\bmod p\), by multiplying by \(b^2\); it forbids at most two integers in the indicated interval, whose length is less than \(p\). The union of the forbidden choices over the packet is \(o(\sqrt n)\), whereas the interval contains \(\gg\sqrt n\) labels. The fixed deleted label is irrelevant for large \(n\).

All primes in \([n/8,n/4]\) remain available after this modification. Fix all other signs however desired. Flipping a subset \(T\) of this prime bank changes \(H_1\) by \(-2\sum_{\ell\in T}1/\ell\). Since (4) is an odd modulus and multiplication by two is invertible, §1 permits **any independent residues of \(H_1\bmod p_i^{K_i}\)**, simultaneously, by CRT. The count of sign patterns within the bank is asymptotic to \(2^R/q\); the sign \(\sigma\) itself can be prescribed by using the parity version. This is an exact existence result on the actual norm \(S\), not a random model for factorial residues.

## 3. Redistributing the genuine local exponent

Let \(p\) be a selected prime of exact rational valuation \(e=v_p(S)\ge2\), and write \(Q=S/p^e\), a \(p\)-unit. The cases below use prescribed \(H_1\) modulo the indicated power. If \(H_1\) is prescribed to be a unit modulo \(p\), (3) makes the actual root zero simple, giving the usual linear branch of depth \(e\).

Otherwise \(p\mid H_1\), and \(H_2\) is a unit from §2. Formula (3) gives \(v_p(A_2)=0\), so zero has **exact multiplicity two** modulo \(p\), and all other roots are outside that residue class. Hensel factorization splits off a monic quadratic factor \(g\equiv X^2\bmod p\) coprime to the complementary monic factor, which is a unit at zero. The following are valuations and factorizations of this actual quadratic branch.

* **Unequal split depths.** For any integer \(1\le h<e/2\), prescribe \(H_1\equiv p^h\bmod p^{h+1}\). Then \(v_p(A_1)=h\). The Newton polygon on roots of positive valuation has two segments of length one and slopes \(-(e-h),-h\). The quadratic splits into two linear factors over \(\mathbb Q_p\), with root valuations \(e-h,h\). The corresponding local maximal factor is \(\mathbb Z_p\times\mathbb Z_p\). Its index over \(\mathbb Z_p[X]/(g)\) is \(p^h\), since the determinant of the evaluation map is the root difference, of valuation \(h\).
* **Equal split or unramified depths.** If \(e=2h\), prescribe \(H_1\equiv p^h t\bmod p^{h+1}\) with \(t\) chosen modulo \(p\). All positive-valuation roots have valuation \(h\) in the nondegenerate cases below. The scaled residual polynomial, calculated from \(f(p^hY)/p^{2h}\), is
  \[
                     \sigma\big[ Q+s tY+(sH_2/2)Y^2\big]\pmod p.
  \]
  Its discriminant, ignoring the square unit \(\sigma^2\), is \(t^2-2sQH_2\). The second term is nonzero. For large odd \(p\), this discriminant can be chosen either a nonzero square or a nonsquare by varying \(t\): the elementary identity \(\sum_{t\bmod p}\left(\frac{t^2-b}{p}\right)=-1\) for \(b\ne0\) follows by counting \(t^2-y^2=b\). Hensel lifting gives respectively two linear factors or one unramified quadratic factor. The corresponding maximal factor is \(\mathbb Z_p\times\mathbb Z_p\) or the unramified quadratic integer ring. The local index is exactly \(p^h\): the polynomial discriminant of \(g\) has valuation \(2h\), since the scaled roots are distinct modulo \(p\), and the maximal discriminant is a unit. In the split case both oriented prime-ideal exponents of the original \(\alpha\) are \(h\). In the unramified quadratic case the one prime ideal has residue degree two and exponent \(h\).
* **Odd-depth tame alternative.** If \(e=2h+1\), prescribe \(H_1\equiv0\bmod p^{h+1}\). The two positive-valuation roots have valuation \(e/2\); the Newton segment has denominator two, so the quadratic is irreducible and tame ramified of degree two. The coefficient of \(X\) in \(g\) has valuation at least \(h+1\) (its roots have valuation \(e/2\)), and its constant term has valuation \(e\). Thus its discriminant has valuation \(e\), whereas the tame quadratic maximal discriminant has valuation one. The index is \(p^h\), and the prime-ideal exponent of \(\alpha\) in that ramified factor is \(e\).

In each case the complementary factor is left untouched, even if it is not maximal. It is legitimate to replace **only** the root-zero quadratic factor by the described maximal local factor. Indeed, the direct Hensel product is a product of orders over \(\mathbb Z_p\); increasing its first factor gives an overorder of index \(p^h\) and retains integrality in every other local factor. This glues to a global overorder: an inclusion of finite index \(p^h\) in the \(p\)-adic order is killed by \(p^h\), and its associated subgroup of \(p^{-h}A_p/A_p\) lifts via \(p^{-h}A/A\cong p^{-h}A_p/A_p\), where \(A=\mathbb Z[\alpha]\). The lifted additive subgroup is closed under multiplication by local integrality at all primes. Repeating this at the distinct chosen primes gives one global overorder of index the product of their specified local indices.

In particular at **any selected actual exact prime-square owner \(p^2\parallel S\)**, one may choose a simple linear branch with exponent two, two distinct linear branches each with exponent one, or a single unramified quadratic prime branch with exponent one and residue degree two. This last choice still contributes the rational norm \(p^2\). The fields/orders are not asserted to be the same for the three choices.

## 4. All unselected exterior factors can simultaneously be made simple

For a full actual ideal factorization model, strengthen (4) to
\[
 \log q=o\big(n^{1/3}/(\log n)^{4/3}\big).                    \tag{5}
\]
This includes any single polynomial-height owner with bounded depth and the prescribed choices above. One sign pattern can be chosen that realizes all chosen local prescriptions **and makes every other exterior prime factor of \(S\) simple at zero**. No assumption about their heights is needed.

For the proof use only the random Bernoulli signs within the prime bank, with all other signs fixed. Condition on the specified derivative residue modulo \(q\), and on its parity if desired. By §1 the event conditioned on has probability \((1+o(1))/q\), or \((1+o(1))/(2q)\) when parity is fixed.

Let \(p'\) be any unselected exterior factor of \(S\); the singular event at zero is \(H_1\equiv0\bmod p'\). Set \(L=c'_0(n/\log n)^{1/3}\) with \(c'_0\) small enough for (1) with margin. If \(\log p'\le L\), mixing with modulus \(qp'\) and CRT shows the conditional singular probability is at most \((1+o(1))/p'\), uniformly (also with prescribed parity). There are at most \(n\) distinct exterior prime factors in total, by \(\log S/\log(n+1)<n\) for large \(n\). Their reciprocal sum is \(o(1)\): those in \((n,n\sqrt{\log n}]\) number \(O(n/\sqrt{\log n})\), by the prime count, and all the larger primes individually contribute at most \(1/(n\sqrt{\log n})\). Thus the union of the low-height unselected singular events has conditional probability \(o(1)\).

If instead \(\log p'>L\), select any
\[
 R_0=\min\big(R,\lfloor \log p'/(2\log n)\rfloor\big)
\]
of the prime labels. Their distinct subset reciprocal sums are all distinct modulo \(p'\): a difference of two distinct sums has denominator dividing the product \(D\) of those labels, and after clearing denominators its numerator is nonzero because reducing at any differing prime label leaves a nonzero term. The numerator has absolute value at most \(D\sum_{\ell\in\mathcal L}1/\ell=O(D/\log n)\), and \(D\le n^{R_0}\le \sqrt{p'}\). Thus it cannot vanish modulo \(p'\). Conditional on all other labels, at most one of the \(2^{R_0}\) subsets of the selected block makes the signed first sum zero modulo \(p'\) (multiplication by two is invertible). The unconditional singular probability is at most \(2^{-R_0}\), and its probability after conditioning the chosen \(q\)-residue and parity is \(O(q2^{-R_0})\). Here \(R_0\gg L/\log n\), since \(R\asymp n/\log n\). Condition (5) makes this exponentially small in \(L/\log n\). Summing over at most \(n\) unselected high primes still gives \(o(1)\).

The full conditioned event has positive probability, and the union of all forbidden unselected singular events has conditional probability tending to zero. This proves the simultaneous assertion.

In the global partial overorder from §3, all the prime factors of the actual principal ideal \((\alpha)\) are consequently invertible. This follows at selected primes from the maximal local factors just constructed and the fact that \(\alpha\) is a unit in every complementary Hensel factor, and at all unselected primes from the simple-root direct factor. There are no other prime factors because the norm of \(\alpha\) is \(\pm S\). The global overorder is an index-\(\prod p_i^{h_i}\) enlargement of the monogenic order, with logarithmic index at most \(\log q=o(n\log n)\).

For completeness, \(\alpha\) remains irreducible in this overorder. The [small-polynomial factorization lifting proof](factorial-monogenic-order-fundamental-units.md#7-exact-lifting-of-small-polynomial-factorizations-and-irreducibility-of-the-actual-owner-element) works in any integral overorder of additive index \(D\) with \(\log D=o(n\log n)\): the degree-\(<m\) polynomial representatives now have coefficients in \(D^{-1}\mathbb Z\); Cauchy's coefficient estimate loses at most \(O(\log D/\log n)=o(n)\) in the degree bound. At the central labels the exponentially small product error is still less than \(D^{-2}\), so rational evaluations with denominator dividing \(D^2\) vanish exactly. Thus a factorization of \(\alpha\) lifts to a polynomial factorization of \(X\) over \(\mathbb Q\); one factor is a rational constant, hence an integer by integrality. A nonunit constant divisor \(\ell\) would give a prime \(\ell\mid S\) with \(\ell^m\mid S\). Here \(m=n-1\) without the merge and \(m=n-2\) with it, and \(\ell>n\), so \(\ell^m\ge(n+1)^{n-2}>S\) for sufficiently large \(n\), a contradiction to the size of \(S=n!/d+s\). Therefore the principal ideal factorization of the actual element \(\alpha\) is a minimal principal zero-sum sequence of invertible ideal classes, counting multiplicity, also after the local redistribution.

## 5. A simultaneous first-sum and cubic-sum refinement

The prescriptions of \(H_1\) need not leave all higher odd reciprocal sums fixed. Reserve, before choosing the sign bank, the three composite labels
\[
                    2\ell,\quad3\ell,\quad6\ell
\]
for each prime \(\ell\in[n/20,n/18]\). They are distinct over different \(\ell\), disjoint from the prime sign bank and from the merge/deleted labels for large \(n\), and are all at most \(n\). At a triple, replace the set of negative labels \(\{2\ell\}\) by \(\{3\ell,6\ell\}\), or vice versa. This leaves \(H_1\) exactly unchanged as a rational number, since
\[
 \frac1{2\ell}=\frac1{3\ell}+\frac1{6\ell}.
\]
The increment in \(H_3\), for the indicated forward swap, is
\[
 2\big((2\ell)^{-3}-(3\ell)^{-3}-(6\ell)^{-3}\big)
                  =\frac1{6\ell^3}.
\]
Begin with the first sign choice at each reserved triple, and complete the \(H_1\) prescriptions and all unselected simple-root constraints as above using the disjoint prime bank. Further swaps at reserved triples preserve every one of these constraints, even at primes not included in the CRT.

A single swap supplies \(\gg n/\log n\) distinct possible increments of \(H_3\bmod p\) at every exterior prime \(p\), since equal inverse cubes among distinct nonzero residues have multiplicity at most three. More generally for any fixed odd \(r\ge3\) the increment in \(H_r\) is \(2(2^{-r}-3^{-r}-6^{-r})/\ell^r\), with a nonzero fixed rational coefficient. Thus a single swap can avoid any collection of \(o(n/\log n)\) forbidden residues in total, across a fixed bounded menu of odd orders and selected exterior primes: each forbidden value rules out at most \(r\) labels, for all sufficiently large \(p\). Such a swap flips the global sign \(\sigma\) but does not change any multiplicity or discriminant criterion above, which depends only on the normalized signed sums.

For a single exterior prime \(p\le n^{2-\eta}\), fixed \(\eta>0\), the stronger assertion holds that **any** residue of \(H_3\bmod p\) can be prescribed while preserving the exact first sum. Choose one triple for each distinct inverse-cube increment, obtaining a set \(A\subset\mathbb F_p\) with \(|A|\gg n/\log n\gg\sqrt p\). By the [Dias da Silva--Hamidoune restricted sumset theorem](https://doi.org/10.1112/blms/26.2.140), the sums of \(k\) distinct members of \(A\) cover \(\mathbb F_p\) when \(k(|A|-k)+1\ge p\); either parity of \(k\) can be chosen near \(|A|/2\). Hence the cubic sum and, if desired, global flip parity are under control. This does not claim arbitrary simultaneous higher-power congruence prescriptions across a packet, or cubic-sum control modulo \(p^2\).

The construction is compatible with a genuine isolated rational square owner. In particular it demonstrates that pole order, multiplicity, or squarefreeness of the ideal factors chosen in these flexible monogenic models cannot alone determine the squarefreeness of the underlying rational norm. Both fixed-shift squarefree-infinitude questions of Erdős #1102 remain open.


## 6. Actual cube owners redistributed into three distinct simple local ideals

There is a separate construction controlling the second reciprocal sum, with an application to an actual cube owner. Fix \(\eta>0\) and suppose \(n<p\le n^{2-\eta}\) is an exterior prime with exact valuation \(v_p(S)=3\). Then one can choose a split-product order of norm \(\pm S\) and an index-\(p^3\) partial overorder in which the root-zero component at \(p\) consists of **three distinct linear branches, each having \(\alpha\)-valuation one**. In particular the genuine rational cube is represented by three distinct invertible prime ideals of norm \(p\). All other actual prime factors of \(S\) may simultaneously be made simple at zero, and the principal ideal of \(\alpha\) is still a minimal principal zero-sum sequence. No condition on the unmodified second reciprocal sum is needed.

Start with the positive labels \(1,\ldots,n\) with \(d=|c|\) deleted. Reserve triples of labels
\[
                    \{q,2q,3q\},\qquad n/6<q\le n/5,\quad q\text{ prime}.
\]
Here \(q\) is just a label prime, not the modulus in §1. These triples are pairwise disjoint for large \(n\). One may replace any selected triple by the three signed labels
\[
                         \{+q,-q,6q\}.
\]
The labels remain distinct as **signed integers**, since \(6q>n\), no such negative label is otherwise used, and the unsigned product magnitude \(6q^3\) is unchanged. A double occurrence of the magnitude \(q\) with opposite signs is now intentional; these two signs are fixed. The signed labels have width \(O(n)\), so the same split-product factorization results apply. Use the prime bank \([n/10,n/9]\) in place of \([n/8,n/4]\) for the first reciprocal sum; the proof of §1 is unchanged except for absolute constants. The bank of cubic swaps in §5 is disjoint from these triples and the first-sum bank.

The change in the even reciprocal sum under one triple replacement is
\[
 \Delta H_2=\frac{1}{q^2}+\frac{1}{q^2}+\frac{1}{36q^2}
              -\left(\frac{1}{q^2}+\frac{1}{4q^2}+\frac{1}{9q^2}\right)
            =\frac{2}{3q^2}.
\]
There are \(\gg n/\log n\) such available triples and at most two identical increments modulo \(p\) for distinct \(q\). Thus by the [Dias da Silva--Hamidoune theorem](https://doi.org/10.1112/blms/26.2.140), as in §5, a subset of distinct increments can be chosen to arrange \(H_2\equiv0\bmod p\), because \(p\le n^{2-\eta}\). Make this choice first. The residue \(H_2/p\bmod p\) is now fixed, and it will not be affected by subsequent sign changes since the sum is even.

Next prescribe \(H_1\equiv p^2 t\bmod p^3\) via §1 for any target \(t\bmod p\). This is a polynomial-height odd modulus, satisfying (5), so all other exterior factors of \(S\) may also have simple roots at zero by §4. Finally use the cubic swap bank of §5 to prescribe \(H_3\bmod p\) arbitrarily without affecting the first or second reciprocal sums. The range of \(p\) again permits arbitrary residues by the restricted-sumset theorem. Although swaps may change the product sign \(\sigma\), it cancels out of the normalized residual polynomial below.

Write \(Q=S/p^3\), a \(p\)-unit. Using the elementary symmetric coefficient identity
\[
 A_3=-\frac{\sigma F}{6}(H_1^3-3H_1H_2+2H_3)
\]
and the previous coefficient formulas, the scaled residual polynomial is
\[
 \frac{f(pY)}{\sigma p^3}
       \equiv Q+c_1Y+b_2Y^2+a_3Y^3\bmod p,\qquad
 b_2=\frac{s}{2}(H_2/p),\quad c_1=st,\quad a_3=sH_3/3.         \tag{6}
\]
All displayed coefficients are \(p\)-integral; higher terms vanish modulo \(p\). The constant \(Q\ne0\bmod p\) and quadratic coefficient \(b_2\bmod p\) are fixed, while the linear and cubic coefficients may be prescribed freely.

One can prescribe the latter two coefficients so that (6) has three distinct nonzero roots. Choose \(u_1\in\mathbb F_p^\times\) and then \(u_2\in\mathbb F_p\) with \(u_2\ne0,u_1,-u_1\), putting
\[
 u_3=\frac{b_2/Q-u_1u_2}{u_1+u_2}.
\]
Exclude the at most one, one, and two further values of \(u_2\) for which \(u_3=0,u_1,u_2\), respectively. Such choices exist for all sufficiently large \(p\). The polynomial \(Q\prod_{i=1}^3(1-u_iY)\) has the required constant and quadratic coefficient, and some linear coefficient and nonzero cubic coefficient. Prescribe those via \(t,H_3\). Its roots \(1/u_i\) are distinct and nonzero.

The actual root zero now has multiplicity exactly three modulo \(p\), and Hensel factorization splits off the corresponding monic cubic factor. By (6) and Hensel lifting of the three distinct scaled residual roots, the three original roots are linear over \(\mathbb Q_p\), all of valuation one; their pairwise differences have valuation one. The determinant of the evaluation map from the integral cubic factor to its maximal local product \(\mathbb Z_p^3\) is the Vandermonde determinant, of valuation three. Thus replacing only this cubic branch by the maximal product gives an overorder of index exactly \(p^3\). The three corresponding invertible prime ideals each have norm \(p\) and \(\alpha\)-valuation one. All complementary actual factors, at \(p\) and other primes, have the claimed integrality and multiplicities as in §§3--4. Finally the index is polynomially bounded, so the same small-overorder factorization-lifting argument proves irreducibility of \(\alpha\) and the minimal principal zero-sum assertion.

This cube model uses one chosen actual cube owner with the specified height bound; it does not claim simultaneous quadratic- and cubic-branch prescriptions at an arbitrary mixed packet. Like the prime-square models, it changes the field/order representation of a genuine rational repeated factor, rather than excluding that factor.


## 7. Exact Picard kernels of the partial saturations

The changes of order above also give explicit class-group quotients. First the small-index factorization lifting applied to the constant polynomial \(1\) shows that a partial overorder \(B\) of the monogenic order \(A\) constructed above has **no new units**: a unit and its inverse, after reciprocal original linear-unit twists, must be constant rational polynomials with product one, hence integral constants \(\pm1\). Therefore \(B^\times=A^\times\).

For clarity the standard comparison of invertible ideal classes gives
\[
 \ker(\operatorname{Pic}(A)\longrightarrow\operatorname{Pic}(B))
       \ \cong\ \prod_{p\mid[B:A]}B_p^\times/A_p^\times,        \tag{7}
\]
and the extension map is onto. Indeed, an invertible ideal whose extension to \(B\) is principal can be rescaled to have extension exactly \(B\). Its local generator at each changed prime lies in \(B_p^\times\), well-defined modulo \(A_p^\times\); at other primes the ideal is the unit ideal. Conversely the finitely many local generator cosets glue to an invertible fractional ideal with extension \(B\). Two such ideals define the same class precisely modulo the action of global units \(B^\times\), whose action on these cosets is trivial since they are already in \(A^\times\). Surjectivity follows by first rescaling a locally principal fractional \(B\)-ideal to be the unit ideal at the finitely many changed primes, using weak approximation on its local generators, then using the original \(A_p\) there and leaving its local data unchanged elsewhere.

For a changed quadratic branch of index \(p^h\), let \(V\) be its maximal local quadratic algebra. Its original quadratic order is \(\mathbb Z_p+p^h V\): a basis \(1,\omega\) of \(V\) over \(\mathbb Z_p\) makes this immediate from projection to \(V/\mathbb Z_p\) and the additive index. The relevant unit quotient is therefore
\[
              (V/p^h V)^\times/(\mathbb Z/p^h\mathbb Z)^\times .
\]
If the branch splits, this is cyclic of order \(p^{h-1}(p-1)\), since \(V=\mathbb Z_p\times\mathbb Z_p\) and the rational units are diagonal. If the branch is unramified quadratic, it is cyclic of order \(p^{h-1}(p+1)\): the residue-unit quotient is \(\mathbb F_{p^2}^\times/\mathbb F_p^\times\) of order \(p+1\), while the ordinary \(p\)-adic logarithm identifies the principal-unit quotient with \(pV/(p\mathbb Z_p+p^hV)\), cyclic of order \(p^{h-1}\). If the branch is tame ramified quadratic, the residue-unit quotient is trivial and its principal-unit quotient has order \(p^h\), also cyclic: the logarithm identifies it with \(\mathfrak m/(p\mathbb Z_p+p^hV)\), where \(\mathfrak m=p\mathbb Z_p+\pi\mathbb Z_p\) for a uniformizer basis \(1,\pi\) of \(V\). These logarithms apply at \(p\ge5\) since in the ramified case the initial positive normalized valuation is \(1/2>1/(p-1)\).

In particular the exact selected square owner of §3 contributes a cyclic kernel of order \(p-1\) in the split model, or \(p+1\) in the unramified-degree-two model. For the three-way split of the actual cube owner in §6, the original local cubic branch has residue field \(\mathbb F_p\), while the enlarged branch has three copies of it and additive index \(p^3\). The unit quotient has order \(p^3(1-1/p)^2=p(p-1)^2\): the additive Haar proportion of units is \(1-1/p\) in the original local order and \((1-1/p)^3\) in the maximal split product. The residue-unit quotient is \((\mathbb F_p^\times)^2\), and the remaining kernel has order \(p\). Thus the local unit quotient, finite abelian, is isomorphic to \(C_p\times C_{p-1}^2\), with \(C_j\) denoting a cyclic group of order \(j\).

These exact kernels are class-number ratios between the original and the explicitly modified orders. They depend on the chosen local model of an actual owner, and make no claim about a maximal-order class group outside the modified local factors. They do not prohibit any of the actual repeated rational primes.
