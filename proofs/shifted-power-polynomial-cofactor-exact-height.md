# Exact minimum polynomial cofactor height at a genuine shifted-power owner

22 December 2026. A sharp optimization consequence of the [all-degree polynomial cofactor classification](shifted-power-polynomial-cofactor-ridout.md), using the named independently checked effective Ridout statement there. For actual unrestricted owner heights the separate named checked abc inequality supplies the subexponential height condition. This does not exclude the owner.

Fix integers \(A>1\), \(c\ne0\), \(d\ge2\), and \(e\ge2\). Consider any sequence of genuine divisors
\[
 B^e\mid A^n+c,\qquad B\longrightarrow\infty,\quad
 \gcd(B,Acd)=1,\qquad \log B=o(n).
\]
Write \(R=(A^n+c)/B^e>0\) and
\[
 A^n=D_n Y_0^d,\quad
 D_n=\prod_{q\mid A}q^{n v_q(A)\bmod d},\quad
 Y_0=\prod_{q\mid A}q^{\lfloor n v_q(A)/d\rfloor}.
\]
Choose a nearest integer \(Y_*\) to \(Y_0/B^e\), and put
\[
 r=Y_0-B^eY_*,\qquad \tau_*=\frac r{B^e},\qquad
 a_*=D_n B^{e(d-1)}.
\]
In particular \(|\tau_*|\le1/2\), with either choice yielding the same absolute value in a tie.

Among **all** degree-\(d\) integral polynomials \(f\) for which \(f(Y)=R\) at some integer \(Y\), with no a priori coefficient-height restriction, the exact minimum maximum absolute coefficient for all sufficiently large members of the sequence is
\[
 \boxed{\ \min_{f,Y}\|f\|_\infty
 =a_*\max_{1\le j\le d}\binom dj|\tau_*|^{d-j}.\ }
 \tag{1}
\]
Here the \(j=d\) term is 1, including when \(\tau_*=0\). In particular the degree-two minimum is exactly \(a_*=D_n B^e\). More generally the minimum is between \(a_*\) and \((3/2)^d a_*\). For a genuine exterior prime-square owner of a fixed shifted power, the checked classical rational abc estimate cited in the classification gives \(\log B=o(n)\); the coprimality condition holds for all sufficiently large prime owners. Formula (1) then covers all their actual heights for each fixed \(d\).

## Proof

An explicit polynomial representation is
\[
 f_*(T)=\frac{D_n(B^e T+r)^d+c}{B^e}
       =a_*(T+\tau_*)^d+c/B^e.
\]
The nonconstant coefficients are integers, and the constant coefficient is also an integer because \(r\equiv Y_0\pmod{B^e}\) and \(B^e\mid D_nY_0^d+c\). At \(T=Y_*\) it takes the genuine cofactor value \(R\). Consequently
\[
 \|f_*\|_\infty\le (3/2)^d a_*+|c|/B^e,
 \qquad
 \log(2+\|f_*\|_\infty)=o(n).
\]
The set of attained positive integer coefficient heights is nonempty, so has a least member. Every global height minimizer has height no larger than this explicit upper bound. Thus it qualifies for the fixed-degree effective Ridout classification, despite the absence of an assumed height bound in the minimization problem.

Make the sign normalization there, replacing \(T\) by \(-T\) if necessary; this does not alter coefficient heights. The large positive value of \(R\) forces a large positive \(Y\) and positive leading coefficient \(a\) after normalization. The classification gives the exact identities
\[
 f(T)=a(T+\tau)^d+c/B^e,
 \qquad A^n=B^e a(Y+\tau)^d,
 \qquad \tau\in\mathbb Q.
 \tag{2}
\]
It also gives
\[
 v_p(a)\ge e(d-1)v_p(B)\quad(p\mid B),
\]
because no such prime divides \(cd\). Taking valuations in the second identity in (2) gives
\[
 v_q(a)+e v_q(B)\equiv n v_q(A)\pmod d
\]
for every rational prime \(q\). Since \(B\) is coprime to \(A\), these congruences and the lower bounds at the primes dividing \(B\) show that the leading coefficient is necessarily of the form
\[
                        a=a_* m^d
\]
for a positive integer \(m\). But for \(m\ge2\) the single leading coefficient already exceeds the canonical entire coefficient height for large \(B\):
\[
 a\ge 2^d a_* > (3/2)^d a_*+|c|/B^e.
\]
Hence every height minimizer has \(m=1\).

With \(a=a_*\), the second identity in (2) now reads
\((Y+\tau)^d=(Y_0/B^e)^d\). The positive-root normalization gives \(Y+\tau=Y_0/B^e\). Alternatively if an even-degree negative root occurs, reflecting the argument changes \(\tau\)'s sign and leaves every absolute coefficient unchanged. Therefore the absolute value of \(\tau\) is at least \(|\tau_*|\), by nearest-integer choice.

Each nonconstant coefficient of (2) has absolute value \(a_*\binom dj|\tau|^{d-j}\) for \(1\le j\le d\). They are all nondecreasing as \(|\tau|\) increases, including the constant leading magnitude. At \(\tau=\tau_*\) the absolute constant coefficient is bounded by
\[
 a_*2^{-d}+|c|/B^e<a_*,
\]
so it cannot control the height there. The canonical polynomial therefore attains the least possible maximum of the nonconstant magnitudes and no larger constant magnitude, proving (1). For \(d=2\), the nonconstant factor in (1) is \(\max(1,2|\tau_*|)=1\).

The stated upper bound by \((3/2)^d a_*\) is the elementary binomial sum at \(|\tau_*|\le1/2\).

## Scope

