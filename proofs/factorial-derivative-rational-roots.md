# Nonintegral roots of derivatives of consecutive products

*AI-assisted proof note. The application to shifted factorials concerns pairs of contacts, not isolated prime squares or a complete case of Erdős #1102.*

Put \(P_h(X)=\prod_{i=1}^h(X+i)\). Among all derivatives \(P_h^{(j)}\), \(0\le j\le h\), the only **nonintegral rational** root is \(X=-(h+1)/2\), occurring exactly when \(h\) is even and \(j\) is odd. In fact, at each odd prime \(q\), no derivative has a root in \(\mathbb Q_q\setminus\mathbb Z_q\); at \(q=2\) the same sole midpoint exception applies. Integral roots are a different question: for example \(P_8^{(5)}\) has roots at \(-3\) and \(-6\).

The polynomials are in the classical higher-order Bernoulli family ([generating-function convention](https://dlmf.nist.gov/24.16.E1)). The identity \(P_h(X)=B_h^{(h+1)}(X+h+1)\) follows by substituting \(w=e^t-1\) in the formal residue for \([t^h](t/(e^t-1))^{h+1}e^{(X+h+1)t}\). Differentiating gives \(P_h^{(j)}(X)/(h)_j=B_{h-j}^{(h+1)}(X+h+1)\), where \((h)_j=h(h-1)\cdots(h-j+1)\). The proof below uses elementary symmetric coefficients directly.

## Odd denominators and denominators divisible by four

For an integer \(b\ne0\) and a \(q\)-adic unit \(r\), set \(E_k=e_k(r+b,\ldots,r+bh)\), \(0\le k\le h\). If \(q\mid b\) is odd, or \(q=2\) and \(4\mid b\), then
\[
 v_q(E_k)=v_q\binom hk.                                           \tag{1}
\]
Here \(e_k\) denotes the elementary symmetric function. To prove this, let \(a_t(H)=e_t(1,\ldots,H)\) for nonnegative integers \(H\). The recurrence
\[
 a_t(H)-a_t(H-1)=H a_{t-1}(H-1)
\]
shows by induction that \(a_t(H)\) is a polynomial of degree at most \(2t\), integer-valued on nonnegative integers. Its Newton expansion in \(\binom Hs\) has integer coefficients, so \((2t)!a_t(H)\in\mathbb Z[H]\). It vanishes for \(0\le H<t\), hence the quotient by the monic polynomial \((H)_t\) has integer coefficients. Expanding \(E_k\) by the number \(t\) of \(bi\)-terms gives
\[
 \frac{E_k}{\binom hk r^k}
   =\sum_{t=0}^k r^{-t}b^t (k)_t\frac{a_t(h)}{(h)_t}.
\]
Every term with \(t\ge1\) is divisible by \(q\): the only possible denominator just identified divides \((2t)!\); its valuation is at most \(t-1\) for odd \(q\), and at most \(2t-1\) for \(q=2\), by Legendre's formula. The constant term is 1, proving (1).

The same proof works with \(i\) replaced by any integer-valued polynomial \(T(i)\) of degree \(d\) on the positive integers, provided \((q-1)v_q(b)\ge d+1\). In this case the degree bound for \(a_t(H)=e_t(T(1),\ldots,T(H))\) is \((d+1)t\), and the valuation of \(((d+1)t)!\) is strictly less than \((d+1)t/(q-1)\).

## Exact valuations when \(b=2\)

Let \(r\) be a \(2\)-adic unit and \(R=r+h+1\). Use \(v_2(0)=+\infty\).

**Even \(h=2m\).** The centered progression consists of \(R\pm(2i-1)\) for \(1\le i\le m\), with \(R\) even. Write \(f_s=e_s(1^2,3^2,\ldots,(2m-1)^2)\). Because \((2i-1)^2=1+8\,i(i-1)/2\), the polynomial variant of (1) gives \(v_2(f_s)=v_2\binom ms\). Taking coefficients in the product of paired factors gives
\[
 E_k=\sum_{0\le s\le\lfloor k/2\rfloor}(-1)^s f_s
                      \binom{2m-2s}{k-2s}R^{k-2s}.
\]
For \(k=2j\), compare the term \(s=j-\ell\) with \(s=j\). If \(R\ne0\), the difference of their valuations is \(v_2\binom j\ell+2\ell v_2(R)\): use \(v_2\binom{2A}{2\ell}=v_2\binom A\ell\) and \(\binom m{j-\ell}\binom{m-j+\ell}{\ell}=\binom mj\binom j\ell\). For \(k=2j+1\) the difference is unchanged, since \(\binom{2A}{2\ell+1}=\frac{2(A-\ell)}{2\ell+1}\binom{2A}{2\ell}\) and \(A-\ell=m-j\) is fixed. Thus the last term is uniquely smallest. At \(R=0\) only the last even term survives, and every odd coefficient vanishes. In all cases,
\[
 \begin{aligned}
 v_2(E_{2j})&=v_2\binom mj,\\
 v_2(E_{2j+1})&=v_2\binom mj+1+v_2(m-j)+v_2(R).
 \end{aligned}                                                    \tag{2}
\]
The odd formula only uses \(0\le j<m\).

**Odd \(h=2m+1\).** Here \(R\) is odd, and the offsets from it are 0 and \(\pm2i\), \(1\le i\le m\). Put \(g_s(m)=e_s(1^2,\ldots,m^2)\). We show \(v_2(4^s g_s(m))\ge v_2\binom ms+1\) for \(1\le s\le m\). Write
\[
 g_s(m)=\sum_{i=s}^{3s}\alpha_i\binom mi.
\]
Indeed, choose \(s\) distinct indices \(j\) in \(\{1,\ldots,m\}\), and for each choose an ordered pair from \(\{1,\ldots,j\}^2\). Group these objects by the number \(i\) of distinct labels used by the \(s\) indices and all the ordered pairs, preserving their relative order. The resulting counts \(\alpha_i\) are independent of \(m\). If exactly \(t\) of the pairs have different entries, then \(i\le2s+t\). Swapping the entries of those \(t\) ordered pairs acts freely, so \(2^{\max(0,i-2s)}\mid\alpha_i\). In the quotient \(4^s\alpha_i\binom mi/\binom ms\), terms with \(i>m\) are zero, and the others have valuation at least
\[
 2s+\max(0,i-2s)+v_2(s!)-v_2(i!)\ge1.
\]
This proves the claim. Now
\[
 E_k=\sum_{0\le s\le\lfloor k/2\rfloor}(-1)^s4^s g_s(m)
                      \binom{2m+1-2s}{k-2s}R^{k-2s}.
\]
For \(k=2j\) or \(2j+1\), \(v_2\binom{2M+1}{k-2s}=v_2\binom M{j-s}\) with \(M=m-s\), by the valuation of a factorial. The identity \(\binom ms\binom{m-s}{j-s}=\binom mj\binom js\) makes every term with \(s\ge1\) strictly higher in valuation than the constant-index term. Thus \(v_2(E_k)=v_2\binom{h}{k}\).

Finally \(b^{h-j}P_h^{(j)}(r/b)/j!=E_{h-j}\). For a \(q\)-adic input of negative valuation take \(b=q^{-v_q(X)}\) and \(r=bX\). Equations (1) and (2) and the odd-length formula give the stated local and rational root classification.

## Nonzero levels of bounded denominator

For \(k\ge1\) let \(Q_{h,k}(X)=P_h^{(h-k)}(X)/(h)_{h-k}\), the monic degree-\(k\) normalized derivative. If \(x=r/b\) is in lowest terms with \(b\ge2\), (1) gives \(v_q(Q_{h,k}(x))=-k v_q(b)\) at each odd \(q\mid b\), and at \(q=2\) when \(4\mid b\). For \(b=2\) the valuation is \(-k\), except when \(h\) is even and \(k\) odd, when it is \(-k+v_2(r+h+1)\).

Consequently if \(Q_{h,k}(x)\) is a nonzero ratio of signed squarefree integers with absolute value at most \(B\), and \(k\ge2\), any nonintegral rational input must have \(b=2\), \(h\) even, \(k\) odd, and \(2^{k-1}\mid r+h+1\). In particular there is no such input when \(2^{k-1}>h-1+2B^{1/k}\). Indeed the average of the \(k\)-fold products of the factors \(x+i\) equals \(Q_{h,k}(x)\). If \(x\) is outside their root interval \([-h,-1]\), all factors have the same sign and the absolute value of their average product is at least the \(k\)th power of the distance to that interval. Therefore \(|r+h+1|\le h-1+2B^{1/k}\), and this integer is nonzero for the nonzero level.

## Removing the reflected exception at cube depth

Use the notation of the [rational anchor pair argument](factorial-growing-rational-anchor-square-count.md), with \(p>b\), \(r=bn-ap\), \(F(Y)=\prod_{i=1}^h(Y+bi)\), and signed targets \(c,d\). If \(p^3\) divides both \(n!+c\) and \((n+h)!+d\), the transfer is
\[
 A+apC+a^2p^2D_2\equiv0\pmod{p^3},\qquad
 A=cF(r)-db^h,\quad C=cF'(r),\quad D_2=cF''(r)/2.
\]
For \(b\ge3\), \(C\ne0\). At \(b=2\), \(C=0\) is possible only for the reflected pair \(r=-(h+1)\) with \(h\) even. In that case \(D_2\ne0\), by (2); here \(h\ge2\). Thus one can charge the pair to a prime divisor of the first nonzero marker among \(A,C,D_2\). If the preceding markers vanish, this follows by dividing the congruence by the corresponding power of \(p\) and using \(p\nmid a\). All three markers have the previous logarithmic height bound. The same row and exceptional-prime counts therefore hold for cube divisors, with at most one uncharged hit in each band, including denominator two.

Also in the short logarithmic bands of the preceding paper, with \(|c|,|d|\le p^\beta\), \(b\ll(\log p)^\alpha\), and a strict gap margin below \(((1-\beta)/(1+\alpha))\log p/\log\log p\), all three weighted marker coefficients \(A,aC,a^2D_2\) have absolute value below \(p\). A pair of cube hits is impossible, since the transfer would force the three coefficients to vanish successively. More precisely, given a cube hit and a reconstructed first-power neighbor in such a short band, the neighbor has valuation exactly one unless it is the exceptional reflected neighbor; in that case its valuation is exactly two. The first nonzero Taylor coefficient proves these assertions by transfer from the known hit. This does not determine whether a band has an initial hit or control square divisors at other slopes.
