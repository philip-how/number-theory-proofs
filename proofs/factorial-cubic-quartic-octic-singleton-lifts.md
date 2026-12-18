# Exact square tests at split cubic, quartic, and octic factorial anchors

*AI-assisted proof note. The octic restrictions exclude actual single prime divisors of \(n!\pm1\) in specified structured bands. The digit identities alone do not bound general isolated square divisors.*

Let \(W_p=((p-1)!+1)/p\bmod p\), \(q_p(a)=(a^{p-1}-1)/p\bmod p\), and \(H_j=\sum_{i=1}^j1/i\bmod p\).

## 1. Split octic formula

Let \(p=8m+1\) be prime, and write \(p=a^2+b^2=x^2+2y^2\), with \(b>0\) even, \(a,x\) odd. Then
\[
 (m!)^8\equiv
   \frac{1+p(H_m-W_p+1/(2b^2)+1/x^2)}{64b^2 x^4}\pmod {p^2}.       \tag{1}
\]
All the displayed denominators are units at \(p\).

For completeness, take \(\chi=\omega^{-(p-1)/8}\) with the Teichmüller character \(\omega\), and let \(\phi=\chi^4\). The [Gross–Koblitz formula](https://annals.math.princeton.edu/1979/109-3/p06) gives
\[
 J(\chi,\chi)=-\Gamma_p(1/8)^2/\Gamma_p(1/4)
             =\Gamma_p(3/4)/\Gamma_p(7/8)^2.
\]
The latter equality uses \(\Gamma_p(t)\Gamma_p(1-t)=(-1)^{a_0(t)}\), with \(a_0(t)\) the least positive residue. Modulo \(p^2\) the integer-anchor gamma shift is
\[
 \Gamma_p(j+1+pu)/\Gamma_p(j+1)\equiv1+pu(H_j-W_p).
\]
It follows by multiplying full blocks and a final segment for integer \(u\): the signed full block contributes \(1-pW_p\) since \(H_{p-1}=0\bmod p\). Extend by \(p\)-adic continuity. Apply it at \(3/4=2m+1-p/4\) and \(7/8=m+1-p/8\). For \(C=\binom{2m}{m}\) this gives
\[
           C\equiv-J(\chi,\chi)\bigl(1+(p/4)(H_{2m}-H_m)\bigr).
\]

The Jacobi sum \(J(\chi,\chi)=\chi(4)^{-1}J(\chi,\phi)\) by writing \(4t(1-t)=1-(1-2t)^2\). Since \(2\) is a quadratic residue, \(\chi(4)=\pm1\). The identities \(J(A,B)=A(-1)J(A,\overline{AB})\) and symmetry give \(J(\chi,\phi)=J(\chi^3,\phi)\), as the sign product is \(\phi(-1)=1\). Thus \(J(\chi,\chi)\in\mathbb Q(\sqrt{-2})\), the fixed field of \(\zeta_8\mapsto\zeta_8^3\). It is integral of norm \(p\), is a unit in the chosen local embedding by Gross–Koblitz, and so is congruent to \(2x-p/(2x)\bmod p^2\) after choosing its real-part sign. The norm representation is unique up to the sign choices since the ring is norm Euclidean. Therefore
\[
 C^4\equiv16x^4\bigl(1+p(H_{2m}-H_m-1/x^2)\bigr).
\]
At the quarter anchor the [Chowla–Dwork–Evans congruence](https://mathweb.ucsd.edu/~revans/ChowlaDwork.pdf) and Wilson reflection, with \(H_{2m}=-3q_p(2)\bmod p\), give
\[
 ((2m)!)^4\equiv (4b^2)^{-1}
           \bigl(1+p(1/(2b^2)-W_p-3q_p(2))\bigr).
\]
Dividing by \(C^4\) proves (1).

For an offset \(h\ge0\), set
\[
 R_+=8^{-h}\prod_{i=1}^h(8i-1),\quad
 T_+=\sum_{i=1}^h(8i-1)^{-1},
 \qquad
 R_-=\frac{(-8)^h}{\prod_{i=1}^h(8i-7)},\quad
 T_-=\sum_{i=1}^h(8i-7)^{-1}.
\]
Multiplying or dividing the corresponding physical factors gives \((m\pm h)!\equiv m!R_\pm(1+pT_\pm)\bmod p^2\). At an **actual signed tame contact** \(n!\equiv\varepsilon\bmod p\), \(n=m\pm h\), \(\varepsilon=\pm1\), the exact square criterion is
\[
 W_p-H_m\equiv
   \frac{R_\pm^8/(64b^2x^4)-1}{p}
       + \frac1{2b^2}+\frac1{x^2}+8T_\pm \pmod p.              \tag{2}
\]
The rational quotient has \(p\)-integral value by the tame premise. Testing the eighth power alone modulo \(p\) does not identify the tame sign. Given the sign, it tests the lift by injectivity on principal units.

## 2. Actual exclusions on split octic bands

Suppose first that \(b=2v^2\). At any tame \(\pm1\) contact the reduction of (1) gives \((4vx/R_\pm^2)^4=1\bmod p\). Since \(a/b\) is a square root of \(-1\) modulo \(p\), in the forward direction this implies one of
\[
 4v x\,8^{2h}\equiv \pm A^2,\qquad
 4v b x\,8^{2h}\equiv \pm a A^2,\qquad A=\prod_{i=1}^h(8i-1).
\]
If \(b\le p^{1/3-\delta}\) and \(0\le h\le(1/4-\epsilon)\log p/\log\log p\), for fixed \(\delta,\epsilon>0\), the sums of absolute values on both sides are less than \(p\) for large \(p\). Indeed the largest left bound is \(O(b^{3/2}\sqrt p\,8^{2h})\), and the largest right bound is \(\sqrt p(8h)^{2h}\). Thus the congruence would hold over the integers, impossible by parity. This excludes every tame prime contact, hence every square, throughout that forward band on the stated square traces.

In the backward direction put \(E=\prod_{i=1}^h(8i-7)\). If \(b\le p^\beta\), \(h\le\theta\log p/\log\log p\), with \(3\beta/2+2\theta<1/2\), the corresponding bounded equalities are
\[
 4v x E^2=\pm8^{2h}\quad\text{or}\quad4v b x E^2=\pm a 8^{2h}.
\]
The first equality forces \(E=1\), \(|x|=1\), \(v\) a power of two. The center \(h=0\) was excluded above; \(h=1\) gives \(b=512\). Then \(a^2-2y^2=1-512^2\) has \(3\)-adic valuation 3, impossible for this norm since 3 is inert in \(\mathbb Q(\sqrt2)\). In the second equality the 2-adic valuation forces \(v=2^{2h-1}w\) with \(w\) odd, and the odd parts give \(|a|=w^3|x|E^2\). Primality of \(a^2+b^2\) forces \(w=1\), otherwise \(w^4\mid p\). At \(h=1\) this gives \(b=8\), \(|a|=|x|\), and \(2y^2=64\), impossible.

Moreover the remaining backward candidates over \(P\le p\le2P\) and \(h\le H\) number only \(O(H\log P)\) in this band. To see this, at each \(h>1\) put \(D=2(E^4-1)>0\); the two representations imply
\[
                 (2y)^2-D x^2=2^{8h-1}.
\]
If \(D\) is nonsquare, \(\alpha=2y+x\sqrt D\) is integral in the real quadratic field, with this positive norm. At inert 2 there is no solution (the norm exponent is odd); at ramified 2 there is one possible ideal. If 2 splits, the valuations at the two primes above 2 sum to the odd integer \(8h-1\) and are distinct. Their minimum is the valuation of \(\alpha-\bar\alpha=2x\sqrt D\), fixed by \(D\) since \(x\) is odd. There are at most two ideals. For each, positive norm-one units give \(O(\log P)\) possible generators in the bounded real interval, since \(D\) has polynomial height and consecutive positive norm-one units have ratio at least \((3+\sqrt5)/2\). If \(D\) is an integer square, the same odd sum and fixed minimum give \(O(1)\) factorizations of \(2^{8h-1}\) by \(2y\pm x\sqrt D\). This gives the asserted count. In particular on the trace \(b=8\) both sides are excluded throughout the \((1/4-\epsilon)\log p/\log\log p\) band.

One can also use a different cone **without assuming a square trace**:
\[
                    b\min(x^2,2y^2)\le p^{1-\delta}.
\]
Indeed the tame equation from (1) gives \(8b x^2/R_\pm^4=\pm1\bmod p\). Use \(x^2\) or its equivalent residue \(-2y^2\), whichever is smaller. Forward, the same parity argument works for \(h\le(1/4-\epsilon)\log p/\log\log p\). Backward it works up to \(h\le\theta\log p/\log\log p\) with \(4\theta<\delta\): bounded equality with the odd product \(E^4\) forces \(h=1\). Using \(x^2\) then gives \(b=512,\ |x|=1\), already impossible. Using \(2y^2\) gives \(b y^2=256\), a finite set of pairs. For each, \((a-x)(a+x)=2y^2-b^2\) is a fixed nonzero integer, so \(p\) is bounded. This proves both exclusions for sufficiently large \(p\) in the cone. All tame exclusions also transfer to the reflected rows \(p-1-n\) by Wilson symmetry.

### An unconditional infinite prime family, and a fixed shift menu

The cone argument also works for any fixed nonzero integer shift \(c\), simultaneously for a finite menu. A tame hit now requires \(8b x^2 c^4/R_\pm^4=\pm1\bmod p\), so fixed \(c^4\) does not affect the height or parity argument. In the backward branch with \(h=1\), the equality using \(x^2\) gives \(b x^2 c^4=512\). Since \(x\) is odd and \(4\mid b\), this means \(|x|=1\) and either \(b=512, |c|=1\) or \(b=32, |c|=2\). Both are impossible by the odd 3-adic valuation of \(1-b^2\) in the norm \(a^2-2y^2\). The branch using \(2y^2\) gives \(b y^2 c^4=256\), again leaving only finitely many \((b,y)\) for a fixed \(c\) and only bounded primes by the difference of squares. At the reflected anchor the target is the corresponding fixed signed reciprocal shift; in particular the two original signs \(\pm1\) transfer unchanged as a menu.

There are infinitely many actual split primes in this cone. In [Harman–Lewis, *Gaussian primes in narrow sectors*](https://doi.org/10.1112/S0025579300014388), the remarks after Theorem 2 give the analogue of their Theorem 1 for any primitive positive-definite integral binary quadratic form, with the small coordinate bounded by \(p^{0.119}\). Apply that stated extension to \(8u^2+x^2\). The resulting large primes have \(p\equiv1\bmod8\), \(p=x^2+2(2u)^2\), and \(b\min(x^2,2y^2)\le p^{0.738}\), since \(b\le\sqrt p\). Thus on infinitely many primes the forward width can be \((1/4-\epsilon)\log p/\log\log p\) and the backward width \((0.0655-\epsilon)\log p/\log\log p\), with no tame contact for any prescribed finite set of fixed shifts. This is an infinite prime family, not a density claim or a limit on other divisors of those rows.

### The \(3/8\) and \(5/8\) companions on the same infinite family

In the same notation, the other lower octic anchor satisfies
\[
 ((3m)!)^8\equiv \frac{b^2}{4x^4}
       \bigl(1+p(3H_{3m}-3W_p+1/x^2-1/(2b^2))\bigr)\pmod{p^2}.
 \tag{3}
\]
For a derivation, let \(B=\binom{4m}{m}\). Apply Gross–Koblitz to \(J(\chi,\chi^3)\), using gamma reflection and the shifts at \(7/8=m+1-p/8\), \(5/8=3m+1-3p/8\), and \(1/2=4m+1-p/2\). This gives
\[
 B\equiv -J(\chi,\chi^3)
          \bigl(1+(p/8)(4H_{4m}-H_m-3H_{3m})\bigr).
\]
The Jacobi sum \(J(\chi,\chi^3)\) equals \(J(\chi,\chi)\) up to a sign by the same Jacobi identities. Hence its eighth power follows from the trace congruence above. Wilson reflection gives \(((4m)!)^8=1+4p(H_{4m}-W_p)\bmod p^2\). Divide this by \(B^8(m!)^8\), using (1), to obtain (3). Direct computation checked (3) at all 129 split primes up to 4,000.

For the fixed signs \(\pm1\), a tame contact at \(3m+h\) would now force
\[
   b\left(\prod_{j=1}^h(8j-3)\right)^4 \equiv \pm 2x^2\,8^{4h}\pmod p.
\]
At \(3m-h\), the reverse equality is
\[
   b\,8^{4h}\equiv \pm 2x^2\left(\prod_{j=1}^h(8j-5)\right)^4\pmod p.
\]
On the infinite prime family above with \(|x|\le p^{0.119}\), the first lifts to an integer equality up to forward width \((1/8-\epsilon)\log p/\log\log p\): the larger height has logarithmic power at most \(1/2+4(1/8-\epsilon)+o(1)<1\). Its 2-adic valuation would require \(v_2(b)=1+12h\), permitting at most one offset for each prime, and never \(h=0\) since \(4\mid b\). The second lifts to an equality up to backward width \((0.1905-\epsilon)\log p/\log\log p\), because \(0.238+4\cdot0.1905=1\). It is impossible: its left side has 2-adic valuation at least \(2+12h\), and its right side exactly 1. Reflection transfers these tame exclusions to the corresponding \(5/8\) bands. Again, this only controls divisibility by the split prime used in each anchor, not every prime divisor of the shifted factorial.

### Many primes with all four octic corridors clear

The single possible forward \(3/8\) offset can be removed at a negligible cost on an abundant angular family. The ray-sector theorem of [Coleman, in the proof of Corollary 4](https://matwbn.icm.edu.pl/ksiazki/aa/aa65/aa6515.pdf#page=12), specialized to \(8u^2+x^2\) with sector exponent \(1/3\), gives \(\gg P^{2/3}/\log P\) primes \(P<p<2P\) with \(p=x^2+8u^2\) and \(|x|\ll P^{1/6}\). The proof works in each dyadic interval and fixes the needed ray class. The implied constant in the coordinate bound is harmless with strict width margins.

At a surviving forward \(3/8\) contact the integer equality is \(bA^4=2x^2\,8^{4h}\) with \(A=\prod_{j=1}^h(8j-3)\) odd. Thus \(b=2^{1+12h}z^2\) and \(|x|=zA^2\) for an odd positive \(z\le O(P^{1/6})\). Once \(h,z\) are fixed, the remaining coordinates satisfy
\[
                      a^2-2y^2=x^2-b^2.
\]
The right side is nonzero by parity, and is \(O(P)\) for actual candidates. The analogous norm-ideal and unit count in \(\mathbb Q(\sqrt2)\) gives \(O(\tau(|x^2-b^2|)\log P)=P^{o(1)}\) candidates per \(h,z\): the number of ideals of the given norm is at most its divisor count, and the real generators are bounded by \(O(\sqrt P)\). There are only \(O(\log P)\) allowed \(h\)'s. Thus these exceptional primes number \(O(P^{1/6+o(1)})\), negligible against Coleman's lower bound.

It follows that \(\gg P^{2/3}/\log P\) primes in each sufficiently large dyadic interval have complete tame exclusions for both fixed signs in the following widths, with any fixed positive epsilon subtracted from each coefficient:
- At \(p/8\), relative to \(m=(p-1)/8\), forward width \(1/4\) and backward width \(1/24\), in units of \(\log p/\log\log p\). Here \(b x^2\ll p^{5/6}\).
- At \(3p/8\), relative to \(3m\), forward width \(1/8\) and backward width \(1/6\). Use the count just proved and \(x^2\ll p^{1/3}\).
- At the reflected \(7p/8\) and \(5p/8\) anchors, the corresponding reflected widths.

These concern actual isolated divisors \(p\) in these bands. They do not rule out other primes dividing the same rows.

### Seven simultaneous bands for a fixed finite shift menu

Fix a finite set of nonzero integer shifts and any \(\theta<1/24\). In every sufficiently large dyad there are \(\gg P^{2/3}/\log P\) primes \(p=8m+1\), \(P<p<2P\), such that
\[
 p\nmid n!+c\qquad
 \left(c\text{ in the fixed menu},\ 1\le j\le7,\
 |n-jm|\le\theta\,\frac{\log p}{\log\log p}\right).
\]
These are seven bands at the **same prime**. Use the Coleman family just constructed with \(p=x^2+2y^2=a^2+b^2\) and \(|x|\ll P^{1/6}\). Choose \(1/3+4\theta<\beta<1/2\) and retain \(b\ge P^\beta\). Discarding \(b<P^\beta\) removes only \(O(P^{1/6+\beta+o(1)})\) primes. Indeed, each pair \((x,b)\), of which there are \(O(P^{1/6+\beta})\), fixes the nonzero norm \(a^2-2y^2=x^2-b^2\) in \(\mathbb Q(\sqrt2)\). There are \(P^{o(1)}\) ideals of this norm, and \(O(\log P)\) generators per ideal with both coordinates bounded by \(O(\sqrt P)\), by the unit theorem and the nonzero norm. The parity of \(x,b\) excludes zero norm.

It is convenient to handle every nonzero shift \(u/v\) in a fixed rational menu, with \(u,v\) coprime and \(v>0\); the possible signed reciprocals from reflection enlarge the menu only finitely. If \(R=A/E\) is the tame ratio of the offset factorial to its anchor, a contact at \(m\), \(2m\), or \(3m\) displaced by the chosen offset forces, respectively,
\[
 v^4 A^4\equiv\pm 8b x^2 u^4 E^4,\qquad
 v^2 A^2\equiv\pm 2b u^2 E^2,\qquad
 b v^4 A^4\equiv\pm 2x^2 u^4 E^4
 \quad(\bmod p).
\]
The displayed statements refer to the ratios at the corresponding anchors. The forward ratios at \(m,2m,3m\) are products of \(8i-1,4i-1,8i-3\), respectively, divided by \(8^h,4^h,8^h\). The backward ratios put a signed power of 8 or 4 in the numerator and the corresponding odd products in the denominator.

For the three congruences the two absolute sides have sum \(<p\) throughout the claimed widths: odd products to the fourth power cost at most \(p^{4\theta+o(1)}\), to the second power at most \(p^{2\theta+o(1)}\), and \(b x^2\ll P^{5/6}\). At \(m,2m\) forward, equality of the two-adic valuations forces \(h\) bounded (the numerator is odd and the denominator grows as a power of 2), and then the side containing \(b\) is too large. Backward the \(b\)-side is at least \(P^\beta\) while the other is \(P^{o(1)}\). At \(3m\) the \(b\)-side is at least \(P^\beta\) both ways, and its opponent is at most \(P^{1/3+4\theta+o(1)}\), again excluding equality. At the midpoint \(4m\), Wilson gives \(((4m)!)^2=-1\bmod p\). The resulting numerator \(v^2 A^2+u^2 E^2\) is positive and \(<p\). Finally \(n!(p-1-n)!\equiv(-1)^{p-n}\bmod p\) transfers the three lower bands to the three upper bands with signed reciprocal targets.

The bands control only the displayed prime. Even allowing such logarithmic-width bands around these fixed fractions for *every* prime would give only \(O(X/\log\log X)\) incidences with rows \(n\in[X,2X]\), by the prime number theorem. Hence this cannot alone exclude a positive-density square-divisor cover of the factorial rows.

## 3. Split cubic and quartic exceptional square digits

At \(p=3m+1\), write \(4p=L^2+27V^2\) with \(L\equiv1\bmod3\). The [Evans–Yeung congruence, as given by Cosgrave–Dilcher, Theorem 5](https://www.impan.pl/shop/en/publication/transaction/download/product/83968), is \(\binom{2m}{m}\equiv-L+p/L\). Wilson reflection consequently gives
\[
          (m!)^3\equiv L^{-1}\bigl(1+p(H_m-W_p+L^{-2})\bigr).
\]
At the exceptional trace \(L=1\), provided \(m!\equiv1\bmod p\) actually holds, the lower square for \(m!-1\) is exactly \(W_p+\tfrac32 q_p(3)=1\bmod p\), and the reflected square for \((2m)!+1\) is exactly \(W_p+\tfrac32 q_p(3)=-1/2\bmod p\). Here \(H_m=-\tfrac32 q_p(3)\bmod p\); the two normalized lift digits follow by multiplying the reflected product and dividing by the lower factor.

At \(p=4m+1=a^2+64\), the formerly exceptional backward-quarter row is \(n=m-1\). CDE and reflection as above give
\[
 (n!)^4\equiv1+p(4+1/128-W_p-3q_p(2)).
\]
If the true signed residue is \(\pm1\), the square condition is \(W_p+3q_p(2)=4+1/128\bmod p\). The reflected \(3m+1\) row has the same tame sign and square condition \(W_p+3q_p(2)=4-1/384\bmod p\), using \(H_{m-1}=4-3q_p(2)\). The thresholds are distinct, so the reflected pairs in both split families cannot both lift.

The octic formula and offset tests were checked directly at 295 split primes at most 10,000, including 5,006 offsets. The cubic and quartic exceptional trace tests agreed with 226 direct evaluations of actual tame rows and reflections for \(p\le3{,}000{,}000\); none of those 226 lifted. These are finite checks, not distribution bounds for the Wilson–Fermat digits or a general factorial squarefreeness theorem.
