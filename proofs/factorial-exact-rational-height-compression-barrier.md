# Exact rational-height compression barrier for a factorial

*AI-assisted proof note. This is an elementary optimization theorem about exact multiplicative representations of factorials. It rules out reducing the multiplicative rational-height budget in a logarithmic-form approach by splitting a factorial into many rational bases, even with arbitrary cancellation. It is not a bound on a p-adic valuation, the bounded-common-field-degree extensions below cover some algebraic bases, and it does not exclude a singleton square divisor of a shifted factorial.*

Let \(K\ge0\) be fixed, let \(d\mid n!\) be a positive integer with \(d\le n^K\), and put \(M=n!/d\), \(L=\log M\). For a nonzero rational number \(\alpha=a/b\) in lowest terms, \(b>0\), write
\[
 h(\alpha)=\log\max(|a|,b).
\]
Given a positive real \(B\), let \(M_{>e^B}\) denote the part of \(M\) supported on primes greater than \(e^B\).

Consider all finite exact representations
\[
 M=\prod_{j=1}^k\alpha_j^{b_j},
 \qquad \alpha_j\in\mathbb Q^\times,\quad b_j\in\mathbb Z,
\]
with no bound on the number of bases, their signs, denominators, heights, or the exponents. Define the normalized multiplicative height cost
\[
 P_B=\prod_{j=1}^k\max\{1,h(\alpha_j)/B\}.
\]

**Theorem.** For each fixed \(B>0\), uniformly over the indicated \(d\), for all sufficiently large \(n\) the exact minimum is
\[
 \boxed{\displaystyle \min P_B=\frac{\log M_{>e^B}}{B}.}
\]
The same conclusion is uniform for the growing normalizations \(B=\log J\), where \(J\) is an integer and, for any fixed \(\epsilon>0\),
\[
 2\le J\le\frac{\log n}{(\log\log n)^{2+\epsilon}}.
\]
In particular \(B=1\) gives the exact minimum \(\log(M_{\rm odd})\), where \(M_{\rm odd}\) is the odd part of \(M\). For the theorem's entire range this minimum is \((1+o(1))L/B\). Since a representation by \(M\) itself costs \(L/B\), arbitrary exact rational compression cannot improve this multiplicative height budget by a nonvanishing relative factor in that range.

## Proof

A base with \(h(\alpha_j)\le B\) costs 1 and its reduced numerator and denominator have absolute value at most \(e^B\). Consequently all such bases together are supported only on primes \(q\le e^B\), regardless of their number or exponents. This includes \(\alpha_j=\pm1\), whose support is empty. Call the other bases costly and discard factors with exponent zero. By taking the single costly base \(M_{>e^B}\) with exponent 1, and each smaller prime \(q\le e^B\) with exponent \(v_q(M)\), we attain the claimed candidate cost; for sufficiently large \(n\) that base has height greater than \(B\). This follows also from the top-prime interval estimate below.

It therefore suffices to analyze representations with \(P_B\le L/B\). Let \(r\) be their number of costly bases. As reduced rational heights are logarithms of positive integers, each costly factor in \(P_B\) is at least
\[
 g_B=\frac{\log(\lfloor e^B\rfloor+1)}{B}>1.
\]
For fixed \(B\), \(g_B\) is fixed. For \(B=\log J\), \(g_B=1+\delta\) with
\[
 \delta=\frac{\log(1+1/J)}{\log J}\asymp\frac1{J\log J}.
\]
Thus \(r\le \log(L/B)/\log g_B\), which is \(O_B(\log n)\) for fixed \(B\), and \(O(J\log J\log n)\) in the growing range. In either case \(r\) is bounded by a fixed power of \(\log n\).

Every prime \(n/2<q\le n\) not dividing \(d\) has \(v_q(M)=1\), and no free base can contain it for large \(n\). The prime number theorem gives total logarithmic weight \((1/2+o(1))n\) in this interval, while the primes lost to \(d\) have weight at most \(\log d\le K\log n\). Each surviving prime must occur in the reduced numerator or denominator of at least one costly base. For each rational base, the sum of logarithms of all its supporting primes is at most \(2h(\alpha_j)\). Consequently the costly bases are nonempty, and their largest height, denoted \(H\), satisfies \(H\gg n/r\), uniformly.

Fix a base \(\alpha_*\) of height \(H\). Dividing the cost by \(H/B\), the product of the normalized height factors of all *other* costly bases is at most
\[
 \frac{P_B B}{H}\le\frac{L}{H}\ll r\log n.
\]
Each such factor is at least 1 and therefore is individually at most this product. Their total height is thus \(O(B r^2\log n)\). Let \(S\) be the union of all primes supporting these other costly bases and the primes \(q\le e^B\) supporting the free bases. The logarithmic support weight is bounded by
\[
 W=\sum_{q\in S}\log q
 \ll B r^2\log n+\sum_{q\le e^B}\log q
 \le (\log n)^{C}
\]
for an appropriate constant \(C\), uniformly in the stated growing range (and with a constant allowed to depend on fixed \(B,K\) in the fixed range). In particular it is \(o(n)\).

