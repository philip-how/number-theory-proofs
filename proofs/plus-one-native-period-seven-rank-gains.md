# Native prime rank gain for compatible period seven

AI-assisted addendum to [the period-seven effective three-quarters theorem](plus-one-compatible-period-seven-effective-bounds.md), 30 December 2026. Fix \(s_0\ge1,\ U=2^{2^{s_0-1}}\). Let \(q\) be a large odd prime, \(X=U^q\), \(p\) an actual owner with \(p^2\mid X^2+1,\ \operatorname{ord}_p(2)=2^{s_0+1}q\). Suppose the associated negative-Pell cofactor \(R=(X^2+1)/p^2\) has least period seven. Then
\[
 p\ll_{s_0} X^{3/4}q^{-3/272}.
\]
Furthermore, for a relative density-one set of prime q, simultaneously for all such owners,
\[
 p\ll_{s_0} X^{3/4}q^{-3/4}(\log q)^{3/2}.
\]
The root-independent exceptional set depends only on the fixed color. This is a rank-relative bound for a specific compatible cofactor period, not general squarefree infinitude.

The companion period-seven proof has absolute power savings for all branches except the exact \(\tau=0,\rho=\sigma\) branch, and consequently those other branches satisfy both asserted inequalities for large q. In the remaining family, put \(B=k\rho+1\), \(A=B^3\), \(l=k B^2\), \(m_3=kB\), \(y=(k B^3+\rho)/2\). The half matrix entries from the companion formula are
\[
 u=k(k^2 B^3+B+1),\quad v=k^2 B^2+1,\quad
 w=k^2B^3+1,\quad z_1=kB^2.
\]
Consequently \(p=u^2+v^2,\ X=yp+uw+vz_1\) are rational polynomials in \(k,\rho\).

Modulo the rank prime q, \(p\equiv1\) by the native order and \(X=U^q\equiv U\). If \(q\mid\rho\) then already \(\rho\ge q\). If \(q\mid k\), the matrix formulas give \(2U\equiv\rho\), hence \(\rho\ge q\) except the fixed parameter \(\rho=2U\) for large q. This fixed family has finitely many powers of two among its X values, by the companion polynomial S-unit argument. Assume therefore \(q\nmid k\rho\). Put \(V=k^2B^2+1\). Then \(p=k^2(BV+1)^2+V^2\). If \(B=0\bmod q\), this gives \(p=k^2+1\ne1\bmod q\), a contradiction; hence B and \(V-1=k^2B^2\) are nonzero modulo q. The equation \(p=1\) modulo q gives
\[
 (BV+1)^2+B^2(V+1)=0.
\]
The cross term equals \(k[(BV+1)^2-B]=-k[B^2(V+1)+B]\) modulo q (see its derivation in the nonvanishing proof below). Thus \(2U-\rho=kB^3-2kB^2(V+1)-2kB\) modulo q. Substitute \(k=(B-1)/\rho\) and \(V=1+B^2(B-1)^2/\rho^2\), clearing denominators to obtain
\[
\begin{split}
 F_\rho(B)&=[(B+1)\rho^2+B^3(B-1)^2]^2
    +B^2[2\rho^4+B^2(B-1)^2\rho^2]=0,\\
 G_\rho(B)&=(B-1)B[(B^2-4B-2)\rho^2-2B^3(B-1)^2]
     +\rho^4-2U\rho^3=0
\end{split}
\qquad(\bmod q).
\]
These have degrees in B at most 10 and 7, respectively, and degrees in \(\rho\) at most four each. Hence q divides the integer
\[
 J(\rho)=\operatorname{Res}_B(F_\rho(B),G_\rho(B)),\qquad
 \deg J\le 10\cdot4+7\cdot4=68.
\]

## Nonvanishing of the resultant

Suppose for arbitrarily large real \(\rho\) the polynomials have a common complex root B. Their leading coefficients in B are respectively 1 and −2, so showing this is impossible proves the resultant not identically zero. Since \(F_\rho(0)=\rho^4,\ F_\rho(1)=6\rho^4\), B is neither 0 nor 1. Defining \(k=(B-1)/\rho,\ V=1+k^2B^2\), the preceding modular equations reverse exactly over the complex numbers: F gives \((BV+1)^2+B^2(V+1)=0\), hence \(p-1=(V-1)[(BV+1)^2/B^2+V+1]=0\); G gives the equation for \(2U-\rho\). The cross identity then gives \(X=U\). We show that these two equations cannot hold as \(\rho\to+\infty\).

Set \(B=k\rho+1\). If B stays bounded along some subsequence, then \(k=(B-1)/\rho\to0\), all half matrix entries remain bounded, and \(X=y+uw+vz_1=\rho/2+o(1)\), impossible. We may thus assume \(|B|\to\infty\).

Put \(V=k^2B^2+1\). Then \(p=k^2(BV+1)^2+V^2\), and \(V-1=k^2B^2\ne0\). From \(p=1\) we obtain
\[
 (BV+1)^2+B^2(V+1)=0,\qquad
 V^2+(1+2/B)V+1+1/B^2=0.
\]
Hence V is bounded, and on a subsequence it tends to a root \(V_0\) of \(V_0^2+V_0+1=0\); in particular \(V_0\ne0,1\). Also \((kB)^2=V-1\asymp1\) in absolute value, which gives \(|B|\asymp\rho^{1/2}\) using \(k=(B-1)/\rho\). The cross term simplifies exactly:
\[
uw+vz_1=k[(BV+1)(B(V-1)+1)+B^2V]
=k[(BV+1)^2-B]=-k[B^2(V+1)+B].
\]
Therefore
\[
2X=\rho+kB^3-2kB^2(V+1)-2kB.
\]
Divide by \(\rho\): \(kB^3/\rho=(kB)^2 B/(B-1)\to V_0-1\), and the final two terms divided by \(\rho\) tend to zero. This implies \(2X/\rho\to V_0\ne0\), contradicting \(X=U\). Thus \(J\) is nonzero.

There are only finitely many positive integer zero parameters of J. For each, the exact family permits only finitely many power-of-two X by the companion fixed-parameter S-unit argument. Discarding these finite rows, \(0<|J(\rho)|\ll_U(\rho+1)^{68}\) and \(q\mid J(\rho)\) give \(\rho\gg_U q^{1/68}\). The period-seven inequality \(p^4\ll X^3/(\rho^2\sigma)=X^3/\rho^3\) now proves the claimed \(q^{-3/272}\) uniform bound.

For density one, on rank dyads \([T,2T]\) each nonzero J value with \(\rho\le T/(\log T)^2\) has at most \(O_U(1)\) prime divisors in the dyad; its magnitude is \(O_U(T^{68})\). The union over these small parameters has \(O_U(T/(\log T)^2)=o(T/\log T)\) primes. Outside the resulting relative-density-zero set, \(\rho\gg q/(\log q)^2\). The \(q\mid k\) or \(q\mid\rho\) branch already has \(\rho\ge q\) after finite exceptions. Thus the stronger density-one claim follows. As before, one may use threshold \(q/(\log q\,\omega(q))\) for any diverging \(\omega\), giving the corresponding factor \((\log q\,\omega(q))^{3/4}\). No claim is made about unbounded cofactor periods.
