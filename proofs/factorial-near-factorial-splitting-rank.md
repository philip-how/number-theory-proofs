# Near-factorial splitting rank and exact tests for actual prime-power depth

*AI-assisted proof note, 21 December 2026. Independent AI mathematical audits of the local, sign-pattern and counting arguments passed; no human review or priority claim. This is an all-height structural and depth-detection result, not an exclusion of an isolated square owner.*

Fix a nonzero signed integer \(c\), and an integer \(e\ge2\). Put \(N=n!\), \(M=N+c\) and
\[
              T=\left\lfloor \frac{\sqrt{nN}}{100|c|^{3/2}}\right\rfloor .
\]
For every sufficiently large \(n\), there is a deterministic bank \(\mathcal B\) of
\[
                 \boxed{\displaystyle \gg_c\frac{\sqrt{n!/n}}{\log n}}
 \tag{0}
\]
independent quadratic squareclasses such that
\[
 p>n,\quad v_p(M)\ge e
 \quad\Longrightarrow\quad
 \text{\(p\) splits in every field of \(\mathcal B\)}.
 \tag{1}
\]
In particular the compositum degree is exponential in a rank whose logarithm is \((1/2+o(1))n\log n\). This is pointwise at **every sufficiently large row**, not merely on density-one rows. Every nonempty product of \(s\) selected classes retains at least \(s\) distinct private prime factors greater than \(T\) in its squarefree kernel.

There is also an explicit full (not necessarily independent) bank extending \(\mathcal B\) for which (1) is an exact equivalence for every prime \(n<p\le T^{1/e}\). The forward implication has no prime-height limit. Only elementary congruences and the classical prime number theorem and Mertens estimates are used. This strengthens the [earlier superpolynomial-rank construction](factorial-owner-superpolynomial-kummer-rank.md) dramatically in rank, while the earlier cyclotomic Kummer decomposition-group theorem is a different depth test.

## 1. The signed bank and its exact local test

Put \(\sigma=\operatorname{sgn}(c)\). Take all labels \(m\) of sign \(\sigma\), \(1\le |m|\le T\), with \(m=1\) excluded, subject to
\[
                    p>n\Longrightarrow v_p(|m|)<e.
\]
Call this set \(\mathcal L\). It has size \((1-o(1))T\), by the elementary union bound
\[
 \#\{1\le j\le T:\exists p>n,\ p^e\mid j\}\le T\sum_{p>n}p^{-e}=o(T).
\]
The class of the label is the class of
\[
                     C_m=Nm(mN-M)=NmY_m,\qquad Y_m=(m-1)N-c.
\]
For large \(n\), \(Y_m\) has sign \(\sigma\), so \(C_m>0\). If the class is trivial, regard the corresponding trivial extension as split at every prime.

Let \(p>n\), \(d=v_p(M)\), and write \(m=p^a u\) with \(p\nmid u\). If \(a<d\), then
\[
       C_m/p^{2a}=Nu(uN-M/p^a)\equiv N^2u^2\pmod p.
\]
Thus \(C_m\) is a square in \(\mathbb Q_p\), by Hensel lifting for odd \(p\). When \(d\ge e\), every admitted label has \(a<e\le d\), proving the forward implication at all heights.

Conversely suppose \(p\le T^{1/e}\) and \(d<e\). If \(d\le e-2\), use \(m=\sigma p^{d+1}\). It is admitted, but \(v_p(C_m)=2d+1\), so \(p\) ramifies in the associated quadratic field. If \(d=e-1\), use a label \(m=\sigma p^d u\) with \(1\le u<p\). With \(r=\sigma M/(p^dN)\bmod p\ne0\), the reduced unit of \(C_m/p^{2d}\), when nonzero, has quadratic character equal to that of \(u(u-r)\). The exact complete quadratic-character sum
\[
                   \sum_{u\bmod p}\left(\frac{u(u-r)}p\right)=-1
\]
follows, for example, by counting the solutions to \(z^2=u(u-r)\) as factorizations of the nonzero difference of two squares after completing the square. There are \((p-1)/2\) choices giving character \(-1\); none is zero. Of the choices \(1\le u<p\), at most \(p\sum_{q>n}q^{-e}=o(p)\) fail the label condition at a prime \(q\ne p\). Choose a remaining nonresidue. Then \(p\) is inert in this field, and \(|m|<p^e\le T\). Consequently
\[
 \boxed{\displaystyle
 v_p(N+c)\ge e\ \Longleftrightarrow\
 \text{\(p\) splits in all the full-bank classes \(C_m\), \(m\in\mathcal L\)}
 \quad(n<p\le T^{1/e}).}
 \tag{2}
\]
The independent sub-bank constructed below can omit the distinguishing label in this converse.

### A ramification-only version of the test

