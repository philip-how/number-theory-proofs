# Entropy forces a large-order direct bilateral bank at prime rows

1 January 2027. This strengthens the actual nonprivate prime-row mass theorem using the rank-two entropy mechanism of the earlier fixed reciprocal-bank theorem. It applies to true contacts of the ORIGINAL values \(2^r+c\) at prime \(r\), not just inverse rows or derived norms. In addition to the larger distinct-prime count, a positive proportion of rows require a true bilateral source of order almost quadratic in the logarithm of the row scale.

Fix odd \(c>1\), let \(A=-2\), and for an actual odd prime contact \(p\mid2^r+c\) at large odd prime \(r\) put
\[
 D_p=\operatorname{ord}_p(A),\qquad Q_p=\operatorname{ord}_{\mathbb F_p^\times/\langle c\rangle}(A).
\]
A nonprivate source has \(Q_p=1\); since \(c=A^r\bmod p\), this means \(\langle A\rangle=\langle c\rangle\bmod p\), both have the common tame order \(D_p\), and \(r\) is coprime to \(D_p\). Thus it is an actual tame contact of BOTH fixed families \(2^n+c,\ c^v+2\).

There exists a fixed reduced prime progression and a sufficiently small constant \(\kappa>0\), depending on \(c\), such that for all sufficiently large \(X\), a positive relative proportion of its prime rows \(r\in[X,2X]\) have a genuine actual nonprivate factor of order
\[
       D_p>T,\qquad
       T=\left\lfloor \frac{\kappa(\log X)^2}
                                  {(\log\log\log X)^2}\right\rfloor.
\]
Moreover the distinct actual nonprivate primes of orders \(D_p>T\) across these prime rows number at least
\[
       \gg_c \frac{(\log X)^3}
                     {(\log\log X)(\log\log\log X)^3}.
\]
Their log heights are \(O_c(X)\). The quantitative claim concerns actual large-order bilateral contacts at prime original rows. As before, at least one fixed reciprocal family has unbounded contact at each such prime, but the current prime-row occurrence need not already be a square. No squarefree-infinitude result follows.

## 1. Original factor-product congruence

For a large odd prime row \(r\) write
\[
 M(r)=\prod_{\substack{p\mid2^r+c\\Q_p=1}}p^{v_p(2^r+c)}.
\]
Every other factor has \(Q_p=r\) and \(p=1\bmod r\); hence the actual product obeys \(M(r)\equiv c+2\bmod r\). The companion direct bilateral mass theorem constructed a fixed reduced prime progression on which every sufficiently large row has
\[
                    M(r)\ne c+2,\qquad M(r)\ge r+c+2.
\]
For completeness, if \(c+2\) has an odd prime divisor \(q_0\ne3\), take \(r\equiv-1\bmod\operatorname{ord}_{q_0}(-2)\); this order exceeds two, so \(q_0\) is absent from \(2^r+c\). If \(c+2=3^k\) with \(k\ge2\), the progression \(r\equiv5\bmod6\) gives \(2^r+c\equiv3\bmod9\), mismatching the original target depth \(k\). These progressions are reduced, and the prime number theorem gives \(\gg_c X/\log X\) such prime rows. At every actual factor \(p\ne r\) for large \(r\), since \(r\mid2^r+c\) would imply \(r\mid c+2\).

## 2. Rank-two inventory, native depth and entropy bits

For a nonprivate prime \(p\) denote
\[
 s_p=\min\{v_p(A^{p-1}-1),v_p(c^{p-1}-1)\}.
\]
Both tame generators lift into the subgroup of order \(D_p\) modulo \(p^{s_p}\) by the ordinary order formula. More explicitly their native depth at least \(s_p\) means reduction on the prime-to-\(p\)-order subgroup of units is injective and their equal tame subgroups lift together. Pigeonhole the signed monomials \(A^i c^j\bmod p^{s_p}\), \(0\le i,j\le\lfloor\sqrt{D_p}\rfloor\): there is a collision. The corresponding nonzero integer-pair difference gives a nonzero rational numerator of \(A^u c^v-1\), with \(|u|,|v|\le\sqrt{D_p}\), as \(2,c\) are multiplicatively independent even after ignoring signs. Its log absolute size is \(O_c(\sqrt{D_p})\). Thus
\[
                    s_p\log p\ll_c\sqrt{D_p}.
\]
The same rank-two argument modulo \(p\) bounds the distinct nonprivate prime inventory of tame order \(\le L\):
\[
                    N_c(L)\ll_c L^{3/2}/\log(2L).
\]
Indeed in each dyadic order range \(L/2<D_p\le L\), all corresponding primes divide the product of \(O(L)\) nonzero rational integer numerators \(A^u c^v-1\) with \(|u|,|v|\le\sqrt L\), whose total log size is \(O_c(L^{3/2})\). As \(p>D_p>L/2\), the count in this dyad is \(O_c(L^{3/2}/\log(2L))\). Sum dyadically, absorbing the bounded small orders.