There is a prime \(q\in(n/2,n]\) not in \(S\) and not dividing \(d\). At this prime the exact multiplicative relation reads \(1=b_*v_q(\alpha_*)\); both factors are integers, so \(b_*=\pm1\). At every other prime outside \(S\), the exact relation now says \(v_q(\alpha_*)=b_*v_q(M)\). All these valuations have the same sign, because \(M\) is a positive integer. They occur unopposed in the numerator or unopposed in the denominator of \(\alpha_*\), depending on \(b_*\). Hence
\[
 H=h(\alpha_*)\ge L-\sum_{q\in S}v_q(M)\log q.
\]

The loss is \(O(n\log\log n)\), uniformly. Indeed Legendre's elementary bound \(v_q(M)\le v_q(n!)\le n/(q-1)\) applies. Taking \(U=(\log n)^{C+2}\), split at \(q=U\); Mertens' prime sum \(\sum_{q\le U}\log q/(q-1)=\log U+O(1)\) bounds the small-prime contribution by \(O(n\log\log n)\), while the remainder is at most \(nW/(U-1)=O(n)\). Therefore
\[
 H\ge L-O(n\log\log n).
\]

If there were a second costly base, we would have
\[
 P_B\ge g_B\,H/B
 \ge \frac{g_B}{B}(L-O(n\log\log n))>L/B,
\]
a contradiction. For fixed \(B\) the final strict inequality follows from \(g_B>1\) and \(L\sim n\log n\). In the growing range it holds uniformly because \(\delta\log n/\log\log n\to\infty\), using \(J\le\log n/(\log\log n)^{2+\epsilon}\).

Thus exactly one costly base remains, with exponent \(\pm1\). Every prime greater than \(e^B\) is absent from the free bases, so the height of this costly base is at least \(\log M_{>e^B}\). The explicit representation already attaining this cost proves the exact minimum. The asymptotic comparison with \(L/B\) follows from the same weighted factorial loss estimate for the free prime set. This completes the proof.

## Scope for p-adic logarithmic forms

At an actual exterior prime \(p>n\), sufficiently large relative to fixed \(c\ne0\), an actual congruence \(p^2\mid n!+c\) can be viewed through the exact rational product \(n!/(-c)\equiv1\bmod p^2\). For fixed \(c\) its absolute factorial normalization \(n!/|c|\) is an integer once \(n\) is sufficiently large. The theorem shows that even rational-base representations with unrestricted integer exponents and large cancellations cannot make the product of normalized rational-height factors smaller than the stated exact optimum. The factor \(n\log n\) in this multiplicative budget is intrinsic, not an artifact of using the complete factorial as one base.

This does not optimize the *entire* bound in any particular p-adic logarithmic-form theorem: its constants, dimension, degree, residue-field factors and coefficient heights matter separately. Nor does it assert that such a method can never be strengthened by specially exploiting the actual factorial sequence. In particular it does not infer a bound on \(v_p(n!+c)\) from a lower bound on an auxiliary cost. It establishes only the stated obstruction to improving the rational multiplicative-height factor via exact rational compression. Arbitrary algebraic composita and identities depending only on congruences, rather than exact equalities, are outside this rational theorem. Fixed and bounded common fields are addressed next. The unrestricted fixed-shift squarefree-infinitude question remains open.


## Algebraic bases in a bounded-degree moving field

Use the absolute logarithmic Weil height \(h\) for algebraic numbers, agreeing with the rational height above, and now fix both \(B>0\) and a positive integer \(D\). Allow each representation's bases to lie in a single number field \(E\) of degree \([E:\mathbb Q]\le D\), which can vary arbitrarily with \(n\) and the representation. All other assumptions on the factorial and exponents stay unchanged. Then the exact minimum over this larger class is, for sufficiently large \(n\),
\[
 \boxed{\displaystyle \min_{[E:\mathbb Q]\le D}P_B
       =\frac{\log M_{>e^B}}{D B}.}
\tag{1}
\]
No assertion is made here about individually bounded degrees but an unbounded degree for their common compositum.

The upper bound follows by taking \(A=M_{>e^B}\) and the base \(A^{1/D}\) with exponent \(D\), together with the rational primes \(q\le e^B\) as free bases. Its height is \(\log A/D\) and its field has degree exactly \(D\) (Eisenstein at a surviving top prime with \(v_q(A)=1\)), though only the upper degree bound is needed.

