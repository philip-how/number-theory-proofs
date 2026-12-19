# Discriminants of moving polynomial covers at factorial cofactors

*AI-assisted proof note. Uses the [independently checked relative truncated Vojta theorem](https://math.mit.edu/~drew/vojta/#unboundedvojta) on the projective line and [checked integer abc](https://math.mit.edu/~drew/abc/). The argument below is not itself formalized.*

Put \(x=n!\), \(F=\log x\), and \(R=(x+c)/B\), where \(0<|c|\), \(\log(2+|c|)=o(F)\), and \(B\) is any powerful divisor of \(x+c\). The same result holds if \(B\) is arbitrary with \(\log B=o(F)\). Let \(f=f_n=P/D\) be a moving rational polynomial, with \(P\in\mathbb Z[Y]\), \(D>0\) an integer, and \(d=\deg P\ge2\). Measure its actual coefficient size by
\[
       H=1+\log(d+1)+\log D+\log\max(1,\|P\|_\infty).
\]
This measures the actual scale of the polynomial, not just the projective coefficient vector. Suppose
\[
                             d^3 H=o(F).
\]
The degree can therefore grow with \(n\). Let \(\mathcal A=\mathbb Q[Y]/(f(Y)-R)\) and take its **maximal-order** discriminant as a finite étale algebra. For a geometric finite critical value \(a\) write \(m_a=\sum_{f(\alpha)=a}(e_\alpha-1)\), where \(e_\alpha\) is the multiplicity in that fiber. Put \(m_{c/B}=0\) if \(c/B\) is not a critical value. Then
\[
           \frac{\log|\operatorname{Disc}(\mathcal A)|}{d}
                        =\frac{d-1-m_{c/B}}{d}\,F+o(F).                 \tag{1}
\]
No irreducibility assumption or conclusion is needed. In particular for fixed \(d\) the coefficients may have arbitrary subpower height. For fixed covers and arbitrary larger divisors at fixed shift, see the [branch-by-branch analogue](factorial-cofactor-ramification-asymptotics.md).

## 1. Controlling every bad prime without a splitting field

Write
\[
 A(U)=\operatorname{Res}_{Z}(P'(Z),P(Z)-DU),\qquad
 Q(Y)=D^{\deg A} A(P(Y)/D).
\]
The first polynomial has the finite critical values as its roots and degree at most \(d-1\). The second has all roots in all critical fibers as its roots and degree at most \(d(d-1)\). Both have integer coefficients. The Sylvester determinant (matrix size at most \(2d\)) bounds the log coefficient size of \(A\) by \(O(dH)\); substitution gives the same bound for \(Q\), since multiplying polynomials to total power at most \(d-1\) adds at most \(O(d\log(d+1))\) to the log size. Let \(A_0,Q_0\) be the primitive squarefree parts. Their log Mahler measures are \(O(dH)\): Mahler measure is multiplicative, every nonzero integral factor has measure at least one, and the measure of an integral polynomial is bounded by the Euclidean norm of its coefficient vector. For any squarefree polynomial \(L\) of degree \(r\), the Vandermonde determinant and Hadamard's bound give \(|\operatorname{Disc} L|\le r^r M(L)^{2r-2}\), where \(M\) is Mahler measure: the row for root \(\alpha\) has norm at most \(\sqrt r\max(1,|\alpha|)^{r-1}\), and the leading coefficient supplies the remaining factor. Thus the leading coefficients and discriminants of \(A_0,Q_0\) have log sizes \(O(d^3H)\). This also bounds the total log of the excluded rational primes: those dividing these nonzero integers, \(D\), or the leading coefficient of \(P\), and all primes \(p\le d\). At a good prime, the critical values and every distinct root in the corresponding fibers are integral in a finite unramified local extension, with distinct reductions within each root list; this follows from the squarefree parts and Hensel's lemma. No global splitting-field degree is used.

For a critical value \(a\), the field \(K_a=\mathbb Q(a)\) has degree \(r_a\le d-1\). Its primitive minimal polynomial is an integral factor of \(A\) of log Mahler measure \(O(dH)\), and its leading coefficient \(A_a\) has log at most that. Multiply \(a\) by \(A_a\) to make it integral. The resulting monic minimal polynomial has log Mahler measure at most the original log measure plus \((r_a-1)\log A_a\), hence \(O(r_a dH)\). Its discriminant bounds the field discriminant, so the normalized log root discriminant is \(O(r_a dH+\log r_a)=O(d^2H)\) by the Vandermonde bound. Also \(h(a)=O(dH)\) immediately from its original Mahler measure. Since \(\log B=o(F)\) for powerful \(B\) by the [primitive abc argument](factorial-cofactor-ramification-asymptotics.md), \(h(R)=(1+o(1))F\). Thus \(R\) cannot be a critical value, even when the polynomial moves, and the fiber algebra is étale.

## 2. Uniform branch contact over moving critical-value fields

For \(a\ne c/B\), put \(u=c-aB\) and \(z=x/u\in K_a\). Then \(z+1=B(R-a)/u\), \(h(u)=o(F)\), and \(h(z)\ge F-h(u)\). Use the relative truncated Vojta theorem on \(\mathbb P^1_{\mathbb Q}\) with marks \(0,-1,\infty\), relative base **and** point field \(K_a\), relative bound \(1\), and field-cost power \(1\). The ramification charge vanishes, and the base-field cost is
\[
 [K_a:\mathbb Q]\bigl(1+\log\operatorname{rd}(K_a)\bigr)
       =O(d^3H)=o(F).
\]
The fixed exceptional closed subset of \(\mathbb P^1\) cannot contain points of height tending to infinity. The primes of \(x\) have log weight \(O(n)\); those of \(u,B\) have weight \(o(F)\). Hence outside these primes every counted contact comes from \(R-a\), and the normalized radical weight of \(R-a\) is \(F-o(F)\) by the Vojta inequality, first with any fixed positive allowance and then letting it decrease. Its total normalized positive valuation mass is at most \(h(R-a)\le F+o(F)\). Thus its valuation-one weight is \(F-o(F)\), and weight at higher valuations is \(o(F)\), uniformly in all \(a\); deleting the rational bad primes of §1 costs only \(o(F)\). A coincident branch has \(R-a=x/B\), with support of total log weight \(o(F)\), so it contributes no main term.

## 3. Computing the maximal-order discriminant

At a good prime without branch contact the reduction of \(f(Y)-R\) is separable, so its fiber is unramified. At a good prime with a branch contact, pass to a finite unramified local extension containing the roots of that critical fiber. Hensel factorization separates the clusters of the distinct roots \(\alpha\), each of degree \(e_\alpha\). If the contact valuation is one, at each \(\alpha\) the first nonzero Taylor coefficient of \(f(Y)-a\) is a unit, since it is the leading coefficient times the nonzero differences to the other roots with their multiplicities. The Newton polygon for the cluster then has slope \(-1/e_\alpha\); each root of the cluster generates a totally ramified tame extension of degree \(e_\alpha\). Its discriminant exponent is \(e_\alpha-1\). For any positive contact valuation the cluster is still tame and its exponent is at most \(e_\alpha-1\), since for its local factors the exponent is \(\sum f_i(e_i-1)=e_\alpha-\sum f_i\). Unramified base change preserves the discriminant exponent of the étale algebra.

Use a representative \(a\) of each rational conjugacy orbit of critical values. At a good rational prime, since \(R\) reduces to an element of the prime field and the reductions of all geometric branch values are distinct, a contact in this orbit occurs at a unique degree-one place of \(K_a\). Thus to convert its normalized contact weight into rational prime log weight, multiply by the orbit length \([K_a:\mathbb Q]\). The normalized exponent at such a valuation-one contact is \(m_a/d\), and the same number bounds it at higher contacts. Consequently the uniform \(o(F)\) contact errors do not accumulate a factor of \(d\): the sum of the weights \([K_a:\mathbb Q]m_a/d\) over orbits equals \((d-1)/d\), by the degree of \(f'\).

Bad primes greater than \(d\) are also tame in every degree-\(d\) fiber, so their entire normalized discriminant contribution is \(O(d^3H)=o(F)\). For \(p\le d\), the normalized local exponent of a degree-\(d\) étale algebra is at most \(1+\log_p d\). Indeed a local field factor first has an unramified subextension, then a totally ramified degree-\(e\) extension generated by a uniformizer with Eisenstein polynomial. In the derivative at that uniformizer the nonzero terms have distinct valuations modulo \(e\), so the different exponent is at most that of the leading derivative term, \(e-1+e v_p(e)\). Multiply by the residue degree and normalize, then sum over the factors. These small primes contribute \(O(d\log(d+1))=o(F)\) in total. Summing over the good orbits and dropping the coincident one proves (1). The argument describes the discriminant even for reducible specializations; it does not establish squarefreeness of any fixed factorial shift.


## 4. What the local spectra do and do not imply about factors

For each noncoincident critical value \(a\), let \((e_\alpha)_{f(\alpha)=a}\) be the multiset of the fiber multiplicities, including ones. If \(f(Y)-R\) has a rational factor of degree \(h\), then \(h\) is a subset sum of this multiset **for every** such value. Indeed, choose a good valuation-one contact in its orbit, which the proof supplies. After unramified base change each cluster is irreducible of degree \(e_\alpha\), so a global factor can only be a union of whole clusters. In particular a noncoincident critical fiber without any simple root excludes rational roots, and a noncoincident totally ramified finite fiber forces irreducibility.

There is a sharp limitation on this subset-sum test for polynomials: if no noncoincident finite fiber is totally ramified, the noncoincident spectra always admit a common proper positive degree, so the test alone cannot prove irreducibility. If every tested fiber has a simple root then degree one is common. Otherwise take a tested fiber with no simple root and \(k\ge2\) roots. Its total critical index is \(d-k\); every other fiber has critical index at most \(k-1\), since the sum of all finite critical indices is \(d-1\). Any fiber of index at most \(k-1\) has at least \(d-2(k-1)\) simple roots, because a nonsimple cluster of size \(e\ge2\) occupies at most \(2(e-1)\) sheets. The smallest multiplicity \(h\) in the first fiber is at most \(d/k\le d-2(k-1)\), using \(d\ge2k\). Thus \(h<d\) is a subset sum there and is attained by \(h\) simple roots in every other tested fiber. This limitation concerns the supplied inertia data, not actual reducibility of a specialization.
