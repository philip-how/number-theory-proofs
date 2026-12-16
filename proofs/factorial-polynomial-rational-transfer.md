# Exact local transfer for polynomial-shifted factorials

*AI-assisted proof note, December 2026. No priority claim.*

Let \(P,Q\) be fixed integral polynomials and \(h\ge1\) a fixed gap. Put
\[
 G(X)=Q(X+h)-P(X)\prod_{i=1}^h(X+i).
\]
Fix a rational anchor \(0<a/b<1\) in lowest terms and a depth \(k\ge1\), and set \(x=n-ap/b\). Suppose \(G\ne0\) has degree \(D\). If \(k\le D\), then in a window
\[
 |x|\le\delta\,p^{1/(D-k+1)}
\]
with a sufficiently small fixed \(\delta>0\), an actual common prime-power contact
\[
 p^k\mid n!+P(n),\qquad p^k\mid(n+h)!+Q(n+h)
\]
forces \(x\) to be an exact rational root of \(G\) of multiplicity at least \(k\), for all sufficiently large primes \(p\). Conversely any such root gives the second divisibility **conditional on the first contact** at its lattice row. If \(k>D\) there is no contact for large \(p\) in any \(n=O(p)\) range with \(n\to\infty\). If \(G\equiv0\), the transfer is automatic at every depth.

This extends exact local transfer from [constant-shift shared powers](factorial-transfer-separability-and-shared-powers.md) to polynomial shifts. In special constant-shift square cases, the [earlier rational-tube estimates](factorial-rational-tube-double-squares.md) use the extra coefficient structure to give wider tubes. No isolated-contact bound is asserted here.

## Taylor truncation and denominator obstruction

Subtract the first factorial congruence multiplied by the consecutive product from the second. The result is \(G(n)\equiv0\bmod p^k\). In the rational lattice \(n=x+ap/b\), the truncated Taylor expression
\[
  \sum_{i=0}^{k-1}(ap/b)^i G^{(i)}(x)/i!
\]
becomes an integer after multiplying by the fixed denominator \(b^D\). All omitted terms are zero modulo \(p^k\). Its absolute value after clearing denominators is less than \(p^k\) for sufficiently small \(\delta\) and all large \(p\): the \(i=k-1\) term is \(O(p^{k-1}(1+|x|)^{D-k+1})\), and all earlier terms carry additional factors \(O(((1+|x|)/p)^{k-1-i})\) relative to this upper bound. Hence the truncation vanishes as an integer. For sufficiently large \(|x|\), its last term is also bounded below in order of magnitude by \(p^{k-1}|x|^{D-k+1}\) and dominates the earlier terms when \(\delta\) is small. Thus only a bounded set of \(x\in b^{-1}\mathbb Z\) can remain. For each fixed such \(x\), the truncation is a polynomial in \(p\), which must be identically zero to vanish for arbitrarily large \(p\). This gives every derivative through order \(k-1\) equal to zero. Conversely that root condition makes the full Taylor expansion divisible by \(p^k\), and hence transfers the first contact. If \(k>D\) use the nonzero integer \(G(n)=O(p^D)\) instead.

Moreover \(x=(bn-ap)/b\) has exact denominator \(b\) at all large \(p\). Each such root of multiplicity at least \(k\) contributes a primitive factor \((bX-u)^k\) to \(G\) by Gauss's lemma, where \((u,b)=1\). The number of possible starting offsets is at most
\[
 \min_{q\mid b}\left\lfloor
       \frac{v_q(\operatorname{lc}(\operatorname{prim}G))}
            {k\,v_q(b)}
              \right\rfloor .
\]
Here \(\operatorname{prim}\) denotes the primitive part. For \(P=Q=F\ne0\) the leading coefficient of \(G\) is \(-\operatorname{lc} F\) and its content is divisible by that of \(F\). In particular \(b^k\nmid\operatorname{lc}(\operatorname{prim}F)\) rules out all these common contacts.

## Polynomial midpoint square gates

Now let \(m=(p-1)/2,\ n=m+s\), take a nonzero fixed \(F\in\mathbb Z[X]\) of degree \(d\), and write \(x=s-1/2\). Work in \(|s|\le(1/2-\varepsilon)\log p/\log\log p\), or with any fixed offset. Set \(R_s\) to the signed factorial ratio at \(p=0\):
\[
 R_s=\prod_{j=1}^s(j-1/2)\quad(s\ge0),\qquad
 R_s=\left(\prod_{s<j\le0}(j-1/2)\right)^{-1}\quad(s<0),
\]
and let \(S_s\) be the corresponding signed sum of reciprocals (positive for a displayed product, negative for an inverse product).

At \(p\equiv1\bmod4\) the congruence \((m!)^2=-1\bmod p\) gives the strictly positive marker \(R_s^2+F(x)^2\) after clearing denominators. Its size is below \(p\) in the stated window for large \(p\), so there is no tame contact. At \(p\equiv3\bmod4\) write \(\sigma=m!\bmod p\in\{1,-1\}\). For an actual contact, clearing the similarly small tame marker forces the rational equality \(F(x)=-\sigma R_s\). This restricts \(s\) to \(-1\le s\le d\): for \(s\le-2\) the reduced denominator of \(R_s\) has an odd prime factor while \(F(x)\) is dyadic; for \(s\ge0\), \(v_2(R_s)=-s\) and \(v_2(F(x))\ge-d\).

At these exceptional offsets the actual square contact is equivalent to the exact atom congruence
\[
 W_p+2q_p(2)=S_s-\frac{F'(x)}{F(x)}\pmod p .
\]
Indeed Wilson reflection gives \(m!\equiv \sigma(1-p(W_p+2q_p(2))/2)\bmod p^2\) using \(H_m\equiv-2q_p(2)\bmod p\). The transfer ratio is \(R_s(1+pS_s/2)\) and \(F(n)=F(x)+pF'(x)/2\bmod p^2\). Substitution gives the stated sign of the derivative term.

In particular if the same prime square contacts \(K\) midpoint rows in this window, each fixed positive gap \(h\le d+1\) has at most \(\lfloor v_2(\operatorname{lc}(\operatorname{prim}F))/2\rfloor\) starting offsets by the double-root obstruction. Therefore
\[
 \binom K2\le(d+1)\left\lfloor
                  v_2(\operatorname{lc}(\operatorname{prim}F))/2
                \right\rfloor .
\]
If the primitive leading coefficient is not divisible by four, at most one such square contact is possible. The exact atom need not be rare for this shared-contact conclusion, and it is not asserted rare for an individual row.
