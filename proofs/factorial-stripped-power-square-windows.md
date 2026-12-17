# Square-divisor exclusions near stripped factorial roots

*AI-assisted proof note, December 2026. These are exact exclusions for moving square-divisor candidates and moving shifts. They do not prove that such intervals contain primes or that a fixed factorial translate is squarefree infinitely often.*

Write \(n!=R A^3\), with \(A=\prod_{q\le n}q^{\lfloor v_q(n!)/3\rfloor}\) and \(R\) cube-free. Then \(\log R=O(n)=o(\log A)\). The rational centres below are \(z=(a/b)A\), not \( (a/b)(n!)^{1/3}\): their ratio to the unstripped cube root can depend on the entire cube-free remainder \(R\). Compare the [unstripped-scale cubic-field windows](factorial-moving-cube-root-windows.md) and the [fixed-base power expansion](cofactor-resonance-shifted-powers-factorials.md).

## All signs at nonintegral rational centres for prime candidates

There is an absolute \(\kappa>0\) such that the following holds for sufficiently large \(n\). Let \(a,b\) be coprime positive integers, \(a,b\le H\le A/2\), \(1\le a/b\le2\), and
\[
 |x-z|\le \kappa\sqrt{\frac{A}{R H^3}},\qquad
 0<|c|\le \kappa A^2/H^3.
\]
For every integer \(x\) in the window, positive shifts \(c\) in the displayed range satisfy \(x^2\nmid n!+c\). For prime \(x\) the same conclusion holds for **both signs** at every centre strictly between \(A\) and \(2A\).

Put \(w=x-z\). Exact division gives
\[
 \frac{n!+c}{x^2}
 = T+\frac{R A^3 w^2(3z+2w)/z^3+c}{x^2},\qquad
 T=\frac{R b^2(3aA-2b x)}{a^3}.
\]
The remainder from the cubic identity is nonnegative and is \(O(Rw^2/A)\) after division by \(x^2\). The total signed error has absolute value \(<H^{-3}\le a^{-3}\) for a small enough \(\kappa\). A number with denominator dividing \(a^3\), perturbed by a nonzero amount of magnitude below \(a^{-3}\), cannot become an integer. This proves the statement for positive \(c\). More generally integrality forces both \(T\in\mathbb Z\) and exact cancellation of the displayed error.

For prime \(x\), we have \(x>a\) and \(x\) is odd, since \(x\asymp A\) and the radius is \(o(A)\). At an odd prime \(\ell\mid a\), the bracket \(3aA-2bx\) is an \(\ell\)-unit. Integrality would then require \(\ell^3\mid R\), contrary to the definition of \(R\). Thus \(a\) must be a power \(2^j\). For \(j\ge1\), \(A\) is even for sufficiently large \(n\) and \(b,x\) are odd, so the bracket has valuation exactly one at 2. Integrality forces \(3j\le v_2(R)+1\le3\), hence \(j\le1\). The only possible ratios in \([1,2]\) with reduced numerator 1 or 2 are the endpoints. This proves the signed exclusion in the interior. No assumption on the sign of \(n!+c\) was needed for the divisibility argument; in the stated ranges it is positive for large \(n\).

At the integer centre \(z=A\), the same identity gives an exact negative-shift aperture, for all integers \(x\), with \(w=x-A\): in a radius \(\kappa\sqrt{A/R}\) and with \(|c|\le\kappa A^2\), a hit occurs exactly when \(c=-R w^2(3A+2w)\). This assertion concerns divisibility by \(x^2\), not the primality of \(x\).

## Number of certified integer candidates

For every fixed \(0\le\nu<2\), there are at least
\[
 A^{(5-\nu)/6-o(1)}
\]
distinct integers \(x\in[A,2A]\) with the following common certificate: if \(x\) is prime, it cannot square-divide any \(n!+c\) with \(0<|c|\le A^\nu\). The certificate does not count how many of these integers are prime.

Take \(H\asymp A^{(2-\nu)/3}\), with a sufficiently small fixed constant so the common budget is at least \(A^\nu\). Let \(W=\kappa\sqrt{A/(R H^3)}\). Distinct reduced centres have spacing \(\ge A/H^2\), and \(W=o(A/H^2)\).

If \(1<\nu<2\), use prime denominators \(b\in[H/3,H/2]\) and numerators \(a\) in the middle half of \([b,2b]\). All these ratios are reduced and interior. There are \(\gg H^2/\log H\) centres, their windows are disjoint, and \(W=A^{(\nu-1)/2-o(1)}\to\infty\). They account for \(\gg H^2W/\log H\) distinct integer candidates, giving the stated exponent.