At a tame contact \(r\), if the two native depths differ, its valuation is exactly \(s_p\), by comparing \(A^{rD_p}-1\) and \(c^{D_p}-1\) and using \(p\nmid rD_p\). If native depths agree, every tame contact has valuation at least \(s_p\); the condition that it exceed this by \(j\ge1\) determines at most one residue class modulo \(D_p p^j\), by LTE on the step \(A^{D_p}\). In either case the base tame phase is a reduced class modulo \(D_p\) (the actual \(r\) is coprime to \(D_p\)). Actual prime-row excess classes with a reduced modulus are counted by Brun–Titchmarsh; nonreduced classes can only contain a prime dividing \(D_p\) or \(p\), impossible for the actual prime rows under consideration.

For a finite row sample of size \(\gg_c X/\log X\), all of whose actual tame and lifted phases have moduli at most \(\sqrt X\), choose a row uniformly. The binary tame-occurrence indicator for \(p\) has success probability \(O_c(1/\phi(D_p))\); the additional valuation-layer indicator at depth \(s_p+j\), for each retained \(j\ge1\), has success probability \(O_c(1/(\phi(D_p)\phi(p^j)))\). This holds also if the sample is an arbitrary subset of the chosen progression rows, provided its size satisfies the displayed lower bound.

The binary entropy of a variable with probability bounded by \(\min(1,C/L)\) is \(O_C(\log(2L)/L)\) from \(h(w)\le w\log(e/w)\). Summing the tame bit and all retained extra bits, each prime's total entropy contribution is
\[
                 O_c\left(\frac{\log(2D_p)}{\phi(D_p)}\right)
\]
because \(\sum_{j\ge1}\log(2D_p p^j)/\phi(p^j)\ll\log(2D_p)\). If native depths differ, no extra bits are needed. Multivariate entropy is subadditive, and the exact prime-power product is determined by these occurrence and depth bits; no independence is assumed.

The rank-two inventory bounds the total bit entropy from ALL low-order primes \(D_p\le T\) by
\[
 \sum_{D_p\le T}O_c(\log(2D_p)/\phi(D_p))
          \ll_c \sqrt T\,\log\log(3T).
\]
Indeed the dyadic \(L\)-bin contains \(O(L^{3/2}/\log(2L))\) primes, each of weight \(\ll\log(2L)\log\log(3L)/L\) by the usual totient bound. Sum the resulting \(O(\sqrt L\log\log(3L))\) geometrically. For the stated \(T\) this is \(O_c(\sqrt\kappa\log X)\); choose the fixed \(\kappa\) small enough that it is always \(<(\log X)/16\) for row samples whose size is at least half the prime count of the fixed progression. More generally this choice works for the retained samples below, of size \((1-o(1))\) of that count.

## 3. Positive proportion of original rows genuinely need the large-order bank

Suppose, to the contrary, at least half the prime rows of the fixed progression at a large scale \(X\) have no actual nonprivate factors \(D_p>T\). Work with that low-only sample. From each \(p\) of order \(D_p\le T\) having possible excess depths, remove rows in the first excess class with modulus \(D_p p^j>\sqrt X\), if this class exists. This removes only \(O(N_c(T)(1+\sqrt X))=o(X/\log X)\) integer rows in total, because \(T\) is polylogarithmic, and removes all larger excess depths as their phases refine that first class. (There are no large tame moduli among these sources.) Thus the remaining low-only sample still has size \(\gg_c X/\log X\); in choosing the constant in Section 2 allow, for example, a third of the progression count.

