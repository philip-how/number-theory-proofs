# Signed squarefree factorial menus at large label heights

AI-assisted proof note, 22 December 2026. The theorem expands the height range of the [previous triple-resultant sieve](factorial-squarefree-menu-triple-contacts.md) at square or higher depth. Its bounds concern pooled contacts in specified intervals and do not rule out an isolated prime-square divisor at a fixed ordinary shift.

Let \(E\subset\mathbb Z\setminus\{0\}\) be a finite signed menu, all \(|c|\) squarefree, \(C=\max |c|\), and
\[
 J=\big|\{(c_2/c_1,c_3/c_2):c_i\in E\}\big|.
\]
Use physical rows \(X\le n\le2X\), \(n<p\), primes \(p\ge P_0>X\), and disjoint intervals at each prime. Each prime–interval pair has one fixed unit target \(t\) and a depth \(d\ge d_0\ge2\). A hit is a row \(n\) with \(n!\in tE\bmod p^d\); count the row once per pair and choose one matching label consistently if necessary. Let \(M\) be the number of prime–interval pairs and \(N\) the sum of their original lengths. For a positive integer \(H\) let
\[
 T_H=\frac{J[H^4\log(2H)+H^3\log(2C)]}{d_0\log P_0}.
\]
The following results apply whenever
\[
 \min\!\left(H,\ 1+\frac{\log(2C)}{\log\log(3C)}\right)=o(X^{1/6}).
 \tag{1}
\]
In particular (1) holds at every fixed polynomial label height.

There is one set \(B\) of **physical rows**, independent of the selected intervals, such that on removing \(B\) the total hit count is \(O(M+N/H+T_H)\); if each original interval has length at most \(H\), the total number of triples is \(O(T_H)\) and the hit count improves to \(O(M+M^{2/3}T_H^{1/3})\). For the original union of distinct hit rows, one can thus add \(|B|\) to the latter upper bound. Uniform choices of \(B\) are:

* If all labels have the same valuation at 2 (in particular any all-odd menu), \(B\) is empty, even at subexponential heights allowed by (1).
* If \(C<X^2\), \(B\) is empty.
* If \(C<X^{2(\lfloor d_0/2\rfloor+1)}\), \(|B|=O(R)\). This includes \(C<X^4\) at square depth.
* If \(C\le X^6\), \(|B|=O(R X^{2/3})\).
* There is an absolute \(\theta>0\) such that for \(C\le X^{10+\theta}\), \(|B|=O(R X^{1-\theta})\), with \(\theta\) possibly smaller than the power saving in the short-interval input below.

Here \(R\) is the number of distinct integral common roots in the gap shapes of total span at most three and ratio pairs from the menu. In particular \(R=O(\min(J,|E|^2))\).

## Algebraic resonances and angular control

For three distinct rows with gaps \(a,b\) and middle row \(w\), write \(P_a(T)=\prod_{i=0}^{a-1}(T-i)\) and \(Q_b(T)=\prod_{j=1}^{b}(T+j)\). Their values at \(w\) agree modulo \(p^d\) with \(r=c_2/c_1\) and \(s=c_3/c_2\), respectively. The cleared primitive polynomials \(F,G\) have leading coefficients coprime to \(p\), even for \(C>p\), since each matched label is a unit. The two reduced denominators are relatively prime: a prime in the first denominator divides \(c_1\) but not \(c_2\), whereas one in the second divides \(c_2\) but not \(c_3\). Hence the primitive common divisor \(D\) is monic by Gauss's lemma.

