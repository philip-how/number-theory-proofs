# Ordinary fixed-shift contact banks from non-Wieferich density

Research draft, 30 December 2026. This uses the *named* recent arXiv preprint of Vitaliy Ogarko, [More than one third of primes are non-Wieferich](https://arxiv.org/abs/2612.36233v2), Theorems 1.1 and 1.2/Remark 1.3. The paper states an unconditional proof and reports Lean formalization; we have not independently replayed that external Lean archive. We use its explicit asserted inequalities as named inputs. The second result uses the usual Dedekind GRH as an analytic input, supplied by the named externally kernel-verified ERH theorem discussed below. These results concern the separate all/eventually-squarefree shift question, not property P or its negation (the existence of a fixed shift with infinitely many squarefree rows).

## Theorem A: almost every shift has many ordinary contacts, with power-saving exceptional count

For either sign and \(1\le c\le X\), let \(C_\pm(c;X)\) be the number of odd non-Wieferich-to-base-2 primes \(p\le\sqrt X\) with \(\mp c\in\langle2\bmod p\rangle\), so \(p\mid 2^n\pm c\) for some \(n\). There exist absolute constants \(a,b>0\) such that, for all sufficiently large X, except for at most \(bX^{3/4}\log X\) values of c, BOTH signs satisfy
\[
 C_\pm(c;X)\ge a X^{1/4}/\log X.
\tag{A}
\]
Each contact yields infinitely many rows of exact prime-square depth, not just one ordinary prime divisor. In particular positive shifts having no recurring prime squares in either chosen sign have density zero and the stated power-saving count.

Proof. Ogarko Theorem 1.1 gives lower prime-counting density \(>0.336767575\) of ordinary (non-Wieferich) primes. Set \(Q=\lfloor\sqrt X\rfloor\). For large Q a positive constant times \(Q/\log Q\) ordinary primes lie in \([Q/10,Q]\) by subtracting the PNT upper count below \(Q/10\). If \(\operatorname{ord}_p2\le L=\lfloor\eta\sqrt Q\rfloor\), then p divides \(\prod_{k\le L}(2^k-1)\) (the factor k=1 equals 1). This nonzero product has log at most \((\log2)L(L+1)/2\); each distinct prime in this interval contributes at least \(\log(Q/10)\). Choose fixed \(\eta>0\) sufficiently small. There is consequently a set \(\mathcal P\) of \(\gg Q/\log Q\) ordinary primes in this interval with \(w_p=\operatorname{ord}_p2\ge\eta\sqrt Q\) up to integer rounding. Then
\[
 A=\sum_{p\in\mathcal P}w_p/p\gg \sqrt Q/\log Q.
\]
Fix one sign and let \(\mathcal E\subset[1,X]\) be the exceptional c that contact at most \(A/2\) primes of \(\mathcal P\). Write \(M=|\mathcal E|\), \(m_{p,a}=\#\{c\in\mathcal E:c\equiv a\bmod p\}\), \(H_p=\mp\langle2\bmod p\rangle\) and \(M_p=\sum_{a\in H_p}m_{p,a}\). Thus \(\sum_p M_p\le AM/2\). Discrete Parseval and Cauchy give
\[
 \sum_{j=1}^{p-1}\left|\sum_{c\in\mathcal E}e(jc/p)\right|^2
 =p\sum_{a\bmod p}(m_{p,a}-M/p)^2
 \ge \frac{p}{w_p}(M_p-Mw_p/p)^2.
\]
Sum over \(\mathcal P\) and apply weighted Cauchy to lower bound the sum by
\[
 \frac{(MA-\sum_p M_p)^2}{A}\ge M^2A/4.
\]
The fractions \(j/p\) in this sum are reduced, distinct, and separated mod 1 by at least \(Q^{-2}\). The usual additive large sieve bound is \((X+Q^2)M\) (an absolute constant is immaterial). Thus \(M\ll X/A\ll X^{3/4}\log X\). Take a uniform small a and union over signs.

For each such p with \(p\nmid2c\), some \(n_0\) satisfies \(2^{n_0}\equiv\mp c\bmod p\). At a non-Wieferich p, if \(t=\operatorname{ord}_p2\) then \(v_p(2^t-1)=1\), because \(p-1\) is a multiple of t prime to p. Thus \(\operatorname{ord}_{p^k}2=t p^{k-1}\), and the subgroup modulo \(p^k\) is the full inverse image of its subgroup modulo p, having cardinality \(t p^{k-1}\). For each k, the contact exponents are a unique class modulo \(t p^{k-1}\). At k+1 a unique one of the p lifts is still a contact, leaving p-1 residue classes of exponents with \(v_p(2^n\pm c)=k\). In particular infinitely many positive n have exact k=2. This proves A.

## Theorem B: every fixed positive shift has infinitely many distinct ordinary contact primes (under GRH, with named Ogarko density)

For *every* fixed positive integer c, for each sign, the set of non-Wieferich primes \(p\nmid2c\) for which \(\mp c\bmod p\in\langle2\bmod p\rangle\) has lower reciprocal-prime logarithmic density strictly greater than 0.0098 among the primes:
\[
 \liminf_{x\to\infty}\frac1{\log\log x}
 \sum_{\substack{p\le x,\ p\ {\rm ordinary}\\p\nmid2c,\ \mp c\in\langle2\bmod p\rangle}}\frac1p>0.0098.
\tag{B}
\]
Assume GRH for the radical fields in Moree–Stevenhagen's [A two-variable Artin conjecture](https://arxiv.org/abs/math/9912250), plus the ordinary-prime weighted density in Ogarko Theorem 1.2/Remark 1.3. In particular no additional conjecture of infinitely many primes where 2 has full order modulo \(p^2\) is needed to deduce that each fixed shifted row family has infinitely many nonsquarefree members (in fact has exact recurring prime-square witnesses at infinitely many distinct primes). This is a GRH-based negation of the separate properties of the dyadic sequences that require squarefreeness for every/all but finitely many rows at infinitely many shifts. It does NOT settle property P or its negation (existence of a fixed shift with infinitely many squarefree rows).

### B1. Uniform contact density modulo p

Let \(\delta(2,b)\) denote the natural density among rational primes with \(b\bmod p\in\langle2\bmod p\rangle\), excluding finitely many divisors. For nonzero signed b of the form \(b=\pm c\) with c positive, multiplying by a power of 2 does not change the condition. We show uniformly
\[
 \delta(2,b)>0.5352.
\tag{1}
\]
Write \(c=2^h d^t\), with \(d>1\) odd and not an exact power (gcd of its prime valuations 1), if the odd part is nontrivial. Then \(2,d\) generate a saturated rank-two subgroup modulo signs: integer prime-valuation vectors \(e_2\) and the primitive odd-support vector for d form a primitive lattice, so the torsionfree hypothesis of Moree–Stevenhagen Theorem 3 holds on \(2,\pm d\). If \(b\) is positive, or if it is negative with t odd, a contact for \(d\) or \(-d\) respectively is a contact for b. For these saturated pairs that theorem gives
\[
 \delta(2,\pm d)=S[1+r(8)+e(\pm d)r(\Delta(\pm d))+e(\pm2d)r(\Delta(\pm2d))],
 \quad S=\prod_\ell(1-\ell/(\ell^3-1)),
\]
where \(r(n)=\prod_{\ell\mid n}[-\ell^{4-3v_\ell(n)}/(\ell^3-\ell-1)]\), \(e=3/10\) at odd quadratic discriminants and \(1\) at even ones. This is cited, not re-proved. Since the squarefree part of d has at least one odd prime, its odd factors in r have absolute product at most \(3/23\) (each is at most \(3/23<1\)). We have \(r(8)=-1/160\); the discriminant of \(\pm d\) is either odd or has 2-valuation 2, and that of \(\pm 2d\) has 2-valuation 3. Consequently
\[
 \delta(2,\pm d)\ge S[1-1/160-(3/10)(3/23)-(1/160)(3/23)]>0.5492.
\tag{2}
\]
For negative b with t even, write \(t=2^v u\), v≥1 and u odd. A contact for \(-d^{2^v}\) implies one for \(-d^t=(-d^{2^v})^u\). It remains to treat these negative even exponents. We derive their local densities without using the saturated formula on the non-saturated pair.

### B2. Entanglement group and its Haar law

For \(\Gamma=\langle2,d\rangle\subset\mathbb Q_{>0}^*\), its rational saturation modulo signs has positive basis 2,d. By Moree–Stevenhagen [Computing higher rank primitive root densities](https://arxiv.org/abs/1203.4313v2), Theorem 2.5 and §§2–3, the automorphism group of its all-order radicals is
\[
 \mathcal A=\prod_\ell(\mathbb Z_\ell^2\rtimes\mathbb Z_\ell^*).
\]
Write coordinates \(A_\ell,B_\ell,U_\ell\), with A and B the Kummer multipliers on positive all-power roots of 2,d (additive Tate-module coordinates), U the cyclotomic component. The normalized Haar law on \(\mathcal A\) is product of the uniform laws in these coordinates. Its genuine Galois subgroup \(\mathcal G\) is cut out by exactly the two quadratic equalities
\[
 (-1)^{A_2}=\chi_8(U_2),\qquad
 (-1)^{B_2}=\chi_{\Delta(d)}(U),
\tag{3}
\]
where the characters are the quadratic Dirichlet characters of the square roots. Each is a half-measure constraint; the second still has conditional measure 1/2 after the first. This follows directly from the theorem, since rational saturation is rank two and the Galois group has index four. The squarefree odd part of d gives at least one odd conductor prime. At each such odd prime the local character is the Legendre symbol; at 2 it is either trivial or the conductor-four character. Let \(\mathcal A'\) be the intermediate subgroup satisfying the first of (3), with normalized Haar measure; odd coordinates remain independent, and all U_2 odd residues remain uniform while A_2 parity is prescribed by U_2 and B_2 still uniform.

We explain the relation to prime densities. For a rational prime p away from 2d and auxiliary prime \(\ell\), set \(k=v_\ell(p-1)=v_\ell(U_\ell-1)\) at its Frobenius. If \(0\le j\le k\), splitting of \(X^{\ell^j}-2\) over the residue field is equivalent to \(v_\ell(A_\ell)\ge j\), and similarly for d/B. Indeed the cyclotomic part is trivial modulo \(\ell^j\), and its Kummer multiplier vanishes exactly when a chosen \(\ell^j\)-th root is Frobenius-fixed. This identifies \(i=\min(k,v_\ell(A_\ell))\) as the valuation of the index \([{\mathbb F}_p^*:\langle2\rangle]\) at \(\ell\), and analogously B as the corresponding index for d. If \(\ell=p\), its index valuation is zero and there is no condition.

The contact condition at odd \(\ell\) for \(-d^{2^v}\) is therefore \(v_\ell(B_\ell)\ge i\). At 2, if \(i<k\), the order of 2 is even, the class of -1 is in its subgroup, and the condition is \(v+v_2(B_2)\ge i\). If \(i=k\), the order is odd. Taking a cyclic generator of \(\mathbb F_p^*\), the discrete-log exponents of -1 have 2-valuation exactly \(k-1\), while the logarithm of \(d^{2^v}\) has valuation \(v+\min(k,v_2(B_2))\) up to truncation. Their sum is divisible by \(2^k\) exactly if \(v_2(B_2)=k-v-1\ge0\); in that case both are odd multiples of \(2^{k-1}\) so cancel modulo \(2^k\). Thus the local criterion is valid without choosing a particular root orientation.

For finite collections of these local conditions, and bounded k at each, Chebotarev gives the densities as the normalized Haar measures in the corresponding finite quotients of \(\mathcal G\). Removing the bound on k for a finite list is harmless since primes with \(p\equiv1\bmod\ell^K\) have density \(1/\varphi(\ell^K)\to0\). Omitting all auxiliary primes \(\ell>L\) changes the final contact set only by primes with \(\ell>L\) dividing the index of 2, regardless of the target b. The large-index-prime tail is \(o_L(1)\) in relative upper density under the usual GRH Hooley argument (see the proof of Moree–Stevenhagen 2000, §2, which uses this argument). Equivalently the two-variable Artin formula (2.2) there identifies the density as this same normalized Haar measure of the all-local contact condition. Hence for our local computations the infinite product Haar measure is the actual natural density under that GRH. The zero-measure case \(U_\ell=1\) in the profinite group can be ignored.

### B3. Odd local factors and quadratic correction

For odd \(\ell\), put \(S_\ell\) for the contact condition. Conditional on \(k=v_\ell(U_\ell-1)\ge1\), the distribution of the independent uniform A and B gives failure probability
\[
 \sum_{j=0}^{k-1}(1-1/\ell)\ell^{-j}
            \Pr[v_\ell(A_\ell)\ge j+1]
 =\frac1{\ell+1}(1-\ell^{-2k}).
\]
Here j is the B valuation, and the event fails precisely if j<k and A has valuation >j. The law of k≥1 is \(\Pr(k=h)=\ell^{-h}\) for h≥1 (since \(\Pr(k\ge h)=1/\varphi(\ell^h)\)); summing gives \(\Pr(S_\ell^c)=\ell/(\ell^3-1)\). Thus \(\prod_{\ell\text{ odd}}\Pr(S_\ell)=7S/5=:S_{\mathrm{odd}}\). At any conductor prime \(\ell\mid\Delta(d)\) odd, the Legendre character is +1 on failure, because failure requires \(k\ge1\). Its unconditional average is zero, so its average conditional on \(S_\ell\) is
\[
 E_\ell=-\frac{\ell}{\ell^3-\ell-1};
 \qquad \left|\prod_{\ell\mid d_{\rm sf}}E_\ell\right|\le3/23.
\tag{4}
\]
All other odd character factors are 1. Here \(d_{\rm sf}\) denotes the squarefree kernel of d.

Let \(\mu_v\) be the probability of the 2-local contact condition under \(\mathcal A'\), and \(\nu_v\) the integral over that condition of \((-1)^{B_2}\chi_{\Delta(d),2}(U_2)\). The second constraint of (3), written as indicator \((1+(-1)^{B_2}\chi_{\Delta(d)}(U))/2\), and its normalization (conditional probability 1/2), give exactly
\[
 \delta(2,-d^{2^v})=S_{\rm odd}[\mu_v+\nu_v\prod_{\ell\mid d_{\rm sf}}E_\ell].
\tag{5}
\]

### B4. The 2-local calculation

For \(k=v_2(U_2-1)=1\), the two residues 3,7 mod8 occur with probability 1/4 each. The former has A odd, hence i=0 and all B allowed. The latter has i=1=k, hence no B allows contact for v≥1. For k=2, residue 5 mod8 occurs with probability 1/4, A odd, again all B allowed. These contribute \(1/2\) to \(\mu_v\) and zero to \(\nu_v\) because they either allow all B parities or none.

For k≥3, all \(U_2\equiv1\bmod8\), with probability \(2^{-k}\) for given k. Then \(\chi_8=+1\), A even, and \(i=j<k\) has conditional probability \(2^{-j}\) for \(1\le j<k\), while i=k has probability \(2^{-(k-1)}\). The part from i≤v,i<k admits all B and contributes zero to signed integral. For v<i<k, the admissible B probability is \(2^{v-i}\). For i=k and k>v, exact \(v_2(B)=k-v-1\) has probability \(2^{v-k}\); for k≤v the last branch is impossible.

For v=1 and k≥3 this yields
\[
 s_k=\tfrac12+\sum_{j=2}^{k-1}2^{1-2j}+2^{2-2k}
     =\tfrac23+\tfrac43 4^{-k}.
\]
The signed integral at this k equals \(s_k-1/2\): every nonautomatic accepted B is even (including last branch k≥3), and the 2-local Dirichlet character is +1 since \(U_2\equiv1\bmod8\). Summing \(2^{-k}\) yields
\[
 \mu_1=1/2+1/6+(4/3)/448=75/112,\qquad
 |\nu_1|=5/112.
\]
For v≥2, the automatic part i=1 or2 (<k) has probability 3/4 for every k≥3; thus \(\mu_v\ge1/2+(1/4)(3/4)=11/16\). Any nonautomatic branches have total probability at most 1/4 at each such k, yielding \(|\nu_v|\le1/16\) unconditionally. By (4)–(5),
\[
 \delta(2,-d^{2^v})\ge S_{\mathrm{odd}}\min\{75/112-(3/23)(5/112),\ 11/16-(3/23)(1/16)\}
 = S\cdot(171/184)\ >0.5352.
\tag{6}
\]
The equality uses \(7/5\) and the first bracket being smaller. This completes the negative even t case.

If c is a pure power of 2 (including 1), positive target b is always in the subgroup. For negative target it is in the subgroup exactly when the order of 2 is even. The same 2-adic distribution using just the first constraint in (3) gives probability \(1/2+\sum_{k\ge3}2^{-k}(1-2^{-(k-1)})=17/24>0.5352\); this one density also follows just from finite Chebotarev and the vanishing tail \(p\equiv1\bmod2^K\), no GRH needed. The comparison proves (1) for every c and both signs.

For a reproducible conservative numerical lower bound \(S>0.57594\), take \(L=100000\), and compute the prime product rounded down after each multiplication at integer scale \(10^{12}\). The finite product lower numerator is 575960426149, over \(10^{12}\). The tail lower factor is \(1-\sum_{n>L}2/n^2\ge1-2/L=0.99998\), since \(\ell/(\ell^3-1)\le2/\ell^2\) and finite products of \(1-z\) are at least \(1-\sum z\); hence floor lower numerator 575948906940. Exact pseudocode: start F=10^12; for primes l≤100000 (ordinary Eratosthenes, 9592 primes), set F=floor(F*(l³−1−l)/(l³−1)); end F=floor(F*99998/100000). This verifies all decimal comparisons in (2) and (6), in particular 0.57594*171/184>0.5352.

### B5. Intersect with ordinary-prime density and lift

By (1) and standard partial summation of a prime counting natural density, the reciprocal-prime logarithmic density of the contact set (without any ordinary condition) is also \(>0.5352\), normalized by \(\log\log x\). Ogarko, Theorem 1.2 and Remark 1.3, give lower reciprocal-prime logarithmic density \(>0.4745826489\) for ordinary primes. Thus by inclusion-exclusion against all primes,
\[
 \liminf_{x\to\infty}\frac{\sum_{p\le x,\ p\ {\rm ordinary,\ contact}}1/p}{\log\log x}
 \ge \delta(2,b)+0.4745826489-1>0.0097826489.
\]
Using the precise certified S lower numerator rather than the rounded contact threshold gives \(\delta(2,b)\ge(575948906940/10^{12})(171/184)>0.53525686\); hence the final lower bound exceeds 0.00983950, proving (B). Every such p lifts to exact valuation-k recurring rows exactly as in A. For the named dyadic families \(2^j+1\) and \(2^j-1\), translate by n≥1, yielding c=n+1 or n−1; c=0 case \(2^j\) has repeated factor 2 for j≥2. Thus neither family admits even a single positive translate that is squarefree for all but finitely many terms under GRH and the named Ogarko theorem. This strengthens the conditional discussion of van Doorn–Tao, [Growth rates of sequences governed by the squarefree properties of its translates](https://arxiv.org/abs/2512.01087), §1.6, by removing their additional non-Wieferich-full-order conjecture. It is not a result on existence of infinitely many wholly squarefree rows at a fixed shift.


### B6. Named Dedekind GRH input and the two dyadic properties

The classical Dedekind GRH used above is supplied by the named Lean theorem `OAI.NumberTheory.ERH.extended_riemann_hypothesis` in openai/math at pin `0a7d702ba75d`. See the [MIT independent verification report](https://math.mit.edu/~drew/erh/), last updated 24 December 2026. Its definition of Dedekind zeta covers functions holomorphic away from 1 and agreeing with the Mathlib Dedekind series on Re(s)>1. The classical analytic continuation (assign an arbitrary value at the pole) satisfies that definition. The theorem places every zero with 0<Re(s)<1 on Re(s)=1/2 for every number field K. In particular every Kummer/radical number field in the two-variable Artin argument is covered; no assertion of Artin holomorphy is used. The report records independent kernel checks and only the standard axioms propext, Classical.choice and Quot.sound. We have inspected the reported theorem statement and verification result, not independently rebuilt that external development.

Consequently, **using the named ERH theorem and the asserted Ogarko density theorem**, neither sequence \(2^j+1\) nor \(2^j-1\) has even one positive translate with all sufficiently large terms squarefree: both fail the separate all-squarefree and eventually-squarefree translate properties. This is a consequence of those named external inputs and the density calculations above, not an independent proof of either input. Ogarko reports a Lean formalization (Zenodo DOI 10.5281/zenodo.25606957); we could not access/replay the archive and do not claim independent verification of it. Whether either sequence has a fixed positive translate with infinitely many squarefree terms remains unresolved by these arguments.


### Overlap and simultaneous banks

The separate all-shifts recurrence conclusion was already obtained in this repository in [the December 16 note](dyadic-eventual-squarefreeness-grh.md), using the earlier determinant estimate and the same sharp worst-case contact-density coefficient (1197/1288=171/184). The present calculation is an alternate derivation using the explicitly stated newer Ogarko density bounds, with the averaged exceptional-count assertion (A); it is **not a new resolution of that already recorded complementary question**.

The positive lower harmonic density in (B) can also be inserted in [the harmonic-contact bank theorem](shifted-power-harmonic-contact-simultaneous-banks.md) with a=2 and the full exponent progression. For either fixed nonzero signed shift, every sufficiently long interval of Z exponents contains at least Z^(1−ε) rows with at least C log log Z distinct prescribed finite exact ordinary depths (in particular depths two), where C>0 and ε>0 is fixed. The interval bound and the existence of growing banks have their own earlier proofs in the cited notes. This application eliminates dependence on the earlier determinant estimate, not the named Ogarko input.


## Theorem C: polynomially parameterized shifts, uniformly in short parameter windows

Using the same stated Ogarko counting-density theorem as in A, there is an absolute \(\tau>0\) such that the following holds without the Dedekind GRH input. Fix a nonconstant polynomial \(F\in\mathbb Z[T]\) whose complex-root multiplicities have greatest common divisor 1. In **any interval of X consecutive integer parameters t**, apart from at most
\[
 O_F\left(X^{3/4}\log X\exp(-b(\log X)^\tau)\right),
\]
both shifted families \(2^n\pm F(t)\) each have at least
\[
 a_F\frac{X^{1/4}\exp(b(\log X)^\tau)}{\log X}
\]
distinct odd ordinary prime contacts at primes \(p\le\sqrt X\). For each such parameter and each contact prime, every positive valuation occurs on an infinite progression of n. Here \(b>0\) is absolute (reduce it if necessary), and the implied constants and threshold may depend on F, but not on where the interval starts. In particular, for every fixed finite menu of such polynomials all the conclusions hold on the same parameters outside the summed exceptional bound. They hold for almost every positive prime parameter t as well, since the exceptional count is \(o(X/\log X)\) on [1,X].

Proof. Pappalardi's unconditional rank-one order estimate, [J. Number Theory 57 (1996), 207–222](https://doi.org/10.1006/jnth.1996.0044), gives \(d_p=\operatorname{ord}_p2\ge\sqrt p\exp((\log p)^\tau)\) for a density-one set of primes, for some fixed \(\tau>0\). Intersect with Ogarko's lower prime-counting density of ordinary primes. As in A, for \(Q=\lfloor\sqrt X\rfloor\) there are \(\gg Q/\log Q\) such ordinary primes in (Q/10,Q]. Discard finitely many bad reduction primes: use the squarefree decomposition of F over Q, excluding denominators, leading coefficients, discriminants, and pairwise resultants of the distinct squarefree factors, so the root multiplicity list over the algebraic closure retains its original gcd.

For each remaining p and each sign define
\[
 H_p=\{z\in\mathbb F_p:\mp F(z)\in\langle2\rangle\},\quad
 I_p=(p-1)/d_p.
\]
The multiplicative character indicator of \(\langle2\rangle\) (zero at 0) is the average of the \(I_p\) characters whose orders divide \(I_p\), with the principal character also taken as zero at 0. The principal sum over all z is \(p-\#\{F=0\}\). For a nonprincipal character of order m>1, the preserved gcd of multiplicities ensures some root multiplicity of F is not divisible by m, so the classical Weil bound for multiplicative character sums is \(O_{\deg F}(\sqrt p)\). The constant sign has absolute character value 1 and does not change the bound. Averaging over these characters therefore gives
\[
 |H_p|=\frac{p-\#\{F=0\}}{I_p}+O_{\deg F}(\sqrt p)
 \gg d_p.
\]
The final comparison uses the density-one super-square-root order lower bound. Thus the total expected contact mass \(A=\sum_{p}|H_p|/p\) is \(\gg_F\sqrt Q\exp(b'(\log Q)^\tau)/\log Q\). Apply exactly the weighted Cauchy and additive large-sieve argument in A, now to parameters z in place of shifts and to these residue sets H_p (they need not be subgroups). The additive large sieve for an interval of X consecutive integers has the same bound \((X+Q^2)M\) regardless of its location; translating all exponents multiplies each Fourier sum by a phase. Hence at most \(O(X/A)\) parameters have fewer than A/2 contacts. Union over signs and a fixed finite polynomial menu. Each contact lifts at all exact depths by the ordinary-prime argument of A. This proves C.

The assumption on root multiplicities excludes geometric perfect powers; dropping it without controlling the constant and subgroup-index obstructions would invalidate the Weil step. This is a uniform parameter-window theorem, not a theorem about every fixed value F(t), and not the squarefree-infinitude direction of Erdős #1102.
