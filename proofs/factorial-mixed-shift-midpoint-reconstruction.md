# Mixed-shift square contacts near the factorial midpoint

*AI-assisted proof note. These are pointwise restrictions on actual square divisors in a short midpoint window, not a squarefree infinitude result.*

Let \(p=2h+1\) run over odd primes, \(L=\log p/\log\log p\), and fix \(0<\epsilon<1\). Allow every integer shift \(0<|c|\le B(p)=p^{o(1)}\), including a different shift at each row. In the windows
\[
 \begin{array}{ll}
 |n-h|\le(2-\epsilon)L,&p\equiv3\pmod4,\\
 |n-h|\le(1-\epsilon)L,&p\equiv1\pmod4 ,
 \end{array}
\]
at most **one pair \((n,c)\)** can satisfy \(p^2\mid n!+c\) in the stated window, without any squarefreeness assumption on the shifts. The [earlier unit-shift reconstruction](factorial-midpoint-square-valuation-budget.md#the-midpoint-wilson-digit-and-a-short-rational-certificate) did not compare contacts with distinct shift magnitudes.

In particular, for any fixed subpower bound \(B(n)=n^{o(1)}\), all but \(O(X/\log X)\) rows \(n\le X\) are free of these square divisors simultaneously for all \(|c|\le B(n)\). One may take the maximum bound over the physical rows in each prime window, which is still \(p^{o(1)}\) since those rows are comparable to \(p\).

## A rational certificate for each contact

Put \(\sigma=(-1)^{h+1}\), \(t=|n-h|\), \(U_t=2^t\), \(V_t=(2t-1)!!\), \(O_t=\sum_{j=1}^t1/(2j-1)\), and \(R_0=H_h-W_p\bmod p\), with the harmonic and Wilson notation of the earlier note. Use \(s=+1\) above the midpoint and \(s=-1\) below. The exact short-product expansions there give
\[
 \begin{aligned}
 ((h+t)! U_t)^2&\equiv \sigma V_t^2(1+p E_t),\\
 ((h-t)! V_t)^2&\equiv \sigma U_t^2(1+p E_t)
 \end{aligned}
 \pmod{p^2},\qquad E_t=R_0+2O_t\bmod p.
\]
In the last expression \(E_t\) is a residue modulo \(p\). At an upper square contact set \(x=c^{-2}\), and at a lower contact set \(x=c^2\). The tame condition is \(\sigma x V_t^2/U_t^2\equiv1\bmod p\). For an upper contact the lift of this squared ratio is taken reciprocally; for a lower contact it is taken directly. Thus a necessary congruence is
\[
 R_0\equiv \mathcal R_{s,t}(c):=-2O_t+
       \frac{s}{p}\left(1-\sigma x V_t^2/U_t^2\right)\pmod p.       \tag{1}
\]
The numerator of the correction, on clearing denominators, is divisible by \(p\), so the rational after division by \(p\) is \(p\)-integral.

When \(\sigma=1\), choose \(\eta=\pm1\) such that \(y V_t/U_t\equiv1\bmod p\), where \(y=\eta/c\) above and \(y=\eta c\) below. Since \(1-z^2\equiv2(1-z)\bmod p^2\) at \(z\equiv1\bmod p\), we use the shorter certificate
\[
 R_0\equiv \mathcal R_{s,t}(c):=-2O_t+
                    \frac{2s}{p}(1-y V_t/U_t)\pmod p              \tag{2}
\]
in this prime class. In the other class we keep (1).

Outside the canonical lines a tame hit already requires \(t\ge(1-o(1))L\) when \(\sigma=1\), or \(t\ge(1/2-o(1))L\) when \(\sigma=-1\). Indeed, in the split class the appropriate factor \(V_t\pm c U_t\) or \(c V_t\pm U_t\) is a nonzero multiple of \(p\); in the nonsplit class use \(V_t^2+c^2 U_t^2\) or \(c^2 V_t^2+U_t^2\). Apply \(\log V_t=t\log t+O(t)\) and \(\log B=o(\log p)\). In particular, \(V_t\ge p^{1-o(1)}\) in (2), and \(V_t^2\ge p^{1-o(1)}\) in (1).

After cancellation of \(p\), the certificates have denominators \(p^{o(1)}\): the odd harmonic denominator divides the least common multiple of the odd integers through \(2t-1\), of log size \(O(t)\), and the other denominator divides a power of two times \(c\) or \(c^2\). The numerators are at most \(p^{1-\epsilon+o(1)}\) in (2) and \(p^{\max(0,1-2\epsilon)+o(1)}\) in (1). Thus any certificates for the same prime in the relevant window are **equal as rational numbers**: their cross discrepancy is a multiple of \(p\) smaller than \(p\) in absolute value.

## Same-side contacts and canonical offsets

Write \(O_t-O_u=A/D\) in lowest terms; \(|A|\) and \(D\) are \(p^{o(1)}\). If two noncanonical contacts on the same side have \(t\ne u\), equality of their certificates, clearing powers of two, \(D\), and the shift denominators, gives
\[
  V_{\min(t,u)}\mid A c_t c_u
        \quad\text{in (2)},\qquad
  V_{\min(t,u)}^2\mid A c_t^2 c_u^2
        \quad\text{in (1)} .
\]
Here \(p\) and powers of two are coprime to \(V_{\min(t,u)}\). Since \(A\ne0\), this contradicts the tame lower threshold and the subpower size of the right side. At a given row there cannot be two different allowed shifts since their difference would be a nonzero multiple of \(p^2\) of size at most \(2B\). Hence there is at most one row on each side.

For opposite directions, at the same offset (1) would require \(2+(x+x')V_t^2/U_t^2=0\), impossible by positivity. In (2) it would require \((y+y')V_t=2U_t\); the denominator of \(y+y'\) divides the upper shift, so this is impossible since \(V_t\) is odd and exceeds \(B\). At distinct offsets, write \(t\) for the upper and \(u\) for the lower, and use \(A/D=O_t-O_u\). The equal certificates imply
\[
  V_{\min(t,u)}\mid c_t(2D-pA)
     \quad\text{in (2)},\qquad
  V_{\min(t,u)}^2\mid c_t^2(2D-2pA)
     \quad\text{in (1)} .
\]
The parenthesized integer is nonzero, since \(p\nmid D\), and is of magnitude \(p^{1+o(1)}\). This yields the stated upper limit on the smaller offset when two rows are hit.

At \(t=0\), a tame contact requires \(\sigma=1,\ |c|=1\), and a square contact has \(R_0=0\). At \(t=1\), only the lower line with \(\sigma=1,\ |c|=2\) can be tame for large \(p\), and its square contact has \(R_0=-2\). These integer certificates are distinct. They cannot coincide with an upper noncanonical certificate in (2), whose correction has negative 2-adic valuation; \(-2O_t\) is 2-integral. Nor can they coincide with a lower noncanonical certificate in (2): there \(y\) is an integer, so the correction has denominator a power of two after cancellation of \(p\), but \(O_t\) has a nontrivial odd denominator. Indeed by Bertrand's theorem there is an odd prime \(t<\ell<2t\) for \(t\ge2\), which divides just one odd denominator in \(O_t\), leaving valuation \(-1\) in the sum. Thus a canonical hit excludes all other hits.

## Opposite directions: the 2-adic offsets force an impossible tame product

If opposite directions had the same offset, equality in (1) would require \(2+(x+x')V_t^2/U_t^2=0\), impossible by positivity. Equality in (2) would give \((y+y')V_t=2U_t\); the denominator of \(y+y'\), one term a reciprocal shift and the other an integer, divides the upper shift, so this is impossible since \(V_t\) is odd and exceeds \(B\).

For unequal offsets let \(t\) be upper, \(u\) lower, \(e=v_2(c_t)\), and \(f=v_2(c_u)\). The exact 2-adic denominator exponent of the upper certificate is \(t-1+e\) in (2) and \(2t+2e\) in (1), both positive in the noncanonical range. For the lower certificate to match, it must have positive denominator exponent as well. In (2) this requires \(f<u-1\): otherwise \(2(1-yV_u/U_u)\) is 2-integral. Under that requirement \(yV_u-U_u\) has valuation exactly \(f\), so the lower denominator exponent is \(u-1-f\). In (1) positive exponent requires \(f<u\), since otherwise \(1+c_u^2V_u^2/U_u^2\) is 2-integral; then the lower exponent is \(2u-2f\). In each formula the harmonic term is even 2-adically and cannot affect the negative valuation of the correction. Thus in either prime class rational equality forces
\[
                              u-t=e+f=\Delta>0.
\]

Put \(J=V_u/V_t\), an odd product of \(\Delta\) factors greater than one. The two tame congruences, upper \(V_t^2/U_t^2\equiv\sigma c_t^2\) and lower \(V_u^2/U_u^2\equiv\sigma/c_u^2\), give
\[
                    \left(J\frac{c_t c_u}{2^\Delta}\right)^2
                                            \equiv1\pmod p .
\]
The expression in parentheses is an integer since \(\Delta=e+f\), with absolute value at least \(J>1\). The **upper** offset already satisfies the tame lower threshold. Hence \(\Delta\le(1-\epsilon+o(1))L\) in the split class, and \(\Delta\le(1/2-\epsilon+o(1))L\) in the nonsplit class whenever opposite noncanonical contacts are possible. Each factor of \(J\) is \(O(L)\), so \(\log J\le\Delta\log(O(L))\). Since \(|c_t c_u|\le B^2=p^{o(1)}\), the integer in parentheses has magnitude strictly below \(p-1\) for sufficiently large \(p\). As its square is \(1\bmod p\), it must be congruent to \(1\) or \(-1\), which no integer of this magnitude and absolute value greater than one can satisfy. This excludes opposite contacts and proves the theorem.
