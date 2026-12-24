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
## 10. Joint powerful drops plus doubled powerful drops for one sign on the same anchor

The simultaneous two-sign result of Section 8 permits an additional growing family of even linked drops for the sign optimized by the chosen anchor. In particular this extension retains both prime-constrained variants of Section 9.

Let \(\mathcal K\) satisfy the hypotheses on \(\mathcal H\) in (25) (odd, 3-free, containing 1, with weighted mass \(A_{\mathcal K}\) and counting exponent \(\nu\)). For either anchor \(s=0,1\), use the same anchor \(M\) and the same growth parameters as in Section 8, except replace the margin requirement by
\[
     G A_{\mathcal K}<\alpha<1,\qquad
     G=2e^{-\gamma_E}C_2 P_5 .                              \tag{45}
\]
For each sign, exclude all contacts in (28) with \(h\in\mathcal K\). **In addition** exclude all contacts with \(h\in 2\mathcal K\) for \(c=3\) on the \(s=0\) anchor, or for \(c=-3\) on the \(s=1\) anchor. All h are restricted to \(h\le P_0^\beta\) as before. These are simultaneous statements for the two signs on the same anchor, not separate sign-specific screens. The ordinary square screens are unchanged.

When \(s=1\) and \(G A_{\mathcal K}<\alpha^2\), both separate prime-constrained candidate families of Section 9 retain the same gain at their stated horizons, with the independent high-rank linked-drop deletions there unchanged.

To prove the extension, retain the exact anchor compression (14), taking \(h=2k,\ k\in\mathcal K\). The case \(b=1\) is excluded: for the two optimized targets \(-3,6\), the only possible \(p>3\) is \(p=5\) for the latter, with rank \(d=4\); but this cannot equal \(h=2k\). All other \(b\) are odd, 3-free and \(>P_0\). The degree formula (15) applies unchanged with this h. The local eligibility of (17) still holds, since the only change is multiplication of the even exact rank by the odd 3-free factor k. Thus i is odd or has \(v_2(i)\ge2\), and \(3\mid i\). The quadratic kernel factors are the same as in (17) because \(k\) is odd and 3-free.

For \(c=-3,s=1\), use exactly the previous normalized density \(1/2\) from b odd, and the coefficient \(P_5/4\) of (17). For \(c=3,s=0\), the odd-i part of (17) can be halved. Indeed for odd i, \(d=2kb\) with kb odd, and exactness of the order of 2 forces \((2/p)=-1\); also \(p-1=i d\equiv2\bmod4\). Hence \(p\equiv3\bmod8\). In this branch the field \(F=\mathbb Q(\zeta_{ih},2^{1/i},(-3)^{1/(ih)})\) has Kummer kernel 2, and
\[
  [F:\mathbb Q(\zeta_{ih})]=i^2 k\quad\text{is odd}.
\]
Since \(i,k\) are odd, \(\mathbb Q(\zeta_{ih})=\mathbb Q(\zeta_{ik})\) is unramified at 2, and is disjoint from \(\mathbb Q(\zeta_8)\). The latter is totally ramified at 2; equivalently, its three quadratic subfields are all ramified there. Its compositum with \(\mathbb Q(\zeta_{ih})\) has relative degree 4, and is disjoint from the odd-degree extension F over that base. Therefore adjoining \(\zeta_8\) to F gives relative degree 4. The condition \(p\equiv3\bmod8\) on split primes is given exactly by excluding splitting into both of \(F(\sqrt{-1})\), \(F(\sqrt2)\) (that is, both quadratic characters must be negative). Their intersection over F is F; inclusion-exclusion of complete-split counts gives density \(1-1/2-1/2+1/4=1/4\) relative to the split density of F, in place of the old \(1/2\). The even-i part of (17) is unchanged, so the improved normalized coefficient is
\[
           P_5\left(\frac12\cdot\frac38+\frac1{16}\right)
                         =P_5/4
\]
for \(c=3,s=0\) as well.

For all such h, adjoining the cyclotomic sieve extensions on primes \(\ell\ge5,\ell\nmid ih\) is disjoint just as in Section 8, also with the additional \(\zeta_8\) compositum (whose only new possible ramification is at 2). As in (16) and Section 8, \(\varphi(2ik)\ge\varphi(2i)\varphi(k)\) and \(f_5(ik)\le f_5(i)f_5(k)\), so the compressed band coefficient for either optimized sign's \(h=2k\) is bounded by \(G f_5(k)/(4\varphi(k))\). The combined coefficient for odd drops is \(3G A_{\mathcal K}/4\) from (26). Adding all new even drops raises the joint mass bound to at most \(G A_{\mathcal K}\). The extended menu has the same exponent \(\nu\), because doubling the elements adds at most a second copy of its counting bound. All the uniform absolute ERH remainder estimates and tail bounds of Section 8 thus apply verbatim, with the enlarged mass in the main term, as do the endpoint bounds. Section 9 depends only on these counts and the mass upper bound, so the strengthened margin \(G A_{\mathcal K}<\alpha^2\) gives precisely the stated prime-constrained variant.

For a concrete infinite menu, take \(\mathcal K\) to consist of all powerful integers coprime to 6. Then \(G A_{\mathcal K}<0.994\). Here are reproducible numerical upper bounds, stronger than those needed in Section 6: the finite products over primes at most 997 give
\[
 C_2^{(\le997)}<0.6604,\quad P_5^{(\le997)}<1.140,\quad
 A_{\mathcal K}^{(\le997)}<1.162 .
\]
These inequalities are rational comparisons, by enumerating integers \(p=2,\ldots,997\) with no divisor in \(2,\ldots,\lfloor\sqrt p\rfloor\), multiplying the factors defined in (25), (26) for the indicated primes and cross-multiplying against \(6604/10000,\ 1140/1000,\ 1162/1000\). The first product bounds the full \(C_2\) above. The logarithm of the omitted \(P_5\) tail is at most \(\sum_{m>997}(7/4)m^{-2}\le7/(4\cdot997)\). The omitted \(A_{\mathcal K}\) factors are \(1+1/((\ell-1)(\ell-2))\); their logarithmic tail is at most \(\sum_{m>997}(101/100)m^{-2}\le101/(100\cdot997)\). Together with \(e^{-\gamma_E}<0.566\) as in Section 6, these give
\[
  G A_{\mathcal K}<
        2(0.566)(0.6604)(1.140)(1.162)
        \exp\left(\frac{7/4+101/100}{997}\right)<0.994 .
\]
Thus \(\alpha=.999,\ \beta=.2,\ \tau=.15\) is one concrete choice for all variants (including \(\alpha^2>.994\)). In particular under the named ERH the same anchor now covers the full growing powerful odd 3-free menu for both signs, plus the full growing twice-powerful odd 3-free menu for its optimized sign. The additional even menu is not asserted for the other sign or for multiples of 3, nor is the generic high-rank singleton tail controlled.

## 11. Exact-index sieve: the doubled-powerful menu and independent 3-power menu simultaneously

The previous coefficients can be reduced by using a restriction intrinsic to an actual rank, rather than merely a splitting condition. This gives room for an additional growing menu of drops divisible by powers of 3 on the negative-sign \(s=1\) anchor.

Keep the hypotheses and notation of Section 10, but use \(s=1\) and set
\[
               A'_{\mathcal K}=\sum_{k\in\mathcal K}f_5(k)/k .
\]
Replace the margin (45) by
\[
                (33/32)\,G A'_{\mathcal K}<\alpha<1.        \tag{46}
\]
On a positive relative proportion of rows of the common anchor, under named ERH, the simultaneous screen of (28) now excludes for both signs all \(h\in\mathcal K\), and for the negative sign, in addition, all \(h\in2\mathcal K\) and all \(h\in3^a\mathcal K,\ a\ge1\). The full menu is restricted to \(h\le P_0^\beta\) and retains the index and rank cutoffs of (27)–(28). With \(\alpha^2\) in place of \(\alpha\) on the right side of (46), both separate prime-constrained variants of Section 9 also apply. All ordinary and independent high-rank linked-drop screens there are unchanged.

For the concrete powerful menu of Section 10 this gives all three indicated growing families simultaneously. In this case
\[
 A'_{\mathcal K}=\prod_{\ell\ge5}(1+1/(\ell(\ell-2))),
 \qquad (33/32)G A'_{\mathcal K}<0.994 .
\]
Thus the same example \(\alpha=.999,\ \beta=.2,\ \tau=.15\) works.

### Exact local index condition and its simultaneous degree factors

In an actual contact, \(2\) has exact order \(hb\) and \(p-1=ihb\). Let J run over squarefree products of primes dividing h, with the following restriction: when \(i\) is odd, J must be odd. Then \(iJ\mid ih\), and at any prime \(\ell\mid J\), 2 cannot be an \(i\ell\)-th power modulo p, since that would give order dividing \((p-1)/(i\ell)=hb/\ell\). This is in addition to the target-order, roughness and local congruence conditions.

Over \(F_0=\mathbb Q(\zeta_{ih})\) define
\[
              F_J=F(2^{1/(iJ)})
                   =F_0(2^{1/(iJ)},v_s^{1/(ih)}).
\]
The mixed Kummer calculation (15), with \(iJ\) in place of the radical exponent i but with the same target exponent ih, gives
\[
 [F_J:F_0]=\frac{(iJ)(ih)}{\kappa}.
\]
Indeed the exponent pairs are now \(u\bmod iJ,\ v\bmod ih\) and the Kummer element \(2^{(h/J)u} v_s^v\). Its possible kernel elements are again precisely the quadratic elements when their squareclasses are in the base. By the restriction on J, the parities of i and iJ are identical, so the quadratic kernel factor \(\kappa\) is unchanged from the calculation of F itself. In particular \([F_J:F]=J\).

This also works if \(F_0\) is replaced by any cyclotomic compositum used to impose the exact parity and 3-adic constraints or the rough-sieve divisibility condition. The quadratic kernel factor may change on enlarging the cyclotomic base, but it changes identically for F and for \(F_J\), because no parity of the two radical exponents changes. Their relative degree after such enlargement remains J. More explicitly, for each cyclotomic extension C in the complete-split inclusion-exclusion, \([F_J C:F C]=J\). The same reasoning applies to adjoining \(\zeta_8\) or its quadratic subfields if desired for the positive-sign optimized anchor of Section 10.

For a prescribed squarefree product \(J_0\) of eligible primes dividing h, complete-split inclusion-exclusion over \(J\mid J_0\), imposing nonsplitting of the extra power fields, therefore multiplies the previous main term (already including all parity, 3-adic and sieve-divisibility conditions) by
\[
                   \sum_{J\mid J_0}\mu(J)/J
                                  =\varphi(J_0)/J_0.        \tag{47}
\]
The identity follows because splitting completely in all fields for primes \(\ell\mid J\) is equivalent to splitting in \(F_J\): their compositum contains \(2^{1/(iJ)}\) by Bezout on the coprime product factors (and F supplies their common \(i\)-th root). Equivalently all these fields are subfields of \(F_J\), and their compositum has the full relative degree J since the individual relative degrees are the distinct primes \(\ell\). All roots of unity needed for the radical fields are in the base.

This refinement preserves the uniform error bounds of Section 8. There are at most \(2^{\omega(h)}=O_\varepsilon(h^\varepsilon)\) additional inclusion-exclusion contributions for any fixed \(\varepsilon>0\) (the implied constant depends on \(\varepsilon\) only). Their log root discriminants are \(O(\log(2ihj))\) as before: the radical exponents \(iJ\) divide ih, so all fields still lie in the full two-radical Kummer field over the enlarged cyclotomic base; its normalized discriminant obeys the same bound by the tower estimate of Section 1. Taking the fixed sieve-level parameter and the small auxiliary \(\varepsilon\) to fit the strict inequalities of (27) gives the same summable power-saving aggregate remainders. The larger-i tail is handled simply by dropping the extra exclusions, so (31) is unchanged. Enlarging the menu to \(h=3^a k\) preserves the counting exponent if \(\nu>0\), by summing \(U^\nu\sum_{a\ge1}3^{-a\nu}\). If \(\nu=0\), one may use any arbitrarily small positive exponent \(\nu'\) in (27), possible by strictness of the inequalities. Therefore the same full-band endpoint estimates and prime-constrained bounds apply.

### New coefficients

First take \(h=k\in\mathcal K\) for either sign. Apply (47) with \(J_0=\operatorname{rad}(k)\), which is odd. This multiplies the upper coefficient by \(\varphi(k)/k\), replacing the old larger-prime factor \(f_5(k)/\varphi(k)\) by \(f_5(k)/k\). The two-sign odd-drop sum consequently costs at most \((3/4)G A'_{\mathcal K}\).

For \(h=2k\), \(c=-3,s=1\), apply the same odd-prime factor and, in the even-i branch, include 2 in \(J_0\) as well. The even-i branch of (17) has normalized coefficient \(1/16\) before imposing the extra exactness, and the odd-i branch has coefficient \(3/16\). The former receives a factor \(1/2\) and the latter is unchanged (its 2-adic eligibility already imposed exact nonsquareness). Thus the full doubled-drop coefficient is at most
\[
                        (3/16+1/32) G A'_{\mathcal K}
                             =(7/32)G A'_{\mathcal K}.
\]

Finally take \(h=3^a k,\ a\ge1,\ c=-3,s=1\). Here d remains odd while \(3\mid d\), so \(p\equiv1\bmod3\), and the target 6 and base 2 with odd order imply \((3/p)=1\). As in Section 6 these force \(p\equiv1\bmod4\) and \(v_2(i)\ge3\) after excluding \(v_2(i)=2\). The Kummer quadratic kernel is 4. The exact parity/3-adic exclusions give the same additional factor \(2/3\) relative to the parity-normalized coefficient, since \(3^a\) is the exact 3-power in the rank. Thus the normalized coefficient before (47), for \(h=3^a\), is at most \((3/16)3^{-a}\) in units of G, as in the growing prime-power calculation of Section 6. Admitting the factor k adds at most \(f_5(k)/\varphi(k)\) as before. Apply (47) with \(J_0=3\operatorname{rad}(k)\); this reduces the coefficient by a factor \((2/3)\varphi(k)/k\), also when \(3\nmid i\) (the field already contains \(\zeta_{3i}\)). Summing over \(a\ge1\) gives \((1/16)G A'_{\mathcal K}\), because \(\sum_{a\ge1}3^{-a}=1/2\).

The case \(b=1\) creates no new contact for this added family: only \(p=5\) could occur from the optimized target \(6\), and its rank 4 is not divisible by 3. The total joint coefficient of all the menus is therefore at most
\[
           (3/4+7/32+1/16)G A'_{\mathcal K}
                                  =(33/32)G A'_{\mathcal K},
\]
as asserted.

For completeness, the numerical bound in (46) can be checked by the same rational finite-product procedure as in Section 10. The finite \(A'_{\mathcal K}\) product through prime 997 is less than \(1.136\), and its logarithmic tail is bounded by \(101/(100\cdot997)\). The tighter elementary Euler-constant estimate \(e^{-\gamma_E}<0.562\) follows from
\[
  \gamma_E>H_{1000}-\log 1000-1/1000
               > 7.48547-6.90776-0.001 = 0.57671 .
\]
The first inequality follows by comparing the defining harmonic sum with the logarithmic integral (the tail error is bounded by \(1/1000\)); the latter finite numerical inequalities follow by rational summation and the exponential series. The latter lower bound implies \(e^{-\gamma_E}<0.562\), again by the exponential series. We may sharpen the finite rational upper bound for \(C_2^{(\le997)}\) to \(0.6603\) by the same product comparison. Using the other finite bounds of Section 10 now gives
\[
 (33/32)G A'_{\mathcal K}<
 \frac{33}{32}\,2(0.562)(0.6603)(1.140)(1.136)
             \exp\left(\frac{7/4+101/100}{997}\right)
                  <0.994 .
\]
This proves the explicit example, and shows why exactness of the base order provides additional actual-support exclusions beyond field splitting alone. The extra 3-power menu is for the negative optimized sign only. No generic arbitrary-drop or unbounded first-hit theorem follows.

As a further example, choose one prime \(q_j\in(2^j,2^{j+1})\) for every \(j\ge12\) (Bertrand's postulate supplies these), and permit **arbitrary exponents at all these infinitely many primes**, requiring powerful exponents elsewhere as before. The counting exponent remains \(1/2\): decompose each such k uniquely into its part supported on \(Q=\{q_j\}\) times its powerful part coprime to Q, and use the convergence of \(\prod_{q\in Q}(1-q^{-1/2})^{-1}\) when summing the powerful counting bound. In \(A'_{\mathcal K}\) each unrestricted local factor grows by exactly
\[
 \frac{1+1/(q-2)}{1+1/(q(q-2))}=\frac{q}{q-1}.
\]
The total multiplier is at most \(\exp(\sum_{j\ge12}1/(q_j-1))\le\exp(2^{-11})\), since \(q_j-1\ge2^j\). Thus the combined coefficient is still \(<0.995\), and the explicit parameters above remain valid, even on the prime-constrained variants. This permits an infinite family of auxiliary primes with exponent one, not just an arbitrary fixed finite set of auxiliary primes.

## 12. Correction: the extreme-index threshold is already pointwise impossible

The earlier version of this section transferred a rank-two marker bound into an apparent superlinear rank-horizon screen for supporting primes with \(\log p\ge h d^\delta\), \(\delta>1/2\), or \(\log p\ge h\sqrt d(\log(2d))^A\), \(A>1\), where \(h=(d,M)\ge1\). Those deletion estimates are formally true, but the thresholds are asymptotically empty even without the h factor. This is **not** an additional substantive exclusion.

Indeed at any actual supporting prime for either sign, the group generated by 2 and \(-2^sc\) modulo p has size d. Taking \(m=\lceil\sqrt d\rceil\), the \((m+1)^2>d\) monomials with exponents between 0 and m have a collision, so p divides the nonzero numerator of \(2^u(-2^sc)^v-1\) for some nonzero pair \((u,v)\) with \(|u|,|v|\le m\). Multiplicative independence of 2 and 3 guarantees nonvanishing, and clearing denominators bounds its absolute value by \(\exp(O(\sqrt d))\). Thus already
\[
                              \log p\ll\sqrt d
\]
pointwise, with an absolute fixed-target constant. The same observation for the common native depth is contained in the [multibase quotient-native-depth log-budget note](multibase-quotient-native-depth-log-budget.md), which gives nonempty finer ranges when d has a large prescribed smooth component.

The substantive results of Sections 1–11 are unchanged. In particular the intermediate-index, arbitrary linked-drop, and generic high actual first-phase branches remain unresolved. The present correction avoids attributing new content to an empty extreme-index range.

## 13. Arbitrary small linked drops at low-factor-count compressed ranks

The summability requirement on the linked-drop menu can be removed for a wide but still restricted family of actual compressed ranks. The following result uses an additional roughness property of the compressed rank itself, not an assumption about the distribution of discrete logs. It applies to all actual tame contacts in the specified range.

Retain either common anchor \(n\equiv-s\bmod M\) and \(P_0=\lfloor L^\alpha\rfloor,\ M=\operatorname{lcm}(1,\ldots,P_0)^2,\ L=\log X,\ S=X/M\) from Section 8, with fixed \(0<\alpha<1\). Fix \(0<\tau<1/3\), and let \(0<\beta<1\) be a sufficiently small constant, to be chosen below. For both signs take **all** \(h=e_s=\gcd(d,n+s)\le P_0^\beta\), without any powerful, parity, smoothness or summable-menu restriction on h. Put \(b=d/h\). We consider only \(p>P_0\), since square owners at the excluded primes are already removed by the anchor. We require \(i=(p-1)/d\le d^\tau\).

For any fixed integer \(r\ge1\), all such actual contacts with
\[
                 \Omega(b)\le r,\qquad
                 d\le D=o\left(\frac{S L^2}{(\log L)^r}\right)               \tag{51}
\]
can be deleted on a relative fraction \(O_{\alpha,\tau,r}(\beta)+o(1)\) of the anchor, under the named Dedekind ERH. Here \(\Omega(b)\) counts prime factors with multiplicity. In particular these include every prime compressed rank and every semiprime compressed rank, also the balanced semiprimes.

More broadly let \(C>2\) and \(r_0\ge1\) be fixed. For every b put
\[
 t_0=\log P_0,\quad V(b)=1+\log^+\left(\frac{\log b}{t_0}\right),\quad
 R(b)=\max\{r_0,\lfloor V(b)-C\sqrt{V(b)\log V(b)}\rfloor\}.
\]
Then the same deletion conclusion, with coefficient \(O_{\alpha,\tau,C,r_0}(\beta)\), holds for
\[
               \Omega(b)\le R(b),\qquad
               d\le D=o\bigl(S L(\log L)^{C^2/2-1}\bigr).                  \tag{52}
\]
The allowed number of rank factors here grows to infinity when \(\log b/\log P_0\to\infty\); the restriction is a lower tail below the rough-rank logarithmic factor-count scale.

Both statements hold also on **each separate prime-constrained anchor family of Section 9** (thus \(s=1\)), with \(S_j\) in place of S in the horizon D; the relative loss remains \(O(\beta)+o(1)\). All ordinary square screens and the high-rank linked-prime deletions of the preceding sections can be imposed simultaneously. In particular combine Section 11's explicit example \(\alpha=.999\), polynomial index cap \(\tau=.15\), large menu cap \(\beta_{\rm old}=.2\), and a separate sufficiently small \(\beta\le\beta_{\rm old}\) for (51)–(52): the previous positive margin is retained by taking \(\beta\) sufficiently small, since the constants of the new loss bound are independent of \(\beta\) in a fixed small positive range. The new horizons improve on \(S L\log P_0\) (or the earlier prime-constrained rank horizon) for these additional arbitrary-drop families. They do not cover all compressed ranks.

### 1. A second compressed-rank decomposition

As before \(h=e_s\le P_0^\beta\) and \(M\mid n+s\) imply \((d,M)=h\), \((b,M)=1\), since every prime power in h is strictly unsaturated in the squared anchor. In particular all prime factors of b exceed \(P_0\). The case \(b=1\) would imply \(p\mid-2^sc-1\), hence a fixed small prime, impossible for \(p>P_0\) eventually. Thus \(b>P_0\).

Use dyadic bands \(B<b\le2B\) with \(B\ge P_0/2\), and let \(t=\log B\), \(u=\max(1,t/t_0)\). Fix a number \(0<\lambda<1/2\), for example \(\lambda=1/10\). For (51), let \(R=r\) throughout. For (52), in each band let \(R\) be the maximum of \(R(b)\) on that band, so \(R\ge1\), \(R\ll_{C,r_0}1+\log u\), and as \(u\to\infty\)
\[
 R\le V-C\sqrt{V\log V}+O(1),\qquad V=1+\log u .
\]
The additive \(O(1)\) covers integer rounding and \(b\le2B\); indeed the change in \(\log^+(\log b/t_0)\) over a band is \(O(1/t)\), and the displayed square-root expression has bounded derivative for large V.

For every allowed b write \(b=mq\) with m comprising exactly the full prime powers of b whose prime bases are at most \(B^{\lambda/R}\). Then
\[
              m\le B^\lambda,\qquad \Omega(m)\le R-1,\qquad
              q>1,\quad P^-(q)>B^{\lambda/R}.                              \tag{53}
\]
Indeed \(\Omega(b)\le R\) gives \(m\le (B^{\lambda/R})^R=B^\lambda<B<b\), so q is nontrivial and uses at least one prime factor. Importantly, q need not be prime. This avoids any restriction to a large dominant prime in the rank; balanced semiprime ranks are treated in exactly the same way. The integer m is also \(P_0\)-rough. Even without using its precise selection rule, its small size in (53) makes the aggregate field remainder controllable.

### 2. Mixed-field sieve with an enlarged cyclotomic base

For clarity put \(H_0=P_0^\beta\) in the remainder of the proof. In a rank band first restrict \(i\le(\log(2d))^A\ll(\log B)^A\), with fixed large \(A\ge3\). Fix h,i,m in this range. A supporting p at the specified actual contact has \(p-1=ihm q\), and it splits completely in
\[
 F_{i,h,m}=\mathbb Q(\zeta_{ihm},\,2^{1/i},\,(-2^s c)^{1/(ih)}).
\]
The exact target order is b because \(2^{n+s}=-2^sc\bmod p\). The Kummer-degree calculation of (15) applies over the enlarged cyclotomic base: the pair of exponents modulo i and ih has at most four kernel elements (the only possible nonzero ones are quadratic). Thus
\[
 [F_{i,h,m}:\mathbb Q]\ge i^2h\,\varphi(ihm)/4.
\]
There is no need to determine which quadratic kernels occur, since h is unrestricted.

Let \(j\) be squarefree and supported on primes \(\ell\ge5\) not dividing ihm. The condition \(j\mid q\) adds complete splitting in \(\mathbb Q(\zeta_j)\), which is disjoint from \(F_{i,h,m}\) because the latter is unramified outside primes of \(6ihm\). The degree is therefore multiplied by \(\varphi(j)\). As in Section 8 all relevant log root discriminants are \(O(\log(2ihmj))\). The prime interval is \(ihB+1<p\le2ihB+1\), so the named ERH complete-splitting estimate has absolute error \(O(\sqrt{ihB}(\log B)^K)\) uniformly over the fields used below, for a fixed \(K\) (h is at most a fixed small power of B, i polylogarithmic, m and j polynomial).

Choose a fixed \(\eta>0\) such that \(\lambda+\eta+3\beta/2<1/2\), possible with a fixed choice of \(\eta\) for all sufficiently small \(\beta>0\). Use the dimension-one upper Rosser sieve of Sections 2 and 8, with level \(B^\eta\), sieving q to threshold
\[
           z=B^{\min(\eta/(2s_0),\,\lambda/(2R))}
\]
for a sufficiently large fixed \(s_0\). By (53) q has no prime divisors there. The local sieve weight is \(1/(\ell-1)\) for the included primes, zero for the omitted ones. The same Mertens comparison with omitted-prime factor \(f_5(ihm)\) gives an upper main count
\[
 \ll \frac{B f_5(ihm)}{i\varphi(ihm)\log B\,\log z}
 \ll \frac{B R}{(\log B)^2}
             \frac{f_5(i)}{i\varphi(i)}
             \frac{f_5(h)}{\varphi(h)}
             \frac{f_5(m)}{\varphi(m)}.                                  \tag{54}
\]
Here \(\log z\gg_{\eta,s_0,\lambda}t/R\); the linear-sieve coefficient is bounded since the sieve parameter is at least \(2s_0\). The dimension hypothesis follows uniformly by comparison with the full prime sieve product, since deleting primes lowers every upper Euler-product bound. We used \(\varphi(ihm)\ge\varphi(i)\varphi(h)\varphi(m)\) and submultiplicativity of \(f_5\).

For the total absolute error, sum over \(j\le B^\eta\), \(m\le B^\lambda\), polylog i, and \(h\le H_0\). Since \(\sum_{h\le H_0}\sqrt h\ll H_0^{3/2}\), this costs
\[
 O(B^{1/2+\lambda+\eta}H_0^{3/2}(\log B)^{K'})
       =O(B^{1-\xi}(\log B)^{K'})
                                                                            \tag{55}
\]
for some fixed \(\xi>0\), taking \(\beta\) sufficiently small. Use \(H_0\le(2B)^\beta\) here. The estimates are uniform in all bands, signs, and \(0<\beta\le\beta_*\) with \(\beta_*\) chosen strictly inside the error margin.

### 3. Harmonic summation over unrestricted h and the short component

The arithmetic function \(W(k)=k f_5(k)/\varphi(k)\) has bounded mean. Indeed it is the product over its prime factors of \(\ell/(\ell-2)\) for \(\ell\ge5\), and \(\ell/(\ell-1)\) for \(\ell=2,3\); expanding \(W\) into a squarefree divisor sum, the resulting coefficients at a single prime are \(O(1/\ell)\). Summing by divisors gives \(\sum_{k\le Y}W(k)\ll Y\) since the coefficient divided by the divisor has a convergent Euler product. Therefore
\[
 \sum_{h\le H_0}\frac{f_5(h)}{\varphi(h)}
             \ll\log(2H_0),\qquad
 \sum_{i\ge1}\frac{f_5(i)}{i\varphi(i)}\ll1.                               \tag{56}
\]

For (51), by \(P_0\)-roughness and \(\Omega(m)\le r-1\), its weight \(f_5(m)/\varphi(m)\ll_r1/m\). Mertens gives
\[
 \sum_{\substack{m\le B^\lambda\\m\ P_0\text{-rough}\\\Omega(m)\le r-1}}
              \frac{f_5(m)}{\varphi(m)}
     \ll_r (1+\log u)^{r-1}.                                               \tag{57}
\]
Indeed sum over ordered lists of at most \(r-1\) prime factors using
\(\sum_{P_0<\ell\le B^\lambda}1/\ell\le \log u+O(1)\), with the empty sum understood when \(B^\lambda<P_0\). This also handles repeated prime factors.

Sum (54) over h,i,m, then (55). The total main **count** of possible primes for both signs in this band is
\[
              O_r\left(\frac{B\log(2H_0)}{t^2}
                                     (1+\log u)^{r-1}\right).              \tag{58}
\]
Each such candidate has at most the recurrence weight \(1/b\ll1/B\). Thus the sum of main weights over all dyadic bands from \(P_0/2\), even extended to infinity, is
\[
 \ll_r\frac{\log(2H_0)}{t_0}
                      \int_1^\infty\frac{(1+\log u)^{r-1}}{u^2}\,du
                    =O_r(\beta)+o(1),                                    \tag{59}
\]
with the other fixed constants in (54) understood. This is just the integral comparison for the mesh \(\log2\) in t; the initial interval \(B\in[P_0/2,P_0]\) contributes \(O(\log(2H_0)/t_0^2)\). The integrand is integrable, eventually decreasing, and has a bounded finite initial interval. The total normalized errors (55) are \(o(1)\) by geometric summation.

For (52) replace (57) by a lower-tail generating-function bound. For \(0<z_0\le1\),
\[
 \sum_{\substack{m\le B^\lambda\\m\ P_0\text{-rough}\\\Omega(m)\le R}}
                \frac{f_5(m)}{\varphi(m)}
 \le z_0^{-R}\prod_{P_0<\ell\le B^\lambda}
       \left(1+\frac{\ell}{\ell-2}
                  \frac{z_0/\ell}{1-z_0/\ell}\right)
 \ll z_0^{-R}\exp(z_0 V).                                                  \tag{60}
\]
Indeed the local formula for a positive prime-power exponent a has weight
\(f_5(\ell^a)/\varphi(\ell^a)=(\ell/(\ell-2))\ell^{-a}\). The log Euler factor is \(z_0/\ell+O(\ell^{-2})\), uniformly in \(0<z_0\le1\); Mertens' difference estimate used in (57) again applies, and the bounded additive constant is harmless. For large V choose \(z_0=R/V\in(0,1)\), so
\[
 \log(z_0^{-R}e^{z_0 V})
   = V-V(1-R/V+(R/V)\log(R/V))
   \le V-\frac{(V-R)^2}{2V}
   \le V-\frac{C^2}{2}\log V+O(1).
\]
The middle inequality follows from \(1-x+x\log x\ge(1-x)^2/2\) for \(0<x\le1\), by two derivatives or integration; rounding changes the last bound by \(O(1)\), since \(V-R\ge C\sqrt{V\log V}-O(1)\). For bounded V take \(z_0=1\) and enlarge the fixed constant. Hence the harmonic m sum is \(O_{C,r_0}(u V^{-C^2/2})\), since \(e^V=e u\).

The factor \(R\) in (54) is now \(O_{C,r_0}(V)\). Summing h,i,m gives the band main count
\[
           O_{C,r_0}\left(\frac{B\log(2H_0)}{t\,t_0}
                                         V^{1-C^2/2}\right).              \tag{61}
\]
The weighted sum over dyadic bands is
\[
 O_{C,r_0}\left(\frac{\log(2H_0)}{t_0}
          \int_1^\infty \frac{(1+\log u)^{1-C^2/2}}{u}\,du\right)
                       =O_{C,r_0}(\beta)+o(1),                            \tag{62}
\]
since \(C^2/2>2\). Again the power-saving errors sum to \(o(1)\). This is why a moderate-deviation deficit below the factor-count scale is enough, despite admitting a growing number of factors.

### 4. Larger polynomial indices and actual endpoint counts

For \(i>(\log(2d))^A\) through \(i\le d^\tau\), drop the short-component condition altogether and use splitting in the original mixed field (15), uniformly for all \(h\le H_0\). The upper band count summed over h,i has main term
\[
 O(B\log(2H_0)/t^{A+1})
\]
by \(\sum_{i>t^A}1/(i\varphi(i))\ll t^{-A}\) and the bound \(\sum_{h\le H_0}1/\varphi(h)\ll\log(2H_0)\). The total error is precisely the estimate (31) with \(\nu=1\), namely \(O(B^\rho(\log B)^K)\) for
\[
      \rho=1/2+3\beta/2+(3\tau/2)(1+\beta)<1 .
\]
The strict inequality holds for \(\tau<1/3\) and sufficiently small \(\beta\). These normalized harmonic sums from \(t_0\) to infinity are \(o(1)\), since \(A\ge3\) and \(\log(2H_0)=O(t_0)\).

For the endpoint estimates suppose first \(D\le X^{1/2}\). Every candidate prime in these menus has \(p\le (h b)^{1+\tau}+1\le D^{1+\tau}+1\), so their number is \(o(S)\), and indeed \(o(S_j)\) on each prime variant. Otherwise the bands \(b<\sqrt D\) have \(p\ll X^{(1+\tau)/2+o(1)}\), since all displayed D are at most \(X^{1+o(1)}\) and h is polylogarithmic. These likewise cost \(o(S)\) or \(o(S_j)\). For \(b\ge\sqrt D\) we have \(t\asymp L\), \(u\asymp L/\log P_0\), \(V\asymp\log L\), and \(\log(2H_0)=O(\log L)\). Summing (58) through D gives at most
\[
                        O(D(\log L)^r/L^2).
\]
Summing (61) instead gives \(O(D/[L(\log L)^{C^2/2-1}])\). In both cases geometric summation of (55), the large-index main term and the error with exponent \(\rho<1\) gives a smaller contribution or \(o(S)\) (respectively \(o(S_j)\)), because \(A\ge3\) and \(D\le X^{1+o(1)}\). The prescribed little-oh horizons make these endpoint main bounds \(o(S)\) or \(o(S_j)\). For the integer anchor, the true tame phase costs \(\le S/b+1\) rows because \((d,M)=h\). Thus (59) or (62), plus the endpoint bound, proves the stated relative loss of actual contacts.

### 5. Prime-constrained transfer

Use \(s=1\) and either separate candidate family (33). The anchor compression makes the phase modulo b for the core, and modulo \(Mb\) for the exponent, with \((b,M)=1\). For \(b\le X^\epsilon\), choose any small fixed \(\epsilon>0\) with \(\epsilon(1+\tau)<1/2\). As in Section 9, the number of primes supporting such ranks is at most \(X^{\epsilon(1+\tau)+o(1)}\), and Dirichlet GRH in each of their residue classes costs total error \(o(S_j)\). Reduced classes have main \(S_j/\varphi(b)\), nonreduced classes at most one prime (already negligible). The bound \(b/\varphi(b)\le1/\alpha+o(1)\) of (37) holds also for \(b\le X^{1+o(1)}\) in the present horizons by the same proof. Hence the normalized low-rank main loss is \(O_{\alpha,\tau,r}(\beta)+o(1)\) or \(O_{\alpha,\tau,C,r_0}(\beta)+o(1)\).

For \(X^\epsilon<b\le S/2\), Brun--Titchmarsh gives the normalized phase bound \(O(L/(\varphi(b)\log(S/b)))\) on each reduced class. Use \(t\asymp L\) throughout this high range, and the respective main band bounds (58) and (61). Group by dyads \(S/2^{j+1}<b\le S/2^j\), \(j\ge1\) (the previous geometric estimates apply with the same constants to these bands), obtaining a log-distance denominator \(\gg j\). The aggregate normalized high-range main loss is at most
\[
 O_r\left(\frac{(\log L)^r}{L}\sum_{j\le O(L)}1/j\right)=o(1),
 \qquad\text{or}\qquad
 O_{C,r_0}\left((\log L)^{1-C^2/2}\sum_{j\le O(L)}1/j\right)=o(1),
\]
respectively. The latter holds by \(C>2\). The power-saving errors in (55) and (31), and the large-index main \(O(B\log(2H_0)/t^{A+1})\), contribute \(o(1)\) to the same normalized sum. Nonreduced classes cost at most one per candidate prime. When \(b>S/2\), each phase costs at most three rows even before the primality condition; both are covered by the endpoint count. This establishes the independent prime-anchor assertions.

Thus the genuinely additional arbitrary-drop branch can be made as cheap in relative row density as desired, while extending to a much larger rank horizon in its specified compressed-rank families. The bounded-factor and lower-factor-tail restrictions are on b, not on the residual index i; the latter has a full polynomial menu up to the stated \(\tau\). The large first phases in these families are controlled by the endpoint counts rather than by assuming equidistribution. The generic compressed-rank factor counts, arbitrary high indices and unrestricted ranks remain outside this theorem.

## 14. Adaptive small-factor cutoffs and a sharper lower-factor-tail boundary

There is a way to remove the factor \(R\) in (54) when the allowed factor count R grows. The arbitrary-h sieve of Section 13 therefore holds for an enlarged factor-count family, with a stronger endpoint. All parameters and the uniform polynomial-index bound of Section 13 are retained, taking \(\beta\) sufficiently small. In particular the two signs share the same anchor, and the two prime-constrained anchor variants are still separate.

Write \(t_0=\log P_0\), \(V(b)=1+\log^+(\log b/t_0)\), as above. For any fixed \(C>\sqrt2\) (instead of \(C>2\)), take
\[
 R(b)=\max\{r_0,\lfloor V(b)-C\sqrt{V(b)\log V(b)}\rfloor\}.
\]
Then the \(O(\beta)+o(1)\) relative deletion of actual contacts with all \(h=e_s\le P_0^\beta\), \(p>P_0\), \(i\le d^\tau\), \(\Omega(b)\le R(b)\) holds through the enlarged rank horizon
\[
                       d\le D=o\bigl(S L(\log L)^{C^2/2}\bigr).           \tag{63}
\]
As in Section 13, replace S by \(S_j\) for either separate prime anchor. No summable h-menu assumption is needed.

One can go closer to the factor-count boundary. For fixed \(\Lambda>1/2\), define for large V
\[
 R_\Lambda(V)=\max\left\{r_0,\left\lfloor V-
                  \sqrt{2V\log V+2\Lambda V\log\log V}\right\rfloor\right\}.
\]
For bounded V where the expression is not defined, set the threshold to \(r_0\); any fixed cutoff for this convention is harmless. Then for \(\Omega(b)\le R_\Lambda(V(b))\) the analogous deletion holds through
\[
                     d\le D=o\!\left(S L\log L
                                    (\log\log L)^{\Lambda+1/2}\right),    \tag{64}
\]
and again with \(S_j\) for the prime variants. Both (63)–(64) are substantive lower-tail expansions rather than statements for typical or unrestricted factor counts.

### 1. Adaptive cutoff

Use the dyadic bands of Section 13, \(t=\log B,\ u=\max(1,t/t_0), V=1+\log u\). Let R be the maximum allowed \(\Omega(b)\) on the band, so for large V its upper bound is the displayed expression in V up to \(O(1)\) rounding and band variation, and \(R=O(V)\).

Choose \(0<\lambda<1/2\), \(\eta>0\) satisfying the strict error constraint \(\lambda+\eta+3\beta/2<1/2\) as before (uniform for all sufficiently small \(\beta\)). Fix a sufficiently small \(\epsilon>0\) with \(\epsilon<\lambda/2\) and \(\epsilon\le\eta/(2s_0)\), where \(s_0\) is a fixed upper-sieve parameter as in §13. Set
\[
                            y_j=B^{\epsilon 2^{-j}},\quad j=0,1,\ldots .
\]
For an allowed b let \(m_j\) be the product of its full prime powers with prime base at most \(y_j\), and take the first \(j\ge0\) for which \(m_j\le B^\lambda\). Such j exists, because once \(y_j<P_0\) the component is 1. There are \(O(1+\log(2t))\) possible j uniformly in the dyadic band, since after this many cutoffs \(y_j<P_0\). In every case \(\log y_j\to\infty\) uniformly: when \(j\ge1\) we had \(y_{j-1}>P_0\), so \(y_j>\sqrt{P_0}\); and when j=0 use \(t\ge t_0-O(1)\).

If j=0 choose \(m=m_0\). If \(j\ge1\), start from \(m_j\) and greedily append individual prime factors (with multiplicity) from \(m_{j-1}/m_j\), stopping just before the next would exceed \(B^\lambda\). Since \(m_{j-1}>B^\lambda\) by minimality of j, this gives a divisor m satisfying
\[
             B^\lambda/y_{j-1}<m\le B^\lambda,\qquad
             P^+(m)\le y_{j-1},\qquad
             q=b/m \text{ is }y_j\text{-rough}.                           \tag{65}
\]
In particular \(m>B^{\lambda/2}\) for \(j\ge1\), by the choice of \(\epsilon\). For j=0 the same roughness of q holds but no lower bound on m or smoothness beyond \(P^+(m)\le y_0\) is needed. All m are \(P_0\)-rough with \(\Omega(m)\le R\); q is nontrivial because \(m\le B^\lambda<b\).

For each j use exactly the enlarged-field sieve (54) with q sifted up to \(z=y_j\), instead of the former threshold involving \(R\). The sieve parameter \(\eta t/\log y_j\ge2s_0\) uniformly. The same absolute GRH errors (55) stand, with an additional factor \(O(1+\log(2t))\) for the possible values of j, absorbed into the log power. The upper main count per h,i,m,j is now
\[
                O\left(\frac{B2^j}{t^2}
                   \frac{f_5(i)}{i\varphi(i)}
                   \frac{f_5(h)}{\varphi(h)}
                   \frac{f_5(m)}{\varphi(m)}\right).                     \tag{66}
\]
The point of (65) is that large j entails a large m formed from very small prime factors. A separate smooth-component log-size tilt compensates the apparent \(2^j\) loss.

### 2. Coefficientwise Poisson estimate with a log-size tilt

For j≥1, put \(y=y_{j-1}>P_0\). By (65), Rankin's elementary inequality on \(m^{1/\log y}\) gives an extra factor
\[
 \exp\left(-\frac{\lambda t}{2\log y}\right)
                   =\exp(-c_0 2^j),\qquad c_0=\lambda/(4\epsilon)>0,     \tag{67}
\]
in the harmonic sum over m, if we multiply the weight of each m by \(m^{1/\log y}\) and then discard the lower bound \(m>B^{\lambda/2}\). The condition \(P^+(m)\le y\) is retained. The resulting local weight at a prime \(\ell>P_0\) for exponent \(a\ge1\) is
\[
             \frac{\ell}{\ell-2}\left(\ell^{1/\log y}/\ell\right)^a .
\]
For j=0 use \(y=y_0\) and tilt exponent zero, without (67).

In both cases consider the nonnegative generating series in a formal variable w marking \(\Omega(m)\), using all primes in \((P_0,y]\) and all nonnegative exponent choices, also dropping the upper bound on m. Coefficientwise each local series is bounded by
\[
                     (1-a_\ell w)^{-1},\qquad
      a_\ell=\frac{\ell}{\ell-2}\,\ell^{v}/\ell ,
\]
where \(v=1/\log y\) or zero as appropriate. This follows because \((\ell/(\ell-2))^a\ge\ell/(\ell-2)\) when \(a\ge1\). Uniformly \(a_\ell=O(1/\ell)\) for \(\ell\le y\), and for all large \(P_0\) they are less than \(1/2\). The finite product of these geometric series factors as
\[
         \prod_{\ell}(1-a_\ell w)^{-1}=\exp(W'w)\,G(w),
 \qquad W'=\sum_\ell a_\ell,\qquad
 G(w)=\exp\left(\sum_{k\ge2}\sum_\ell a_\ell^k w^k/k\right).
\]
All coefficients are nonnegative and \(G(1)\ll1\) uniformly because \(\sum a_\ell^2\ll1\). Moreover
\[
 W'\le \log u+O(1)\le V+K
\]
for a fixed K. In the tilted case this uses the bound
\[
 \sum_{\ell\le y}\frac{\ell^{1/\log y}-1}{\ell}
 \le \frac{\mathrm e}{\log y}\sum_{\ell\le y}\frac{\log\ell}{\ell}
 =O(1),
\]
from \(\mathrm e^x-1\le\mathrm e x\) on \(0\le x\le1\) and the standard Chebyshev prime sum. The extra factors \(\ell/(\ell-2)\) cost only a bounded \(\sum O(\ell^{-2})\), and the untilted prime-reciprocal sum is bounded by \(\log u+O(1)\) by Mertens. If \(y\le P_0\) there is no prime sum, and the inequality remains valid; only j=0 can occur with this property.

Put \(\bar V=V+K\) with K chosen sufficiently large and positive. The cumulative generating coefficient through exponent count R is bounded by
\[
                         O\left(\sum_{k=0}^R\frac{\bar V^k}{k!}\right).
                                                                            \tag{68}
\]
Indeed convolve the coefficients of \(G\) with those of the exponential series; their total mass is \(G(1)\), and the shifted partial exponential sums are bounded by the unshifted one. This also proves the uniform estimate when the upper prime-size range happens to be empty.

For \(R\le V-C\sqrt{V\log V}+O(1)\), the elementary Chernoff bound on (68) gives \(O(u V^{-C^2/2})\); for bounded V enlarge the constant, and for large V take \(z=R/\bar V<1\), use \(z^{-R}\exp(\bar V z)\), and the quadratic entropy lower bound exactly as in (60). The fixed additive change \(K\) in V shifts the logarithmic estimate by at most \(O(1)\).

For the stronger threshold \(R_\Lambda(V)\), use additionally the elementary geometric-tail and Stirling inequalities for \(0<R<\bar V\):
\[
 \sum_{k\le R}\frac{\bar V^k}{k!}
 \le \frac{\bar V^R}{R!}\frac{1}{1-R/\bar V}
 \ll \frac{\exp(\bar V-(\bar V-R)^2/(2\bar V))}
             {\sqrt R(1-R/\bar V)} .
\]
For large V in this case, \(R\asymp V\) and \(\bar V-R\gg\sqrt{V\log V}\), so the extra factor is \(O((\log V)^{-1/2})\). The quadratic entropy deficit is at least \(\log V+\Lambda\log\log V-O(1)\) by the definition of the threshold (including harmless rounding and K). Thus (68) is
\[
                           O_\Lambda\!\left(
                        \frac{u}{V(\log V)^{\Lambda+1/2}}\right).          \tag{69}
\]
For bounded V use \(O_\Lambda(1)\); in all integrals below interpret the logarithmic denominator as \(1+\log V\). This changes only a fixed factor in the large-V estimate.

Finally use (67) in the harmonic sum when \(j\ge1\). In (66) the sum over all j costs only the absolute factor
\[
                          1+\sum_{j\ge1}2^j e^{-c_0 2^j}<\infty.
\]
Unlike (54), there is now no multiplicative factor R in the resulting main count. Equations (56) and (68)–(69) prove the band main bounds
\[
 O\left(\frac{B\log(2H_0)}{t t_0}V^{-C^2/2}\right)
 \quad\text{or}\quad
 O\left(\frac{B\log(2H_0)}{t t_0}
                   V^{-1}(1+\log V)^{-\Lambda-1/2}\right),               \tag{70}
\]
in the respective variants.

### 3. Transfer

The normalized harmonic sums of (70) over bands are \(O(\log(2H_0)/t_0)=O(\beta)+o(1)\), because changing variables from t to \(u=t/t_0\) and then \(V=1+\log u\) leaves the integrable functions \(V^{-C^2/2}\) or \(V^{-1}(1+\log V)^{-\Lambda-1/2}\). The respective strict conditions are exactly \(C>\sqrt2\) and \(\Lambda>1/2\). The power-saving absolute errors, including the additional log factor from the cutoffs, are still negligible. The high-index part \(i>(\log(2d))^A\) is unchanged from Section 13 and costs \(o(1)\) in the normalized harmonic sum.

For endpoints through D, all low-rank bands cost \(X^{(1+\tau)/2+o(1)}=o(S)\) or \(o(S_j)\), as before. Above \(\sqrt D\) the main (70) sums to
\(O(D/[L(\log L)^{C^2/2}])\) or \(O(D/[L\log L(\log\log L)^{\Lambda+1/2}])\), using \(V\asymp\log L\). The remainder and large-index estimates are smaller or \(o(S)\), respectively \(o(S_j)\), by the same strict polynomial margins of Section 13. Thus (63)–(64) follow for the integer anchor.

On each prime-constrained anchor the small-b Dirichlet-GRH transfer of Section 13 gives the same \(O(\beta)+o(1)\) normalized loss. On \(X^\epsilon<b\le S/2\) (here \(\epsilon\) may be taken as any sufficiently small fixed exponent for the prime AP error), apply the identical high-range Brun--Titchmarsh harmonic-denominator argument; (70) now gives normalized total losses \(O((\log L)^{1-C^2/2})\) or \(O((\log\log L)^{-\Lambda-1/2})\), both \(o(1)\). Larger b and nonreduced classes are supplied by the endpoint count. As before \(\beta\) can be chosen sufficiently small to preserve the previous positive margin, all ordinary screens, and the linked-prime high-rank screens. The improved bounds arise from choosing a suitable compressed-rank decomposition with a quantitative penalty for the very small sieve threshold; they still do not assert an unrestricted actual singleton-square exclusion.

## 15. Arbitrary prime powers and a complementary large smooth-component branch

The adaptive decomposition of Section 14 has two useful additional consequences. The first removes all restrictions on the exponents of the prime factors being counted. The second removes the factor-count restriction altogether when the compressed rank has a large component made of sufficiently small primes. Both retain arbitrary \(h=e_s\le P_0^\beta\), polynomial \(i\le d^\tau\) for \(\tau<1/3\), and the \(O(\beta)+o(1)\) loss on the same anchor and its two separate prime-constrained variants, under the named ERH. As before take sufficiently small \(\beta\) to combine with earlier positive margins.

### 1. Distinct small prime factors instead of factors with multiplicity

The conclusions (63)–(64) hold when \(\Omega(b)\) is replaced by \(\omega(b)\), the number of **distinct** prime factors of b. In fact it suffices to bound the number of distinct primes in the full component of b supported on primes \(\le y_0=B^\epsilon\), where \(B<b\le2B\) is its dyadic band and \(\epsilon>0\) is the fixed small sieve parameter of Section 14. The rest of b is unrestricted. The thresholds are the same \(R(b)\), respectively \(R_\Lambda(V(b))\).

Indeed the adaptive cutoff and greedy augmentation in Section 14 do not rely on any factor-count bound: the cutoffs terminate when they fall below \(P_0\). All selected m are divisors of the full \(y_0\)-smooth component of b. Now mark a positive prime-power exponent by a **single** variable w, irrespective of the size of that exponent. In the tilted harmonic sum of Section 14 put \(r_\ell=\ell^{v}/\ell\) with \(v=1/\log y\) or zero as appropriate, and \(c_\ell=\ell/(\ell-2)\). The exact local generating series marking \(\omega(m)\) is
\[
                   1+w\,\frac{c_\ell r_\ell}{1-r_\ell}.
\]
It is coefficientwise bounded by \(\exp(w\,c_\ell r_\ell/(1-r_\ell))\). Thus the entire product is coefficientwise dominated by \(\exp(w W'')\) where
\[
                   W''=\sum_\ell c_\ell r_\ell/(1-r_\ell)
                                  \le\log u+O(1).
\]
The latter bound holds just as for \(W'\) of Section 14, since the added denominator changes the sum by \(O(\sum\ell^{-2})\), using \(r_\ell\ll1/\ell\) uniformly. Consequently the exact same partial-exponential sum (68), its Chernoff and Stirling bounds, and the adaptive log-size penalty (67) all apply, even when m has arbitrarily large prime exponents. The endpoints and prime transfers are unchanged.

For a fixed bound \(r\) on the number of these distinct small-prime factors the same argument instead bounds their harmonic sum by \(O_r((1+\log u)^r)\). This gives the relative loss \(O_r(\beta)+o(1)\) through \(D=o(S L^2/(\log L)^{r+1})\), and the corresponding \(S_j\) horizon. The exponent \(r+1\) is a conservative bound, because the selected m may share a partially selected prime factor with the remaining q; unlike (51), \(\omega(m)\) need not be at most \(r-1\).

### 2. Large small-prime component with no factor-count restriction

Use the fixed \(\lambda,\epsilon\) of Section 14, with \(0<\lambda<1/2\), and put \(c_0=\lambda/(4\epsilon)\). Fix any \(\Delta>1\). In a dyadic band \(B<b\le2B\), \(V=1+\log^+(\log B/\log P_0)\), require that the product of all the full prime powers in b at primes
\[
                    \ell\le B^{\lambda/(8\Delta\log(2V))}
\]
exceed \(B^\lambda\). Impose **no** condition on \(\Omega(b)\) or \(\omega(b)\) and no further restriction on prime factors of b. All such actual contacts can be deleted with relative loss \(O_\Delta(\beta)+o(1)\) through
\[
                         d\le D=o(S L(\log L)^\Delta),                   \tag{71}
\]
with \(S_j\) replacing S on the prime-constrained variants.

For large V define
\[
        J=\left\lceil\log_2\left((2\Delta/c_0)\log(2V)\right)\right\rceil .
\]
Here \(\log_2\) in the definition of J denotes logarithm to base 2, not iteration. For sufficiently large V it is a positive integer. The adaptive cutoff \(y_{J-1}=B^{\epsilon 2^{-(J-1)}}\) from Section 14 is at least \(B^{\lambda/(8\Delta\log(2V))}\), by \(2^{J-1}<(2\Delta/c_0)\log(2V)\). The large-component hypothesis therefore forces \(m_{J-1}>B^\lambda\), so the actual selected j satisfies \(j\ge J\). Apply the Rankin penalty (67), but now sum the harmonic m weights with **no** factor-count cutoff. This is just the full tilted Euler product at w=1; its logarithm is bounded by \(W'+O(1)\le\log u+O(1)\), so it is \(O(u)\) uniformly. Hence the sum of the adaptive costs (66) over eligible j carries the extra factor
\[
             \sum_{j\ge J}2^j e^{-c_0 2^j}
                    \ll \exp(-c_0 2^J/2)\ll V^{-\Delta}.
\]
This follows by summing the rapidly decreasing geometric-exponential tail (with a fixed constant for the finitely many small indices). For bounded V take all j and the same full harmonic Euler product: the cost is \(O(u)\), which is also \(O_\Delta(u V^{-\Delta})\) on that bounded range.

Summing (66) over unrestricted h and the polylog index range as in (56) now gives the band main count
\[
                       O_\Delta\left(\frac{B\log(2H_0)}{t t_0}
                                                       V^{-\Delta}\right).
\]
The uniform absolute error estimate is unchanged, including the harmless extra logarithmic factor for the cutoffs. The normalized harmonic sum is \(O(\beta)+o(1)\) because \(\int_1^\infty V^{-\Delta}\,dV\) converges. The larger polynomial-i tail is unchanged. Summing the high-rank endpoint bands through D gives \(O(D/[L(\log L)^\Delta])\), and the same previous low-rank count and power-saving absolute errors apply. The prime-anchor high-period Brun--Titchmarsh transfer costs normalized \(O((\log L)^{1-\Delta})=o(1)\); all other prime recurrence and endpoint arguments are identical to Sections 13–14. This proves (71).

In this complementary branch, the smoothness threshold on the large compressed-rank component is a subpower of b with logarithmic exponent of order \(1/\log(2V)\), not a fixed power of \(\log b\). Thus the branch is not confined to extremely small prime factors. It is a genuine additional sieve that does not rely on a lower-tail factor-count hypothesis. Neither it nor the distinct-factor variant makes an assertion about the remaining unrestricted ranks or arbitrary indices.

## 16. Selected-divisor power-gap and logarithmic-boundary first-phase screens

This section transfers partial residual-index splitting estimates to actual tame phases (including common-Wieferich square owners) and true ordinary lifted phases, with superlinear rank or period horizons. It is independent of the compressed-rank factor-count conditions of Sections 13–15. In particular it addresses a nonempty range of intermediate indices beyond the earlier polynomial cutoff \(i\le d^{1/3-\varepsilon}\). The field estimates used below are the previous mixed-Kummer and smoothed ERH estimates; the additional point is the actual rank/phase transfer, including a logarithmic-boundary case with a nearly balanced index factorization.

Throughout put \(L=\log X\), \(d=\operatorname{ord}_p(2)\), \(i=(p-1)/d\). Write \(C=3\) or \(-3\) for the fixed signed shift (the lower-case c below is an index-scale exponent). A support prime for either of \(2^n\pm3\) is necessarily supporting for the pair of positive bases \(2,9\). Indeed \(9\in\langle2\bmod p\rangle\) at every actual first-power contact. All the prime counts below may be made for this larger supporting class, once per distinct p, and at most twice for the two possible sign phases. We assume the named Dedekind ERH for the Kummer fields described below and their cyclotomic subfields. For ordinary p the true square period is \(T=pd\), whereas every tame phase lies in one class modulo d for each sign.

For growing-anchor variants use \(P_0=\lfloor L^\alpha\rfloor,\ M=\operatorname{lcm}(1,\ldots,P_0)^2,\ n\equiv-s\bmod M,\ S=X/M\) as in Section 8, and set
\[
                           h'=(d,M),\qquad b'=d/h'.
\]
Thus \(h'\) is the anchor compression gcd, **not necessarily the exact linked drop** \(e_s=\gcd(d,n+s)\). For these variants count primes \(p>P_0\); the small square owners are already removed by the anchor, as proved earlier. The two separate prime-constrained variants (33) use \(s=1\) and candidate sizes \(S_j\). Write \(Z=S\) for the integer anchor and \(Z=S_j\) for either prime anchor, as appropriate.

### 1. A power-gap selected-divisor menu, including actual intermediate-index tame phases

Fix \(0<\lambda<\mu<1/2\) and \(0<c<1\) with \(\lambda<c\). Suppose the exact residual index satisfies
\[
                    i\le p^c,\qquad
              \exists j\mid i,\quad p^\lambda\le j\le p^\mu,
 \qquad       \rho=\max(1-2\lambda,\,1/2+\mu)<1 .                          \tag{72}
\]
(The divisor need not have any smoothness, primality or factor-count property.) In fact the \(\lambda<\mu\) inequality can be replaced by any comparable polynomial window, but the displayed open window is convenient.

If \(c+\rho<1\), all actual first-power contacts in (72) through
\[
                          d\le D=o(Z^{(1-c)/\rho})                         \tag{73}
\]
may be deleted at cost \(o(Z)\) on the anchor, in each of these two classes simultaneously:
* primes \(p\ge X^\zeta\) for any fixed \(\zeta>0\), with **unrestricted** anchor gcd \(h'\) and unrestricted exact linked drop;
* primes \(p>P_0\) with \(h'\le P_0^\beta\) for fixed \(0<\beta<1\) satisfying \(\rho<(1-\beta)(1-c)\), again without any condition on the exact linked drop \(e_s\).

Both are statements about actual tame contacts of both signs, not only ordinary squares. In particular (73) has a superlinear polynomial rank exponent since \(c+\rho<1\).

Independently of this tame margin, for ordinary square contacts in (72) the true period may satisfy
\[
                         T=pd\le U=o(Z^{(2-c)/\rho}),                       \tag{74}
\]
and they are all deleted at cost \(o(Z)\) on the same anchors, with **no** restriction on h', \(e_s\), or prime height beyond \(p>P_0\). A corresponding prime-height cutoff \(p\le o(Z^{1/\rho})\) holds for these ordinary squares, without the true-period bound. The exponent in (74) can exceed two.

For example choose \(\lambda=.16,\ \mu=.17,\ c=.30\). Then \(\rho=.68\), \(c+\rho=.98<1\); one may take \(\beta=.01\). The permitted residual indices reach \(i=p^{.30}\) in size, corresponding to \(i=d^{3/7+o(1)}\) at their upper scale, above the earlier full polynomial-index bound \(d^{1/3-\varepsilon}\). The rank horizon exponent \((1-c)/\rho=35/34\) is strictly superlinear, and (74)'s true-period exponent is \(5/2\). This is not a pointwise empty order-height restriction: for example an index of size \(p^{.30+o(1)}\) composed of factors of sizes \(p^{.16+o(1)},p^{.14+o(1)}\) can meet the divisor window. No claim that particular actual primes of these index shapes must exist is needed.

#### Supporting-prime count

For each integer j counted in (72), every such support prime splits completely in
\[
                        K_j=\mathbb Q(\zeta_j,2^{1/j},9^{1/j}).
\]
The mixed Kummer degree calculation (see [multibase partial-Kummer rank tails, §1](shifted-powers-multibase-partial-kummer-rank-tails.md)) gives \([K_j:\mathbb Q]\gg j^2\varphi(j)\), with an absolute constant for the fixed bases. The log root discriminants are \(O(\log(2j))\) by the same tower estimate used earlier. The [smoothed Grenié–Molteni GRH prime-ideal theorem](https://arxiv.org/abs/1312.4465), used in [the selected smooth-divisor estimate](shifted-powers-smooth-residual-index-divisors.md), gives, uniformly at \(P\le p<2P\) for j in any fixed polynomial range of P,
\[
             \#\{p\text{ split in }K_j\}
                   \ll \frac{P}{j^2\varphi(j)\log P}+\sqrt P.              \tag{75}
\]
Indeed the smoothed prime-ideal sum at \(3P\) receives from each split p at least \([K_j:\mathbb Q]P\log P\), and its main and error terms are \(O(P^2)\) and \(O(P^{3/2}(\log|\Delta_{K_j}|+[K_j:\mathbb Q])+[K_j:\mathbb Q]P\log P)\); divide by that contribution and use the log root-discriminant bound. This is the previous field estimate, rather than a new Chebotarev theorem.

Sum over integers \(P^\lambda\le j\le (2P)^\mu\), using \(\sum_{j\ge J}1/(j^2\varphi(j))\ll J^{-2}\) (bounded mean of \(j/\varphi(j)\) and partial summation). The resulting support count in any prime-height dyad is
\[
                         N(P)\ll P^{1-2\lambda}/\log P+
                                     P^{1/2+\mu}\ll P^\rho.              \tag{76}
\]
A prime may split in several selected fields; the union bound is valid. Since \(d=(p-1)/i\gg p^{1-c}\), summation of (76) gives
\[
 \#\{p\text{ in (72)}:d\le D\}\ll D^{\rho/(1-c)},\qquad
 \#\{p\text{ in (72)}:pd\le U\}\ll U^{\rho/(2-c)}.                         \tag{77}
\]
The second bound counts even nonordinary support primes with the displayed product bound, and may thus be used for ordinary square owners.

#### Actual phase transfer

On the integer anchor a single compatible tame phase costs at most \(S h'/d+1\) rows, and a compatible ordinary phase costs at most \(S h'/(pd)+1\), because \(p\nmid M\). The endpoint terms in (73)–(74) are \(o(Z)\) by (77), and the prime-height ordinary endpoint follows from (76).

For tame phases with \(h'\le P_0^\beta\), every prime power in h' is unsaturated in M, so \((b',M)=1\). Compatibility implies \(h'\mid n+s\), so \(\operatorname{ord}_p(-2^s C)\mid b'\). The case \(b'=1\) would give \(p\mid-2^s C-1\), a fixed small prime, impossible for \(p>P_0\) eventually. Hence \(b'>P_0\), \(d>P_0\), and \(h'\le d^\beta\). The normalized harmonic recurrence terms, summed over a prime-height dyad, cost
\[
                    \ll P^{\rho-(1-\beta)(1-c)} .
\]
Their tail above \(P_0/2\) tends to zero by the strict margin. For \(p\ge X^\zeta\) without any h' restriction, use \(h'\le M=X^{o(1)}\) and sum \(\ll M P^{\rho+c-1}\); the tail is a power-saving in X since \(c+\rho<1\). For ordinary phases the compressed period \(T/h'=p d/h'\ge p\), so the normalized harmonic terms cost \(O(P^{\rho-1})\), with no restriction on h' and with a convergent power-saving tail above \(P_0/2\).

For either prime-constrained variant, take a fixed sufficiently small \(\eta>0\) and handle \(p\le X^\eta\) by the Dirichlet-GRH prime count in the compatible compressed class (modulo \(Mb'\) and b' for tame contacts, modulo \(M T/h'\) and \(T/h'\) for ordinary contacts, in the two variants respectively). The error per class is \(O(\sqrt X L^K)\) for fixed K, and the number of such primes is at most \(X^\eta\), so the total errors are \(o(S_j)\) if \(\eta<1/2\). Nonreduced classes contribute at most one prime (the endpoint bound suffices). The normalized main weight is at most \(1/\varphi(b')\) or \(1/\varphi(T/h')\) respectively: even for noncoprime compression, \(\varphi(Mu)\ge\varphi(M)\varphi(u)\). Since \(u/\varphi(u)\ll\log\log(3u)\), and \(u\le p^2\), the summable power-saving dyadic tails just established are unaffected. Choose \(\eta<\zeta\) when imposing the unrestricted-h' high-p class. For \(p>X^\eta\) use the raw integer-anchor recurrence with \(h'\le M\) for tame, \(T/h'\ge p\) for ordinary. The power-saving tail in X absorbs \(S/S_j\ll L\); endpoints were already covered by (77). This completes the prime variants.

Without any growing anchor, exactly the same proof with M=1, the lower condition \(p>B(X)\to\infty\) arbitrary, and Z replaced by X (integer rows) or \(X/\log X\) (prime exponent rows) gives both conclusions (73)–(74); in the prime case the low-prime phase counts can also use Brun--Titchmarsh, since the moduli are bounded by \(p^2\), and nonreduced exceptions are covered by (77).

### 2. A prime divisor above the square-root scale by only a logarithmic gap

The power margin on the selected divisor is not essential if one uses a prime divisor and its extra logarithmic counting factor. Fix
\[
   0<\lambda<\mu<1/2,\qquad \lambda<c<1,\quad c+\mu<1/2,
   \qquad \kappa\ge0,\quad \varepsilon>0.
\]
For sufficiently large p put
\[
                       G(p)=(\log p)^\kappa(\log\log p)^{1+\varepsilon}.
\]
Consider the index menu
\[
 i\le p^c,\qquad \exists q\mid i,\quad q\text{ prime},\
 p^\lambda\le q\le p^\mu,\quad i\le q^2/G(p).                         \tag{78}
\]
For every fixed \(0<\beta<1\), all actual tame contacts in this menu at \(p>P_0\) with
\[
        h'\le\min\{P_0^\beta,(\log p)^\kappa\},\qquad
                  d\le D=o(Z\log Z\,G(Z))                               \tag{79}
\]
are deleted on the common anchor at cost \(o(Z)\), including either prime variant. Thus no power-sized gap between q and \(\sqrt i\) is required; when \(\kappa=0\) the gap in \(q^2/i\) is merely an iterated logarithm. In particular these are still intermediate-index families: take \(\lambda=.14,\mu=.18,c=.30\), which permit prime q just above \(\sqrt i\) at sizes \(i=p^{.30+o(1)}\). At prime heights \(p\ge X^\zeta\), for any fixed \(\zeta>0\), if \(\kappa>\alpha\beta\) the second h' restriction of (79) is automatic from the first for large X.

To prove the claim, in a prime-height dyad \(P\le p<2P\) put \(t=\log P\), and use splitting (75) for each **prime** q. The main count per field is \(O(P/(q^3 t))\). For contacts in (79) the weighted recurrence is bounded using \(h'i/(p-1)\ll t^\kappa q^2/(P G(P))\). The total main weight per dyad is
\[
           O\!\left(\frac{t^{\kappa-1}}{G(P)}
                      \sum_{P^\lambda\le q\le(2P)^\mu,\ q\ {\rm prime}}\frac1q\right)
                  =O\!\left(\frac{1}{t(\log t)^{1+\varepsilon}}\right).   \tag{80}
\]
Here Mertens' prime-reciprocal sum over a fixed polynomial-scale interval is bounded. The summed errors in (75) are weighted using \(i\le p^c\) instead; they cost \(O(t^\kappa P^{c+\mu-1/2})\), power-saving. Consequently the normalized recurrence sum above any lower prime cutoff tending to infinity is \(o(1)\).

The endpoint count of these genuine supporting primes is sharper than merely summing the harmonic bound. For \(d\le D\), from \(i\gg P/D\) and (78) one has \(q\gg\sqrt{P G(P)/D}\). For \(Q\gg P^\lambda\) the prime sum \(\sum_{q\ge Q}q^{-3}\ll (Q^2\log Q)^{-1}\), by the elementary upper prime count and partial summation. Thus the main count per prime-height dyad is
\[
                       O\left(\frac{D}{G(P)t^2}\right).
\]
For \(p\le\sqrt D\) simply count all primes; for \(\sqrt D<p\ll D^{1/(1-c)}\), \(t\asymp\log D\) and \(G(P)\asymp G(D)\), with \(O(\log D)\) possible dyads. The total GRH errors are \(O(D^{(1/2+\mu)/(1-c)})\), which saves a fixed power of D. Hence
\[
                           N(D)\ll \frac{D}{G(D)\log D}.                 \tag{81}
\]
The endpoint is \(o(Z)\) at (79).

The integer-anchor recurrence follows from (80) and the unique compressed phase. For the prime-anchor variants, the low compressed ranks \(b'\le X^\eta\) have \(p\le(h'b')^{1/(1-c)}O(1)\le X^{\eta/(1-c)+o(1)}\), so summing the small-class Dirichlet-GRH errors is \(o(S_j)\) for sufficiently small fixed \(\eta>0\). Moreover \(h'\le P_0^\beta\) is strictly unsaturated, hence \((b',M)=1\); the nontrivial b' are \(P_0\)-rough. Bound (37) gives \(b'/\varphi(b')\le1/\alpha+o(1)\) uniformly at the present ranks \(d\le X^{1+o(1)}\), by the same argument. This retains the convergent main recurrence bound (80) without any extra logarithmic loss. Nonreduced classes cost at most one per candidate prime and are counted in (81).

For \(X^\eta<b'\le S/2\) use Brun--Titchmarsh as in (39). In this range \(p\le D^{1/(1-c)}O(1)\), \(\log p=O(L)\), so \(h'\ll L^\kappa\). In a dyad \(B<b'\le2B\), apply (81) with \(D'=O(B L^\kappa)\), obtaining \(O(B L^\kappa/[L G(X)])\) candidate primes. Here \(D'\ge X^\eta\) and \(D'\le X^{1+o(1)}\), so the logarithmic factors are comparable. The normalized BT count summed over dyads \(S/2^{j+1}<b'\le S/2^j\) is bounded by
\[
                     O\left(\frac{L^\kappa}{G(X)}
                                      \sum_{j\le O(L)}1/j\right)=o(1).   \tag{82}
\]
For \(b'>S/2\) each phase costs at most three anchor rows; the endpoint estimate (81) covers them. This proves (79) for the prime variants.

Without the growing anchor, the same statements for integer rows with \(Z=X\) follow by taking \(h'=1\) and lower prime cutoff \(p>B(X)\to\infty\). For unanchored prime rows, the extra factor \(d/\varphi(d)\ll\log\log p\) can be absorbed by choosing \(G(p)=(\log\log p)^{2+\varepsilon}\) and \(Z=X/\log X\) (or any larger such G of the displayed logarithm type): the low-period version of (80) with that extra factor is summable, and (82) gains an extra \(\log L\) factor which is still \(o(1)\).

### 3. Narrow prime-divisor windows: allowing exact balance

A different logarithmic boundary permits the selected prime divisor to be equal to, or even a logarithmic factor below, the square-root scale of i. Fix \(0<\lambda<1/6\), \(0\le\gamma<1\), and \(\chi,\kappa\ge0\). Consider the actual support menu
\[
  \exists q\mid i,\quad q\text{ prime},\quad
         p^\lambda\le q\le p^\lambda\exp((\log p)^\gamma),\qquad
                  i\le q^2(\log p)^\chi .                                \tag{83}
\]
If \(\gamma+\chi+\kappa<1\), all actual tame contacts in this menu with \(p>P_0\),
\[
 h'\le\min\{P_0^\beta,(\log p)^\kappa\},\qquad
                 d\le D=o\bigl(Z(\log Z)^{2-\chi-\gamma}\bigr)            \tag{84}
\]
are deleted at cost \(o(Z)\), for either anchor or either separate prime variant, with arbitrary \(0<\beta<1\). Without the anchor the same conclusions hold with \(p>B(X)\to\infty\), \(h'=1\), and \(Z=X\) or \(X/\log X\), respectively.

For example \(\lambda=.15,\gamma=0,\chi=0\) now allows i as large as q² with q in a constant-ratio prime window near \(p^{.15}\), so \(i=p^{.30+o(1)}\) and \(d=p^{.70+o(1)}\); the index can be genuinely balanced and still exceeds \(d^{1/3}\). The rank horizon is then \(D=o(Z(\log Z)^2)\). A fixed small positive \(\kappa<1\) permits arbitrary anchor gcds on the indicated growing scale.

Independently of the tame summability condition, the ordinary contacts in (83) have an improved unconditional-in-h' transfer through true lifted period. Here the field estimates still use named ERH. Put
\[
                       \sigma=\frac{1-2\lambda}{2-2\lambda}.
\]
For ordinary square owners at \(p>P_0\), with **no** restriction on h', \(e_s\), or \(\chi+\gamma\), one may take
\[
                         T=pd\le U=o\!\left(
                           Z^{1/\sigma}(\log Z)^{2/\sigma-\chi}\right).    \tag{85}
\]
In the numerical example \(\lambda=.15,\chi=0\), this gives true-period exponent \(1/\sigma=17/7>2\), together with the displayed two-logarithm saving in the support count.

#### Counts in a prime-height dyad

For \(P\le p<2P,\ t=\log P\), the q menu in (83) is contained in \([P^\lambda,\,C_\lambda P^\lambda\exp(t^\gamma+O(1))]\). By summing over geometric q dyads and the upper prime-count bound, its reciprocal sum is \(O(t^{\gamma-1})\). This includes \(\gamma=0\), when there are only a bounded number of q dyads, each costing \(O(1/t)\). Weighting the main split counts (75) by \(h'i/(p-1)\ll t^{\kappa+\chi}q^2/P\), the normalized recurrence bound per P dyad is \(O(t^{\kappa+\chi+\gamma-2})\). The summed weighted errors are \(O(P^{3\lambda-1/2+o(1)})\), since there are at most \(P^{\lambda+o(1)}\) choices of q and \(i\le P^{2\lambda+o(1)}\). Both tails converge with sum tending to zero as the lower prime cutoff grows, under the strict inequalities of the theorem. In unanchored prime rows the extra \(\log\log P\) factor for \(d/\varphi(d)\) is harmless by strictness.

For endpoints with \(d\le D\), we also have \(q\gg\sqrt{P/(D t^\chi)}\). As in (81), summing the prime divisors q in (75) gives a main count at most
\[
                          O\left(\frac{\min(P^{1-2\lambda},D t^\chi)}{t^2}\right).
                                                                            \tag{86}
\]
Let \(t_*\) be the large solution of
\[
                         (1-2\lambda)t_*-\chi\log t_*=\log D .
\]
It is unique for large D and \(t_*\asymp\log D\) by the positive derivative for large t. Nonemptiness requires \(P/(D t^\chi)\ll P^{2\lambda}\exp(2t^\gamma+O(1))\); thus
\[
    (1-2\lambda)t-\chi\log t\le\log D+2t^\gamma+O(1),
                       \qquad t\le t_*+O(1+t_*^\gamma).                  \tag{87}
\]
The last inequality follows first from \(t=O(\log D)\), since \(\gamma<1\), and then from the derivative bounded below near the range \(t\asymp t_*\). For \(t\le t_*\) sum the first geometric bound in (86), obtaining \(O(D t_*^{\chi-2})\); bounded or small t contribute a negligible smaller power of D. For \(t>t_*\) use the second bound over the \(O(1+t_*^\gamma)\) possible height dyads from (87), each \(t\asymp t_*\). The total error from (75) is \(O(D^{(1/2+\lambda)/(1-2\lambda)+o(1)})\), a power-saving since \(\lambda<1/6\). Therefore
\[
                       N(D)\ll D(\log D)^{\chi+\gamma-2}.                 \tag{88}
\]
In particular the endpoint count is \(o(Z)\) at (84).

For the ordinary true-period count \(pd\le U\), replace the lower condition on q by \(q\gg P/\sqrt{U t^\chi}\). The main count per height dyad becomes
\[
                    O\left(\frac{\min(P^{1-2\lambda},U t^\chi/P)}{t^2}\right).
\]
The pivot now solves \((2-2\lambda)t_0-\chi\log t_0=\log U\), and the upper height bound is \(t\le t_0+O(1+t_0^\gamma)\) as before. Unlike (86), the second bound now decays geometrically in t above the pivot, so there is no multiplicative \(t_0^\gamma\) penalty in summing the main terms. Below the pivot the first bound grows geometrically. Their summed main count is
\[
                    O\left(U^\sigma(\log U)^{\chi\sigma-2}\right).
\]
Indeed the matching magnitude at \(t_0\) is \(e^{(1-2\lambda)t_0}/t_0^2=U^\sigma t_0^{\chi\sigma-2}\); both geometric sums have this order of magnitude since \(t_0\asymp\log U\). The error exponent is \((1/2+\lambda)/(2-2\lambda)<\sigma\). Hence the full count satisfies
\[
                         N_T(U)\ll U^\sigma(\log U)^{\chi\sigma-2},        \tag{89}
\]
which is \(o(Z)\) at (85).

#### Transfer

For the integer anchor use the normalized weighted sum just proved and the endpoint (88), precisely as before. For either prime-constrained anchor, low b' use Dirichlet GRH per class and the uniform rough-phase correcti
## 17. Mixed selected-divisor and compressed-rank sieve at balanced intermediate indices

The arbitrary-drop sieve of Sections 13–15 and the selected-divisor first-phase estimates of Section 16 can operate together. The new mixed field uses a partial divisor of the true residual index but the whole linked target-order drop. The extra roughness sieve is applied to the product of the compressed rank and the remaining index factor, not to the rank alone. This gives actual-phase clearance for a broad prime-divisor interval at balanced intermediate indices, instead of requiring the narrow interval of (83) or a gap above \(\sqrt i\) as in (78).

Use the common growing anchor of Section 8, with \(P_0=\lfloor L^\alpha\rfloor,\ L=\log X,\ M=\operatorname{lcm}(1,\ldots,P_0)^2,\ S=X/M\). Take either \(s=0,1\) and both signs simultaneously; the symbol \(c\in\{3,-3\}\) again denotes the fixed signed shift rather than an index-scale exponent. Let \(h=e_s=\gcd(d,n+s)\le P_0^\beta\) be completely unrestricted in shape, with fixed sufficiently small \(\beta>0\). We consider \(p>P_0\). As before \((d,M)=h\), \(b=d/h\) is \(P_0\)-rough and \(b>P_0\) (the case \(b=1\) allows only fixed small primes). Here h is the **exact** linked drop; this is different from the smaller anchor gcd \(h'\) permitted in some statements of Section 16.

Fix
\[
                       0<a<\mu<1/6,\qquad \chi\ge0 .
\]
In a prime-height dyad \(P\le p<2P\), put \(t=\log P,\ t_0=\log P_0,\ u=\max(1,t/t_0),\ V=1+\log u\). Require that the residual index have a prime divisor q with
\[
             p^a\le q\le p^\mu,\quad
             i=qk\le q^2(1+\log u)^\chi,\quad
             k\text{ is }P_0\text{-rough}.                                \tag{90}
\]
The relevant integer is
\[
                           w=kb=(p-1)/(qh).
\]
It is also \(P_0\)-rough. The family (90), for example, permits \(i=qk\) with k a second prime comparable to q throughout a broad polynomial interval \(q\asymp p^{.15}\) (take \(a=.14,\mu=.16\)). Exact balance and a growing logarithmic excess factor in i are allowed. In particular such indices of size \(p^{.30+o(1)}\) can exceed \(d^{1/3}\). No existence theorem about actual primes of these shapes is being assumed.

Under named Dedekind ERH, each of the following additional restrictions on \(w\) permits deletion of all the stated actual tame contacts at relative cost \(O(\beta)+o(1)\) on the integer anchor, with corresponding endpoint rank D:
1. For fixed \(r\ge1\), impose \(\Omega(w)\le r\). Then
\[
                      d\le D=o\!\left(\frac{S L^2}{(\log L)^{r-1+\chi}}\right).
                                                                            \tag{91}
\]
For \(\omega(w)\le r\) instead, the denominator exponent may conservatively be taken as \(r+\chi\).
2. Fix \(r_0\ge1\) and \(C>\sqrt{2(1+\chi)}\), and impose
\[
                   \Omega(w)\le R=\max\{r_0,\lfloor V-C\sqrt{V\log V}\rfloor\}.
\]
Then
\[
                       d\le D=o(S L(\log L)^{1+C^2/2-\chi}).             \tag{92}
\]
The same holds for \(\omega(w)\le R\).
3. For any fixed \(\Lambda>1/2\), instead impose for large V
\[
       \Omega(w)\le R=\max\left\{r_0,\left\lfloor
           V-\sqrt{2(1+\chi)V\log V+2\Lambda V\log\log V}
                                  \right\rfloor\right\},
\]
taking \(R=r_0\) for bounded V where the expression is undefined. Again \(\omega(w)\) can replace \(\Omega(w)\). The endpoint is
\[
                  d\le D=o\!\left(S L(\log L)^2
                                      (\log\log L)^{\Lambda+1/2}\right).  \tag{93}
\]
4. There is again a complementary smooth-component branch with **no** factor-count restriction. Choose a fixed sufficiently small \(0<\xi<1/2\), as quantified below, and fix \(\Delta>1+\chi\). Require the full component of \(w\) supported on prime bases at most
\[
                           P^{\xi/(8\Delta\log(2V))}
\]
to exceed \(P^\xi\). Then
\[
                           d\le D=o(S L(\log L)^{1+\Delta-\chi}).          \tag{94}
\]

All four statements hold also on either separate prime-constrained anchor family of Section 9 with \(S_j\) in place of S in the horizons D. Their loss bound, \(O(\beta)+o(1)\), is sufficient to combine with the earlier positive-density anchor menus (choosing \(\beta\) sufficiently small). Neither a small-index polynomial cutoff \(i\le d^{1/3-\varepsilon}\) nor a narrow q window as in (83) is needed for these new branches. The restrictions on \(k\) and \(w\) in (90) and the displayed menus are essential to this proof.

### 1. The mixed selected-divisor field and adaptive decomposition

Fix a number \(\xi>0\), a sieve-level exponent \(\eta>0\), and a small upper allowance \(\beta_*>0\), satisfying
\[
                       3\mu+2\beta_*+\xi+\eta<1/2.                        \tag{95}
\]
This is possible because \(\mu<1/6\). In particular choose \(\xi<1-\mu-\beta_*\). For every sufficiently small \(0<\beta\le\beta_*\), in the prime-height dyad one has \(h\le H_0=P_0^\beta\ll P^\beta\), and \(w=(p-1)/(qh)\gg P^{1-\mu-\beta}\), so \(w>P^\xi\) eventually. Fix \(0<\epsilon<\xi/2\) with \(\epsilon\le\eta/(2s_0)\), where \(s_0\) is the constant upper-sieve parameter as earlier. Use the adaptive cutoffs \(y_j=P^{\epsilon2^{-j}}\) and the cap \(P^\xi\) in place of \(B^\xi\) in Section 14. In all cases choose a divisor \(m\mid w\) with \(m\le P^\xi\), and quotient \(w/m\) that is \(y_j\)-rough. If \(j\ge1\), greedy augmentation gives \(m>P^{\xi/2}\), \(m\) is \(y_{j-1}\)-smooth, and the harmonic log-size tilt gives the factor \(\exp(-c_0 2^j)\), \(c_0=\xi/(4\epsilon)\), exactly as before. The number of possible j is \(O(1+\log(2t))\). If \(\Omega(w)\) or \(\omega(w)\) is bounded by R, so is the corresponding count in m, and for the bounded-\(\Omega\) condition we have \(\Omega(m)\le r-1\) since \(w/m>1\).

For fixed \(q,h,m\), an actual contact in (90) requires p to split completely in the mixed field
\[
                   F_{q,h,m}=\mathbb Q(\zeta_{qhm},2^{1/q},(-2^s c)^{1/(qh)}).
\]
Indeed \(p-1=q h m(w/m)\), 2 is an i-th power modulo p since its order is exactly d, and the exact order b of \(v_s=-2^sc\) makes it an \(ih=qkh\)-th power. Thus the indicated q-root and qh-root both exist modulo p and all necessary roots of unity are present. The degree calculation is the same as (15): over \(\mathbb Q(\zeta_{qhm})\) the exponent-pair kernel has at most four elements, by the real-radical argument in Section 6, so
\[
                       [F_{q,h,m}:\mathbb Q]\gg q^2 h\varphi(qhm).
\]
Uniformity does not require \(q,h,m\) pairwise coprime. Adding a cyclotomic congruence for a squarefree sieve modulus \(a'\) prime to \(6qhm\) multiplies this degree by \(\varphi(a')\), by disjoint ramification; the same \(O(\log(2qhma'))\) log root-discriminant bound holds. The condition \(a'\mid w/m\) gives exactly the congruence \(p\equiv1\bmod qhma'\).

Use the uniform ERH smoothed split estimate (75) and upper Rosser sieve at level \(P^\eta\), threshold \(z=y_j\). Its main term in the fixed prime-height dyad is bounded by
\[
         \ll \frac{P\, 2^j}{q^2h\,t^2}
                              \frac{f_5(qhm)}{\varphi(qhm)} ,              \tag{96}
\]
using the same sieve omission factor and degree inequality as before; the complete prime interval is of length comparable to P. Each requisite split field has absolute error \(O(\sqrt P(\log P)^K)\) for some fixed K, independent of q,h,m in their polynomial ranges. The normalized sieve parameter is at least \(2s_0\).

For the normalized actual tame recurrence weight use \((h/d)\ll hq^2 V^\chi/P\) from (90). The total error from all choices of q,h,m,a' and j is thus at most a log power times
\[
           P^{-1/2}\left(\sum_{q\le(2P)^\mu,\ q\ {\rm prime}}q^2\right)
                      \left(\sum_{h\le H_0}h\right)P^{\xi+\eta}
                 \ll P^{-1/2+3\mu+2\beta+\xi+\eta}.
                                                                            \tag{97}
\]
Here \(V^\chi\) is absorbed in the log power. This saves a fixed power of P by (95), uniformly for all \(0<\beta\le\beta_*\). Without the recurrence weight, the absolute error count instead costs \(O(P^{1/2+\mu+\beta+\xi+\eta}(\log P)^K)\), for an enlarged fixed K.

### 2. Harmonic main terms and arbitrary h

After weighting (96) by \(hq^2 V^\chi/P\), the main contribution per fixed q,h,m,j is
\[
             \ll \frac{2^j V^\chi}{t^2}
                    \frac{f_5(q)}{\varphi(q)}
                    \frac{f_5(h)}{\varphi(h)}
                    \frac{f_5(m)}{\varphi(m)}.                            \tag{98}
\]
The prime q interval is broad, but \(\sum_{P^a\le q\le(2P)^\mu}f_5(q)/\varphi(q)\ll_{a,\mu}1\) by the difference of prime-reciprocal Mertens sums. The unrestricted h sum is \(O(\log(2H_0))\) by (56). It is here that using a mixed target root of order \(qh\) instead of just q avoids an extra h factor in (98).

The harmonic sum over m, and the adaptive penalty compensating \(2^j\), are precisely the estimates of Sections 13–15 with \(t=\log P\). To record the needed bounds explicitly, write \(W(t)\) for the following functions:
\[
\begin{array}{ll}
 (91),\ \Omega(w)\le r : &(1+\log u)^{r-1},\\
 (91),\ \omega(w)\le r : &(1+\log u)^r,\\
 (92): &u V^{-C^2/2},\\
 (93): &u V^{-(1+\chi)}(1+\log V)^{-\Lambda-1/2},\\
 (94): &u V^{-\Delta}.
\end{array}                                                               \tag{99}
\]
For completeness, the bounded-factor cases follow from the finite reciprocal sum of allowed short lists of \(P_0\)-rough primes as in (57), with the adaptive factor \(2^j\) offset by the Rankin tilt \(\exp(-c_0 2^j)\) for \(j\ge1\). The lower-tail cases follow by (68) of Section 14: the tilted local prime factors have mean at most \(V+O(1)\), so the cumulative weighted coefficient count is at most a constant times \(\sum_{\ell\le R}(V+K)^\ell/\ell!\); the quadratic Chernoff deficit gives \(u V^{-C^2/2}\), and the Stirling/partial-sum prefactor contributes \((\log V)^{-1/2}\) for (93) with the displayed deficit. Distinct factors use the linear local generating series of Section 15, hence the same bound. For (94), the large-component assumption forces \(j\ge\lceil\log_2((2\Delta/c_0)\log(2V))\rceil\) for large V (\(\log_2\) here denotes base two), by exactly the comparison of cutoffs in Section 15. Use the full tilted harmonic Euler product \(O(u)\), and the tail \(\sum_{j\ge J}2^j e^{-c_0 2^j}\ll V^{-\Delta}\). None of these bounds needs any primality assumption on \(w/m\).

Consequently, after all sums in (98), the normalized band main weight is bounded by
\[
                          O\left(\frac{\log(2H_0)V^\chi W(t)}{t^2}\right).
                                                                            \tag{100}
\]
In each case the sum of this bound over prime-height dyads is \(O(\log(2H_0)/t_0)=O(\beta)+o(1)\). For fixed factor counts the remaining integral is \(\int_1^\infty(1+\log u)^{r+\chi}\,du/u^2\) or smaller, finite. For the growing/smooth families substitute \(V=1+\log u\); the respective integrals are bounded by integrals over \(V\ge1\) of
\[
                     V^{\chi-C^2/2},\quad
                     V^{-1}(1+\log V)^{-\Lambda-1/2},\quad
                     V^{\chi-\Delta},
\]
which converge under the stated strict margins. The summed errors (97) tend to zero.

### 3. Genuine rank endpoint counts

For actual rank \(d\le D\) in a prime-height band we have \(i\gg P/D\), and (90) therefore implies \(q\gg\sqrt{P/(D V^\chi)}\). The sum of the prime q factors \(f_5(q)/(q^2\varphi(q))\) in the **unweighted** (96), restricted by this lower bound and \(q\ge P^a\), is
\[
                  O\left(\frac{D V^\chi}{P t}\right)
\]
by the upper prime count and partial summation of \(q^{-3}\). The h sum in the unweighted count is now \(O(1)\) by \(\sum_{h\ge1}f_5(h)/(h\varphi(h))<\infty\), unlike the weighted recurrence sum. Summing the adaptive m,j harmonic terms as in (99), we obtain an upper main count per prime-height dyad
\[
                                     O(D V^\chi W(t)/t^3).                \tag{101}
\]

For \(D\le X^{1/2}\) we have \(p\le D^{1/(1-2\mu)+o(1)}\le X^{3/4+o(1)}\), more precisely a strictly smaller exponent than \(3/4\), from \(i\le p^{2\mu}V^\chi\). This costs \(o(S)\) or \(o(S_j)\). Otherwise primes \(p\le\sqrt D\) are negligible, and for larger p in the count \(t\asymp L\) since \(p\le D^{1/(1-2\mu)+o(1)}\) and all proposed D are at most \(X^{1+o(1)}\). There are \(O(L)\) such height dyads, so the summed main counts (101) are
\[
                                   O(D(\log L)^\chi W(L)/L^2).            \tag{102}
\]
Here \(W(L)\) denotes its asymptotic scale at \(t\asymp L\): for example the third line of (99) is \(O(L/[t_0(\log L)^{C^2/2}])\), since \(u\asymp L/t_0\), \(V\asymp\log L\). The unweighted errors after summing P cost at most \(D^{(1/2+\mu+\beta+\xi+\eta)/(1-2\mu)+o(1)}\); the exponent is strictly below 1 by (95). In particular these errors are \(o(S)\) or \(o(S_j)\) in all the stated ranges. Substitution of the five functions in (99) into (102), with \(t_0\asymp\log L\), gives precisely the little-oh endpoint horizons (91)–(94). The integer-anchor phase costs \(S/b+1\) by the unsaturated compression, so the weighted sum (100) and endpoint count establish the relative deletion assertion.

### 4. Prime-constrained transfer with a weighted high-rank band count

As before, low \(b\le X^\delta\) for small fixed \(\delta>0\) allow the Dirichlet-GRH AP estimate in each candidate's compressed phase, on either separate prime family. The number of support primes in that range is bounded by \(X^{\delta/(1-2\mu)+o(1)}\) from \(d=h b\), so the aggregate errors are \(o(S_j)\). Reduced main classes have normalized weight \(1/\varphi(b)\le O(1)/b\) by the \(P_0\)-rough ratio (37); apply (100). Nonreduced classes cost one per prime and the endpoint bounds suffice.

For high \(X^\delta<b\le S/2\), a direct **weighted** band estimate avoids introducing a factor \(H_0\) into the Brun--Titchmarsh argument. In a dyad \(B<b\le2B\), fix h and use \(d=h b\le2h B\). Thus for each prime-height dyad considered in this rank band, q also satisfies \(q\gg\sqrt{P/(h B V^\chi)}\). In the unweighted main (96), sum the prime q reciprocals \(f_5(q)/(q^2\varphi(q))\) over this lower bound, giving \(O(h B V^\chi/(Pt))\). The factor h in its numerator cancels the h in (96); after multiplying by \(1/B\) and summing h,m,j one gets a normalized main count in this prime-height dyad bounded by
\[
                          O\!\left(\frac{\log(2H_0)V^\chi W(t)}{t^3}\right).
\]
Every such height dyad in the compressed-rank band has \(t\asymp L\), since \(p>d\ge b>X^\delta\) and \(p\le (2H_0 B)^{1/(1-2\mu)+o(1)}\). There are \(O(L)\) dyads, so the weighted sum of candidate primes in a compressed-rank band is bounded by
\[
                O\!\left(\frac{\log(2H_0)(\log L)^\chi W(L)}{L^2}\right)
                        +O(X^{-\epsilon_0})                              \tag{103}
\]
for some \(\epsilon_0>0\). Indeed the total unweighted absolute error per b band is \(O((H_0B)^{(1/2+\mu+\beta+\xi+\eta)/(1-2\mu)+o(1)})\), divided by B for this weighted bound; \(B\ge X^\delta,\ H_0=X^{o(1)}\) and the exponent is below 1 by (95). This absorbs all extra log powers.

For reduced prime phase classes, the normalized BT bound \(O(L/(\varphi(b)\log(S/b)))\) and bounded rough correction allow use of (103), summing the log-distance denominator harmonically over dyads below \(S/2\) as in Section 16. The total normalized loss in this high-b range is
\[
 O\!\left(\frac{\log(2H_0)(\log L)^{1+\chi} W(L)}{L}\right)+o(1)=o(1).
\]
For (91) this is a bounded power of \(\log L\) divided by L. For (92) it is \(O((\log L)^{1+\chi-C^2/2})\), since \(\log(2H_0)/t_0\) is bounded; for (93) it is \(O((\log\log L)^{-\Lambda-1/2})\); for (94) it is \(O((\log L)^{1+\chi-\Delta})\). All tend to zero. For \(b>S/2\) each compatible class contains at most three anchor rows; together with all nonreduced classes, this is covered by the endpoint count (102). This proves the prime-constrained transfer without imposing any new upper bound on h beyond \(P_0^\beta\).

Thus the partial-index selection combines with the factor-tail/smooth-component compressed-rank sieve to handle balanced intermediate residual indices across a polynomial-width interval of prime divisors and an arbitrary growing range of small linked order drops. This is still a conditioned family of actual phases, not an assertion about arbitrary residual index, arbitrary compressed rank, or unrestricted first hits. The fixed-shift squarefree-infinitude problems remain open.

## 18. Removing the roughness assumption on the remaining index factor

There is a complementary refinement of (90). The remaining index factor k need not itself be \(P_0\)-rough. A small \(P_0\)-smooth component can be incorporated into the selected mixed field, and a sufficiently large such component allows an independent deletion without a compressed-rank restriction (above a modest growing lower prime cutoff).

Keep all the parameters of Section 17, except remove the roughness condition on k and write
\[
       i=qk\le q^2 V^\chi,\quad p^a\le q\le p^\mu,\ q\ {\rm prime},
       \qquad k_0=\prod_{\ell\le P_0,\ \ell\ {\rm prime}}\ell^{v_\ell(k)},
       \qquad k_1=k/k_0 .
\]
Thus \(k_1\) is \(P_0\)-rough. Choose a fixed \(\theta>0\) sufficiently small that the strict error inequality (95) can be strengthened to
\[
                          3\mu+2\beta_*+\xi+\eta+\theta<1/2 ,
                                                                            \tag{104}
\]
with \(\xi,\eta>0\) and \(\beta_*>0\) as there, \(\beta\le\beta_*\). Take also \(\xi<1-\mu-\theta-\beta_*\), possible by the same small choices. The prior compression \(h=e_s\le P_0^\beta,\ b=d/h\) is unchanged.

* In the small-component branch \(k_0\le P_0^\theta\), every conclusion (91)–(94) holds unchanged, using \(w=k_1 b\) in the factor-count or large smooth-component conditions instead of \(w=k b\).
* In the large-component branch \(k_0>P_0^\theta\), there is some fixed \(K_0\), depending only on the fixed parameters, such that all actual tame contacts with \(p\ge P_0^{K_0}\) and
\[
                           d\le D=o\!\left(
                               \frac{Z L P_0^{2\theta}}{(\log L)^\chi}
                                          \right)                         \tag{105}
\]
are deleted at cost \(o(Z)\), with **no** condition at all on the compressed rank factors or on k beyond the stated index/large-component hypothesis. Here \(Z=S\) or \(S_j\) for the respective common integer anchor or either separate prime-constrained anchor.

All these statements use the same named ERH and both signs on the same anchor. The second branch is independent of the low-factor/smooth-component sieve and need not expend the \(O(\beta)\) margin. The very low prime range \(P_0<p<P_0^{K_0}\) in the large-component branch is not asserted to be covered. Nor is the restriction to one prime q in the polynomial-size interval removed.

### 1. Small remaining-index smooth component

Now \(p-1=q k_0 h w\), where \(w=k_1 b\) is \(P_0\)-rough by construction. The same adaptive decomposition of this w applies since \(w\gg P^{1-\mu-\theta-\beta}\) on the prime-height band. For each fixed \(k_0\le P_0^\theta\), the field in Section 17 becomes
\[
        F_{q,k_0,h,m}=
             \mathbb Q(\zeta_{qk_0hm},\,2^{1/(qk_0)},\,(-2^sc)^{1/(qk_0h)}).
\]
Here \(q k_0\mid i\); the target has exact order b and hence is an \(ih\)-th power modulo p, so actual support gives complete splitting. The same mixed Kummer calculation gives degree \(\gg q^2 k_0^2 h\varphi(qk_0hm)\); all cyclotomic sieve disjointness and log root-discriminant estimates remain as before. No coprimality of \(q,k_0,h,m\) is required.

In (96)–(98), the main terms now have the extra upper weight \(f_5(k_0)/(k_0^2\varphi(k_0))\) by the same multiplicative inequalities; the recurrence \(h i/(p-1)\ll h q^2 V^\chi/P\) has not changed. The sum of those extra weights over all positive \(k_0\) converges absolutely, so the main bounds and all adaptive harmonic estimates of Section 17 stand unchanged. The number of possible \(k_0\le P_0^\theta\ll P^\theta\) multiplies the absolute error bounds by \(O(P^\theta)\), which is absorbed by (104) in both the weighted errors and the endpoint errors. All integer- and prime-anchor transfers in §17, including the high-b weighted-band estimate, therefore apply with \(w=k_1 b\).

### 2. Large remaining-index smooth component: a standalone deletion

If \(k_0>P_0^\theta\), multiply its prime factors with multiplicity until the first product exceeding \(P_0^\theta\). Its prime factors are at most \(P_0\), giving a divisor \(j_0\mid k_0\) with
\[
                          P_0^\theta< j_0\le P_0^{\theta+1}.
\]
Every actual supporting prime then splits in
\[
        F_{q,j_0,h}=\mathbb Q(\zeta_{qj_0h},2^{1/(qj_0)},(-2^sc)^{1/(qj_0h)}),
\]
of degree \(\gg q^2 j_0^2 h\varphi(qj_0 h)\), since \(qj_0\mid i\) and the target has order b. Use the uniform smoothed ERH split count at prime height P without any further sieve. Its main count for these fixed q,j0,h is bounded by \(O(P/(q^2j_0^2h\varphi(qj_0h)t))\), \(t=\log P\). As usual its absolute error is \(O(\sqrt P(\log P)^K)\), for fixed K. Here all the fields are still of polynomially bounded radical/cyclotomic levels in P.

On weighting by the actual compressed recurrence \(h i/(p-1)\ll hq^2 V^\chi/P\), and summing q prime across the polynomial interval, \(h\le H_0=P_0^\beta\), and all \(j_0>P_0^\theta\), the upper main weight per height dyad is
\[
 O\left(\frac{\log(2H_0)\,V^\chi}{t\,P_0^{2\theta}}\right).
                                                                            \tag{106}
\]
Indeed use \(\varphi(q j_0 h)\ge\varphi(q)\varphi(j_0)\varphi(h)\), \(\sum_{P^a\le q\le(2P)^\mu,\ q\ {\rm prime}}1/\varphi(q)\ll1\), \(\sum_{h\le H_0}1/\varphi(h)\ll\log(2H_0)\), and \(\sum_{j_0>Y}1/(j_0^2\varphi(j_0))\ll Y^{-2}\).

The summed absolute error after this weighting is at most
\[
            O\left(P^{-1/2+3\mu}P_0^{2\beta+\theta+1}
                                  (\log P)^{K'}\right)                    \tag{107}
\]
for fixed \(K'\); use \(\sum_{q\le(2P)^\mu}q^2\ll P^{3\mu}\), \(\sum_{h\le H_0}h\ll H_0^2\), and at most \(P_0^{\theta+1}\) choices of \(j_0\). Choose \(K_0\) sufficiently large that for \(P\ge P_0^{K_0}/2\), this error saves a fixed power of P, possible since \(3\mu<1/2\). For example choose strict \(3\mu+(2\beta_*+\theta+1)/K_0<1/2\), then the harmless factor 2 and log powers are absorbed by that margin. This lower prime cutoff is why the large-component assertion is specifically stated above \(P_0^{K_0}\); we do not use (107) in the low-prime range.

At (105), all relevant p satisfy \(p\le D^{1/(1-2\mu)+o(1)}=X^{O(1)}\) from \(i\le q^2 V^\chi,\ q\le p^\mu\). Thus the weighted main (106) sums only over height dyads with \(K_0 t_0-O(1)\le t\ll L\). The integral bound gives
\[
          O\left(\frac{\log(2H_0)(1+\log L)^{1+\chi}}{P_0^{2\theta}}\right)
                   =o(1)
\]
for fixed \(\theta>0\), since \(P_0\asymp L^\alpha\), and the power-saving errors sum to zero as well. This argument does not assume a convergent infinite prime-height mass beyond the stated endpoint.

For endpoint counts with \(d\le D\), one again has \(q\gg\sqrt{P/(D V^\chi)}\), so the prime q tail of the **unweighted** main split count is \(O(D V^\chi/(Pt))\) in the factor \(\sum_q1/(q^2\varphi(q))\). Summing h with weight \(1/(h\varphi(h))\) and \(j_0\) with the same \(P_0^{-2\theta}\) gain bounds the main count in a prime-height dyad by \(O(D V^\chi/(t^2 P_0^{2\theta}))\). For \(D\le X^{1/2}\), or \(p\le\sqrt D\), use the same negligible height bounds as in §17. Otherwise \(t\asymp L\) in \(O(L)\) dyads and their total main count is
\[
                             O(D(\log L)^\chi/(L P_0^{2\theta})).
\]
The unweighted error counts have exponent at most \(1/2+\mu+(\beta+\theta+1)/K_0+o(1)\) in P by the same field sum without the q²h recurrence factors. This is strictly below \(1-2\mu\) by the choice of \(K_0\), so the endpoint error after summing through \(p\le D^{1/(1-2\mu)+o(1)}\) saves a fixed power in D. The proposed endpoint (105) makes their combined count \(o(Z)\). This proves the integer-anchor statement.

For either prime-constrained variant, use the same Dirichlet-GRH low-b transfer as §17, with the rough correction \(b/\varphi(b)\ll1\); (106)–(107) gave the needed \(o(1)\) normalized recurrence bound. For high \(X^\delta<b\le S/2\), fix h and use \(d\le2hB\) in each \(B<b\le2B\) dyad. The prime-q tail now gives \(O(hB V^\chi/(Pt))\), canceling the h in the main denominator after weighting by \(1/B\). Summing h,j0 and the \(O(L)\) prime-height dyads with \(t\asymp L\), the weighted count per compressed-rank band is
\[
                     O\left(\frac{\log(2H_0)(\log L)^\chi}
                                      {L P_0^{2\theta}}\right)+O(X^{-\epsilon_0})
\]
for some \(\epsilon_0>0\); the latter follows from the strict unweighted error exponent just proved, using \(d\le H_0 B\), \(H_0=X^{o(1)}\), and dividing by B. Brun--Titchmarsh's high-b harmonic denominator therefore gives normalized loss
\(O(\log(2H_0)(\log L)^{\chi+1}/P_0^{2\theta})+o(1)=o(1)\). Larger b and nonreduced classes use the endpoint bound, as earlier.

This extension isolates the small-prime support of the unselected residual index factor as a further genuine direction of actual-phase control. It does not cover all intermediate-index shapes or the unrestricted high first-phase tail.


## 19. Ordinary true-period extension of the mixed intermediate-index families

Here the same named Dedekind ERH as in Sections 16–18 is assumed. Use the parameters, exact linked drop \(h\), and intermediate-index menu (90) of §17, or either component branch of §18, with the same error margins (95) and (104). In particular the linked drop and the prime divisor q may vary with the actual row. Let
\[
 \sigma=\frac{1-2a}{2-2a},\qquad L=\log X,
\]
and use \(Z=S\) on the common integer anchor or \(Z=S_j\) on either of the separate prime-constrained anchor families. The following are **ordinary square** exclusions, with true lifted period \(T=pd\).

For every family of §17 described in (91)–(94) and the corresponding cases of (99), all actual ordinary square owners satisfying that family can be deleted through
\[
 T\le U=o\!\left(
 \frac{Z^{1/\sigma} L^{3/\sigma}}
      {(\log L)^\chi W(L)^{1/\sigma}}\right),                         \tag{108}
\]
at relative cost \(o(1)\) on each of these anchors, for both signs at once. The same holds for the small-component branch of §18 (with \(w=k_1 b\)). Here \(W(L)\) means exactly the scale in (99) at \(t=L\), i.e., use \(u=L/\log P_0\), \(V=1+\log u\) in that expression. The previous tame recurrence cost \(O(\beta)+o(1)\) need not be spent for this ordinary-only statement.

For the large-component branch of §18, at \(p\ge P_0^{K_0}\) with \(K_0\) chosen there (or enlarged), the ordinary square exclusion instead holds through
\[
 T\le U=o\!\left(
 \frac{Z^{1/\sigma} L^{2/\sigma}P_0^{2\theta/\sigma}}
      {(\log L)^\chi}\right),                                       \tag{109}
\]
with no compressed-rank-factor restriction, again at relative cost \(o(1)\).

These are endpoint bounds for actual lifted phases, not distribution assumptions about the first phase. They can reach strictly superquadratic true periods: \(a=.14,\ \mu=.16\), for example, gives \(1/\sigma=43/18>2\), with a fixed positive field-error margin obtained by choosing the remaining parameters small. The permitted index \(i=qk\le q^2 V^\chi\) can be balanced around \(p^{.30}\), as in §17. The previously imposed linked-drop, factor-count/smooth-component hypotheses and the selected-divisor window still apply; this theorem does not claim that actual primes in each numerical shape must exist.

### 1. Endpoint bounds by true period

At \(P\le p<2P\), the condition \(pd\le U\) gives
\[
 i=(p-1)/d\gg P^2/U,\qquad q\gg P/(U V^\chi)^{1/2}.
\]
Together with \(q\ge P^a\), the prime-q sum in (96) now satisfies
\[
 \sum_{\substack{q\ge P^a,\ q\gg P/(U V^\chi)^{1/2}\\q\ \mathrm{prime}}}
 \frac{f_5(q)}{q^2\varphi(q)}
 \ll \frac1t \min\{P^{-2a},UV^\chi/P^2\}.                            \tag{110}
\]
Indeed the elementary prime tail of \(q^{-3}\) is \(O(Q^{-2}/\log Q)\), and the effective lower cutoff \(Q\ge P^a\) has \(\log Q\gg_a t=\log P\). The h sum in this **unweighted** count, with weight \(f_5(h)/(h\varphi(h))\), is bounded by its convergent full sum. For the small-component branch of §18 the extra \(k_0\) weight is also absolutely summable there. The adaptive harmonic estimates (99), after the sieve and the j sum, consequently bound the dyadic main count by
\[
 \ll \frac{W(t)}{t^3}\min\{P^{1-2a},UV^\chi/P\}.                    \tag{111}
\]

All the horizons proposed in (108)–(109) are at most \(X^{1/\sigma+o(1)}\), since \(Z=X^{1-o(1)}\), \(P_0\asymp L^\alpha\), and \(W(L)\) and its reciprocal have at most logarithmic powers in X. In proving an \(o(Z)\) count we may directly discard the ranges \(U\le X^{1/2}\) or \(p\le X^{1/4}\): the first gives \(p\le U\le X^{1/2}\), and the second has at most \(X^{1/4}\) primes.

Otherwise \(t\asymp L\) uniformly on every relevant prime-height dyad. In fact \(i\le q^2V^\chi\le p^{2\mu+o(1)}\), so \(T=pd\ge p^{2-2\mu-o(1)}\), giving
\[
 p\le U^{1/(2-2\mu)+o(1)}=X^{O(1)}.
\]
The dyadic parameters \(V\) and \(W(t)\) are comparable to their scales at \(L\) in every case of (99). In particular \(V\asymp\log L\). Thus the sum of (111) over all height dyads is bounded by
\[
 \frac{W(L)}{L^3}
   \sum_P \min\{P^{1-2a},U(\log L)^\chi/P\}
 \ll \frac{U^\sigma(\log L)^{\chi\sigma} W(L)}{L^3}.                 \tag{112}
\]
The last geometric sum is bounded at its real pivot
\(P_*=(U(\log L)^\chi)^{1/(2-2a)}\): below the pivot sum the increasing power \(P^{1-2a}\), above it the decreasing power \(U(\log L)^\chi/P\). This avoids an extra factor L from counting all prime-height dyads with the same upper bound.

In §17 the unweighted field/sieve errors per height dyad cost at most \(P^{E_0}(\log P)^K\), with
\(E_0=1/2+\mu+\beta+\xi+\eta\); for the small-component branch of §18 add \(\theta\) to \(E_0\). Summing to the maximal height gives
\[
 O(U^{E_0/(2-2\mu)+o(1)}).
\]
The strict margins (95), (104) imply \(E_0<1-2\mu\), and hence
\[
 E_0/(2-2\mu)
 <(1-2\mu)/(2-2\mu)
 <(1-2a)/(2-2a)=\sigma .
\]
So these errors save a fixed power in U and are \(o(Z)\) throughout (108), also allowing the lower cutoff \(U\ge X^{1/2}\). Inserting (108) into (112) proves that the entire number of candidate primes is \(o(Z)\).

For §18's large-component branch use the direct mixed field without the rough sieve, summing \(h\) with its convergent \(1/(h\varphi(h))\) weight and \(j_0>P_0^\theta\) with the \(P_0^{-2\theta}\) gain. The unweighted main term in the height dyad is now
\[
 \ll \frac{\min\{P^{1-2a},UV^\chi/P\}}{t^2 P_0^{2\theta}}.
\]
The same geometric sum gives
\[
 \ll \frac{U^\sigma(\log L)^{\chi\sigma}}{L^2 P_0^{2\theta}}.
\]
As in (107), the unweighted error exponent in P is at most \(1/2+\mu+(\beta+\theta+1)/K_0+o(1)\), strictly below \(1-2\mu\) for \(K_0\) sufficiently large. Thus it too saves a fixed power relative to \(U^\sigma\). This gives the endpoint \(o(Z)\) count for (109); no statement about the low range \(P_0<p<P_0^{K_0}\) in this branch is added here.

### 2. Transfer to actual ordinary phases

The recurrence contribution is easier than for the tame phases of §§17–18. Every candidate prime in either family has a prime divisor q of i in the fixed polynomial window \(p^a\le q\le p^\mu\). Even forgetting *all* other restrictions, it splits in the field \(K_q\) of (75). Summing (75) over the prime-q choices bounds the distinct primes in any height dyad by
\[
  \ll P^{1-2a}/(\log P)^2+P^{1/2+\mu}
  \ll P^{1-\varepsilon_1}                                           \tag{113}
\]
for a fixed \(\varepsilon_1>0\). For ordinary p greater than \(P_0\), the compressed true period on the anchor is \(T/(d,M)\ge p\), since \(p\nmid M\); for each sign there is at most one compatible phase in this compressed modulus. On the integer anchor the normalized recurrence is therefore bounded by the sum of (113) divided by P over dyads \(P\ge P_0/2\), which is \(o(1)\). The additional one per phase is precisely covered by the endpoint estimates just proved.

On each prime-constrained family, handle \(p\le X^\eta\) for a small fixed \(\eta<1/2\) by the Dirichlet-GRH prime AP bound in the corresponding compressed phase, as in §16. The total absolute error is \(O(X^\eta\sqrt X L^K)=o(S_j)\); reduced main class weights are at most \(1/\varphi(T/(d,M))\ll \log\log(3p)/p\), and the power-saving tail (113) still sums to \(o(1)\). Nonreduced classes cost at most one prime per phase. For \(p>X^\eta\) the raw integer recurrence divided by \(S_j\) has at most the extra factor \(S/S_j\ll L\), absorbed by the power saving in X. The endpoint terms are \(o(S_j)\) by (112) or its large-component analogue. A union over both fixed signs only multiplies constants. This finishes the actual-phase proof.

Neither (108) nor (109) includes unrestricted residual-index shapes, arbitrary linked drops, or arbitrary high first phases. Both are partial ordinary-square screens for fixed shifts, conditional on the named ERH.


## 20. Large linked drops of arbitrary shape: ordinary periods beyond the general ERH horizon

For this section use \(s\in\{0,1\}\), either signed shift \(c=3,-3\), and put
\[
 d=\operatorname{ord}_p(2),\qquad b_s=\operatorname{ord}_p(-2^sc),\qquad
 e_s=d/b_s .
\]
At every actual contact \(p\mid 2^n+c\) these are well-defined and \(e_s=\gcd(d,n+s)\). In particular the order-drop value is intrinsic to the supporting prime and sign/link, even though the contact row may vary. The following uses **named Dedekind ERH**, but makes no hypothesis on the residual index \(i\), no small-drop restriction or roughness requirement, and no assumption that actual first phases are equidistributed.

Fix \(0<\lambda<1/4\) and \(2\lambda\le\mu<1/2\); write
\[
 r_0=\max(1-\lambda,1/2+\mu),\qquad
 \sigma_1=\frac{2r_0}{r_0+2+2\lambda},\qquad
 \sigma_2=\frac{2}{3+2\mu},\qquad
 \sigma_*=\max(\sigma_1,\sigma_2).
                                                                    \tag{114}
\]
Among the primes supporting the chosen sign, restrict to the actual linked-drop branch
\[
                              e_s\ge p^\lambda .                   \tag{115}
\]
The number of such primes having \(pd\le U\) is \(O(U^{\sigma_*})\). More particularly, the choice
\[
 \lambda=(\sqrt3-1)/4,\qquad\mu=2\lambda
\]
gives \(r_0=\sqrt3/2\), the two exponents in (114) coincide, and
\[
                       \sigma_*=\frac2{2+\sqrt3}<\frac9{16}.         \tag{116}
\]
Thus, on the growing anchor of Section 16 and each separate prime-constrained variant of Section 9, one can delete **all genuinely ordinary square contacts** in (115) through the true period horizon
\[
                       pd\le o(Z^{(2+\sqrt3)/2}),                   \tag{117}
\]
for the specific choice (116), with \(Z=S\) or \(S_j\) as appropriate, at relative cost \(o(1)\). This includes arbitrary exact linked drops and arbitrary anchor compression gcd, not merely the earlier menu \(e_s\le P_0^\beta\). Both links and both signs may be screened at once. More generally \(\sigma_*\) and \(o(Z^{1/\sigma_*})\) work for every fixed admissible pair of constants in (114).

The same ordinary conclusions hold for unanchored integer or prime exponent rows with \(Z=X\) or \(X/\log X\), respectively, and with any growing lower prime cutoff \(p>B(X)\to\infty\). As usual the small fixed primes of the growing-anchor construction are already screened. The assertion concerns the large-drop branch (115), not all ordinary primes; the bound does not require every permitted order shape to occur.

### 1. The divisor-or-large-prime split for the linked drop

For any integer \(e_s\ge p^\lambda\), there is either an integer divisor r with
\[
                          p^\lambda\le r\le p^\mu,                 \tag{118}
\]
or a prime divisor greater than \(p^\mu\). Indeed, if a prime factor belongs to (118), take it as r. Otherwise, in the absence of a prime factor above \(p^\mu\), all prime factors are less than \(p^\lambda\); multiply prime factors with multiplicity until first reaching \(p^\lambda\). The product is at most \(p^{2\lambda}\le p^\mu\). In the second alternative we have the stronger inequality \(e_s>p^\mu\), and no sparsity of the remaining factors is needed.

In (118), the target \(v=-2^s c\) has order \(b_s\) and hence is an \(i e_s\)-th power modulo p, where \(i=(p-1)/d\). In particular it is an r-th power, and \(r\mid p-1\). Thus p splits completely in
\[
                  F_r=\mathbb Q(\zeta_r,(v^2)^{1/r}).
\]
Using the positive square removes any sign issue. Its degree is \(\gg r\varphi(r)\): over the cyclotomic subfield, if the positive r-th root of \((v^2)^j\), \(j\bmod r\), lies in that subfield, the pure-radical argument of Section 6 implies that the rational radical degree is at most two. The valuation at 3 of \((v^2)^j\) is \(2j\), so \(r\mid4j\); the kernel has at most four elements. The log root discriminant is \(O(\log(2r))\), by the same relative-binomial and cyclotomic tower estimate as in (75). We assume Dedekind ERH also for these fields (they are subfields of the corresponding two-generator fields when the latter are taken at level \(r\)). Equivalently the smoothed prime-ideal estimate used for (75) applies here with the present degree. It bounds the split primes in \(P\le p<2P\) by
\[
                 O\!\left(\frac{P}{r\varphi(r)\log P}+\sqrt P\right).
\]
Summing the integer divisors allowed in (118), and using
\(\sum_{r\ge R}(r\varphi(r))^{-1}\ll 1/R\), gives at most
\[
                    O(P^{1-\lambda}/\log P+P^{1/2+\mu})
                    =O(P^{r_0})                                  \tag{119}
\]
candidate primes in each height dyad for this first alternative.

### 2. Use the actual target order, not just the splitting condition

For \(pd\le U\) in the height dyad \(P\le p<2P\), (115) implies
\[
                       b_s=d/e_s\ll U/P^{1+\lambda}.
\]
All supporting primes with \(b_s\le B\) divide the product of nonzero integers \(\prod_{1\le j\le B}(v^j-1)\), whose log absolute size is \(O(B^2)\). Thus the actual primes in this dyad number \(O(U^2/(P^{2+2\lambda}\log P))\); if the bound on \(b_s\) is below 1, there are simply no primes. Combine this with (119) and drop the harmless logarithm for the first alternative:
\[
                  N_1(P,U)\ll\min(P^{r_0},U^2/P^{2+2\lambda}).
\]
The height sum is geometric about the pivot \(P_*=U^{2/(r_0+2+2\lambda)}\). Summing the increasing first power below it and the decreasing second power above it gives \(O(U^{\sigma_1})\).

In the second alternative \(e_s>p^\mu\) gives \(b_s\ll U/P^{1+\mu}\), so the same marker argument and the trivial prime bound give
\[
                  N_2(P,U)\ll\min(P,U^2/P^{2+2\mu}).
\]
Its geometric height sum, about \(P_*=U^{2/(3+2\mu)}\), is \(O(U^{\sigma_2})\). Neither argument uses an upper bound on the shape or arithmetic complexity of the complementary factor of the linked drop. The two alternatives exhaust (115), proving (114). At the displayed choice of \(\lambda,\mu\), direct substitution uses \(r_0=1/2+\mu=\sqrt3/2\) and gives (116).

For comparison, the earlier unrestricted conditional ordinary endpoint has count exponent \(9/16\), whereas this new large-drop sublist has count exponent \(2/(2+\sqrt3)\). The new horizon exponent \(1+\sqrt3/2\) is larger than \(16/9\), but is not a replacement for the unrestricted conditional count on the remaining small-drop sublist.

### 3. Ordinary actual-phase transfer, independent of the drop shape

Every ordinary square owner \(p>P_0\) has true period \(T=pd\). On the common anchor \(n\equiv-s_0\bmod M\), write \(h'=(d,M)\) and \(b'=\operatorname{ord}_p(-2^{s_0}c)\); the anchor shift \(s_0\) need not equal the link s selected in (115). For a compatible phase we have \(b'\mid d/h'\), and \(p\nmid M\). Thus its compressed true period is \(T/h'\ge p b'\), and its normalized integer recurrence cost is at most a constant times \(1/(p b')\). The elementary target-order reciprocal estimate (42) for the fixed base \(-2^{s_0}c\) bounds the sum above \(P_0/2\) by a negative power of \(P_0\). This is valid for either \(s_0=0,1\), by the same marker proof. The additional one per compatible phase is \(o(Z)\) by (114) at \(U=o(Z^{1/\sigma_*})\).

For either prime-constrained family, reduced classes at \(p\le X^\eta\) for fixed \(\eta<1/2\) use the same Dirichlet-GRH AP estimate as in §19. There are at most \(X^\eta\) such primes, so their absolute errors are \(o(S_j)\). The normalized main weights are at most \(1/\varphi(T/h')\ll\log\log(3p)/(pb')\), still a summable tail by (42). Nonreduced classes cost at most one prime. At \(p>X^\eta\) the raw recurrence bound above gains a power of X by (42), absorbing \(S/S_j\ll L\); the endpoint is already \(o(S_j)\) for every height. The same argument with \(M=1\) and lower cutoff \(B(X)\to\infty\) gives the unanchored integer and prime variants (there one may also use Brun--Titchmarsh for the low primes). Taking the union over the finitely many links and signs proves the stated simultaneous screens. This remains a partial true-period result and does not exclude unrestricted fixed-shift square owners.


## 21. Direct elimination of every nontrivial ordinary linked drop on high-roughness rows

The large-drop argument admits a stronger form when the drop is bounded below relative to the actual row scale instead of the owner height. In particular, increasing the lower-sieve level in the earlier [dense dual-rough construction](shifted-dual-rough-linked-order-dense-squares.md) lets us screen **every nontrivial linked drop** of ordinary owners on genuine rows, rather than prescribe an index, a small-drop menu, or a factorization condition on that drop. Only the specified new large-owner period range uses named Dedekind ERH, not the row construction.

### 1. A row-scale deletion applicable inside any dense family

Let \(L=\log X\), let \(S=X^{1-o(1)}\) with \(0<S\le 2X\), and fix \(1/5<\epsilon<1/2\). Set \(H=X^\epsilon\). On \(X\le n\le2X\) the number of integer rows admitting an actual **ordinary square** owner of either of \(2^n\pm3\), with at least one of the large linked drops
\[
  e_s=\gcd(d,n+s)=d/\operatorname{ord}_p(-2^sc)\ge H,\quad s=0\text{ or }1,
\]
and with true period
\[
               pd\le U=o(S^{11/6}H^{1/3}L^{7/6}),                   \tag{120}
\]
is \(o(S)\). This is an unconditional-in-the-shape assertion under the named ERH of §20, with no condition on the residual index i, the prime height p, or the factorization of \(e_s\). Since this is an upper bound on all integer rows, it applies inside any selected family of cardinality \(\gg S\).

**Proof.** Put
\[
 Q_*=(S H/L)^{1/3},\qquad R_*=(S/(L H^2))^{1/3},\qquad H R_*=Q_*.
\]
Our strict margins on \(\epsilon\) ensure \(R_*\to\infty\), \(R_*\le H\) and \(R_*^2\le Q_*\) (indeed the latter two inequalities are equivalent to \(S/L\le H^5\)). Every actual drop \(e_s\ge H\) either has an integer divisor \(r\in[R_*,Q_*]\) or has a prime factor \(>Q_*\), by the same greedy product argument as in §20. The second alternative has \(e_s>Q_*\).

Here \(p> d\ge e_s\ge H\), so for every relevant prime-height dyad \(P\le p<2P\) one has \(t=\log P\asymp_\epsilon L\), uniformly when \(U\) satisfies (120), a polynomial-size horizon. The divisor branch forces splitting in the rank-one target field \(F_r\) of §20. The uniform smoothed ERH split count there applies to every r in the indicated range: \(\log r=O(\log P)\) since \(P\ge H/2\) and \(Q_*=X^{O(1)}\); if \(r\ge2P\) there is no compatible prime in the dyad. Its sum over the possible **integer** divisors r gives
\[
                            O(P/(R_* L)+\sqrt P Q_*).
\]
Independently, the actual target order satisfies \(b_s=d/e_s\le U/(PH)\). The nonzero target marker product therefore bounds these primes by \(O(U^2/(P^2 H^2 L))\). Combine the two estimates, using
\(\min(A+B,C)\le \min(A,C)+\min(B,C)\).
The first geometric sum balances \(P/(R_* L)\) against \(U^2/(P^2H^2 L)\); the second balances \(\sqrt P Q_*\) against the same marker bound. They give, respectively,
\[
   O\left(\frac{(U/(H R_*))^{2/3}}{L}\right),\qquad
   O\left(U^{2/5}Q_*^{4/5}H^{-2/5}L^{-1/5}\right).                 \tag{121}
\]
These estimates remain valid if a pivot falls outside the actual allowed height range, since extending the geometric sums only enlarges them.

For the large-prime-factor alternative \(e_s>Q_*\) use \(b_s\le U/(P Q_*)\) and the trivially available prime bound \(P/\log P\). The same geometric balance gives
\[
                           O((U/Q_*)^{2/3}/L).                    \tag{122}
\]
At \(U_0=(S L)^{3/2}Q_*=S^{11/6}H^{1/3}L^{7/6}\), all three upper bounds (121)–(122) equal \(O(S)\), using \(H R_*=Q_*\) and \(Q_*^3=S H/L\). Thus \(U=o(U_0)\) gives \(o(S)\) candidate **primes**, for both alternatives, regardless of whether their square phase actually exists. If \(U<H\) there are no candidates and the assertion is trivial.

For each actual ordinary square owner its row phase modulo \(pd\) is unique for the chosen sign. The raw recurrence contribution to the number of rows is bounded by \(O(X\sum_{p>H}1/(pd))\). Since \(d\ge\operatorname{ord}_p(-c)\), the elementary target-order bound (42) gives \(O(XH^{-1/2}/\log H)=o(S)\) (the same argument works for either fixed sign, with \(-c\) in place of \(-2c\)). The remaining at most one row per prime costs \(o(S)\) by (121)–(122). The finite union over both chosen links and signs only multiplies constants. This proves (120).

### 2. A dense family in which every nontrivial linked drop satisfies the lower bound

Take any fixed \(1/5<\epsilon<1/4.3\), for example \(\epsilon=.22\). Put
\[
 P_0=\lfloor c_0\log\log L\rfloor,\quad
 M_0=\operatorname{lcm}(1,\ldots,P_0)^2,\quad z=X^\epsilon,\quad
 V_z=\prod_{\substack{3\le \ell<z,\ \ell\ \mathrm{prime}\\\ell\nmid M_0}}
                                  (1-2/\ell),\quad S=(X/M_0)V_z ,
\]
with fixed small \(c_0>0\) as in the [earlier dual-rough construction](shifted-dual-rough-linked-order-dense-squares.md). In particular \(M_0=(\log L)^{2c_0+o(1)}\) and \(S=X L^{-2+o(1)}\).

We can now take this larger power-roughness \(z\) while retaining a fixed positive fraction of S genuine rows \(n\equiv1\bmod M_0\) with \(n,n+1\) squarefree and no odd prime factor less than z (in either neighbor). Indeed write \(n=1+M_0u\) in the dyadic interval. For odd \(\ell\nmid M_0\) the two forbidden residues of u are distinct; for \(\ell\mid M_0\) both neighbors already have the safe residues 1 and 2. The prime 2 divides \(M_0\) to exponent at least 2, so \(n\) is odd and \(v_2(n+1)=1\). For squarefree moduli k supported on the sifted primes, the CRT remainder in the count of simultaneous forbidden residues is at most \(2^{\omega(k)}\).

To enlarge the power-roughness in the lower bound, use the dimension-two Diamond–Halberstam–Richert lower sieve. The precise standard form is Theorem 9.1 of Diamond–Halberstam, as stated in [Franze–Kao, almost-prime values of reducible polynomials at prime arguments](https://arxiv.org/abs/1812.11280), equations (19)–(20): for sieve level \(D\), dimension 2, and ratio \(v=\log D/\log z\), the lower main term is the sifted product times \(f_2(v)-o(1)\), and the additive remainder is bounded by
\[
                   2\sum_{k<D,\ k\mid P(z)}4^{\omega(k)}|r_k|.
\]
The lower function is positive for \(v>\beta_2\); the published comparison table in [Franze, Sifting limits for the Lambda-square-Lambda-minus sieve](https://arxiv.org/abs/1012.3809), Table 1, gives the DHR parameter \(\beta_2=4.266\ldots<4.3\). Choose any fixed \(\tau\) with \(4.3\epsilon<\tau<1\), and use \(D=X^\tau\). The dimension bound is uniform in \(M_0\): the product of \((1-2/\ell)^{-1}\) over a prime range with \(\ell\nmid M_0\) is at most that over the full range \(\ell\ge3\), which satisfies the usual dimension-two inequality by Mertens with an absolute constant. Omitting primes only strengthens that inequality. Thus the \(o(1)\) in the lower main term is uniform here. The remainder is
\[
            O\left(\sum_{k<X^\tau}8^{\omega(k)}\right)
                     \ll X^\tau(1+\log X)^7=o(S),
\]
by \(8^{\omega(k)}\le\tau_8(k)\) and the elementary divisor mean bound. Since \(\tau/\epsilon>4.3\), the lower sieve yields \(\gg_\epsilon S\) actual rows. Any nonsquarefree neighbor remaining has a prime square factor with prime at least z (the dyadic valuation already equals 0 or 1). The elementary union bound over such prime squares in either neighbor, on the full interval of integers, is \(O(X/z+\sqrt X)=o(S)\). This proves the larger-roughness row assertion unconditionally.

All \(p\le P_0\) are non-owners on these rows, as in the previous construction: \(2^n\pm3\equiv2\pm3\bmod p^2\) for odd \(p\le P_0\), and the residues are \(5,-1\), squarefree; the prime 2 cannot divide the fixed values.

We can retain the earlier unrestricted ordinary screens simultaneously. To apply the previous upper-phase sieve and its square-clearance proof, take a smaller fixed power \(z_1=X^{\epsilon_1}\) with \(\epsilon_1>0\) sufficiently small for that result. The stronger-roughness rows are a subset of those satisfying its weaker roughness condition in the same progression, and the two product normalizations \(S=(X/M_0)V_z\) and \(S_1=(X/M_0)V_{z_1}\) satisfy \(S_1\asymp_{\epsilon,\epsilon_1}S\) by Mertens (all primes dividing \(M_0\) are below both cutoffs eventually). The upper loss bounds \(o(S_1)\) for the specified ordinary-square ranges in Section 2 of the linked dual-rough note are therefore \(o(S)\) here. In particular the earlier unrestricted true-period horizon \(o((S\log S)^{5/3})\) unconditionally, or \(o((S\log S)^{16/9})\) under the named two-generator ERH, and the optional moderate-index horizon \(o((S\log S)^2)\), can still be imposed. This does not require using a large lower-sieve parameter also in the shorter upper-phase progressions.

Now on these rows the identities \(e_0=\gcd(d,n)\), \(e_1=\gcd(d,n+1)\) show that **every** actual linked drop with \(e_0>1\) or \(e_1>2\) has at least one odd prime factor \(\ge z=H=X^\epsilon\). Apply (120) to delete the ordinary owners with either of these nontrivial drops. Under named ERH we are left with \(\gg S\) distinct actual rows on which
\[
 \text{any ordinary square owner with }pd\le o(S^{11/6}X^{\epsilon/3}L^{7/6})
 \quad\text{must have}\quad e_0=1,\ \ e_1\in\{1,2\}.                \tag{123}
\]
This holds simultaneously for both signs of the same fixed shifted power, without assuming any factor-count property on the owner. The horizon in (123) is \(X^{11/6+\epsilon/3-o(1)}\) for a slowly decreasing little-oh factor, e.g. \(X^{1.9066\ldots-o(1)}\) at \(\epsilon=.22\). The elementary large-roughness construction is the reason **all** nontrivial drops meet the large-drop threshold here.

We do not assert that either of n and \((n+1)/2\) can additionally be required to be prime at this large roughness level, nor that the fully primitive linked branch or the unrestricted common-Wieferich branch admits this new period cutoff. They remain genuine unresolved square-owner obstructions; no fixed-shift squarefree-infinitude solution is claimed.


### 3. Prime-divisor version, and an unconditional higher range for composite rough drops

On the particular high-roughness rows in the preceding construction the large-drop condition has additional information: if \(e_0>1\) or \(e_1>2\), the drop itself has an odd prime divisor \(q\ge H=z\). This gives one more logarithmic improvement in (120), without imposing any extra restriction on the selected rows or the residual index.

Take \(Q_1=(S L H)^{1/3}\), which exceeds H for \(H=X^\epsilon,\ 1/5<\epsilon<1/4.3\). Either \(e_s\) has an odd prime divisor \(H\le q\le Q_1\), or \(e_s>Q_1\). In the former case use (119) for each prime q rather than every integer r; the upper prime-count estimate for the tail of \(q^{-2}\) gives the dyadic height count
\[
                 O(P/(H L^2)+\sqrt P\, Q_1/L).
\]
All relevant \(p>H\) and the period horizon is polynomial in X, so the logarithms in this count are uniformly comparable to L. The target marker bound is still \(O(U^2/(P^2H^2L))\); for the alternative \(e_s>Q_1\) it is \(O(U^2/(P^2Q_1^2L))\). The same three geometric sums as in (121)–(122) now give
\[
 O\left(U^{2/3}H^{-4/3}L^{-5/3}
       +U^{2/5}Q_1^{4/5}H^{-2/5}L^{-1}
       +(U/Q_1)^{2/3}L^{-1}\right).
\]
These are \(o(S)\) when
\[
 U=o\!\left(\min\{(S L)^{11/6}H^{1/3},\, S^{3/2}H^2L^{5/2}\}\right).
\]
The second argument of the minimum exceeds the first by a growing power of X since \(\epsilon>1/5\). The raw recurrence from §21 is unchanged. Hence on the actual rough rows (123) holds with the larger conditional horizon
\[
                           U=o((S L)^{11/6}H^{1/3}),                \tag{124}
\]
using the same named Dedekind ERH.

There is also an independent **unconditional** conclusion if the nontrivial drop has at least r distinct odd prime divisors (fixed integer \(r\ge1\)). Its squarefree large-prime shape on the selected rows gives \(e_s\ge H^r\). Now use no Kummer count whatsoever, just the elementary target marker count with \(b_s\le U/(P H^r)\), and the trivial prime bound. The height-dyad minimum is
\[
             \ll L^{-1}\min(P,U^2/(P^2H^{2r})).
\]
Its geometric sum about \(P=(U/H^r)^{2/3}\) is \(O((U/H^r)^{2/3}/L)\), so the endpoint is \(o(S)\) at
\[
                            U=o((S L)^{3/2}H^r).                   \tag{125}
\]
The preceding raw recurrence holds since \(p\ge e_s\ge H^r\ge H\). This construction and deletion use no ERH. Simultaneous use of finitely many such bounds is allowed. At \(\epsilon=.22\), the two-large-prime branch thus has an unconditional ordinary period exponent \(1.94\), and the three-large-prime branch has a superquadratic exponent \(2.16\), both with the explicit slowly varying endpoint (125). The statement for a given r only concerns owners whose actual order drop has r such factors; for r=2,3 this is a nonempty allowed order shape since products of r primes of size \(X^{.22+o(1)}\) can fit inside \(n+s\). It imposes no restriction on the cofactor of the large drop. This is not an assertion that any such owner must occur.

One can therefore confine the remaining **nontrivial** ordinary drops to a single large odd prime (and possibly one factor of 2) below the higher two-factor period horizon. The fully primitive and common-Wieferich branches are not resolved.


## 22. Primitive and powerful-drop unsaturation inside genuine rough-core rows

The sharp upper mass in §8 can be preserved even after imposing substantial additional roughness on the anchor core and the disjoint adjacent neighbor. This treats the primitive linked drop on actual rough-core families, not by intersecting unrelated density statements. We use named Dedekind ERH for the polynomial-index menu exactly as in §8; the underlying integer row construction and the generic ordinary-period screens are unconditional.

Take the growing anchor \(P_0=\lfloor L^\alpha\rfloor\), \(M=\operatorname{lcm}(1,\ldots,P_0)^2\), \(L=\log X\), \(S=X/M\), and choose either fixed \(s=0,1\). Sample \(n=M u-s\in[X,2X]\). Put
\[
 w=M u+(1-2s),
 \qquad
 (\log L)^2\le Y=\log z,\qquad Y^2=o(L\log P_0).
\]
Thus if \(s=0\) the disjoint neighbor is \(w=n+1\), while if \(s=1\) it is \(w=n\). Impose that **both u and w are squarefree and all their prime factors are at least z**. This is a rough fixed-core construction, not a statement that \(n,n+1\) themselves are both fully rough (one of them contains M).

For each prime \(\ell<z\) the forbidden residues of u number
\[
 \omega(\ell)=
 \begin{cases}
  1,&\ell\mid M,\\
  2,&\ell\nmid M.
 \end{cases}
\qquad
 V(z)=\prod_{\ell<z}(1-\omega(\ell)/\ell),
 \qquad S_* = S V(z).
\]
In particular the prime 2 forces u odd, \(w\) is automatically odd, and
\[
                   V(z)\asymp\frac{\log P_0}{Y^2},
                         \qquad S_*=X^{1-o(1)}.                    \tag{126}
\]

Retain the menu \(\mathcal H\) and exponent hypotheses (25), (27) of §8, except strengthen their mass condition to
\[
                            C_* A_{\mathcal H}<\alpha^3,            \tag{127}
\]
where the certified constant is \(C_*<.651\) from (26). Then a positive fixed relative proportion of \(S_*\) genuine rows have the stated rough-core shape and no actual tame contact for either sign with
\[
 e_s=h\in\mathcal H,\quad h\le P_0^\beta,\quad i\le d^\tau,
                     \qquad d\le D=o(S_*L\log P_0).                \tag{128}
\]
The same conclusion holds with \(h=1\) alone, \(\tau<1/3\), including all primitive linked contacts in that index range. For example \(\mathcal H=\{1\}\), \(\alpha=.97\) gives a substantial margin in (127); the powerful-integer menu coprime to 6 also satisfies (127) for \(\alpha=.97,\beta=.2,\tau=.15\) by \(C_*A_{\mathcal H}<.791\). The exclusion bounds are square-owner-independent first-power statements in the stipulated families, hence need no assumption on common-Wieferich rarity.

On the very same rows one can also enforce the previously established generic ordinary-square screens through \(pd\le o((S_*\log S_*)^{5/3})\) unconditionally, or \(pd\le o((S_*\log S_*)^{16/9})\) under the named two-generator ERH, the ordinary height cutoff \(p\le o(S_*\log S_*)\), and the optional moderate-index cutoff \(pd\le o((S_*\log S_*)^2)\). Here the statement about the generic ordinary sublists alone does not depend on \(\mathcal H\); the simultaneous polynomial-index tame statement (128) still uses ERH. The endpoint in (128) has no extra \(\exp(-L^\gamma)\) rank loss of the earlier separate prime-constrained variants. The roughness may be, for example, \(z=\exp(L^\delta)\), \(0<\delta<1/2\), or \(z=\exp(\sqrt L(\log L)^\delta)\) for \(0<\delta<1/2\).

### 1. Construct the rough-core candidates and count their actual phases

The residue counts above follow from the invertibility of M modulo \(\ell\nmid M\); these primes are \(>P_0\), so the two forbidden residues are distinct and admissible. For \(\ell\mid M,\ w\equiv\pm1\), only u can fail. There is one or two forbidden residues at each prime, and therefore for a squarefree product k of sieve primes the CRT remainder in any interval of u is at most \(2^{\omega(k)}\). The dimension-two product condition is uniform in M: all weights are at most \(2/\ell\) for odd primes, and the exceptional factor at 2 is bounded. Mertens gives (126); in particular the primes \(\le P_0\) contribute a one-dimensional product and the primes \(P_0<\ell<z\) a two-dimensional product with bounded Euler corrections.

Use the two-sided DHR sieve as in §21, with level \(S^{1/2}\). The ratio \(\log D_{\rm sieve}/\log z\) tends to infinity, so its upper and lower product coefficients both tend to one (the functions \(F_2(v),f_2(v)\to1\), as stated in [Franze–Kao](https://arxiv.org/abs/1812.11280), eq. (23)). Its remainder is \(O(S^{1/2}(1+\log S)^7)=o(S_*)\) as before. Consequently the roughness candidate count is \((1+o(1))S_*\). Removing the nonsquarefree u,w costs \(o(S_*)\): their square factors must have primes \(\ell\ge z>P_0\), and \(\ell\nmid M\). In the u interval, divisibility of w by \(\ell^2\) fixes one u residue, so the union bound for both forms is \(O(S/z+\sqrt X)=o(S_*)\). Notice that the main term of this union bound is S/z, **not** X/z, since it is counted in the actual core parameter. The resulting count is still \((1+o(1))S_*\).

For use in upper phase estimates, consider any single u residue class modulo \(t\le S/2\). Its length in the u interval is \(N=S/t+O(1)\). If the residue forces a forbidden prime factor \(\ell\mid t\) below the applied cutoff, then it contains no admissible candidate. Otherwise, for all sieve primes not dividing t, the same CRT weights \(\omega(\ell)\) apply to the parameter within the progression. In particular an upper sieve to any cutoff \(z_1\le z\) has product
\[
 V(z_1)E(t;z_1),\qquad
                  E(t;z_1)=\prod_{\substack{\ell\mid t\\\ell<z_1}}
                                      (1-\omega(\ell)/\ell)^{-1}.   \tag{129}
\]
We only use estimates for rough candidates; the squarefree restrictions can be dropped in an upper bound.

For arbitrary t and bounded \(z_1\), \(\omega(\ell)/\ell\le2/\ell\) at odd primes and the factors at the lowest primes are bounded. The elementary max-prime-reciprocal argument gives
\[
 E(t;z_1)\ll (\log\log(3t))^2.
\]
If instead \((t,M)=1\), \(t\le S=X^{1-o(1)}\), every possible omitted prime exceeds \(P_0\), and we have the sharper uniform bound
\[
                            E(t;z_1)\le \alpha^{-2}+o(1).           \tag{130}
\]
To see this, replace \((1-2/\ell)^{-1}\) by \((1-1/\ell)^{-2}\) with total multiplicative error \(1+o(1)\) since \(\sum_{\ell>P_0}\ell^{-2}=o(1)\). For omitted primes \(P_0<\ell\le2L\), Mertens bounds the product by \((1+o(1))(\log(2L)/\log P_0)^2=\alpha^{-2}+o(1)\). For \(\ell>2L\) dividing t the sum of reciprocals is at most \(O(L/(\log(2L)\,2L))=o(1)\). This proves (130) for every cutoff \(z_1\).

For low moduli \(t\le X^\eta\), any fixed \(\eta<1\), use full \(z\), sieve level \(N^{1/2}\), and \(N=X^{1-\eta-o(1)}\) or larger. The DHR upper function tends uniformly to one, and the CRT remainder \(O(N^{1/2}(1+\log N)^7)\) is negligible relative to \(N V(z)\) uniformly in these classes. Thus the upper count of candidates in the compatible phase is
\[
                     (1+o(1))\,\frac{S_*}{t} E(t;z).              \tag{131}
\]

For every other \(t\le S/2\), use instead
\[
                 z_1=\min(z,N^{\epsilon_1}),
\]
where \(\epsilon_1>0\) is a fixed small constant and again use level \(N^{1/2}\). The upper sieve coefficient is bounded (the ratio is \(\ge 1/(2\epsilon_1)\)); the same CRT remainder is \(o(NV(z_1))\) for large N, since \(V(z_1)\gg(1+\log z_1)^{-2}\). For bounded N use the trivial bound of O(N) with a fixed constant. The dimension-two product inequality above gives
\[
             \frac{V(z_1)}{V(z)}\ll_{\epsilon_1}
                       \max\left(1,\frac{Y^2}{\log^2(2N)}\right)
\]
(with the empty product interpretation for \(z_1<2\)). Thus a uniformly valid bound on the relative upper phase count is
\[
 \frac{\#\{\text{rough-core candidates in phase}\}}{S_*}
    \ll \frac{E(t;z_1)}{t}
                        \max\left(1,\frac{Y^2}{\log^2(2S/t)}\right).
                                                                    \tag{132}
\]
The harmless rounding in N is bounded since \(S/t\ge2\). In particular the full roughness need not be used in the short upper-phase progressions.

### 2. Positive margin for actual primitive/prescribed-drop phases

For any selected actual tame contact in (128), set \(b=d/h\). By the unsaturated exact compression of §8, \((d,M)=h\), \((b,M)=1\), so the compatible tame phase specifies one class for u modulo \(t=b\). The lower cutoff \(b>P_0\) and the coprimality needed in (130) are therefore automatic; this is an exact actual-phase restriction, not merely an assumption about the ambient support.

For \(b\le X^\eta\), (131) and (130) bound the normalized sum of phase counts by \((\alpha^{-2}+o(1))\sum 1/b\). The sharp both-sign total harmonic mass in (30)–(31), applied to the same menu, is at most
\[
 (1+\epsilon_s+o(1))\frac{\vartheta}{\log(1+\vartheta)}
                \frac{C_* A_{\mathcal H}}{\alpha}.
\]
The polynomial-index remainder has a vanishing harmonic tail under (27). Thus for the low phases the total relative loss is bounded by
\[
 (1+\epsilon_s+o(1))\frac{\vartheta}{\log(1+\vartheta)}
                   \frac{C_* A_{\mathcal H}}{\alpha^3}.
\]
By (127), choose small enough fixed \(\vartheta,\epsilon_s\) so that this is strictly below one for large X.

For \(X^\eta<b\le S/2\), with fixed \(\eta>0\) small, the existing compressed-rank band count from §8 (also (40) in §9) bounds the number of candidate primes in a dyad \(B<b\le2B\) by
\[
                              O(B/(L\log P_0)).
\]
Indeed over this high-rank range \(\log B\asymp L\), the polylog-index rough-rank count has this main term, and its power-saving absolute errors and the high-index terms (31) are smaller. The hypotheses (25), (27) ensure all those bounds; a dyad is a bounded number of the earlier fixed-ratio bands. The compressed-rank modulus b is rough, so (130) and the adaptive upper bound (132) give, in dyads \(S/2^{j+1}<b\le S/2^j\), normalized cost
\[
                    O\left(\frac{1+Y^2/j^2}{L\log P_0}\right)
                       \quad(j\ge1).
\]
There are \(O(L)\) bands; their total costs \(O(1/\log P_0 + Y^2/(L\log P_0))=o(1)\). This is why the roughness restriction \(Y^2=o(L\log P_0)\) is used, rather than the much stronger subpower gap in d from the prime-constrained variant.

For \(b>S/2\) each compatible class contains at most three anchor rows before imposing roughness, and the same endpoint candidate count proved in §8 is \(o(S_*)\) at \(d\le D=o(S_* L\log P_0)\). In fact for \(D\ge X^{1/2}\) its main term is \(O(D/(L\log P_0))\) and its absolute errors save a fixed power in D or X; for smaller D the elementary prime-height bound there is already power-saving. Here \(D\le X\) eventually because the anchor M grows by a stretched exponential of L. This proves the tame positive-margin deletion. The relative fraction remains positive after the previously negligible squarefree deletion.

### 3. Ordinary screens on the same rough-core candidates

Every \(p\le P_0\) is a non-owner on the anchor, since the odd prime square residue of \(2^n+c\) equals that at the fixed \(-s\) exponent (for \(s=0\) the values are \(4,-2\), for \(s=1\) the doubled numerators are \(7,-5\)). The prime 2 never divides an actual value at the large positive exponents.

For ordinary \(p>P_0\), a compatible square phase has period \(T=pd\); in the core parameter \(u\) the compressed period is \(t=T/(d,M)\), which is at least \(p b_s\) for the fixed target order \(b_s=\operatorname{ord}_p(-2^s c)\). This is the same elementary congruence compression as in §16. For \(p\le X^{\eta_0}\), with fixed small \(\eta_0<1/4\), we have \(t\le p^2\le X^{2\eta_0}\), so (131) applies. The normalized upper count is \(O((\log\log(3p))^2/(p b_s))\). The rank-one target-order reciprocal tail (42), which absorbs this iterated-log factor, makes the total \(o(1)\) since \(P_0\to\infty\).

For \(p>X^{\eta_0}\), the raw recurrence count on the anchor is \(O(S/(p b_s))\) per compatible phase, plus one. After division by \(S_*\) its tail is still \(o(1)\) by (42) because \(S/S_* \ll Y^2/\log P_0=X^{o(1)}\). The additional one per prime is \(o(S_*)\) from the generic ordinary endpoint counts at the stated true-period, height, or moderate-index horizons. These counts do not rely on the roughness of the rows. Thus all these ordinary deletions can be made simultaneously with (128) at no cost to its fixed positive margin. A finite union over the two signs is already included in the mass coefficient for tame phases and is harmless in the ordinary tail bounds.

This is a screen of the fully primitive linked subbranch and prescribed powered-drop menus with the stated residual-index restriction on actual rough-core rows; no bound for unrestricted primitive indices or high first phases is claimed.


## 23. Translating the primitive screen to the third link on polynomially rough actual rows

The rough-core screen of §22 can be strengthened in two ways: the two genuinely rough forms may be the actual neighbors \(n,n+1\) rather than a large anchor core, and a third linked-order restriction then holds for the same rows on which both original links have primitive ordinary square contacts. The roughness cutoff can be polynomial while retaining a strict sieve margin, by a small exact certificate for the DHR functions. This is an additional restriction on the actual fully primitive subbranch, not an exclusion of all such contacts.

Write \(d=\operatorname{ord}_p(2),\ i=(p-1)/d\), and, for a contact \(p\mid 2^n+c\), \(c\in\{3,-3\}\), set
\[
 e_j=\gcd(d,n+j),\qquad
 b_j=d/e_j=\operatorname{ord}_p(-2^jc),\qquad j=-1,0,1.
\]
The order of a rational target is understood modulo \(p\), which here is always coprime to 6. Fix \(\alpha=.999\), \(P_0=\lfloor(\log X)^\alpha\rfloor\), \(M=\operatorname{lcm}(1,\ldots,P_0)^2\), \(S=X/M\), \(L=\log X\), and use the **translated anchor**
\[
             n=M u+1\in[X,2X],\qquad w=(n+1)/2=(M/2)u+1 .
\]
Impose that n and w are both squarefree and have no prime factor below \(z=X^\epsilon\). Thus n is odd and \(v_2(n+1)=1\); no roughness condition is imposed on the core u. Define
\[
 V(z)=\prod_{P_0<\ell<z}(1-2/\ell),\quad
 S_*=S V(z)\asymp S(\log P_0/L)^2=X^{1-o(1)},\quad
 D=S\exp\{-L/(\log P_0)^{1/3}\}.
\]
The product is over primes. The exact candidate sieve weights are zero at primes at most \(P_0\), and two distinct forbidden residues at every larger prime.

The following three separate parameter choices are allowed, all under the named Dedekind ERH already used in §8 and §21.3. Each supplies \(\gg S_*\) actual rows; in the sign-specific row the tame screen is only for \(c=3\).

| Rough exponent \(\epsilon\) | Tame menu at \(e_{-1}=h\), \(d\le D,\ i\le d^\tau\) | Both-sign nontrivial ordinary period screen |
| --- | --- | --- |
| .175 | both signs, \(h=1,\ 0<\tau<1/3\) | \(U=o((S_*L)^{3/2}X^{.350}L)\) |
| .160 | both signs, \(h\le P_0^{1/5}\) powerful and coprime to 6 (including 1), \(\tau=.15\) | \(U=o((S_*L)^{3/2}X^{.320}L)\) |
| .214 | \(c=3\), the same powerful menu and \(\tau=.15\) | \(U=o((S_*L)^{11/6}X^{.214/3})\) |

In the right column, every actual **ordinary** square owner \(p^2\mid2^n+c\), with \(T=pd\le U\), must have
\[
                              e_0=1,\qquad e_1\in\{1,2\}.           \tag{133}
\]
Here \(U\) may be chosen equal to the displayed bound times any factor tending sufficiently slowly to zero. The corresponding power exponents are \(1.85-o(1)\), \(1.82-o(1)\), and \(1.904666\ldots-o(1)\). The generic ordinary true-period and height screens of §22 remain valid, with the same \(S_*\), and all screens hold simultaneously within each row of the table.

For the tame menu in the middle column, **no actual first-power contact** of the indicated sign(s) has the specified \(h,d,i\). In particular, every ordinary owner in the right-column horizon and with \(i\le d^\tau\) must have \(e_{-1}>1\) for the first row, or must lie outside the indicated powerful h menu for the other rows and indicated signs. The rank cutoff is automatic here: \(d^2<T\le U\le X^{1.905}\) for large X, while \(D=X^{1-o(1)}\). Thus these are additional actual restrictions on the fully primitive original two links throughout the extended ordinary-period branch. They impose no claim about common-Wieferich owners without the stated tame hypotheses.

### 1. The third linked-order mass is exactly the same

For the anchor \(n\equiv1\bmod M\) use \(j=-1\), so \(M\mid n-1\). At an actual contact with \(h=e_{-1}\le P_0^\beta\), the exact compression in §8 gives
\[
              (d,M)=h,\quad b=d/h,\quad (b,M)=1.
\]
For the menus above \(h,b\) are coprime to 6. The case \(b=1\) would require \(p\) dividing the numerator of \(-c/2-1\), so for \(p>3\) only \(p=5,c=3\) is possible, with rank 4, incompatible with \(h\) coprime to 6. Thus \(b>P_0\). The compatible actual tame phase is one residue class of u modulo b.

The mixed field for the third link is
\[
            F=\mathbb Q(\zeta_{ih},2^{1/i},(-c/2)^{1/(ih)}).
\]
In the degree proof (15), the integer valuation vector of the product representing a kernel relation is \((hu-v,v)\) at 2 and 3. The same real-radical argument forces \(ih\mid2v\) and \(ih\mid2(hu-v)\), hence \(i\mid2u\); exactly the same possible quadratic factors occur, with the two target squareclasses interchanged relative to \(j=0\). As \(d\) is odd and 3-free, 2 is a square modulo p and \(i\) has the same parity and 3-adic eligibility as in §8. The two target conductors alongside 8 are still \(3,24\) for \(c=3\), and \(12,24\) for \(c=-3\), since \(-c/2\) has squareclass \(-2c\). With both square-root possibilities present (i even), the kernel factor \(k_{i,c}\) is the same as in §8. The exact degree formula, the odd-b subtraction, the unramified cyclotomic sieve disjointness at \(\ell\ge5,\ell\nmid ih\), and the same summed errors (29) and (31) therefore all hold unchanged.

For clarity about discriminants of these rational-radical fields, after adjoining any sieve cyclotomic roots of unity, the field in question is a subfield of a compositum with radical generators \(2^{1/(ih)}\) and \((-c)^{1/(ih)}\), both fixed integer bases. The same binomial tower root-discriminant bound \(O(\log(2ihj'))\) for the logarithmic root discriminant applies, with \(j'\) the cyclotomic sieve modulus; passing to a subfield cannot increase the root discriminant. This avoids an erroneous coefficient-height loss from clearing the denominator of the rational radical by a growing power of 2.

Thus the both-sign harmonic main coefficient (30) and high-rank band count (40) are valid with \(s=-1\). In the third (positive-shift-only) row of the table use instead the positive-sign part \((7/32)P_5\) of the combined \((3/4)P_5\) coefficient in §8. Its constant \(C_+\) is \(7C_*/24<.190\); the powerful menu satisfies \(A_{\mathcal H}<1.214\) from (25) and its following example. We use ERH for the polynomial-index ranges, including the original constraints (27) on \(\beta,\nu,\tau\). For \(h=1\) alone this is \(\tau<1/3\). The chosen powerful menu has \(\beta=1/5,\nu=1/2,\tau=.15<1/6\), as required.

### 2. Certified finite DHR margin

The DHR definitions and monotonicity in Franze–Kao, [arXiv:1812.11280](https://arxiv.org/abs/1812.11280), equations (19)–(25), give the upper function \(F=F_2\) and lower \(f=f_2\). The sigma function \(\sigma=\sigma_2\) and its delay recursion are given in Booker–Browning, [arXiv:1511.00601](https://arxiv.org/abs/1511.00601), equation (7), §5.2.3–4. Their [certified ancillary table](https://arxiv.org/src/1511.00601v3/anc/dhr.html) gives \(5.35<\alpha_2<5.36,\ 4.26<\beta_2<4.27\). Recall \(\sigma\) increases, \(F\) decreases and \(f\) increases, and
\[
\begin{split}
 \sigma(x)&=x^2/C\quad(0\le x\le2),\qquad C=8e^{2\gamma_E},\\
 [x^{-2}\sigma(x)]'&=-2x^{-3}\sigma(x-2)\quad(x>2),\\
 F(x)&=1/\sigma(x)\quad(0<x\le\alpha_2),\qquad f(x)=0\quad(0<x\le\beta_2),\\
 [x^2F(x)]'&=2x f(x-1)\quad(x>\alpha_2),\\
 [x^2f(x)]'&=2x F(x-1)\quad(x>\beta_2).
\end{split}
\]
We need only the coarse constant bounds \(25.37<C<25.39\) (from \(0.57721<\gamma_E<0.57722\) and elementary exponential series bounds). The following integer-arithmetic certificate gives directed rational bounds at \(x=5.7,6.2,4.65\):
\[
 \frac{f(5.7)}{F(5.7)}>.693,\qquad
 \frac{f(6.2)}{F(6.2)}>.838,\qquad
 \frac{f(4.65)}{F(4.65)}>.237.                                   \tag{134}
\]
Use grid \(x_j=j/1000\) and scale \(B=10^{12}\). Lower and upper sequences respectively enclose \(B\sigma(x_j),BF(x_j),Bf(x_j)\). On the sigma update, integrate the derivative between neighboring grid points and bound \(\sigma(t-2)\) by its two endpoints: the integral of \(2t^{-3}\) is \(x_{j-1}^{-2}-x_j^{-2}\). Between \(\alpha_2\) bounds use the monotone decrease of F and the monotone increase of \(x^2 F(x)\), the latter following on the initial interval from the sigma equation and afterward from the F equation. For the transition at \(\beta_2\), a lower sum beginning at 4.27 and an upper sum beginning at 4.26 bound the integral starting at the actual \(\beta_2\). The F and f updates use the integral of \(2t\) and the monotonicity of the delayed other function. The code is self-contained (JavaScript BigInt arithmetic, no floating-point operations) and checks the three displayed rational bounds:

```js
const W=1000n, B=10n**12n;
const sl=[],su=[],Fl=[],Fu=[],fl=[],fu=[];
function down(a,b) {
  if(a<0n||b<=0n) throw Error("invalid enclosure");
  return a/b;
}
function up(a,b) {
  if(a<0n||b<=0n) throw Error("invalid enclosure");
  return (a+b-1n)/b;
}
for(let j=0;j<=6200;j++){
  const i=BigInt(j), i2=i*i, last=(i-1n)**2n, dd=i2-last;
  if(j<=2000){
    sl[j]=down(B*i2*100n,W*W*2539n);
    su[j]=up(B*i2*100n,W*W*2537n);
  } else {
    sl[j]=down(i2*sl[j-1]-dd*su[j-2000],last);
    su[j]=up(i2*su[j-1]-dd*sl[j-2001],last);
  }
  if(j===0){Fl[j]=0n;Fu[j]=0n;}
  else if(j<=5350){
    Fl[j]=down(B*B,su[j]); Fu[j]=up(B*B,sl[j]);
  } else if(j<=5360){
    Fl[j]=down(5350n**2n*Fl[5350],i2); Fu[j]=Fu[5350];
  } else {
    Fl[j]=down(last*Fl[j-1]+dd*fl[j-1001],i2);
    Fu[j]=up(last*Fu[j-1]+dd*fu[j-1000],i2);
  }
  fl[j]=j<=4270?0n:down(last*fl[j-1]+dd*Fl[j-1000],i2);
  fu[j]=j<=4260?0n:up(last*fu[j-1]+dd*Fu[j-1001],i2);
}
for(const [j,a] of [[5700,693n],[6200,838n],[4650,237n]]){
  if(1000n*fl[j]<=a*Fu[j]) throw Error("margin failed");
  console.log(j,fl[j].toString(),Fu[j].toString());
}
```

The three output pairs are respectively \(821415772719,1185042568544\); \(912162422155,1087548141580\); \(359243038679,1511076036987\). The sentinel at j=0 in the F array is never read in a delayed update. All directed divisions have positive denominator and nonnegative numerator; the integer recurrence and monotone integral bounds prove the rigor of the certificate independently of software approximation libraries.

Set the sieve level exponent \(\tau_s=.999\) and low phase exponent \(\eta=.0002\). For the three choices of \(\epsilon\), both \(\tau_s/\epsilon\) and \((1-\eta)\tau_s/\epsilon\) strictly exceed \(v_*=5.7,6.2,4.65\), respectively. With the small additional fixed tolerances in (30), the bound
\[
                \alpha^{-3} C A_{\mathcal H}
                                    < f(v_*)/F(v_*)                 \tag{135}
\]
has positive margin in each row, where \(C=C_*\) for the two-sign rows and \(C=C_+\) in the sign-specific row. Indeed \(C_*<.651\), \(\alpha=.999\), and the powerful menu bound \(A_{\mathcal H}<1.214\) yield the respective strict upper bounds \(.653,\ .794,\ .232\), all below (134). In the first row take \(A_{\mathcal H}=1\).

### 3. Apply the finite margin on the actual translated rough rows

The two forms \(n=M u+1,\ w=(M/2)u+1\) are both 1 modulo every odd prime dividing M, and both odd because \(M/2\) is even. For \(\ell>P_0\), the two roots in u are distinct, since equality of the roots would force \(1=2\bmod\ell\). Thus the claimed sieve weights hold. Mertens and \(\sum_{\ell>P_0}1/\ell^2=o(1)\) give the displayed estimate for \(V(z)\). The uniform dimension-two product condition follows exactly as in §22, since omitting small primes only decreases local weights.

With sieve level \(S^{\tau_s}\), the two-sided DHR formula has a relative error tending to zero on the scale \(S_*\), since the CRT remainder weighted by \(4^{\omega(k)}\) is bounded by \(O(S^{\tau_s}(1+\log S)^7)\) and the coefficient error tends to zero. Therefore at least \((f(v_*)-o(1))S_*\) candidate rows satisfy the roughness. Remove nonsquarefree n or w at a cost \(O(S/z+\sqrt X)=o(S_*)\) by the same direct root count at \(\ell^2\ge z^2\) as §22. 

For each compatible selected tame phase of u modulo \(b\le X^\eta\), apply the full roughness sieve with progression length \(N=S/b+O(1)\), sieve level \(N^{\tau_s}\), and cutoff z. The sieve parameter is eventually at least \(v_*\), by the strict inequality above. Its error is negligible relative to \(NV(z)\) uniformly in these phases, since \(N\ge X^{1-\eta-o(1)}\). The product omission factor is at most \(\alpha^{-2}+o(1)\) by (130), as \(b\) is coprime to M. Hence the normalized sum of these low-phase upper counts is at most
\[
 (F(v_*)+o(1))(\alpha^{-2}+o(1))
 (1+\epsilon_s+o(1))\frac{\vartheta}{\log(1+\vartheta)}
                       \frac{C A_{\mathcal H}}{\alpha}
\]
using (30)–(31) for the third link just proved. By (135) one can choose the fixed tolerances to keep this strictly below \(f(v_*)\).

For \(X^\eta<b\le D\), use the adaptive upper cutoff \(\min(z,N^{\epsilon_1})\) and the same argument as (132), with fixed sufficiently small \(\epsilon_1>0\). It gives the valid relative bound \(O(b^{-1}\max(1,L^2/\log^2(2S/b)))\), since \(E(b;z_1)\le\alpha^{-2}+o(1)\). The band count (40) holds for the same menu. Grouping in dyads \(S/2^{j+1}<b\le S/2^j\), the total cost is
\[
 O\!\left(\sum_{j\ge j_{\min}}^{O(L)}
                      \frac{1+L^2/j^2}{L\log P_0}\right)
    =O\!\left(\frac1{\log P_0}+
                       \frac{L}{j_{\min}\log P_0}\right)=o(1),
\]
where \(j_{\min}\gg L/(\log P_0)^{1/3}\) by the chosen cutoff D. There is no high-modulus endpoint term: \(D<S/2\), and \(N\ge \exp(L/(\log P_0)^{1/3})\). Thus the tame screen and squarefree candidate shape hold together on \(\gg S_*\) rows, rather than by intersecting unrelated positive-density subsets.

### 4. Actual ordinary periods on these same rows

The translated anchor clears every \(p\le P_0\) for square contacts: for odd p it contains the full period modulo \(p^2\), because \(M\) is divisible by \(p(p-1)\); the values at \(n=1\) are 5 and \(-1\), neither divisible by any prime square. The prime 2 cannot divide \(2^n+c\). For ordinary \(p>P_0\), a compatible square phase has compressed period \(t=pd/(d,M)\) in u, and \(b_{-1}=d/e_{-1}\) divides \(d/(d,M)\) for every actual compatible contact. Therefore \(t\ge p b_{-1}\). The elementary rank-one reciprocal tail (42) holds also for the rational target \(-c/2\), by using the nonzero numerator products \(\prod_{1\le b\le B}((-c)^b-2^b)\) in its dyadic log-budget proof. 

For \(p\le X^{\eta_0}\), where \(\eta_0>0\) is any sufficiently small fixed constant, \(t\le p^2\le X^{2\eta_0}\); the full polynomial roughness upper sieve above has bounded F coefficient and the omission factor \(O((\log\log(3p))^2)\) as in (129). Hence the normalized recurrence cost is bounded by the tail \(\sum_{p>P_0} O((\log\log(3p))^2/(p b_{-1}))=o(1)\). For \(p>X^{\eta_0}\), the raw anchor count per phase is \(O(S/(p b_{-1})+1)\); the first terms collectively are \(o(S_*)\) by the same tail, because \(S/S_*\) grows only polylogarithmically. The endpoint one per prime is \(o(S_*)\) for the generic ordinary-period, height and moderate-index screens of §22 unchanged. This establishes their compatibility with the new rough rows.

Now if \(e_0>1\) or \(e_1>2\), the roughness of n,w forces the corresponding e to have an odd prime divisor \(q\ge H=X^\epsilon\); the squarefree conditions imply in fact its only possible small prime factor is one factor of 2 for \(e_1\). For an ordinary square owner with this property, use the prime-divisor count in §21.3, with \(S_*\) in place of its candidate size and \(H=X^\epsilon\). Its proof applies unchanged for every fixed \(0<\epsilon<1/2\) by retaining the minimum displayed just before (124), rather than substituting \(\epsilon>1/5\). Indeed \(Q_1=(S_* L H)^{1/3}>H\), and the alternative is an odd prime \(q\in[H,Q_1]\) or an order drop exceeding \(Q_1\). Every supporting p is \(>H\); all logarithms in the dyadic count for \(pd\le U\) are comparable to L. The target-root split count and the actual target-order marker use \(j=0\) or \(j=1\), while the recurrence uses the translated anchor \(b_{-1}\), independent of which link supplied q. The latter recurrence tail above is negligible since \(p>H\).

The endpoint count of §21.3 is therefore \(o(S_*)\) whenever
\[
       U=o\left(\min\{(S_* L)^{11/6}H^{1/3},
                                  \ S_*^{3/2}H^2 L^{5/2}\}\right). \tag{136}
\]
For \(\epsilon=.175,.160\) the second argument is asymptotically smaller by a fixed power of X (and equals \((S_* L)^{3/2}H^2 L\)). For \(\epsilon=.214\) the first is smaller by a fixed power. These are exactly the right-column horizons, proving (133) and retaining the strict tame margin already established. The ordinary screen can include both signs even in the sign-specific tame row, since it costs only \(o(S_*)\) for both signs.

The same unconditional multiple-large-prime factor screen (125) also applies on each chosen row family at \(U=o((S_*L)^{3/2}H^r)\) for any fixed r distinct odd large factors of either of the original linked drops. These are restrictions on actual contacts on the selected rows. In particular none proves that all square owners have been excluded, and no fixed \(\pm3\) squarefree-infinitude conclusion follows.


## 24. The opposite translated link excludes a full 2-primary drop menu for the positive shift

For the fixed shift \(c=3\) there is a stronger menu on the opposite translated anchor \(n\equiv-2\bmod M\). It eliminates all sufficiently small (potentially growing) 2-power linked drops, and a larger explicit menu admitting powerful odd factors. In particular the remaining actual ordinary square contacts through an extended true-period horizon must have one of specified nonprimitive third-link shapes even though the original two links have their minimal possible drops on the rough rows.

Retain \(P_0,M,S,L,\alpha=.999,\tau_s=.999,\eta=.0002\) of §23. Instead sample
\[
             n=M u-2,\qquad v=n/2=(M/2)u-1,\qquad w=n+1=M u-1 ,
             \qquad n\in[X,2X].
\]
Require v and w squarefree and all their prime factors at least \(z=X^\epsilon\). Both are odd, and in particular \(v_2(n)=1,\ n+1\) is odd. The sieve product \(V(z)\), normalized size \(S_*=S V(z)\), and tame horizon \(D=S\exp\{-L/(\log P_0)^{1/3}\}\) are exactly as in §23. Define the third linked drop
\[
                         e_2=\gcd(d,n+2),
        \qquad b_2=\operatorname{ord}_p(-12)=d/e_2
\]
at every actual contact \(p\mid 2^n+3\).

Here are two choices, under the same named Dedekind ERH, on separate families of \(\gg S_*\) actual rows.

* With \(\epsilon=.175\), exclude every actual tame contact of \(c=3\) with \(h=e_2\le P_0^\beta\) a power of 2 (including 1), \(d\le D,\ i\le d^\tau\). One may take any fixed \(0<\tau<1/3\) by choosing the fixed \(\beta>0\) sufficiently small. For both signs, all ordinary square owners with \(pd\le U=o((S_*L)^{3/2}X^{.350}L)\) satisfy \(e_0\in\{1,2\}, e_1=1\).
* With \(\epsilon=.160,\ \beta=.2,\ \tau=.15\), exclude every actual tame contact of \(c=3\) with \(h=e_2\le P_0^\beta\) of the form \(h=2^a3^b k\), where \(a\ge0,\ b=0\) or \(b\ge4\), and k is powerful and coprime to 6 (including \(k=1\)). Again \(d\le D,\ i\le d^\tau\). For both signs all ordinary square owners with \(pd\le U=o((S_*L)^{3/2}X^{.320}L)\) satisfy \(e_0\in\{1,2\}, e_1=1\).

In particular throughout the respective ordinary horizons \(X^{1.85-o(1)}\) and \(X^{1.82-o(1)}\), the rank bound \(d\le D\) is automatic. For \(c=3,\ i\le d^\tau\), an ordinary owner remaining on the first family must have \(e_2>P_0^\beta\) or an odd prime divisor of \(e_2\). On the second family it must have \(e_2>P_0^\beta\), or \(1\le v_3(e_2)\le3\), or a prime \(\ell\ge5\) of exact exponent 1 in \(e_2\). The higher-index branch is not excluded by these tame statements, nor is the unrestricted ordinary high first-phase branch. All generic ordinary screening statements already proved on the polynomially rough rows of §23 remain valid.

### 1. Exact rank factors and the 2-primary coefficient

For a selected contact \(h=e_2\le P_0^\beta\), \(b=d/h\), the exact compression gives \((d,M)=h,\ (b,M)=1\). The case \(b=1\) is impossible: then \(p\mid-13\), so \(p=13,d=12\); on the pure 2-power or prescribed powerful menu with \(b\)-exponent 0 or at least 4, \(h=12\) is not in the menu. (In the rest of this section the letter b in order formulas denotes compressed rank; use \(g\) for the exponent of 3 in h.) Thus \(b>P_0\), which is the crucial rough-rank cutoff. The mixed field is
\[
              F=\mathbb Q(\zeta_{ih},2^{1/i},(-12)^{1/(ih)}).
\]
Its kernel calculation is the same as (15), with the prime valuations \(hu+2v,v\) for paired exponents \((u,v)\). These again force \(i\mid2u,\ ih\mid2v\) in any kernel element. Because the squareclass of \(-12\) is \(-3\), the possible quadratic factors and conductor tests are exactly those for the optimized positive sign \(s=0\) of §§6,10. The unramified cyclotomic sieve extensions, logarithmic root-discriminant bounds, parity and exact-index degree calculations from §§8,11 apply without change. All radical bases are fixed (2 and \(-12\)).

Use the notation of §§10–11
\[
 G=2e^{-\gamma_E}C_2 P_5,\qquad C_*=\tfrac34G<.651,\qquad
 A'_{\mathcal K}=\sum_{k\in\mathcal K} f_5(k)/k .
\]
First take \(h=2^a k\), k coprime to 6 and \(b\) automatically odd and 3-free. Then \(v_2(d)=a\), \(3\nmid d\). The target \(-12\) has odd order b, so \((-3/p)=1\), and \(p\equiv1\bmod3\). Thus \(3\mid i\). The following coefficients in units of \(G\) include the exact b odd condition and the exact base-order factor for 2 where appropriate; the latter is (47), applicable when i is even.

* \(a=0\): d odd and 3-free, so §8's positive-sign coefficient is \(7/32\).
* \(a=1\): for odd i, \(p\equiv3\bmod4\) and the exact base order implies \((2/p)=-1\), so \(p\equiv3\bmod8\). Its density relative to F is at most \(1/4\) by the same argument as §10: the cyclotomic base is unramified at 2 and the square-root kernel 2 makes its extension F odd degree over the base. Thus the old parity-normalized odd-i coefficient \(3/8\) is halved to \(3/16\). For even i, \(v_2(i)=1\) is impossible (p would be \(5\bmod8\) despite 2 having square residue), and the \(v_2(i)\ge2\) coefficient \(1/16\) is halved by exact base order. Total \(3/16+1/32=7/32\).
* \(a=2\): for odd i, exact b odd imposes \(p\equiv5\bmod8\), already contained in the usual parity exclusion from \(v_2(p-1)=2\). The mixed kernel is 2 (\(\sqrt{-3}\) is in the base since \(3\mid i\), while no other possible kernel element exists for odd i). The factor \(\varphi(4i)=2\varphi(i)\) for odd i makes the odd-i coefficient \(3/16\). For even i, all \(v_2(i)\ge1\) are allowed for the upper bound; the kernel factor is 4 since \(8\mid ih\), \(3\mid i\). The factor \(\varphi(4i)=4\varphi(i)\), the sum \(\sum_{v_2(i)\ge1}1/(i_2\varphi(i_2))=2/3\) for the 2-part \(i_2\), and the 3-part weight \(3/16\), give coefficient \(1/8\), halved by the exact base-order restriction. Total \(3/16+1/16=1/4\).
* \(a\ge3\): now \(p\equiv1\bmod8\), so 2 is a square, and i must be even by exact rank. The kernel is 4 as in the even branch above, \(\varphi(2^a i)=2^a\varphi(i)\), giving coefficient \((4/2^a)(2/3)(3/16)/2=2^{-a}/4\).

The 2-primary factor calculation is initially for \(k=1\). With k coprime to 6 the parity and 3-adic eligibility and quadratic conductors are unchanged, and the factor \(f_5(k)/\varphi(k)\) bounds the extra sieve/Euler factors for the k-part as in §8. Including the exact-order exclusion for all odd primes in k by (47) multiplies the coefficient by \(\varphi(k)/k\). This applies simultaneously with the exact 2 restriction wherever i is even: use \(J_0=\operatorname{rad}(k)\) or \(2\operatorname{rad}(k)\) as appropriate. All inclusion-exclusion fields have relative degrees J even after adjoining the cyclotomic fields for the other constraints, by §11, so the factors really multiply. Hence the total sum over all \(a\ge0,\ k\in\mathcal K\) has the bound
\[
 G A'_{\mathcal K}\left(\frac7{32}+\frac7{32}
                      +\frac14+\sum_{a\ge3}\frac{2^{-a}}4\right)
                        = C_* A'_{\mathcal K}.                      \tag{137}
\]
In particular all 2-adic powers have been admitted into this positive-sign menu at the same total coefficient as the old two-sign h=1 bound. The h-cap is retained for the uniform summation, not a fixed list of 2-adic exponents.

### 2. Optional high 3-powers in the same menu

For \(h=2^a3^g k,\ g\ge1\), \(3\nmid b\) and \(3\mid d\). The target odd-order condition still requires \(p\equiv1\bmod3\), now automatic from d. Thus the old requirement \(3\mid i\) can be dropped. All the 2-adic cases in the preceding calculation stay unchanged, including the optimised odd-i, \(a=1\) branch. All the relevant cyclotomic bases now automatically contain \(\zeta_3\); the same kernel values hold in the listed cases even when \(3\nmid i\), since the quadratic conductors at 3 already divide the 3-part of ih. 

We must enforce \(v_3(p-1)=v_3(ih)\), since \(3\nmid b\). Adjoining \(\zeta_{3ih}\) to F gives relative degree 3 or 1; if 1 the desired branch is empty, otherwise subtracting the complete-splitting condition gives a factor \(2/3\) in the coefficient. This factor multiplies the odd-b parity coefficient because their cyclotomic extension degrees are 2 and 3 when both are nontrivial. To verify especially the cubic exactness restriction, over any of these enlarged cyclotomic bases the paired valuation vectors for \(F_J\) are \(((h/J)u+2v,v)\) at 2 and 3, represented with common radical exponent ih. The same abelian pure-radical argument forces \(ih\mid 2v\) from the 3-valuation, then \(ih\mid2(h/J)u\), hence \(iJ\mid2u\). Thus there is no hidden cubic kernel from the target \(-12\), even if the base contains \(\zeta_{3ih}\): the only possible kernels are the very same quadratic classes as for \(F\), since the parities of \(iJ\) and i are unchanged under the allowed choices of J. They enter the two kernels identically after enlarging the cyclotomic base, proving \([F_J C:F C]=J\) for each such cyclotomic extension C, including J divisible by 3. If a parity extension is trivial its required nonsplitting branch is empty and all the corresponding upper bounds hold trivially. The same multiplicativity is valid in the optimized \(a=1,\ i\) odd case imposing \(p\equiv3\bmod8\): F and its possible degree-three extension \(F(\zeta_{3ih})\) have odd degree over the cyclotomic base (unramified at 2), and so the degree-four \(\zeta_8\) extension remains disjoint over that base for the residue-density calculation. In every case the added exact base-order exclusion at 3 contributes a further factor \(2/3\) by (47), which also holds after these cyclotomic adjunctions and simultaneously with all the exact restrictions on k and 2.

For clarity the former 3-part weight was \(3/16\) because \(3\mid i\). The new full 3-part sum, including the additional power of 3 in \(\varphi(ih)\), is
\[
 3^{-g}\left(\frac32+\frac3{16}\right)=\frac{27}{16}3^{-g},
\]
using the factor \(\varphi(3^g)=2\cdot3^{g-1}\) when \(3\nmid i\), or the ratio \(3^g\) otherwise. Multiplying by the two additional factors \(2/3\) therefore gives a coefficient at most \(4\cdot3^{-g}\) times the corresponding old coefficient in (137). This proves that allowing \(g=0\) or \(g\ge B_0\ge1\) raises the total bound by at most the multiplier
\[
                        1+\sum_{g\ge B_0}4\cdot3^{-g}
                               =1+6\cdot3^{-B_0}.                   \tag{138}
\]
The exactness argument is for actual ranks; simply dropping the exact-order condition and counting all complete-split primes would not yield (137)–(138).

For powerful k coprime to 6, the product computed in §11 gives \(A'_{\mathcal K}<1.138\) (that section bounds it by \(1.136\exp(101/(100\cdot997))<1.138\)). Taking \(B_0=4\), we obtain
\[
        \alpha^{-3} C_* A'_{\mathcal K}(1+6/81)
            <(.999)^{-3}(.651)(1.138)(1+6/81)<.800.
\]
This is below the certified \(f(6.2)/F(6.2)>.838\) in (134). For pure 2-powers \(A'_{\mathcal K}=1\), \(g=0\) only, the bound is below .653, hence below \(f(5.7)/F(5.7)>.693\). Both leave strict margin for the small fixed sieve tolerances.

These estimates apply with the uniform error sums of §8 and §11. For the pure power-of-2 menu, its counting function is \(O_\nu(Y^\nu)\) for any fixed \(\nu>0\); for each fixed \(\tau<1/3\) one can choose a positive \(\beta\) sufficiently small to meet (27). For the powerful menu with independent powers of 2 and 3 the counting function remains \(O(Y^{1/2})\) by the product of two convergent geometric sums over their powers. Thus \(\beta=.2,\tau=.15\) satisfy the strict (27) conditions. All the extra exact-order inclusion-exclusion count factors \(2^{\omega(h)}\) are \(O_\delta(h^\delta)\) for arbitrarily small fixed \(\delta>0\), absorbed into the power-saving error margin as in §11. The larger-index tail (31) remains valid upon dropping the added exactness exclusions, since \(\sum_h f_5(h)/\varphi(h)<\infty\) over these menus (the 2 and 3 parts give convergent geometric sums). Consequently (29)–(31), (40) hold with the modified constant (137) or (138) and the same tame horizon D of §23.

### 3. Joint transfer on actual rough rows and the ordinary-owner restriction

The two forms v and w equal \(-1\) modulo all primes at most \(P_0\), and their two roots for larger primes are distinct (their leading coefficients differ by a factor 2). Their sieve weights, product, squarefree deletion counts and DHR upper/lower errors are precisely those of §23. The compatible actual phase for \(e_2=h\) is one class of u modulo the compressed rank \(b=d/h\), coprime to M by exact compression. Applying the same full low-phase sieve and adaptive high-phase sieve through \(d\le D\), with the checked margin (137) or (138), proves the stated tame exclusions on \(\gg S_*\) rough rows. This refers to actual phases, not merely ambient splitting primes.

Every small \(p\le P_0\) is again cleared for squares, since the anchor reproduces exponent \(-2\) modulo the full local square period for all odd p, and the two corresponding numerators \(1+4c\) are 13 and \(-11\). For ordinary \(p>P_0\) a compatible square phase on the anchor costs a class modulo \(pd/(d,M)\ge p b_2\) in u. The rank-one reciprocal tail for \(b_2=\operatorname{ord}_p(-4c)\) for either sign follows from (42). The generic ordinary recurrence and endpoint deletions of §23 therefore cost \(o(S_*)\) on these same rows.

If \(e_0>2\) or \(e_1>1\), its corresponding actual order drop contains an odd prime \(q\ge H=z\), because \(n=2v\) with v rough and \(n+1=w\) rough. The exact same prime-divisor large-drop screen (136) applies using j=0 or 1 for the target-order marker and the independent anchor j=2 for the recurrence. Since \(\epsilon=.175\) or .160, the second argument of (136) is asymptotically smaller; the resulting powers are \(1.85-o(1)\) and \(1.82-o(1)\). The extra squarefree constraints ensure that \(v_2(n)=1\), so after deleting the nontrivial large drops the remaining owners have exactly the asserted allowed \(e_0,e_1\) shapes. The deletes cost only \(o(S_*)\) for both signs, even though the simultaneous third-link tame menu here was for \(c=3\) alone. The same unconditional multiple-large-prime factor refinement (125) is retained.

This refinement excludes a larger collection of actual third-link phases for the positive shift, including all unsaturated small pure 2-power drops, but gives no conclusion that arbitrary third-link drops or owner periods cannot occur. In particular it remains a partial fixed-shift result, not a squarefree-infinitude proof.


## 25. Squarefree, typically many-factor compressed ranks on the same translated rough rows

There is an independent strengthening for **all sufficiently small linked drops**, not only the summable menus of §§23–24. It rules out every repeated prime in the compressed rank and the upper moderate-deviation factor-count tail. Together with the lower-tail sieve of §14 this forces genuinely typical factor complexity on the remaining small-drop contacts on the polynomially rough rows. The deletion acts on actual tame phases and is compatible with all the ordinary-period screens just established.

Take either translated anchor of §§23–24, with the same \(M,P_0,S,S_*,D,L\), and write \(s=-1\) or \(s=2\) accordingly. For either sign of \(c\), at a contact set
\[
 h=e_s=\gcd(d,n+s),\quad b=d/h,\quad i=(p-1)/d,\quad
       V(b)=1+\log^+(\log b/\log P_0).
\]
Fix \(0<\tau<1/3\), \(\Lambda_->1/2,\ \Lambda_+>1\). For any sufficiently small fixed \(\beta>0\) there is a deletion of \(O(\beta)+o(1)\) relative to \(S_*\) which removes every actual tame contact at (p>P_0) on these rough rows satisfying
\[
           h\le P_0^\beta,\quad i\le d^\tau,\quad d\le D
\]
and any one of the following properties:
1. \(b\) is not squarefree (the relative cost of this property alone is \(o(1)\));
2. \(\Omega(b)\le V-\sqrt{2V\log V+2\Lambda_- V\log\log V}\);
3. \(\omega(b)\ge V+\sqrt{2V\log V+2\Lambda_+ V\log\log V}\).

For the last two thresholds only sufficiently large V are meant in the displayed formulas; for bounded V one may delete the whole small-drop branch, with cost \(O(\beta)+o(1)\). Integer rounding of each threshold is harmless. Here \(\Omega\) counts with multiplicity, \(\omega\) without multiplicity. The proof below uses named Dedekind ERH, with the same \(\tau,\beta\) strict inequalities as before. The implicit constants of the \(O(\beta)\) term are independent of sufficiently small \(\beta\), so this new deletion may be made after fixing any of the previous strict margins, by taking \(\beta\) small enough. The \(\beta\) in this assertion can be smaller than the larger small-drop bounds used in §§23–24 for specific menus.

Consequently in the extended ordinary-period horizons of those sections, where \(d\le D\) is automatic, every remaining ordinary owner satisfying these small-\(h\) and polynomial-\(i\) bounds must have squarefree b and \(\omega(b)=\Omega(b)\) inside the displayed moderate-deviation window. No statement is made about all typical compressed ranks.

### 1. Uniform arbitrary-h support count with extra divisibility probes

Put \(H_0=P_0^\beta,\ t_0=\log P_0\). We use bands \(B<b\le2B,\ B\ge P_0/2,\ t=\log B\), so \(V=1+\log\max(1,t/t_0)\). For actual contacts in the prescribed anchor, \((d,M)=h\) and \((b,M)=1\) by the same unsaturation argument as §8, regardless of h's particular shape. We may restrict to \(p>P_0\), since all ordinary squares at smaller primes are cleared and the finitely many possible exceptional \(b=1\) primes are bounded as before. The assertion for actual tame contacts here and in this section is restricted to \(p>P_0\); any fixed small tame primes are not being screened. Then \(b>P_0\).

In a given band first take polylogarithmic indices \(i\le(\log(2d))^A\ll t^A\), for fixed \(A\ge3\). The mixed field
\[
              F=\mathbb Q(\zeta_{ih},2^{1/i},(-2^s c)^{1/(ih)})
\]
has degree at least \(i^2h\varphi(ih)/4\), for either translated s by the same valuation proof as §§23–24. It is unramified outside primes of \(6ih\), and the logarithmic root-discriminant estimates used in §13 apply. In particular for the rational target at \(s=-1\) use the subfield bound explained in §23. Adjoining \(\zeta_l\) for a modulus \(l\) supported on primes not dividing \(6ih\) multiplies the degree by \(\varphi(l)\) (cyclotomic disjointness by ramification, equally valid for prime powers). The same logarithmic root-discriminant bound holds with \(ih l\) in place of ih.

Fix small positive \(\eta_1,\eta_2\) with \(\eta_1+\eta_2<1/2\), and then take \(\beta<\eta_1\) sufficiently small that
\[
              1/2+\eta_1+\eta_2+3\beta/2<1,\qquad
              1/2+3\beta/2+(3\tau/2)(1+\beta)<1.                    \tag{139}
\]
These strict inequalities are possible for every \(\tau<1/3\). Use the Rosser rough-rank sieve at level \(B^{\eta_2}\) and cutoff
\[
                   z_0=\min(P_0,B^{\eta_2/(2s_0)})
\]
with fixed sufficiently large \(s_0\). Then \(\log z_0\gg t_0\) uniformly in the bands \(B\ge P_0/2\). All actual b are \(P_0\)-rough. For fixed h,i, if we impose also \(l\mid b\) with all prime factors of \(l\) above \(P_0\) and \((l,i)=1\), use the field \(F(\zeta_l)\) and the sieve extensions \(F(\zeta_l,\zeta_j)\) with squarefree sieve moduli \(j\le B^{\eta_2}\) supported on primes \(\le z_0\) not dividing \(6ih\). These degrees acquire the extra factor \(\varphi(l)\) independently of the sieve factors \(\varphi(j)\), since their prime supports are disjoint. Thus the same upper main-term calculation as (54) bounds the count in the band by
\[
                  O\!\left(\frac{B f_5(ih)}
                  {i\varphi(ih)\,t\,t_0\,\varphi(l)}\right),         \tag{140}
\]
where \(l=1\) is also allowed. For each split-prime count the ERH error is \(O(\sqrt{ihB}\,t^K)\) for a fixed K, uniformly if \(l\le B^{2\eta_1}\). In our uses the number of possible l is \(O(B^{\eta_1})\), even when l itself is a prime square. Summing this absolute error over h,i,l and all sieve moduli gives
\[
                O\big(B^{1/2+\eta_1+\eta_2}
                          H_0^{3/2}t^{K'}\big)=O(B^{1-\xi}t^{K'})
                                                                         \tag{141}
\]
for some fixed \(\xi>0\), by (139) and \(H_0\ll B^\beta\); the polylogarithmic i range only costs a fixed additional power of t. This estimate also holds without l-probes.

Use the bounded mean of \(m f_5(m)/\varphi(m)\) from (56). In particular
\[
 \sum_{h\le H_0}f_5(h)/\varphi(h)\ll\log(2H_0),\qquad
 \sum_{i\ge P_0} f_5(i)/(i\varphi(i))\ll1/P_0.
\]
With \(l=1\), (140) and (141) therefore bound the polylogarithmic-index subbranch \(i\ge P_0\) by a band main term \(O(B\log(2H_0)/(t t_0 P_0))\), plus a power-saving error. The sum of main terms weighted by \(1/B\) over bands up to \(b\le D<X\) is \(O((\log L)/P_0)=o(1)\); indeed the integral in t is \(\int_{t_0}^{L}dt/t\ll\log L\). For the complementary large-index range \(t^A<i\le d^\tau\) (with the original \(\log(2d)\) threshold), the crude main \(O(B\log(2H_0)/t^{A+1})\) and power-saving error from §13(31) hold directly, and the weighted sum is \(o(1)\). We show their actual-phase transfer below. After deleting these subbranches in the selected h/rank family, we may assume \(i<P_0\), so all prime factors \(>P_0\) of b are automatically coprime to \(6ih\).

### 2. No repeated prime in the compressed rank

If \(q^2\mid b\) for a prime \(P_0<q\le B^{\eta_1}\), take \(l=q^2\) in (140). There are at most \(O(B^{\eta_1})\) such probes, and \(\sum_{q>P_0}1/\varphi(q^2)\ll 1/P_0\). Summing (140) over h,i and q gives band main \(O(B\log(2H_0)/(t t_0 P_0))\) again. The errors are bounded by (141). If instead \(q>B^{\eta_1}\), the number of possible b is at most
\[
                   \sum_{q>B^{\eta_1}}\lfloor 2B/q^2\rfloor
                      \ll B^{1-\eta_1} ,
\]
where terms with \(q>\sqrt{2B}\) are zero. Each pair h,i and b determines p exactly from \(p=ihb+1\), so multiplying the last bound by \(H_0 O(t^A)\) gives \(O(B^{1-\eta_1+\beta}t^A)\), power-saving by \(\beta<\eta_1\). This proves the claimed squareful-rank harmonic loss \(o(1)\), including all high-index remainder bands already treated.

### 3. Upper moderate-deviation count

For sufficiently large V in a band put
\[
 \Delta=\sqrt{2V\log V+2\Lambda_+ V\log\log V},\qquad
        R=\lceil V+\Delta\rceil,\qquad k=\lfloor\Delta\rfloor .
\]
The relevant threshold at \(b\ge B\) is at least R, by monotonicity for large V. If \(\omega(b)\ge R\), choose a uniform subset of k distinct prime factors of b and let l be their squarefree product. Its expected logarithm is
\[
       \frac{k}{\omega(b)}\log\operatorname{rad}(b)
                  \le (k/R)\log(2B).
\]
As \(k/R\to0\), Markov's inequality shows that at least half the \(\binom{\omega(b)}k\ge\binom Rk\) subsets have \(l\le B^{\eta_1}\), uniformly for V beyond a fixed cutoff. They give distinct l-probes in (140). As \(i<P_0\) and \(h\le H_0<P_0\), their prime support is automatically disjoint from \(6ih\). There are at most \(O(B^{\eta_1})\) possible probes, so (141) applies.

For the sum of their main weights, using the unrestricted prime lists only as an upper bound,
\[
 \sum_{\substack{l\le B^{\eta_1},\ l\ P_0\text{-rough}\\
                 l\ {\rm squarefree},\ \omega(l)=k}}
           \frac1{\varphi(l)}
 \le \frac1{k!}
              \left(\sum_{P_0<q\le B^{\eta_1}}\frac1{q-1}\right)^k
 \le \frac{(V+O(1))^k}{k!}.
\]
Here the last inequality is Mertens plus the summable difference of \(1/(q-1)\) and \(1/q\); the prime sum over an empty range is zero. Divide the summed upper bound by \(\frac12\binom Rk\). For any fixed additive constant \(K_0\) covering the \(O(1)\) above, the logarithm of the resulting ratio, apart from an absolute factor 2, satisfies
\[
 \log\frac{(V+K_0)^k}{R(R-1)\cdots(R-k+1)}
 \le -\frac{\Delta^2}{2V}+O(1).
\]
Indeed write \(R=V+\Delta+O(1),\ k=\Delta+O(1)\), and sum the elementary inequality \(\log(1+x)\ge x-x^2\) for all sufficiently small \(|x|\) at \(x=(R-r-V-K_0)/(V+K_0)\), \(0\le r<k\). The sum of x is \(\Delta^2/(2V)+O(\Delta/V+\Delta^2/V^2)\), and the sum of \(x^2\) is \(O(\Delta^3/V^2)=o(1)\). Thus the large-V ratio is bounded by \(O(V^{-1}(\log V)^{-\Lambda_+})\). For bounded V use (140) without any probes, with a fixed larger constant. Summing h,i as usual yields the band main count
\[
         O\!\left(\frac{B\log(2H_0)}{t t_0}
                      \frac1{V(1+\log V)^{\Lambda_+}}\right).       \tag{142}
\]
The absolute errors are still (141) even after dropping the dividing multiplicity for their bound, which only enlarges them. The band harmonic sum of (142) is \(O(\log(2H_0)/t_0)=O(\beta)+o(1)\) from the integrable \(dV/[V(1+\log V)^{\Lambda_+}]\). This establishes the upper, rather than lower, typical-factor restriction for unrestricted small h.

### 4. Transfer all three restrictions to the same polynomially rough rows

The lower moderate-deviation branch has band estimate (70) of §14, with \(\Lambda_-\) and a denominator exponent \(\Lambda_-+1/2>1\). It applies to these translated targets by exactly the same mixed-field lower degree bound and logarithmic root-discriminant estimate just used, with no need for the sharper quadratic coefficient. All three bands therefore have the normalized harmonic losses stated above, including \(o(1)\) for nonsquarefree b and \(i\ge P_0\), and \(O(\beta)+o(1)\) for either atypical factor-count tail.

For an actual compatible phase with compressed rank b, \((b,M)=1\) and its u-class modulo b are automatic by exact compression. For \(b\le X^\eta\) the full polynomial roughness upper phase sieve of §23 has a bounded F coefficient and \(E(b;z)\le\alpha^{-2}+o(1)\). Consequently the small-b normalized phase losses are at most a fixed constant times the respective harmonic sums. For \(X^\eta<b\le D\), regroup by dyads \(S/2^{j+1}<b\le S/2^j\), where \(j\ge j_{\min}\gg L/(\log P_0)^{1/3}\). The adaptive upper phase bound is \(O(b^{-1}(1+L^2/j^2))\). In this high range \(t\asymp L,\ V\asymp\log L\); the band estimate (142) or (70), divided by B, is at most
\[
           O\!\left(\frac{1}{L\log L
                           (1+\log\log L)^{\Lambda'}}\right)
\]
with \(\Lambda'=\Lambda_+>1\) or \(\Lambda_-+1/2>1\). Summing against \(1+L^2/j^2\) costs
\[
 O\!\left(\frac{1+L/j_{\min}}
                  {\log L(1+\log\log L)^{\Lambda'}}\right)=o(1).
\]
The corresponding high-band cost for the nonsquarefree and discarded-polylog-i count \(O(B\log(2H_0)/(t t_0 P_0))\) is \(O((1+L/j_{\min})/P_0)=o(1)\). The large-index remainder main \(O(B\log(2H_0)/t^{A+1})\) is smaller still, and all power-saving absolute errors (including (141)) are negligible with even the worst \(O(L^2)\) adaptive loss per band, because here \(B\ge X^\eta/2\). For low B those errors were summable from \(P_0/2\) after division by B. There are no endpoint terms since \(D<S/2\).

The implicit constants in these losses are independent of sufficiently small \(\beta\) with the fixed strict margins (139), just as in §14; hence choose \(\beta\) small after fixing the previous positive margin from (135) or (137)–(138). This removes all three restrictions jointly on the same genuine polynomially rough rows, under the stated ERH, while preserving the already obtained actual ordinary-period bounds and the larger specified tame menus. It still isolates, rather than resolves, the remaining typical compressed-rank and generic high first-hit problem.


### 5. The upper boundary can match the lower boundary: \(\Lambda_+>1/2\)

The squarefree-rank deletion above is unchanged. Independently, the upper-tail result admits the same sharp boundary as the lower-tail result of §14, with the restriction \(\omega(b)\ge V+\Delta\) enlarged to \(\Omega(b)\ge V+\Delta\). Here fix \(\Lambda_+>1/2\) and put \(\Delta=\sqrt{2V\log V+2\Lambda_+ V\log\log V}\) for large V. The actual-phase conclusions of §25 hold with these improved thresholds, by the following upper-tail modification of the already proved adaptive decomposition (65)–(70).

Use the cutoffs \(y_j=B^{\epsilon_0 2^{-j}}\) and the same selection of \(m\mid b,\ q=b/m\), with \(q\) \(y_j\)-rough, \(m\le B^\lambda\), as in §14. The fact that \(b\le2B\) implies
\[
                      \Omega(q)\le C_0 2^j
\]
for a fixed \(C_0>0\), because each prime factor of q exceeds \(y_j\). Thus the upper-tail condition gives \(\Omega(m)\ge V+\Delta-C_0 2^j\), taking V to be the lower band value (monotonic for sufficiently large V). We need a cumulative upper coefficient bound for the m generating series in §14, rather than its cumulative lower coefficient (68). The same factorisation there gives a coefficientwise majorant \(\exp(\bar V w)G(w)\), where \(\bar V=V+K\) for a fixed constant \(K\), \(G\) has nonnegative coefficients, and now
\[
                       G(2)\ll 1 .
\]
Indeed in the product \(\prod_\ell(1-a_\ell w)^{-1}\) of §14, the remaining logarithmic series after removing its linear term has sum at \(w=2\) bounded by \(O(\sum_\ell a_\ell^2)\), since \(a_\ell=O(1/\ell)\) and all \(\ell>P_0\to\infty\). This is uniform over the untilted \(j=0\) case and the tilted \(j\ge1\) case. As in (67), for \(j\ge1\) the upper coefficient bound receives the factor \(\exp(-c_0 2^j)\), while \(j=0\) has no such factor. The factor \(2^j\) in (66) must still be included.

Write \(G(w)=\sum_{\ell\ge0}g_\ell w^\ell\). If \(C_0 2^j+\ell\le\Delta/2\), put \(r=\lceil V+\Delta-C_0 2^j-\ell\rceil\) for the required exponential-series upper tail. For sufficiently large V, \(r-\bar V\ge\Delta/2-O(1)>0\), \(r\asymp V\), and the elementary geometric-tail and Stirling bounds give
\[
 \sum_{k\ge r}\frac{\bar V^k}{k!}
 \le \frac{\bar V^r/r!}{1-\bar V/(r+1)}
 \ll \frac{\exp\big(\bar V-[r\log(r/\bar V)-r+\bar V]\big)}
                 {\sqrt r\,(1-\bar V/(r+1))}.
\]
The prefactor is \(O((\log V)^{-1/2})\). By Taylor's formula for the entropy expression, using \(r-\bar V=\Delta-C_0 2^j-\ell+O(1)\) in this range,
\[
 r\log(r/\bar V)-r+\bar V
 \ge \frac{\Delta^2}{2V}
          -O\!\left(1+\frac{\Delta}{V}(C_0 2^j+\ell)\right).
\]
The cubic remainder \(O(\Delta^3/V^2)\) is \(o(1)\). It follows that the upper-tail sum is bounded by
\[
 O\!\left(\frac{e^V}{V(1+\log V)^{\Lambda_++1/2}}\,
             \exp\!\left(C_1\frac{\Delta}{V}(C_0 2^j+\ell)\right)\right)
\]
for a fixed \(C_1\). Summing this against \(g_\ell\) costs only \(O(1)\), since \(C_1\Delta/V=o(1)\) and \(G(2)\ll1\); summing against the cutoff weights \(2^j\exp(-c_0 2^j)\) for \(j\ge1\) also costs only \(O(1)\) for all sufficiently large V, since \(C_1 C_0\Delta/V<c_0/2\). For \(j=0\) the shift \(C_0\) is fixed.

If instead \(C_0 2^j+\ell>\Delta/2\), bound the exponential-series sum by \(e^{\bar V}\); either \(C_0 2^j>\Delta/4\) or \(\ell>\Delta/4\). In the first case the tilted cutoff-weight tail is \(O(\exp(-c_2\Delta))\) for a fixed \(c_2>0\), with \(j=0\) impossible for large V; in the second case the coefficient tail \(\sum_{\ell>\Delta/4}g_\ell\ll2^{-\Delta/4}G(2)\) has the same type of bound. The complementary full cutoff-weight or coefficient sum is bounded, as before. This contribution \(O(e^V e^{-c_3\Delta})\) is negligible at the required scale.

In conclusion the summed upper exponential coefficients, with all the cutoff weights from (66), are \(O(u/[V(1+\log V)^{\Lambda_++1/2}])\) as \(e^V\asymp u\), the exact analogue of (69), now for the upper tail. The band bound therefore replaces (142) by (70) with \(\Lambda_++1/2\) in the final log factor; its harmonic integral converges for every \(\Lambda_+>1/2\). All the field errors and larger-index treatment of §14 are unchanged by the upper instead of lower coefficient bound. For bounded V take a fixed larger constant and do not impose the coefficient restriction. The low- and high-phase transfers in §25.4 apply verbatim to this band estimate on the polynomially rough rows. This gives the improved upper threshold jointly with the squarefree-rank and lower-tail deletions without assuming independence of actual phases.


### 6. The squarefree-rank deletion alone covers the full larger small-drop cap

For the nonsquarefree-b branch of §25.2 the uniform h cap can be larger than is needed for the \(O(\beta)\) factor-count tails. Because b is \(P_0\)-rough, every such branch has \(b>P_0^2\), hence \(B\ge P_0^2/2\) and \(H_0=P_0^\beta\ll B^{\beta/2}\). In those bands replace \(\beta\) by \(\beta/2\) in all error exponents of (139)–(141), including the high-index error from §13. The large-square-divisor elementary count now saves a fixed power whenever \(\eta_1>\beta/2\), since it is \(O(B^{1-\eta_1+\beta/2}t^A)\). For example \(\beta=.2,\ \tau=.15,\ \eta_1=.12,\ \eta_2=.05\) give strict error exponents
\[
 1/2+\eta_1+\eta_2+3\beta/4=.82<1,\qquad
 1/2+3\beta/4+(3\tau/2)(1+\beta/2)=.8975<1 .
\]
The polylogarithmic \(i\ge P_0\) branch and large-index \(i>(\log(2d))^A\) branch in this proof need only be counted in the nonsquarefree-rank bands \(B\ge P_0^2/2\); their main bounds and normalized actual-phase losses remain \(o(1)\) there by the same estimates of §§25.1 and 25.4. In the \(i<P_0\) branch, the small-square probe disjointness and main weight \(\sum_{q>P_0}1/\varphi(q^2)\ll1/P_0\) are unchanged. Thus the \(o(S_*)\) actual-phase deletion for **all** nonsquarefree b, with arbitrary \(h\le P_0^{1/5},\,i\le d^{.15},\,d\le D,\ p>P_0\), is valid on both translated rough families. This covers in particular the entire larger h cap of their powerful-menu screens, without shrinking it merely to fit the lower/upper complexity-tail loss. More generally the same argument works with \(\beta<.4\) and \(1/2+3\beta/4+(3\tau/2)(1+\beta/2)<1\), choosing positive sieve constants satisfying the preceding strict inequalities. The \(O(\beta)\) moderate-deviation deletions still require the separate sufficiently small cap described above.


## 26. Actual compressed-phase decorrelation across rank-separated ranges

The preceding screens have used a union bound on actual phases. There is a different type of information available: conditional first moments of the phase classes themselves, with an asymptotically negligible dependence on an earlier compressed congruence of smaller modulus. In particular this gives actual mixed first-moment factorisation on finite intervals between sufficiently rank-separated lists, and shows that compatible pairs with small nontrivial shared rank divisors contribute negligibly. It is not a full Poisson law: within a rank range highly overlapping moduli remain uncontrolled.

We use named Dedekind ERH for the split-prime counts throughout. Let \(L=\log X\), choose
\[
 P_0=\left\lfloor \frac{L}{(\log L)^2}\right\rfloor,\quad
 M=\operatorname{lcm}(1,\ldots,P_0)^2,\quad S=X/M,\quad t_0=\log P_0 .
\]
Thus \(S=X^{1-o(1)}\), and taking \(P_0\) closer to L than in the fixed-power anchors is useful here. Use either translated link \(s=-1\) or \(s=2\), writing \(n=M u-s\in[X,2X]\). As in §§23–24 the two positive forms are \(n,(n+1)/2\) for \(s=-1\), and \(n/2,n+1\) for \(s=2\). Fix any \(0<\delta<1\) and require both forms to be squarefree and free of prime factors below \(z=\exp(L^\delta)\). Write
\[
                 V(z)=\prod_{P_0<q<z}(1-2/q),\qquad S_*=S V(z).
\]
These genuine rough-squarefree integer rows have size \((1+o(1))S_*\). This uses subpower roughness, so the two-sided DHR coefficients tend to one, unlike the finite-coefficient polynomial roughness constructions of §23.

Fix a finite set \(\mathcal H\) of positive h, \(0<\tau<1/3\), and \(0<\rho<1/2\). A phase record consists of a prime \(p>P_0\), a sign \(c=3\) or \(-3\), rank \(d=\operatorname{ord}_p(2)\), residual index \(i=(p-1)/d\), \(h=(d,M)\in\mathcal H\), and compressed rank \(b=d/h\). Use records satisfying
\[
        \operatorname{ord}_p(-2^s c)=b,\quad b\text{ squarefree},\
            i\le d^\tau,\quad i<P_0,\quad P_0<b\le X^\rho .
\]
Since h=(d,M) lies in a fixed finite set, its prime-power valuations are strictly below the corresponding valuations in M for all sufficiently large X. Thus \((b,M)=1\), and in particular b is \(P_0\)-rough. For every record there is a unique actual core phase \(u\equiv a_p\bmod b\), since \(2^M\) has exact order b and the target \(-2^s c\) lies in this unique cyclic subgroup of \(\mathbb F_p^\times\). Then \(\gcd(b,a_p)=1\) and the actual linked drop \(e_s=\gcd(d,n+s)\) is exactly h on that phase. This is a record of the true tame phase, not merely an ambient field-splitting candidate. Discard records whose phase forces one of the two forms to vanish modulo a prime \(q<z\) dividing b, because they cannot hit our rough rows. All remaining records are called admissible. The theory below holds for **any sublists** of these phase records. In particular one can use one sign or both.

For a list \(\mathcal A\) write the phase intensity
\[
                  \lambda(\mathcal A)=\sum_{p\in\mathcal A}1/b_p,
          \qquad Z_{\mathcal A}(u)=\sum_{p\in\mathcal A}
                              1_{u\equiv a_p\pmod {b_p}},
\]
where the record, including sign, is understood in each summation. All intensities in this theorem are bounded by a fixed constant depending on \(\mathcal H,\tau,\rho\).

Choose fixed \(\eta,\sigma>0\) with \(\eta+\sigma<(1-3\tau)/2\). The principal assertion is a uniform actual conditional first-moment theorem. For any admissible list \(\mathcal A\) with compressed ranks \(A\le b\le B\), and any squarefree modulus l with \((l,M)=1,\ l\le A^\eta,\ lB\le X^\rho\), and any residue class \(u\equiv a\bmod l\) compatible with the roughness of the two forms, the mean number of hits \(Z_{\mathcal A}\) on that class of the genuine rough-squarefree rows is
\[
                              \lambda(\mathcal A)+o(1).             \tag{143}
\]
The error is uniform in the list, modulus and residue at these horizons. No modulus l depending on unverified distribution of actual phases is assumed.

For example, take any fixed number k of separate admissible lists \(\mathcal A_j\) with rank ranges \([A_j,B_j]\), such that
\[
                \prod_{m<j} B_m\le A_j^\eta\quad(j\ge2),
                  \qquad \prod_{j=1}^k B_j\le X^\rho .
\]
Then their true phase counts have the mixed first moment
\[
     \frac1{\#\{\text{rough-squarefree rows}\}}
                  \sum_{\text{rough-squarefree rows}}\prod_{j=1}^k
                       Z_{\mathcal A_j}(u)
                      =\prod_{j=1}^k\lambda(\mathcal A_j)+o(1).       \tag{144}
\]
In particular actual rank ranges separated by a suitable power gap have negligible excess pair correlation. These are finite-interval statements, not statements about a uniform residue in the generally much larger full least common multiple.

There is also a direct same-range bound for small shared divisors. Among admissible records with \(b\le X^{\rho/2}\), sum the proportions of rough-squarefree rows hitting an ordered pair of records, restricted to \(1<g=\gcd(b_1,b_2)\le \max(b_1,b_2)^\eta\). This sum is \(o(1)\). One may decrease \(\eta\) slightly for the dyadic endpoint rounding as in the proof below. Incompatible pairs contribute zero. The analogous pair mass with weight \(1/(b_1b_2)\), without requiring compatibility, is \(o(1)\) for **all** noncoprime pairs. The stronger actual intersection statement is currently only for small shared gcds.

### 1. An extra phase-residue Kummer probe

For a record in a band \(B<b\le2B\) put \(t=\log B\). Let \(g\mid b\), \(g>1\), and \(r\bmod g\) be the specified phase residue. Thus g is odd and coprime to \(6ih\), since \(g\) is \(P_0\)-rough, \(i<P_0\) and h belongs to a fixed finite set. Write \(v_s=-2^s c\).

The necessary condition \(a_p\equiv r\bmod g\) is
\[
                v_s\,2^{-Mr} \text{ is a }g\text{-th power in }
                         \mathbb F_p^\times,
\]
because \(2^{M(a_p-r)}\) equals that target ratio. Hence the supporting p splits in
\[
     F_{g,r}=\mathbb Q\big(\zeta_{ihg},2^{1/i},
                               v_s^{1/(ih)},(v_s2^{-Mr})^{1/g}\big).
\]
This extra radical is sensitive to the *actual phase*, not just to the two target orders. We verify its degree over the old mixed field F of (15). First adjoining \(\zeta_g\) to F multiplies its degree by \(\varphi(g)\): F is unramified outside \(6ih\), whereas \(\mathbb Q(\zeta_g)\) is unramified outside primes of g, so the intersection is unramified at every finite prime and is \(\mathbb Q\). Over the cyclotomic base \(C=\mathbb Q(\zeta_{ihg})\), the old radical extension has degree dividing \(i^2h\). In contrast \((v_s2^{-Mr})^{1/g}\) generates degree exactly g over C. Indeed its rational base has valuation 1 at 3, and if a power j of the base belonged to \(C^{\times g}\), the real-radical argument of (15) in an abelian cyclotomic field (using also \(\zeta_{2g}\) to remove a possible negative sign) would force \(g\mid 2j\), hence \(g\mid j\) since g is odd. Equivalently the Kummer class has full order g. The two radical extensions over C are Galois with coprime degrees, hence disjoint. Thus
\[
                         [F_{g,r}:F]=g\varphi(g).                  \tag{145}
\]
For \(g=1\) read \(F_{1,r}=F\).

There is no large coefficient-height cost from the term \(2^{-Mr}\): after enlarging the cyclotomic base if necessary, all fields lie inside the radical superfield with exponents ihg and fixed rational/integer bases 2 and \(-c\), as in §23. Its logarithmic root discriminant is \(O(\log(2ihg))\), also after adjoining any sieve cyclotomic modulus j with bound \(O(\log(2ihgj))\). All ramification is supported on primes of \(6ihg\); the sieve moduli j are squarefree, supported on primes below the rough cutoff, excluding \(6ihg\). Thus all corresponding degree factors in the upper sieve multiply.

Use the same Rosser upper sieve over b as §13 with level \(B^\sigma\) and threshold \(\min(P_0,B^{\sigma/(2s_0)})\), for fixed sufficiently large \(s_0\). In particular the log threshold is \(\gg t_0\) uniformly because \(B\ge P_0/2\). The split-prime errors in ERH over the height interval \(ihB<p\le 2ihB+1\) are \(O(\sqrt{ihB}\,t^C)\) per sieve term, for g bounded by any fixed power of B. Summing over \(i\le (2hB)^\tau,\ i<P_0\) and fixed h costs \(O(B^{1/2+3\tau/2+\sigma}t^{C'})\). For the main term, (145) and (56), together with \(\varphi(ih)\ge\varphi(i)\varphi(h)\), give the following uniform upper count for the admissible records (and any sublist):
\[
 N_{g,r}(B) \ll \frac{B}{t\,t_0\,g\varphi(g)}
                          + B^{1/2+3\tau/2+\sigma}t^{C'}             \tag{146}
\]
when \(g\mid b\), \(a_p\equiv r\bmod g\). If r is impossible the count is zero. The error here is for a **specified g and residue r**, and we do not sum it over all residues modulo g.

With g=1, the upper count gives \(\lambda(\mathcal A)=O(1)\) uniformly for all lists up to \(B\le X^\rho\), by summing \(N_{1,0}(B)/B\) over dyads starting at \(P_0/2\). The main integral is \(\ll \log L/t_0=O(1)\); the remainder exponent is strictly below 1. Moreover the same estimate for a tail \(i>J\) multiplies the main bound by \(O(1/J)\), since \(\sum_{i>J}f_5(i)/(i\varphi(i))\ll1/J\); the normalized error sum is \(o(1)\). Thus for fixed J the harmonic weight of these records is \(O(1/J)+o(1)\).

### 2. Uniform small dependency weight of prime divisors

For every squarefree or nonsquarefree modulus \(l\le X^C\) with all prime factors above \(P_0\), where C is fixed, one has uniformly
\[
   \sum_{\substack{g\mid l\\g>1}}1/g=o(1),\qquad
   \sum_{\substack{g\mid l\\g>1}}1/\varphi(g)=o(1).                  \tag{147}
\]
Indeed \(\sum_{q\mid l}1/q=o(1)\): below \(2\max(C,1)L\) Mertens bounds it by \(\log(\log(2\max(C,1)L)/\log P_0)+o(1)=o(1)\); above that point the number of prime factors is \(O(L/\log L)\), so their total reciprocals are \(O(1/\log L)\). The two divisor sums are bounded by the respective Euler products minus 1, using local factors \((1-1/q)^{-1}\) and \(1+q/(q-1)^2\). This proves the assertions.

We also need a coprime-sublist mass bound. For fixed \(J\), in the phase sublist \(i\le J\) (and finite h) the total harmonic weight of records with \(g\mid b\) is
\[
                         m_g(J)\ll_J 1/g                           \tag{148}
\]
uniformly for \(P_0\)-rough \(g\le X^\rho\). To see this, write \(b=g m\); then \(m\) is \(P_0\)-rough and \(p=ih g m+1\) is prime, with \(K=ih\) in a fixed finite set. The case \(m=1\) costs \(O_J(1/g)\). In a dyad \(Y<m\le2Y,\ Y\ge P_0/2\), apply the elementary two-dimensional upper sieve to the two forms \(m\) and \(Kgm+1\). For m impose no prime divisor below \(\min(P_0,Y^{\epsilon_0})\), while for \(Kgm+1\) sift to \(Y^{\epsilon_0}\); \(\epsilon_0>0\) is fixed sufficiently small, sieve level \(Y^{1/2}\). The latter form is larger than the sieve cutoff here, so primality implies the required sifting. The local root counts are at most two, exactly two where both forms are sifted and the prime does not divide Kg, and otherwise one where just the second is sifted and that prime does not divide Kg. The prime factors of fixed K only change the constant; all prime factors of g exceed \(P_0\) and their product omission for the prime form is bounded by \(1+o(1)\) from (147). If some local obstruction removes all residues, the candidate count is simply zero. The dimension-two upper product estimate gives a main \(O_J(Y/[(\log Y)t_0])\), since \(\log\min(P_0,Y^{\epsilon_0})\gg t_0\) in the only relevant dyads. The CRT remainder \(O(Y^{1/2}(1+\log Y)^7)\) is smaller uniformly for \(Y\ge P_0/2\). Thus the total reciprocal m sum is \(O(1+\int_{t_0-O(1)}^L du/(u t_0))=O(1)\), proving (148).

For the whole \(i<P_0\) phase list, (148), (147), and the \(O(1/J)+o(1)\) harmonic tail imply
\[
                \sum_{\substack{\text{records}\\(b,l)>1}}1/b=o(1)    \tag{149}
\]
uniformly for \(l\le X^C\) all of whose prime factors exceed \(P_0\): first bound the \(i\le J\) part by \(C_J\sum_{q\mid l}1/q\), then let J grow after taking X large. The same statements hold for any sublists. In particular the independent product weights of noncoprime pairs in bounded-intensity lists sum to \(o(1)\).

### 3. Uniform conditional harmonic intensity

For a class \(u\equiv a\bmod l\) and a phase list \(\mathcal A\) define the CRT-compatible conditional harmonic intensity by
\[
 W_\mathcal A(a,l)=\sum_{\substack{p\in\mathcal A\\
                         a_p\equiv a\bmod(l,b_p)}}
                            \frac{(l,b_p)}{b_p}.
\]
All \((l,b)=1\) records are compatible; thus (149) gives \(W_\mathcal A(a,l)\ge\lambda(\mathcal A)-o(1)\). For the upper bound in a band \(B'<b\le2B'\), write \(t=\log B'\) and overcount the noncoprime records by summing over all \(g\mid l,\ g>1\) for which \(g\mid b,\ a_p\equiv a\bmod g\). Use (146) for the specified residue \(r=a\bmod g\), multiplying by \(g/B'\). The resulting main contribution is at most
\[
                    O\!\left(\frac1{t\,t_0}
                                    \sum_{g\mid l,\ g>1}1/\varphi(g)\right).
\]
The error in the band is at most
\[
              O\!\left(B'^{-1/2+3\tau/2+\sigma}(\log B')^{C'}
                                  l\,\tau(l)\right).
\]
In the range of (143), \(l\le A^\eta\le(2B')^\eta\), so the latter bound saves a fixed power of \(B'\) after absorbing the divisor function \(\tau(l)\ll_\epsilon l^\epsilon\), by the strict inequality on \(\eta+\sigma\). The errors therefore sum to \(o(1)\) over the dyadic bands, while the main sums are \(o(1)\) by (147). Consequently
\[
                             W_\mathcal A(a,l)=
                                       \lambda(\mathcal A)+o(1)     \tag{150}
\]
uniformly. This proves a conditional phase count even with many previous prime restrictions encoded in l, but only when l is small in the stated power sense relative to the new rank range.

### 4. Finite interval transfer and mixed counts

The core u interval has length \(S+O(1)\). For any squarefree modulus t composed of primes above \(P_0\), \(t\le X^\rho\), and any individually roughness-compatible residue of u modulo t, the number of genuine rough-squarefree rows in that class is
\[
                              (1+o(1))S_*/t                         \tag{151}
\]
uniformly. The roughness count follows from the exact two distinct roots per prime above \(P_0\) and zero below it, except omitting factors at primes dividing t (where compatibility already ensures no forbidden root). By (147) the omission multiplier is \(1+o(1)\). Apply the two-sided DHR sieve on the progression of length \(N=S/t+O(1)\), cutoff z, first with level \(z^{s_0}\) for any fixed sufficiently large sieve parameter \(s_0\). Uniformly in the progressions, \(z^{s_0}=N^{o(1)}\) since \(\log N\asymp L\) and \(\log z=L^\delta=o(L)\). The coefficient error tends to zero, and the CRT remainders are at most \(2^{\omega(m)}\) per squarefree sieve modulus m, giving \(O(z^{s_0}(1+\log(z^{s_0}))^7)=o(NV(z))\) overall. This bounds the relative rough count between \(f_2(s_0)-o(1)\) and \(F_2(s_0)+o(1)\); letting \(s_0\to\infty\) after X proves the uniform relative asymptotic. This also gives the claimed full-row count at t=1.

For squarefreeness, any repeated prime q of either positive form is at least z on the rough rows. For q coprime to t the costs in that progression are at most \(O(N/z+\sqrt X)\) in total by the two simple-root residue counts modulo \(q^2\). For q dividing t, since t is squarefree and both form coefficients are coprime to such q, each compatible \(q^2\)-condition restricts to one residue modulo q of the progression parameter; their total cost is \(O(N\sum_{q\mid t,q\ge z}1/q+\omega(t))\). This is \(o(NV(z))\), since \(z\) grows faster than any power of L, \(t\le X^\rho\) and \(1/V(z)\) is at most polylogarithmic in X. The first cost is likewise negligible because \(\rho<1/2\). This proves (151).

Apply (151) to the given class l and each compatible phase class modulo b, using the joint CRT modulus \(t=[l,b]\le lB\le X^\rho\). The combined class is automatically compatible with roughness because the individual classes are, and the modulus is squarefree. The uniform relative error in (151) times the bounded conditional harmonic intensity from (150) proves (143). For (144) use (151) on each compatible tuple of phase records and the lcm of its compressed ranks, which is squarefree and at most the product bound. The sum of those lcm reciprocals factorises by iterating (150): if an earlier tuple is incompatible it contributes zero; otherwise its CRT class has \(l\le\prod_{m<j} B_m\) and the new factor is \(\lambda(\mathcal A_j)+o(1)\), uniformly. All weighted sums stay bounded by induction since the one-list intensities are bounded. This proves the asserted mixed first moment.

Finally for the small-shared-gcd actual pair estimate take the larger rank in a band \(B'<b_2\le2B'\), with \(b_1\le b_2\), and write \(m_g'\) for the harmonic weight of first-list records with \(b_1\le2B'\), \(g\mid b_1\). If the pair is compatible and its gcd is \(g>1\), (151) weights its intersection by at most \((1+o(1))g/(b_1b_2)\). Overcount by allowing any g of the stated small size dividing both compressed ranks, with their residues matching modulo g. Use (146) for the second phase (with residue determined by the first). The main weighted sum in the band is at most
\[
            O\!\left(\frac1{t\,t_0}
                          \sum_{g>1} m_g'/\varphi(g)\right)
                 = o(1)/(t\,t_0).
\]
Here the last assertion is uniform: exchange records with their divisors and use (147) on every \(b_1\), whose total harmonic mass is bounded. The error bound has the factor \(\sum_{g\le(2B')^\eta} g m_g'\ll (B')^{\eta+o(1)}\) by the divisor bound applied to each first-record rank \(b_1\le2B'\), and again sums to \(o(1)\). The main terms sum to \(o(1)\) over all bands. The slight dyadic factor 2 is harmless by taking the g-cutoff exponent slightly below the strict margin. All pair lcm's are at most \(X^\rho\) since each rank is at most \(X^{\rho/2}\); thus (151) applies on the actual finite interval. This finishes the small-gcd assertion.

The restriction \(i<P_0\) is to keep the new phase-probe cyclotomic modulus disjoint from the old radical exponents. For fixed finite h the omitted portion \(P_0\le i\le d^\tau\) of the same squarefree-b family has \(o(S_*)\) row coverage in the same rank range, by applying the g=1 estimate (146) without any probe (whose degree and errors do not require \(i<P_0\)), using the convergent i tail and the uniform rough phase count; no mixed moment for that omitted portion is asserted.

The point of this result is phase-sensitive rather than support-sensitive: extra divisibility by g gives only \(\varphi(g)\) in the support sieve, while specifying the actual phase residue gives \(g\varphi(g)\). This yields finite-interval decorrelation over rank gaps, without treating full-period CRT densities as counts in short intervals. It is not enough by itself to lower-bound the avoidance probability for all typical compressed ranks at once, since overlaps with large common divisors within a rank range and the multiplicities of hit counts are still not controlled. In particular no generic ordinary square-owner or fixed-shift infinitude theorem follows.


### 5. Summable growing drop menus and two separate prime-anchor variants

The phase-sensitive probe argument allows the summable growing h menus already used for actual screens. Replace the fixed finite \(\mathcal H\) by any fixed set with
\[
      \sum_{h\in\mathcal H} f_5(h)/\varphi(h)<\infty,\qquad
                     \#\{h\in\mathcal H:h\le Y\}\ll Y^\nu ,
       \quad 0\le\nu<1 ,
\]
and restrict records to \(h\le H_0=P_0^\beta\) for a fixed \(0<\beta<1\). Replace the strict constraint on the two new sieve parameters by
\[
       \tfrac12+\tfrac{3\tau}{2}
          +\beta(\nu+\tfrac12+\tfrac{3\tau}{2})+\sigma+\eta<1 .
\]
For example the powerful coprime-to-6 menu of §8, \(\beta=.2,\tau=.15,\nu=.5\), has strict margin and admits positive \(\sigma,\eta\). The same observation applies to the enlarged 2-primary and 3-power menus of §24, whose counting exponent remains \(1/2\), and whose sums with weight \(f_5(h)/\varphi(h)\) converge.

Indeed h remains strictly unsaturated in M, so exact compression and all the phase definitions are unchanged. Since \(g\) is \(P_0\)-rough and both \(h<P_0,\ i<P_0\), the extra Kummer degree \(g\varphi(g)\) is unchanged in (145). The individual split-prime errors in (146) summed over h and i now cost
\[
 B^{1/2+3\tau/2+\sigma} H_0^{\nu+1/2+3\tau/2}(\log B)^{C'}
\]
using \(i\le(2hB)^\tau\), the given counting function, and \(H_0\ll B^\beta\). The strict displayed inequality ensures the same power-saving after the conditional CRT-divisor error sum. The main weight in (146) is multiplied by a fixed convergent h-menu sum. For (149), first truncate h and i to fixed finite ranges, using the convergent sums for the omitted harmonic mass, then apply (148) to the remaining finite h,i list. Let the truncations grow after X, exactly as before. The subsequent conditional intensity, actual transfers, rank-separated moments and small-gcd pair estimates follow without change. The sizes of the polynomial caps and the error inequalities are independent of the particular residue class. The high \(i\ge P_0\) harmonic-tail deletion without phase probes also holds for these menus.

For either the fixed or enlarged menus one may alternatively count actual prime-constrained rows instead of imposing the rough-squarefree conditions on both forms. These are **separate** variants, not a claim that the two prime conditions can be imposed simultaneously:

* On the translated \(s=-1\) anchor, impose that \(n=M u+1\) is prime. Let \(S_n=(\operatorname{Li}(2X)-\operatorname{Li}(X))/\varphi(M)\); the total prime-exponent count is \((1+o(1))S_n\).
* For either translated anchor impose that the core u itself is prime, with \(S_u=\operatorname{Li}((2X+s)/M)-\operatorname{Li}((X+s)/M)\); the total prime-core count is \((1+o(1))S_u\).

In the first variant admissibility of a phase modulo b now means its \(n=M a_p+1\) residue is coprime to b. In the second it means \(a_p\) is coprime to b. Impose the analogous reducedness on any conditioning congruence u modulo l. Combined CRT-compatible classes preserve this reducedness. Under Dirichlet GRH (included in the named cyclotomic Dedekind ERH), the prime count in a compatible reduced class u modulo \(t\le X^\rho,\ \rho<1/2\), coprime to M, is
\[
                 (1+o(1))\, S_j/\varphi(t)=(1+o(1))S_j/t ,
                     \qquad S_j=S_n\ \text{or}\ S_u ,
\]
uniformly. In the exponent variant, count the prime in its reduced class modulo \(Mt\), using \(\varphi(Mt)=\varphi(M)\varphi(t)\); the uniform GRH error \(O(\sqrt X(\log(XMt))^C)\) is negligible relative to the displayed main term because \(S_n=X^{1-o(1)}\) and \(\rho<1/2\). In the core variant use the progression of modulus t on the interval of length \(S=X^{1-o(1)}\), with the analogous square-root error. Nonreduced classes contain no such primes for large X: the relevant prime is of size \(X^{1-o(1)}\), larger than every prime factor of t or M. The final replacement of \(\varphi(t)\) by t uses (147).

Thus (151) is replaced by this prime phase count, and the same actual finite-interval claims (143)–(144) and small-gcd pair estimate hold on each separate prime family, with its own total count and accordingly filtered phase lists. In these prime variants the compressed ranks and CRT moduli need not be squarefree: (147), the Kummer phase probe, exact CRT compatibility, and the uniform prime progression count are all valid for arbitrary moduli supported on primes above \(P_0\). The squarefree restriction was needed only for the earlier uniform squarefree-forms deletion in (151). Likewise on the unfiltered integer anchor, the exact integer class count \(S/t+O(1)\) suffices, with arbitrary compressed ranks and with \(0<\rho<1\) in the lcm horizon instead of \(\rho<1/2\).

These variants still only establish phase moments and conditional first counts, not full avoidance of all the phase classes or a generic square-owner exclusion.


## 27. Large common divisors do not cause nearby-rank phase clustering on actual rows

Section 26 controls actual compatible pairs having a small shared rank divisor, but does not control large overlaps between ranks in the same range. For fixed finite residual-index and linked-drop menus, these remaining overlaps in sufficiently nearby rank ranges can be handled by an elementary three-form sieve in the **common divisor**, without any asserted distribution of discrete logarithms modulo a large divisor. Together with the phase-sensitive probe this gives a finite-interval absence of nearby-rank multiple hits. The row-level result then extends to the summable growing menus by truncation. It applies to arbitrary compressed-rank factor complexity, not an atypical-factor sublist.

Use the near-\(L\) anchor of §26:
\[
 L=\log X,\quad P_0=\lfloor L/(\log L)^2\rfloor,\quad t_0=\log P_0,\quad
 M=\operatorname{lcm}(1,\ldots,P_0)^2,\quad S=X/M .
\]
Take either translated \(s=-1,2\), \(n=M u-s\in[X,2X]\). One may use the same genuine subpower-rough-squarefree rows of §26 with \(z=\exp(L^\delta),0<\delta<1\), normalized size \(S_*=S V(z)\), or the unfiltered integer anchor. Let \(0<\rho<1/2\) be fixed, and let the compressed rank of every selected tame phase record be at most \(X^{\rho/2}\). Keep exact linked drop \(h=(d,M)=e_s\), so \(b=d/h\) is \(P_0\)-rough as in §26, and use either sign \(c=3,-3\), or both. In this section a record is its prime and sign, with exact \(d,i,h,b\), so duplicate copies of the same record are not counted. Compressed ranks need not be squarefree.

First take fixed finite menus of h and i. There is also a row-level extension below to \(i\le d^\tau,\ \tau<1/3\), and summable growing h menus \(h\le P_0^\beta\) of §26.5, with the same strict polynomial error margin. Use actual phase residues \(u\equiv a_p\bmod b\), and only records compatible with the chosen rough row conditions if these are imposed.

Under the named Dedekind ERH for the phase-probe and first-moment estimates of §26, **all but \(o(S_*)\) of the genuine rough-squarefree rows (or \(o(S)\) of the unfiltered anchor)** have no two distinct selected actual tame phase hits with
\[
             |\log b_1-\log b_2|\le W,\qquad
                           W=t_0^2/\log t_0.                       \tag{152}
\]
For fixed menus we prove the stronger statement that the sum of all actual ordered-pair intersection proportions for (152) is \(o(1)\). This includes pairs with large common divisors all the way to identical compressed ranks. The extension by truncation proves the row-level, not necessarily the pair-sum, assertion for growing menus. This is a restriction on two actual tame hits, hence also on two actual square hits among those records, not a singleton-square exclusion. No general statement for all rank ratios follows.

### 1. A uniform two-form singular-factor average over rough cofactors

We record the elementary weighted average needed in the sieve. Fix positive integer coefficients \(K_1,K_2\) from a fixed finite set, and a fixed absolute constant \(C_0>0\). For a nonzero integer D put
\[
                    \mathcal F(D)=\prod_{\ell\mid D}(1+C_0/\ell)
\]
over primes. Each \(m_j\) may equal 1 or be restricted to \(P_0\)-rough integers in a constant-ratio interval of size \(Y_j\) with \(Y_j\gg P_0\) (including dyadic endpoints comparable to \(P_0\)). Exclude the equality \(K_1m_1=K_2m_2\). Uniformly for \(m_j\le X^C\), C fixed, we claim
\[
 \sum_{m_1,m_2}
        \frac{\mathcal F(K_1m_1-K_2m_2)}{m_1m_2}
       \ll_{K_1,K_2,C_0,C}
          \begin{cases}
            t_0^{-2}, & m_1,m_2>1 \text{ both varying in these intervals},\\
            t_0^{-1}, & \text{one }m_j=1,\\
            1,        & m_1=m_2=1 .
          \end{cases}                                               \tag{153}
\]
If both equal 1 and \(K_1=K_2\) the excluded sum is empty.

For the first two cases fix the smaller-scale cofactor, and let the larger-scale variable m run in an interval of size \(Y\gg P_0\). Then \(D\ne0\) and \(|D|\ll_K Y\). Expand
\[
                  \mathcal F(D)=
                    \sum_{\substack{d\mid D\\ d\ {\rm squarefree}}}
                              C_0^{\omega(d)}/d.
\]
For any fixed small \(\theta>0\), the contribution \(d>Y^\theta\) is uniformly at most
\[
 Y^{-\theta/2}\prod_{\ell\mid D}(1+C_0/\sqrt\ell)
                             \le Y^{-\theta/2+o(1)}.
\]
For the last inequality, split the reciprocal-square-root prime sum at \(\log Y\): below it sum over all integers, \(O(\sqrt{\log Y})\), and above it use \(\omega(D)=O(\log Y)\), giving the same bound. This controls the tail even with the trivial reciprocal m-sum over its constant-ratio interval.

For \(d\le Y^\theta\), divisibility \(d\mid D\) is one soluble residue class of m modulo \(d'=d/(d,K_j)\), or none, with \(K_j\) the larger variable's coefficient. In the soluble case sieve that progression for m \(P_0\)-rough. Its length is \(N\asymp Y/d'\), and a fixed sufficiently small cutoff \(\min(P_0,Y^{\epsilon_1})\) has logarithm \(\gg t_0\). If a prime in the sieve range divides \(d'\) and the residue is zero, there are no rough m; otherwise omit its sieve factor. The one-dimensional upper sieve at level \(N^{1/2}\), with fixed \(\theta,\epsilon_1\) sufficiently small, gives count
\[
                O_K\big(Y/(t_0\varphi(d'))\big)
                              =O_K\big(Y/(t_0\varphi(d))\big).
\]
The CRT remainder is \(O(N^{1/2}(\log N)^{O(1)})\), negligible uniformly since \(N\gg Y^{1-\theta}\); the equality of the two upper bounds uses \(d/d'\mid K_j\), fixed. The main product bound uses the usual omission factor \(d'/\varphi(d')\). Normalise by \(1/m\ll1/Y\), and sum the small divisors with weights \(C_0^{\omega(d)}/d\). Their total after the AP bound is \(O(1/t_0)\) because \(\sum_{d\ {\rm squarefree}} C_0^{\omega(d)}/(d\varphi(d))\) converges. Including the large-divisor tail, the uniform harmonic m-sum is \(O(1/t_0)\). In the both-varying case sum the remaining rough cofactor with reciprocal weight \(O(1/t_0)\) by the same rough upper sieve without an AP condition. The one-fixed case needs no such factor, while both-fixed has a constant nonzero D. This proves (153) independently of any primality condition on \(K_j g m_j+1\).

### 2. Large common-divisor sieve for distinct prime records

Consider ordered record pairs in dyads \(B_j<b_j\le2B_j\), relabelled so \(B_1\le B_2=B\), \(t=\log B\). The pair's common divisor is \(g=\gcd(b_1,b_2)\). We now handle the range \(g>B^\kappa\), with any fixed sufficiently small \(\kappa>0\). The complementary small-gcd range is the phase-sensitive bound of §26, choosing \(\kappa\) within its strict probe error margin.

Write \(b_j=g m_j\), with each m rough, \(K_j=i_j h_j\) fixed from the menus, and
\[
                    p_1=K_1m_1g+1,\qquad p_2=K_2m_2g+1 .
\]
If these two linear coefficients coincide, the two primes are equal. For the same sign the exact rank/index/drop then determines the same record (excluded). For opposite signs they cannot hit the same u, since \(p>P_0>3\) would divide the difference 6. Thus in estimating compatible pairs we may always restrict to distinct linear coefficients, so \(D=K_1m_1-K_2m_2\ne0\).

Group g in dyads \(G<g\le2G\). In the current range \(G\gg B^\kappa\), \(G\ll B_1\le B\), so \(\log G\asymp_{\kappa} t\). For fixed \(m_1,m_2\) in the corresponding constant-ratio intervals \(m_j\asymp B_j/G\), count g rough to \(P_0\) for which both linear forms \(K_jm_j g+1\) are prime. Use a three-dimensional upper sieve of level \(G^{1/2}\), sifting the two prime forms to \(z_G=G^{\epsilon_2}\) for a fixed sufficiently small \(\epsilon_2>0\), and g itself only to \(\min(P_0,z_G)\). These prime forms exceed the cutoff, so primality indeed implies the sifting. If any local root count is the full prime then the candidate sequence is empty (the prime forms are larger than the small prime); otherwise all weights are at most three. The DHR upper theorem in dimension 3 (the same general-dimensional theorem cited in §21 from Franze–Kao) applies uniformly in these coefficients, with bounded upper coefficient because \((\log G^{1/2})/\log z_G\) is fixed sufficiently large. The product condition is uniform by comparison with the maximal local counts of three, with the bounded exceptional factors at 2 and 3 handled separately. The CRT remainders are at most \(3^{\omega(d)}\); their \(4^{\omega(d)}\)-weighted sum is \(O(G^{1/2}(1+\log G)^{11})\) via the squarefree divisor sum, negligible relative to \(G/[(\log G)^2 t_0]\) for \(G\gg B^\kappa,\ B\ge P_0/2\).

For primes not dividing \(K_1K_2m_1m_2D\) the two roots of the prime forms are distinct and nonzero. Together with the zero residue for g where imposed, this gives the base sieve product at most
\[
           O\big(1/[(\log z_G)^2\log\min(P_0,z_G)]\big)
                          \ll_\kappa 1/[(\log G)^2t_0].
\]
At exceptional primes at least 5 the omission ratio is bounded by \(1+C_0/\ell\) for a suitably large fixed \(C_0\) (at most two lost nonzero roots). Primes in the fixed \(K_1K_2\) only cost a fixed factor. All prime factors of \(m_1m_2\) exceed \(P_0\) and \(\log(m_1m_2)=O(L)\), so their total reciprocal sum is \(o(1)\) by the same bound as (147); their omission product is bounded. The remaining omission from D is at most \(\mathcal F(D)\). Hence the uniform count in the g dyad is
\[
       O_{\kappa,K}\!\left(
                     \frac{G\,\mathcal F(D)}{(\log G)^2t_0}\right).   \tag{154}
\]
The error already absorbed above is smaller than the denominator bound even when \(\mathcal F(D)=1\). This count does not attempt to impose phase compatibility on the two large-gcd primes.

On our actual rough rows, a compatible pair of phases in u has joint class with modulus \([b_1,b_2]\le X^\rho\). Its actual intersection proportion is at most
\((1+o(1))g/(b_1b_2)=(1+o(1))/(g m_1 m_2)\), uniformly. For this **upper** bound the proof of (151) uses only roughness and may drop the later squarefree-forms deletion. Thus it holds also if the compressed ranks or t are not squarefree: omission factors depend only on the prime divisors of t, all \(>P_0\), and the upper sieve on its progression is still uniform. On the unfiltered integer anchor the exact CRT count is \(S/[b_1,b_2]+O(1)\), with the same uniform relative upper bound since \([b_1,b_2]\le X^\rho<S=X^{1-o(1)}\).

Multiply (154) by the weight \(1/(Gm_1m_2)\) and sum over the k-th cofactor intervals using (153); here there are only a bounded number of dyads for each m in its constant-ratio interval. The resulting weighted sum for the fixed g dyad is at most
\[
 O_\kappa\!\left(\frac1{t^2t_0}
       \begin{cases}
            t_0^{-2}, & m_1,m_2>1,\\
            t_0^{-1}, & \text{exactly one }m_j=1,\\
            1,        & m_1=m_2=1 .
       \end{cases}\right).
\]
It overcounts pairs by allowing \((m_1,m_2)>1\) and not requiring actual compatibility, which is harmless for an upper estimate of the sum over actual gcds and compatible pairs. There are \(O(t)\) possible dyads G in the current range if both m vary. If one m equals 1, then g equals that compressed rank and is in \(O(1)\) dyads; if both equal 1 then \(b_1=b_2=g\), so \(B_1=B_2\) as well. Consequently the pair contribution from all **large** gcds in these fixed two rank dyads is bounded by
\[
 O_{\kappa,K}\!\left(\frac1{t t_0^3}
                   +\frac1{t^2t_0^2}
                   +\frac{1_{B_1=B_2}}{t^2t_0}\right).             \tag{155}
\]
This estimate handles large and even identical-rank overlaps without a phase distribution assumption.

For rank pairs satisfying (152), there are \(O(W+1)\) choices of the smaller dyad \(B_1\) for each larger dyad \(B\), since \(|\log B_1-\log B|\le W+O(1)\). Summing (155) over larger dyads from \(P_0/2\) to \(X^{\rho/2}\) gives respectively
\[
 O\left(\frac{(1+W)\log L}{t_0^3}\right),\qquad
 O\left(\frac{1+W}{t_0^3}\right),\qquad O(t_0^{-2}).
\]
All are \(o(1)\) for \(W=t_0^2/\log t_0\), since \(t_0\sim\log L\). This proves negligible total actual paired intersection proportion for nearby ranks with large shared gcds.

### 3. Small shared gcds, coprime pairs, and actual rows

For the small nontrivial gcd range, use the actual phase probe of §26 with any sufficiently small fixed \(\eta\) and with the complementary cutoff \(\kappa<\eta\). Its pair estimate in §26.4 bounds the total compatible intersection weight for gcd \(\le B^\kappa\) by \(o(1)\), even before restricting to nearby rank ranges. The proof of that upper estimate still applies to nonsquarefree b using the same Kummer degree and the uniform rough phase **upper** count just noted (or the exact unfiltered CRT count). No equality of rough-squarefree phase counts is needed in this section.

For coprime pairs, the joint weight is just \(1/(b_1b_2)\) whenever compatible. The dyadic harmonic weight of records at \(B<b\le2B\) is \(O(1/[t t_0])\) plus a geometrically summable \(O(B^{-\xi} t^C)\) remainder from (146) with \(g=1\). For every fixed rank, the harmonic weight in all its nearby dyads with log difference at most \(W+O(1)\) is uniformly
\[
     O\!\left(t_0^{-1}\log(2+W/t_0)\right)+o(1)=o(1):
\]
the largest such sum occurs in the initial part of the decreasing \(1/t\) bound, and is bounded by the integral over a log interval \([t_0-O(1),t_0+2W+O(1)]\). Multiplying by the bounded total harmonic mass gives \(o(1)\) for all coprime nearby pairs. The uniform rough phase upper bound (or exact unfiltered CRT count) justifies the same actual intersection estimate.

Together these three cases prove the total nearby-pair assertion for fixed menus. Since any row with a pair of hits contributes at least one to that sum of indicator products, the exceptional number of rows is \(o(S_*)\), respectively \(o(S)\). This is actual finite-interval rank separation: treating the entire phase system as a uniform full-period CRT set would not have given the asserted row count.

### 4. Row-level extension to growing menus

For completeness the no-nearby-pair event conclusion extends to the summable h menus of §26.5 and polynomial \(i\le d^\tau\) under its strict error constraints. Keep h≤P0^β in those menus, including all fixed menus as a special case. First truncate h and i to fixed finite ranges \(h\le H,\ i\le J\), and apply the result just proved. The omitted records have total harmonic weight at most
\[
                     O\!\left(
                  \sum_{\substack{h\in\mathcal H\\h>H}}
                        \frac{f_5(h)}{\varphi(h)}+\frac1J\right)+o(1).
\]
Indeed use the \(g=1\) support sieve (146) with no extra phase probe and the same convergent h/i weights; its error bounds allow the entire polynomial i-cap, without needing \(i<P_0\) in this tail count. The exact compressed phase modulus b≤X^{\rho/2} has actual rough-phase upper proportion \(O(1/b)\) uniformly and likewise in the unfiltered integer case. Hence the proportion of rows hit by even one omitted record is bounded by that harmonic tail times a fixed constant. A nearby pair involving an omitted record can occur only on such a row. Take X large first, then H and J large. The tail tends to zero, proving the stated no-nearby-pair event conclusion without claiming that the raw number-of-pairs expectation of omitted records is negligible.

The above method uses the actual relation of two prime records through their exact common rank divisor and simultaneously sieves their two distinct prime linear forms. It removes the large-gcd obstacle for the particular nearby range (152), much wider than a fixed dyad, while §26 handles small shared divisors. Intermediate rank gaps larger than (152) but insufficiently power-separated for §26's conditional product argument, and unrestricted high first phases or single square owners, remain open.


## 28. A near-critical actual void bound beyond the reciprocal-sum union bound

There is a modest but genuine void-probability consequence of the two preceding phase results. On the translated integer anchor one can avoid a prescribed finite-menu tame phase system even when its **actual** sum of reciprocal compressed ranks slightly exceeds 1, provided it contains an explicit initial collection of seed phases. The gain comes from actual overlap of a low-rank collection and a rank-separated high collection, not from a statement about the full CRT period. It does not give avoidance for arbitrary total intensity.

Use the near-\(L\) integer anchor of §26 with \(s=-1\), so \(n=M u+1\in[X,2X]\), \(P_0=\lfloor L/(\log L)^2\rfloor,\ t_0=\log P_0,\ L=\log X,\ M=\operatorname{lcm}(1,\ldots,P_0)^2,\ S=X/M\). In this section count the unfiltered integer rows of this anchor, with no roughness or primality condition on n itself. Let \(\mathcal A\) be an arbitrary sublist of the true tame phase records with either sign \(c=3,-3\), \(p>P_0\), fixed finite h and i menus, \(h=(d,M)=e_{-1}\), \(d=hb,\ p=ihb+1\), \(\operatorname{ord}_p(-c/2)=b\), compressed rank b \(P_0\)-rough and \(b\le X^\rho\) for some fixed \(0<\rho<1\). There is no squarefreeness restriction on b. Write \(\lambda=\sum_{\mathcal A}1/b\). As before, each record contributes its true core residue modulo b.

Put \(W=t_0^2/\log t_0\), choose a sufficiently large fixed \(C_1\), and split the list into
\[
 \mathcal A_L:\ b\le e^W,\qquad
 \mathcal A_M:\ e^W<b<e^{C_1W},\qquad
 \mathcal A_H:\ b\ge e^{C_1 W}.
\]
Write \(\lambda_L,\lambda_M,\lambda_H\) for their intensities. Under named Dedekind ERH the actual proportion of core rows avoiding **all** records satisfies
\[
                       \delta_{\mathcal A}\ \ge\
                  1-\lambda+\lambda_L\lambda_H-O(1/t_0).           \tag{156}
\]
The implicit constant may depend on the fixed menus and \(\rho,C_1\), but not on the choice of sublist. Moreover \(\lambda_L=O((\log t_0)/t_0)\) and \(\lambda_M=O(1/t_0)\).

Here is an explicit seed condition ensuring a strictly positive improvement at critical intensity. Suppose the list contains all the records with \(h=1,\ i=2,\ c=-3,\ p\equiv23\bmod24\) and compressed ranks in the range
\[
                    \exp(t_0^{3/2})<b<\exp(W/2) ,                 \tag{157}
\]
satisfying the usual rank conditions of the list. These are actual phases, not just ambient Kummer-support candidates. We show in part 2 that \(\lambda_L\gg(\log t_0)/t_0\) for this seed. Consequently there are fixed constants \(c_*,c_{**}>0\) such that whenever
\[
                       \lambda\le1+c_*(\log t_0)/t_0,              \tag{158}
\]
the actual void fraction is at least \(c_{**}(\log t_0)/t_0\). If the cumulative intensity of a larger list containing the seed crosses 1, one may order its remaining records and take a prefix just above 1 while keeping (158), since each next record adds at most \(1/P_0\). This is an explicit finite-interval avoidance criterion whose allowed actual harmonic mass exceeds the union-bound threshold. It does not assert that the intensity of every full fixed menu satisfies (158).

### 1. Low-rank redundancy and a conditional high-rank mean

Use the fixed-menu estimates of §§26–27. In the low range \(b\le e^W\), every pair is nearby in the sense of (152). In fact the total actual ordered-pair intersection sum in this low range is \(O(1/t_0)\), quantitatively sharper than the \(o(1)\) needed for the general case. For the large-gcd contribution use exactly (155): summing its first term only through \(\log B\le W+O(1)\) gives
\[
                  O\left(\frac{(1+W)\log(2W)}{t_0^3}\right)
                                     =O(1/t_0);
\]
the other two terms give \(O(W/t_0^3)+O(t_0^{-2})\). For the small-gcd contribution in §26.4, the divisor product bound is now quantitatively \(O(W/(P_0t_0))\), since all prime factors of a low b exceed \(P_0\) and \(\log b\le W\). The probe main terms are correspondingly negligible, and the power-saving errors summed from \(P_0/2\) are \(O(P_0^{-\xi}(\log P_0)^C)\) for some \(\xi>0\). The coprime pair weights are at most \(\lambda_L^2\), which is \(O((\log t_0)^2/t_0^2)=o(1/t_0)\) by the same dyadic upper harmonic count (146). The actual CRT endpoint errors are negligible even after counting all low-rank pairs, since there are \(O(e^W)\) possible records here for fixed menus, whereas \(S=X^{1-o(1)}\). This proves
\[
                            E\binom{Z_L}{2}=O(1/t_0),               \tag{159}
\]
where the expectation is uniform on the actual core interval and \(Z_L\) counts hits of the low list. The low and middle intensity bounds follow by summing the dyadic main term \(O(1/(t t_0))\) and its power-saving remainder: the low t range extends from \(t_0-O(1)\) to W, and the middle from W to \(C_1W\).

We next quantify the conditional mean of the high list on a single low phase or a compatible pair of low phases. Their CRT modulus l is \(P_0\)-rough and \(l\le e^{2W}\), not necessarily squarefree. Thus \(\sum_{q\mid l}1/q\le 2W/(P_0t_0)\). The fixed-menu version (148) bounds the total high intensity sharing any \(\ell\mid l\) by \(O(W/(P_0t_0))\). In the upper half of the conditional calculation (150), the divisor weight \(\sum_{g\mid l,g>1}1/\varphi(g)\) is \(O(W/(P_0t_0))\) by the same Euler-product bound. All high field errors after summing over \(g\mid l\), each weighted by g, are exponentially small in W if \(C_1\) is sufficiently large: choose the probe exponent \(\eta\) of §26, require \(C_1\eta>2\), and use the strict error margin \(\eta+\sigma<1/2\) for the fixed i menu. Here the sum of g weights is at most \(l\tau(l)\), bounded by \(e^{(2+o(1))W}\), whereas every high band has \(B\ge e^{C_1W}/2\). The resulting conditional harmonic error is \(O(W/(P_0t_0))+O(e^{-\kappa W})=o(1/t_0)\) uniformly on those low CRT classes.

To transfer this to the actual finite interval count, the progressions modulo l have length \(S/l+O(1)\) in their new parameter. Each high phase has exact CRT count with error \(O(1)\); summing these errors costs \(O(l X^\rho/S)=X^{\rho-1+o(1)}=o(1/t_0)\) after normalising by the progression length (fixed h,i menus give \(O(X^\rho)\) records). Consequently
\[
 E[Z_H\mid u\equiv a\bmod l]=\lambda_H+o(1/t_0)                    \tag{160}
\]
uniformly for every nonempty single-low or compatible-pair-low CRT class. No independence statement about the entire low avoidance event is assumed here.

Let \(Y_L=1_{Z_L>0}\) be the low hit indicator. From a single phase in (160), summing over all low records gives
\(E[Z_L Z_H]=\lambda_L\lambda_H+o(1/t_0)\), including the finite-interval endpoint error. On every row \(0\le Z_L-Y_L\le\binom{Z_L}2\). From the compatible-pair version of (160) and (159),
\[
     E[(Z_L-Y_L)Z_H]\le
           E\left[\binom{Z_L}2 Z_H\right]
                   \le(\lambda_H+o(1/t_0))E\binom{Z_L}2=O(1/t_0),
\]
since all intensities are uniformly bounded. Thus \(E[Y_L Z_H]\ge\lambda_L\lambda_H-O(1/t_0)\). Finally the union bound for the middle records and for the high records *on the rows with no low hit* gives
\[
 \begin{split}
 \delta_{\mathcal A}
 &\ge 1-EY_L-E[(1-Y_L)Z_H]-E Z_M\\
 &\ge 1-\lambda_L-\lambda_H-\lambda_M
                                +\lambda_L\lambda_H-O(1/t_0).
 \end{split}
\]
This is (156). It exploits actual compatibility and conditional first moments, rather than assuming independent void probabilities.

### 2. Positive initial intensity from an explicit exact-order seed

For the seed take \(s=-1,\ c=-3,\ v_s=3/2,\ i=2,\ h=1\), so \(p=2b+1\). In a dyadic band \(B<b\le2B\) wholly inside (157) put \(t=\log B\). First count primes \(p\equiv23\bmod24\) with \(b=(p-1)/2\) \(P_0\)-rough. They already have b odd and coprime to 3. For every squarefree j supported on primes between 5 and \(P_0\), the added constraint \(j\mid b\) is \(p\equiv1\bmod j\), so the exact combined AP main term is the usual single-class prime count in modulus \(24j\), with denominator \(\varphi(24)\varphi(j)\). Its Dirichlet GRH error is \(O(\sqrt B\,t^{C})\) uniformly for \(j\le B^\sigma\) and fixed small \(\sigma>0\). Apply the dimension-one lower Rosser sieve with level \(B^\sigma\) to cutoff \(P_0\); its local weights are \(1/(q-1)\) at the sifting primes. The sieve product is \(\asymp1/t_0\), by Mertens and the convergent correction for \(1/(q-1)\). The sieve parameter \(\sigma t/t_0\to\infty\) uniformly in the range \(t\ge t_0^{3/2}\); the lower coefficient can equivalently be bounded using a fixed sufficiently large parameter and level \(P_0^{s_0}\). The absolute summed errors save a power of B. Thus this count is at least \(cB/(t t_0)\) for some fixed \(c>0\) and all large X throughout the indicated bands.

For these primes, \(2\) and \(3/2\) are squares modulo p: \(p\equiv7\bmod8\) gives \((2/p)=1\), and \(p\equiv11\bmod12\) gives \((3/p)=1\). Thus the orders of both divide b. We need them to equal b. If either order is smaller, there is a prime \(q\mid b,\ q>P_0\) with that base's order dividing \(b/q=(p-1)/(2q)\), equivalently the base is a \(2q\)-th power modulo p. For either fixed base \(a=2,3/2\), split the count of these exceptional p by q:

* For \(P_0<q\le B^{1/2}/t^A\) use complete splitting in \(\mathbb Q(\zeta_{2q},a^{1/(2q)})\), of degree at least \(q\varphi(q)\) by the valuation-one radical argument above (at 2 or 3, respectively), with logarithmic root discriminant \(O(\log(2q))\) by the fixed-radical tower bound (or its fixed-base superfield for the rational a). The split-prime ERH main sum without requiring roughness is at most \(O(B/(P_0t))\), since \(\sum_{q>P_0}1/(q\varphi(q))\ll1/P_0\). Each error is \(O(\sqrt B t^C)\), so the summed errors are \(O(B/t^{A-C})\), negligible for fixed sufficiently large A.
* For \(B^{1/2}/t^A<q\le B^{1/2}t^A\), use the prime AP \(p\equiv1\bmod q\) alone. Brun–Titchmarsh gives \(O(B/(q t))\) per q, since \(\log(B/q)\asymp t\). The reciprocal-prime sum over this narrow logarithmic window is \(O(\log t/t)\): use partial summation and the prime upper bound \(\pi(y)\ll y/\log y\). Thus this range costs \(O(B\log t/t^2)=o(B/(t t_0))\) uniformly for \(t\ge t_0^{3/2}\).
* For \(q>B^{1/2}t^A\), the base's order is at most \(O(B^{1/2}/t^A)\). Each distinct p then divides a nonzero numerator of \(a^j-1\) for a positive integer j up to that bound. The log size of the product of such numerators (take \(2^j-1\) or \(3^j-2^j\)) is \(O(B/t^{2A})\), and each p has \(\log p\asymp t\). The total count is \(O(B/t^{2A+1})\).

All these losses are \(o(B/(t t_0))\) in our range, so \(\gg B/(t t_0)\) primes remain with **both exact orders b**. As b is \(P_0\)-rough, \(h=(d,M)=1\); the subgroup generated by \(2^M\) has order b and contains \(3/2\). There is therefore a true phase \(u\bmod b\) for the anchor \(n=Mu+1\), and these are exactly seed records of the stated type. We have used the actual tame phase, not merely the co-occurrence of quadratic residue symbols.

Summing their weights \(1/b\) over the full dyadic bands inside (157) gives
\[
               \lambda_L\gg\frac1{t_0}
                        \int_{t_0^{3/2}+O(1)}^{W/2-O(1)}\frac{dt}{t}
                       \gg\frac{\log t_0}{t_0}.
\]
The last integral has size at least a fixed positive multiple of \(\log t_0\). This proves the seed lower bound for the actual intensity. Note that no auxiliary polynomial roughness of n was imposed; this is why no additional phase filter at primes dividing b is needed here.

If \(\lambda<1/2\), the elementary actual union bound already gives a void proportion at least \(1/2-o(1)\). Otherwise under (158) the high intensity \(\lambda_H=\lambda-\lambda_L-\lambda_M\) is at least \(1/3\) for all sufficiently large X, since the two smaller intensities tend to zero. Substituting the seed lower bound in (156), and choosing \(c_*\) smaller than the resulting fixed gain coefficient, yields the claimed \(c_{**}(\log t_0)/t_0\) void proportion. The \(O(1/t_0)\) error is lower order.

The improvement here vanishes with X, but is larger than the errors and crosses the union-bound threshold \(\lambda=1\) for an actual family of compressed tame phases. For larger fixed total masses, intermediate and high rank-cluster redundancies still obstruct a uniform positive void bound. This result neither controls all tame phases nor excludes unrestricted ordinary square owners.


## 29. An unconditional nearby-rank overlap bound for fixed residual menus

The fixed-menu conclusion of §27, including the quantitative low-rank pair estimate (159), can in fact be proved without the phase-sensitive ERH probe of §26. For small and intermediate common divisors, two-dimensional elementary sieves suffice. This is unconditional for fixed finite h,i menus, with the same actual finite-interval horizon and the same \(W=t_0^2/\log t_0\). The unfiltered anchor requires no distributional assumption on phase residues. The upper count on the subpower-rough-squarefree rows of §27 is also valid unconditionally by the same elementary progression sieve. The row-level extension in §27.4 to growing menus uses ERH for its tail estimates and is not included in this unconditional assertion.

In fact the argument is available for any fixed finite set of coefficients \(K=ih\), with one arbitrary progression residue per prime record \(p=Kb+1\), rough b, on the actual anchor interval, assuming any two distinct records with the same prime are incompatible. Our true phase records have exactly this property. Rank and phase definitions need not otherwise be used in the pair bound.

We retain all notation of §27. In particular for an actual compatible pair with common divisor \(g=\gcd(b_1,b_2)\), the normalized intersection upper bound is \((1+o(1))g/(b_1b_2)\), uniformly in the stated rank horizon. The elementary upper count for a fixed coefficient K, rough a, and rough variable \(m\) in a constant-ratio interval of size \(Y\gg P_0\), with \(Kam+1\) prime, is
\[
              \sum_{\substack{m\asymp Y\\m\ P_0\text{-rough}\\
                                       Kam+1\ {\rm prime}}} \frac1m
                       \ll_K \frac1{(\log Y)t_0}.                   \tag{161}
\]
Here \(a\le X^{C}\) is \(P_0\)-rough and C fixed. This is precisely the two-form sieve in (148), applied for one dyad, with zero roots for m below \(\min(P_0,Y^{\epsilon_0})\) and roots of \(Kam+1\) below \(Y^{\epsilon_0}\). Omission factors from prime divisors of a are bounded by \(1+o(1)\) by (147); the fixed K only costs a constant. The dimension-two product and CRT error stated there prove (161) uniformly and unconditionally. We also use that the reciprocal sum of rough integers m in a dyad \(Y\gg P_0\) is \(O(1/t_0)\), by the one-dimensional upper sieve without the second form.

Fix dyadic compressed ranks \(B_1<b_1\le2B_1,\ B_2<b_2\le2B_2\), \(B_1\le B_2\), with \(t_j=\log B_j\) and \(B_j\ge P_0/2\). Write \(b_j=g m_j\). Overcounting by all such triples, ignoring phase compatibility except for same-prime incompatible records and ignoring the condition \((m_1,m_2)=1\), contributes at most the sum of \(1/(g m_1m_2)\) over triples with both prime forms \(K_jg m_j+1\). Fix a constant \(0<\kappa<1/2\) and group the nontrivial shared divisors as follows.

**Small common divisor, \(1<g\le B_1^\kappa\).** For each fixed rough g, the cofactor dyads \(m_j\asymp B_j/g\) have \(\log m_j\asymp t_j\). Independently apply (161) in the two m variables. The total is bounded by
\[
         \ll \frac1{t_1t_2t_0^2}
             \sum_{\substack{1<g\le B_1^\kappa\\g\ P_0\text{-rough}}}\frac1g
              \ll\frac1{t_2 t_0^3}.
\]
The last reciprocal sum is \(O(t_1/t_0)\) by dyadic summation of the rough integer upper sieve; if \(B_1^\kappa<P_0\) it is empty. Notice the exact phase does not enter this estimate.

**Intermediate common divisor, \(B_1^\kappa<g\le B_2^\kappa\).** For fixed g, apply (161) to \(m_2\asymp B_2/g\) with \(\log m_2\asymp t_2\), costing \(O(1/(t_2t_0))\). To bound the remaining weighted sum over g and \(m_1\), first take \(m_1>1\). In each g dyad \(G<g\le2G,\ G\gg B_1^\kappa,\ G\ll B_1\), one has \(\log G\asymp_\kappa t_1\), and \(m_1\) belongs to a constant-ratio interval \(m_1\asymp B_1/G\). For each fixed rough \(m_1\), apply (161) to g with coefficient \(K_1m_1\), treating \(a=m_1\). This gives reciprocal g sum \(O(1/(t_1t_0))\). The rough \(m_1>1\) sum over its interval costs \(O(1/t_0)\). There are \(O(t_1)\) choices of g dyads, giving total weighted g,\(m_1\) bound \(O(t_0^{-2})\). If \(m_1=1\), then \(g=b_1\) occupies only a fixed number of dyads and the same two-form sieve yields \(O(1/(t_1 t_0))\). Thus the intermediate common-divisor weighted pair bound is
\[
                   O\left(\frac1{t_2t_0^3}
                                 +\frac1{t_1t_2t_0^2}\right).       \tag{162}
\]

**Large common divisor, \(g>B_2^\kappa\).** Retain the elementary three-form bound (155) of §27, with no phase probe. The singular-factor average (153) and distinct-prime-coefficient condition remain necessary here.

Combining these three ranges, the new terms beyond (155) are bounded by (162). Summing its first term in nearby rank dyads \(|t_1-t_2|\le W+O(1)\) is the same \(O((1+W)\log L/t_0^3)=o(1)\) as in §27. For the second term, when \(t_2\le 2W+O(1)\), drop the nearby restriction to bound the sum by \(O((1+\log(2W/t_0))^2/t_0^2)=o(1)\). For larger \(t_2\), \(t_1\asymp t_2\) and there are \(O(W+1)\) choices of its dyad, giving summed \(O((1+W)/t_0^2\int_{2W}^\infty dt/t^2)=O(t_0^{-2})\). Hence the entire noncoprime nearby-rank pair contribution is unconditionally \(o(1)\).

For the coprime case use (161) with \(a=1\) on b itself. The dyadic harmonic intensity is \(O(1/(t t_0))\), so the same nearby-pair product summation of §27 gives \(o(1)\) unconditionally. Actual CRT endpoint counts (or the rough progression upper sieve) transfer these weights to the finite interval as before. This proves the unconditional fixed-menu version of (152).

For the quantitative low-rank bound in §28 restrict all ranks to \(b\le e^W\). The first term of (162) sums to \(O(W\log(2W)/t_0^3)=O(1/t_0)\), and the second to \(O((1+\log(2W/t_0))^2/t_0^2)=o(1/t_0)\). Together with (155) in the large-divisor range and the coprime harmonic product, this proves (159) unconditionally on the actual anchor. The high conditional mean and the seed lower count of §28 continue to use the named ERH; only the low paired-overlap input no longer needs it.

Thus the separation of actual nearby-rank hits does not depend on any conjecture about distributions of discrete logarithms, even under fixed arbitrary phase residue assignments. No bound for intermediate rank gaps or singleton high first phases is implied.


### A weaker unconditional void criterion with one known low phase

There is also a tiny unconditional version of the near-critical void implication on the unfiltered integer anchor, if one **actual** low phase record is given. Let that record have compressed rank \(b_0\le e^W\) and denote its phase event by E. Take a disjoint high list \(\mathcal A_H\) of actual records, for example with ranks \(b\ge e^{C_1W}\), within the same fixed finite menus and upper rank bound \(X^\rho\) for any fixed \(\rho<1\). Let \(\lambda_H\) be its intensity, and let the entire list including the one low record, the high list, and any other records have intensity \(\lambda\).

For every high record with \((b,b_0)=1\) the exact CRT count on E gives conditional mean \(1/b+O(b_0/S)\). The others have nonnegative conditional contribution. By the elementary fixed-menu bound (148), the lost noncoprime intensity is at most \(C\sum_{q\mid b_0}1/q=o(1)\) uniformly, since \(b_0\) is \(P_0\)-rough and \(\log b_0\le W\). The total conditional endpoint error is \(O(b_0 X^\rho/S)=o(1)\), there being \(O(X^\rho)\) records in the fixed menus. Thus unconditionally
\[
                E[1_E Z_H]\ge(\lambda_H-o(1))/b_0 .
\]
In the union bound for the entire list, count the high hits only outside E. The ordinary interval endpoint errors for the individual counts are \(O(X^\rho/S)=o(1/b_0)\). This proves
\[
                        \delta_{\mathcal A}
                    \ge 1-\lambda+(\lambda_H-o(1))/b_0 .
\]
For example when \(\lambda_H\ge1/2\) and \(\lambda\le 1+1/(4b_0)\), this gives an actual positive void fraction \(\gg 1/b_0\). This is a weaker threshold improvement than (158), but needs no ERH conditional-mean probe or seed-density theorem. It is conditional on being given the actual low record and the stated total intensities; no unconditional existence or density of the required seed list is asserted.


### Entire low-rank range

There is a wider initial-range consequence of the same elementary bounds. Instead of imposing (152), take **both** compressed ranks up to \(\exp(T)\), with
\[
                            T=t_0^3/\log t_0 .
\]
In the first terms \(O(1/(t_2t_0^3))\) of (155) and (162), the number of smaller dyads is \(O(t_2)\); thus the total is \(O(T/t_0^3)=o(1)\). The second term of (162) contributes \(O((1+\log(T/t_0))^2/t_0^2)=o(1)\) over all ordered dyads; the one-fixed and both-fixed terms of (155) contribute \(O((1+\log(T/t_0))/t_0^2)\) and \(O(t_0^{-2})\). The coprime harmonic pair bound is \(O((1+\log(T/t_0))^2/t_0^2)\). Hence the total actual pair intersection proportion is \(o(1)\) over this **entire** initial range for fixed finite menus, even without the log-rank difference restriction (152). For the quantitative low pair bound with \(T=W=t_0^2/\log t_0\), the very same calculation gives the sharper \(O(1/(t_0\log t_0)+(\log t_0)^2/t_0^2)\) in place of \(O(1/t_0)\) in (159). The weaker bound already used in §28 remains valid.

## 30. Finite menus actually crossing critical intensity

The critical-intensity criterion can be made nonvacuous with a suitable fixed finite menu. Keep the \(s=-1,c=-3,i=2\) records, allow \(h=1\) and a fixed finite set of primes \(\ell\ge5\), and choose any fixed \(0<\rho<1\). Under the same named Dedekind ERH, there is a choice of this fixed menu for which the total actual harmonic mass of the full list is eventually greater than \(1+\epsilon_0\) for a fixed \(\epsilon_0>0\). Thus a sublist containing the explicit seed of §28 part 2 and with intensity strictly greater than 1 always exists within the allowed margin (158).

For one fixed \(\ell\ge5\), write \(p=2\ell b+1\), where \(b\) is \(P_0\)-rough. Consider primes with
\[
 p\equiv23\bmod24,\qquad v_\ell(p-1)=1,\qquad
 3/2\text{ an }\ell\text{-th power mod }p,\qquad
 2\text{ not an }\ell\text{-th power mod }p .
\]
Since \(p\equiv23\bmod24\), both bases are squares. The stated \(\ell\) conditions imply \(\operatorname{ord}_p(2)\) divides \(\ell b\) and has exact \(\ell\)-part \(\ell\), while \(\operatorname{ord}_p(3/2)\mid b\). The base Chebotarev density is
\[
 D_\ell=\frac1{8\ell}\frac{\ell-1}{\ell^2}.
\]
Indeed, over \(C=\mathbb Q(\zeta_{24\ell^2})\) the \(\ell\)-radicals of \(2,3/2\) give degree \(\ell^2\). Their valuation vectors at 2 and 3 are a unimodular pair. Any nonzero combination modulo \(\ell\) is not an \(\ell\)-th power in an abelian cyclotomic field: it has a rational prime valuation not divisible by \(\ell\), its real \(\ell\)-th root has degree \(\ell\) over \(\mathbb Q\) by that valuation, and the real root field is not normal for odd \(\ell\). All roots differ by elements of \(\mu_\ell\subset C\), so none lies in \(C\). Kummer theory gives the degree, without an independence assumption. Conditional on a cyclotomic Frobenius with \(p\equiv1\bmod\ell\), the translation pair is uniform; the specified zero/nonzero condition has fraction \((\ell-1)/\ell^2\) and is conjugacy invariant. Among cyclotomic elements the mod24 condition and valuation \(v_\ell(p-1)=1\) have fractions \(1/8\) and \(1/\ell\) independently by CRT.

We impose \(P_0\)-roughness of \(b\) as in §28 part 2, with the sifting primes now \(q\in[5,P_0]\setminus\{\ell\}\) (2, 3, and \(\ell\) are already absent). A squarefree sieve divisor \(j\) supported on these primes requires \(p\equiv1\bmod j\). The field \(C(2^{1/\ell},(3/2)^{1/\ell})\) is ramified only at \(2,3,\ell\), so adjoining \(\zeta_j\) multiplies its degree by \(\varphi(j)\): the intersection is unramified at every finite prime. Thus the main density for this added condition is \(D_\ell/\varphi(j)\). The field degree is \(O_\ell(j)\) and log discriminant \(O_\ell(j\log(2j))\), from the cyclotomic and fixed radical tower bounds above. The ordinary general-class effective Chebotarev theorem under Dedekind GRH (e.g. Grenié–Molteni, https://sites.unimi.it/molteni/research/papers-pdf/44-molteni-An_explicit_Chebotarev_density_theorem_under_GRH.pdf, Theorem 1.1) gives error \(O_\ell(\sqrt B\,j^2(\log B)^C)\) on bands of \(b\asymp B\), even with this crude polynomial degree loss. Choose \(\sigma<1/6\) and sieve level \(B^\sigma\); summing the errors is power-saving. The dimension-one Rosser upper and lower coefficients tend to one uniformly as \((\sigma t)/t_0\to\infty\), in the bands from \(t=\log B\ge t_{\min}=t_0(\log t_0)^2+O(1)\) through \(\rho L+O(1)\). This follows by first taking any fixed sufficiently large sieve parameter, then letting it grow (the level \(P_0^{s_0}\) is always available for fixed \(s_0\)). Hence the count in a fixed ratio interval \(B<b\le(1+\delta)B\), \(\delta>0\) fixed, is asymptotically
\[
 (1+o_\ell(1))\frac{2\ell D_\ell\delta B}{t}
                 \prod_{\substack{5\le q\le P_0\\q\ne\ell}}
                                 (1-1/(q-1)).
\]
Write \(C_{\rm tw}=\prod_{q>2}(1-1/(q-1)^2)\) over primes and \(C_*=e^{-\gamma}C_{\rm tw}\). By Mertens the product is \((1+o(1))4C_* (\ell-1)/((\ell-2)t_0)\).

For exact orders, if either order misses a prime divisor \(q\) of \(b\), then \(q>P_0\) and that base is a \(2q\)-th power modulo \(p\). Apply the same three-range Hooley estimate as in §28 part 2, with the constants allowed to depend on fixed \(\ell\) and interval ratio \(\delta\). The small-range loss main \(O_\ell(B/(P_0t))\) and power-logarithmic errors, middle loss \(O_\ell(B\log t/t^2)\), and large-range numerator-product loss \(O_\ell(B/t^{2A+1})\) are all \(o_\ell(B/(tt_0))\) uniformly: in particular \(t_0\log t/t=o(1)\) for \(t\ge t_{\min}\). For the large range the reduced order bound is \(O_\ell(\sqrt B/t^A)\) since \(p\asymp_\ell B\). These deletions leave the same asymptotic with \(\operatorname{ord}_p(2)=\ell b\), \(\operatorname{ord}_p(3/2)=b\). Because \(\ell\mid M\) for large X and \(b\) is rough, \(h=(d,M)=\ell\). The base \(2^M\) has order \(b\); the target \(3/2\) belongs to its unique subgroup of size \(b\), so every surviving prime gives an actual phase in the list.

Consequently this single fixed-\(\ell\) sublist has harmonic intensity, restricted to \(e^{t_{\min}}<b\le X^\rho\), tending to
\[
 C_\ell=C_*\frac{(\ell-1)^2}{\ell^2(\ell-2)}.
\]
To verify the constant, the count main per unit \(b\) is \(C_\ell/(t t_0)\), by the preceding density and Mertens product. Weight each fixed ratio interval by \(1/b\); bounding by its endpoints and then taking \(\delta\downarrow0\) gives the integral \(C_\ell t_0^{-1}\int_{t_{\min}}^{\rho L}dt/t\). This tends to \(C_\ell\) since \(t_0\sim\log L\) and \(\log t_{\min}=o(t_0)\). Partial bands may be omitted for a lower bound with negligible loss. All estimates here are for each fixed \(\ell\), and therefore for any fixed finite menu.

Since \(C_\ell\sim C_*/\ell\), choose a fixed finite set of primes \(\ell\ge5\) with \(\sum C_\ell>1+\epsilon_0\), using divergence of prime reciprocals. Distinct h correspond to distinct records. The full list then has intensity \(>1+\epsilon_0\) eventually. It contains the \(h=1,i=2,c=-3\) seed in §28 part 2, whose low mass tends to zero, and the remaining records can be ordered to choose a first crossing of 1. If equality happens, add one more record. Each addition is at most \(1/P_0\); the resulting list has intensity strictly greater than 1 and satisfies (158), hence its actual finite-interval void fraction is positive by (156). This is an existence statement for a sublist of real tame contacts and a fixed finite menu; the full list is not shown avoidable, and there is still no unrestricted ordinary-square exclusion or fixed-shift squarefree-infinitude result.


### Full rank prefixes past the critical cutoff

Under the assumptions and fixed choice of menu of §30, let \(\Lambda(D)\) be the sum of \(1/b\) over **all** actual records of that menu with \(b\le D\), not merely the exact-order prime subset used for the lower count. Define \(D_1\) and \(D_2\) as the smallest ranks where \(\Lambda\) reaches \(1\) and \(1+(c_*/2)\log t_0/t_0\), respectively, with the constant \(c_*\) from (158). Both exist below \(X^\rho\) for all large X by §30. At each rank the jump is at most a fixed menu cardinality divided by that rank, since \(p=ihb+1\) and each prime gives at most one phase per sign. Thus the jumps are \(O(1/P_0)=o(\log t_0/t_0)\). The elementary dyadic upper count (161) with \(a=1\) gives \(\Lambda(e^{C_1W})=O(\log t_0/t_0)=o(1)\), so \(D_1>e^{C_1W}\) and both prefixes contain the entire seed (157).

Consequently (158) applies to the entire rank prefix through \(D_2\). A proportion \(\gg\log t_0/t_0\) of the unfiltered actual anchor rows avoids **every** selected-menu tame contact of compressed rank \(b\le D_2\), although the actual reciprocal sum has crossed 1. Moreover this extends the rank horizon quantitatively. By (161), partial summation or dyadic subdivision gives, uniformly for \(e^{C_1W}<D_1\le D_2\le X^\rho\),
\[
 \Lambda(D_2)-\Lambda(D_1)\ll \frac{1}{t_0}\left(\log\frac{\log D_2}{\log D_1}+\frac{1}{\log D_1}\right).
\]
Indeed each full or partial dyad contributes at most \(C/(t_0\log B)\), and integration of this decreasing harmonic weight, with one end-band term, gives the display. Conversely the difference of the two threshold intensities, allowing for the jump at \(D_1\), is at least \((c_*/3)\log t_0/t_0\) for large X. It follows that for some fixed \(a>0\), depending only on the menus and the fixed constants of §28,
\[
        \log D_2\ge t_0^a\log D_1,qquad D_2\ge D_1^{t_0^a}.
\]
This is a rank-cutoff statement on a full prefix of the stated fixed finite menu. It is not an avoidance theorem for the complete menu through \(X^\rho\), nor for all prime-square owners. Dedekind ERH is used in the seed existence and the conditional high-rank mean, while the horizon comparison itself uses only the elementary upper sieve.


## 31. Finite-interval Lovász-lemma avoidance with unbounded harmonic intensity, and simultaneous ordinary-square clearance

A different, much smaller roughness anchor permits an actual full-prefix void bound well above the reciprocal-sum threshold, without a rank separation or any hypothesis on the individual phase residues. On these same rows one can delete a large unconditional range of **all** ordinary prime-square owners, not merely those in the selected tame menus. The rank horizon for the selected tame list here is subpower in X; this does not supersede the \(X^\rho\) horizon of §28.

Put \(L=\log X,\ U=\log L,\ V=\log U\), take any fixed \(\epsilon>0,\ 0<\delta<1\), and set
\[
 P_0=\lfloor V^{2+\epsilon}\rfloor,\quad t_0=\log P_0,\quad
 R=V/t_0,\quad M=\operatorname{lcm}(1,\ldots,P_0)^2,\quad
 B=L^\delta,\quad D_{\max}=\exp(U^2).
\]
All these quantities are used only for sufficiently large X. Thus \(R\to\infty,\ R^2/P_0=o(1),\ R/P_0=o(1)\). The actual integer anchor is \(n=M u+1\in[X,2X]\), with \(S=X/M=X^{1-o(1)}\) rows to within \(O(1)\).

Fix any finite menu of positive pairs \((h,i)\) and signs \(c\in\{-3,3\}\). The selected tame records are the actual ones as in §28: \(p=ihb+1,\ d=\operatorname{ord}_p(2)=hb,\ h=(d,M)\), \(b\) is \(P_0\)-rough, and \(\operatorname{ord}_p(-c/2)=b\). Each has one actual core phase \(u\bmod b\). Restrict to \(P_0<b\le D_{\max}\); multiplicity of a prescribed b in the list is bounded by the fixed menu. For the avoidance estimates in parts 1–3, **arbitrary** assignments of the residue \(u\bmod b\) for records with prime \(ihb+1\) are allowed, even with repeated b or repeated residues of bounded menu multiplicity. In part 4 the actual phase condition is essential.

Let \(\Lambda(D)=\sum_{b\le D}1/b\) over the full selected list, with multiplicity. There is a fixed \(c_0>0\), depending only on the menus, such that, with
\[
                D_*=\exp((\log B)\exp(c_0t_0))=B^{P_0^{c_0}},
                                                                    \tag{163}
\]
a proportion at least \(\exp(-O(R))\) of the actual anchor rows avoids **every** phase of the full selected list up to \(D_*\). The same rows can simultaneously avoid all ordinary prime squares of both shifts \(2^n-3,2^n+3\) in the following ranges, for any fixed \(0<\eta<1\):
\[
                p\le X^{1-\eta}
                \quad\hbox{or}\quad
                p\,\operatorname{ord}_p(2)\le X^{5/3-\eta}.          \tag{164}
\]
These latter ranges need no fixed h or i restriction. The void bound and (164) are unconditional. If the selected list contains the actual seed \(h=1,i=2,c=-3\), under the named Dedekind ERH of §28 it has
\[
                   \Lambda(B)\gg R\longrightarrow\infty .          \tag{165}
\]
Thus in this actual example the complete prefix avoidance goes beyond a reciprocal-sum threshold by an **unbounded** amount. One may also choose the first full rank prefix reaching \(\Lambda(B)+1/2\) in place of \(D_*\), under the same ERH and seed assumption. No unrestricted high-period singleton or common nonordinary owner theorem is asserted.

### 1. Uniform harmonic dependency bounds

Write \(m_g(\mathcal A)=\sum_{\mathcal A:g\mid b}1/b\), where \(\mathcal A\) is any sublist through \(D_{\max}\). For every \(P_0\)-rough positive g put \(f(g)=\prod_{q\mid g}(1-1/q)^{-1}\), with primes q. The elementary upper sieve proof of (148), retaining its omitted-prime factor rather than using (147), gives
\[
                    m_g(\mathcal A)\ll R\,f(g)/g.                 \tag{166}
\]
Indeed write \(b=gm\), \(p=Kgm+1\) with fixed \(K=ih\). The case \(m=1\) costs \(O(1/g)\). For \(Y<m\le2Y\), \(Y\ge P_0/2\), sift the form m to \(\min(P_0,Y^\nu)\) and the prime form to \(Y^\nu\), with fixed sufficiently small \(\nu>0\). The two-dimensional upper product is \(O(f(g)/(t_0\log Y))\): primes dividing fixed K change only the constant, and each prime divisor of g omits at most one prime-form root; the omission ratio is \((1-1/q)^{-1}\) if only that form is sifted, or \((q-1)/(q-2)=(1-1/q)^{-1}(1+O(q^{-2}))\) if both are sifted. The product of the latter corrections is bounded. The first sifting cutoff has logarithm \(\gg t_0\). The same elementary sieve remainder \(O(Y^{1/2}(1+\log Y)^7)\) as in (148), or a larger fixed logarithmic power, is negligible uniformly for \(Y\ge P_0/2\), since both \(t_0\) and \(\log Y\) are at most a constant times \(\log Y\). Consequently the dyadic reciprocal m sum is \(O(f(g)/(t_0\log Y))\), after increasing the constant. Summing to \(D_{\max}\) gives \(O(f(g)(1+\log\log D_{\max}/t_0))=O(R f(g))\). This proves (166) with no uniform assumption about the size of \(f(g)\).

In particular \(\Lambda(D_{\max})=O(R)\), and for every prime \(q>P_0\), \(m_q\ll R/q\). The same dyadic bound for \(g=1\), including the end-band term, gives
\[
 \Lambda(D_*)-\Lambda(B)
       \ll t_0^{-1}\left(\log(\log D_*/\log B)+1/\log B\right).
                                                                    \tag{167}
\]
Choose \(c_0>0\) sufficiently small so that the right side is \(<1/4\) for all large X. The claimed (163) indeed satisfies \(D_*<D_{\max}\), since \(\log D_*=\delta U V^{(2+\epsilon)c_0}<U^2\) eventually.

### 2. Exact CRT low void and a uniform conditional estimate

Let \(\mathcal L\) be the entire list through B, and give its event corresponding to b the weight \(w=1/b\). Endow records with the ordinary dependency graph joining any two distinct records whose moduli share a prime factor. For a record A define \(\nu_A\) as the sum of weights of its neighbors in \(\mathcal L\), excluding itself. The total weighted neighbor mass satisfies
\[
               \sum_{A\in\mathcal L}w_A\nu_A
       \le \sum_{q>P_0}m_q(\mathcal L)^2
       \ll R^2/P_0=o(1),                                          \tag{168}
\]
where the last estimate uses \(\sum_{j>P_0}j^{-2}\ll1/P_0\). Delete from \(\mathcal L\) every record with \(\nu_A>1/8\); their total weight is \(O(R^2/P_0)=o(1)\). Denote the retained list by G, and its total weight by \(\lambda_G\).

Let \(Q=\operatorname{lcm}(b:A_b\in G)\), with \(Q=1\) if G is empty. On the finite probability space of uniform residues modulo Q, the prime-power CRT variables are independent. Each event A depends only on the coordinates at primes dividing its modulus, so is independent of the joint family of its nonneighbors. In particular this is the usual dependency graph of the asymmetric Lovász local lemma, even for nonsquarefree b. With \(x_A=2w_A\), for large X all \(x_A\le1/2\), and
\[
    x_A\prod_{A'\sim A}(1-x_{A'})
      \ge 2w_A\exp(-4\nu_A)>w_A.
\]
Thus the lemma gives the proportion \(\beta\) of allowed residues avoiding G as
\[
                \beta\ge\prod_{A\in G}(1-x_A)
                       \ge\exp(-4\lambda_G)=\exp(-O(R)).            \tag{169}
\]

We use also its elementary conditional bound on a new event E having modulus T and one forbidden residue. Work on uniform residues modulo \(\operatorname{lcm}(Q,T)\); all the previous probabilities and the same dependency graph on G are unchanged. Let \(N(E)\) be the records of G sharing a prime factor with T, and \(\nu(T)=\sum_{A\in N(E)}w_A\). Then
\[
              \Pr(E\mid \text{no G})\le T^{-1}\exp(4\nu(T)).
                                                                    \tag{170}
\]
For completeness, the standard inductive proof of the local lemma gives \(\Pr(A\mid\text{avoid any subset of the other events})\le x_A\). In the induction, separate the avoided neighbors and nonneighbors of A: the numerator is at most \(\Pr(A)\) after conditioning on the nonneighbors by independence, and the denominator for additionally avoiding its neighbors is at least the product of \(1-x_{A'}\), by the smaller-conditioning-set bounds. This proves the induction (also showing all conditioning probabilities are positive). For the new E, condition first on avoiding its nonneighbors, under which its probability is exactly \(1/T\); then the denominator for additionally avoiding its neighbors is again at least \(\prod_{A'\in N(E)}(1-x_{A'})\) by the just-proved bounds. Its reciprocal is at most \(\exp(4\nu(T))\). This proves (170), without needing any assumption about the mutual independence of E and its neighbors.

### 3. Summed conditional cost of the remaining tame phases

Let H consist of the omitted low records and all records with \(B<b\le D_*\), so \(\lambda_H=\Lambda(D_*)-\lambda_G<1/4+o(1)\) by (167)–(168). For each prime \(q>P_0\) put \(a_q=\exp(4m_q(G))-1\). By (166), \(a_q\ll R/q\) uniformly, since \(R/P_0=o(1)\). For squarefree g supported above \(P_0\), write \(a(g)=\prod_{q\mid g}a_q\). The neighbor weight of any event of modulus b is at most \(\sum_{q\mid b,q>P_0}m_q(G)\). Therefore
\[
 \begin{split}
 \sum_{A_b\in H}\frac{\exp(4\nu(b))-1}{b}
   &\le \sum_{\substack{g>1\ {\rm squarefree}\\g\ P_0{\rm -rough}}}
                              a(g)m_g(H)\\
   &\ll R\left[\prod_{q>P_0}\left(1+\frac{C R}{q^2(1-1/q)}\right)-1\right]
     \ll R^2/P_0=o(1).                                            \tag{171}
 \end{split}
\]
All expansions are nonnegative. The infinite product converges and its logarithm is \(O(R/P_0)=o(1)\), justifying the last estimate. This is the key average that avoids the need for either actual phase independence or any rank-gap restriction.

Since \(Q\mid\operatorname{lcm}(1,\ldots,\lfloor B\rfloor)\), the elementary Chebyshev bound gives \(\log Q=O(B)=o(L)\), and \(M=X^{o(1)}\). Thus \(Q=X^{o(1)}\). On the actual core interval of length \(S+O(1)\), counting each allowed residue modulo Q gives void proportion \(\beta+O(\beta Q/S)\): there are exactly \(\beta Q\) such residues. For any additional event E of one residue modulo any T, its intersection with each allowed Q residue is either empty or one CRT residue modulo \(\operatorname{lcm}(Q,T)\), with count error \(O(1)\). Thus its intersection proportion with the G void differs from the uniform CRT value by \(O(\beta Q/S)\), **independent of T**. For the fixed tame menus H contains \(O(D_{\max})=X^{o(1)}\) records. Summing these endpoint errors costs \(o(\beta)\).

From (170)–(171) the sum of all H intersection proportions with the actual G void is at most \(\beta(\lambda_H+o(1))\). Removing these phases leaves at least \(\beta(1-\lambda_H-o(1))\ge\beta/2\), proving (163) on the actual interval.

### 4. Simultaneous ordinary squares in the original shifted exponential rows

For a prime \(p\le P_0\), the anchor \(n=Mu+1\) has \(2^n\equiv2\bmod p^2\) for odd p, since \(p(p-1)\mid M\). Neither \(2-3=-1\) nor \(2+3=5\) has a prime square factor, and \(p=2\) cannot own either odd shift. For \(p>P_0\), let \(d=\operatorname{ord}_p(2)\) and \(b=d/(d,M)\) with **no** menu or roughness restriction. An ordinary prime means \(v_p(2^d-1)=1\), so \(2^M\) has order exactly \(T=pb\) modulo \(p^2\) (as \(p\nmid M\)). Whenever a square phase for sign c is soluble, it is a single core residue modulo T. Moreover the necessary tame relation \((-c/2)^b\equiv1\bmod p\) gives \(p\mid ((-c)^b-2^b)\), a nonzero integer of magnitude at most \(2\cdot3^b\). Hence \(b\gg\log p\) uniformly for both signs.

Let \(\mathcal O\) be any collection of these ordinary square phase records (with at most two signs per p). Their unconditional harmonic sum and weighted divisor bounds over the entire collection are
\[
 \sum_{\mathcal O}\frac1T\ll\sum_{p>P_0}\frac1{p\log p}
                          \ll 1/t_0=o(1),\qquad
 m_g^{\mathcal O}:=\sum_{\mathcal O:g\mid T}\frac1T
                          \ll 1/\varphi(g)\quad(g>1\text{ squarefree }P_0\text{-rough}).
                                                                    \tag{172}
\]
Here the first estimate follows from the prime upper bound and partial summation. For the second, if \(p\nmid g\) then \(g\mid b\mid d\mid p-1\), since \(p\nmid b\). Such p satisfy \(p\equiv1\bmod g\). In \(g<p\le2g\) at most one p contributes \(O(1/(g\log g))\). For \(2^j g<p\le2^{j+1}g\), \(j\ge1\), Brun–Titchmarsh bounds the prime count by \(O(2^jg/(\varphi(g)j))\). Multiplying by \(O(1/(2^jg(\log g+j)))\) and summing j gives \(O(1/\varphi(g))\), since \(\sum_{j\ge1}1/(j(\log g+j))\) is uniformly bounded for \(g\ge2\). If \(p\mid g\), squarefreeness gives \(g/p\mid b\mid p-1\), so p is the largest prime factor of g and there is at most one such p. Its at most two signs cost \(O(1/g)\). This proves (172).

Use (170) for each ordinary event with its actual T. The same product expansion as in (171), now with \(m_g^{\mathcal O}\ll1/\varphi(g)\) and without the initial R factor, bounds the aggregate conditional inflation by \(O(R/P_0)=o(1)\). Together with (172), the total conditional ordinary cost is \(o(1)\) in the CRT probability spaces of the individual events. To transfer this statement to the actual interval it suffices, as in part 3, that the number of ordinary records considered be \(o(S/Q)\), because each endpoint error relative to \(\beta\) is \(O(Q/S)\).

For the first range in (164) the number of records is \(O(X^{1-\eta})\), which suffices. For the second range write \(Z=X^{5/3-\eta}\). The number of distinct supporting primes with \(pd\le Z\) is \(O(Z^{3/5})\) by the elementary rank-two marker argument: if \(p\le Z^{3/5}\) the trivial count suffices. Otherwise \(d\le Z^{2/5}\), and a necessary tame contact implies \(9\in\langle2\rangle\bmod p\) for either sign. For each such p the monomials \(2^u9^v\) with nonnegative \(u,v\le \lfloor Z^{1/5}\rfloor+1\) contain more than d elements of a subgroup of size d (counted with repetitions). A collision gives a nonzero vector of differences of size \(O(Z^{1/5})\), so p divides the nonzero numerator of \(2^{u'}9^{v'}-1\) for some such vector \((u',v')\). There are \(O(Z^{2/5})\) vectors and each numerator has logarithmic size \(O(Z^{1/5})\), by multiplicative independence of 2 and 9. The product log size is \(O(Z^{3/5})\); its prime divisors above \(Z^{3/5}\) are at most \(O(Z^{3/5}/\log Z)\), in particular \(O(Z^{3/5})\). Thus the second range has \(O(X^{1-3\eta/5})\) records including signs, and its summed endpoint error is also \(o(\beta)\). The two ordinary ranges may be united, counting repetitions only once.

Removing these ordinary owners together with H from the same actual G void loses only an additional \(o(\beta)\), so again leaves at least \(\beta/2\). This proves (164) unconditionally. The argument is independent of whether b for an ordinary owner is rough or whether its h or i is in the selected tame menu.

### 5. Unbounded intensity on an actual fixed menu

Finally suppose the menu contains \(h=1,i=2,c=-3\). Under Dedekind ERH use exactly the prime AP, Rosser sieve and three-range Hooley deletion proof of §28 part 2 (or §30 with the \(h=1\) seed). Its conclusion is uniform in dyads of b with \(t=\log B'\ge t_{\min}=t_0(\log t_0)^2+O(1)\) and \(B'\le D_{\max}\), on the present anchor too. In fact the sieve parameter grows as \(t/t_0\), the relative small-q loss is \(O(t_0/P_0)=o(1)\), the middle-q loss is \(O(t_0\log t/t)=o(1)\) uniformly from \(t_{\min}\), and the high-q product loss and effective Chebotarev errors have the same power-log margins as there. In each full dyad there are \(\gg B'/(t t_0)\) primes \(p=2b+1\equiv23\bmod24\), b \(P_0\)-rough, with both base orders exactly b. Each gives an actual phase since \((b,M)=1\).

Summing their weights in dyads from \(e^{t_{\min}}\) to B gives
\[
       \Lambda(B)\gg t_0^{-1}\int_{t_{\min}+O(1)}^{\log B-O(1)}
                             \frac{dt}{t}
                   \gg V/t_0=R,
\]
because \(\log\log B=V+O(1)\) and \(\log t_{\min}=o(V)\). The same seed over the bands from B to \(D_{\max}\) gives additional mass \(\gg t_0^{-1}(\log\log D_{\max}-\log\log B+O(1))\gg R\). Thus the first full prefix threshold \(\Lambda(B)+1/2\) also exists below \(D_{\max}\). Its last jump is \(O(1/B)=o(1)\), so the total H mass there is at most \(1/2+o(1)\). Replacing the preceding void lower bound \(\beta/2\), if necessary, by \(\beta/3\) proves the same \(\exp(-O(R))\) conclusion, with simultaneous ordinary clearance, for that threshold prefix as well.

The unconditional statements hold irrespective of whether the chosen menu has large harmonic intensity; (165) and the alternate threshold specifically use Dedekind ERH to ensure actual nonvacuity. The proof does not give a full squarefree row in an unrestricted fixed shift: native nonordinary owners outside the selected tame menu and the large ordinary periods and primes outside (164) are not covered here.

## 32. Exact full-menu intensity and a genuine rank cutoff for fixed odd drops

The prime-drop calculation of §30 extends without a prime restriction on the fixed \(h\)-menu. We use the original anchor of §§26–30, \(P_0=\lfloor L/(\log L)^2\rfloor\), \(M=\operatorname{lcm}(1,\ldots,P_0)^2\), \(s=-1\), on unfiltered integer rows, under the same named Dedekind ERH. Keep \(i=2\), allow any fixed finite set \(\mathcal H\) of positive \(h\) coprime to 6, and either sign. Define
\[
 C_h=\frac{C_*}{h}\prod_{\ell\mid h}
                         \frac{(\ell-1)^2}{\ell(\ell-2)},\qquad
 A_{\mathcal H}=\sum_{h\in\mathcal H} C_h,\qquad
 C_*=e^{-\gamma}C_{\rm tw}.
\]
The empty product gives \(C_1=C_*\), and prime \(h=\ell\) recovers §30. Then the **complete** menu intensity through \(\exp(L^\theta)\) tends to \(\theta A_{\mathcal H}\), for each fixed \(0<\theta<1\), and through \(X^\rho\) tends to \(A_{\mathcal H}\).

As above \(b\) is \(P_0\)-rough odd, so \(p=2hb+1\) with exact odd order \(hb\) for 2 forces \(p\equiv23\bmod24\); only \(c=-3\) is possible. Put \(R_h=\operatorname{rad}(h)\). The exact powers in the \(h\)-part are selected by:
\[
 \begin{gathered}
 p\equiv1\bmod h,\quad v_\ell(p-1)=v_\ell(h)\quad(\ell\mid h),\\
 2\text{ not an }\ell\text{-th power mod }p\quad(\ell\mid h),\qquad
 3/2\text{ an }h\text{-th power mod }p .
 \end{gathered}
\]
Together with the mod24 condition both bases are squares, the first base has full \(h\)-part in its order (non-\(\ell\)th power means it has the full Sylow \(\ell\)-part in a cyclic group), and the second has no \(h\)-prime part in its order. The extra conditions that neither loses a prime factor of the rough \(b\) are the same Hooley tail deletions as §30.

The cyclotomic fraction for the mod24/AP/valuation conditions is \(1/(8h)\): for each \(\ell^a\Vert h\), there are \(\ell-1\) classes modulo \(\ell^{a+1}\) with exact valuation \(a\), out of \(\varphi(\ell^{a+1})=\ell^a(\ell-1)\); CRT combines them with the independent mod24 class. Over \(C=\mathbb Q(\zeta_{24hR_h})\), the two radical generators \(2^{1/R_h},(3/2)^{1/h}\) have joint degree \(R_h h\). To see this in the common Kummer exponent \(h\), the class of \(2^{h/R_h}\) has order \(R_h\) and that of \(3/2\) has order \(h\), and they are independent up to exactly these orders. Indeed a rational product \(2^{(h/R_h)a}(3/2)^b\) that is an \(h\)-th power in \(C\) is already an \(h\)-th power in \(\mathbb Q\): multiply the root by a suitable \(\mu_h\) to choose the real root. As \(h\) is odd, its minimal polynomial has only one possible real conjugate, and its real field is a subfield of an abelian extension, hence normal; it must be rational. The valuations at 3 and 2 respectively give \(h\mid b\) and \(R_h\mid a\). Thus the claimed degree follows. Conditional on a cyclotomic action fixing \(\mu_h\), the translations are uniform. The first radical must be nontrivial upon projection to every \(\mu_\ell\), and the second translation must vanish. Their fraction is
\[
 \frac1h\prod_{\ell\mid h}(1-1/\ell)=\frac{\varphi(h)}{h^2}.
\]
These conditions are conjugacy invariant. Consequently the base density is \(D_h=\varphi(h)/(8h^3)\).

The fixed field is ramified only at \(6h\); adjoining a squarefree sieve modulus \(j\) on primes \(5\le q\le P_0,\ q\nmid h\) thus multiplies degree by \(\varphi(j)\). The resulting density is \(D_h/\varphi(j)\), with general-class GRH error \(O_h(\sqrt B j^2(\log B)^C)\) as in §30. Rosser upper/lower asymptotics and the same Hooley tail apply uniformly for \(t\ge t_0(\log t_0)^2\) since each \(h\) is fixed. The \(P_0\)-roughness product omits every prime dividing \(h\), and is
\[
 (1+o(1))\frac{4C_*}{t_0}\prod_{\ell\mid h}
                                     \frac{\ell-1}{\ell-2}.
\]
Since \(dp=2h\,db\), the actual count coefficient per unit \(b\) is \(C_h/(t t_0)\), giving the asserted harmonic intensity as before. This counts every actual record in these menus because the conditions are necessary and sufficient. All exact-order loss and error terms are uniform for fixed finite \(\mathcal H\), not for growing \(h\).

The intensity from the initial range \(b<\exp(t_{\min})\), where \(t_{\min}=t_0(\log t_0)^2\), is \(o(1)\): the dyadic upper estimate (146) at \(g=1\) sums to \(O((1+\log(t_{\min}/t_0))/t_0)+o(1)\). For each fixed \(h\), integrate the uniform asymptotic above on fixed ratio bands, bounding reciprocal weights by their endpoints and then letting the fixed interval ratio tend to one, as in §30. The integral
\[
 \frac{1}{t_0}\int_{t_{\min}}^{L^\theta}\frac{dt}{t}\longrightarrow\theta
\]
(or 1 with upper endpoint \(\rho L\)) gives the claimed full-menu limits after summing over the fixed finite menu.

Suppose \(1\in\mathcal H\) and \(A_\mathcal H>1\). For all sufficiently large \(X\), let \(R=R(X)\) be the first compressed rank at which the complete menu intensity strictly exceeds 1, including the entire tied rank group. Such a rank exists below \(X^\rho\). At each tied rank there are \(O_{\mathcal H}(1)\) records, since \(p=2hb+1\) and the menu and signs are fixed. Consequently
\[
 1<\lambda(b\le R)\le1+O_{\mathcal H}(1/P_0).
\]
The proved limit \(\lambda(b\le\exp(L^\theta))\to\theta A_\mathcal H\) for each fixed \(\theta\) implies
\[
 \frac{\log\log R}{\log L}\longrightarrow\frac1{A_\mathcal H}.
\]
Indeed choose fixed \(\theta_-<1/A_\mathcal H<\theta_+<1\), bracket the first exceeding rank between the corresponding truncations, then approach \(1/A_\mathcal H\) from either side. The seed in §28 part 2 is included in the prefix, since its entire low range \(b\le e^W\) has intensity \(o(1)\) by that section, while the crossing exceeds 1. Its overshoot \(O_{\mathcal H}(1/P_0)=o(\log t_0/t_0)\) satisfies (158), and §28 gives an actual void fraction \(\gg_{\mathcal H}\log t_0/t_0\) avoiding every actual record of this complete menu through \(R\).

In particular the menu \(\mathcal H=\{1\le h\le1000:(h,6)=1\}\) already suffices. To certify this without reliance on decimal heuristics, the rational sum
\[
 S=\sum_{\substack{1\le h\le1000\\(h,6)=1}}\frac1h\prod_{\ell\mid h}\frac{(\ell-1)^2}{\ell(\ell-2)}
\]
exceeds \(29/10\), directly checked by exact rational arithmetic. Also \(C_{\rm tw}>13/20\) from its finite product over odd primes through 100 times \(1-1/99\), using the bound on the omitted reciprocal-square sum. Finally \(\gamma\le H_{50}-\log 50<0.59\), so \(e^{-\gamma}>11/20\). Thus \(A_\mathcal H>(29/10)(13/20)(11/20)>1\). The rational checks are:
```python
from fractions import Fraction as F
from math import gcd, isqrt
pr = [p for p in range(2,1001) if all(p%d for d in range(2,isqrt(p)+1))]
S = F(0)
for h in range(1,1001):
    if gcd(h,6)>1: continue
    term = F(1,h)
    for p in pr:
        if h%p==0: term *= F((p-1)**2,p*(p-2))
    S += term
assert S>F(29,10)
T = F(1)
for p in pr:
    if 3<=p<=100: T *= 1-F(1,(p-1)**2)
assert T*(1-F(1,99))>F(13,20)
```
For the Euler constant bound use \(H_{50}<4.5,\ \log50>3.91\), giving \(\gamma<0.59\). The inequalities \(e^{3.91}<50\) and \(e^{0.59}<20/11\) follow by summing the exponential series through \(N=24\) and \(N=10\) respectively and adding the upper tail term \((x^{N+1}/(N+1)!)/(1-x/(N+2))\); these comparisons and \(H_{50}<4.5\) were checked exactly over the rationals. No numerical assumptions on Wieferich primes enter this explicit menu, beyond the named Dedekind ERH already used for actual phase counts. Enlarging the fixed menu gives unbounded \(A_\mathcal H\) since \(C_h\ge C_*/h\) for \((h,6)=1\). All conclusions still concern first-power tame phases through a finite rank cutoff and the fixed menu only.


## 33. A uniform actual phase probe and small shared-gcd intersections for growing index menus

Throughout this section assume Dedekind ERH for the explicitly described radical splitting fields and cyclotomic enlargements. The row-level conclusions below do not assume equidistribution of Fermat quotients or of discrete logarithms. They concern selected polynomial/sparse index ranges and do not cover arbitrary singleton square owners.

Fix an integer base \(a\ge2\) and a nonzero integer shift c with \(a,|c|\) multiplicatively independent. Put \(L=\log X,\ U=\log L\). Choose \(f\to\infty,\ f=o(\log U)\), and \(P_0=\lfloor\exp(U/f)\rfloor,\ t_0=\log P_0,\ M=\operatorname{lcm}(1,\ldots,P_0)^2\). Thus \(P_0\) dominates every fixed power of U, and \(S=X/M=X^{1-o(1)}\). All estimates will be uniform for a residue \(t_*\bmod M\), on the core \(n=t_*+Mu\in[X,2X]\); put \(v=-c/a^{t_*}\). A record is a prime \(p>P_0\), outside the fixed base support, with \(d=\operatorname{ord}_p(a),h=(d,M),i=(p-1)/d,K=ih,b=d/h\) and an actual soluble phase \(u\equiv r_p\bmod b\) for \(a^{Mu}=v\bmod p\). Thus \(p=Kb+1\). The sign of c can range over any fixed finite list of independent shifts. We count records with their shift labels.

Consider the following two types of menu, or a fixed finite union of them. In every compressed rank dyad \(B<b\le2B\), take either the complete range \(K\le C B^\tau\), where \(\tau<1/3\), or any prescribed set of positive K's at most \(C B^\tau\) in number \(O(B^\nu)\), for fixed \(\tau,\nu\ge0\) with \(\tau+2\nu<1\). The first is the second with \(\nu=\tau\). There is no separate bound on h or i and no condition on the exact order of v. Any sublist of the actual records in these menus is allowed. In the first two subsections require b to be \(P_0\)-rough, and \(b>P_0\). This restriction is lifted in §33.3.

### 33.1. Specified actual phase residues, including g sharing factors with K

For **any** positive divisor \(g\mid b\) and any specified residue r modulo g, if \(r_p\equiv r\bmod g\), then \(w=v a^{-Mr}\) is a \(Kg\)-th power modulo p. Indeed \(a^M\) has order b in the group of order \(Kb\), so it is a K-th power in that cyclic group; and \(w=(a^M)^{r_p-r}\) is a g-th power of an element of that same subgroup. Hence p splits completely in the field
\[
 E_{g,r}=\mathbb Q(\zeta_{Kg}, a^{1/i}, w^{1/(Kg)}).
\]
It also splits in the less restrictive field
\[
 E_g=\mathbb Q(\zeta_{Kg},a^{1/i},v^{1/K})
\]
whenever g divides b, without an assumed phase residue. These are Galois fields because \(i\mid K\mid Kg\). The first contains the mixed field at g=1: \(w^{1/K} a^{Mr/K}=v^{1/K}\) up to a root of unity, and \(Mr/K=(Mr/h)/i\) with \(h\mid M\).

Their degrees satisfy
\[
 [E_{g,r}:\mathbb Q]\gg_{a,c} iKg\,\varphi(Kg),\qquad
 [E_g:\mathbb Q]\gg_{a,c} iK\,\varphi(Kg).
 \tag{174}
\]
For clarity, the Kummer lower bound holds over *any cyclotomic base containing the required roots of unity*; it does not require g coprime to i or h. Let N be the larger radical denominator. The Kummer group is generated by the two rational classes with exponents N/i and N divided by the other denominator. Choose a fixed nonzero \(2\times2\) minor \(\Delta\) of the rational-prime valuation vectors of \(a,-c\). Replacing the second base by \(v\) or \(w\) subtracts an integral multiple of the first valuation vector, so the minor is unchanged. If a rational product of the two classes lies in the N-th powers of the cyclotomic field, its positive real absolute N-th root lies in an abelian cyclotomic extension (adjoin \(\zeta_{2N}\) to remove signs). A positive rational radical whose reduced denominator is m has degree exactly m: at every place above a rational prime its ramification index must be divisible by the denominator of that prime's normalized valuation; their least common multiple is m and therefore divides the field degree, which is at most m by the binomial polynomial. If \(m>2\) the field generated by this positive root is real and has a nonreal conjugate, so is not normal over \(\mathbb Q\), impossible inside an abelian extension. Thus all rational valuation numerators times 2 are divisible by N. Applying the adjugate of the chosen valuation minor shows that the two class exponents (modulo their respective denominators) each are annihilated by \(2\Delta\). The kernel has cardinality at most \((2|\Delta|)^2\). This proves (174) by the elementary Kummer degree formula. In particular the specified phase gains a divisor factor \(g\varphi(g)\) in the degree lower bound, uniformly even when g shares K. All fields after adjoining any sieve cyclotomic modulus j lie inside the fixed-base superfield
\[
 \mathbb Q(\zeta_{2Kgj},a^{1/(Kg)},|c|^{1/(Kg)}).
\]
Its logarithmic root discriminant is \(O_{a,c}(\log(2Kgj))\) by the binomial discriminant argument of §26 and [the AC0 note, §9](finite-interval-ac0-crt-void-transfer.md). Thus no coefficient-height loss arises from \(M,r,t_*\).

Let \(N_g(B)\) count records in a compressed rank dyad with \(g\mid b\), and \(N_{g,r}(B)\) those additionally with the specified phase residue. For rough g (including g=1), \(g\le2B\), with \(t=\log B\), there is some fixed \(\kappa>0\) such that
\[
 N_g(B)\ll \frac{B}{t\varphi(g)}+B^{1-\kappa},\qquad
 N_{g,r}(B)\ll \frac{B}{t g\varphi(g)}+B^{1-\kappa}.
 \tag{175}
\]
Here and below g=1 means the unconditioned count. To prove this, use the same sharp ERH split-prime estimate as §26, error \(O_{a,c}(\sqrt{KB}(\log B)^C)\) after normalization by field degree. To enforce rough b, use a one-dimensional Rosser upper sieve with small fixed level exponent \(\sigma>0\), and cutoff \(\min(P_0,B^{\sigma/(2s_0)})\) for fixed large \(s_0\). Omit the primes dividing \(2acK g\); the remaining cyclotomic moduli are coprime to the ramification support and so their degrees multiply exactly. Since g is rough, the omission loss in the upper sieve main term is \(O_{a,c}(K/\varphi(K))\), with \(\log\) cutoff \(\gg t_0\). There are \(O(B^{\sigma}(\log B)^C)\) total sieve coefficient weights. The number of possible pairs i,h is \(O(B^{\nu+o(1)})\), since \(K=ih\) and the divisor function is \(B^{o(1)}\) uniformly. Choose \(\sigma>0\) so that \((1+\tau)/2+\nu+\sigma<1\); the total error saves the fixed power \(\kappa>0\), after absorbing polylogarithmic and divisor factors. For the phase main term use (174) and \(\varphi(Kg)\ge\varphi(K)\varphi(g)\). With \(F_1(n)=n/\varphi(n)\) the sum over indices of the main coefficient is at most
\[
 \sum_{i\ge1}\frac{F_1(i)}{i\varphi(i)}
   \sum_{h\mid M}\frac{F_1(h)}{\varphi(h)}
 \ll t_0 .
\]
The i-series converges, and the h-sum is bounded by its multiplicative product on \(q\le P_0\): each full local factor is \(1+1/q+O(q^{-2})\). This cancels the \(1/t_0\) rough sieve factor. The unconditioned main bound is identical without g in the denominator. All constants are uniform in actual phase residues, the menu sublist, the anchor residue and g. No error is summed over all residues mod g.

### 33.2. Small shared-gcd pair intersections of all rough bounded-power index records

Fix \(\rho,\eta>0\) with \(2\rho<1,\ \eta<\kappa\). Consider any list of these rough records through \(b\le X^\rho\). Write \(\lambda=\sum 1/b\) and \(m_g=\sum_{g\mid b}1/b\) on the list. Summing (175) over rank dyads with \(B\ge\max(P_0,g)/2\) gives
\[
 \lambda\ll U,\qquad m_g\ll U/\varphi(g)+g^{-\kappa}
 \quad(g>1\ \text{rough}).                                      \tag{176}
\]
We prove that the total actual proportion of rows hitting an ordered pair with
\[
                     1<\gcd(b_1,b_2)\le\max(b_1,b_2)^\eta
\]
is \(o(1)\), uniformly in the lists. Incompatible pairs contribute zero. It suffices first to sum their CRT weights \(1/\operatorname{lcm}(b_1,b_2)\). Put the larger rank in a dyad \(B<b_2\le2B\). For a fixed smaller record and a possible actual gcd g, overcount the larger records by requiring only g divides their rank and their residue equals the smaller record's residue mod g. The main term of \(N_{g,r}(B)\) after multiplication by \(g/(B b_1)\) and summation over smaller records is bounded by
\[
 \frac{C}{t}\sum_{\substack{g>1\\g\ {\rm rough}}}\frac{m_g}{\varphi(g)}
 \ll \frac{1}{t}\big(U/P_0+P_0^{-\kappa/2}\big).
\]
Indeed the first term of (176) gives the Euler product \(\sum_{\text{rough }g>1}\varphi(g)^{-2}\ll1/P_0\), since the sum of its local nonconstant factors is \(O(\sum_{q>P_0}q^{-2})\); the second term is bounded by \(\sum_{g>P_0}g^{-\kappa}/\varphi(g)\ll P_0^{-\kappa/2}\). The error term from (175) in this dyad is
\[
 \ll B^{-\kappa}(2B)^\eta
       \sum_{b_1\le2B} \frac{\tau(b_1)}{b_1}
 \ll U B^{-\kappa+\eta+o(1)},
\]
where the sum is over actual records and \(\tau(b_1)=B^{o(1)}\) uniformly. The dyadic sums are \(O(U^2/P_0+UP_0^{-\kappa/2}+UP_0^{-\delta_0})=o(1)\) for some \(\delta_0>0\). In fact these decay faster than any fixed power of \(1/U\), because \(P_0\) dominates every such power.

The independent product weights of all noncoprime pairs, without requiring compatibility and without the small-gcd upper bound, also sum to o(1). For a rough prime q split \(m_q\) into dyads with \(q\le B^{\kappa_1}\) and those with \(q>B^{\kappa_1}\), for \(0<\kappa_1<\kappa/2\). The first part is \(\ll U/\varphi(q)+q^{-2}\) by (175), so its squares sum to \(O(U^2/P_0)\). Every individual record in the second part has only \(O_{\kappa_1}(1)\) such distinct prime divisors, hence the sum of that part over q is \(O(U)\). Its maximum is at most \(O(U/P_0+P_0^{-\kappa})\) by (176), so its squares also sum to o(1), with arbitrary inverse-U power saving. Therefore \(\sum_{q>P_0}m_q^2=o(1)\), which bounds the independent noncoprime weight by a union bound.

Actual integer core rows in a compatible pair have proportion \(1/\operatorname{lcm}(b_1,b_2)+O(1/S)\). The total number of ordered pairs is at most \(X^{2\rho}\lambda^2\), and their endpoint errors are \(o(1)\). This proves the claimed actual small-gcd result, not just a Haar calculation.

The same \(o(1)\) pair upper bound holds for reduced prime-row classes under Dirichlet GRH when \(2\rho<1/2\). Here the prime form may be u or \(n=t_*+Mu\) (the latter requires the reduced anchor \((t_*,M)=1\)); nonreduced residues cannot contain primes of the row size in this modulus range. For the former form, the true relative arithmetic progression density is \(1/\varphi(\operatorname{lcm}(b_1,b_2))\); for the latter it is \(\varphi(M)/\varphi(M\operatorname{lcm}(b_1,b_2))\). Both are bounded by \(O(U)/\operatorname{lcm}(b_1,b_2)\), using the usual \(n/\varphi(n)\ll\log\log(3n)\). This factor is absorbed by the arbitrary inverse-U saving above. Dirichlet GRH gives a uniform \(1+o(1)\) relative endpoint estimate since \(M X^{2\rho}=X^{2\rho+o(1)}\) and \(2\rho<1/2\).

For the actual two-form rough-squarefree rows of §26 one may also change its anchor cutoff to the present \(P_0\), for the same fixed independent translated shifts and \(t_*\) used in those two forms. Keep \(z=\exp(L^\delta),0<\delta<1\), and require squarefree b and \(2\rho<1/2\). The unconditioned sieve density is \((1+o(1))S\prod_{P_0<q<z}(1-2/q)\), with subsequent squarefree deletion negligible exactly as §26. For an admissible compatible pair with squarefree modulus lcm at most \(X^{2\rho}\), the roughness sieve upper bound is at most a fixed constant times its expected CRT proportion, multiplied by
\[
 \prod_{\substack{q\mid\operatorname{lcm}(b_1,b_2)\\ P_0<q<z}}
       (1-2/q)^{-1}\ll (U/t_0)^2=O(f^2).
\]
The product estimate follows by splitting at \(2\max(1,2\rho)L\) and using Mertens on the lower primes and the logarithmic size of the modulus for the rest. Uniform sieve errors are negligible: the core interval has length \(\gg S/X^{2\rho}\), while a fixed sufficiently large fundamental-lemma sieve level is \(z^{O(1)}=X^{o(1)}\). The relative upper bound just stated therefore holds uniformly; deleting further nonsquarefree values only reduces the numerator. This polynomial-in-U inflation is again absorbed. Thus the genuine rough-squarefree pair conclusion remains \(o(1)\) with the present much larger index menus. No coprime-pair asymptotic is claimed in this filtered setting.

### 33.3. Conditional first moments with an arbitrarily high-minimum-prime earlier modulus

There is a separate actual conditional mean extension with no roughness, squarefreeness, or exact-order requirement on **b**. Keep the same K menus and anchor. Take any sublist in a high rank range \(A\le b\le B_*\), where
\[
 A\ge\exp(U^2),\quad B_*\le X^\rho,\qquad
 0<\rho<1.
\]
Let \(l\le A^\eta\), \(lB_*\le X^\rho\), with all prime divisors of l above \(L^{1+\epsilon}\) for fixed \(\epsilon>0\); take \(0<\eta<\kappa\). On any earlier core class \(u\equiv r\bmod l\), the mean actual phase count is its unconditional intensity plus \(o(U^{-C})\) for **every fixed** \(C>0\). Here intensity is the sum of \(1/b\) on the list. The relative modulus restriction for prime rows is instead \(0<\rho<1/2\), with the intensity equal to the following natural totient weights: \(1/\varphi(b)\) for u prime, and \(\varphi(M)/\varphi(Mb)\) for n prime on a reduced anchor. Retain only reduced earlier classes and reduced actual phase classes for the chosen prime form.

To prove this, use the same field estimates with **no rough sieve**. For arbitrary \(1\le g\le2B\), (175) holds instead with an extra factor \(t_0\) in its main terms; the error \(B^{1-\kappa}\) holds for some fixed \(\kappa>0\) (one may decrease the former constant). Indeed the h-sum is \(\ll t_0\), and (174) is valid with arbitrary g. The intensity \(\lambda\ll t_0 U=O(U^2)\) on this high list. For the prime variants put \(w(b)=1/F(b)\), with \(F(b)=\varphi(b)\) or \(F(b)=\varphi(Mb)/\varphi(M)\) respectively. For the integer form put \(F(b)=b\). In all cases \(w(b)\ll U/b\), and \(F\) satisfies \(F(l)F(b)=F(\operatorname{lcm}(l,b))F((l,b))\). A compatible class thus has exact relative Haar weight \(F(g)w(b)\), \(g=(l,b)\). The weight equals \(w(b)\) for coprime records and is at most \(g w(b)\) otherwise. The intensity of prime-list records is at most \(O(U^3)\).

For the high-roughness l we have uniformly
\[
 \sum_{q\mid l}1/q\ll L^{-\epsilon}/\log L,\qquad
 \sum_{\substack{g\mid l\\g>1}}1/\varphi(g)\ll L^{-\epsilon}/\log L.
\]
This follows from \(l\le X^\rho\), the minimum prime factor, and the Euler product over the prime powers of l. Coprime records therefore give a lower conditional mean at least the full intensity minus
\[
 O\left(U^3\sum_{q\mid l}1/\varphi(q)+U\,\omega(l)A^{-\kappa}\right)=o(U^{-C}),
\]
using the unconditioned count in (175) (without rough sieve) summed only over the high dyads. The excess conditional weight of noncoprime records is bounded by the specified-residue probe, summing over \(g\mid l,\ g>1\) with \(g\mid b\) and \(r_p\equiv r\bmod g\); multiply its count in each dyad by \(O(Ug/B)\). Its total main term is at most \(O(U^3\sum_{g\mid l,g>1}1/\varphi(g))\), and total error is at most \(\sum_{B\ge A/2}O(U B^{-\kappa}l\tau(l))=o(U^{-C})\) by \(l\le A^\eta\), the divisor bound and \(A\ge\exp(U^2)\). All r conditions refer to true phase residues.

The actual integer interval count differs from the conditional Haar sum by \(O(l\,\#\{\text{records}\}/S)\), which is \(X^{\rho-1+o(1)}\) because \(\#\{\text{records}\}\ll B_* U^2\). For prime rows the GRH progression count is \(1+O(X^{\rho-1/2+o(1)})\) relative uniformly (including the earlier modulus and the anchor \(M=X^{o(1)}\)). Multiplying by the total conditional intensity \(O(U^3)\) still gives an arbitrary inverse-U error. This proves the actual mean assertions for arbitrary lists on the stated classes.

In particular there is actual mixed first-moment factorisation with additive \(o(1)\) error for any fixed number of rank-separated lists, with each later list beginning at \(A_j\ge\exp(U^2)\), \(\prod_{m<j} B_m\le A_j^\eta\), and \(\prod_j B_j\le X^\rho\), provided the ranks in every list before the final one have all prime factors above \(L^{1+\epsilon}\). Iterate the proved uniform conditional means; each intensity is \(O(U^3)\), and the arbitrary inverse-U errors absorb any fixed number of such factors. A first low list need not satisfy the high A bound: its unconditional intensity is still \(O(U^3)\) using the same degree count and dyadic summation, since every rank is positive and \(P_0\)-large primes in polynomial K menus force b to grow at least as a fixed power of \(P_0\). The class-weight estimates and progression counts apply as before. These generalised rank-separated results and the growing-intensity small-gcd pair theorem enlarge the actual phase-information range, but neither controls unrestricted large shared gcds or unrestricted high-index/private square phases.


### 33.4. Full rank-separated mixed first moments of the rough all-h lists

The growing-intensity small-gcd pair theorem has a higher-moment consequence which does **not** need the high-minimum-prime condition on l in §33.3. Keep the rough records and full polynomial/sparse index menus of §33.1, with the present \(P_0=\lfloor\exp(U/f)\rfloor\) and \(P_0\) dominating every fixed power of U. Fix any number k of arbitrary sublists \(\mathcal A_j\) of records, of compressed rank ranges \([A_j,B_j]\). Suppose, with fixed \(0<\eta<\kappa\),
\[
       \prod_{m<j} B_m\le A_j^\eta\quad (2\le j\le k),
             \qquad \prod_{j=1}^k B_j\le X^\rho .
\]
For actual integer core rows take \(0<\rho<1\) and for reduced prime rows under Dirichlet GRH take \(0<\rho<1/2\). Let the unconditional per-record weight \(w(b)=1/F(b)\), with \(F(b)=b\) for integer rows, \(\varphi(b)\) for u prime, and \(\varphi(Mb)/\varphi(M)\) for n prime on a reduced anchor, retaining reduced phase classes in the prime forms. Write \(\lambda_j^w=\sum_{E\in\mathcal A_j}w(b_E)\). Then for the actual integer or prime row set \(\mathcal R\) respectively,
\[
 \frac1{|\mathcal R|}\sum_{u\in\mathcal R}
       \prod_{j=1}^k Z_{\mathcal A_j}(u)
       =\prod_{j=1}^k \lambda_j^w+o(1).                       \tag{177}
\]
The error is additive even though the individual intensities may grow.

There is also a corresponding theorem on the genuine translated two-form rough-squarefree rows of §33.2, with \(0<\rho<1/2\), squarefree b, and admissible phase classes. In that case the intensity in (177) uses the exact local omission weight
\[
 w_z(b)=\frac{1}{b}\prod_{\substack{q\mid b\\P_0<q<z}}(1-2/q)^{-1},
                    \qquad z=\exp(L^\delta),\quad0<\delta<1.
 \tag{178}
\]
In particular this is not a claim that the bare harmonic intensity \(\sum1/b\) always approximates the filtered intensity additively.

We prove the result in all four cases together, checking the filtered transfer at the end. In the fourth case let \(F(b)=1/w_z(b)\) on squarefree integers. Each weight has the multiplicative lattice identity \(F(l)F(b)=F(\operatorname{lcm}(l,b))F((l,b))\), with \(F(g)\le g\), and uniformly
\[
                         w(b)\ll U^{C_0}/b
\]
for an absolute fixed \(C_0\). This follows from the usual totient bound in the prime forms, and from Mertens and the logarithmic size bound for b in the filtered form, giving a factor \(O(f^2)\) there as in §33.2. Consequently each intensity is \(O(U^{1+C_0})\). We initially compute compatible CRT weights: a tuple of phases has weight \(w(l)\) for \(l\) their least common multiple, and has weight zero if incompatible. For a fixed compatible earlier tuple with modulus l, a next compatible record has conditional weight \(F(g)w(b)\), \(g=(l,b)\), and is noncoprime if \(g>1\).

For a rough l define \(D(l)=\sum_{g\mid l,g>1}1/\varphi(g)\). In the preceding rank-separation range the conditional sum of weights of all compatible **noncoprime** next records is bounded by
\[
                            C U^{1+C_0}D(l)+e_X,              \tag{179}
\]
where \(e_X=o(U^{-C})\) for every fixed C, uniformly in previous compatible classes, including those which themselves are highly overlapping. To prove this, sum (175) with specified phase residue over \(g\mid l,\ g>1\) in every next rank dyad B, multiplying by \(O(U^{C_0}g/B)\). Its main bound is \(O(U^{C_0}D(l)/\log B)\); dyadic summation costs \(O(U)\). Its total error is \(O(\sum_B U^{C_0} B^{-\kappa}l\,\tau(l))=o(U^{-C})\) for every fixed C, by \(l\le A_j^\eta\), \(B\ge A_j/2\), \(B\ge P_0/2\), and \(\eta<\kappa\). There is no summation over arbitrary phase residues. Also, uniformly for rough l through \(X^\rho\), \(1+D(l)\ll U/t_0=O(f)\). Indeed the Euler product over \(q\mid l\) has local factors at most \(1+q/(q-1)^2\). Split at \(2\max(1,\rho)L\), apply Mertens to the lower primes, and use the size of l on the upper ones. Thus every full next-list conditional sum (including the coprime records) is bounded by \(O(U^{1+C_0}(1+f))=U^{O(1)}\). No assumption of random phase positions was used.

On the other hand, (176) gives for each earlier list
\[
 \epsilon_m=\sum_{E\in\mathcal A_m} w(b_E)D(b_E)
 \ll U^{C_0}\sum_{\substack{g>1\\g\ {\rm rough}}}\frac{m_g}{\varphi(g)}
 =o(U^{-C})
 \tag{180}
\]
for every fixed C, by the very same convergent sum in §33.2. The independent product weight of all noncoprime pairs is also \(o(U^{-C})\), by multiplying the corresponding result in §33.2 by \(O(U^{2C_0})\).

Partition the compatible CRT tuples which are not pairwise coprime by their **first noncoprime step** j. The earlier ranks in each such tuple are pairwise coprime, so their CRT weight is exactly the product of their individual weights, and their l is their product. Average \(D(l)\) over these earlier tuples with that product weight. By the multiplicativity of \(1+D\) on coprime arguments, dropping the earlier coprimality restriction in the resulting nonnegative difference gives an upper bound
\[
 \prod_{m<j}(\lambda_m^w+\epsilon_m)
                         -\prod_{m<j}\lambda_m^w=o(U^{-C})
\]
for every fixed C, by (180) and the polynomial size of the intensities. Equation (179) therefore shows that imposing the first noncoprime next step j costs \(o(U^{-C})\) total earlier-plus-next CRT weight, for every C. Subsequent steps, even with already overlapping earlier tuples, have the uniform polynomial-in-U conditional upper bound just proved, so their contribution remains \(o(1)\) for fixed k. This establishes that the entire compatible noncoprime tuple weight is \(o(1)\), whether repeated record labels are allowed or not.

Finally the pairwise coprime tuples are automatically compatible, and their exact CRT weight is their independent product weight. The omitted independent product mass of noncoprime tuples is \(o(1)\) by a union bound over their noncoprime pairs and (180)'s pair estimate, multiplied by the other intensities, which are polynomial in U. Hence the total compatible CRT tuple weight is \(\prod_j\lambda_j^w+o(1)\).

For actual integer rows, each compatible tuple's proportion differs from its weight by \(O(1/S)\) and the total tuple count is at most \((\prod B_j)\prod_j\lambda_j\ll X^\rho U^k\), with \(\lambda_j=\sum1/b\). Thus endpoint errors are negligible. For reduced prime forms, Dirichlet GRH transfers the weight of each compatible tuple with uniform \(1+O(X^{\rho-1/2+o(1)})\) relative error, since its modulus including the possible anchor is at most \(M X^\rho\), and the counted prime interval has base length \(X^{1-o(1)}\). The total tuple weight is polynomial in U by the above argument; this is again enough for additive \(o(1)\).

For completeness the same transfer with **arbitrary inverse-U relative accuracy** holds for the filtered weights (178), by an elementary upper and lower Bonferroni count. Let l be the squarefree modulus of a compatible tuple, \(l\le X^\rho,\rho<1/2\). Its residue class is admissible for both rough forms because each of its phase restrictions is admissible. In the resulting core progression of length \(N=S/l+O(1)\), all small primes up to \(P_0\) are already excluded by the translated seed of §26. Each prime \(P_0<q<z\) not dividing l forbids exactly two distinct progression-parameter residues mod q; when q divides l no further restriction is necessary. Thus the finite sieve product in this progression is
\[
 V_l=\prod_{\substack{P_0<q<z\\q\nmid l}}(1-2/q)
     =V(z)\prod_{\substack{q\mid l\\P_0<q<z}}(1-2/q)^{-1}.
\]
The sum of the local probabilities \(2/q\) is \(O(U)\) by Mertens. Truncate inclusion-exclusion at the two consecutive even/odd integers around \(r=\lceil C_1 U\rceil\), for a fixed sufficiently large \(C_1\). The difference between the corresponding independent probability bounds and \(V_l\) is at most the next elementary symmetric coefficient, bounded by \((C_2 U)^r/r!\) up to one harmless neighboring index. By choosing \(C_1\) large this is \(O(L^{-A_0})\) for an arbitrarily prescribed fixed \(A_0\). All moduli in the truncated sums are at most \(z^{r+1}=X^{o(1)}\); each exact CRT count differs from its expected count by at most \(2^{r+1}\), and there are at most \(z^{r+1}\) terms. Thus total arithmetic error is \(X^{o(1)}\). Since \(N=X^{1-\rho+o(1)}\) or larger and \(V_l\ge V(z)\asymp(t_0/\log z)^2\), this proves the roughness count is \(N V_l(1+o(U^{-C}))\) for any fixed C, uniformly in compatible classes.

The additional squarefree deletion is negligible to the same accuracy. A prime q that can cause a new square divisor in either rough form satisfies \(q\ge z\) and \(q\ll\sqrt X\). For \(q\nmid l\) it costs at most \(O(N/q^2+1)\) progression parameters, because the original linear coefficient has no such prime divisor (the translated form coefficients have prime support in M, with the factor 2 already handled). Summed over q this is \(O(N/z+\sqrt X)\). For \(q\mid l\) the squarefree modulus l has exactly one q factor and the form's original coefficient is a unit at q. Thus the further square divisibility costs at most \(O(N/q+1)\), summed as \(O(N\sum_{q\mid l,q\ge z}1/q+\omega(l))\). This is negligible relative to \(N V_l U^{-C}\), since \(\sum_{q\mid l,q\ge z}1/q\ll L/(z\log z)\) and \(1-\rho>1/2\). The total filtered row count corresponds to l=1 and has the same uniform precision. Dividing gives actual relative weight \(w_z(l)(1+o(U^{-C}))\). Taking C larger than the fixed polynomial-in-U exponent of the total tuple weight completes (177) for the genuine rough-squarefree rows.

This proves higher mixed first-moment factorisation in the growing all-h menus under the stated rank separation, including the exact natural intensity in each row type. It does not establish a general Poisson law without rank separation, or an unrestricted theorem about the native or ordinary high private square-owner tails.


### 33.5. Removing the residual rough-rank requirement from the mixed moments

In (177) the prerequisite that each compressed rank b is \(P_0\)-rough can be removed altogether, retaining \(b\) squarefree only in the genuine translated rough-squarefree row theorem with weight (178). The index menus, actual phase solubility, rank separation, and product horizons are unchanged. In particular no high-minimum-prime condition on the earlier modulus is necessary here even when the ranks themselves have small prime factors. This uses the very same growing anchor as §33.4 and the exact valuation saturation of its compressed gcd h.

Indeed, if \(q\le P_0\) divides b, then \(v_q(d)>v_q(M)\), so
\[
                v_q(h)=v_q(M)=2\left\lfloor\frac{\log P_0}{\log q}\right\rfloor.
\]
Call h saturated if this equality holds for at least one prime \(q\le P_0\). The h-sum in the unsieved degree estimate has a strong saving:
\[
 \sum_{\substack{h\mid M\\ h\ {\rm saturated}}}\frac{1}{\varphi(h)}
       \ll t_0 \sum_{q\le P_0}q^{-2\lfloor\log P_0/\log q\rfloor}
       \ll t_0 P_0^{-1/2}.                                    \tag{181}
\]
For the first estimate use the multiplicative product \(\sum_{h\mid M}1/\varphi(h)\ll t_0\), and at a specified saturated q replace its local factor by the single saturated exponent term \(1/\varphi(q^{v_q(M)})\ll q^{-v_q(M)}\). For \(q>\sqrt{P_0}\) the resulting sum is bounded by \(\sum_{q>\sqrt{P_0}}q^{-2}\ll P_0^{-1/2}\). For smaller q the inequality \(q^{\lfloor\log P_0/\log q\rfloor}>P_0/q\) bounds the sum by \(P_0^{-2}\sum_{q\le\sqrt{P_0}}q^2\ll P_0^{-1/2}\).

Use the unsieved versions of (175) from §33.3 for these **nonrough** records, with arbitrary g. Their main terms now cost an additional \(P_0^{-1/2}\) by (181); the total count errors \(B^{1-\kappa}\) are unchanged. Every allowed record has \(b\gg P_0^{1/(1+\tau)}\) by \(p=Kb+1>P_0\) and the K menu. Thus the total weighted harmonic intensity of the nonrough records is
\[
       O\!\left(U^{C_0}t_0 U P_0^{-1/2}+
                       U^{C_0}P_0^{-\kappa/(1+\tau)}\right)=o(U^{-C})
\]
for every fixed C, in all four row types of §33.4.

More generally take any compatible earlier tuple of ranks (whether rough or not), with modulus \(l\le A_j^\eta\) as in the rank separation. The elementary divisor product now gives \(1+D(l)\ll U\) without roughness, since \(l\le X^\rho\); split primes at \(2\max(1,\rho)L\) and use Mertens and the log-size bound exactly as before. For the conditional sum of **nonrough** next records, use the saturated main term of \(N_{g,r}(B)\) and sum over *all* \(g\mid l\), including g=1 as an upper bound for the coprime part. Multiply by \(O(U^{C_0}g/B)\) as in (179). Its total main term is \(O(U^{C_0+2} t_0 P_0^{-1/2})\), and its error is at most the sum of \(O(U^{C_0}B^{-\kappa} l\tau(l))\) over dyads. Here \(l\le A_j^\eta\ll B^\eta\), and the minimum B grows as a fixed positive power of \(P_0\); the sum therefore saves a fixed positive power of \(P_0\) by \(\eta<\kappa\). Both contributions are \(o(U^{-C})\) for every C. For general unrestricted next lists (including their rough parts), the identical unsieved argument without the saturated factor shows their full conditional means are \(U^{O(1)}\), uniformly in all earlier compatible classes. These arguments use only \(F(g)\le g\) and \(w(b)\ll U^{C_0}/b\).

Partition the compatible CRT tuples having any nonrough rank by their first nonrough step. Their first-step weights and all intermediate conditional sums are polynomial in U, while that distinguished step costs arbitrary inverse-U powers by the preceding argument (or by the unconditional nonrough intensity bound if it is the first step). Thus the entire weight of such tuples is \(o(1)\) for fixed k. The independent product intensity is also unchanged by omitting every nonrough record, up to \(o(1)\), since each omitted intensity is \(o(U^{-C})\) for every C and all other weights are polynomial in U. Apply §33.4 to the remaining rough lists.

The integer and reduced prime progression transfers do not require roughness of the tuple modulus. For the genuinely filtered forms, the modulus is still squarefree, and the small primes \(q\le P_0\) already cannot divide the two forms by the seed, regardless of the progression-parameter residue modulo those q. Thus the exact Bonferroni and squarefree-deletion argument in §33.4 is unchanged: primes dividing the modulus below \(P_0\) are not sifted in the product at all, and the remaining primes dividing it have exactly the local omission factors of (178). Hence the same arbitrary inverse-U relative accuracy transfers all the compatible tuples. This proves (177) for the full polynomial/sparse index menus without any small-prime restriction on their compressed ranks, with the rank separation and other row-type hypotheses still essential. No high-private-index or within-window Poisson conclusion follows.
