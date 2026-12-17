# Exact class orders for ramified cubic limbs of powers

*AI-assisted proof note. The theorem determines the oriented ideal class order, and yields bounds only for square divisors near the root of the cubic limb. It does not establish fixed-shift squarefree infinitude.*

Let \(x=2^t\), choose \(\sigma\in\{-1,1\}\) with \(x\equiv\sigma\bmod3\), and write
\[
 x^2+\sigma x+1=D y^2,\qquad Y=y\sqrt D,\qquad
 \beta=2x+\sigma+2Y,\quad U=\beta^2/3,\quad
 \lambda=(x+\sigma+Y)/2.
\]
For all sufficiently large such \(t\), either ideal above \(2\) in \(\mathbb Q(\sqrt D)\) has **exact class order \(t-2\)**. This strengthens the odd-defect restriction in the [cubic regulator calculation](dyadic-cubic-limb-pell-euler.md). More generally, fix an odd integer \(b\ge3\) coprime to 3 and put \(x=b^t\equiv\sigma\bmod3\). Replace \(\lambda\) by \(x+\sigma+Y\); if \(\mathfrak b\) is the product of the primes above \(p\mid b\) on the side dividing \(\lambda\), with exponents \(v_p(b)\), then \([\mathfrak b]\) has **exact class order \(t\)** for all sufficiently large such \(t\).

Consequently, for either base the genus-adjusted parity kernel \(G=D/4^{\omega(D)}\) satisfies
\[
 \sqrt G\,L(1,\chi_\Delta)\gg_b t^2,\qquad
 G\gg_b t^4/(\log t)^2 ,
\]
where \(\Delta\) is the fundamental discriminant of the same real quadratic field. For dyadic cubic limbs on the prime-rank families in the earlier note, the same Euler-product proof now gives quartic **individual** limb scales with stretched tails. In particular the actual primitive odd plus layer \(\Phi_{6r}(2)=(2^{2r}-2^r+1)/3\) for \(r>3\) prime has that scale, while the whole \(2^{3r}+1\) has a typical genus-adjusted scale \(r^6\), not just \(r^4\).

## Preliminary unit and ideal facts

The condition modulo 3 gives \(v_3(x^2+\sigma x+1)=1\). Thus \(\beta\) of norm \(-3\) generates the unique ramified prime over 3 and \(U=\beta^2/3\) is a positive unit of norm one. The [cubic regulator argument](dyadic-cubic-limb-pell-euler.md) proves that \(U\) is the fundamental unit for dyadic \(x\). The proof works directly for the stated odd bases too: at a fixed prime \(p\mid b\), \(Y\) is close to \(1\) or \(-1\) with valuation \(\gg_b t\); \(\beta\) is close to one of \(\pm1,\pm3\); and \(U\) is close to \(3\) or \(1/3\), a local unit. The same application of [Yu](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf) bounds the fundamental-unit power; if it is even then the field is \(\mathbb Q(\sqrt3)\), which is impossible for unbounded \(t\) by the bounded power and growing \(U\). An odd power \(k>1\) again gives the fixed simple-root polynomial \(F_k(a)-\sigma=2b^t\) and is eliminated by exactly the same fixed-field \(S\)-unit argument. In both cases \(\log U=2\log x+O(1)\).

For dyadic \(x\), the integer \(\lambda\) has norm \(\sigma2^{t-2}\) and odd trace \(x+\sigma\), so it generates one dyadic ideal to power \(L=t-2\). For odd \(b\), \(\lambda\) has norm \(\sigma b^t\). At \(p\mid b\) the radical \(Y\) is a unit congruent to one of \(\pm1\) at the two split places, and the trace \(2(x+\sigma)\) is a unit, so \((\lambda)=\mathfrak b^L\) with \(L=t\). Write \(d\mid L\) for the oriented ideal class order and \(k=L/d\). We show \(k=1\) eventually. All estimates below are insensitive to the two real embeddings once the positive one for \(\lambda,\beta\) is fixed.

## A reduced generator bounds the defect

Choose a positive real generator \(\gamma\) of the principal ideal at power \(d\). It is integral and its absolute norm is \(B^d\), where \(B=2\) in the dyadic case and \(B=b\) otherwise. Write
\[
 \lambda=\gamma^k U^j,\quad j\in\mathbb Z.
\]
The signs are fixed by positivity, and \(\log\lambda=\tfrac12\log U+O(1)\). At the local place above the chosen rational prime where \(\lambda\) is a unit, \(Y\) is close to \(\sigma\), so \(\beta\) is close to \(3\sigma\), \(U\) to \(3\), and \(\lambda\) to \(\sigma\) in the dyadic case or \(2\sigma\) in the odd case, all with \(p\)-adic precision \(\gg_b t\).

Dirichlet approximation to \((j-\tfrac12)/k\) gives integers \(1\le m\le\lceil\sqrt k\rceil\) and \(q\) with \(|qk-m(j-\tfrac12)|\ll\sqrt k\). Set \(\delta=\gamma^m U^q\), \(a=qk-mj\). Then \(\delta^k=\lambda^m U^a\), \(|a|\ll\sqrt k\), and
\[
 |\log\delta|\ll_b t/\sqrt k,\qquad
 \log|\mathrm N\delta|=md\log B\ll_b t/\sqrt k.
\]
The first bound uses the cancellation of \(a+m/2\) in the real logarithm. Together the bounds give \(h(\delta)\ll_b t/\sqrt k\). Squaring removes the local sign. Writing \(c_*=\sigma\) or \(2\sigma\) as appropriate, we have
\[
 v_p\bigl(\delta^{2k}c_*^{-2m}3^{-2a}-1\bigr)\gg_b t .
\]
The expression is nonzero by taking norms: \(|\mathrm N\delta|\) is a positive power of \(B\), with a prime outside the fixed rational factors in the expression (outside 3 in the dyadic case and outside \(2,3\) in the odd case). Apply Yu's bound to these local units. The field degree is bounded (one may adjoin the fixed auxiliary root of unity); the constant rational factors have fixed heights, and the exponent bound is \(O(k)\). The bound is \(O_b((1+h(\delta))\log(2k))\), also when some factors drop out. Thus \(t\ll_b(t/\sqrt k)\log(2k)\), and \(k\) is bounded solely in terms of the fixed base.

