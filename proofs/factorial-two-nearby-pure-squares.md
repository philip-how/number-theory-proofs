# Two consecutive shifted factorials can both be squares at stretched-log-squared relative height

AI-assisted proof note, 21 December 2026. This constructs a moving positive shift. It says nothing about squarefreeness of the shift or of other rows.

## Theorem

For any fixed \(\kappa<1/(2\log 2)\), for every sufficiently large integer \(m\) there is a positive integer \(c\) such that
\[
 0<c\le m!\exp\bigl(-\kappa(\log m)^2\bigr)
\]
and both \(m!+c\) and \((m+1)!+c\) are perfect squares.

## 1. Balanced factorization target

Put \(M=m!\), \(D=mM\). If \(D=ab\) with \(a,b\) both even and \(s=\log(b/a)>0\), then \(x=(b-a)/2=\sqrt D\sinh(s/2)\), \(y=(b+a)/2\) are integers and \(y^2-x^2=D\). The exact target
\[
 s_0=2\operatorname{arsinh}(m^{-1/2})
\]
has \(\sqrt D\sinh(s_0/2)=\sqrt M\). A factorization with \(0<s-s_0\le E=o(m^{-1/2})\) therefore gives
\[
 0<c=x^2-M\ll M\sqrt m\,E,\qquad y^2=(m+1)!+c.
\]
We obtain such a factorization using only the original labels in \(m!\), plus its one additional factor \(m\).

## 2. Binary blocks and geometric shells

A block of \(2^k\) consecutive labels \(x,x+1,\ldots,x+2^k-1\) is assigned between \(a,b\) according to signs \((-1)^{s_2(j)}\), where \(s_2(j)\) is the number of binary ones of \(j\), and a positive sign assigns to \(b\). Its initial contribution to \(s\) is
\[
 S_k(x)=\sum_{j=0}^{2^k-1}(-1)^{s_2(j)}\log(x+j)
       =\prod_{i=0}^{k-1}(1-E_{2^i})\log x
\]
where \(E_hf(x)=f(x+h)\). Iterated integration of derivatives shows \(S_k(x)<0\) for \(k\ge1\): the \(k\) difference signs contribute \((-1)^k\), while the \(k\)-th derivative of log has sign \((-1)^{k-1}\). Flipping the full block increases \(s\) by \(\delta_k(x)=-2S_k(x)>0\). If its labels are contained in \([L,(1+\delta)L]\) then integration of \((k-1)!v^{-k}\) gives the exact inequalities
\[
 \frac{C_k}{((1+\delta)L)^k}\le\delta_k(x)\le\frac{C_k}{L^k},
 \qquad C_k=2(k-1)!\,2^{k(k-1)/2}.
\]

Fix \(q>1\) and \(0<\delta<q-1\). For the coarse order \(k=1\), use all consecutive disjoint pairs of labels in \([m/100,m]\). Their positive switch total tends to \(\log100>2\log2\) (sum \(2\log(1+1/x)\) over starts spaced two apart), and the maximum switch is \(O(m^{-1})\). For orders \(k\ge2\), use disjoint shells \([L_k,(1+\delta)L_k]\) below this coarse range, partitioned into as many disjoint complete order-\(k\) blocks as possible. Here starts and ends are rounded to integer labels, without changing the bounds that use real \(L_k\).

After finitely many initial orders, choose \(L_k=\lambda m q^{-k}\) with \(\lambda>0\) fixed depending on \(q,\delta\) and the initial levels. Whenever \(L_k/2^k\to\infty\), the number of complete blocks is at least \(\delta L_k/(2\cdot2^k)\) for large \(m\). Let \(U_k=C_k/L_k^k\) bound the maximum switch and \(T_k\) denote the total switches in the shell. For adjacent geometric shells,
\[
 \frac{T_k}{U_{k-1}}\ge
 \frac{\delta(k-1)}{4(1+\delta)}
       \left(\frac{q}{1+\delta}\right)^{k-1}.
\]
This is because \(C_k/C_{k-1}=(k-1)2^{k-1}\). It exceeds \(2\) at all sufficiently large orders, with the threshold depending only on \(q,\delta\). For the finitely many earlier orders choose each shell sufficiently far below the preceding one, using a fixed ratio (and with the shell still a fixed positive multiple of \(m\)), so its total switches exceed twice the previous maximum. This is possible since for fixed \(k\ge2\) the total lower bound is a positive constant times \(L_k^{1-k}\), while the previous maximum is fixed once the preceding shell has been chosen. At order \(2\) use the coarse maximum \(O(m^{-1})\) for comparison. The initial geometric shell may be placed by this rule before continuing with ratio \(q\). Because \(1+\delta<q\), all later shells are disjoint as well.