At any common root the ratios are therefore integers because they are rational algebraic integers. The combined absolute ratio is \(|rs|=|c_3|/|c_1|\le C\), a squarefree integer. For two common roots \(z,z'\), the affine difference \(|z-u|^2-|z'-u|^2\) either vanishes identically as a function of the real center \(u\) or must have a zero in both disjoint center intervals, as the products of magnitudes agree on each block. The latter is impossible. Thus there is at most one real root or one conjugate pair. A common repeated root is also impossible since the real root sets of the two product derivatives are in the respective block interiors. So \(D\) equals 1, \(T-x\) for integral \(x\), or a monic irreducible imaginary quadratic. The same distance product estimate as in the [earlier sieve](factorial-squarefree-menu-triple-contacts.md#common-factors-for-arbitrary-squarefree-menus) yields \(a+b=O(1+\log(2C)/\log\log(3C))\) whenever \(D\ne1\): the \(j\)-th nearest integer center has distance at least \((j-1)/2\) for \(j\ge2\), and the nearest nonzero distance is at least \(1/2\) for an integral real root or a monic imaginary quadratic.

Unlike the magnitude-only argument, the **signed** angular calculation controls all polynomial-height menus. Let a quadratic common root be \(z=x+iy\), \(y>0\), and let \(\alpha(v)=\arg(z+v)\in(0,\pi)\). The two sums of angles on the left and right products are integer multiples of \(\pi\) even for negative ratios. Their cross difference is strictly positive:
\[
 b\sum_{i=0}^{a-1}\alpha(-i)-a\sum_{j=1}^{b}\alpha(j)
 =\sum_{i,j}(\alpha(-i)-\alpha(j))
 \ \ge\pi\gcd(a,b).
\]
If \(L=a+b\), every center lies in \([-L,L]\) and \(\sum_{i,j}(i+j)=abL/2\). The derivative magnitude is always at most \(1/y\); if \(|x|>L\), it is also at most \(1/[2(|x|-L)]\), by \(2Ay\le A^2+y^2\). Consequently \(y,|x|\ll L^3\). Thus the norm and absolute discriminant of the monic quadratic are \(O(L^6)=o(X)\) under (1), without any hypotheses on the distribution of split primes. For its value at \(X\le w<p\) one has \(0<D(w)<2p^2\) for large \(X\). The only possible square-divisible value is \(D(w)=p^2\), which would force
\[
 (2w+B_0-2p)(2w+B_0+2p)=\operatorname{disc}D
 \quad\text{if }D(T)=T^2+B_0T+A_0.
\]
The nonzero right side has size \(o(X)\), whereas the second integer factor is \(\gg X\). Therefore \(v_p(D(w))\le1\) throughout.

## Linear roots and deletions

If \(D=T-x\), the nonzero factors \(x-a+1,\ldots,x+b\) are consecutive integers. Their product \(rs\) is squarefree in absolute value, so \(a+b\le3\); four consecutive factors would include a multiple of 4. Also \(|x(x+1)|\le C\). These facts give \(R\le3J\). Alternatively for each outer pair of labels and each of the three gap shapes, the absolute combined product is strictly monotone on each side of the block of centers, so there are at most six roots for that outer pair. If the labels have the same 2-adic valuation then both ratios are odd, impossible because two consecutive factors already include an even one. If \(C<X^2\), a positive root satisfies \(x<X\), and for any root \(|x|=O(X)\); neither equality nor distance at least \(p^2\) is possible. More generally write \(s_0=\lfloor d_0/2\rfloor+1\ge2\). For \(C<X^{2s_0}\), one has \(|x|<X^{s_0}+1\). For \(w\ge X\) and integer \(p>w\), \(|w-x|<w+X^{s_0}+1\le w+w^{s_0}+1<(w+1)^{s_0}\le p^{s_0}\). After removing exact root rows, \(v_p(w-x)\le s_0-1\le d/2\), as needed for half-depth charging.

For arbitrary \(C\), erase for each \(x\) its own row if relevant and the rows with \(0<|w-x|\) divisible by \(p^2\) for any prime \(p>w\). We count with the more permissive condition that \(p>X\) is an integer. Each eligible range of nonzero distances lies in one or two intervals \([Y,Y+X]\) with \(Y=O(X+\sqrt C)\); if any multiple occurs, \(Y\gg X^2\). Apart from overlap or endpoints this follows by translating or reflecting the physical row interval around \(x\); if \(x\) is in the interval all nonzero distances are at most \(X\), so none are eligible.

For \(C\le X^6\), write a multiple as \(mp^2\in[Y,Y+X]\), so \(m\ll Y/X^2\ll X\). For each \(m\) there is at most one integer \(p>X\), and the \(m\le X^{2/3}\) part costs \(O(X^{2/3})\). For a dyadic block \(m\asymp K>X^{2/3}\), necessary is
\[
 \|\sqrt{Y/m}\|\ll X/\sqrt{KY}.
\]
Use the [Erdős–Turán inequality](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/2217-02.pdf) (equation (2.1), dimension one) to frequency \(U\asymp K^{5/6}Y^{-1/6}\), which tends to infinity in this range. The [second derivative test](https://people.math.harvard.edu/~elkies/M229.19/vdc.pdf) (Theorem II) for the exponential sum with phase \(j\sqrt{Y/m}\) gives
\[
 \sum_{m\asymp K}e(j\sqrt{Y/m})
 \ll j^{1/2}Y^{1/4}K^{-1/4}
     +j^{-1/2}Y^{-1/4}K^{5/4}
\]
in absolute value. The main term in the discrepancy bound is \(O(X\sqrt{K/Y})=O(1)\), the frequency cutoff term and the sum from the first term of the derivative estimate are \(O((YK)^{1/6})\), and the summed second term is \(O(Y^{-1/4}K^{5/4})\). Both error terms sum geometrically in \(K\); at the top their sizes are \(O(X^{2/3})\) and \(O(X^{1/2})\). This proves the bound per root.

For larger \(C\), use the actual large-square estimate in the proof of [Pandey, Theorem 1.1, §2.1, v3](https://arxiv.org/html/2401.13981v3#S2.SS1), not just an asymptotic for the total count of squarefree integers. In the proof's own notation, for an anchor \(V\), \(h\asymp V^{1/5-\eta}\), \(U=V^\eta\) and absolute sufficiently small \(\eta>0\), equation (6) and the critical belt estimate immediately below it bound the number of square bases in each dyadic block above \(h/U\) by \(O(h/U)\). Summing gives \(O(h V^{-\eta/2})\) such bases, with logs absorbed. Partition \([Y,Y+X]\) into \(O(X/h)\) intervals of comparable length \(h\) and comparable anchor \(V\asymp Y\). A last partial interval can be enlarged. For \(C\le X^{10+\theta}\) with \(\theta>0\) sufficiently small in terms of \(\eta\), \(h\ll X\) uniformly; also \(p>X>h/U\). One such prime base contributes at most one row in a subinterval. Since \(Y\gg X^2\), the total per root is \(O(X Y^{-\eta/2})=O(X^{1-\eta})\). Decreasing \(\theta\) if necessary proves the stated form.

## Resultant charge and adaptive-band consequence

After the specified erasures, a triple forces both quotient polynomials \(F/D,G/D\) to vanish at \(w\bmod p^{\lceil d/2\rceil}\), since each linear or quadratic common factor costs at most half the valuation. If a quotient is constant it is a unit at the charged prime, so such a triple cannot occur. Fix gaps, ratio pair and prime. Distinct physical starts have distinct middle residues modulo \(p\); the evaluation rows in the Sylvester map are independent modulo \(p\) by a Vandermonde minor. Thus the valuations from all those starts add to the valuation of the nonzero complementary resultant, even if depths vary across disjoint intervals. The log-height of that resultant is \(O(ab\log(2H)+(a+b)\log(2C))\) exactly as in the [previous estimate](factorial-squarefree-menu-triple-contacts.md#2-growing-menus-weighted-triple-counts). Summing over gaps and ratios gives \(O(T_H)\) triples with span at most \(H\). The block partition and triple-count inequality in that proof imply both advertised hit bounds.

For example choose packets of \(H=\lfloor X^h\rfloor\) rows, and at most \(k=o(\log X)\) prime intervals of length \(H\) per packet, even adaptively. The prime interval upper sieve gives \(M\ll Xk/\log X=o(X)\). For polynomial \(C\) and \(J\le X^\alpha\), take \(0<h<(1-\alpha)/4\). This makes \(T_H=o(X)\), and the retained hits then meet only \(o(X)\) rows. The same holds on the full interval whenever the appropriate \(B\) is \(o(X)\), e.g. \(R=o(X^{1/3})\) at \(C\le X^6\) or \(R=o(X^\theta)\) at \(C\le X^{10+\theta}\). For equal-2-valuation menus with \(\log(2C)\le X^\gamma\) and \(\alpha+\gamma<1\), it suffices to take \(0<h<\min(1/6,(1-\alpha)/4,(1-\alpha-\gamma)/3)\), with no erasure. No statement estimates the union over unrestricted prime bands.

## Removing all erasures for aggregate bounds by coloring

The row deletions above matter for counting **all mixed-label triples**. For aggregate hits at depth \(d_0\ge2\), under (1) one never needs any deletions: assign each chosen label its 2-adic valuation, either 0 or 1. In each interval set aside at most two hits of each color (or do this per \(H\)-row packet). All other hits give a triple of the same color. The integral ratios of any one-color triple are odd, so their common factor is never linear; the quadratic bound still applies. The aggregate bounds \(O(M+N/H+T_H)\) and \(O(M+M^{2/3}T_H^{1/3})\) therefore hold on the original rows with at most an absolute factor change for *any* signed squarefree menu satisfying (1). The same \(T_H\) suffices for both colors together: for fixed gaps, ratio pair and prime, each distinct physical middle start is used at most once. In particular at polynomial label heights the adaptive square-depth conclusions do not require a small \(R\).

A different coloring handles even first-power divisors, without any angular condition. Let \(L_*\) be the height (maximum strict chain length) of the distinct absolute label values ordered by divisibility. Color each value by the length of the longest chain ending there; each color is a divisibility antichain. Because a common root forces the ratios to be integers, any same-color resonance would have both ratios in \(\{\pm1\}\). This is impossible: a real root would be integral and the combined product of at least two consecutive nonzero integers cannot have magnitude one. At a nonreal root each gap is at least two. If \(a=2\) then \(P_a(z)=\pm1\) forces the only nonreal possibility \(z^2-z+1=0\), contradicting the necessary \(-1<\operatorname{Re}z<0\); the case \(b=2\) is the reflected one. The real-part restriction follows because if \(\operatorname{Re}z\ge0\) the right product has magnitude at least \(b!\), and if \(\operatorname{Re}z\le-1\) the left product has magnitude at least \(a!\). In the remaining strip and for \(a,b\ge3\), the two magnitude-one requirements give
\[
 |z|<1/(a-1)!,\qquad |z+1|<1/(b-1)!,
\]
contradicting \(1\le|z|+|z+1|\). Thus no common factor occurs in any same-color triple, so each charges full depth. As in the two-color case, one can add the charges from all colors using distinct physical starts. The total hit bounds are
\[
 O\big(L_*(M+N/H)+T_H\big),\qquad
 O\big(L_*M+(L_*M)^{2/3}T_H^{1/3}\big)
\]
respectively, at every \(d_0\ge1\) with no height restriction. The second bound follows by taking triples within each prime–interval and color, and applying Hölder over at most \(L_*M\) such categories.

For polynomial label heights one always has \(L_*\ll 1+\log X/\log\log X\), since a strict divisibility chain of squarefree magnitudes adds at least one prime per step and \(j\) distinct primes have product at least \(j!\). With \(J\le X^\alpha\), \(\alpha<1\), and \(0<h<(1-\alpha)/4\), the same adaptive first-power count is thus \(o(X)\) unconditionally if the number of selected bands per packet is \(o(\log\log X)\). For fixed-height divisibility posets it is enough to use \(o(\log X)\) bands. These aggregate results do not bound arbitrary mixed-color triples or the total square-owner support.

### Larger depth and reduced-ratio heights

The parity-colored square-depth count has a useful variable-depth variant. Let \(s\ge3\) be fixed and \(d_0\ge s\). Replace (1) by
\[
 \min\!\left(H,\ 1+\frac{\log(2C)}{\log\log(3C)}\right)=o(X^{s/6}).
\]
Same-color triples still have no linear resonance. For a quadratic, the angular estimate gives \(D(w)\ll X^2+K^6=o(X^s)\), where \(K\) is the effective span bound on the left. Hence \(v_p(D(w))\le s-1\) and the complementary resultant receives \(d-(s-1)\ge d/s\). Use the same two aggregate bounds with constants depending on \(s\). For example cube depth allows \(\log(2C)\le X^{1/2}\) without any imposed gap cap beyond the one in the counting statement.

Finally for fixed gaps the resultant bound depends on the heights of the two **reduced ratios**, not on the original labels. If \(C_{r,s}\ge1\) is the maximum of the absolute numerators and positive denominators of the ratio pair \((r,s)\), the term \(JH^3\log(2C)\) in \(T_H\) can always be replaced by \(H^3\sum_{(r,s)}\log(2C_{r,s})\). On a resonant ratio pair the factorial-distance bound uses its own \(C_{r,s}\) as well. For a linear root one may use the exact bound \(|x(x+1)|\le |rs|\) in estimating the erasure size. These forms make the estimates insensitive to inflating all labels by a common squarefree multiplier coprime to them; only the primes at which labels are units can be charged.