If \(0\le\nu\le1\), the windows can be narrower than one. For each prime \(b\in[H/3,H/2]\) and \(1\le k\le K=\lfloor c_0\sqrt{A/(RH)}\rfloor\), with \(c_0>0\) small, choose the unique integer \(x\in[A,2A)\) with \(b x\equiv k\bmod A\). Here \(b>n\), so \((b,A)=1\), and \(K<b\) for small enough \(c_0\); at \(\nu=1\) the fixed choice of the proportionality constant in \(H\) is absorbed by choosing \(c_0\). Then \(a=(b x-k)/A\) is an integer strictly between \(b\) and \(2b\), coprime to \(b\) since \(0<k<b\). We have \(x-aA/b=k/b\le W\). Different centres cannot give the same \(x\) because of the spacing bound; at fixed \(b\) different \(k\)'s give different \(x\). This yields \(\gg H K/\log H=A^{(5-\nu)/6-o(1)}\) distinct integers. In particular one can reach \(A^{5/6-o(1)}\) candidates for any fixed finite signed shift menu.

## A general Taylor-parity version

For any integers \(m,u,e\) with \(u\ge1,\ e\ge2,\ m\ge eu\), write \(n!=R A^m\) by taking the largest integer \(m\)th-power divisor. Put \(h=\lfloor m/u\rfloor-e\) and \(z=(a/b)A^u\) with \(1\le a/b\le2,\ a,b\le H\). Truncate the expansion of \(R A^m(z+w)^{-e}\) at degree \(h\) in \(w=x-z\). All powers of \(A\) in the expansion are nonnegative after substituting \(w=x-(a/b)A^u\); the truncated expression has denominator dividing \(a^{e+h}\), by expanding \((bx-aA^u)^k\) in each term. For fixed \(m,u,e\) the archimedean error is \(<H^{-(e+h)}\) whenever \(|w|\le z/4\) and
\[
 |w|\le \kappa_{m,u,e}
  \left(\frac{A^{(e+h+1)u-m}}{R H^{e+h}}\right)^{1/(h+1)},
 \qquad |c|\le \kappa_{m,u,e}\frac{A^{eu}}{H^{e+h}}.
\]
The Taylor remainder has the sign of \((-1)^{h+1}w^{h+1}\), with zero remainder only at \(w=0\). When \(h\) is odd the window clears every positive shift in the specified budget. When \(h\) is even it clears positive shifts on the backward half and negative shifts on the forward half. These conclusions apply to integer candidates without requiring primality.

A moving-parameter specialization with uniform constants fixes \(d\ge e\), takes \(m=du\), and sets \(Z=A^u\). Then \(n!=R Z^d\), \(h=d-e\), the radius is \(\kappa_{d,e}(Z/(R H^d))^{1/(d-e+1)}\), and the shift budget is \(\kappa_{d,e}Z^e/H^d\). Here \(\log R\le n\log m+O(n)\) for \(2\le m\le n\): primes \(q\le n/m\) cost at most \(m\vartheta(n/m)=O(n)\), while larger primes cost at most \(\sum n\log q/(q-1)=n\log m+O(n)\) by weighted Mertens. Thus if \(u\le n^\delta\) for fixed \(\delta<1/(d+1)\), Stirling gives \(\log(Z/R)\ge ((1-(d+1)\delta)/d+o(1))n\log n\). In particular a subpower bound \(H=Z^{o(1)}\) still allows divergent, exponentially wide windows at these moving centres.

For this fixed-\(d,e\) expansion one can also bypass the parity limitation at most centres when \(x\) is prime. Put \(C=\binom{d-1}{e-1}\). Multiplying the truncated part by \(a^d\) gives
\[
 a^d T=R b^e\sum_{k=0}^{d-e}(-1)^k\binom{e+k-1}{k}
         a^{d-e-k} Z^{d-e-k}(b x-aZ)^k.
\]
If \(\ell^j\parallel a\) and \(x>a\) is prime, then \(\ell\nmid b(bx-aZ)\). If \(j>v_\ell(C)\), the final summand in the sum has strictly smaller \(\ell\)-valuation than all the others. Integrality therefore requires
\[
 dj\le v_\ell(R)+v_\ell(C)
 \quad\text{whenever }j>v_\ell(C).
\]
In particular for the fixed maximal \(d\)th-power decomposition (\(u=1\)), \(v_\ell(R)\le d-1\), so no such \(j\) is possible. Thus a prime-power witness in the small-error window requires \(a\mid\binom{d-1}{e-1}\). At all other numerator choices, both signs of the moving shifts are excluded throughout the window. For moving \(u\), a prime divisor of \(a\) outside the support of \(RC\) already rules out integrality; in particular a numerator having a prime factor \(>n\) suffices for large \(n\) and fixed \(d,e\). These tests do not require a nonzero Taylor error, only its strict size bound.
