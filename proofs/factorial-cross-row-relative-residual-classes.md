# Relative squareclasses of factorial residuals at neighboring rows

*AI-assisted partial proof, 19 December 2026. This concerns correlations of two residuals with arbitrary center heights, not whether one shifted factorial is squarefree.*

Fix a positive integer lag \(h\). For \(X\le n\le2X\), let \(L_1,L_2\) be positive integer multipliers, and let \(z_1,z_2\) be arbitrary integers. For nonzero residuals set
\[
 Z_1=L_1n!-z_1^2,\qquad Z_2=L_2(n+h)!-z_2^2,\qquad
 D=\operatorname{sf}(|Z_1Z_2|).
\]
Here \(\operatorname{sf}\) is the positive squarefree representative. There is an absolute \(\eta_0>0\) with the following property. For \(0<\eta\le\eta_0\) and \(0\le\nu<1\), the number of rows \(n\in[X,2X]\) admitting some \(\operatorname{sf}(L_i)\le X^\nu\) and some centers with \(D\le X^\eta\) and opposite signs is
\[
 \begin{cases}
        O_\varepsilon(X^{1/2+\eta+2\nu+\varepsilon}),&h=1,\\
        O_{h,\varepsilon}(X^{\eta+2\nu+\varepsilon}),&h\ge2.
 \end{cases}
 \tag{1}
\]
The same bound applies to equal signs with \(D>1\). Fixed multipliers can instead be prescribed in advance, without \(2\nu\) in the exponents, and one can take \(L_i=1\). Thus small relative absolute classes across opposite sides are excluded on density-one rows for small fixed \(\eta,\nu\), uniformly over all center amplitudes. The centers may, in particular, be multiples of actual factorial prime owners, but the proof needs no assumption that they are owners.

At a **single** factorial row, with \(\operatorname{sf}(L_i)\le n^\nu\) and \(\eta+2\nu\) sufficiently small, opposite signs cannot have \(D\le n^\eta\) at all for large \(n\). At equal signs with \(1<D\le n^\eta\) the only remaining possibility is \(D=\operatorname{sf}(L_1L_2)\). This extends the [same-multiplier absolute obstruction](factorial-opposite-absolute-residual-classes.md).

## 1. Local restriction for the relative class

Set \(A=(n+h)!/n!\), \(B=\operatorname{sf}(L_1L_2 A)\), and \(\sigma=\operatorname{sgn}(Z_1 Z_2)\). Split \([X,2X]\) into a fixed number of short multiplicative subintervals, each of form \([T,(1+\delta)T]\) with \(\delta<1/4\). In each such interval work with test primes \(3T/4<q\le T\). For sufficiently large \(X\), both factorials have valuation exactly one at every such \(q\), and \(q\nmid A\operatorname{sf}(L_1)\operatorname{sf}(L_2)\). Hence \(v_q(L_i n_i!)\) is odd, although the multipliers can have arbitrarily large square parts. Also \(q\nmid D\) for the small \(D\) under consideration.

If \(2v_q(z_i)<v_q(L_i n_i!)\), its normalized unit is a negative square and the valuation is even. Otherwise the valuation is the odd valuation of \(L_i n_i!\), and its normalized unit is the normalized factorial unit times \(L_i/q^{v_q(L_i)}\). Equality of the two competing valuations is impossible by parity. We use \(v_q(0)=+\infty\). As \(q\nmid D\), both types must match. In the first type for both centers we have \((\sigma D/q)=1\); in the second we have \((\sigma D/q)=(B/q)\). Hence
\[
               \left(\frac{\sigma D}{q}\right)=-1
         \quad\Longrightarrow\quad
               q\mid z_1,\ q\mid z_2,\quad \left(\frac Bq\right)=-1 .
 \tag{2}
\]
This is the restriction specific to the relative class; it does not require an upper bound on either individual class or on either center.

## 2. Control the multiplier-adjusted row kernels

For each nontrivial signed class \(\sigma D\) in the theorem, there are \(\gg X/\log X\) test primes inert in its quadratic field, uniformly for \(D\le X^\eta\) with \(\eta\) sufficiently small. This follows from [Thorner–Zaman, Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf) in the quadratic case: the conductor is \(O(D)\), and an exceptional real character on the inert class adds, rather than subtracts, its main-term contribution. The difference across the fixed relative test interval is a constant fraction of the endpoint main terms. Denote these primes by \(\mathcal P\). Fix an integer \(t>2h+2\) and use squarefree products \(u\) of \(t\) different members of \(\mathcal P\). There are \(\gg_t (X/\log X)^t\) such products, all at most \(O_h(X^t)\).