On these rows every baseline prime log mass is \(s_p\log p\ll_c\sqrt T\), and every extra mass \(j\log p\le(\log X)/2\) by the first-crossing deletion. The exact total product therefore has \(\log M(r)=O_c(N_c(T)(\sqrt T+\log X))=(\log X)^{O(1)}\). For any fixed integer value \(m\) attained by \(M(r)\), the rows giving this value are distinct prime divisors of the nonzero integer \(m-(c+2)\) by the modular congruence and mismatch. Thus a value occurs on at most
\[
   \log|m-(c+2)|/\log X \ll_c (\log X)^{O(1)}
\]
prime rows. Dividing by the size of the low-only sample shows the entropy of its random exact product \(M(r)\) is \(\ge(1-o(1))\log X\), using the standard lower bound \(-\log(\max_m\Pr(M=m))\). But its entire bit entropy is \(<(\log X)/16\) since all factors are low-order. This contradiction proves at least half the prime rows of the fixed progression must have a true actual source with \(D_p>T\), for all sufficiently large \(X\). In particular the order threshold is not merely attained at an unspecified high-height prime.

## 4. High-order distinct-prime entropy

Let \(Z_{\rm hi}\) be the number of distinct actual nonprivate primes with \(D_p>T\) in the fixed progression rows. If \(Z_{\rm hi}\ge\sqrt X/(\log X)^2\), the asserted logarithmic-cubic bank bound is immediate. Otherwise the total number \(Z\) of distinct nonprivate primes on these rows satisfies \(Z\le Z_{\rm hi}+N_c(T)=O(\sqrt X/(\log X)^2)\). For each prime with tame order \(D_p>\sqrt X\), remove its actual phase (at most \(O(\sqrt X)\) integer rows). For each other prime having possible excess layers, remove the first class modulo \(D_p p^j>\sqrt X\), if present, with the same spacing bound. All these removals cost \(O(Z\sqrt X)=o(X/\log X)\), so almost all progression rows remain. Every retained actual source has tame and relevant lifted moduli at most \(\sqrt X\).

On the retained rows, by Section 2, each prime contributes baseline log mass \(O(X^{1/4})\) and extra log mass at most \((\log X)/2\). Hence \(\log M(r)\ll Z X^{1/4}\). A fixed attained product \(m\) occurs on at most \(O((1+Z X^{1/4})/\log X)\) rows since all are prime divisors of \(m-(c+2)\ne0\). The maximum probability of any such product is thus \(O((1+Z X^{1/4})/X)=O(X^{-1/4})\). Therefore the entropy \(H(M)\) of the exact product is at least \((1/4-o(1))\log X\).

Write \(M=M_{\rm lo}M_{\rm hi}\) according to \(D_p\le T\) or \(>T\), and use
\[
 H(M)\le H(M_{\rm lo})+H(M_{\rm hi}).
\]
The first term is at most \(O_c(\sqrt T\log\log(3T))<(\log X)/16\), by our choice of \(\kappa\). Hence \(H(M_{\rm hi})\gg\log X\). Each high-order prime contributes at most \(O_c(\log(2D_p)/\phi(D_p))\), which for \(D_p>T\) is \(O_c(\log(2T)\log\log(3T)/T)\), using the eventually decreasing majorant \(\log(2d)\log\log(3d)/d\). Subadditivity now yields
\[
             Z_{\rm hi}\gg_c \frac{T\log X}{\log(2T)\log\log(3T)}
                 \gg_c\frac{(\log X)^3}
                                 {(\log\log X)(\log\log\log X)^3}.
\]
These primes all occur as genuine factors of original values with \(r\le2X\), so \(\log p=O(X)\). This entropy argument also accounts for every actual excess valuation, rather than replacing the integer product by its radical.

## Scope and reciprocity

At each nonprivate prime, \(A,c\) have the same tame subgroup. Comparing native depths, the lower-native-depth base's tame contact lifts to all finite depths by cyclicity and the exact order formula; if equal both do. The sign \(A=-2\) poses no issue: the original tame phase occurs at an odd row, and one can preserve odd parity when lifting (if the tame order is even the class already does so, and if odd the full lifted period is odd so it can be added to adjust parity). Hence these are contacts of the original fixed positive sequence \(2^n+c\) or its fixed reciprocal \(c^v+2\), not derived moving shifts. There is no assertion of prime recurrence at higher lifted depths, nor that the counted first-power contacts are current square owners. The private high-rank singleton branch remains unresolved, and this theorem does not close Erdős #1102.