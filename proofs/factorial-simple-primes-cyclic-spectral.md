# A direct multipoint spectral bound for simple primes in shifted factorials

*AI-assisted proof note. We apply the checked degree-six cyclic spectral inequality, not the full abc theorem. The [checked-abc bound](factorial-radical-deficit-checked-abc.md) is stronger asymptotically. This independent route does not prove that any fixed translate is squarefree infinitely often.*

Put \(N=n!\) and
\[
 {\cal P}_1(N+c)=\prod_{\substack{p>n\\v_p(N+c)=1}}p .
\]
Define
\[
 A_0=(3/4)^{1/8}+12^{-1/8},\qquad
 B_0=1-\sqrt{1-A_0^2/4},\qquad
 \alpha=B_0-\tfrac13=0.1380135165\ldots .
\]
For every nonzero integer \(c\) with \(2|c|\le N\), the uniform bound
\[
 \log {\cal P}_1(N+c)\ge
 \alpha\log N-O\!\left(n+\log(2|c|)\right)
\tag{1}
\]
holds. In particular, for fixed \(c\) (also uniformly for \(\log(2|c|)=o(\log N)\)) there is a prime of valuation exactly one at least \((\alpha-o(1))n\log n\) on every sufficiently large row. Any squared prime divisor is accordingly at most \((n!)^{(1-\alpha)/2+o(1)}\).