The full-bank compositum \(L=\mathbb Q(\sqrt{C_m}:m\in\mathcal L)\) has an exact ramification criterion in a slightly narrower range:
\[
       v_p(N+c)\ge e
       \ \Longleftrightarrow\
       p\text{ is unramified in }L
       \qquad(n<p\le T^{1/(e+1)}).
\]
In fact if the depth is at least \(e\), the prime splits in all the fields. If \(d\le e-2\), the odd valuation label already exhibited in the proof ramifies. In the remaining case \(d=e-1\), choose \(1\le r<p\) solving \(\sigma rN\equiv M/p^d\bmod p\), then take \(m=\sigma p^d u\), \(u=r+jp\), \(0\le j<p\). Exactly one \(j\) makes \(\sigma uN-M/p^d\) vanish modulo \(p^2\); discard it. The indices \(j\) disallowed by a prime \(q>n,\ q\ne p\) with \(q^e\mid u\) number at most
\[
       \sum_{\substack{n<q\le p^{2/e}\\q\ne p}}\left(p/q^e+1\right)=o(p),
\]
by the prime number theorem and \(e\ge2\). Choose a surviving \(j\). Then the label is admitted, \(|m|<p^{e+1}\le T\), and \(v_p(C_m)=2d+1\), so the prime ramifies in this quadratic subfield. Ramification in a subfield implies ramification in its compositum. This proves the criterion.

## 2. Auxiliary discriminants and sign-pattern multiplicity

Let \(\operatorname{sf}(x)\) denote the signed squarefree part of a nonzero integer \(x\), and let \(D_m=\operatorname{sf}(-cY_m)<0\). The following observations initially concern **all** signed labels of the indicated sign and magnitude up to \(T\), not just \(\mathcal L\); omit \(m=1\) as before.

For every prime \(q\le n\), \(D_m\) is coprime to \(q\) and its Kronecker character is \(+1\) at \(q\) once \(n\) is sufficiently large. Indeed
\[
                         -cY_m=c^2-c(m-1)N.
\]
At every \(q\nmid c\) this is a nonzero square modulo \(q\); at fixed \(q\mid c\) divide by \(q^{2v_q(c)}\) to obtain the same conclusion eventually. At \(q=2\) the divided odd unit is a square modulo 8 once \(v_2(N)\ge v_2(c)+3\). Removing square factors preserves these conclusions. Thus \(D_m\) is a negative fundamental discriminant with \(D_m\equiv1\bmod8\), and \((D_m/q)=1\) at every odd prime \(q\le n\).

Set \(C=8/3\) and \(Y=\exp(C)T/n\). Fix a discriminant \(D\) with \(|D|\le Y\) occurring among the labels, and put \(b=|\operatorname{sf}(-|c|D)|\), the positive squarefree part of \(|Y_m|\), uniquely determined by \(D\). In particular \(b\le |c|Y\). For the labels with this class, writing \(w=|m|\), there are distinct positive square root magnitudes \(z_w\) satisfying
\[
                     z_w^2=b\big((w-\sigma)N-|c|\big).
 \tag{3}
\]
They determine distinct roots in absolute value because the right side is strictly increasing in \(w\).

