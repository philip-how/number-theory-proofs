# Private actual owner: near-exponential height forces beyond quadratic true rank

1 January 2027. This combines the direct private-owner order/cofactor identity with the independent-base rectangular shared-gcd theorem. It restricts the high-height part of the private branch substantially beyond the elementary all-height \(X^{3/2-\epsilon}\) true-rank cutoff. Smaller-height isolated owners remain unrestricted.

Fix odd \(C>1\), a finite menu of positive integer powers \(C^{u_s}\), and prime rows \(r\in[X,2X]\). As in the earlier actual-owner reciprocity theorem, for any prime contact \(p\mid2^r+C^{u_s}\) write \(D=\operatorname{ord}_p(-2),\ d=\operatorname{ord}_p(2)\), and \(Q=\operatorname{ord}_{\mathbb F_p^\times/\langle C\rangle}(-2)\). The private branch is \(Q=r\). Then
\[
       f=D/r=\operatorname{ord}_p(C^{u_s}),\quad
       f\le 2d/r,\quad p\mid C^{u_s f}-1 .
\]
In particular the same actual prime \(p\) divides two fixed independent-base shifted values \(2^r+C^{u_s}\) and \((C^{u_s})^f-1\). If it is a square owner of the first and base 2 is Wieferich at \(p\), it is a square owner of the second too: \((-2)^r=C^{u_s}\bmod p^2\), and the order of \(-2\) modulo \(p^2\) equals its tame order \(D\) by the unchanged native order. Raising to \(f\) thus gives \(C^{u_s f}=1\bmod p^2\). This stronger common depth does not require any condition on \(f\)'s size.

## 1. Shared-divisor rectangle plus sparse bad cofactor removal

The all-axis arbitrary-exponent rectangular gcd theorem (fixed coefficients in the finite-support version) supplies for two independent bases a constant \(K_s>0\) and, at each bound \(Z\to\infty\), coordinate exclusions on \(1\le r,f\le Z\) each of size \(O(Z^{1/4})\), such that outside the excluded axes
\[
 \log\gcd(2^r+C^{u_s},C^{u_s f}-1)
     \le K_s Z\,T(Z),\qquad
 T(Z)=\left(\frac{\log\log Z}{\log Z}\right)^{1/10}.
\]
The \(O(Z^{1/4})\) is the fixed-height case of the previously derived aggregate coordinate interval bound (with \(g\asymp Z\)); equivalently choose sufficiently large fixed Subspace Theorem scale constant to make that exponent at most \(1/4\). Fixed coefficients \((1,-C^{u_s})\) and \((1,1)\) are allowed, supported on the fixed prime factors of \(C\). The positive bases \(2,C^{u_s}\) are multiplicatively independent since \(C\) is odd and \(>1\). Take the maximum \(K_s\) over the finite menu, denoted \(K\).

Choose any \(Z=Z(X)\ge2X\) with \(Z=X^{1+o(1)}\), and put \(W_X=2KZT(Z)\). On the original row interval discard the bad \(r\) values from every coefficient-menu rectangle. This costs \(O(Z^{1/4})=o(X/\log X)\). It remains to control bad \(f\) values, since these are chosen by the actual owner rather than by us.

For each bad \(f\) in the \(f\)-axis of a fixed color, the number of distinct prime factors \(p\) of \(C^{u_s f}-1\) with \(\log p>W_X\) is at most \(u_s f\log C/W_X=O(Z/W_X)\). Each such pair \((f,p)\) determines at most one prime row \(r=D/f\), regardless of whether the row exists or the contact actually holds. Therefore the total number of prime rows with any such private contact at a bad cofactor is
\[
 O(Z^{1/4} Z/W_X)=O(Z^{1/4}/T(Z))=o(X/\log X).
\]
For the stronger repeated case at a base-2 Wieferich owner, use \(\log p>W_X/2\) instead, changing only the constant in this bound. Removing the finite union of these bad-cofactor rows and bad first-axis rows retains relative-density-one prime rows.

On every remaining row, if a private actual contact has \(f\le Z\) and \(\log p>W_X\), both coordinates are good. The common divisor \(p\) then contradicts \(\log\gcd\le KZT(Z)<W_X\). If it is a square owner and base 2-W, the stronger contradiction uses common divisor \(p^2\) with \(\log p>W_X/2\). Thus these private high-height branches are impossible for \(f\le Z\). Conversely any such remaining high-height private contact satisfies \(f>Z\) and hence
\[
                    d\ge rf/2> X Z/2.
\]
This proof counts actual prime factors, not a speculative distribution of orders, and removes only \(o(X/\log X)\) rows for the full fixed color menu.

## 2. Two concrete rank thresholds

Take \(Z=2A X\) for any fixed \(A\ge1\). Then for all but a vanishing relative fraction of prime rows, every private actual contact with
\[
     \log p> K_A X(\log\log X/\log X)^{1/10}
\]
has \(d>A X^2\), for a sufficiently large fixed \(K_A\). The threshold is halved for base-two Wieferich square owners by the common-depth observation.

