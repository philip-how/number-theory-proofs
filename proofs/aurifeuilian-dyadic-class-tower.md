# An explicit unramified class-field tower from the Aurifeuilian halves

*AI-assisted proof note.* Put \(m=4k+1\ge5\), \(a=2^{2k}\), \(c=2^{k+1}\), and \(F_\pm=2a^2\pm2a+1=D_\pm z_\pm^2\) with \(D_\pm\) squarefree and positive. Suppose both \(D_\pm>1\). Then the real field \(K=\mathbb Q(\sqrt{D_+D_-})\) has the explicit unramified cyclic quartic extension described below. When \(m\equiv5\bmod8\) it is contained in an unramified cyclic octic extension. In particular \(m\equiv13\bmod40\) is an unconditional infinite family: then \(k\equiv3\bmod10\), \(F_+\equiv2\bmod3\) and \(F_-\equiv2\bmod11\) (use \(a\equiv9\bmod11\)). The base fields for different \(m\) are distinct by the [fundamental-unit formula](dyadic-plus-one-fundamental-pell-cofactors.md).

This also yields an exact local identity detecting valuation two in either half. The identity is local at a known divisor and gives no bound on the frequency of such primes and no squarefree-infinitude theorem.

## The quartic field

The two halves are coprime, \(F_+F_-=4^m+1\), \(F_+-F_-=c^2\), and \(F_+=(a+1)^2+a^2\). Write \(L=\mathbb Q(\sqrt{D_+})\), \(E=\mathbb Q(\sqrt{D_+},\sqrt{D_-})\), and \(s=\sqrt{F_+}\in L\). Set
\[
 w=\frac{2(c+s)(a+1+s)}a,\qquad H=E(\sqrt w).
\]
The norm of \(w\) from \(L\) is \(4F_-\): the two factors have norms \(-F_-\) and \(-a^2\). Thus \(w\) cannot be a square in \(E\): a member of \(L\) that becomes square in \(L(\sqrt{D_-})\) has squareclass \(1\) or \(D_-\) in \(L\), hence square norm. The nonidentity map of \(E/K\) conjugates both radicals and sends \(w\) to \(4F_-/w\); lift it by sending \(\sqrt w\) to \(2\sqrt{F_-}/\sqrt w\). The second iterate negates \(\sqrt w\). Therefore \(H/K\) is cyclic of order four.

The quadratic genus extension \(E/K\) is unramified, since the positive fundamental discriminants \(D_+,D_-\) are odd and coprime. To check \(H/E\) at odd primes, only \(c+s\) can contribute a nonzero odd valuation. The conjugate pair \(c\pm s\) is coprime away from 2, and any odd prime dividing \(F_-\) splits in \(L\), since \(s^2\equiv c^2\) there. Consequently the only candidate valuations in \(L\) are \(v_q(F_-)\); when odd they become even upon adjoining \(\sqrt{D_-}\). Thus \(H/E\) is unramified at odd primes.

At 2, both \(D_\pm\equiv1\bmod8\). Choose the 2-adic root \(s\equiv1\bmod4\); for \(k\ge2\), \(v_2(s-1)=2k\) so \(s\equiv1\bmod16\), and for \(k=1\), \(s^2=41\) gives \(s\equiv13\bmod16\). Removing the square factor \(2^{2-2k}\) from \(w\) leaves the unit \((c+s)(a+1+s)/2\equiv1\bmod8\) in both cases. At the opposite branch, use the square norm. Hence the dyadic primes split completely in \(H/K\). Total reality follows because \(\sqrt{F_+}\) exceeds both \(c\) and \(a+1\), so both factors of \(w\) change sign together. This proves unramifiedness at all places.

## Frobenius and the octic extension

For \(p\) dividing either half, \(E/K\) splits above \(p\), since the opposite \(D_\mp\) reduces to a square unit. At a residue-degree-one prime of \(K\) above \(p\), the quadratic sign of \(w\) over \(E\) is \((2/p)^{k+1}\). For a prime dividing \(F_-\), choose \(s\equiv c\bmod p\) and use \(a+1+c=(c+2)^2/4\), giving \(w\equiv c(c+2)^2/a\). The square factor is nonzero since \(c\equiv-2\) would force \(a\equiv1\) and \(F_-\equiv1\). For a prime dividing \(F_+\), \(s\) reduces to zero, and \(w\equiv2c(a+1)/a\); the last ratio has order four, as its square is \(-1\), so its Legendre sign is \((2/p)\). The conjugate branch is equivalent by the square norm in \(E\). If \(p\) has even depth in its half and is inert in \(K\), the unit sign instead is trivial: the displayed units in \(\mathbb F_p^\times\) are squares in the residue field \(\mathbb F_{p^2}\).

When \(k\) is odd, every ramified ideal of \(K\) thus has trivial Artin image in \(H\). The narrow and ordinary class groups coincide by the norm-minus-one unit \(2^m+\sqrt{4^m+1}\) in \(K\), and the ramified ideal classes generate the 2-torsion (see [Stevenhagen's treatment of ambiguous ideals and Rédei characters](https://doi.org/10.1017/S0305004121000335)). The order-four character of \(H/K\) therefore annihilates the 2-torsion, so finite abelian duality makes it twice an order-eight character. The associated cyclic unramified octic extension contains \(H\), and the dyadic ideals have image of order at most two there.

## Local detection of even depth

Put \(s_\pm=\sqrt{F_\pm}\), \(A=F_++c(a+1)\), and \(B=c+a+1=(c+2)^2/4\). Then \(w=2(A+B s_+)/a\). Choose square roots of \(w\) and its conjugate with product \(2s_-\); the square of their sum is \(w'=4(A+a s_-)/a\), and \(H=E(\sqrt{w'})\) since their difference is recovered from the difference of their squares. Consider the two norm-one ratios
\[
 \eta_+=\frac{A+B s_+}{A-B s_+},\qquad
 \eta_-=\frac{A+a s_-}{A-a s_-}.
\]
If \(p\ge7\) divides one half to a positive **even** valuation, its own quadratic field is unramified there. Also \(A\) and the relevant coefficient \(B\) or \(a\) are units: \(A\equiv c(a+1)\) at a prime of \(F_+\), and \(A\equiv cB\) at a prime of \(F_-\); the possible degeneracy \(c=-2\) forces \(a=1,F_+=5,F_-=1\bmod p\). Normalizing the local valuation by \(v(p)=1\), subtraction now gives the exact identity
\[
 v(\eta_\pm-1)=\tfrac12v_p(F_\pm).
\]
Raising to \(p^f-1\) for residue degree \(f\) does not change this valuation. Thus \((\eta_\pm^{p^f-1}-1)/p\) is nonzero modulo the prime exactly at depth two among positive even depths. This distinguishes the second valuation bit, unlike the unramified Frobenius formula.
