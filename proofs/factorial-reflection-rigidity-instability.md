# Exact reflection rigidity and near-total instability for factorial lifts

*Proof note, December 2026. AI-assisted derivation. These results concern constrained local models, not the frequency of actual square divisors of shifted factorials.*

There is a sharp qualitative distinction between exact and approximate reflection of factorials modulo a prime power. Requiring the actual reflection at every row and imposing multiplicative prime inputs uniquely specifies the lifts. But even fixing the actual Wilson endpoint, preserving every tame residue, and imposing the actual reflection on all but a sublinear number of rows can leave almost every higher digit different.

## 1. Prior exact rigidity and a constructive form

The exact classification is already proved in [the one-missing-reflection note](factorial-one-missing-reflection.md) and in a related form [for Fermat-quotient digits](factorial-fermat-quotient-rigidity.md). We recall it to identify exactly which approximate condition is at issue, and give the coset reconstruction in the inhomogeneous case.

Let \(p\) be an odd prime and \(G\) an abelian group in which multiplication by \(p-1\) is injective. Suppose \(g:\{1,\dots,p-1\}\to G\) satisfies
\[
 g(ab)=g(a)+g(b)\quad(ab<p),\qquad g(p-n)=g(n)\quad(1\le n<p).
\]
Then \(g=0\). More generally two truncated completely additive functions with the same prescribed differences \(f(p-n)-f(n)\) are identical, by applying the statement to their difference.

In fact for an arbitrary abelian target there is a complete classification: symmetric truncated completely additive functions are exactly the homomorphisms from \(\mathbb F_p^\times/\{\pm1\}\) into that target. To see this, use \(H=\{1,-1\}\) initially, and maintain \(g(hx)=g(h)+g(x)\) for \(h\in H\) and all residues \(x\), with products evaluated at the representatives in \([1,p-1]\). Let \(q>1\) be the least positive representative outside \(H\). Each coset has a least positive representative \(m<p/q\). Otherwise \(a=\lfloor p/m\rfloor<q\), hence \(a\in H\), and the positive remainder \(p-am<m\) would be in the same coset since \(-1\in H\), a contradiction. Equality \(m=p/q\) is impossible. For any \(x=hm\bmod p\) in that coset, truncated additivity at \(mq<p\) gives
\[
 g(qx)=g(h(qm))=g(h)+g(qm)=g(q)+g(x).
\]
The maintained identity thus extends to \(\langle H,q\rangle\), by composition (including inverses, using the finite order). At the end \(g\) is a homomorphism, trivial on \(-1\). Conversely any such homomorphism has the two required properties. The quotient has order \((p-1)/2\), so for the injective target the homomorphism must vanish.

This is also constructive. With a prescribed difference table, keep offsets \(d(m)\) inside each \(H\)-coset, normalized to zero at its least positive representative, and unknown coset values \(F(C)\), so \(f(m)=F(C)+d(m)\). Start with the given reflection differences for \(H=\{1,-1\}\). For \(q\) as above, choose \(m_C<p/q\) least. Then \(F(qC)-F(C)=f(q)-d(qm_C)\). Each cycle of length \(L\) determines \(L f(q)\), hence \(f(q)\) uniquely if a solution exists. The partial sums supply offsets on the merged cosets. The group at least doubles at every step. No unknown discrete logarithms or estimates on the order of 2 are needed for this determination statement.

