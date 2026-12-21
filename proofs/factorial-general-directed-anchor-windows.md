# Full directed prime-exclusion windows at rational factorial anchors

*AI-assisted proof note for [Erdős #1102](https://www.erdosproblems.com/1102). All unconditional results concern the **selected** prime only. They do not prove squarefree infinitude for a fixed factorial shift.*

Fix a nonzero integer shift \(c\), and let \(L\) be an admissible exponent in [Linnik's theorem](https://www.mathnet.ru/eng/cheb681). At a reduced rational anchor \(a/e\), \(0<a<e\), write \(m_a=\lfloor ap/e\rfloor\). An entire directed window means the offsets \(0,1,\ldots,H\) for a forward window or \(-H,\ldots,0\) for a backward window, including the anchor.

The earlier [clean rational anchor intervals](factorial-clean-rational-anchor-intervals.md) yield clean intervals displaced a controlled distance from arbitrary anchors, even simultaneously for all shifts in a growing menu. The new assertion below instead places the exact anchored windows in one common direction and exploits reflection to allocate the two **opposite** shifts \(+c,-c\) to distinct anchors. Unlike the [half-offset screens](factorial-odd-denominator-thue-morse-screen.md), each of the stated windows is wholly clean for its designated sign.

## 1. All reduced anchors of one denominator

For any fixed odd denominator \(e\ge3\), or any \(e\) divisible by 4, there are arbitrarily large primes \(p\) for which **every** reduced anchor of denominator \(e\) has a full directed window of width \(H\ge\kappa\log p/e\), for any fixed \(\kappa<1/L\). Exactly \(\varphi(e)/2\) of these windows reject \(p\mid n!+c\) throughout, and the complementary half reject \(p\mid n!-c\) throughout. Which sign is rejected can depend on the anchor; no assertion is made that the other sign hits.

For \(e\equiv2\bmod4\), \(e\ge10\), at least one pair of reflected reduced anchors enjoys opposite-sign full windows with the same width. As \(e\to\infty\) in these denominators, the guaranteed count of anchors per sign is
\[
                  \left(\frac14-o(1)\right)\varphi(e).
\]
More precisely one may use at least \(A_+A_-/\varphi(e)\) anchors per sign, where \(A_\pm\) count the reduced numerators \(0<a<e\) with \(a\equiv1,3\bmod4\), respectively. Integer rounding is implicit in the guaranteed count.

**Uniform prime population.** Fix \(\delta>0\) and \(0<\kappa<1/L\). Uniformly for \(3\le e\le(\log X)^{1-\delta}\) in the above cases, put \(H=\lfloor\kappa\log X/e\rfloor\). There are at least \(X^{\kappa+o(1)}\) primes \(p\le X\) with all the corresponding directed windows of length \(H\). For growing \(e\equiv2\bmod4\) the stated fraction is uniform. The error in the exponent tends to zero uniformly over those denominators.

### Even anchor parity and reflection

For primes \(p\equiv3\bmod4\) with \(p\nmid e\), Wilson's theorem gives
\[
 \chi(m_a!)\,\chi(m_{e-a}!)=
 \chi((-1)^{m_a+1}),\qquad \chi=(\,\cdot\,/p),
\]
because \(m_{e-a}=p-1-m_a\). Thus an even anchor \(m_a\) and its reflection are both even and have opposite factorial signs. For either nonzero unit target, exactly one of these two anchors is rejected by the quadratic sign. The two targets \(\chi(c)\) and \(\chi(-c)\) are opposite.

* If \(e\) is odd, impose \(p\equiv1\bmod2e\) and \(p\equiv7\bmod8\), compatible by CRT. Then \(m_a=2ka\) for every reduced \(a\), so all anchors are even; \(\chi(2)=+1\).
* If \(4\mid e\), impose \(p\equiv e-1\bmod2e\). Here \(p=(2k+1)e-1\) and every reduced numerator \(a\) is odd. Hence \(m_a=(2k+1)a-1\) is even, and \(p\equiv3\bmod4\). The two-adic class can be fixed further if necessary.
* If \(e\equiv2\bmod4\), any reduced \(u\bmod2e\) with \(u\equiv3\bmod4\) gives possible even anchors according as \(au\bmod2e\) lies in the lower half \((0,e)\). Average over these \(\varphi(e)\) choices of \(u\). Multiplication by a given reduced \(a\) maps this set bijectively onto the mod-4 class with opposite sign to \(a\); within the lower half there are \(A_-\) or \(A_+\) members, respectively. Thus the average number of even anchors is \(2A_+A_-/\varphi(e)\). Choose one class attaining at least the average and partition its even anchors into reflected pairs. Further, by inclusion-exclusion over divisors of the odd part of \(e\), \(|A_+-A_-|\le2^{\omega(e/2)}\): each alternating odd character sum on a divisor progression costs at most one. The ratio \(2^{\omega(e/2)}/\varphi(e)\) tends to zero as \(e\to\infty\) (write out the Euler factors \(2/(q^{v_q(e/2)-1}(q-1))\)). This proves the asymptotic fraction. For \(e=2m\) odd \(m\ge5\), there is also always a choice making \(m_1\) even: use \(u=m+2\) if \(m\equiv1\bmod4\), or \(u=m-4\) if \(m\equiv3\bmod4\). In each case \(0<u<e,\ (u,2e)=1,\ u\equiv3\bmod4\). Then the anchors \(1/e,(e-1)/e\) give at least one opposite pair even if the average bound is small.

In all cases fix a compatible reduced residue class modulo a multiple of \(8e\) (indeed \(8e\) suffices); this fixes \(\chi(e)\).

### The common-direction character prescription

At each reduced anchor write \(r_a=ap\bmod e\), \(1\le r_a<e\). Its step multiplier is
\[
                        m_a+i\equiv(ei-r_a)/e\bmod p .
\]
Take all odd primes \(q\nmid e\) up to \(eH\), together with the odd prime factors of \(c\) not dividing \(e\), and prescribe \(\chi(q)=+1\). These constraints are compatible with the fixed class modulo \(8e\), by quadratic reciprocity and CRT. Positive step numerators forward (\(i=1,\ldots,H\)) and positive magnitudes backward (\(i=0,-1,\ldots,-H+1\)) are coprime to \(e\) and at most \(eH\). Their prime factors are therefore prescribed \(+1\), including 2 if it occurs: when \(e\) is odd we required \(\chi(2)=+1\), and for even \(e\) the numerators are odd.

If \(\chi(e)=+1\), the forward step character is \(+1\); if \(\chi(e)=-1\), the backward step character is \(+1\) since \(\chi(-1)=-1\). In the corresponding common direction the factorial signs do not change along any of the windows. This proves all allocations by reflection. In the case \(4\mid e\), \(\chi(e)=+1\) actually holds: for every odd \(q\mid e\) the base class has \(p\equiv-1\bmod q\), and reciprocity gives \(\chi(q)=+1\); the power of 2 contributes \(+1\) because its exponent is 2 or because \(p\equiv7\bmod8\) when the exponent is at least 3. Odd \(e\) as above has \(\chi(e)=(-1/e)\), so the chosen direction is explicit.

### Modulus and count

As \(a\) ranges over all reduced numerators, so does \(r_a\), and the magnitudes in the chosen direction cover exactly the integers \(1\le u\le eH\) coprime to \(e\). Thus the prescriptions for this whole family require no more primes than those used for one interval of integers up to \(eH\). Let \(R_H\) be their odd prime-product modulus, omitting factors of \(e\) and including fixed extra factors of \(c\). For fixed \(e\), \(\log R_H=(e+o(1))H\) by the prime number theorem. Attach an auxiliary prime modulus between \(200eH\) and \(400eH\) with least residue above \(100eH\), ensuring physical indices in every window. The log-modulus overhead is \(O_e(\log H)\). Linnik yields an unbounded sequence with \(\log p\le(Le+o(1))H\), proving the fixed-width assertion.

For the population statement take \(e\le(\log X)^{1-\delta}\), \(H=\lfloor\kappa\log X/e\rfloor\). We have \(eH=(\kappa+o(1))\log X\) uniformly, so \(\log R_H=(\kappa+o(1))\log X\) since the removed prime factors of \(e\) have log weight \(O(\log\log X)\). Fix one base class modulo \(8e\). At every odd \(q\mid R_H\), half the reduced residues satisfy the sign condition. The resulting number of reduced classes is \(\prod_{q\mid R_H}(q-1)/2=X^{\kappa+o(1)}\), because \(\omega(R_H)=O(\log X/\log\log X)\) and the \(\prod(1-1/q)\) factor costs only \(o(\log X)\) logarithmically. Linnik in each distinct class modulo \(8eR_H\) gives a distinct prime \(\le X\) for \(\kappa<1/L\). Discard \(O(eH+|c|)\) small primes, negligible, to secure physical rows and \(c\) a unit. No auxiliary modulus is needed in this counting argument.

## 2. Coherent families of grids and divisors

There are also simultaneous choices of denominators without paying their individual modulus costs separately.

* Let \(D\ge3\) be odd, **all** of whose prime divisors are \(1\bmod4\). Choose \(p\equiv1\bmod2D\), \(p\equiv7\bmod8\). All odd \(q\mid D\) then have \(\chi(q)=+1\) as well as \(\chi(2)=+1\). Prescribe \(\chi(q)=+1\) on all other odd primes up to \(DH\) and the fixed shift factors not already prescribed. Every anchor \(a/D\), \(1\le a<D\) (not necessarily reduced), has even \(m_a=2ka\) and forward step character \(+1\). This gives \(D-1\) simultaneously full forward windows, half rejecting each sign.
* More generally odd \(D\) may contain primes \(3\bmod4\). Screen all reduced fractions with denominators \(d\mid D\) containing every prime \(q\equiv3\bmod4\) dividing \(D\). The common base progression forces \(\chi(q)=-1\) only on those odd factors of \(D\), which all belong to every screened denominator and never occur in its reduced step numerators. The remaining odd factors of \(D\) already have character \(+1\). Each denominator has its own common direction determined by \(\chi(d)\), as in Section 1; all its reduced anchors are even. Thus the total number of distinct fractions screened is
\[
  \sum_{\substack{d\mid D,\ d>1\\q\mid d\ \forall q\equiv3(4),\,q\mid D}}\varphi(d)
  =D\prod_{\substack{q\mid D\\q\equiv3(4)}}(1-q^{-v_q(D)})
      -1_{\{D\text{ has no }q\equiv3(4)\}} .
\]
Again half the resulting windows reject each sign.
* Let \(4\mid D\); impose \(p\equiv D-1\bmod 2D\). Every odd prime \(q\mid D\) has character \(+1\) by reciprocity. For every odd numerator \(1\le a<D\), whether reduced or not, \(m_a=(2k+1)a-1\) is even, the step numerator is odd, and \(\chi(D)=+1\). The same prescriptions on other odd primes give \(D/2\) full forward windows, half rejecting each sign. Equivalently these are all reduced fractions with denominator \(d\mid D\) and \(v_2(d)=v_2(D)\).

In each of these families the entire log modulus costs at most \((D+o(1))H\) for fixed \(D\), and the same population argument works with \(H=\lfloor\kappa\log X/D\rfloor\) for growing \(D\le(\log X)^{1-\delta}\), since the prescriptions on primes at most \(DH\) have precisely the same leading cost. The reflection pair remains within the family. These give complete windows at the anchors for both signs across a shared grid; the fact that one designated prime is excluded at many rows is not a global prohibition on square divisors across the other primes.