We assign a sign pattern to each root. For \(q\le n\), set \(a_q=v_q(c)\), \(L_q=v_q(N)-a_q\) and note \(L_q\ge1\) eventually. All roots have the same valuation \(h_q=(v_q(b)+a_q)/2\), since \(v_q(|Y_m|)=a_q\) for every label. After dividing a root by \(q^{h_q}\), its square is congruent to the same unit modulo \(q^{L_q}\), because the difference of two unnormalized squares is \(bN(w-w')\). At odd \(q\), there are exactly two possible normalized roots, opposite to each other modulo \(q^{L_q}\).

Choose the sign of each integer root globally so its normalized odd part at 2 agrees with a fixed reference root modulo \(2^{L_2-1}\). This is possible since two odd roots of the same square modulo \(2^{L_2}\) agree up to sign modulo \(2^{L_2-1}\). At each odd \(q\le n\), label the resulting normalized root by \(+\) or \(-\) relative to any one of the signed roots. There are at most \(2^{\pi(n)-1}\) possible patterns. If two signed roots have the same pattern, their difference is divisible by
\[
                   2^{L_2-1}\prod_{3\le q\le n}q^{L_q}
                   =\frac{N}{2|c|},
 \tag{4}
\]
where the product is over odd primes. Restoring the common removed factors \(q^{h_q}\) only increases divisibility.

On the other hand the absolute difference of any two signed roots is bounded by
\[
       2\sqrt{bN(T+1)}\le2\sqrt{|c|\exp(C)N T(T+1)/n}
       \le (1+o(1))\frac{2\exp(C/2)}{100|c|}N
       <\frac{N}{2|c|}.
\]
Here we used the specified scale of \(T\) and \(C=8/3\). The difference is nonzero by distinct absolute magnitudes. This contradicts (4). Hence the sign patterns are injective, giving the uniform bound
\[
                  \#\{m:D_m=D\}\le 2^{\pi(n)-1}\qquad (|D|\le Y).
 \tag{5}
\]
This elementary large-modulus spacing is stronger in the present regime than a general squares-in-progressions estimate.

## 3. Counting the small discriminants by CRT

Let \(Q=8\prod_{3\le q\le n}q\) over odd primes. By the prime number theorem \(\log Q=O(n)\), whereas \(\log Y=(1/2+o(1))n\log n\); in particular \(Q=o(Y)\). The positive integers \(d=|D|\le Y\) representing eligible negative \(D\) lie in a single class modulo 8 and in exactly \((q-1)/2\) allowed classes modulo each odd prime \(q\le n\), since \((-d/q)=1\). The Chinese remainder theorem gives an upper bound for their number, not even requiring squarefreeness:
\[
 \begin{aligned}
 K
 &\le (Y/Q+1)\prod_{3\le q\le n}(q-1)/2\\
 &=(1+o(1))\,\frac{Y}{8}\,2^{-(\pi(n)-1)}
                     \prod_{3\le q\le n}(1-1/q).
 \end{aligned}
\]
Multiply by (5) and use Mertens' product asymptotic. The number of labels with \(|D_m|\le Y\) is at most
\[
      (1+o(1))\frac{Y e^{-\gamma}}{4\log n}
    = \left(\frac{e^{C-\gamma}}4+o(1)\right)\frac{T}{n\log n}
    < (2.1+o(1))\frac{T}{n\log n}.                \tag{6}
\]
Here \(\gamma\) is Euler's constant. The strict last numerical inequality follows already from \(\gamma>0.56\). Crucially we used the full Mertens product, rather than discarding the \(1/\log n\) factor in the CRT density.

## 4. Private parity primes and the near-factorial rank

For each label define
\[
                 A_m=\sum_{\substack{q\le T\\q\mid D_m}}\log q
\]
with prime \(q\). None of \(q\le n\) occur. For \(n<q\le T\), \(q\mid D_m\) implies the one affine residue equation \(q\mid(m-1)N-c\); thus at most \(T/q+1\) labels can contribute that prime. By the classical prime number theorem (including its classical error term for the convergent constant in the logarithmic prime harmonic sum),
\[
 \begin{aligned}
  \sum_m A_m
   &\le T\sum_{n<q\le T}\frac{\log q}{q}
                         +\sum_{n<q\le T}\log q\\
   &\le T\big(\log T-\log n+1+o(1)\big).
 \end{aligned}
\]
Indeed \(\sum_{q\le x}\log q/q=\log x+\text{constant}+o(1)\) and \(\sum_{q\le x}\log q=(1+o(1))x\).

Set \(\kappa=1/100\) and apply Markov's inequality at threshold \(\log Y-\kappa=\log T-\log n+C-\kappa\). At least
\[
 \left(2(C-\kappa-1)+o(1)\right)\frac{T}{n\log n}
   = (3.3133\ldots+o(1))\frac{T}{n\log n}
 \tag{7}
\]
labels have \(A_m<\log Y-\kappa\), since \(\log T\sim n\log n/2\). Excluding \(m=1\) costs at most one. Remove the small-discriminant labels in (6); also remove those violating the defining \(e\)-power-free condition above \(n\). Their number is at most
\[
                T\sum_{q>n}q^{-e}\le T\sum_{q>n}q^{-2}
                      =(1+o(1))\frac{T}{n\log n},
\]
by the prime number theorem and partial summation. The coefficient in (7), minus \(2.1+1\), remains strictly positive. Thus \(\gg T/(n\log n)\) labels belong to \(\mathcal L\), have \(|D_m|>Y\), and \(A_m<\log Y-\kappa\).

For every retained label, the product \(D'_m\) of primes greater than \(T\) dividing \(D_m\) exceeds \(\exp(\kappa)>1\), so it includes at least one prime bigger than \(T\). These prime sets are pairwise disjoint: any shared prime \(q>T\) divides both \(Y_m,Y_{m'}\) and hence \(N(m-m')\), impossible for distinct same-sign labels with \(|m-m'|<T\). Also \(q>T>n,|m|,|c|\), so these primes occur to odd valuation in \(C_m=NmY_m\) and in no other bank class. The retained classes are therefore independent in \(\mathbb Q^\times/\mathbb Q^{\times2}\), and each product of \(s\) distinct retained classes has at least \(s\) private primes greater than \(T\) in its squarefree kernel. The bank rank is at least a constant times \(T/(n\log n)\gg_c\sqrt{N/n}/\log n\). Its associated multiquadratic degree is \(2^{\mathrm{rank}}\). Equation (1) holds by the forward local test, completing the proof.

All estimates on the omitted labels are uniform in \(e\ge2\), so the depth can also grow with \(n\). For very large \(e\) the converse prime range may be empty; the forward implication does not change.

## Scope

An actual square owner of a fixed factorial shift therefore satisfies independent splitting conditions of near-factorial rank, and the larger explicit bank exactly tests depth across a large prime range. But this theorem does not bound the least prime splitting in these particular fields. Their conductors are huge, and the full-bank test is an equivalent formulation of the local condition, not an independent reason it cannot occur. No arbitrary isolated square owner is excluded by this argument. Erdős #1102's fixed-shift squarefree-infinitude gap remains open.