The group \(1+p\mathbb Z/p^e\mathbb Z\), written multiplicatively, satisfies the injectivity hypothesis for every \(e\ge2\). The genuine Teichmüller-normalized units \(n/\omega(n)\) have ratio \(1-p/n\) between \(p-n\) and \(n\), since the Teichmüller lift \(\omega(n)\) of \(n\bmod p\) has \(\omega(p-n)=-\omega(n)\). They are therefore uniquely determined by these ratios plus truncated multiplicativity. In particular the usual Fermat quotient \(q_p(n)\) is the unique truncated completely additive function into \(\mathbb F_p\) with differences \(q_p(p-n)-q_p(n)=1/n\bmod p\). The familiar Fermat-quotient identities are reviewed by [Shparlinski, §2](https://doi.org/10.1090/S0002-9939-2011-11203-6); the subgroup argument above is the uniqueness proof.

For the factorial formulation, a change of the input lifts by unit factors \(g(j)\) (in additive notation for the principal unit group) changes the factorial lift at \(n\) by \(h(n)=\sum_{j\le n}g(j)\), with \(h(0)=0\). The exact Wilson reflection at every row is preserved if and only if \(h(n)+h(p-1-n)=h(p-1)\) at every \(n\), by taking ratios of the synthetic and genuine formulas. Subtraction of adjacent equations yields \(g(n)=g(p-n)\). Thus exact reflection forces all perturbations to vanish, even without prescribing the Wilson endpoint separately.

## 2. Changing almost every lift while fixing the Wilson endpoint

The approximate condition here differs from [omitting a few input reflection equations](factorial-lifts-multiplication-reflection.md#3-a-few-missing-reflection-equations-permit-different-square-lifts). Write \(D(n)=h(n)+h(p-1-n)-h(p-1)\) for the defect in the reflection of the **prefix factorial products**. Then \(D(n)-D(n-1)=g(n)-g(p-n)\), the defect of an individual input reflection. Few nonzero first differences do not imply few nonzero values of \(D\), since a nonzero defect can persist on a long interval. The previous constructions with only a few modified input reflections are not estimates for \(D\); the bounds below control the support of \(D\) itself.


For every sufficiently large prime \(p\) and any depth \(e\ge2\), there exist principal-unit changes of just two prime inputs such that:

- all factorial residues modulo \(p\) are unchanged;
- the entire Wilson endpoint modulo \(p^e\) is unchanged;
- Wilson reflection modulo \(p^e\) remains true at all but \(O(p^{80/99})\) rows;
- the factorial residues modulo \(p^e\) change at all but \(O(p^{80/99})\) rows.

The changes can be taken in the highest digit only, by using a perturbation generator \(t\) of order \(p\) in \(1+p\mathbb Z/p^e\mathbb Z\). Set \(a=\lfloor p^{19/99}\rfloor\), and take primes \(\ell\) strictly above \(p/a\) and \(s\) strictly above \(p/2\), within \(O((p/a)^{21/40})\) and \(O(p^{21/40})\) respectively. These exist by the [Baker–Harman–Pintz short-interval theorem](https://doi.org/10.1112/plms/83.3.532). Both squares exceed \(p\); the associated multiples can be counted without higher powers. Set \(g(\ell)=t,\ g(s)=-(a-1)t\), all other prime inputs zero, extending by complete additivity for arguments less than \(p\). Then
\[
 h(n)=t\left(\left\lfloor \frac n\ell\right\rfloor-(a-1)\mathbf 1_{n\ge s}\right).
\]
Write \(N=p-1\). Since \(0<a\ell-p=o(p/a)\), \(\lfloor N/\ell\rfloor=a-1\); also \(\lfloor N/s\rfloor=1\), so \(h(N)=0\). At \(n<s\) the only unchanged rows are those with \(n<\ell\); at \(n\ge s\) they have \(n\ge(a-1)\ell\). There is no wrap around the order \(p\) of \(t\). The number of unchanged rows is \(O(p/a)\).

For a prime input \(\lambda\) just above \(p/b\), for \(b=a\) or \(2\), write \(N=(b-1)\lambda+R\). The discrepancy
\(\lfloor n/\lambda\rfloor+\lfloor(N-n)/\lambda\rfloor-(b-1)\) vanishes unless the remainder of \(n\bmod\lambda\) exceeds \(R\). There are at most \(b(b\lambda-p)\) such rows. Counting the two inputs separately, the number of possibly defective reflections is
\[
 O\big(a^2(p/a)^{21/40}+p^{21/40}\big)
     =O(p^{80/99}).
\]
The unchanged count \(O(p/a)\) is of the same order. The model changes many real factorial residues because its inputs are synthetic; it does not contradict uniqueness with exact reflection at every row and does not assert any synthetic hit is an actual square. At any one prescribed row outside the unchanged set, varying \(t\) lets the top digit take every value, while preserving all lower digits. In particular at a genuine first-power contact \(n!\equiv\pm1\bmod p\) outside that set, the synthetic second digit can be chosen to make the row a square contact or not. This is freedom at one chosen row; the digits at different rows are not independent.


At depth two one may instead choose a single \(t\ne0\) that suppresses **all** synthetic square lifts of all first-power contacts in this central interval, for any fixed finite menu of nonzero shifts \(c\) (assuming \(p\nmid c\)). In fact there are \(O(p^{2/3})\) contact rows \(n!\equiv r\bmod p\) for each \(r\ne0\), uniformly in \(r\). If there are \(J\) contact rows, a positive proportion of adjacent gaps have length \(h\ll p/J\); such a gap requires \(\prod_{i=1}^h(n+i)-1\equiv0\bmod p\), with at most \(h\) starting residues. Summing over the short gaps gives \(J\ll(p/J)^2\). At each hit inside the changed interval the top digit has nonzero coefficient of \(t\), hence forbids at most one \(t\). Altogether \(O_{\mathcal C}(p^{2/3})<p-1\) choices are forbidden. The simultaneous suppression here is for synthetic lifts while retaining the prefix reflection off the stated small set; it proves no exclusion for genuine factorials.

## 3. A stronger exponent for almost all primes

On a relative density-one set of primes the two losses in §2 can both be made \(O(p^{12/17})\), unconditionally. On a block \(p\in[X,2X]\), use the common integer \(a=\lfloor X^{5/17}\rfloor\) and \(Y=X/a\). For all but \(o(X/\log X)\) integer numerators in that block, the interval \((p/a,p/a+h]\), \(h=4Y^{1/6}\), contains a prime. In fact [Zaccagnini's mean-square theorem](https://bibliotekanauki.pl/articles/1390756.pdf), with its \(\epsilon(x)=0\), bounds the measure of endpoints \(u\asymp Y\) whose backward length \(h/2\) interval contains no prime by \(O(Y(\log\log Y/\log Y)^2)\). If \((p/a,p/a+h]\) is empty then each endpoint in \([p/a+h/2,p/a+h/2+1/(2a)]\) gives such an empty subinterval. These endpoint intervals are disjoint over integer \(p\); multiplication of the measure estimate by \(2a\) gives \(o(X/\log X)\), hence the assertion even when restricting to prime numerators. Take \(s\) above \(p/2\) as before. The losses are \(O(X/a)\) and \(O(a^2h+X^{21/40})\), both \(O(X^{12/17})\); all inequalities concerning the floors and the input squares still hold with these parameters. The transfer does not merely assume that an unspecified density-one result for real centres persists when restricted to prime numerators; the measure bound is needed.