For comparison, [Kohahimn's Kummer argument](https://github.com/robertkohahimn/kummer-spectral-diophantine/blob/main/paper/main.tex) obtains a larger coefficient for the two unit shifts from a different spectral input. Here the point is a short application of the [pinned cyclic global theorem](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/Beal/Cyclic/Bridge.lean) and its [full multi-point statement](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/Beal/Cyclic/Global.lean). Its local conditions are those in [the pinned local definitions](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/Beal/Cyclic/Local.lean), also written out in [Tariolle, §2](https://arxiv.org/html/2612.26449v1). Tariolle's displayed Proposition 2 is the one-point version; the proof here needs the average over two indices provided by the full theorem. The new consequence is not claimed to be Lean-formalized.

## Two signs at once

Write \(u=N/c,\ v=u+1,\ x=\sqrt{u},\ y=\sqrt v,\ t=y+x\). Then \(t^{-1}=y-x\). The two ratios are \(t\) and \(-t\), represented by \((\sqrt t,1/\sqrt t)\) and \((-\sqrt t,1/\sqrt t)\). Use the inverse-stable set \(\{t,-t,t^{-1},-t^{-1}\}\), which is Galois-stable and has no \(0\) or \(\pm1\), since \(u,v\ne0\). Take all finite caps zero: the numerator and denominator at each index are reciprocal up to sign. At any finite embedding, their common contribution \(\mu\) as defined in the global statement is \(-|v_p(t)|/3\). At any complex embedding the two roots \(x,y\) are both real or both imaginary, because \(u,v\) have the same sign. Hence
\[
 |t|+|t^{-1}|=2\sqrt{\max(|u|,|v|)},\quad
 \log(|\sqrt t|^{2/3}+|1/\sqrt t|^{2/3})\le\tfrac16\log|u|+O(1).
\]
Take the absolute constant large enough to satisfy the archimedean threshold \(A\ge9\).

Use the hexagonal shape and write \(a_+=(3/4)^{1/8}\), \(a_-=12^{-1/8}\). For a spectral parameter \(q>1\), the coefficient per valuation unit for a short or long active flag with matching jet parameters is
\[
 \beta_s(q)=\frac{a_s\sqrt q-1}{q-1}\quad(s=+,-).
\]
Take \(\sqrt q=(2+\sqrt{4-A_0^2})/A_0\). This maximizes the sum of the two coefficients and gives \(\beta_+(q)+\beta_-(q)=B_0\).

## Local estimates at every embedding

We use the approximate-derivation jet conventions of Tariolle §2. A nonzero rational \(w\) has \(v_p(Dw)\ge v_p(w)-1\), and a rational unit has \(v_p(Dw)\ge0\). Indeed integer derivatives are integral by repeated approximate addition and \(v_p(D1)\ge0\); approximate multiplication of \(p^k\) and the division rule give the rational claims. For a square root of \(w\) of valuation \(m\), approximate Leibniz gives derivative valuation at least \(m-1-v_p(2)\). For a rational unit at an odd prime the same square-root calculation instead gives derivative valuation at least zero.

At an odd \(p\ne3\) with \(k=v_p(u)>0\), \(y\) reduces to some \(\epsilon\in\{1,-1\}\). Then \(y-\epsilon=u/(y+\epsilon)\) has valuation \(k\) and derivative valuation at least \(k-1\), while \(x\) has valuation \(k/2\) and derivative valuation at least \(k/2-1\). Thus \(t-\epsilon\) and \(-t+\epsilon\) have valuation \(k/2\) and the same uniform lower derivative bound \(k/2-1\). The two indices hit opposite flags irrespective of the choice of embedding. When \(k\ge2\) use both jet-score parameters \((k-2)/2\), giving average gain \(B_0(k-2)/2\) across the two indices. For \(k=1\) both light clauses permit \(-1/2\). The two ratios and their representing coordinates are units here, so \(\mu=0\).

At odd \(p\ne3\) with \(k=v_p(v)>0\), \(x\) is an unramified unit square root and \(y\) has valuation \(k/2\). The ratios \(\pm t\) are units with derivative valuation at least \(\min(0,k/2-1)\), by approximate addition. The inactive clause thus permits average gain \(-1/2\) at \(k=1\), and zero for \(k\ge2\). If both \(u\) and \(v\) are units at an odd \(p\ne3\), use the inactive unit jet with derivative bound zero. At 2 and 3 when \(u,v\) are integral, both ratios have unit valuation and derivative valuation at least \(-2\), so the inactive clause permits the constant gain \(-3\). Discarding any otherwise positive factorial contribution at these two primes costs only \(O(n)\).

At denominator primes \(v_p(u)=v_p(v)=-d<0\), the derivatives of \(x,y\), and thus \(t\), have valuation at least \(-d/2-2\); since both \(t,t^{-1}\) have valuation at least \(-d/2\), we have \(|v_p(t)|\le d/2\). In the inactive clause write \(m=v_p(t)\) and take defect parameter \(m+d/2+2\), a nonnegative quantity at most \(d+2\). This permits each local gain \(-d-3\). Adding the common contribution \(\mu\ge-d/6\), one can use the average target \(g(p)=-2d-4\). The sum of these costs weighted by \(\log p\) is \(O(\log|\operatorname{den}(u)|)\). Every choice is uniform in the embedding.

## Summation and consequences

Let \(S_v=\sum_{v_p(v)=1}\log p\). The primes where \(v_p(u)>0\) are at most \(n\), and their local losses from \(B_0v_p(u)/2\) cost \(O(\vartheta(n))\), apart from the indicated \(O(n)\) loss at 2 and 3. Applying the two-index global theorem gives
\[
 \tfrac{B_0}{2}\log|\operatorname{num}(u)|-\tfrac12S_v
        -O\!\left(n+\log|\operatorname{den}(u)|\right)
 \ \le\ \tfrac16\log|u|+O(1).
\]
Since \(\log|u|=\log N-\log|c|\) and \(\operatorname{den}(u)\) divides \(|c|\), this bounds \(S_v\) below by the right side of (1). Primes \(p>n\) dividing \(N+c\) do not divide \(c\), so their valuation in \(v\) is unchanged. Removing the contribution from primes at most \(n\) costs at most \(\vartheta(n)=O(n)\). This proves (1). The prime number theorem gives the asserted lower bound for the largest simple prime.

For a fixed finite shift menu, the same leading logarithmic mass can be made private to a given label within any block of \(H=o(\sqrt n)\) rows. A common prime for distinct labels \((j,c),(k,d)\), \(j\le k\), divides \(d-c\prod_{i=j+1}^k i\). This integer is nonzero for large \(j\), or is just \(d-c\) on a common row. Summing the log heights of these differences loses \(O((H+1)^2\log n)=o(\log n!)\) from the available valuation-one product.

There is also a direct all-size cofactor implication, without the full abc input. A cofactor \(D=(n!+c)/Q\) with a powerful divisor denominator \(Q\) retains every valuation-one prime and hence \(D\ge(n!)^{\alpha-o(1)}\). For two distinct labels with different indices, this exceeds the [whole-gcd bound](factorial-untwisted-power-class-separation.md#whole-gcd-bound) \(\exp(O(m\sqrt{\log m}))\) at the later index \(m\), so the cofactors cannot be the same. At the same index distinct shifts have bounded gcd, and within one label the cofactor determines its denominator. Thus the [exact rational cofactor screens](factorial-rational-cofactor-class-centers.md) can use global injectivity as well as their other hypotheses. This direct proof does not exclude intermediate isolated prime squares.

## An explicit cutoff for powerful unit shifts

For \(c=\pm1\), the same direct argument shows that **neither shifted factorial is powerful for \(n\ge22000\)**. No calculation below that cutoff is claimed here. To get this explicit statement we retain the leading weights at 2 and 3 and set \(q=3\), writing \(B=(A_0\sqrt3-2)/2\), so \(0.470<B<0.472\).

For \(k=v_2(u)\ge4\), choose the root sign \(\epsilon=\pm1\) for which \(v_2(y+\epsilon)=1\) and \(v_2(y-\epsilon)=k-1\); these valuations follow from the product \(u\) and the difference 2. Since \(y\) is a unit and \(v\) a rational unit, the square identity gives \(v_2(Dy)\ge-1\). Applying the quotient rule to \(y-\epsilon=u/(y+\epsilon)\) gives derivative valuation at least \(k-3\). Consequently \(t-\epsilon\) and \(-t+\epsilon\) have valuation \(k/2\) and derivative valuation at least \(k/2-2\). Use local jet valuation \(k/2-1\) and score parameters \((k-4)/2\); the two-index average is at least \(B(k-4)/2\). For \(p=3\) and \(k=v_3(u)\ge5\), retain parameters \((k-5)/2\) in the ordinary odd-prime argument, giving at least \(B(k-5)/2\). This changes the earlier ordinary-prime losses by less than \(2\) in total.

At the other factorial primes of exponent one (exactly \(n/2<p\le n\)), the local loss from \(B k/2\) is \((B+1)/2\), and at exponent at least two it is \(B\). The archimedean bound can be taken to be \(A=9+\log2+\tfrac16\log(2n!)\). With \(q=3\), \(R\) of size four, and the hexagonal correction and budget in Proposition 2, doubling the total archimedean and exceptional-prime overhead costs less than 50. Therefore the proof above gives
\[
 \log{\cal P}_1(n!\pm1)\ge
 (B-\tfrac13)\log(n!)
 -(1+B)\vartheta(n)+(1-B)\vartheta(n/2)-50 .
\tag{2}
\]
For \(22000\le n\le 10^8\), [Rosser–Schoenfeld, Theorem 18](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf#page=9) gives \(\vartheta(n)<n\) and \(\vartheta(n/2)>n/2-2.05282\sqrt{n/2}\). Together with \(\log(n!)\ge n(\log n-1)\), the right side of (2) is bounded below by
\[
 (0.470-\tfrac13)n(\log n-1)-1.209n-0.78\sqrt n-50>0 .
\]
For \(n>10^8\), use the upper bound \(\vartheta(n)<1.01624n\) from their Theorem 9 and omit the positive \(\vartheta(n/2)\) term. Again (2) is positive. Thus each of these two factorial shifts has at least one simple prime above the cutoff, regardless of whether it also has square divisors.

## Exact finite certificate down to 16,302

The same two-index argument gives a simple prime in **each** of \(n!-1\) and \(n!+1\) for every \(n\ge16{,}302\). We need only improve (2) on \(16{,}302\le n\le22{,}000\); the preceding proof covers the entire tail.

Set \(q=13/4\), and now write \(B=(A_0\sqrt q-2)/(q-1)\). Both individual flag coefficients are positive, so the local proof and the two Chebyshev weights in (2) are unchanged with this new \(B\). The explicit losses relative to the ordinary accounting are at most \(B\log2+\tfrac32 B\log3\) before doubling: the parameters are \((k-4)/2\) at 2 and \((k-5)/2\) at 3 instead of \((k-2)/2\).

With all caps zero one can take \(A=\log2+\tfrac16\log(2N)\), since this already exceeds 9 in the stated finite range. The [pinned multi-point global statement](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/Beal/Cyclic/Global.lean) has overhead \(\tfrac12\log3+\max(0,\log(6)+\mathrm{budget}(q))\) for the four-element hexagonal set, with \(\mathrm{budget}(q)=2(1+q/(q-1))\log q-2\log(q-1)-4.83\). Here \(\mathrm{budget}(13/4)<-0.6\), using \(\log(13/4)<1.179\) and \(\log(9/4)>0.810\). After doubling the total constant beyond \(\tfrac13\log N\) is bounded by
\[
 (\tfrac73+2B)\log2+(1+3B)\log3
   +2\max(0,\log6+\mathrm{budget}(13/4))<8 .
\]
Thus (2) holds in the finite range with this \(B\) and with 8 in place of 50.

The [integer verifier](../checks/factorial-unit-shift-spectral-cutoff.py) certifies \(0.4713460<B<0.4713461\) by interval bracketing of square and eighth roots, and evaluates conservative bounds for every row. For logarithms it uses binary normalization and the first 20 terms of \(2\sum_{j\ge0}z^{2j+1}/(2j+1)\), where \(0\le z\le1/3\); the discarded tail is less than one unit at scale \(10^{16}\). It checks all 5,699 rows without floating-point arithmetic. The minimum certified lower bound is greater than 1 and occurs at \(16{,}302\). A separate [preprint by Dave Goel](https://hexagonmath.org/2612.02373v1) gives an earlier finite cutoff with another spectral construction. This tighter cutoff on powerful unit shifts is not a cutoff on square divisors and leaves the squarefree question open.


## Optimized local jet gains and a uniform smaller cutoff (21 December)

The earlier direct proof chose the two score parameters equal. Optimizing them separately significantly improves the explicit cutoff and works for a whole linear-size menu of genuine shifts:

* For **every \(n\ge5127\) and every nonzero integer \(|c|\le80\)**, \(n!+c\) has a prime \(p>n\) of valuation exactly one.
* For every \(n\ge5129\), the same conclusion holds simultaneously for \(0<|c|\le n/3\).
* For every \(n\ge5131\), it holds simultaneously for \(0<|c|\le n\).

Thus the unit-shift cutoff improves from 16,302 to 5,127. Both shifted factorials are not powerful above that cutoff (and the other statements give a simple prime outside the entire factorial radical). As before, a number with a simple prime may also have a different squared prime, so these are not squarefree-infinitude results.

### Local optimization

Use the same two reciprocal ratios and the hexagonal shape as in the preceding proof, with
\[
 q=\frac{84}{25},\qquad A_+=\sqrt q\,(3/4)^{1/8},\quad A_-=\sqrt q\,12^{-1/8}.
\]
Here \(q\) is the spectral parameter, not a physical prime. Both \(A_s>1\). For a flag of depth \(M\ge1\), choose the jet parameters
\[
 d=M-1,\qquad c_{\rm jet}=\min\left(M,\frac{d(1+A_s^2)}2\right).
\]
These obey \(0\le d\le c_{\rm jet}\le M,\ d\le M-1\), exactly the constraints in the [pinned cyclic local theorem](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/Beal/Cyclic/Local.lean). At \(M=1\) use \(c_{\rm jet}=d=0\). Define its score
\[
 G_s(M)=\frac{2\big(A_s\sqrt{d(2c_{\rm jet}-d)}-c_{\rm jet}\big)}{q-1}.
\]
Indeed, for fixed \(d\), the score is concave in the first jet parameter, with derivative proportional to \(A_s d/\sqrt{d(2c_{\rm jet}-d)}-1\); the displayed choice maximizes it. In particular it is no smaller than the earlier choice \(c_{\rm jet}=d\).

Let \(u=n!/c,\ v=u+1\). For the shifts and rows under consideration \(u\) is an integer of either sign and \(v\) has the same sign. Write \(k=v_p(u)\). At ordinary primes \(p\ge5\) with \(k\ge2\), take \(M=k/2\) at both flags; the sum of the two local gains is
\[
 S_p(k)=G_+(k/2)+G_-(k/2).
\]
For \(k=1\) put \(S_p(1)=-1\), using the light clause, and put \(S_p(0)=0\) as the numerator contribution. The previous local derivative argument applies unchanged.

At \(p=2\) use \(m'=k/2-1\) in the jet bound as in the earlier proof (actual flag valuation at least \(k/2\), derivative valuation at least \(k/2-2\)). Both depths are \(m'\), with no wild contribution for the hexagonal shape at 2. Thus use
\[
 S_2(k)=G_+(k/2-1)+G_-(k/2-1).
\]
At \(p=3\), the exact jet parameter is \(m=k/2\), the wild and determinant parameters are respectively \(1\) and \(1/2\), and the short-flag content is \(1/2\), the long-flag content zero. Therefore
\[
 S_3(k)=1+G_+(k/2-3/2)+G_-(k/2-1/2).
\]
These formulas require \(k\ge4\) at 2 and \(k\ge5\) at 3; those hypotheses hold with enormous margin after removing any of the stated divisors \(c\) from the factorial. The condition on the wild active flag, \(1/2<m-1\), also holds. All these are the sums of the two gains, so they can be used after doubling the averaged global inequality.

At the primes dividing \(v\) the same inactive estimate as in the preceding proof applies: the doubled gain is at least \(-1\) for an exact-one prime and at least zero for other powers. In our finite ranges the primes 2 and 3 divide \(u\) to high depth and are never among these inactive primes. This obtains the simple-prime sum, not the whole radical.

### A sharper archimedean budget

Keep the same reciprocal representation \((\sqrt t,1/\sqrt t)\), up to the sign change, where \(t=\sqrt{v}+\sqrt u\). Its archimedean maximum magnitude, allowing inversion, is \(T=\sqrt{|u|}+\sqrt{|v|}\). Consequently,
\[
 \log(T^{1/3}+T^{-1/3})
 \le \frac16\log|u|+\frac13\log2
       +\frac16\log(1+1/|u|)+|u|^{-1/3}.
\]
For the indicated ranges \(|u|\) is far above \(10^{12}\), so
\[
 A=\frac16\log|u|+\frac13\log2+\frac1{1000}
\]
is a valid upper bound and exceeds 9. All cap values remain zero. Doubling the global overhead gives the constant beyond \((1/3)\log |u|\)
\[
 C_{\rm arch}=\frac23\log2+\frac1{500}+\log3+
 2\max(0,\log6+\mathrm{budget}(q))<3.81.
\]
The strict numerical comparison is checked by exact rational log intervals in the verifier below. The rational spectral-weight brackets, slope bound and log/overhead arithmetic are additionally [kernel-checked in Lean 4.29.0](../formal/FactorialOptimizedSpectral/BUILDING.md); the analytic proof and entire finite cutoff are not formalized in that file.

It follows from the same [Lean-checked global cyclic inequality](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/Beal/Cyclic/Global.lean) that
\[
 \sum_{v_p(v)=1}\log p
 \ \ge\ \sum_{p\le n} S_p(v_p(u))\log p-\tfrac13\log|u|-3.81.
 \tag{3}
\]
For any prime \(p>n\) we have \(p\nmid c\), so its valuation in \(v\) is exactly its valuation in \(n!+c\). For \(|c|\le80\) and \(n\ge5127\), every prime up to \(n\) divides \(u\), hence \(v\) has no prime factors up to \(n\) and (3) directly lower bounds the simple-prime logarithmic mass above \(n\).

### Comparing with the unit-shift bound

The same inequality gives the linear-size shift ranges without checking every individual shift. Put \(x=|c|\le n\), which ensures \(x\mid n!\). The optimized \(G_s(M)\) is linear with slope \((A_s^2-1)/(q-1)\) until the optimum reaches \(c_{\rm jet}=M\); afterwards
\[
 G_s(M)=\frac{2(A_s\sqrt{M^2-1}-M)}{q-1}
\]
has decreasing derivative, agreeing at the transition with the preceding slope. In units of the factorial valuation \(k=2M\), the total slope of the two scores is therefore at most
\[
 D=\frac{A_+^2+A_-^2-2}{2(q-1)}<\frac58 .
\]
The same bound applies to the translated depth parameters at 2 and 3 (the wild content term is constant). At an ordinary prime the jump from \(k=1\) to \(k=2\) has size 1; for other increases from \(k\ge2\) the slope bound applies.

For any prime dividing \(x\), let \(a=v_p(x)\). If \(a\ge2\), then \(n\ge p^a\) gives \(v_p(n!)\ge2a\) in our range (for \(p=2,a=2\) use \(n\ge8\)); if \(a=1\) and \(p\le n/2\), then \(v_p(n!)\ge2\). Consequently \(v_p(u)\ge1\) for all such primes. The only possible prime completely removed from the numerator is \(p>n/2\) in the case \(x=p\) itself, whose original \(k=1\) contributed \(-\log p\) to (3). In this exceptional case, subtracting at most \(\log p\) for a possible small simple prime of \(v\) is offset by removal of that old \(-\log p\) term. Thus the lower bound for primes \(>n\) loses at most \(\log x\) in the local sum relative to the unit-shift case. The archimedean term decreases by \((1/3)\log x\), so the total loss is at most \((2/3)\log x\).

When \(x\le n/3\), every affected prime leaves \(v_p(u)\ge2\): if \(a=1\) then \(p\le n/3\) gives the old \(k\ge3\), and if \(a\ge2\) use \(k\ge2a\). There is no exceptional small prime in \(v\). Therefore the total loss is at most
\[
 \left(\frac58-\frac13\right)\log x=\frac7{24}\log x.
\]

### Exact finite checks and the tail

The [optimized exact arithmetic verifier](../checks/factorial-optimized-spectral-cutoff.py) uses integer logarithm intervals (the same atanh series as the earlier verifier), rational eighth-power comparisons for \(A_s\), and lower integer square roots to evaluate \(G_s\). No floating-point comparison is used. It checks **1,349,920** pairs \((n,|c|)\), covering both signs and the entire range \(5127\le n\le22000,\ 1\le|c|\le80\). The minimum lower bound is positive, above \(0.00248\), at \(n=5127,\ |c|=79\). It also checks the unit-shift lower bound after subtracting \((7/24)\log(n/3)\) for \(5129\le n\le22000\), and \((2/3)\log n\) for \(5131\le n\le22000\); both are strictly positive throughout these ranges.

For \(n\ge22000\) we may use the preceding unoptimized estimate with spectral \(q=13/4\) and constant 50. Its ordinary score has slope \(B<1\) away from the jump of size 1 at \(k=1\) to 2; the wild scores in the relevant ranges also have slope \(B\). The preceding comparison for all \(x\le n\) therefore remains valid with loss at most \((2/3)\log n\). For \(22000\le n\le10^8\), the lower bound
\[
 (0.470-\tfrac13)n(\log n-1)-1.209n-0.78\sqrt n-50-\tfrac23\log n
\]
is positive at \(n=22000\) (by more than 280), and its ratio to \(n\) increases thereafter. For \(n>10^8\), omitting the nonnegative half-range Chebyshev term and using \(\vartheta(n)<1.01624n\) gives
\[
 (0.470-\tfrac13)n(\log n-1)-1.472\cdot1.01624n-50-\tfrac23\log n>0 .
\]
This completes all three claims with the usual checked spectral-height input. In particular the finite arithmetic is certified independently of the conditional heuristic use of prime-factor searches for the unresolved lower rows in Erdős #936.


### Divisor shifts at much larger heights

The earlier equal-score version also has a useful divisor-shift consequence, independent of the preceding finite optimization. Let \(0<|c|\mid N=n!\) with \(2|c|\le N\), so \(u=N/c\) is a nonzero integer with \(|u|\ge2\). For any prime \(p\ge5\) dividing \(u\), the original doubled gain is \(-1\) if \(k=v_p(u)=1\), and \(B(k-2)\) if \(k\ge2\), where \(B=B(13/4)=0.471346095\ldots\). In either case it is at least \(Bk-(1+B)\). All these primes are at most \(n\). For any \(p\le n\) not dividing \(u\), the possible loss from a simple factor of \(v=u+1\) when restricting to primes above \(n\) is at most \(\log p\), also within the same \((1+B)\) allowance. At the two wild/small primes the earlier estimates lose only a bounded additional constant in comparison with \(Bk\): for sufficiently large \(k\) use their active gains, and for bounded \(k\) the inactive estimates suffice. The archimedean parameter can be enlarged to 9 if needed at bounded \(|u|\); this again changes only an absolute constant.

Consequently the same checked inequality gives, with an absolute implied constant,
\[
 \log{\cal P}_1(N+c)\ \ge\
 (B-\tfrac13)\log(N/|c|)-(1+B)\vartheta(n)-O(1) . \tag{4}
\]
In particular, since \((1+B)/(B-1/3)<11\), for all sufficiently large \(n\) this direct spectral method gives a simple prime above \(n\) for **every** divisor shift \(0<|c|\mid n!\) with \(|c|\le n!e^{-11n}\). The checked rational abc method gives stronger asymptotic radical estimates; this consequence records the uniform divisor range available from the direct cyclic bound alone. It is again a simple-prime assertion, not absence of squared prime factors.
