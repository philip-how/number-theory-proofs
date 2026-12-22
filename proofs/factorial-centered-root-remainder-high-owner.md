# High-owner lower bound for the actual centered factorial-root remainder

22 December 2026. The named input is the independently kernel-checked [effective rational abc inequality](https://math.mit.edu/~drew/alpoge-anon-claude/), in the explicit form used in the [factorial radical-deficit calculation](factorial-radical-deficit-checked-abc.md). This gives a bound on a canonical remainder at a genuine square owner, not an exclusion of arbitrary square owners. It concerns the actual factorial-root residue, not a modeled base digit.

Fix \(c\ne0\), write \(F=\log(n!)\), \(\ell=\log\log n\), and \(K_0=12\log2\). Let \(p>n\) be an actual prime with \(p^2\mid n!+c\). For any integer
\[
               2\le d\le \kappa\ell,\qquad 0<\kappa<1/(2K_0),
\]
factor \(n!=D U^d\) with \(D=k_d(n!)\) the \(d\)-power-free kernel and \(U>0\) integral. Take the actual centered residue
\[
 r \equiv U\pmod{p^2}, \qquad |r|\le p^2/2,\qquad g=\gcd(U,r).
\]
Then \(r\ne0\) and, uniformly over every such actual prime and degree, the checked effective abc estimate implies
\[
 \boxed{\quad
 \log |r|\ge \log p+\log g-\vartheta(n)
                 -(K_0+o(1))\,\frac{F}{d\ell}.
 \quad} \tag{1}
\]
Here \(\vartheta(n)=\sum_{q\le n,\ q\ {\rm prime}}\log q\). For example \(\log |r|\ge(1-o(1))\log p\) whenever \(\log p/(n+F/(d\ell))\to\infty\).

For the explicit canonical degree-\(d\) polynomial fitting \(R=(n!+c)/p^2\), the constant coefficient is \(h=(D r^d+c)/p^2\), integral by the actual owner congruence. If \(\log p\ge \epsilon F/\ell\) for a fixed \(\epsilon>0\) and \(d=(\kappa+o(1))\ell\), (1) gives
\[
                         \log |h|\ge(\kappa\epsilon-o(1))F. \tag{2}
\]
Thus at these genuine highest-scale owners even the centered constant is necessarily factorial-scale when taking this growing degree. This describes a coefficient of the explicit canonical representation; it does not assert minimality at these degrees, beyond the separate [checked coefficient-height optimum](factorial-canonical-growing-degree-coefficient-height.md).

## Proof

The checked effective rational abc bound on \(n!+c\), as in the cited radical-deficit calculation, gives
\(\log p\le(K_0+o(1))F/\ell\), uniformly at actual square owners. Also \(\log D=o(F)\) uniformly in \(d\le\kappa\ell\), for instance from the [uniform whole-factorial kernel estimate](factorial-interval-growing-power-kernel-uniform.md). Thus \(\log U=(1-o(1))F/d\). Our strict choice of \(\kappa\) gives \(2\log p\le(1-\delta)F/d\) for a fixed \(\delta>0\) and large \(n\), so \(p^2/U=o(1)\) uniformly.

Write \(U=p^2Y+r\). Here \(Y>0\), \(\log Y=\log U-2\log p+o(1)\), and \(p\nmid U\) because \(p>n\), hence \(p\nmid r\). Dividing the additive relation by \(g\) also divides \(Y\) by \(g\), since \(\gcd(g,p)=1\). The primitive coprime triple (put the negative term on the other side if \(r<0\)) has largest logarithmic height
\[
 t=\log U-\log g+o(1)\gg F/d,
\]
using \(g\le |r|\le p^2/2\). Its radical is bounded above by
\[
 \operatorname{rad}(U)\,\frac{|r|}{g}\,p\,\frac{Y}{g}
       \le \exp(\vartheta(n))\,\frac{|r|pY}{g^2}.
\]
Indeed \(U\) divides \(n!\); the other two terms can be bounded by their absolute integer values, with the power of \(p\) replaced by a single factor. Subtracting its logarithm from \(t\) gives the lower bound on the radical deficit
\[
             \log p-\log|r|+\log g-\vartheta(n)+o(1).
\]

The checked explicit abc statement at allowance \(\eta=(K_0+o(1))/\ell\), with additive log constant \(O(\sqrt n)\), gives a deficit at most \(\eta t+O(\sqrt n)\) uniformly at the indicated heights. One may choose the integer allowance parameter as in the linked effective-abc proof. Since \(t\le (1+o(1))F/d\), and \(\sqrt n=o(F/(d\ell))\), comparison proves (1). 

Under the additional hypothesis for (2), the loss \(\vartheta(n)+(K_0+o(1))F/(d\ell)\) in (1) is \(o(\log p)\). Also \(D\to\infty\) uniformly in these degrees and \(r\) is a nonzero integer, so \(D|r|^d\) dominates fixed \(|c|\). The exact coefficient has logarithmic magnitude
\[
 \log |h|=\log D+d\log |r|-2\log p+o(1)
          \ge (d-2-o(d))\log p
          \ge (\kappa\epsilon-o(1))F.
\]
This proves the bound.

The proof of (1) in fact uses the owner only to place the rough modulus in the indicated height range and to guarantee its coprimality with the factorial root. It neither prohibits a centered residue of the permitted large magnitude nor produces a squarefree value.