For every possible positive squarefree \(B\le O_h(X^{h+2\nu})\) satisfying (2), its primitive quadratic character takes the value \((-1)^t\) at **every** such product \(u\). Apply the ordinary multiplicative large sieve (with the products as the *input sequence*, not as the moduli) to these primitive characters. Their conductors are at most \(4B\). If necessary take \(t>2h+4\nu+2\), or simply \(t>2h+6\) for \(\nu<1\), so the squared-conductor term is smaller than the sequence length \(O_h(X^t)\). If \(N_B\) kernels survive, the sieve gives
\[
 N_B\,(\#\{u\})^2
       \ll_h (X^t+X^{2h+4\nu})\,\#\{u\},
 \qquad N_B\ll_h(\log X)^t .
\]
One can omit \(B=1\), which cannot have the prescribed inert signs. This is the standard [multiplicative large sieve](https://kskedlaya.org/ant/chapter-17.html) for primitive Dirichlet characters, valid for sequences on intervals of the given length.

Now there are \(O(X^{2\nu})\) possible products of the two multiplier squarefree parts; for every \(B\) and such product the squarefree part \(B_0=\operatorname{sf}(A)\) is fixed. If \(h=1\), \(n+1=B_0 y^2\) gives \(O(\sqrt X)\) rows. If \(h\ge2\), each \(\operatorname{sf}(n+j)\) divides \(B_0\prod_{q\le h}q\): a prime above \(h\) occurs in only one of the \(h\) consecutive factors. The possible first two individual kernels \(b_1,b_2\) thus have \(X^{o(1)}\) choices uniformly for fixed \(h\). They give
\[
                         b_2 v^2-b_1 u^2=1 .
\]
If \(b_1=b_2\), there are no large consecutive solutions. Otherwise \(b_2 v+\sqrt{b_1 b_2}\,u\) is a real quadratic integer of norm \(b_2\) and size \(O(X)\). The possible ideals of that norm number at most \(\tau(b_2)^2\); for each principal ideal its generators in this positive range have at most \(O(\log X)\) possibilities, by the lower absolute bound on the size of a fundamental unit of any real quadratic field. This gives \(X^{o(1)}\) rows per fixed \(B_0\). Summing over \(D\le X^\eta\) yields (1).

## 3. Same-row varying multipliers

At \(h=0\), (2) applies with \(B=\operatorname{sf}(L_1L_2)\). If \(\sigma=-1\), the field of \(\sigma D\) is imaginary and that of \(B\) is real or trivial. A class with signs \((\sigma D/q)=-1,\ (B/q)=1\) consequently exists in their compositum. The same is true for equal signs whenever \(D>1\) and \(D\ne B\). Uniformly for \(\eta+\nu\) sufficiently small, the degree-at-most-four effective Chebotarev bound gives a prime of that class in \((n/2,n]\). In this bounded-degree abelian extension the characters have conductors at most \(O(DB)\), so the relative error is as small as needed by choosing the exponents small. If the possible exceptional correction is subtractive, the dyadic increment of \(\operatorname{Li}(x)-\operatorname{Li}(x^\beta)\) is still a fixed positive fraction of its value at \(2x\), as follows from differentiating that difference. Thus the class really occurs. This contradicts (2) and proves the stated pointwise assertion. The argument needs neither a sign restriction on the relative sizes of the multipliers nor a square congruence at any owner prime.


## 4. Arbitrary menus with small common multiplier support

At one factorial \(F=n!\), take any finite menu \(Z_i=L_iF-z_i^2\ne0\), with positive integral multipliers and arbitrary centers. Define
\[
 S=\operatorname{rad}\!\left(\prod_i\operatorname{sf}(L_i)\right),
 \qquad D=\operatorname{sf}\!\left(\prod_i|Z_i|\right),\qquad
 \sigma=(-1)^{\#\{i:Z_i>0\}} .
\]
If \(S,D\le n^\eta\) for a sufficiently small fixed \(\eta>0\), then the signed squareclass \(\sigma D\) belongs to the subgroup generated by the multiplier classes. In particular, **an odd number of lower centers forces \(D>n^\eta\)** whenever \(S\le n^\eta\). There is no bound on the number of members, the sizes of the centers, or the square parts of the multipliers.

For a top-half prime \(q\nmid 2SD\) splitting every multiplier class, the \(L_i n!\) valuations are odd and the normalized units in the odd branch all share the same \(n!/q\) residue up to a square. Their number is even since \(q\nmid D\). The even branches contribute negative squares. Taking absolute values gives \((\sigma D/q)=1\), as in the single-multiplier argument. If \(\sigma D\) were not in the subgroup generated by the multiplier classes, a multiquadratic Frobenius class could split all those classes and be inert in \(\sigma D\). Apply the same Chebotarev estimate with abelian subgroup the whole Galois group, so the base field is \(\mathbb Q\), even when the menu or the extension degree grows. Every character conductor divides a modulus at most \(8SD\); the uniform relative bound and the dyadic argument give a top-half prime in the specified class, contradiction. All multiplier classes are positive, so their span cannot contain a negative class. For menus across several factorial indices one may rewrite each row as its integer multiple of the smallest factorial in the menu and apply this result to the resulting multiplier support.
