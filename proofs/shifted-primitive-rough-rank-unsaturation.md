# Explicit primitive rough-rank unsaturation for both fixed signed dyadic shifts

*AI-assisted partial proof, 23 December 2026. This is a positive-relative-proportion exclusion of a genuine primitive linked-order branch of actual \(2^n\pm3\) contacts through a near-linear rank horizon. It assumes no scarcity of common-Wieferich primes. The bounded-index version is unconditional; the polynomial-index extension uses the named Dedekind ERH. It does not close the fixed-shift squarefree-infinitude problem or the unrestricted high-first-hit tail.*

Put \(L=\log X\) and make the fixed choices
\[
 \alpha=\frac{97}{100},\qquad P_0=\lfloor L^\alpha\rfloor,
 \qquad M=\operatorname{lcm}(1,\ldots,P_0),\qquad S=X/M.
\]
Thus \(\log M=(1+o(1))P_0\) by the prime number theorem, \(S=X^{1-o(1)}\), and \(S\) is sublinearly sparse by the factor \(\exp(-L^{\alpha+o(1)})\). Choose either fixed \(s=0\) or \(s=1\). We sample actual integers \(n\in[X,2X]\) with \(n\equiv-s\bmod M\), so the initial candidate count is \(S+O(1)\).

For \(c=\pm3\) and a supporting prime \(p>3\), write
\[
 d=\operatorname{ord}_p(2),\qquad i=(p-1)/d,\qquad
 e_s=\frac{d}{\operatorname{ord}_p(-2^s c)} .
\]
At any actual first-power contact \(p\mid2^n+c\),
\[
                         e_s=\gcd(d,n+s).                   \tag{1}
\]
In particular the **primitive linked condition \(e_s=1\)** implies \((d,M)=1\), because \(M\mid n+s\). Such a rank is odd and has no prime factor \(\le P_0\). We will count *all* supporting primes of both signs with these rough ranks, not just the unknown common-Wieferich subset.

