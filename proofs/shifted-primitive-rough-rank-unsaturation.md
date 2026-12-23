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
