# Cross-row injectivity and ordinary ideal classes of actual factorial owner twists

*AI-assisted proof note, 22 December 2026. Uses the named kernel-checked rational abc theorem for the field-size and injection assertions. Structural constraints only; an actual isolated square owner is not excluded.*

Fix a finite set \(C\) of nonzero signed integers. Write \(s=\operatorname{sgn}(c)\), \(M=n!/|c|\), and \(S=M+s\). Suppose \(p>n\), \(p^2\mid S\), and \(w=p^k\) for a positive integer \(k\). As in the [owner-twist anti-order note](factorial-anti-invariant-owner-twist-ring-order.md), put
\[
 A=(w^2+s)/2,\quad B_0=(w^2-s)/2,\quad
 \Delta=w^2M-B_0^2=d\,U^2>0,\qquad
 K=\mathbb Q(\sqrt{-d}),
\]
where \(d>0\) is squarefree. Then \(\alpha=A+\sqrt{-\Delta}\) is integral, \(\operatorname{Norm}(\alpha)=w^2S\). The prime \(p\) splits with a unique orientation \(P\) dividing \((\alpha)\), of multiplicity \(2k+v_p(S)\), since \(p\nmid2A\). Remove \(2k+2\) copies of \(P\) to obtain the integral ideal \(\mathfrak B\) of norm \(Q=S/p^2\). For exact depth two this ideal avoids both primes over \(p\).

## 1. A uniform lower bound on the true squarefree field parameter

Choose any function \(\epsilon(X)\to0\). Work uniformly over \(X\le n\le2X\), \(c\in C\), actual \(p\), and twists satisfying \(\log w\le\epsilon(X)\log M\). For all sufficiently large \(X\) they are imaginary as above. Then
\[
                            \log d=(1+o(1))\log M.               \tag{1}
\]
Indeed \(\log\Delta=(1+o(1))\log M\), and the equation \(B_0^2+\Delta=w^2M\) has common divisor at most \(B_0^2=M^{o(1)}\). The logarithmic radical of \(w^2M\) is \(O(n)+\log p=o(\log M)\), and that of \(B_0^2\) is at most \(\log B_0=o(\log M)\). Apply the same [independently kernel-checked rational abc inequality](factorial-radical-deficit-checked-abc.md) to the primitive triple, with any sufficiently small fixed exponent increment. This gives \(\log\operatorname{rad}\Delta\ge(1-o(1))\log M\) after letting the increment decrease to zero, uniformly in the labels. The squarefree kernel satisfies \(d\ge(\operatorname{rad}\Delta)^2/\Delta\), proving the lower bound in (1); the upper bound follows from \(d\mid\Delta\).

This includes \(k=1\) for every actual exterior owner, since the same checked abc result gives \(\log p=o(\log M)\) uniformly for a fixed finite shift menu. For polynomial-size owners it includes every \(k=o(n)\).

## 2. Pairwise distinct fields across the entire dyad

**Theorem.** For sufficiently large \(X\), all distinct actual labels \((n,c,p,k)\) satisfying the hypotheses of Section 1 yield pairwise distinct imaginary fields \(K\). This includes two owners on one row, repeated owners across rows, and arbitrary (not necessarily prime) residual cofactors \(Q\).

Suppose labels \(i,j\) have the same field, hence the same positive squarefree \(d\), and \(n_i\le n_j\). Write \(T=M_j/M_i=(n_j!/n_i!)|c_i|/|c_j|\). From the equal kernels,
\[
 d\big(w_i^2 U_j^2-Tw_j^2 U_i^2\big)
        = T w_j^2 B_{0,i}^2 - w_i^2 B_{0,j}^2.
\]
Multiply by the fixed integer \(|c_j|\) so that this is an integral divisibility. The logarithm of the absolute right side, if nonzero, is at most
\[
 \log(n_j!/n_i!)+o(\log M_j)
   =\log M_j-\log M_i+o(\log M_j)
   \le(1/2+o(1))\log M_j.
\]
All twist quantities in the right side are subfactorial uniformly, and \(\log M_i/\log M_j\ge1/2-o(1)\) on this dyad. By (1), the positive integer \(d\) exceeds that bound on the absolute right side. Hence the right side must vanish. Since \(B_{0,i},B_{0,j}\) are positive, this gives the exact equality
\[
               T=\left(\frac{w_i B_{0,j}}{w_j B_{0,i}}\right)^2. \tag{2}
\]

If \(p_i\ne p_j\), the valuation of the ratio inside the square at \(p_i\) is at least \(k_i\), since \(B_{0,i}\) is a unit there and \(w_j\) is coprime to \(p_i\). But \(v_{p_i}(T)\) is zero or one: in the interval \((n_i,n_j]\) there is at most one multiple of \(p_i>n_i\) and none of \(p_i^2\), because \(n_j\le2X\le2n_i<2p_i\). The fixed shifts introduce no such prime. This contradicts (2).

If \(p_i=p_j\), then \(p_i>n_j\), both \(B_0\)'s are units there, and (2) gives \(k_i=k_j\). The two \(w\)'s coincide. If the row indices differ, \(T\) grows at least linearly with \(X\), while the squared ratio of the \(B_0\)'s tends to one. Thus the rows coincide. Then \(T=|c_i|/|c_j|\) belongs to a fixed finite set; for large \(X\) equality requires \(T=1\), hence \(|c_i|=|c_j|\), and the signs coincide too because the positive \(B_0\)'s are equal. All four labels are identical, contradiction.