**Theorem.** For either fixed anchor \(s\), and any fixed finite menu of residual indices \(i\), a positive relative proportion of the \(S+O(1)\) initial candidate rows has no actual first-power contact for either sign with
\[
       e_s=1,\quad i\ \text{in the menu},\qquad
                       d\le H=o(S L\log P_0).               \tag{2}
\]
This statement is unconditional. Under the [named independently checked Dedekind ERH](https://math.mit.edu/~drew/erh/) one may replace the finite menu by every \(i\le d^\tau\), for any fixed \(0<\tau<1/3\). The fixed little-oh horizon in (2) can grow as \(X^{1-o(1)}\), for example \(H=S L\log P_0/\log\log P_0\), but is not asserted superlinear in \(X\).

On those same rows, simultaneously for both signs, all ordinary square owners can be excluded through true periods
\[
          pd\le o((S\log S)^{1/\rho}),\qquad
          \rho=3/5\ \text{unconditional},\
          \rho=9/16\ \text{under named ERH},
\tag{3}
\]
as well as the previously proved ordinary prime-height and restricted-index endpoint horizons. The residual positive fraction can be taken absolute, e.g. at least \(1/100\) eventually, independent of the finite index menu (the effective lower threshold may depend on the menu). Thus in particular the \(s=1\) anchor excludes the difficult original \(e_+=1\) common-Wieferich branch in (2), even if every supporting prime in that ambient rank branch were common-Wieferich. There is no requirement on the other linked drop or on recurrence density of the actual phases.

The new ingredient is an explicit upper bound **strictly less than one** on the total reciprocal-rank mass of rough supporting primes of *both signs* in this index range. The count uses only tame subgroup conditions, and avoids imposing an unproved density or summability statement for common-Wieferich primes.

## 1. Exact support degree and parity obstruction

For \(i=(p-1)/d\), every supporting prime of sign \(c\) splits completely in the Galois field
\[
 K_{i,c}=\mathbb Q(\zeta_i,2^{1/i},(-c)^{1/i}).
\]
Indeed \(p\equiv1\bmod i\), and both 2 and \(-c\) lie in the cyclic subgroup of \(i\)-th powers. The degree is exactly
\[
 [K_{i,c}:\mathbb Q]=\frac{i^2\varphi(i)}{k_{i,c}},\qquad
 \begin{cases}
 k_{i,+3}=1+\mathbf1_{8\mid i}+\mathbf1_{3\mid i}
                                          +\mathbf1_{24\mid i},\\
 k_{i,-3}=1+\mathbf1_{8\mid i}+\mathbf1_{12\mid i}
                                          +\mathbf1_{24\mid i}
 \end{cases}                                                   \tag{4}
\]
for every even \(i\). To prove this, in the Kummer ground field \(F=\mathbb Q(\zeta_i)\) the only possible kernel elements of the map from \((\mathbb Z/i)^2\) represented by \(2^u(-c)^v\) are \(u,v\in\{0,i/2\}\). Indeed an \(i\)-th root in \(F\) has its positive absolute radical in an abelian cyclotomic enlargement. A real pure rational radical in an abelian field generates a normal real extension, and all its conjugates among roots of its defining binomial are real, so its degree is at most two and its square rational. Rational valuations at 2 and 3 then force \(i\mid2u,\ i\mid2v\). Each of the three nonzero possibilities is a kernel element exactly when its corresponding square root \(\sqrt2,\sqrt{-c},\sqrt{-2c}\) is in \(F\), since all roots of the binomial differ by \(i\)-th roots of unity already in \(F\). Their quadratic conductors are \(8,3,24\) for \(c=3\) and \(8,12,24\) for \(c=-3\); the elementary cyclotomic subfield criterion that a quadratic field of fundamental discriminant \(D\) is in \(\mathbb Q(\zeta_i)\) iff \(|D|\mid i\) now gives (4).

The rough-rank assumption makes \(d\) odd, hence \(i\) is even. Moreover \(v_2(i)\ne2\): otherwise \(p=1+id\equiv5\bmod8\), so 2 is a quadratic nonresidue, impossible when its order is odd. For \(c=3\), the odd-order subgroup also makes \(-3\) a quadratic residue, hence \(p\equiv1\bmod3\); since \(3\nmid d\), this forces \(3\mid i\).

There is a further essential factor \(1/2\) in the prime density bound. An exact odd rank must have \(p\equiv1\bmod i\) but \(p\not\equiv1\bmod2i\). If \(K_{i,c}\) already contains \(\zeta_{2i}\), there are no such completely split primes. Otherwise adjoining \(\zeta_{2i}\) has degree two, so a necessary prime condition is splitting in \(K_{i,c}\) but not splitting in
\[
                         K'_{i,c}=K_{i,c}(\zeta_{2i}).
\tag{5}
\]
This gives density exactly \(1/(2[K_{i,c}:\mathbb Q])\) for the parity-restricted ambient Chebotarev set. We do not impose the rest of the exact-index condition in that density: discarding it only increases the upper bound.

## 2. A rough-rank sieve with the main constant preserved

Fix a small block width \(\vartheta>0\), independent of \(X\), and consider ranks \(D<d\le(1+\vartheta)D\). For each possible \(i\) the primes lie in the interval \((iD+1,i(1+\vartheta)D+1]\). Take a sieve threshold \(Z_0\le P_0\) (chosen below), and sieve out primes \(\ell\) with \(5\le\ell\le Z_0\), \(\ell\nmid i\), dividing \(d\). In the upper bound one may discard the remaining odd-prime roughness conditions.

For a squarefree product \(j\) of the included primes, \(j\mid d\) is equivalent to \(p\equiv1\bmod j\), since \((i,j)=1\) and \(p\equiv1\bmod i\). Both \(K_{i,c}\) and \(K'_{i,c}\) are unramified at every prime dividing \(j\) (ramification is supported on primes dividing \(6i\)). They are disjoint from \(\mathbb Q(\zeta_j)\): a nontrivial subfield of that cyclotomic field must ramify at some prime dividing \(j\), since otherwise its absolute discriminant would be one. Consequently inside the parity-restricted set (5), the \(j\)-divisibility condition has Chebotarev main count
\[
 X_{i,D}\,\frac1{\varphi(j)},\qquad
 X_{i,D}=
     \frac{\operatorname{Li}(i(1+\vartheta)D+1)-\operatorname{Li}(iD+1)}
                                     {2[K_{i,c}:\mathbb Q]}.  \tag{6}
\]
If the parity extension is trivial the set is empty, and needs no sieve. Equation (6) follows by subtraction of the complete-splitting densities in the two fields and their composita with \(\mathbb Q(\zeta_j)\).

For a fixed finite index menu, the unconditional [Murty–Murty Bombieri–Vinogradov theorem for Chebotarev classes (1987)](https://www.sciencedirect.com/science/article/pii/S0022314X20300901) (stated in Theorem 4.1 of the linked research article) gives, for each of these finitely many fixed fields, summable remainder \(O_A(D/(\log D)^A)\) over \(j\le D^\eta\) for some fixed \(\eta>0\) sufficiently small for all the fields and every fixed \(A\). The moduli counted here satisfy precisely the required cyclotomic disjointness. The interval endpoints may both be used in the maximum-over-endpoint BV form. Thus this is an unconditional positive level of distribution, not an assumption of prime independence.

For a growing menu \(i\le(\log d)^A\) with fixed \(A>0\), under named Dedekind ERH instead use the standard uniform complete-split prime ideal count in the mixed fields. Their log root discriminants are \(O(\log(2ij))\): see the radical-tower argument of [the mixed-index period note](plus-three-mixed-index-period-summability.md), with the unchanged independent rational bases. The degree of each additional cyclotomic extension is polynomial in \(ij\), and its normalized discriminant contribution is \(O(\log(2ij))\). The explicit prime-ideal formula, divided by the field degree and with higher-residue-degree and ramified primes discarded, gives per-\(j\) error \(O(\sqrt{iD}(\log(2iDj))^{O(1)})\). Hence at level \(j\le D^\eta\) with fixed \(0<\eta<1/4\), the total remainder is \(D^{1/2+\eta}(\log D)^{O_A(1)}\), negligible relative to the product main term uniformly in the growing menu. No wild-digit distribution is used in either variant.

The dimension-one sieve weight is \(g(\ell)=1/(\ell-1)\) for included primes. It satisfies the uniform dimension condition of [Rosser's sieve, Theorem 1](https://www.impan.pl/shop/publication/transaction/download/product/102606?download.pdf), by Mertens and the convergent second-order correction; excluding further primes can only decrease the relevant product. To keep the constant, fix an arbitrarily small \(\varepsilon_s>0\). Take a sufficiently large fixed \(C_0\) so that \(s_{\rm sieve}=\eta\log D/\log Z_0\) is large enough for \(F_1(s_{\rm sieve})\le1+\varepsilon_s/2\) whenever \(D\ge P_0^{C_0}\) and \(Z_0=P_0\). The Rosser additive error in its product coefficient tends to zero uniformly there, so the upper bound main coefficient is at most \(1+\varepsilon_s\) for large \(X\). For \(P_0\le D<P_0^{C_0}\), choose \(Z_0=P_0^\gamma\) with a small fixed \(\gamma>0\) to achieve the same sieve-parameter lower bound. The finitely many partially overlapping block endpoints can instead start at \(P_0/(1+\vartheta)\); changing this fixed factor does not affect the bounds. Ranks \(\le P_0\) are impossible in the rough-rank branch since \(d>1\).

Let
\[
 C_2=\prod_{\ell>2}(1-1/(\ell-1)^2),\qquad
 f_5(i)=\prod_{\substack{\ell\mid i\\\ell\ge5}}
                                      \frac{\ell-1}{\ell-2}.
\]
By Mertens the sieve product is at most
\[
 \prod_{\substack{5\le\ell\le Z_0\\\ell\nmid i}}(1-1/(\ell-1))
          \le (1+o(1))\,\frac{4e^{-\gamma_E}C_2}{\log Z_0}
                                  f_5(i),                   \tag{7}
\]
where \(\gamma_E\) is Euler's constant. This is uniform in \(i\), since the correction for omitted primes divides the displayed complete correction \(f_5(i)\). The coefficient 4 rather than 2 arises because the generic sieve here starts at 5, not 3. The parity density factor \(1/2\) in (6) will halve it.

For each band \(D<d\le(1+\vartheta)D\), \(\sum 1/d\le D^{-1}\) times the upper count. With \(\log(iD)\ge\log D\) and \(i\le(\log d)^A\) (or the finite menu), (4), (6), (7) yield a bound for the two-sign sum together:
\[
 \sum_{\substack{D<d\le(1+\vartheta)D\\ (d,M)=1\\
                 \text{support in indexed menu}}}\frac1d
 \le (1+\varepsilon_s+o(1))
       \frac{\vartheta\,C_{\rm link}}{\log D\log Z_0},
\tag{8}
\]
where the constant, enlarged by summing all parity-eligible indices, is
\[
 C_{\rm link}=2e^{-\gamma_E}C_2
   \left(
       \sum_{\substack{i\ {\rm even},\ v_2(i)\ne2\\3\mid i}}
             \frac{k_{i,+3}f_5(i)}{i\varphi(i)}
       +\sum_{\substack{i\ {\rm even},\ v_2(i)\ne2}}
             \frac{k_{i,-3}f_5(i)}{i\varphi(i)}
   \right).                                                 \tag{9}
\]
The equal-density \(1/2\) from (6) is included exactly once. Counting some impossible indices for which (5) is trivial can only increase this upper constant. All \(o(1)\) terms are uniform for \(D\ge P_0/(1+\vartheta)\). The sieve remainders can be absorbed into this bound, by the uniform relative power saving for the growing-index ERH case and the arbitrary-log saving for the fixed-menu unconditional case.

## 3. Explicit bound \(C_{\rm link}<0.922\)

The sums in (9) converge absolutely and are elementary Euler products with finite local adjustments at 2 and 3. For primes \(\ell\ge5\) the local weighted sum over positive exponents is
\[
 \sum_{a\ge1}
   \frac{(\ell-1)/(\ell-2)}{\ell^a\varphi(\ell^a)}
       =\frac{\ell}{(\ell-2)(\ell^2-1)} .
\]
Write
\[
      P_5=\prod_{\ell\ge5}
            \left(1+\frac{\ell}{(\ell-2)(\ell^2-1)}\right).
\]
At 2, the allowed exponent \(a=1\) has weight \(1/2\), and all \(a\ge3\) together have weight \(\sum_{a\ge3}2^{1-2a}=1/24\); exponent 2 is excluded. At 3, the positive exponents together have weight \(3/16\), and exponent 0 has weight 1.

For \(c=+3\) we must use positive 3-adic exponent; the kernel factor in (4) is 2 at \(v_2(i)=1\), and 4 at \(v_2(i)\ge3\). Thus its sum in (9) equals
\[
                   P_5\cdot\frac{3}{16}
                         \left(\frac{2}{2}+\frac4{24}\right)
                        =\frac7{32}P_5.
\]
For \(c=-3\), at 2-adic exponent 1 the kernel factor is 1 irrespective of the 3-adic exponent; at exponent \(\ge3\) it is 2 if \(3\nmid i\) and 4 otherwise. This gives the upper sum
\[
 P_5\left(\frac12(1+\tfrac3{16})
              +\frac1{24}(2+\tfrac{12}{16})\right)
                       =\frac{17}{24}P_5 .
\]
We have deliberately not discarded additional impossible indices of sign \(-3\). Combining gives \(89P_5/96\) exactly for the enlarged coefficient in (9).

For every integer \(m\ge5\), \(m/((m-2)(m^2-1))\le7/(4m^2)\) by direct multiplication. Therefore using all odd integers as an upper bound,
\[
 \log P_5\le\tfrac74\sum_{\substack{m\ge5\\m\ {\rm odd}}}m^{-2}
     =\tfrac74(\pi^2/8-1-1/9)<\log(5/4),
\]
so \(P_5<5/4\). The last strict inequality follows already from \(\pi<22/7\), which bounds the left side by \(0.217\), whereas \(\log(5/4)>0.223\). Also \(C_2\le(3/4)(15/16)=45/64\) by retaining only the prime 3 and 5 factors, and \(\gamma_E>0.57\) (e.g. \(H_{100}-\log100-1/100>0.57\) by the standard harmonic estimate for \(\gamma_E\)). Hence
\[
       C_{\rm link}
      < 2e^{-0.57}\cdot \frac{45}{64}\cdot
                         \frac{89}{96}\cdot\frac54
      < 0.922 .                                               \tag{10}
\]
All inequalities are upper bounds, not heuristic density extrapolations. The safety margin in (10) is sufficient even after the small fixed sieve and block-ratio losses.

## 4. Harmonic mass and endpoint estimates

Choose \(\vartheta\) and \(\varepsilon_s\) sufficiently small fixed, for example both at most \(1/100\). Summing (8) over successive rank bands of ratio \(1+\vartheta\) with \(P_0\le D<P_0^{C_0}\) uses \(Z_0=P_0^\gamma\), contributes at most \(O_{\gamma,C_0}(1/\log P_0)=o(1)\): the integral of \(d\log D/\log D\) over this range is \(\log C_0\). For \(D\ge P_0^{C_0}\) use \(Z_0=P_0\). Summing to any \(H\le 2X\), the geometric measure comparison gives
\[
 \sum_{D\le H}\frac{\vartheta}{\log D}
 \le \frac{\vartheta}{\log(1+\vartheta)}
          \big(\log\log(2X)+O(1)\big).
\]
Since \(\log P_0=\alpha\log L+o(1)\), (8)–(10) imply that the reciprocal-rank mass for **both signs together in the fixed/polylog index menu** is at most
\[
       (1+\varepsilon_s+o(1))
          \frac{\vartheta}{\log(1+\vartheta)}
          \frac{0.922}{0.97}<0.98                            \tag{11}
\]
eventually. If any chosen \(\vartheta,\varepsilon_s\) are smaller, the margin only improves. This is not a statement that the prime density equals the main constant; it is a sieve upper bound for rough supporting ranks.

In the ERH case, extend the menu to \(i\le d^\tau\) for fixed \(0<\tau<1/3\) by adding \(i>(\log d)^A\), for any fixed \(A>0\) (say \(A=2\)). For a rank dyad \(D<d\le2D\), exact \(i\) gives the same complete-split count **without** the roughness or parity restriction,
\[
 O\left(\frac{D}{i\varphi(i)\log D}
                   +D^{1/2}i^{1/2}(\log D)^{O(1)}\right),
\]
by the named uniform prime-ideal estimate. Summing the main terms for \(i>(\log D)^A\) uses \(\sum_{i>V}1/(i\varphi(i))\ll1/V\), from the bounded mean of \(i/\varphi(i)\); summing errors for \(i\le (2D)^\tau\) costs \(D^{1/2+3\tau/2+o(1)}=D^{1-\epsilon_\tau+o(1)}\) with \(\epsilon_\tau>0\). Thus this higher-index part has count
\[
          O(D/(\log D)^{1+A}+D^{1-\epsilon_\tau+o(1)}).
\tag{12}
\]
After dividing by \(D\) the sum over all rank dyads from \(P_0\to\infty\) is \(o(1)\), since \(A>0\). The primitive rough-rank condition again gives \(d>P_0\). Therefore the same constant margin (11) applies to the full ERH menu (enlarge \(0.98\) slightly if desired; the limiting numerical bound from (10) is below \(0.965\) with the chosen losses).

For the endpoint \(+1\) contributions, the sieve count underlying (8) gives
\[
           N_{\rm rough}(H)\ll H/(\log H\log P_0)+o(S)
\]
for the fixed/polylog menu and \(X^{1/2}<H\le 2X\). More explicitly use the bound \(O(D/(\log D\log P_0))\) above \(P_0^{C_0}\), summing geometric bands at \(D\ge\sqrt H\) with \(\log D\asymp\log H\); for \(D<\sqrt H\) discard all restrictions and use \(p\le (\log(2H))^A \sqrt H+1\), or a fixed multiple of \(\sqrt H\) for fixed indices. These cost \(o(S)\) since \(S=X^{1-o(1)}\). For the ERH enlarged menu the added endpoint (12) totals \(O(H/(\log H)^{1+A}+H^{1-\epsilon_\tau+o(1)})+o(S)\), treating \(D<\sqrt H\) trivially via \(p\le H^{(1+\tau)/2+o(1)}=o(S)\). If \(H\le X^{1/2}\), the same trivial prime-height bound suffices for the entire menu. For \(H=o(S L\log P_0)\) and \(H>X^{1/2}\), \(\log H\asymp L\); all these endpoint bounds are \(o(S)\).

## 5. Transfer to primitive actual contacts on the anchor progression

For \(n\equiv-s\bmod M\) and a supporting prime in the branch (1) with \(e_s=1\), one necessarily has \((d,M)=1\), hence the rough rank and all local constraints used above. Its actual tame phase is a single residue modulo \(d\). Intersecting with the anchor gives at most \(S/d+1\) actual rows. Sum over the two signs and index menu through (2). The recurrence loss is bounded by (11) (including (12) under ERH), so is at most \(0.98 S\) eventually, while the endpoint loss is \(o(S)\) as proved. Thus a fixed positive relative fraction of the anchor candidates avoids **every actual tame contact in this primitive rank branch**, a statement stronger than just common-Wieferich square exclusion there.

For ordinary squares at arbitrary indices, every \(p\le P_0\) is screened by the anchor, since \(p(p-1)\mid M\) for odd prime \(p\le P_0\), and \(2^n+c\equiv 2^{-s}+c\bmod p^2\), whose odd numerator is squarefree for \(s=0,1\) and both \(c\). Primes 2,3 are never divisors. For ordinary \(p>P_0\), true period \(T=pd\), compression \(h=(T,M)=(d,M)\). At a compatible row \(h\mid n+s\), hence \(b_s=\operatorname{ord}_p(-2^s c)\mid d/h\). The actual square-class count on the anchor progression is \(O(S h/T+1)\) (with the recurrence term in fact bounded by \(S h/T+O(1)\)), and \(h/T\le1/(p b_s)\). The sum of \(1/(p b_s)\) over \(p>P_0\) tends to zero by the elementary rank-one order tail (group prime and target-order dyads, as proved in the [dual-rough order screen](shifted-dual-rough-linked-order-dense-squares.md)); the fixed targets have absolute values greater than one. Therefore the total ordinary recurrence loss is \(o(S)\). The endpoint \(+1\) loss through (3) is \(o(S)\) by the unconditional or named-ERH rank-two period candidate counts in [the ordinary lifted-order note](shifted-powers-rank-two-lifted-order-cutoffs.md). The same argument gives ordinary prime height \(o(S\log S)\); moderate-index period cutoff \(pd\le o((S\log S)^2)\) for \(i\le\log d/(\log\log d)^B,\ B>1\), using the [unconditional moderate-index count](shifted-powers-moderate-index-actual-phase-cutoffs.md); and the earlier unconditional Ford refinement \(pd\le o((S\log S)^{5/3}(\log S)^\kappa(\log\log S)^{3/2-\kappa})\) with \(\kappa=1-(1+\log\log2)/\log2\). All these are simultaneous deletions of \(o(S)\) additional rows. Hence at least \(S/100\) rows survive eventually.

The bounded-index unconditional assertion remains valid for any prescribed fixed finite menu (no dependence of the margin on its size). A sufficiently slowly growing, not explicitly quantified index cutoff \(I(X)\to\infty\) also follows unconditionally by diagonalizing the fixed menus: choose successive thresholds so the respective conclusions hold for all larger \(X\) in that interval. The polynomial index cutoff \(i\le d^\tau,\ \tau<1/3\) is the named-ERH extension, not an unconditional claim.

This argument shows that the primitive linked rough-rank branch cannot by itself saturate these anchor progressions, even if every one of its tame supporting primes admitted a square lift. But (2) still restricts the rank to \(X^{1-o(1)}\) with sublinear horizon, and the residual index to the stated menu; common-Wieferich contacts with a nonprimitive linked drop and unrestricted high first phases remain open. In particular this theorem does not combine all distinct branches into a proof of fixed-shift squarefree infinitude.

## 6. Sign-specific extensions to the first three exact linked order drops

The same mass method can cover some **nonprimitive** actual linked drops, not only \(e_s=1\). Here is an explicit unconditional fixed-index (and named-ERH polynomial-index) extension, in which each sign may use its own anchor. The two signs are **not** asserted simultaneously in this stronger menu.

For this section take \(\alpha=99/100,\ P_0=\lfloor L^\alpha\rfloor,\ M=\operatorname{lcm}(1,\ldots,P_0),\ S=X/M\). For the sign \(c=3\) take \(s=0\), and for the sign \(c=-3\) take \(s=1\). On a positive relative proportion of the corresponding integer anchor rows \(n\equiv-s\bmod M\), all actual tame prime contacts in the branch
\[
                 e_s=\gcd(d,n+s)\in\{1,2,3\}
\tag{13}
\]
are excluded through the rank horizon \(d\le H=o(SL\log P_0)\), for every fixed finite menu of residual indices \(i\) unconditionally, or every fixed polynomial index menu \(i\le d^\tau,\ 0<\tau<1/3\) under the named Dedekind ERH. One may again impose all the ordinary square-period screens of (3) and the associated ordinary endpoint gains.

In particular for \(c=-3\) this covers the two fully primitive linked cases \(e_-=1,\ e_+\in\{1,2\}\) via the \(s=1\) anchor, and also \(e_+=3\). For \(c=3\) it covers \(e_-\in\{1,2,3\}\) via the \(s=0\) anchor. This is a finite explicit nonprimitive menu, not control of every divisor of \(M\) or every subpower order drop.

### Exact compressed rank and mixed degree

Write \(h=e_s\in\{1,2,3\}\), \(b=d/h\), and \(v_s=-2^s c\). At an actual contact in the anchor, \(M\mid n+s\), hence \((d,M)\mid e_s=h\). Conversely \(h\mid M\) and \(h\mid d\) for large \(X\), so
\[
                  (d,M)=h,\qquad (b,M)=1.                   \tag{14}
\]
For the second equality, every \(\ell\mid h\) has \(v_\ell(h)<v_\ell(M)\) eventually, so \(v_\ell(d)=v_\ell(h)\); if \(\ell\mid M,\ell\nmid h\), it cannot divide \(d\). Thus \(b>P_0\) except the formal value \(b=1\), impossible for large \(p\) because \(p\mid v_s-1\) then gives only a fixed finite set, already screened by the anchor for square contacts and in any event finitely many rows of this branch with \(h\le3\). In fact for the two chosen \(v_s=-3,6\), \(b=1\) gives respectively no \(p>3\), or \(p=5\) with \(d=4\), not in the \(h\le3\) branch. We may discard it entirely.

Since \(p-1=ih b\), actual support and the specified target order force complete splitting in the mixed field
\[
          F_{i,h,s,c}=\mathbb Q(\zeta_{ih},2^{1/i},
                                           v_s^{1/(ih)}).
\]
Its degree is
\[
                      [F_{i,h,s,c}:\mathbb Q]
                              = i^2 h\,\varphi(ih)/k_{i,h,s,c}.
\tag{15}
\]
Indeed the Kummer map on exponents \(u\bmod i,\ v\bmod ih\) is represented by \(2^{hu}v_s^v=2^{hu+sv}(-c)^v\). The real-radical argument in Section 1 gives \(ih\mid2v,\ ih\mid2(hu+sv)\), hence \(i\mid2u\). So the only possible kernel elements, besides zero, are those associated with \(\sqrt2\) (present as a possible element if \(i\) is even), \(\sqrt{v_s}\) (if \(ih\) is even), and their product (if both possible). Such a kernel element occurs precisely when the corresponding quadratic field lies in \(\mathbb Q(\zeta_{ih})\). Here the relevant squareclasses are \(-3,-6,3,6\), with conductors \(3,24,12,24\), and the product with 2 changes the squareclass between the paired values. This proves (15) and the exact kernel factors used below.

The squarefree-core condition (14) gives \(b\) coprime to 2 and 3. For \(h=2\) this imposes \(p\equiv1\bmod ih\) but \(p\not\equiv1\bmod2ih\), costing a factor \(1/2\) in the splitting density or making the branch empty if \(\zeta_{2ih}\) is already in \(F\). For \(h=3\) we must in addition have \(p\not\equiv1\bmod3ih\). When both cyclotomic extensions of \(F\) are nontrivial they have coprime degrees 2 and 3 and are linearly disjoint over \(F\). Inclusion-exclusion of the two complete-splitting conditions leaves the coefficient \((1-1/2)(1-1/3)=1/3\) in the split main term; if an extension is trivial the branch is empty. Thus in comparison with the \(h=1,2\) parity density \(1/2\), the \(h=3\) branch has the additional factor \(2/3\).

For any squarefree sieve \(j\) supported on \(\ell\ge5,\ell\nmid i\), imposing \(j\mid b\) adds complete splitting in \(\mathbb Q(\zeta_j)\). All mixed fields above, including the parity and 3-adic extensions, ramify only at primes dividing \(6i\), so the same cyclotomic disjointness and \(\varphi(j)\) degree factors apply. Consequently the finite-index unconditional Chebotarev BV and polylog-index named-ERH Rosser arguments of Section 2 apply on **compressed rank bands** \(B<b\le(1+\vartheta)B\), with prime interval \(ihB+1<p\le ih(1+\vartheta)B+1\). In all three fixed \(h\)'s the bounds on levels and uniform remainders are unchanged up to fixed constants. The recurrence weight is now \(1/b\), since a compatible phase modulo \(d\) on \(n\equiv-s\bmod M\) costs at most \(S h/d+1=S/b+1\).

The density coefficient in (8) for each \(h\) is therefore the parity-normalized generic factor \(2e^{-\gamma_E}C_2\) times
\[
      \sum_{i\ {\rm eligible}}
            \frac{k_{i,h,s,c} f_5(i)}{i\varphi(ih)},
\tag{16}
\]
with an additional factor \(2/3\) at \(h=3\). Indeed the prime interval contributes \(ih\) per compressed rank length, and \(ih/[F]=k_{i,h,s,c}/(i\varphi(ih))\). The roughness sieve on \(\ell\ge5,\ell\nmid i\) has the same product (7) as before. One may ignore other exact-index or support restrictions throughout, because all terms are upper bounds.

### Eligibility and Euler coefficients

For clarity we spell out the small-prime eligibility conditions behind (16). At \(h=2\), \(d=2b\) with \(b\) odd, so \((2/p)=(-1)^i\) (the quotient \((p-1)/d=i\) determines whether 2 is a square). If \(v_2(i)=1\), necessarily \(p\equiv5\bmod8\) yet \(i\) even would make 2 a square, impossible. Thus \(i\) is odd or \(v_2(i)\ge2\).

For \(c=3,s=0\), the target \(-3\) has odd order \(b\), so \((-3/p)=1\) and \(p\equiv1\bmod3\). Since \(3\nmid d=2b\), this requires \(3\mid i\). For \(c=-3,s=1\), the target \(6\) has odd order, so \((3/p)=(2/p)\). If \(i\) is odd, then \(p\equiv3\bmod4\), and quadratic reciprocity for 3 gives \((3/p)=-(p/3)\); its value \(-1\) implies \(p\equiv1\bmod3\). If \(i\) even then \(p\equiv1\bmod4\), and its required value \(+1\) again implies \(p\equiv1\bmod3\). Thus \(3\mid i\) in both cases.

At \(h=3\), \(d=3b\) odd, so \(i\) is even with \(v_2(i)\ne2\), as in Section 1. For \(c=3,s=0\), no further 3-adic condition on \(i\) is needed. For \(c=-3,s=1\), \(6\) and \(2\) both have odd order, so 3 is a quadratic residue. Since now \(3\mid d\), we have \(p\equiv1\bmod3\), which by reciprocity forces \(p\equiv1\bmod4\); hence \(v_2(i)\ge3\) after discarding the impossible value 2.

We use the same \(P_5\) as Section 3, since \(h=2,3\) does not affect local weights at primes \(\ge5\). The two small-prime Euler factors for the base \(1/(i\varphi(i))\) have weight \(1\) at zero exponent; at 2 the positive exponent sum from \(a\ge2\) is \(1/6\), and from \(a\ge3\) is \(1/24\); at 3 the positive exponent sum is \(3/16\). Also \(\varphi(2i)/\varphi(i)=1\) for odd \(i\), 2 for even \(i\); and \(\varphi(3i)/\varphi(i)=2\) if \(3\nmid i\), 3 otherwise.

For \(h=2,i\) odd, \(3\mid i\):
* sign \(c=3,s=0\): only the target square root is a possible nontrivial Kummer kernel element, and \(\sqrt{-3}\) is in \(\mathbb Q(\zeta_{2i})\), giving \(k=2\);
* sign \(c=-3,s=1\): the corresponding \(\sqrt6\) has conductor 24, not dividing \(2i\) for \(i\) odd, so \(k=1\).

For \(h=2,v_2(i)\ge2,3\mid i\), \(2i\) is divisible by 24, so all three kernel elements occur and \(k=4\) for both signs. Thus the \(h=2\) sums in (16) are
\[
 \begin{array}{ll}
 c=3,s=0:  &P_5\left(2\cdot\tfrac3{16}
              +\tfrac42\cdot\tfrac16\cdot\tfrac3{16}\right)
                       =\tfrac7{16}P_5,\\
 c=-3,s=1: &P_5\left(1\cdot\tfrac3{16}
              +\tfrac42\cdot\tfrac16\cdot\tfrac3{16}\right)
                       =\tfrac14P_5 .
 \end{array}                                                  \tag{17}
\]

For \(h=3,c=3,s=0\), at \(v_2(i)=1\) the field \(\mathbb Q(\zeta_{3i})\) contains \(\sqrt{-3}\) but not \(\sqrt2,\sqrt{-6}\), giving \(k=2\); at \(v_2(i)\ge3\) all occur and \(k=4\). The summed 3-adic factor, including the extra \(\varphi(3i)\) denominator, is \(1/2+(3/16)/3=9/16\). After the exact \(2/3\) density factor from the 3-adic condition above, the \(h=3\) coefficient in units of \(P_5\) is
\[
               \tfrac23\cdot\tfrac9{16}
                                \left(2\cdot\tfrac12+4\cdot\tfrac1{24}\right)
                        =\tfrac7{16}.
\]
For \(h=3,c=-3,s=1\), only \(v_2(i)\ge3\) occurs, so \(k=4\) and the corresponding coefficient is
\[
                  \tfrac23\cdot\tfrac9{16}\cdot4\cdot\tfrac1{24}
                         =\tfrac1{16}.                      \tag{18}
\]

Including Section 3's \(h=1\) coefficients, the respective sign-specific sums of the three normalized constants (before the common \(2e^{-\gamma_E}C_2 P_5\) factor) are therefore
\[
 \begin{array}{ll}
 c=3,s=0:&7/32+7/16+7/16=35/32,\\
 c=-3,s=1:&17/24+1/4+1/16=49/48.
 \end{array}                                                \tag{19}
\]
These are not added together in either theorem: each sign uses its own anchor and selected target. We need a slightly sharper but elementary bound on the common product than (10). The finite products through prime 97 satisfy
\[
 \prod_{5\le\ell\le97}\left(1+\frac{\ell}{(\ell-2)(\ell^2-1)}\right)
                 <1.138,\qquad
 \prod_{3\le\ell\le97}\left(1-\frac1{(\ell-1)^2}\right)<0.6614.
\]
For reproducibility these are rational inequalities, verified by multiplying the numerator and denominator factors over the explicitly finite list \(3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97\); cross-multiply against \(1138/1000\) and \(6614/10000\). For the first product omit 3. The omitted tail of \(\log P_5\) is bounded by \((7/4)\sum_{m\ge101}m^{-2}\le 7/400\), so \(P_5<1.138\exp(7/400)<1.159\). The omitted factors of \(C_2\) are all less than one, hence \(C_2<0.6614\). As before \(\gamma_E>0.57\), and \(e^{-0.57}<0.566\). Thus the first constant in (19) gives
\[
 2e^{-\gamma_E}C_2 P_5(35/32)
           <2(0.566)(0.6614)(1.159)(35/32)<0.95,
\]
and the second is even smaller, bounded by \(0.886\).

### Actual transfer, including the growing index menu

Apply the rough-rank harmonic summation of Section 4 to the compressed rank \(b\) separately for each fixed \(h\); the three counts are a fixed finite sum with the coefficients (19). The small-\(B\) bands still cost \(o(1)\) by sieving at \(P_0^\gamma\), and the larger bands give the common factor \(1/\alpha+o(1)\) with \(\alpha=0.99\). Choose \(\vartheta,\varepsilon_s\le1/200\); the upper constant for either chosen sign is then
\[
        (1+\varepsilon_s+o(1))
            \frac{\vartheta}{\log(1+\vartheta)}
            \frac{0.95}{0.99}<0.98 .
\]
For the named-ERH larger indices \(i>(\log d)^A,\ i\le d^\tau\), the same tail argument as (12) applies with fixed \(h\) (or simply discard the \(h\)-dependent target condition, use the rank \(d=hb\), and note \(1/b=h/d\le3/d\)). Endpoint contributions still cost \(o(S)\) through \(H=o(S L\log P_0)\) by the same count argument, since \(1\le h\le3\) are fixed. Each phase on the anchor costs at most \(S/b+1\), so a positive relative proportion of rows survives the recurrence and endpoint deletion. The ordinary square-screen argument of Section 5 is unaffected by this sign-specific mixed-degree refinement. This proves (13) and its stated unconditional fixed-menu and conditional polynomial-index branches.

The calculation is only for a finite three-drop menu. Extending it to all divisors \(h\mid M\) is not justified: the rough-sieve mass for the mixed field typically carries a factor of order \(1/h\), whose sum over all small-core divisors can grow with \(P_0\). No assertion is made for unrestricted subpower order drops.

### Growing thin prime-power drop menus by finite-menu diagonalization

The exact mixed calculation just made also gives some larger, but thin, drop menus without exhausting the constant margin. Here and below this is a statement for any fixed finite selection of the powers, or a sufficiently slowly growing selection by diagonalization, **not a uniform assertion over all exponents up to a function of \(X\)**.

If \(h=\ell^a\) is any fixed power of 2 or 3, (14) again holds for large \(X\); the quotient \(b=d/h\) is rough. The same mixed field (15), parity exclusion and (for \(h=3^a\)) the exact 3-adic exclusion apply unchanged, because these enforce \(b\) odd and not divisible by 3 when needed, irrespective of the positive exponent of \(h\). The sieve primes remain \(\ell'\ge5,\ell'\nmid i\), and the recurrence coefficient is (16), with the additional \(2/3\) factor for powers of 3. We calculate the following convergent sums.

For \(c=3,s=0\), let \(h=2^a\). The case \(a=1\) is (17). For \(a=2\), the rank is divisible by 4 exactly at 2. If \(i\) is odd, the kernel factor is 2 (only \(\sqrt{-3}\) occurs because \(3\mid i\), while \(i\) odd prevents the 2-base quadratic kernel); if \(i\) is even, \(4i\) is divisible by 24 and the kernel factor is 4. Both cases have \(3\mid i\) since \(v_s=-3\) has odd order and \(3\nmid d\), and the respective denominators \(\varphi(4i)/\varphi(i)\) are 2 and 4. The 2-adic weight sum over all \(i\) is \(1+2/3=5/3\); multiplying by the positive 3-adic weight \(3/16\) gives coefficient \(5P_5/16\).

For \(a\ge3\), \(p\equiv1\bmod8\) so 2 is a square and \(i\) must be even (because its exact subgroup order is \(d\)). The target odd order again requires \(3\mid i\). Then \(2^a i\) is divisible by 24, the Kummer kernel factor is 4, and \(\varphi(2^a i)=2^a\varphi(i)\). The 2-adic positive sum is \(2/3\), the 3-adic positive sum \(3/16\), giving coefficient \(P_5/2^{a+1}\). The resulting upper sum over **all fixed powers of 2**, including \(h=1\), is
\[
 P_5\left(\frac7{32}+\frac7{16}+\frac5{16}
                                    +\sum_{a\ge3}2^{-a-1}\right)
                           =\frac{35}{32}P_5.
\]
This is exactly the same normalized bound as (19). Therefore for \(c=3,s=0\) one may replace the menu \(\{1,2,3\}\) in (13) by any fixed finite set of powers of 2 (including \(1\)), with the same quantitative margin.

For \(h=3^a,\ a\ge1\), the parity and sign eligibility are exactly those for \(h=3\) above. The 3-adic denominator factor, summed over exponents in \(i\), now is
\[
 \frac1{\varphi(3^a)}+
        \frac1{3^a}\sum_{b\ge1}\frac1{3^b\varphi(3^b)}
                        =\frac{27}{16\cdot3^a}.
\]
Consequently, including the \(2/3\) density factor for the exact 3-adic valuation of \(d\), the coefficients are \(P_5(21/16)3^{-a}\) for \(c=3,s=0\), and \(P_5(3/16)3^{-a}\) for \(c=-3,s=1\). Summing over \(a\ge1\) yields \(21P_5/32\) and \(3P_5/32\), respectively. Thus the \(c=3,s=0\) sign may alternatively use any fixed finite set of powers of 3 including 1, with total \(7P_5/8\); the \(c=-3,s=1\) sign may use \(h=1,2\) together with any fixed finite set of positive powers of 3, with total \(101P_5/96\). Both yield constants strictly below 0.95 after multiplying by the generic \(2e^{-\gamma_E}C_2\) and using the explicit product bounds of Section 6.

All the sieve levels, endpoint estimates and relative-proportion bounds hold uniformly over each **fixed finite** drop menu: there are finitely many fixed multipliers \(h\), and their mixed fields have degrees and normalized discriminants polynomial in \(ih\), so the previous unconditional fixed-index or named-ERH growing-index arguments apply with constants allowed to depend on the fixed drop menu. The numerical mass upper bound is independent of its size in these thin-power menus, as demonstrated by the convergent sums. For a specified eligible horizon function one can therefore diagonalize over the finite menus, choosing a sufficiently slowly growing exponent cutoff tending to infinity such that the theorem remains true for that cutoff. No effective rate of this diagonalization is claimed.

This adds some growing thin subpower order-drop families, beyond the primitive and first few fixed drops, to the actual fixed-sign square-owner unsaturation theorem. It is not uniform over arbitrary powers dividing the growing \(M\), and does not cover unrestricted small-core divisors or all subpower drops.

## 7. Uniform thin prime-power drop menus at a growing anchor (named ERH)

We can make the thin-menu result uniform over a specified logarithmically growing range, at the cost of using named Dedekind ERH and restricting the residual index to a smaller growing menu. This section is distinct from the fixed-menu unconditional and polynomial-index conditional statements of Sections 5–6.

Fix \(0\le a_0<1\). Keep \(\alpha=99/100,\ P_0=\lfloor L^\alpha\rfloor\), but replace the anchor by
\[
                   M'=6\,\operatorname{lcm}(1,\ldots,P_0),
                   \qquad S'=X/M'.
\]
This fixed enlargement by 6 ensures every power of either 2 or 3 at most \(P_0\) is **unsaturated** in its corresponding prime support of \(M'\): its valuation is strictly less than that in \(M'\). For \(c=3,s=0\) take either all powers of 2 at most \(P_0\) (including 1) or all powers of 3 at most \(P_0\). For \(c=-3,s=1\) take \(h=1,2\) and all powers of 3 at most \(P_0\). Then under the named Dedekind ERH there is a positive relative fraction of \(n\equiv-s\bmod M'\) having **no** actual tame contact with \(e_s=h\) in the selected entire menu and
\[
          i\le(\log(2d))^{a_0},\qquad
                         d\le H=o(S' L\log P_0).             \tag{20}
\]
Ordinary square-owner horizons (3) remain simultaneous. This is uniform for all the indicated \(h\le P_0\), not a diagonal assertion, but only the thin prime-power menus and \(a_0<1\) are included.

The unsaturation of the allowed \(h=e_s\) ensures \((d,M')=h\), and \(b=d/h\) is coprime to \(M'\), precisely as in (14). In particular \(b>P_0\) unless \(b=1\), which gives only a fixed-prime exception. In the chosen targets \(v_s=-3,6\), \(p\mid v_s-1\) gives respectively no \(p>3\) or just \(p=5\). For \(p=5\) in the latter case \(d=4\) and \(h=e_s=d\) if \(b=1\), not in the selected \(1,2,3^a\) menu. Thus \(b=1\) never contributes. Write the compressed rank bands as \(B<b\le(1+\vartheta)B\). Because \(h\le P_0\le b\), one has \(d=h b\le b^2\), and \(i\ll(\log B)^{a_0}\) in each band. The mixed Kummer degree, parity and exact small-valuation extensions, eligibility and numerical coefficients are precisely those in Section 6; these are valid uniformly for the indicated prime powers. The sum of the exact density coefficients over the entire menu is bounded by its convergent infinite counterpart already calculated in Section 6 (less than \(0.95\) including the generic constant).

We justify the uniform rough-rank sieve remainder at the small compressed ranks, where \(h\) might be comparable to \(b\). Fix a number \(\beta_0\) satisfying \(a_0<\beta_0<1\), and let
\[
                 \delta_0=(\log P_0)^{-\beta_0},
                   \qquad \eta_0=\delta_0/10.
\]
First handle \(P_0<b\le P_0^{1+\delta_0}\). As \(b\) has no prime factor \(\le P_0\) and \(b<P_0^2\), it is prime. Each supporting prime is also \(p=ihb+1\). Ignoring its support, the ordinary two-linear-form upper sieve gives in a fixed-width band \(B<b\le(1+\vartheta)B\), for each \(i,h\),
\[
 \#\{b,p:\ b\ {\rm prime},\ p=ihb+1\ {\rm prime}\}
             \ll_\vartheta \frac{ih}{\varphi(ih)}
                                      \frac{B}{(\log B)^2}.  \tag{21}
\]
Indeed if \(ih\) is odd, no such large prime pair exists. Otherwise for primes not dividing \(ih\) there are two distinct forbidden classes, and at primes dividing \(ih\) only one. The dimension-2 upper Rosser sieve at a fixed sufficiently small power threshold of \(B\), level \(B^{1/4}\), has remainder sum \(O(B^{1/4}\log B)\) uniformly in \(ih\), by counting linear-form residue classes in \(b\). Its product differs from the full odd-prime dimension-two product by the factor \(\prod_{\ell\mid ih,\ell>2}(\ell-1)/(\ell-2)\ll ih/\varphi(ih)\); the comparison has bounded Euler correction \(\prod_{\ell>2}(1+1/(\ell(\ell-2)))\). This proves (21) without an upper bound assumption on the size of its coefficient \(ih\).

There are \(O(\log P_0)\) candidate \(h\)'s in each thin power menu, each with \(h/\varphi(h)=O(1)\). Also \(\sum_{i\le Y}i/\varphi(i)\ll Y\). In the compressed small-rank range, \(\log B\asymp\log P_0\), so after weighting (21) by \(1/b\le1/B\), a band costs \(O_\vartheta((\log P_0)^{a_0-1})\). There are \(O_\vartheta(1+\delta_0\log P_0)\) bands, hence their whole mass is
\[
 O_\vartheta\!\left((\log P_0)^{a_0-1}
                       +\delta_0(\log P_0)^{a_0}\right)=o(1)
\tag{22}
\]
by \(a_0<\beta_0<1\). No degree-dependent prime estimate was needed in this range.

For \(B\ge P_0^{1+\delta_0}/(1+\vartheta)\), apply the complete-split ERH estimate to the mixed fields (15) and their parity/3-adic composita and the sieve extensions. Their log root discriminants are uniformly \(O(\log(2ihj))\) as before. The prime interval is at height \(\asymp i h B\); the remainder of each sieve divisibility count is \(O(\sqrt{i h B}(\log B)^C)\), since \(h\le P_0\le B,\ i\ll(\log B)^{a_0}\) and \(j\le B^{\eta_0}\). Take the Rosser level \(Y=B^{\eta_0}\). Summing its absolute remainders over possible \(j,i,h\) and dividing by \(B\), as required for the recurrence mass, gives
\[
 O\left(B^{\eta_0-1/2}P_0^{1/2}(\log B)^{C'}\right)
       \ll B^{-\delta_0/8}(\log B)^{C'}                       \tag{23}
\]
eventually. Here the sum of \(\sqrt h\) over one power menu \(h\le P_0\) is \(O(\sqrt{P_0})\), and the index sum only supplies a fixed log power; the geometric-band lower endpoint factor is harmless. The exponent inequality follows from \(B\ge P_0^{1+\delta_0}/(1+\vartheta)\), \(\eta_0=\delta_0/10\). Summing (23) over geometric bands to infinity is \(o(1)\), since \(\delta_0\log P_0=(\log P_0)^{1-\beta_0}\to\infty\) dominates all \(\log\log P_0\) losses. For example integrating \(e^{-\delta_0 t/8}t^{C'}\) over \(t=\log B\ge (1+o(1))\log P_0\) gives a bound by a fixed power of \(1/\delta_0\) times \(e^{-c\delta_0\log P_0}\).

Choose a large fixed sieve parameter \(s_0\) for the desired small upper-sieve tolerance. For \(B\) between the lower threshold of (23) and \(P_0^{C_0}\), \(C_0=s_0/\eta_0\), sieve to \(Z_0=P_0^{\eta_0/s_0}\); above this use \(Z_0=P_0\). Then \(\log Z_0\gg(\log P_0)^{1-\beta_0}\to\infty\) in the first case, and \(\log Y=\eta_0\log B\to\infty\) uniformly, so the dimension-one Rosser coefficient is at most \(1+\varepsilon_s+o(1)\) in both ranges. Its aggregate sieve error was handled absolutely by (23), rather than requiring a relative estimate for each individual growing field. Summing the main harmonic coefficients of Section 6 over all \(h\) in the menu costs only the convergent constant calculated there. The medium range below \(P_0^{C_0}\) contributes \(O(\log C_0/((\eta_0/s_0)\log P_0))=o(1)\); the large range gives the same constant divided by \(\alpha\) as before. In combination with (22)–(23), the total two-phase recurrence mass for the selected individual sign is thus still less than \(0.98\) eventually, with the same choices of \(\vartheta,\varepsilon_s\) as Section 6.

Finally endpoint counts are negligible. The small compressed-rank region has \(p\le P_0^{2+o(1)}\), so contributes \(o(S')\) primes. For \(H>X^{1/2}\), compressed ranks \(b<\sqrt H\) have \(p\ll P_0 \sqrt H(\log H)^{a_0}=X^{1/2+o(1)}\), likewise negligible. For \(B\ge\sqrt H\) the sieve uses the full \(P_0\) threshold and \(\log B\asymp L\); the full menu's main density constants are absolutely summable as above, so summing counts over \(B\le H\) gives \(O(H/(L\log P_0))\). Summing now the absolute errors of (23) *before* dividing by \(B\) through \(B\le H\) gives \(O(H^{1/2+\eta_0}\sqrt{P_0}(\log H)^{C'})=o(S')\). If \(H\le X^{1/2}\) the direct prime-height bound already suffices for the entire menu. At (20) the endpoint \(+1\) contributions are thus \(o(S')\). The recurrence \(S'/b+1\) and ordinary square deletion of Section 5 finish the proof.

Uniformity here is over exactly the thin power menus with \(h\le P_0\) and \(i\le(\log(2d))^{a_0}\), \(a_0<1\), under named ERH. It does not cover arbitrary composite small-core divisors of \(M'\), saturated higher powers, or the polynomial-index range simultaneously uniformly in growing \(h\).


## 8. Sharper joint primitive mass and uniform powerful linked drops with polynomial residual indices

There is a further local eligibility condition for the negative sign that improves even the primitive both-sign constant. It also admits much broader growing linked-drop menus than Section 7, together with polynomial residual indices under named Dedekind ERH.

Write \(c\in\{3,-3\}\), \(s\in\{0,1\}\), \(L=\log X\), fix \(0<\alpha<1\), set \(P_0=\lfloor L^\alpha\rfloor\), and here use the stronger anchor
\[
 M=\operatorname{lcm}(1,\ldots,P_0)^2,\qquad S=X/M .
\]
Thus \(\log M=(2+o(1))P_0=o(L)\) and \(S=X^{1-o(1)}\). We use the *same* anchor \(n\equiv-s\bmod M\) for both signs. Put \(f_5(m)=\prod_{\ell\mid m,\ \ell\ge5}(\ell-1)/(\ell-2)\) and retain the absolutely convergent product \(P_5=\prod_{\ell\ge5}(1+\ell/((\ell-2)(\ell^2-1)))\).

Let \(\mathcal H\) be a fixed set of positive integers containing 1, all coprime to 6, with
\[
 A_{\mathcal H}=\sum_{h\in\mathcal H}\frac{f_5(h)}{\varphi(h)}<\infty,
 \qquad \#\{h\in\mathcal H:h\le U\}\ll_{\mathcal H} U^\nu
\tag{25}
\]
for some fixed \(0\le\nu<1\). Set the improved both-sign constant
\[
 C_* = 2e^{-\gamma_E} C_2\,\frac34 P_5<0.651 .
\tag{26}
\]
For \(0<\beta<1\) with \(\beta(1+2\nu)<1\), and any fixed
\[
 0<\tau<\frac{1-\beta(1+2\nu)}{3(1+\beta)},
 \qquad C_* A_{\mathcal H}<\alpha<1,
\tag{27}
\]
there is, under the named Dedekind ERH, a positive relative proportion of the rows on this anchor with **no actual tame prime contact of either sign** satisfying
\[
 e_s=\gcd(d,n+s)=h\in\mathcal H,\quad h\le P_0^\beta,\quad
 i=(p-1)/d\le d^\tau,\quad d\le H=o(S L\log P_0).
\tag{28}
\]
All ordinary square-owner cutoffs of Section 5 are retained. The theorem is uniform over the stated growing h-menu and polynomial residual indices, unlike a fixed-menu diagonal argument. For any fixed finite h-menu obeying the mass condition, the analogous fixed finite i-menu theorem is unconditional by the same Murty–Murty BV argument as Section 2 (and the conditional range \(i\le d^\tau,\tau<1/3\) for fixed h follows as before).

For example, take \(\mathcal H\) to be all powerful integers coprime to 6, including 1: every prime exponent that is positive must be at least 2. Here \(\nu=1/2\), by writing a powerful number uniquely as \(a^2b^3\) with \(b\) squarefree and summing \(U^{1/2}\sum_b b^{-3/2}\). Also
\[
 A_{\mathcal H}
 =\prod_{\ell\ge5}\left(1+\frac1{(\ell-1)(\ell-2)}\right)
 \le \exp\left(\sum_{m\ge5,\ m\ {\rm odd}}
             \frac1{(m-1)(m-2)}\right)
 =2e^{-1/2}<1.214.
\]
Thus \(C_*A_{\mathcal H}<0.791\), and one may take \(\alpha=.83,\ \beta=.2,\ \tau=.15\), since the index threshold in (27) is \(1/6\); this simultaneously excludes every powerful linked drop \(h\le P_0^{1/5}\) coprime to 6, for both signs, with genuine polynomial indices. Unlike the prime-power families in Section 7, this includes arbitrary composites in an infinite set of possible prime divisors. For h=1 alone \(\alpha=.68\) is enough by (26), improving the sparsity \(S=X\exp(-(2+o(1))L^{.68})\) relative to the previous anchor exponent .97.

More generally one can admit arbitrary exponents at a fixed finite collection \(Q\) of primes at least 5 and require positive exponents to be at least 2 at all other primes. The counting exponent remains \(1/2\), since the reciprocal square-root sum over the Q-smooth part converges, and the weighted mass is multiplied by
\[
 \prod_{\ell\in Q}\frac{1+\ell/((\ell-1)(\ell-2))}
                          {1+1/((\ell-1)(\ell-2))}.
\]
This permits, for example, one arbitrarily chosen prime \(q\ge7\) to have any exponent, in combination with powerful factors elsewhere (the ratio is at most \(37/31\), so the total bound is \(<0.945\), and \(\alpha=.98\) works). Condition (27) is explicit for any of these menus.

### Refined local condition and mixed coefficients

For an actual contact on the anchor with \(h=e_s\le P_0^\beta\), one has
\[
 \gcd(d,M)=h,\quad b=d/h,\quad \gcd(b,M)=1 .
\]
Indeed \(h\mid M\) and \(h\mid d\), while the gcd divides \(e_s\). Each prime power in \(h\le P_0\) is strictly unsaturated in \(M\), whose corresponding valuations are doubled. Thus \(b>P_0\), apart from \(b=1\). The latter would imply \(p\mid(-2^sc-1)\); for \(s=0\) this gives no odd \(p>3\), and for \(s=1\) only \(p=5,7\) with ranks 4,3, neither coprime to 6. It cannot occur here.

Since both h and b are coprime to 6, d is odd and 3-free. Consequently i is even; v_2(i)=2 is impossible because then p≡5 mod8, whereas 2 has odd order and is a quadratic residue. For \(c=3\), the subgroup condition implies \((-3/p)=1\), hence \(p\equiv1\bmod3\) and \(3\mid i\), as previously. For \(c=-3\), the subgroup condition implies \((3/p)=1\). If \(v_2(i)=1\), then \(p\equiv3\bmod4\), so quadratic reciprocity forces \(p\equiv2\bmod3\), hence \(3\nmid i\). If \(v_2(i)\ge3\) then \(p\equiv1\bmod4\), so \(p\equiv1\bmod3\) and \(3\mid i\). These two cases exclude the other 3-adic choices in the negative-sign sum of Section 3.

The actual contact forces splitting in
\[
 F=\mathbb Q(\zeta_{ih},2^{1/i},(-2^s c)^{1/(ih)}),\qquad
 [F:\mathbb Q]=i^2h\varphi(ih)/k_{i,c}.
\]
Indeed \(2\) is an i-th power and the target of order b is an ih-th power. The quadratic-kernel calculation of Section 6 applies to any h coprime to 6, and gives exactly the previous values of \(k_{i,c}\), independent of h and s: the only possible kernel elements correspond to \(\sqrt 2,\sqrt{-2^s c},\sqrt{-2^{s+1}c}\), whose last two conductors are the same pair as before up to interchange. Since h is odd and 3-free the divisibility of the quadratic conductors 8,3 or12, and24 by ih is the same as by i.

The odd b condition permits the same density-half bound as before by subtracting split primes of \(F(\zeta_{2ih})\), or gives an empty branch if it is not an extension. Sieve primes \(\ell\ge5\) not dividing ih have the local weight \(1/(\ell-1)\), by disjointness of the mixed fields and cyclotomic sieve extensions on these unramified primes. Thus the generic main harmonic sum coefficient for prescribed h is \(2e^{-\gamma_E} C_2\) times the sum of \(k_{i,c} f_5(ih)/(i\varphi(ih))\) over the eligible i and both signs. Now \(\varphi(ih)\ge\varphi(i)\varphi(h)\), \(f_5(ih)\le f_5(i)f_5(h)\), so this is bounded by the primitive coefficient times \(f_5(h)/\varphi(h)\).

To calculate that primitive coefficient with the new eligibility, the positive-sign sum remains \((7/32)P_5\). For the negative sign, \(v_2(i)=1\) requires \(3\nmid i\), giving kernel 1 and weight \(1/2\); \(v_2(i)\ge3\) requires \(3\mid i\), giving kernel 4 and weight \(4(1/24)(3/16)=1/32\). Thus its sum is \((17/32)P_5\), and the combined sum is exactly bounded by \((3/4)P_5\). The certified numerical inequalities \(e^{-\gamma_E}<.566,\ C_2<.6614,\ P_5<1.159\) from Section 6 give (26).

### Uniform ERH summation, including polynomial index tail

For compressed-rank bands \(B<b\le(1+\vartheta)B\), \(B\ge P_0/(1+\vartheta)\), first restrict to \(i\le(\log(2d))^A\) for a fixed large \(A\ge2\). Since \(h\le P_0^\beta\ll B^\beta\), the allowed i are \(\ll(\log B)^A\). Take Rosser sieve level \(B^\eta\) with fixed \(\eta>0\) so small that
\[
 \eta-\frac12+\beta(\nu+1/2)<0.
\]
(The strict inequality follows from (27).) For each prescribed h,i and squarefree sieve modulus \(j\le B^\eta\), the named ERH complete-splitting count, using the same root-discriminant estimate \(\log{\rm rd}\ll\log(2ihj)\) for the mixed fields and adjoining the cyclotomic factors, has absolute error \(\ll\sqrt{ihB}(\log B)^C\). The rank interval count is at prime height \(ihB\) and for the parity subtraction use the two corresponding field counts. The total absolute errors after weighting by \(1/b\le1/B\), summed over h,i,j, are
\[
 \ll B^{\eta-1/2}\,P_0^{\beta(\nu+1/2)}(\log B)^{C'}
 \ll B^{-\epsilon}(\log B)^{C'}
\tag{29}
\]
for fixed \(\epsilon>0\), using (25) and \(\sum_{h\le Y,h\in\mathcal H}\sqrt h\ll Y^{\nu+1/2}\). These errors are summable over the geometric bands beginning at \(P_0\to\infty\), and give o(1). Unlike Section 7, the strict subpower cap \(h\le P_0^\beta\) and quantitative counting condition allow a fixed positive sieve level without a preliminary small-b rank-prime sieve.

As in Section 2, choose \(s_0\) large for an arbitrarily small fixed tolerance \(\epsilon_s\) in the Rosser main upper coefficient. For \(B\) up to \(P_0^{C_0}\) with \(C_0=s_0/\eta\), take sieve threshold \(Z_0=P_0^{\eta/(2s_0)}\); above this use \(Z_0=P_0\). The level and dimension hypotheses hold uniformly, including at the lowest bands. The intermediate range contributes harmonic main mass \(O(1/\log P_0)=o(1)\) by (25), the Mertens factor \(1/\log Z_0\) and the bounded harmonic log-log length. In the large range the formula of Section 2 with \(f_5(ih)\) gives, on summing geometric bands up to \(b\le H\le X\), the total both-sign harmonic main mass at most
\[
 (1+\epsilon_s+o(1))
 \frac{\vartheta}{\log(1+\vartheta)}
 \frac{C_* A_{\mathcal H}}{\alpha}.
\tag{30}
\]
The sum over h here is bounded by the full convergent (25), not by the worst-case number of allowed h. By (27), choose \(\epsilon_s,\vartheta>0\) small enough that (30) is bounded away from 1.

For the additional high indices \((\log(2d))^A<i\le d^\tau\), ignore rough-rank sieving and odd-b parity but keep the mixed-field splitting condition. Per h,i and band the count is bounded by
\[
 O\!\left(\frac{B}{i\varphi(ih)\log B}
             +\sqrt{ihB}(\log B)^C\right).
\]
Here \(\log(ihB)\asymp_\tau\log B\) since \(h\ll B^\beta\). Summing the first term using \(\varphi(ih)\ge\varphi(i)\varphi(h)\), \(\sum_{i>Y}1/(i\varphi(i))\ll1/Y\), and (25), gives \(O(B/(\log B)^{A+1})\). Summing the second over \(i\le(h(1+\vartheta)B)^\tau\) and h gives
\[
 \ll B^{1/2+3\tau/2}\,
       P_0^{\beta(\nu+1/2+3\tau/2)}(\log B)^C
 \ll B^\rho(\log B)^C,
 \quad \rho=\tfrac12+\beta(\nu+\tfrac12)+\tfrac{3\tau}{2}(1+\beta)<1.
\tag{31}
\]
Both tails, weighted by 1/B and summed geometrically from \(P_0\), tend to zero. Thus the polynomial index extension preserves the constant margin in (30).

Finally the endpoint counts are negligible. For \(H\le X^{1/2}\), or for compressed ranks \(b<\sqrt H\) when \(H>X^{1/2}\), any actual p has height at most \(X^{(1+\tau)/2+o(1)}\) because h is polylogarithmic and \(p=i h b+1\); here \(\tau<1\). Counting distinct actual primes for each sign gives o(S), regardless of possible ambient field multiplicities. For \(b\ge\sqrt H\), \(H>X^{1/2}\), one has \(\log B\asymp L\) and uses the full \(P_0\) sieve. The combined main counts sum to \(O(H/(L\log P_0))=o(S)\) by (28). The absolute small-index errors before weighting in (29) sum to \(O(H^{1-\epsilon}L^{C'})=o(S)\), and (31) gives the analogous \(O(H^\rho L^C)\) with high-index main \(O(H/L^{A+1})=o(S)\). For each actual contact the compressed period on the anchor is b, so its number of forbidden rows is at most \(S/b+1\). Summing these and applying (30) proves the stated partial exclusion. Ordinary-square exclusions continue to hold because the strengthened anchor is still divisible by \(p(p-1)\) for every \(p\le P_0\) and no larger prime divides it; the exact same compressed recurrence and endpoint bounds of Section 5 apply after replacing S. There is no claim about arbitrary nonsummable drop menus, the high first-hit tail \(d>H\), or the fixed-shift squarefree question itself.

## 9. Prime-exponent and prime-core anchors, with an independent high-rank linked-drop deletion (named ERH)

The same growing drop menu can be screened on two separate prime-constrained anchor families. This also gives a direct exclusion at substantially larger ranks for the nontrivial prime component of a linked drop. We do not assume the two prime conditions occur simultaneously.

Retain the hypotheses and notation (25)–(28), but now fix \(s=1,\ n\equiv-1\bmod M\) and strengthen the sparsity-margin requirement to
\[
 C_* A_{\mathcal H}<\alpha^2<1.
\tag{32}
\]
In the two variants restrict the candidate rows respectively to
\[
 \begin{array}{ll}
 \text{Prime exponent:}& n\text{ prime},\qquad
 S_1=\dfrac{\operatorname{Li}(2X)-\operatorname{Li}(X)}{\varphi(M)}
       \sim\dfrac{X}{\varphi(M)L},\\[4pt]
 \text{Prime core:}& u=(n+1)/M\text{ prime},\qquad
 S_2=\operatorname{Li}((2X+1)/M)-\operatorname{Li}((X+1)/M)
       \sim\dfrac{S}{\log S}.
 \end{array}
\tag{33}
\]
The sizes of the two candidate sets are \((1+o(1))S_j\) respectively by Dirichlet GRH in the first case (a consequence of named Dedekind ERH for cyclotomic fields) and the ordinary prime number theorem in the second. Each is \(X^{1-o(1)}\).

For any such fixed parameters, there exists a fixed \(0<\gamma<1\), sufficiently close to 1, such that a fixed positive relative proportion of *each separate* candidate family avoids all actual tame contacts of either sign with
\[
 e_+=h\in\mathcal H,\quad h\le P_0^\beta,\quad i\le d^\tau,\qquad
             d\le H=S\exp(-L^\gamma)=X^{1-o(1)} .
\tag{34}
\]
This is under named Dedekind ERH. On the same surviving rows one may simultaneously exclude every ordinary square owner of either sign through the true-period horizons of Section 5 with \(S_j\) in place of S, in particular
\[
                    pd\le o((S_j\log S_j)^{16/9}).
\tag{35}
\]
All these rows also admit the following independent high-rank exclusions, without any residual-index or small-drop restriction for the contacts described:
\[
\begin{array}{ll}
\text{Prime exponent:}&
 e_-=\gcd(d,n)=n\ \text{excluded through}\ 
       d\le D_1=o(X\sqrt{S_1 L}),\\[2pt]
\text{Prime core:}&
 e_+=\gcd(d,n+1)=(d,M)u\ \text{excluded through}\ 
       d\le D_2=o(S\sqrt{S_2\log S}).
\end{array}
\tag{36}
\]
Both new rank horizons are \(X^{3/2-o(1)}\) for suitably slow little-oh factors. The exclusions are for all tame contacts in these branches, not merely square contacts. They are simultaneous with (34) in each separate prime family, so the surviving prime exponents have \(e_-=1\) at every actual contact \(d\le D_1\), while the surviving prime cores have \(e_+=(d,M)\) at every contact \(d\le D_2\).

For example, all powerful h coprime to 6 satisfy (32) with \(\alpha=.94,\beta=.2,\tau=.15\); use (26) and \(A_{\mathcal H}<1.214\). With these choices the theorem combines a uniform polynomial-index powerful-drop sieve with actual prime exponents (or prime cores) and a separate high-rank linked-prime-drop deletion without any index restriction.

### Rank-menu recurrence on primes

For a selected contact in (34), put \(b=d/h\), as before. On the anchor either no phase is compatible, or \(n\) is in a single residue class modulo \(Mb\) since \((b,M)=1\); correspondingly \(u\) is in a single residue class modulo b. For a genuine prime row in family \(j\), a nonreduced class in its respective progression contains at most one prime. The relevant \(b\le d\le H\) are \(P_0\)-rough.

We use the uniform elementary bound
\[
                   b/\varphi(b)\le 1/\alpha+o(1)
                   \qquad (b\le X,\ (b,M)=1).
\tag{37}
\]
For prime divisors \(P_0<\ell\le2L\), Mertens bounds the product of \((1-1/\ell)^{-1}\) by \((1+o(1))\log(2L)/\log P_0=1/\alpha+o(1)\). Divisors \(\ell>2L\) have sum of reciprocals \(\ll (L/\log(2L))/(2L)=o(1)\), so their product correction is \(1+o(1)\).

Fix a sufficiently small \(\eta>0\) with \(\eta(1+\tau)<1/2\), where \(\tau\) is as in (27). For \(b\le X^\eta\) use uniform prime AP counting under Dirichlet GRH, once for each actual contact class. In the prime-exponent variant the main count is \(S_1/\varphi(b)\), and the error \(\ll\sqrt X\,L^C\), since the modulus is \(Mb\) with coprime factors. In the prime-core variant the main is \(S_2/\varphi(b)\), error \(\ll\sqrt S\,L^C\), counting primes in the interval of length S. The count of actual support primes for the small b range is at most \(X^{\eta(1+\tau)+o(1)}\), since \(p=ihb+1\le(hb)^{1+\tau}+1\), \(h\le P_0^\beta\), and each actual prime determines d,i,h,b in the menu. Thus the total errors, also counting any nonreduced exception by one, are \(o(S_j)\). The recurrence mass from this range of b, divided by \(S_j\), is at most
\[
 (1+\epsilon_s+o(1))\frac{\vartheta}{\log(1+\vartheta)}
          \frac{C_* A_{\mathcal H}}{\alpha^2}+o(1)
\tag{38}
\]
by (37) and the uniform estimates (29)–(31). Choose fixed sufficiently small \(\vartheta,\epsilon_s>0\) that (38) is bounded by some fixed constant strictly below 1, using (32).

For \(X^\eta<b\le H\), apply Brun–Titchmarsh to the corresponding reduced prime class, using interval length X and modulus \(Mb\) or interval length S and modulus b. In either case its count divided by \(S_j\) is
\[
              O\!\left(\frac{L}{\varphi(b)\log(S/b)}\right),
\tag{39}
\]
uniformly, since \(\log(S/b)\ge L^\gamma\). The count of possible mixed-field support primes in a geometric band \(B<b\le(1+\vartheta)B\) with \(B\ge X^\eta/(1+\vartheta)\), \(B\le H\), is
\[
                      O_{\eta,\vartheta}\!\left(\frac B{L\log P_0}\right).
\tag{40}
\]
For the polylog index part this is the full-\(P_0\) rough-rank main count of Section 8 summed over the absolutely summable menu coefficients, plus the power-saving absolute error from (29). The larger polynomial indices contribute \(O(B/L^{A+1}+B^\rho L^C)\) from (31), which is smaller because \(A\ge2,\rho<1\). These estimates hold uniformly over the indicated bands.

Use (37), (39), (40) to bound the normalized loss from each such band by \(O_{\eta,\vartheta}(1/(\log P_0\log(S/B')))\), where \(B'=\min((1+\vartheta)B,H)\). Summing geometric bands, whose log-distance to S goes from \(O(L)\) down to \(L^\gamma\), yields
\[
 O_{\eta,\vartheta}\!\left(\frac{(1-\gamma)\log L+L^{-\gamma}+1}
                                  {\log P_0}\right)
                  = O_{\eta,\vartheta,\alpha}(1-\gamma)+o(1).
\tag{41}
\]
For example, compare the reciprocal log-distance sum to the integral of \(dt/t\) on \([L^\gamma,L]\) with mesh width \(\log(1+\vartheta)\); its boundary contribution is \(O(L^{-\gamma})\). The implicit constants in (40)–(41) depend only on the fixed menu parameters and \(\eta,\vartheta,\alpha\), not on \(\gamma\). Nonreduced exceptions and any last partial-band endpoint terms are \(o(S_j)\) by the endpoint count of Section 8, since \(H=S\exp(-L^\gamma)\). Choose \(\gamma<1\) sufficiently close to 1 to make (41) less than half the fixed remaining margin in (38). This proves (34).

### Ordinary squares on either prime family

The anchor removes all \(p\le P_0\), exactly as in Section 5. For an ordinary \(p>P_0\), put \(T=pd,\ h'=(T,M)=(d,M),\ t=T/h'\). If its square phase is compatible, there is a single phase modulo \(Mt\) for n and modulo t for u. The true target order \(b_s=\operatorname{ord}_p(-2c)\) divides \(d/h'\), so \(1/t\le1/(p b_s)\).

We use the following quantitative elementary rank-one tail for either fixed \(v=-2c\) of absolute value 6:
\[
               \sum_{\substack{p>P\\p\nmid2c}}\frac1{p\operatorname{ord}_p(v)}
                              \ll_v P^{-1/2}/\log P .
\tag{42}
\]
In a prime dyad \(Y<p\le2Y\), the number with order at most B is \(O_v(B^2/\log Y)\), since their distinct primes divide the nonzero product \(\prod_{1\le b\le B}(v^b-1)\) of logarithmic size \(O_v(B^2)\). For orders \(b\le\sqrt Y\), group in order dyads and sum the weighted bound \(O_v(B/(Y\log Y))\); for orders \(b>\sqrt Y\), use the prime count \(O(Y/\log Y)\) with weight at most \(Y^{-3/2}\). Summing prime dyads proves (42).

If \(t\le X^\eta\), the same uniform GRH prime AP counts apply with modulus \(Mt\) or t. The main count divided by the candidate size is \(\varphi(M)/\varphi(Mt)\) or \(1/\varphi(t)\), respectively; each is at most \(t^{-1} t/\varphi(t)\), using \(\varphi(Mt)\ge\varphi(M)\varphi(t)\). By Mertens the latter correction \(t/\varphi(t)\ll\log\log(3t)\ll\log L\) uniformly in this range. Thus (42), \(p>P_0\), make the sum of normalized main counts \(o(1)\). Errors total \(O(X^{1/2+\eta}L^C)=o(S_j)\) because \(t\ge p\) here and we may count one actual prime per sign; nonreduced classes are also bounded by one each.

If \(t>X^\eta\), then \(p>X^{\eta/2}\) since \(t\le pd<p^2\). Simply count integer rows on the anchor, at most \(S/t+1+O(1)\) per compatible phase; the recurrence loss summed over all such p is bounded by \(S\sum_{p>X^{\eta/2}}1/(p b_s)=o(S_j)\) by (42), even before requiring primality. Only the endpoint count remains; the rank-two true-period candidate count of Section 5 gives \(o(S_j)\) through the previous horizons with \(S_j\) replacing S. In particular, under named ERH it is \(O(U^{9/16}/\log U)\) through \(T\le U\), so (35) suffices. The ordinary prime-height, moderate-index and Ford refinements from the same section follow identically whenever their previous endpoint counts are \(o(S_j)\). This is an additional \(o(S_j)\) deletion independent of the rank-menu recurrence margin.

### The independent high-rank prime-component deletion

For prime n, the only nontrivial possibility for \(e_-= \gcd(d,n)\) is n. If this occurs with \(d\le D_1\), then \(p>d\ge n\ge X\) and \(b_-=\operatorname{ord}_p(-c)=d/n\le D_1/X\). Every such p determines n uniquely from \(d,b_-\); therefore the entire number of actual exceptional rows is at most the number of primes above X dividing one of \(\prod_{1\le b\le D_1/X}((-c)^b-1)\) over the two signs, bounded by \(O((D_1/X)^2/L)\) by the same product argument as in (42). This is \(o(S_1)\) at the first cutoff (36), irrespective of h, i, lift, or actual phase size.

For prime u, \(u\asymp S>P_0\) so \(u\nmid M\). Thus \(e_+=\gcd(d,M u)\) is either \(h'=(d,M)\) or \(h'u\). If the latter occurs with \(d\le D_2\), then \(p>d\ge u\gg S\) and \(b_+=\operatorname{ord}_p(-2c)=d/(h'u)\ll D_2/S\). Again d, \(h'=(d,M)\), and \(b_+\) determine u uniquely, and the product \(\prod_{1\le b\ll D_2/S}((-2c)^b-1)\) bounds the number of actual supporting primes above a constant multiple of S by \(O((D_2/S)^2/\log S)=o(S_2)\). This proves the second cutoff (36). Both deletions are independent of the selected menu, so preserve the positive remaining fraction established by (34).

The two distinct prime families therefore satisfy simultaneous low-rank menu, ordinary-square and high-rank linked-prime-component restrictions. This does not exclude every common-Wieferich owner with arbitrary or saturated compressed drop, nor unrestricted first-hit ranks or prime heights, and does not prove fixed-shift squarefree infinitude.