For the lower bound it is important to use a base's **full prime-ideal support**, not merely the primes in the support of its norm, where cancellation could occur. For a number field \(E\) of degree \(D'\), use integer prime-ideal valuations \(v_{\mathfrak p}\) and all complex embeddings counted with their natural multiplicities. The height formula is
\[
 D'h(\alpha)
 =\sum_{\mathfrak p}\max(0,-v_{\mathfrak p}(\alpha))\log N\mathfrak p
  +\sum_{\sigma:E\hookrightarrow\mathbb C}\log^+|\sigma\alpha|.
\]
Applying the same formula to \(\alpha^{-1}\), whose height is the same, shows that the sum of \(\log p\) over all rational primes \(p\) at which some \(\mathfrak p\mid p\) has \(v_{\mathfrak p}(\alpha)\ne0\) is at most \(2D'h(\alpha)\). We also have \(h(N_{E/\mathbb Q}\alpha)\le D'h(\alpha)\) by the height product inequality over the embeddings, but this norm inequality cannot by itself identify the full support.

By Northcott's finiteness theorem there are only finitely many algebraic numbers of degree at most \(D\) and height at most \(B\). Thus the full rational-prime support of every free base is contained in a single finite set independent of \(E,n\). Northcott also gives a uniform gap \(g>1\) in the normalized height of a costly base: use finiteness for height at most \(B+1\) and the trivial separation for heights larger than \(B+1\).

