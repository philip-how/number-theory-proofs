# AV shared-depth refinement for large numerical exponent/order gcd strata

1 January 2027. This combines the dense integer-row \(g\)-strata theorem with the actual private-owner AV quadratic-height exclusion. It covers all large-g strata, not only the full private \(Q=n\) branch, and has an exact common-depth identity even when the owner prime divides the exponent. It is not a singleton squarefree exclusion.

Fix coprime multiplicatively independent positive integers \(a,C>1\), a sign \(\sigma=\pm1\), \(A=-\sigma a\), and finitely many fixed positive powers \(u_j\). At an odd row \(n\in[N,2N]\), any odd prime actual owner \(p\mid A^n-C^{u_j}\) has depth \(h=v_p(A^n-C^{u_j})\ge1\) and
\[
 D=\operatorname{ord}_p(A),\quad d=\operatorname{ord}_p(a),\quad
 g=\gcd(D,n),\quad f=D/g=\operatorname{ord}_p(C^{u_j}).
\]
Here \(p\nmid aC\) automatically, \(g\mid n\), and \(D\le2d\). Let \(s_a=v_p(a^{p-1}-1)\). Then
\[
 \boxed{\min\{h,v_p(C^{u_j f}-1)\}=\min\{h,s_a+v_p(n)\}.}
\]
Indeed raising the exact contact modulo \(p^h\) to \(f\) gives \(C^{u_j f}=A^{D(n/g)}\bmod p^h\). LTE gives \(v_p(A^D-1)=s_a\) and \(v_p(A^{D(n/g)}-1)=s_a+v_p(n/g)=s_a+v_p(n)\), because \(g\mid D\mid p-1\). This establishes the exact minimum, including the cases \(p\mid n\) and \(h\) above the indicated native-plus-exponent depth.

For fixed \(0<\gamma\le1\), choose any scale \(Z\ge2N,\ Z=N^{1+o(1)}\). Write \(T(Z)=(\log\log Z/\log Z)^{1/10}\), and \(W=2KZT(Z)\) with \(K\) sufficiently large depending on the bases, shifts, and \(\gamma\). Then on a relative-density-one bank of odd integer rows \(n\in[N,2N]\) (also relative-density-one prime rows), every actual contact with \(g\ge N^\gamma\) and
\[
       \min\{h,s_a+v_p(n)\}\log p>W
\]
necessarily has \(f>Z\) and hence \(d>gZ/2\). The constants do not depend on owner height or depth. In particular if the actual common-depth mass exceeds a fixed positive multiple of \(N\), the scale \(Z\asymp N/T(N)\), with a sufficiently small fixed proportionality constant to ensure \(W\) lies below the stipulated mass, gives \(d\gg gN(\log N/\log\log N)^{1/10}\). On prime rows with \(g\) large one has \(g=n\), recovering the previous private quadratic-order bound; the present statement also controls the numerical large-g sector of composite odd rows.

**Proof.** For an actual contact the prime power of depth exactly \(\min(h,s_a+v_p(n))\) is shared by two genuine shifted values \(A^n-C^{u_j}\) and \(C^{u_j f}-1\), by the identity above. The first is a signed coefficient shift of the positive base \(a\) (as \(n\) is odd), and the second is a fixed shift of \(C^{u_j}\). These are independent positive bases. Use the fixed-coefficient case of the [moving finite-support arbitrary-exponent rectangle theorem](moving-smooth-coefficient-arbitrary-exponent-rectangle.md), with the exceptional-axis bound tracked as in the [original rectangle theorem](arbitrary-exponent-rectangle-shared-gcd.md), on \(1\le n,f\le Z\) with fixed coefficient height and exceptional-axis exponent \(0<\varepsilon<\gamma/4\). That theorem has at most \(O(Z^\varepsilon)\) excluded coordinate values on each axis, by choosing its Subspace Theorem scale parameter \(K\) sufficiently large. For good axis values the log common gcd is at most \(KZT(Z)<W\).

Discard the bad \(n\)-axis rows over the finite color menu, at cost \(O(Z^\varepsilon)\). For each bad \(f\le Z\), any prime triggering the displayed common-depth criterion contributes more than \(W\) logarithmic mass to \(C^{u_j f}-1\), so there are at most \(O(Z/W)\) distinct such primes regardless of their individual heights. Each \((p,f)\) fixes \(g=D/f\), and every associated row is a multiple of \(g\). If \(g\ge N^\gamma\), there are at most \(1+N/g=O(N^{1-\gamma})\) associated rows in \([N,2N]\), since a nonempty association has \(g\le2N\). The total rows discarded on account of bad cofactor axes are therefore
\[
 O(Z^\varepsilon (Z/W)N^{1-\gamma})
    =N^{1-\gamma+\varepsilon+o(1)}=o(N/\log N),
\]
using \(Z=N^{1+o(1)}\) and the fixed logarithmic rate \(1/T(Z)\). This is negligible both among integers and among primes. For every remaining row, a contact with \(f\le Z\) and the stated common-depth threshold would contradict the good-coordinate actual gcd bound. Hence \(f>Z\), and \(d\ge D/2=gf/2>gZ/2\). No claim that any such high-depth owner exists, or that \(g\) must be large, follows.