# Relative-abc input: stronger common-native-depth private owner inventory

1 January 2027. The bounds below use the explicitly named relative-abc radical-deficit input; they are conditional on that input. This applies the previously checked relative-abc cyclotomic radical-deficit theorem to the actual reciprocal-private cofactor \(f\). It improves the elementary counting cutoff for common-native-depth owners by a growing log-log factor, also in dense numerical gcd strata. Ordinary private square owners do not contribute repeated cyclotomic depth in this argument and remain unresolved.

Fix coprime independent \(a\ge2, |C|>1\), signed \(C\), with finitely many fixed positive powers \(u_s\). At a large odd prime row \(r\), take a genuine odd prime private owner \(p\mid a^r+C^{u_s}\) with exact valuation \(h\ge1\). In the notation of the earlier private-owner theorem,
\[
 Q_p=\operatorname{ord}_{\mathbb F_p^\times/\langle C\rangle}(-a)=r,\qquad
 D=\operatorname{ord}_p(-a),\quad d=\operatorname{ord}_p(a),\quad
 f=D/r=\operatorname{ord}_p(C^{u_s}),\quad s_a=v_p(a^{p-1}-1).
\]
Then \(p\equiv1\bmod r\), \(f\le2d/r\), and each given \(p,f\) determines the unique prime row \(r=D/f\). The earlier exact common-depth identity gives
\[
  v_p(C^{u_s f}-1)\ge \min(h,s_a),
\]
with equality if \(h>s_a\). Since \(f\mid p-1\), the factorization of \(T^f-1\) modulo \(p\) is separable and this prime lies in the unique factor \(\Phi_f(C^{u_s})\). Its whole valuation in \(C^{u_s f}-1\) is therefore its valuation in that actual cyclotomic factor.

## 1. Named non-elementary primitive deficit bound

We use the previously checked theorem in [uniform native ordinary mass from relative abc](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/uniform-all-rank-native-ordinary-mass-relative-abc.md), which is a deduction from the independently verified degree-uniform Alpöge–Anonymous–Claude relative abc theorem. Its exact statement identifies the rational cyclotomic deficit
\[
 \delta(\Phi_F(B))=\log|\Phi_F(B)|-\log\operatorname{rad}|\Phi_F(B)|
          \ll \phi(F)\log B/\log\log F
\]
uniformly for integer \(B\ge2\) and \(F\to\infty\). This is a named external input, not an elementary theorem proved here. We only need the estimate for finitely many fixed bases \(B=|C|^{u_s}\).