More specifically fix \(\lambda>0\) and choose
\[
     Z=\left\lfloor c_\lambda X/T(X)\right\rfloor,\qquad
     c_\lambda=\lambda/(8K).
\]
For large \(X\), \(Z\ge2X\), \(Z=X^{1+o(1)}\), and \(T(Z)/T(X)\to1\). Hence \(W_X=2KZT(Z)\le\lambda X/2\) for all sufficiently large \(X\) (allowing the asymptotically negligible floor and ratio). Every actual private contact with near-exponential prime height \(\log p\ge\lambda X\) on the retained bank must therefore have
\[
     d> XZ/2\gg_{\lambda,C,\mathrm{menu}}
             X^2\bigl(\log X/\log\log X\bigr)^{1/10}.
\]
This conclusion is valid also for every genuine private square owner, including common-W ones. As in the parent reciprocity theorem, for square owners the other branch \(Q=1\) is a recurring fixed reciprocal square owner in \(C^v+2\), without any exponent-factor exception. Thus every actual square owner at these heights either recurs in that fixed reciprocal family or exceeds the indicated true-order threshold. No assertion that any square owner occurs at these heights is made.

This result improves only the high-height part of the private branch; the unrestricted lower-height private owner sector remains, as does the possibility of larger native ranks. No fixed translating shift squarefree-infinitude theorem follows.

## 3. Arbitrary independent signed bases and exact common valuation depth

All preceding arguments hold for arbitrary fixed coprime multiplicatively independent integers \(a\ge2, |C|>1\), allowing signed \(C\), and a finite menu of fixed positive integers \(u_s\), with the original values \(a^r+C^{u_s}\). For any odd prime contact \(p\) and odd prime row \(r\), \(g=-a\bmod p\) satisfies \(g^r=C^{u_s}\). The intrinsic reciprocal color is \(Q=\operatorname{ord}_{\mathbb F_p^\times/\langle C\rangle}(-a)\in\{1,r\}\). In the private case \(Q=r\) one still has \(f=\operatorname{ord}_p(-a)/r=\operatorname{ord}_p(C^{u_s})\) and \(f\le2\operatorname{ord}_p(a)/r\). Row privacy and uniqueness via intrinsic order hold exactly as for base 2. The actual common divisor now belongs to the two fixed shifted families \(a^r+C^{u_s}\) and \(C^{u_s f}-1\). To use the positive-base rectangle, take \(|C|^{u_s}\) for the second base and split by the two signs \(U=\operatorname{sign}(C)^{u_s f}\); this requires at most two fixed coefficient menus per color. Independence and coprimality guarantee these bases satisfy the hypotheses. The same sparse cofactor counting uses \(\log|C^{u_s f}-1|=O_{C,u_s}(f)\). Thus the high-height native-order conclusions, with changed fixed constants, hold for all these independent signed shifts. The case \(p=2\) cannot be a private branch at a large odd prime row.

There is an exact arbitrary-depth statement underlying the common-W square observation. Let \(h=v_p(a^r+C^{u_s})\ge1\) be the ACTUAL valuation, and \(s_a=v_p(a^{p-1}-1)\ge1\) the native depth. For the private case put \(D=\operatorname{ord}_p(-a)=rf\). Since \(D\mid p-1\) and the remaining factor is prime to \(p\), LTE gives \(v_p((-a)^D-1)=s_a\). Raising the actual relation \((-a)^r=C^{u_s}\bmod p^h\) to \(f\) gives \(C^{u_s f}=(-a)^D\bmod p^h\). Hence
\[
       \min\{h,v_p(C^{u_s f}-1)\}=\min\{h,s_a\}.
\]
Indeed if \(h\le s_a\), the second value has depth at least \(h\); if \(h>s_a\), its valuation equals \(s_a\) exactly. Thus the contribution to the actual shared gcd is precisely \(\min(h,s_a)\log p\). If the native depth is at least the full original contact depth, all that depth is shared; for base-\(a\) Wieferich square owners at least two depths are shared. No assertion of arbitrary-depth transfer when \(h>s_a\) is made. The same rectangle and bad-cofactor proof works with the criterion \(\min(h,s_a)\log p>W_X\) for any actual owner depth: for excluded cofactor values, the logarithmic budget of their integer \(C^{u_s f}-1\) bounds the number of such primes directly by \(O(f/W_X)\), since that value contains the common depth. This yields the high-common-depth quadratic-order exclusion even when the prime logarithm alone is smaller than the threshold. The native single-prime valuation condition is exact, and no count of how often such depths or high heights occur is asserted.

In the nonprivate \(Q=1\) square case the recurring reciprocal family is the FIXED signed \(C^v+a\). A tame contact exists by definition. At \(p\ne r\) its square recurrence follows because, if \(C\) is ordinary, tame phases lift to depth two, and otherwise the actual square identity \(r q_p(a)=u_s q_p(C)\) forces \(a\) Wieferich, giving the same square contact through Teichmüller reduction. The case \(p=r\) is impossible for large \(r\), since Fermat forces \(r\mid a+C^{u_s}\), a fixed nonzero integer (nonzero by independence). No prime-divisor exception for \(u_s\) is needed.