This proves that the local leading-coefficient cost in the polynomial rigidity result is sharp, universally at every genuine owner in the indicated range, and explicitly determines the optimum even allowing arbitrary polynomial coefficients before minimization. The construction uses the actual divisibility \(B^e\mid A^n+c\); it does not construct new square owners, prove they are rare, or settle a fixed-shift squarefree-infinitude problem. The independent checked theorem inputs are exactly those in the linked classification; the optimization deduction itself is not formalized.


## When owner primes divide the polynomial degree

The coprimality with \(d\) in (1) can be removed. Assume \(\gcd(B,Ac)=1\) instead. For each \(p\mid B\) put \(b_p=e v_p(B)\), \(t_p=\max(1,b_p-v_p(d))\), and define
\[
 Z=\prod_{p\mid B}p^{t_p},\qquad
 a_*=D_n Z^d/B^e,\qquad
 \tau_*=\frac{Y_0-ZY_*}{Z},
\]
where \(Y_*\) is now a nearest integer to \(Y_0/Z\). The same exact formula (1) holds with these new \(a_*,\tau_*\). In fact the allowed leading powers can still be identified exactly.

In any classified identity (2), the integrality of the constant \(a\tau^d+c/B^e\), with \(p\nmid c\), forces
\[
 v_p(a)+d v_p(\tau)=-b_p.
\]
Since \(a\) is an integer, \(v_p(\tau)=-t<0\). The coefficient of \(T\) is \(d a\tau^{d-1}\); its integrality forces \(t+v_p(d)\ge b_p\). Consequently \(t\ge t_p\) and \(v_p(a)=dt-b_p\ge dt_p-b_p\), with the difference divisible by \(d\). At primes outside \(B\) the valuation congruence used in the original proof still applies.

For sufficiency, put \(r=Y_0-ZY_*\); it is a unit at all \(p\mid B\). Each nonconstant term of
\[
 f_*(T)=\frac{D_n(ZT+r)^d+c}{B^e}
\]
is integral: for \(1\le j\le d\),
\[
 v_p\binom dj+j t_p
 \ge v_p(d)-v_p(j)+j t_p
 \ge v_p(d)+t_p\ge b_p,
\]
using \((j-1)t_p\ge v_p(j)\). This includes its leading coefficient, so \(a_*\) is a positive integer. The same binomial estimate yields \(D_n r^d\equiv D_nY_0^d\equiv-c\pmod{B^e}\), proving constant-term integrality. Thus the displayed candidate is an actual representation. It has \(Z\le B^e\), so its coefficient height again has logarithm \(O_{A,d,e}(1+\log B)\).

Every minimizer consequently qualifies for classification. The valuation results give \(a=a_*m^d\) with integral \(m\ge1\); since the canonical height is at most \((3/2)^d a_*+|c|/B^e\) and \(a_*\ge1\), the same comparison excludes \(m\ge2\) for all sufficiently large \(B\). Now \(A^n=B^e a_*(Y+\tau)^d\) gives \(|Y+\tau|=Y_0/Z\) and the same centered residue argument proves the exact optimum. Notice that all these steps use the classification before its additional local estimate for \(p\nmid d\); that local estimate is not required for the case being extended.

For a closed form of the finite maximum, put \(t=|\tau_*|\). The maximizing index in \(\binom dk t^k\) for \(0\le k\le d-1\) can be taken as \(k=\lfloor(d+1)t/(1+t)\rfloor\), by comparing the ratio of consecutive terms; ties give the same value. Since \(0\le t\le1/2\) and \(d\ge2\), this index is in the stated range. When \(t=0\) the value is 1. This gives the same height \(a_*\binom dk t^k\) without a finite maximization. 


## Uniform slowly growing degrees

The same optimization remains valid in the two following growing-degree ranges (with fixed \(A,c,e\), and \(B\to\infty\) coprime to \(Ac\)). In particular these also allow the exact degree \(d\) to change with \(n\).

* Fix \(0<\theta_0<\theta<1\), assume \(B\le\exp(n^{\theta_0})\), and take \(2\le d\le\exp(\gamma_\theta(\log n)^{1/3})\) in the checked effective Ridout range from the classification. The canonical height obeys \(\log(2+\|f_*\|_\infty)=O_{A,c,e}(d(1+\log B))=n^{\theta_0+o(1)}\le n^\theta\). Therefore every global minimizer is in that classification range. The subsequent comparison is uniform, because \(a_*\ge1\), \(|c|/B^e=o(1)\), and \(d\ge2\) give \((3/2)^d+o(1)<2^d\) and \(2^{-d}+o(1)<1\).
* With the separate named checked effective abc bound \(\log B\ll n/\log_3 n\) from the classification, take \(2\le d\le\exp(\gamma(\log_4 n)^{1/3})\) with \(\gamma>0\) sufficiently small. Here the canonical height is not assumed polynomially bounded: \(\log H=O(dn/\log_3 n)\). The estimates in Section 5 of the classification still apply to this bound. Indeed \(d=(\log_3 n)^{o(1)}\), the approximation errors are \(o(n/d)\), and the effective Ridout threshold has \(C\le\sqrt{\log_3 n}\) and \(\log L=O(d+\log H+\log B)\). Thus \(C(1+\log L)=O(dn/\sqrt{\log_3 n})=o(n/d^2)\), while the residual coefficient separation needs \(O(d(\log H+\log d))=O(d^2n/\log_3 n)=o(n/d)\). These are exactly the margins required in that proof; its remaining fixed-prime support and rational spacing bounds are unchanged. The same uniform optimization comparison follows.

The first range uses the checked effective Ridout input alone and the assumed actual owner-height bound; the second uses the two separately named checked inputs. They are height optima over polynomials of the indicated *exact* degrees, not estimates excluding arbitrary integer square divisors.