Use orders through
\[
 K=\left\lfloor\frac{\log m}{2\log q+\log2}\right\rfloor .
\]
The smallest shell has \(L_K/2^K=m^{\log q/(2\log q+\log2)+o(1)}\to\infty\), so the block count bound holds uniformly including the largest orders. At every order initialize all blocks with their negative contributions \(S_k\).

## 3. Balance and select the switches

The total magnitude of the initial contributions is \(O(\log m)\), enough for the next step even with growing \(K\). Indeed inside every binary block pair neighboring indices (the Thue–Morse signs are opposite at indices \(2h,2h+1\)); the absolute value of the signed log sum is bounded by the sum of \(\log(1+1/(x+2h))\) over these pairs. Sum over disjoint labels; this is at most \(O(\log m)\), also covering the coarse pairs. Reserve an even \(O(\log m)\) number of occurrences of the prime \(2\) from the original labels below \(L_K/2\), enough for the balancing described below. Such a reserve exists because \(L_K\) grows by a fixed positive power of \(m\) and these labels do not meet any block. Split the rest of the unreserved prime occurrences of \(D\) greedily between \(a,b\) (put each next prime on the currently smaller side), giving a remainder log ratio with absolute value at most \(\log m\). Factorizing unused labels does not affect their product. Initially split the reserved twos equally, then move individual twos between sides; each move shifts \(s\) by \(2\log2\). A sufficiently large constant multiple of \(\log m\) reserved occurrences thus allows an initial \(s\le s_0\) with \(s_0-s<2\log2\), keeping both \(a,b\) even.

In the coarse reservoir, switch a last prefix of blocks not exceeding the target \(s_0\), in any fixed order. Its total switch exceeds the whole deficit, so the remaining deficit is smaller than the maximum coarse switch. Proceed through shells \(2,\ldots,K-1\) taking the last switch prefix not exceeding the target at each shell. Its total exceeds the preceding maximum, so each remaining deficit is bounded by that shell's maximum. In the final shell take the first prefix crossing the target **strictly** (if a prefix hits it exactly, use the next block). This exists because the final total exceeds the incoming deficit. The resulting overshoot is positive and at most \(U_K\).

Using \(L_K=\lambda m q^{-K}\) and \(\log((K-1)!)=O(K\log K)\),
\[
 \log U_K
 \le -K\log m+(\log q+\tfrac12\log2)K^2+O(K\log K)
 =-\left(\frac{1}{4\log q+2\log2}+o(1)\right)(\log m)^2.
\]
Every change was an orientation change of disjoint labels, so the factorization stays exact. Section 1 gives the same leading coefficient for \(\log(c/M)\), since the factor \(\sqrt m\) only contributes \(O(\log m)\). Taking fixed \(q>1\) sufficiently close to \(1\) proves the claim for every \(\kappa<1/(2\log2)\). This is a finite two-row pattern, not an unrestricted all-good or eventual-good result.


## Multipliers and rows separated by up to a logarithm

The same construction is uniform for a second coefficient \(R m!\), where \(R\) is an integer with \(2\le R\le\exp(a(\log m)^2)\) and \(0<a<1/\log2\). For any fixed \(a/2<\kappa<1/(2\log2)\) it gives
\[
0<c\le m!\exp\bigl(-(\kappa-a/2-o(1))(\log m)^2\bigr)
\]
such that both \(m!+c\) and \(Rm!+c\) are squares. Take \(D=(R-1)m!\) and target \(s_0=2\operatorname{arsinh}((R-1)^{-1/2})\). The disjoint binary blocks still use only labels from \(m!\). In the unused part of \(D\) each prime factor has logarithm \(O((\log m)^2)\), so the balancing step now reserves \(O((\log m)^2)\) factors of two; there are still more than enough labels below the smallest shell. The rest of the overshoot bound is unchanged. Writing \(E=s-s_0\), at \(s_0\) we have \(\sqrt D\sinh(s_0/2)=\sqrt{m!}\), and Taylor's formula gives
\[
c/m!\ll \sqrt R\,E+R E^2
\]
for small \(E>0\); this is the stated exponent. In particular take \(R=(m+h)!/m!\) for \(1\le h\le a\log m\). Here \(\log R\le(a+o(1))(\log m)^2\), which only changes the displayed \(o(1)\).