For negative \(C^{u_s}=-B\), the usual sign identities give
\(\Phi_f(-B)=\pm\Phi_{f'}(B)\), where \(f'=2f\) for odd \(f\), \(f'=f/2\) for \(f\equiv2\bmod4\), and \(f'=f\) for \(4\mid f\). Here \(\phi(f')=\phi(f)\), and \(f'\asymp f\). These identities follow by negating primitive roots; exceptional signs at indices 1 and 2 do not affect the radical. Hence the same deficit estimate holds for the signed cyclotomic factor. All finite small-index exceptions can be absorbed into a constant bound (or cannot yield a prime \(p\) beyond a growing row threshold). Write
\[
      \delta_f=\delta(|\Phi_f(C^{u_s})|)
               \ll_{C,\mathrm{menu}}\frac{f}{\log\log(10f)}.
\]
This convenient version follows from \(\phi(f)\le f\), extending over all small \(f\) by increasing the fixed constant.

If \(b=\min(h,s_a)\ge2\), the genuine common depth yields
\[
           (b-1)\log p\le \delta_f.
\]
More strongly the sum of these weights over all candidate primes for this \(f\) is at most \(\delta_f\), because the full individual repeated depths occur in the actual cyclotomic integer.

## 2. Prime-row rank and height deletion

For any prescribed minimal common depth \(b_0\ge2\), height cutoff \(W\ge\log X\), and rank cutoff \(d\le XH\) on prime rows \(r\in[X,2X]\), we have \(f\le2H\). Each eligible prime for a fixed \(f\) has \((b_0-1)\log p\ge(b_0-1)W\) repeated defect mass, and determines at most one \(r\). Hence
\[
 \#\{\text{incident prime rows}\}
 \ll\frac{1}{(b_0-1)W}\sum_{f\le2H}\frac f{\log\log(10f)}
 \ll\frac{H^2}{(b_0-1)W\log\log(10H)} .
\]
The latter estimate follows by splitting \(f\le\sqrt H\) (sum \(O(H)\)) and larger \(f\) (log-log denominator comparable to \(\log\log(10H)\)). Relative to the \(\asymp X/\log X\) prime rows the deletion fraction is
\[
 O\!\left(\frac{H^2\log X}
 {(b_0-1)X W\log\log(10H)}\right).
\]
This improves the previous elementary inventory by the genuinely growing log-log factor, with all actual ranks and arbitrary prime heights included in this depth branch.

For example take \(b_0=2,\ W=\log X\). For any \(H=o(\sqrt{X\log\log X})\), the relative deletion is \(o(1)\) (split at \(H=X^{1/4}\) if necessary to compare log-log factors). Thus a density-one bank of prime rows has every private square owner with native base-\(a\) depth at least two satisfying \(d>XH\) for this larger cofactor window. At sufficiently large prime rows, for fixed \(u_s\), this is exactly the common-W private square branch: the Fermat quotient equation \(r q_p(a)=u_s q_p(C)\) and \(p>r>\max u_s\) show if one is Wieferich the other is too. The result also applies to larger prescribed \(b_0\) with the displayed weighted criterion, provided \(h,s_a\ge b_0\).

For a high-height cutoff \(W=X^\alpha\), \(0<\alpha\le1\), one may take
\[
  H=o\left(X^{(1+\alpha)/2}
              \sqrt{(b_0-1)\log\log X/\log X}\right)
\]
when \(b_0\) is fixed. This is a height/rank exclusion, not a statement that such owners occur or are all rare. The elementary all-height bound on ordinary private owners is unchanged, because they have \(\min(h,s_a)=1\).

## 3. Dense numerical gcd strata with exact cofactor phase

For odd integer \(n\in[N,2N]\), with actual contact \(p\mid A^n-C^{u_s}\), \(A=-\sigma a\), set \(g=\gcd(D,n)\), \(f=D/g\). The prior exact-depth theorem gives
\[
 \min(h,v_p(C^{u_s f}-1))=\min(h,s_a+v_p(n)),
\]
without assuming \(p\nmid n\). The valuation again belongs to \(\Phi_f(C^{u_s})\). In a numerical stratum \(T\le g<2T\), rank bound \(d\le TH\) implies \(f\le2H\) and \(p>T\). Each candidate \(p,f\) determines \(g=D/f\); the residual \(m=n/g\) lies in one phase class modulo \(f\), so there are \(O(1+N/(Tf))\) compatible rows. For common depth at least \(b_0\ge2\) and \(\log p\ge W\ge\log T\), weight each candidate by its repeated-defect cost in \(\Phi_f\). In addition to the quadratic sum estimate above,
\[
 \sum_{f\le2H}\delta_f/f\ll H/\log\log(10H)
\]
by the same split. Consequently incident integer rows in a stratum number at most
\[
 \ll\frac{NH/T+H^2}{(b_0-1)W\log\log(10H)}.
\]
This is the earlier cofactor-phase bound with the extra relative-abc divisor cost. For almost-prime rows \(n\) a product of \(k\) distinct primes in \([X,2X]\), and \(\omega(g)=t\ge1\), the analogous bound is
\[
 O\!\left(\frac{H X^{k-t}+H^2}{(b_0-1)W\log\log(10H)}\right),\quad W\ge\log X.
\]
Both count all possible residual integer factors in their one actual phase, so they are valid for first power candidates restricted by the stated shared depth and do not presume any distribution of primes.

These are genuine repeated-depth improvements using the named verified relative-abc input. They leave the ordinary private branch (native depth one), the generic higher-rank common-W isolated owner branch, and fixed-shift squarefree infinitude open.