This is a cross-row field injection, not just an ordinary-class incompatibility for prime cofactors. It applies even at unrestricted exterior owner heights with \(k=1\).

### A wider twist range for polynomial-height owners

On the density-one set of the [full-modulus proxy order theorem](factorial-cofactor-all-power-order-and-ray-classes.md), for polynomial-height \(p\) one can allow \(\log w\le\alpha\log M\) at any fixed \(\alpha<1/12\), with the same cross-row injection.

To see this, the valuation observation in the growing-twist anti-order note gives \(v_q(B_0)\le e_q(p)+v_q(2k)\) for odd \(q\), where \(e_q(p)=v_q(p^{q-1}-1)\). For \(q=2\) its valuation is \(O_A(\log n+\log k)\) by elementary LTE (or zero when \(s=-1\)). Consequently
\[
 \log\gcd(M,B_0^2)=O_A(n+\log k)=o(\log M)
\]
from the proxy theorem; \(\gcd(w,B_0)=1\). The checked abc bound in the preceding proof now gives \(\log\operatorname{rad}\Delta\ge(1-o(1))\log M\), since the extra \(2\log w\) in the height is cancelled by the bound on the radical of \(B_0^2\). Hence
\[
                   \log d\ge (1-2\alpha-o(1))\log M.           \tag{3}
\]
If two fields coincide, write \(r=\log M_i/\log M_j\), so \(1/2-o(1)\le r\le1+o(1)\). The two terms on the right of the integral divisibility in Section 2 have log sizes bounded respectively by
\[
 (1-r+2\alpha+4\alpha r+o(1))\log M_j,\qquad
 (2\alpha r+4\alpha+o(1))\log M_j.
\]
For fixed \(\alpha<1/12\), both are strictly smaller than the bound (3) at \(j\), uniformly in \(r\). The identical exact argument proves (2) and the injection. Thus on density-one rows a bank of order \(n\) actual owner twists is compatible only with distinct fields, even across the dyad.

## 3. Ordinary class orders and large nonprincipal cofactor mass

Return to the subfactorial twists of Section 1. If \(P^m\) is principal in the maximal order, its integral generator is nonrational: its \(p\)-valuation is one-sided because the conjugate prime is absent. Every nonrational algebraic integer in \(\mathbb Q(\sqrt{-d})\) has norm at least \(d/4\). Consequently
\[
                  \operatorname{ord}_{\mathrm{Cl}(\mathcal O_K)}[P]
                  \ge \log(d/4)/\log p.
\]
In particular for polynomial-height owners this is \(\gg_A n\), whereas \(2k+2=o(n)\) for the sublinear twists. If \(Q\) is a prime and \(p^{2k}=M^{o(1)}\), this prime is larger than \(A\), splits, and \(\mathfrak B\) is one of the two prime ideals over it. An integral norm representation of \(Q\) in the maximal order would make that ideal or its conjugate principal. The factorization \((\alpha)=P^{2k+2}\mathfrak B\) would then make \(P^{2k+2}\) principal, contradicting the bound above. This excludes a global integral norm representation, not primality of \(Q\).

More generally remove all principal prime-ideal factors from \(\mathfrak B\), leaving \(\mathfrak B'\). The ideal \(P^{2k+2}\mathfrak B'\) remains principal. If \(p\)-orientation is asymmetric (as it is at exact depth two), its generator is nonrational, so \(\log\operatorname{Norm}\mathfrak B'\ge\log(d/4)-(2k+2)\log p=(1-o(1))\log M\). Thus nearly the entire cofactor log mass belongs to nonprincipal prime ideals. Removing instead factors whose ordinary class order divides a fixed \(m\), then raising the relation to the \(m\)-th power, shows that at least \((1/m-o(1))\log M\) remains in ideals of class order not dividing \(m\).

## 4. A restricted ramification resonance is impossible

Suppose \(S=p^2 qR\), with \(q\) an exterior prime, \(p\) polynomially bounded, and \(R=M^{o(1)}\). If \(w^2=p^{2k}<M\) and \(q\mid p^{2k}+s\), put \(j=(p^{2k}+s)/q=O(Rp^2)\). Then exactly
\[
                    jM=Rp^{2k+2}+s(Rp^2-j).
\]
The error on the right is nonzero, since equality to zero gives \(j=Rp^2\) and \(p^{2k}=M\), impossible. Divide by the common gcd of the triple, which is at most the absolute error. All factors other than \(M,p^{2k+2}\) have subfactorial size, while the radical of \(M\) is smooth and the radical of the power of \(p\) is \(p\). Thus the primitive triple has height at least \(M^{1-o(1)}\) but radical \(M^{o(1)}\), contradicting checked abc. This forbids this special cofactor-ramification configuration for prime \(Q\), and more generally for a dominant prime times a subfactorial cofactor. It does not show that the actual \(Q\) must ramify in one of the fields.

Scope: the large-field and ordinary-class estimates were developed and independently checked in the owner-twist analysis; the direct cross-row injection uses the exact divisibility (2) rather than an assumption on the number of cofactor prime factors. These results make the family of actual twist fields and ordinary class constraints explicit. They leave generic isolated square owners and fixed-shift infinitude unresolved.