## The trace rules out each fixed defect

For dyadic \(x\) the earlier elementary [odd-defect proof](dyadic-cubic-limb-pell-euler.md#the-dyadic-class-order-defect-is-odd) excludes even \(k\). In the odd-base case no such separate restriction is needed. For a fixed remaining \(k>1\), multiply \(\gamma\) by a power of \(U\) so that \(-k/2<j\le k/2\), and fix one possible such \(j\). Set \(z=B^d\); then \(x=4z^k\) in the dyadic case and \(x=z^k\) in the odd-base case. From the real expansion of \(\lambda\) and \(U\), the positive root \(\gamma=(\lambda U^{-j})^{1/k}\) has a convergent expansion
\[
 \gamma=Cz^{1-2j}\bigl(1+c_1z^{-k}+O(z^{-2k})\bigr),\qquad
 C^k=
 \begin{cases}
  2^{2-8j}3^j,& B=2,\\
  2^{1-4j}3^j,& B=b .
 \end{cases}
\]
Here \(c_1\) is algebraic: expand the square root defining \(Y\), then the fixed real \(k\)-th root of a series with nonzero constant term. The positive constant \(C\) is irrational: rationality forces \(k\mid j\) at 3, then \(k\mid2\) in the dyadic case or \(k\mid1\) in the odd case, which is impossible. The conjugate is \(\pm z/\gamma\). Since the two exponents \(1-2j\) and \(2j\) are distinct integers summing to one, and their maximum \(m_0\) is at most \(k\), the integer trace \(T=\operatorname{Tr}\gamma\) has the form
\[
 T=C_\infty z^{m_0}+C_0+O(z^{-1})
\]
with \(C_\infty=C\) or \(\pm C^{-1}\) irrational and \(C_0\) algebraic. The possible constant term appears only from an exponent-zero term or the first correction to an exponent-\(k\) term. Fix the sign of the norm as well, of which there are only two possibilities.

Apply the [\(S\)-adic Subspace Theorem](https://gdz.sub.uni-goettingen.de/download/pdf/PPN365956996_0018/PPN365956996_0018.pdf#page=152) to the primitive integral vectors \((T,z^{m_0},1)\). At infinity use the independent forms \(T-C_\infty z^{m_0}-C_0,z^{m_0},1\); at the primes dividing \(B\), use the coordinate forms. The products of the local valuations of \(z^{m_0}\) cancel its Archimedean size, and all finite valuations of \(T\) are at most one in absolute value. The resulting product is \(O(z^{-1})\), a negative power of the vector height. Thus the vectors lie in finitely many proper rational subspaces. An infinite subsequence in one subspace gives \(aT+bz^{m_0}+c=0\) with fixed rational coefficients; \(a\ne0\) since \(z\to\infty\). Dividing by \(z^{m_0}\) contradicts irrationality of \(C_\infty\). This rules out each bounded defect \(k>1\) for sufficiently large \(t\).

## Consequences for actual square divisors

The cyclic subgroup of order \(L\asymp t\) combines with the genus quotient up to a factor two, since a cyclic subgroup has image of order at most two modulo squares. Thus \(h(D)\gg_b t\,2^{\omega(D)}\). The regulator remains \(\asymp_b t\), giving the displayed class-number inequality. For dyadic prime ranks the existing conditional-character estimates, short Euler-product tails, and distinctness of the fundamental discriminants use no change of hypotheses, so the normalized inverse \(r^4/G\) has uniformly bounded positive moments on each cubic limb. The genus-adjusted kernels multiply up to fixed factors supported at 3 in the fixed-length cubic factorizations. Thus the whole odd plus row \(2^{3^j r}+1\) has scale \(r^{4j+2}\), and the even minus row \(2^{3^j2^s r}-1\) has scale \(r^{4s+4j}\) for fixed \(j,s\ge1\). These are statements about parity-kernel size and near-root square divisors only.


For a literal primitive-layer consequence, let \(r>3\) be prime and \(j\ge1\). Then
\[
 \Phi_6\bigl(2^{3^{j-1}r}\bigr)=\Phi_{2\cdot3^j}(2)\,\Phi_{2\cdot3^j r}(2).
\]
The left side is an odd-branch cubic limb at exponent \(3^{j-1}r\). For fixed \(j\) its fixed seed changes the kernel by at most a bounded factor, so the primitive factor has the quartic bound up to logarithms and the corresponding typical quartic scale. Even if \(j\) grows with \(3^j\le\sqrt{\log r}\), the seed is \(\exp(O(3^j))=r^{o(1)}\); the pointwise theorem still gives \(\operatorname{sf}(\Phi_{2\cdot3^j r}(2))\ge r^{4-o(1)}\) uniformly there. These restrictions apply near the root of each primitive factor, which can be far below the root of the whole value \(2^{3^jr}+1\).

As a finite check separately from the proof, direct factorization and norm searches for dyadic cubic limbs at every \(3\le t\le30\) returned order \(t-2\). For each proper divisor \(d\mid t-2\), the search verified the absence of odd trace in \(\operatorname{Tr}(\gamma)^2-D B^2=\pm4\cdot2^d\) after scaling a possible generator by the explicitly given unit to balance its two embeddings. This is only finite evidence at small exponents.