Analyze a representation with \(P_B\le L/(DB)\). The same product argument as in the rational case gives \(r=O_{D,B}(\log n)\) costly bases. Every surviving top prime \(n/2<p\le n\), apart from the fixed free support, must occur in the full support of some costly base. Their combined height is therefore \(\gg n/D'\). The largest height \(H\) is \(\gg n/(Dr)\), and the product of all other normalized costly height factors is at most \(O(r\log n)\). Their total height, and hence their full rational-prime support weight together with the free support, are bounded by a fixed power of \(\log n\).

Choose an unshared top prime \(p\) outside that support and outside \(d\). In every prime ideal \(\mathfrak p\mid p\) of \(E\), the multiplicative identity gives
\[
 e(\mathfrak p/p)=b_*v_{\mathfrak p}(\alpha_*).
\]
Here \(\alpha_*\) is the largest-height base. Thus \(1\le |b_*|\le D'\le D\). At every rational prime outside the other bases' support, all the valuations of \(\alpha_*\) have one sign, and
\(b_*v_{\mathfrak p}(\alpha_*)=e(\mathfrak p/p)v_p(M)\).
Using \(\sum_{\mathfrak p\mid p}e(\mathfrak p/p)f(\mathfrak p/p)=D'\) in the height formula for \(\alpha_*\) or its inverse, and the weighted factorial support estimate already proved, gives
\[
 H\ge\frac{L-O_{D,B,K}(n\log\log n)}{|b_*|}
 \ge\frac{L-O_{D,B,K}(n\log\log n)}{D}.
\]
The uniform costly height gap now excludes two costly bases, and the same inequality excludes \(|b_*|<D\) under our assumed budget. Thus \(D'=D=|b_*|\).

It remains to identify the free bases, rather than merely their finite support. The union of ramification primes of the fields generated by all possible degree-at-most-\(D\), height-at-most-\(B\) numbers is finite, again by Northcott. Choose a top prime \(p\) outside this set, their nonunit support and the support of \(d\). For every \(\mathfrak p\mid p\) in \(E\) the preceding equality now forces \(e(\mathfrak p/p)=D\); in particular \(p\) is totally ramified in \(E\). If a free base generates a subfield \(F\subseteq E\) of degree \(s>1\), then multiplicativity of ramification indices and \(e(E/F)\le D/s\) force \(e(F/\mathbb Q)=s>1\) at the restricted prime. This contradicts the choice of \(p\). All free bases are therefore rational. Their support is exactly restricted to primes at most \(e^B\), as in the original rational argument.

Since \(\alpha_*^{b_*}=M/\prod_{j\ne *}\alpha_j^{b_j}\) is rational and the large-prime part of \(M\) occurs unopposed there, its rational height is at least \(\log M_{>e^B}\). The power identity \(h(\alpha_*^{b_*})=D h(\alpha_*)\) proves (1).

## A fixed number field cannot obtain the moving-field gain

If instead the common number field \(E\) is fixed independently of \(n\), and \(B>0\) is fixed, the leading minimum returns to \(L/B\), not \(L/(DB)\). In fact there is an explicit second-order formula in terms of the free bases of this one field.

Write \(D=[E:\mathbb Q]\), let \(G\subset E^\times\) be the subgroup generated by the finite set of all elements of height at most \(B\), and enumerate generators as \(\beta_1,\ldots,\beta_s\). Let \(\mathcal S\) be their finite full prime-ideal support. For \(\mathfrak p\in\mathcal S\) above the rational prime \(p\), put
\[
 A_{\mathfrak p,i}=v_{\mathfrak p}(\beta_i),\qquad
 w_{\mathfrak p}=\log N\mathfrak p,\qquad
 m_{\mathfrak p}=\frac{e(\mathfrak p/p)}{p-1}.
\]
Define the finite piecewise-linear minimization
\[
 C_{E,B}=-\frac1D\min_{x\in\mathbb R^s}
  \sum_{\mathfrak p\in\mathcal S}
    w_{\mathfrak p}\max\bigl((Ax)_{\mathfrak p},-m_{\mathfrak p}\bigr).
\tag{2}
\]
The minimum exists: this is a feasible linear program after introducing one auxiliary variable for each maximum; its objective is bounded below by the value obtained taking every term at its constant lower bound. Its value is nonpositive by testing \(x=0\), so \(C_{E,B}\ge0\).

Then uniformly over \(d\) as above,
\[
 \boxed{\displaystyle
 \min_{\alpha_j\in E}P_B
   =\frac{L-C_{E,B}n+O_{E,B,K}(\log n)}{B}.}
\tag{3}
\]
This is a fixed-field height theorem, not a p-adic logarithmic-form estimate.

Indeed a representation consisting of \(M\) costs \(L/B\). For representations at most that cost, repeat the full-support largest-base argument of the preceding section. When choosing the unshared surviving top prime, also exclude the finitely many primes ramified in the fixed field \(E\). Then \(e(\mathfrak p/p)=1\) at every prime above it, forcing \(b_*=\pm1\). The largest-height lower bound becomes \(H\ge L-O_{E,B,K}(n\log\log n)\). The fixed costly-height gap excludes a second costly base. Therefore the exact optimization for sufficiently large \(n\) reduces to \(\min_{u\in G} h(Mu)/B\): one direction reads the single costly base from the original identity, and the other uses \(Mu\) as that base and the free generators for \(u^{-1}\). At a surviving top prime outside the fixed free support, \(Mu\) has the same valuations as \(M\), so this base is indeed costly.

To evaluate this reduced problem, write \(u=\prod\beta_i^{a_i}\), \(a_i\in\mathbb Z\). Legendre's formula and \(d\le n^K\) give
\(v_{\mathfrak p}(M)=n m_{\mathfrak p}+O_{E,B,K}(\log n)\)
uniformly on the fixed finite set \(\mathcal S\). Using the height formula and replacing \(\log^+|M\sigma(u)|\) by its lower bound \(\log|M\sigma(u)|\), the product formula
\(\sum_\sigma\log|\sigma u|=\sum_{\mathfrak p}v_{\mathfrak p}(u)\log N\mathfrak p\)
then yields
\[
 D h(Mu)\ge D L+
 \sum_{\mathfrak p\in\mathcal S}w_{\mathfrak p}
  \max\bigl((Aa)_{\mathfrak p},-v_{\mathfrak p}(M)\bigr).
\]
The maximum function is 1-Lipschitz in either argument, uniformly in the other one, so replacing the second argument by \(-n m_{\mathfrak p}\) introduces \(O_{E,B,K}(\log n)\) total error, independent of the exponent vector \(a\). Scaling \(a\) by \(n\) and minimizing over all real vectors gives the lower bound (3).

For the upper bound fix a minimizing vector \(x_*\) in (2) and take \(a_i\) nearest integers to \(n(x_*)_i\). Those exponents are \(O_{E,B}(n)\), so \(\log|\sigma u|=O_{E,B}(n)\) for every embedding. Since \(L\sim n\log n\), every \(\log|M\sigma u|\) is positive for large \(n\). The preceding height inequality is then an equality. Rounding the fixed vector changes the objective by \(O_{E,B}(1)\), and the factorial valuation error is again \(O_{E,B,K}(\log n)\). This proves the matching upper bound and (3).

For example, over \(\mathbb Q\) this program simply removes the entire contribution of primes \(q\le e^B\); its constant is \(\sum_{q\le e^B}\log q/(q-1)\), agreeing with the exact rational result. Over an arbitrary fixed field the program records which finite prime-ideal valuations can be adjusted by the free-base subgroup, and need not cancel every prime ideal in its support.

The field-degree gain in (1) comes from actually taking a root of degree \(D\) and moving the field, not from a better rational compression. A particular logarithmic-form theorem may pay separately for that field degree, local ramification and the coefficient \(D\); (1) and (3) do not optimize those factors. Neither extension controls the actual valuation of a shifted factorial or covers unbounded-degree composita.
