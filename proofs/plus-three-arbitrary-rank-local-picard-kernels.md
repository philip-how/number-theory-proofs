# Arbitrarily large prescribed local Picard ranks at a genuine +3 square owner

23 December 2026. *Research note; no priority claim.* This strengthens the [exact cubic order constraint](plus-three-fundamental-cubic-local-order.md) for actual fixed-shift square owners. It produces larger class-group kernels in auxiliary fields of chosen fixed degree, with thresholds depending on that degree. It is not an exclusion of any singleton or a squarefree-infinitude theorem.

## Statement

Fix an integer \(d>2\) divisible by 3. Write \(F=2^N\), \(S=F+3\), \(t=(S/F)^{1/d}>0\), \(K_d=\mathbb Q(t)\), and for divisors f of d put
\[
 t_f=t^{d/f},\qquad
 \beta_f=F(t_f-1)^f,qquad
 \delta_f=\prod_{g\mid f}\beta_g^{\mu(f/g)}.
\]
Here \(\beta_1=3\); the elements \(\delta_f\) with 3|f are integral units, and \(\delta_d\) generates \(K_d\) for large N. Let \(R_d=\mathbb Z[\delta_d]\). Write \(z_d=\#\{f:f\mid d,3\mid f\}=\tau(d/3)\).

For every sufficiently large N and every genuine prime \(p\) with \(p^2\Vert S\), once p is larger than an effective constant depending on d, the image of the local unit quotient at p in
\[
 \ker(\operatorname{Pic}(R_d)\longrightarrow
       \operatorname{Pic}(\mathcal O_{K_d}))
\]
contains an elementary abelian p-subgroup of rank at least \(z_d\). The prime p can be the sole repeated prime of the row. In particular, for each prescribed \(s\ge1\), take \(d=3^s\); a genuine exact square owner with p sufficiently large supplies at least s independent order-p classes in that auxiliary order. The threshold is fixed only after d is chosen. No bound on the rank of these order class groups that would exclude a true square owner is supplied.

For odd d the proof also gives a depth refinement whenever \(E=v_p(S)\ge1\) is coprime to d: the local unit quotient is
\[
 \bigoplus_{j=1}^{d-1}\mathbb Z/p^{\lfloor jE/d\rfloor}\mathbb Z,
\]
and its image in the Picard kernel has p-rank at least
\[
 \max\big\{0,\ d-\lceil d/E\rceil-(d-1)/2+z_d\big\}.
\tag{1}
\]

## 1. Exact primitive units for the fixed +3 row

For large N the ratio S/F is not a rational qth power for any prime q|d: since F,S are coprime, both would be positive qth powers at difference 3, impossible for large F. The binomial is therefore irreducible in each divisor degree by the rational constant-term valuation argument in the [pure ratio-field note](consecutive-ratio-primitive-regulators.md), so \([K_f:\mathbb Q]=f\).

For each f, the element \(\beta_f\) is integral and its finite ideal support lies above 3. Indeed, at a prime over 2, \(v(t_f)=-v(F)/f\) so \(v(\beta_f)=0\). At other primes t_f is integral, and any prime at which \(t_f-1\) vanishes divides \(t_f^f-1=3/F\). At 3, \(N(t_f-1)=\pm3/F\) has valuation one, so there is exactly one degree-one prime \(P_f\) there at which \(t_f-1\) has valuation one; \(\beta_f\) has valuation f at \(P_f\). This also describes f=1.

For each f divisible by 3, the relative polynomial \((T+1)^3-t_{f/3}\) is Eisenstein at \(P_{f/3}\): constant valuation one, intermediate coefficients divisible by 3. Thus this prime is totally ramified in the degree-three relative field and \(P_{f/3}\mathcal O_{K_f}=P_f^3\) (the relative norm of \(t_f-1\) is \(\pm(t_{f/3}-1)\)). Consequently the ideals of \(\beta_f\) and of \(\beta_{f/3}\) extended to \(K_f\) are equal. For 3|d (and likewise each divisor f divisible by 3), the nonzero Möbius exponent indices pair f′ and f′/3 with opposite coefficients. Their ideals cancel. Therefore \(\delta_f\) is a genuine positive global unit whenever 3|f, for every N considered.

For any prime \(\ell\mid f\), the norm of \(\beta_g\) from \(K_f\) to \(K_{f/\ell}\) is \(\beta_g^\ell\) if \(g\mid f/\ell\), and \(\pm\beta_{g/\ell}^\ell\) otherwise, by taking the product of rotated factors. The same pair cancellation gives relative norm \(\pm1\) for \(\delta_f\). In other words its real embedding logarithm vector belongs to the primitive subspace of exact period f in the full unit lattice, as in the preceding note.

Since the F powers cancel in the Möbius product,
\[
 \delta_f=\prod_{g\mid f}(t_f^{f/g}-1)^{g\mu(f/g)}.
\tag{2}
\]
Under the embedding \(t_d\mapsto\zeta_d^j t_d\), this fixed rational function for f=d has at \(t_d=1\) order
\[
 c_d(j)=\sum_{g\mid\gcd(d,j)}g\mu(d/g),
\]
the Ramanujan sum. Its value at j=0 is \(\varphi(d)\), strictly greater than at every j not congruent to zero, since the sum of the primitive dth-root phases equals \(\varphi(d)\) only when every phase is one (in particular the index-one phase). Thus for t_d>1 sufficiently close to 1, the chosen real \(\delta_d\) has strictly smaller absolute value than any other conjugate embedding value. A proper subfield element's chosen value would be repeated at other embeddings; therefore \(\mathbb Q(\delta_d)=K_d\). This verifies that \(R_d\) is an order for large N.

## 2. Each known primitive unit has bounded power index

For each fixed f>2 divisible by 3, consider the primitive positive unit group (units with embedding logs in the primitive period-f subspace), a saturated sublattice of the full positive unit lattice. Let k be the gcd of the coordinates of \(\delta_f\) in any integral basis of that primitive lattice, so \(\delta_f=\eta^k\) for a positive primitive unit η. We claim k is bounded effectively in terms of f, uniformly in N.

The logarithm vector of (2) is \(O_f(\log F)\), so \(h(\eta)=h(\delta_f)/k\ll_f\log F/k\). The element \(\delta_f\) is nontrivial for large F by its real log \(-\varphi(f)\log F+O_f(1)\), so η is a nontrivial unit and has height bounded below in bounded degree. This implies \(1\ll_f\log F/k\).

At the two conjugate primitive embeddings, the normalized ratio of \(\delta_f\) is, exactly as in the ratio-regulator theorem, the value of
\[
 G(T)/\overline G(T),\qquad
 G(T)=\prod_{g\mid f,g>1}
 \left(\frac{(\zeta_f T)^{f/g}-1}{\zeta_f^{f/g}-1}\right)^{g\mu(f/g)}.
\]
All rational leading powers and the g=1 factor cancel in the ratio. The constant multiplier is a root of unity of order dividing 2f. The rational function is regular at T=1, equals 1 there, and is nonconstant: at T=\(\zeta_f^{-1}\), G has order \(\varphi(f)-\mu(f)\), whereas the conjugate function has order at most two, namely \(2\mu(f/2)\) if f is even and zero otherwise. The orders differ for f=3,4,6 directly and for all larger f since \(\varphi(f)-\mu(f)>2\). Thus after raising to 2f the value at \(T=t_f=(1+3/F)^{1/f}\) has a nonzero difference from 1 of size \(O_f(F^{-1})\). (The nonzero difference follows from analyticity and nonconstancy near 1.)

Write \(\gamma=\sigma(\eta)/\bar\sigma(\eta)\). This algebraic number has bounded degree, absolute value one, and height at most twice that of η. The preceding near-identity is \(0<|\gamma^{2fk}-1|\ll_f F^{-1}\). Hence γ is nontorsion for large N (roots of unity of bounded degree and their nonidentity power distances form a finite set). By the unit-circle logarithm bound in [Voutier, Lemma 2 and proof of Lemma 3(ii)](https://www.numdam.org/item/JTNB_1996__8_2_251_0.pdf),
\[
 \log F\ll_f (h(\gamma)+1)(1+\log(2+k))^2
          \ll_f \frac{\log F}{k}(1+\log(2+k))^2.
\]
It follows that k is effectively bounded. No exact fundamentality of these higher-rank primitive units is assumed.

## 3. Independent global directions killed locally

Use all-embedding logarithms (unweighted, with repeated complex conjugate entries). The primitive period decomposition in the [pure ratio-field theorem](consecutive-ratio-primitive-regulators.md) is independent of the shift, and gives
\[
 d\mathcal L_d\subseteq
 \mathcal L_0:=\bigoplus_{f\mid d,f>1}\iota_f\mathcal L_f^{\rm prim}
 \subseteq\mathcal L_d.
\]
Here \(\mathcal L_d\) is the full positive unit log lattice of \(K_d\), and \(\iota_f\) repeats coordinates. For clarity this inclusion follows by orthogonal projections \(P_g\) onto g-periodic vectors: \(dP_gL_d(\xi)=g\iota_gL_g(N_{K_d/K_g}\xi)\) for units ξ, and integer Möbius combinations yield \(dE_f L_d(\xi)\in\iota_f\mathcal L_f^{\rm prim}\). Norm-unit signs do not affect log vectors. Orthogonal primitive spaces for f|d sum to the zero-sum symmetric space, so the index is finite and divides a power of d.

Hence for p>d the inclusion induces an isomorphism on the lattices modulo p. In each primitive summand with 3|f, the actual \(\delta_f\) has nonzero class modulo p once p exceeds the power-index bound in Section 2. Their classes are linearly independent across these distinct primitive summands. Thus in the full global unit group modulo pth powers these provide \(z_d\) independent directions. Roots of unity (±1 in a field with a real embedding) have no effect for odd p.

At a genuine divisor p of S with p∤6d, t is topologically nilpotent in the p-adic local algebra. Every \(\delta_f\) with 3|f lies in \(\mathbb Z_p[t]^\times\), by (2) with \(t_f=t^{d/f}\), since all denominators are powers of \(t^{d/g}-1\), units with inverse in the finite closed local order. The same rational expression (2) for \(\delta_d\) at t=0 has constant \((-1)^{\varphi(d)}=1\) and derivative \(-d\) (only the factor g=d contributes a linear term). For p∤d its formal inverse series about t=0 has integral coefficients and converges here. Thus
\[
 R_d\otimes\mathbb Z_p=\mathbb Z_p[t].
\tag{3}
\]
If d is even, the quadratic subfield's positive fundamental unit gives one additional independent direction modulo p (the primitive f=2 summand), whose p-primary local image at exact depth two will also be trivial as shown below.

## 4. Odd d, tame local depth coprime to d

Assume d odd, \(p>d+1\), and \(t^d=p^E u\) with \(u\in\mathbb Z_p^\times\), \(E\ge1\), \(\gcd(d,E)=1\). Choose integers a,b with \(aE-bd=1\); put \(\pi=t^a/p^b\). Then \(\pi^d=pu^a\) is Eisenstein, \(t=\pi^E/u^b\), and the local field is wholly ramified of degree d, with \(O_p=\mathbb Z_p[\pi]\) and \(v_\pi(p)=d\).

By (3) the explicit local order is \(R_p=\mathbb Z_p[\pi^E]\). For j=0,…,d−1 its power basis has valuations jE, all distinct modulo d: writing jE=d q_j+r_j with \(0\le r_j<d\) gives basis \(p^{q_j}\pi^{r_j}\) up to rational local units, where \(q_j=\lfloor jE/d\rfloor\). Its value semigroup consists of nonnegative multiples of d plus each residue threshold jE. The largest missing nonnegative integer is \(dE-d-E\) when E>1: in each residue the largest missing level is jE−d, maximal at j=d−1. Thus the exact conductor is \(\pi^{(d-1)(E-1)}O_p\); the diagonal basis shows that the entire ideal of this valuation threshold is inside R_p. For E=1 the conductor is the whole maximal order.

The p-adic logarithm and exponential are inverse between \(1+\pi O_p\) and \(\pi O_p\) since normalized valuation \(1/d>1/(p-1)\). They restrict to \(1+(R_p\cap\pi O_p)\) and \(R_p\cap\pi O_p\). To verify, write an element of the latter ideal as c+z with c∈p\(\mathbb Z_p\) and z∈tR_p. For log factor 1+c+z=(1+c)(1+z/(1+c)); for exp separate terms. Rational parts stay integral. Nonrational parts have valuation at least E; terms with denominator prime to p stay inside R_p, while terms with p dividing a denominator have n≥p and valuation at least \(nE-dv_p(n!)\ge n(E-d/(p-1))\ge(d-1)(E-1)\). Thus these terms lie in the conductor, and the expansions converge in the closed order. Both residue-unit groups are \(\mathbb F_p^\times\), so the local quotient is
\[
 V_p=O_p^\times/R_p^\times\cong
 \pi O_p/(R_p\cap\pi O_p)
 \cong\bigoplus_{j=1}^{d-1}\mathbb Z/p^{\lfloor jE/d\rfloor}\mathbb Z.
\tag{4}
\]
Its p-rank is \(d-\lceil d/E\rceil\). In the exact-square case E=2, this is the elementary abelian group of rank \((d-1)/2\).

## 5. Even d, exact depth two

Write d=2m, and assume \(p>d+1\), \(t^{2m}=p^2u\). Let \(\gamma=t^m/p\), so \(\gamma^2=u\). The algebra \(U=\mathbb Z_p[\gamma]\) is étale quadratic (split or unramified quadratic). Over each factor of U the polynomial \(T^m-p\gamma\) is Eisenstein, so
\[
 O_p=\bigoplus_{i=0}^{m-1}Ut^i,
 \qquad
 R_p=\bigoplus_{i=0}^{m-1}(\mathbb Z_p+p\gamma\mathbb Z_p)t^i.
\]
The latter follows from the 2m-power basis and \(t^m=p\gamma\). It has index \(p^m\) and conductor p\(O_p\): containment is immediate, and multiplying a conductor element by γ forces each scalar coefficient in the displayed two-term coefficients of R_p to be divisible by p, so no larger ideal works.

Modulo this conductor the two rings become \((U/pU)[T]/(T^m)\) and \(\mathbb F_p[T]/(T^m)\). Their residue-unit quotient \((U/pU)^\times/\mathbb F_p^\times\) has order p−1 or p+1, prime to p. The truncated log and exp on the nilpotent ideal T (their relevant denominator degrees less than m are prime to p) give the principal quotient additively as the quotient of the two T-ideals, of dimension m−1 over \(\mathbb F_p\). Thus
\[
 (O_p^\times/R_p^\times)_{(p)}\cong\mathbb F_p^{m-1}
\]
for the p-primary component. The quadratic subfield \(\mathbb Q(t^m)\) has at p the étale quadratic maximal algebra U; its global units lie locally in \(U^\times\). Their image in the local quotient has order prime to p, since modulo the conductor they are constant terms only. Hence their p-primary image vanishes. This verifies the extra zero direction from the quadratic subfield claimed in Section 3.

For comparison at exact depth one and p∤d, the polynomial \(T^d-pu\) itself is Eisenstein and (3) is the maximal order; no such local Picard kernel is present.

## 6. Local classes that survive global units

For any order R in a number field with maximal order O and conductor \(\mathfrak f\), the conductor sequence
\[
 O^\times\longrightarrow (O/\mathfrak f)^\times/(R/\mathfrak f)^\times
 \longrightarrow\operatorname{Pic}(R)\longrightarrow\operatorname{Pic}(O)\longrightarrow1
\]
identifies the Picard kernel with the finite product of local unit quotients modulo the global unit image.

At the actual prime p, let V denote the p-primary local quotient. The canonical map from V into the Picard kernel can kill only elements in the subgroup given by the projection of the global unit image onto V. If the latter subgroup is generated by at most h elements, the p-rank of its subgroup killed in V is also at most h (subgroups of finite abelian p-groups have p-rank at most that of the ambient group). Therefore the image of V in the Picard kernel has p-rank at least \(\operatorname{rank}_p V-h\), by reduction modulo p in the quotient. This is a subgroup in the kernel, not a claim that the maximal-order class group itself has this p-rank.

For odd d the full global unit rank is (d−1)/2. Write U for the full global unit group and H for its projected image subgroup in V (the actual p-primary image, not its image modulo pV). The surjection U→H induces a surjection U/U^p→H/H^p. Section 3 supplies \(z_d\) independent classes modulo pth powers mapping to the identity in H, so the dimension of H/H^p is at most \((d-1)/2-z_d\). Hence H is generated by at most that many elements. Equation (4) proves (1), including the exact-square claimed rank \(z_d\). For even d the full rank is m, and the quadratic direction increases the independent zero directions to \(z_d+1\), so the local p-rank m−1 minus the maximum m−z_d−1 again yields at least \(z_d\).

In degree six this gives exactly the two-dimensional local additive quotient at every sufficiently large genuine exact-square owner, whose full p-primary part survives the global units. More generally d=3^s gives the stated arbitrarily large prescribed fixed lower rank s as p exceeds the degree-dependent constants. Distinct exact-square owner primes furnish subgroups of different primary orders. Nothing in this argument bounds their rank or cardinality above strongly enough to exclude one such square. In particular it is not an assertion that a prime p dividing a fixed shift with exact depth two cannot exist.

## 7. Elementary growing-rank refinement at exact depth two

For genuine exact square owners the power-index bound of Section 2 can be replaced by a direct local argument, removing its degree-dependent threshold on p. In fact the claimed p-rank lower bound \(z_d\) at exact depth two holds for every positive N with \(p^2\Vert2^N+3\), every \(d>2\) divisible by 3, and \(p>d+1\) with \(p\ne3\). No fixed-degree asymptotic or logarithmic-form estimate is needed for this refinement. In particular one can take d growing with the actual prime p.

The coprime F,S used here cannot both be positive qth powers at difference 3 for N≥1: if F is a qth power for q≥2 then F≥4, and consecutive qth powers starting at it are separated by more than 3. Thus all divisor-degree binomial irreducibility arguments apply already at these rows. At the actual p² owner the formulas of Sections 4–5 and the local inverse in (3) show that \(\mathbb Q_p[\delta_d]=\mathbb Q_p[t]\) has dimension d, so δ_d generates \(K_d\) globally without the real-asymptotic degree argument.

For any divisor \(f\mid d\) with 3|f, its local unit rational expression (2) has constant 1 and linear coefficient −f at \(t_f=0\). Since p∤f, this derivative is a p-adic unit. With exact \(v_p(S)=2\), the local fields of \(K_f\) at p have ramification index f when f is odd and f/2 when f is even. Indeed the odd case is the Eisenstein uniformizer construction of Section 4; the even case is the étale quadratic plus Eisenstein construction of Section 5 (applied in degree f). Therefore the exact local integer valuation of \(\delta_f-1\) is 2 for odd f and 1 for even f.

If \(\delta_f=\eta^p\) for a global unit η, reduction in any of these finite residue fields of characteristic p forces η to reduce to 1, since its pth power reduces to 1. Write η=1+z, with local integer valuation of z at least one. The binomial theorem gives
\[
 v(\eta^p-1)\ge\min\{p,v(p)+1\}.
\]
For odd f≥3 the right side exceeds 2, since p≥5 and \(v(p)=f\). For even f with 3|f one has f≥6 and \(v(p)=f/2\), and the right side exceeds 1. Both contradict the exact depth of \(\delta_f-1\). Thus the unit is not a pth power, even in the full global unit group of its field. In particular its class in the primitive unit lattice modulo p is nonzero. The d-power projection-index inclusions now give all the independent zero-image directions of Section 3 without using the degree-dependent LMN bound.

The remaining conductor, local logarithm and Picard arguments in Sections 4–6 are elementary for each such d and p>d+1, even with d varying. Thus, choosing \(d=3^s\le p-2\) with \(s=\lfloor \log_3(p-2)\rfloor\) and s≥1, the explicit order in degree \(3^s\) attached to the actual row has at least s independent order-p classes contributed by this **one** local prime. In particular the forced rank grows at least logarithmically with p. One may alternatively choose any odd multiple d of three at most p−2. In particular take the largest odd primorial \(d=\prod_{3\le\ell\le Y}\ell\le p-2\) (Y prime). The prime number theorem and maximality give \(Y=(1+o(1))\log p\), since multiplication by the next prime would exceed p−2 while its logarithm is \(O(\log Y)\). Therefore \(\tau(d/3)=2^{\pi(Y)-2}\ge\exp((\log2-o(1))\log p/\log\log p)\). The same elementary exact-depth statement forces this growing rank from every genuine exact-square owner as p grows. No abc bound or scarcity assumption on owners is used.

The auxiliary field degree and class group vary with the actual prime. The rank obstruction is not an assertion that an explicit class group of fixed bounded degree contains unboundedly many independent order-p classes, nor a contradiction to its possible size. It still does not exclude isolated square owners.

## 8. Exact singleton localization in an integral-radical order

Suppose now that the actual row has a **sole** repeated prime of exact exponent two:
\[
 S=p^2 h,\qquad h\text{ squarefree},\quad p\nmid h,\quad p\ge5.
\]
Unlike the earlier results, this section assumes no other repeated factors in S. Define a slightly different global order in \(K_d\), using the integral radical in addition to all the displayed units:
\[
 \Theta=2^{\lceil N/d\rceil}t,\qquad
 \widetilde R_d=\mathbb Z[\Theta,\delta_f: f\mid d,\ 3\mid f].
\]
Here \(\Theta^d=2^u S\) with \(0\le u<d\); thus Θ is integral. The other generators are integral units, and the order contains the full-rank suborder \(\mathbb Z[\Theta]\). Assume \(3\mid d\), \(p>d+1\) as in the exact-square result above.

At any prime q not dividing \(2dp\) this order is maximal locally. Indeed, if q divides S, the singleton assumption gives \(v_q(S)=1\). The polynomial \(T^d-2^u S\) is Eisenstein there, so \(\mathbb Z_q[\Theta]\) already is maximal. If q does not divide S either, its polynomial discriminant is a q-adic unit and the power-basis order is again maximal (étale). At p, the factor multiplying t in Θ is a p-adic unit, and all the δ_f lie in \(\mathbb Z_p[t]\) by the proof of Section 3. Thus \(\widetilde R_{d,p}=\mathbb Z_p[t]\) exactly, with the elementary local quotient already computed. Its p-rank is \(r=(d-1)/2\) for odd d, or r=d/2−1 for even d.

All other possible conductor primes now lie over \(2d\). For a rational prime \(\ell\mid2d\), the order's finite local unit quotient is a quotient of the corresponding maximal-order units. The kernel of their map to the product of residue-field multiplicative groups is a pro-\(\ell\) principal-unit group. The residue groups have orders \(\ell^f-1\) for residue degrees f≤d. Hence the p-primary part of this local quotient is trivial if
\[
              p>\max_{\ell\mid2d}\ell^d.\tag{5}
\]
Indeed p≠ℓ and p divides none of those residue-group orders.

Under (5), the *entire* p-primary kernel of \(\operatorname{Pic}(\widetilde R_d)\to\operatorname{Pic}(\mathcal O_{K_d})\) is thus exactly the quotient of the single actual local elementary group at p by the projected global unit image. In particular it is elementary abelian of rank between \(z_d=\tau(d/3)\) and r, using the independent zero-image directions above (the elementary exact-depth argument does not require a fixed-degree threshold). This is stronger than merely finding a p-primary subgroup among many unrelated conductor primes: there is no other local source of p-primary kernel in this singleton case. For example choose \(d=3^s<p\) with \(3^d<p\); the lower rank s can grow on the scale \(\log\log p/\log 3\). This uses a smaller degree than Section 7 to ensure complete singleton localization.

### Exact singleton kernel in degrees three and six

The condition (5) can be removed in degrees three and six, at every p≥5, by using their actual dyadic/triadic residue degrees. At d=6 the local basis argument and truncated nilpotent logarithm of Section 5 require only p∤2m and p>m−1 for m=3, so they also apply at p=5 (as do the cubic calculations), even though the general statement used p>d+1. In degree three at 2, after scaling the pure radical to an integral root its polynomial is \(T^3-2^v S\), v=0,1,2. For v=1 or 2 it gives a totally ramified cubic; for v=0 its reduction is \((T-1)(T^2+T+1)\), giving a split linear factor and an unramified quadratic. Hence its residue degrees at 2 are at most two. In degree six the field is the compositum of the cubic and quadratic fields. At 2 the quadratic completions have degree at most two; a ramified cubic completion combined with a ramified quadratic is totally ramified (their ramification indices 3 and 2 force index 6 in a degree at most 6 extension), while combination with an unramified quadratic has residue degree at most two. For the cubic's unramified quadratic completion the same bound holds (the unramified quadratic extension is unique). Thus sextic residue degrees at 2 are also at most two. At 3 the cubic factor after shifting by 1 is Eisenstein, and the quadratic splits since \(S/F\equiv1\pmod3\), so cubic and sextic residue degrees there are one. The local residue-group orders at 2 and 3 are therefore among 1,3 and 2, none divisible by p≥5. The other parts are principal pro-2 or pro-3 quotients. This verifies the singleton localization of the full p-primary Picard kernel for d=3 and d=6 without (5).

Moreover in these small degrees the projected unit image into the actual local p-primary group vanishes completely for sufficiently large N. In degree three the actual cubic δ3 is fundamental and is among the generators of \(\widetilde R_3\), so every maximal-order unit belongs to this order. The [effective cubic supplement](plus-three-effective-fundamental-cubic-supplement.md) gives this with an effective threshold on the present cube-free row (regardless of the named abc input). In degree six the [exact unit-index theorem](plus-three-sextic-full-unit-index.md) shows that the quadratic generator, δ3 and δ6 generate a subgroup of index two in the full positive unit group. The latter two are among the order generators; at p the quadratic unit has image of order prime to p, as in Section 5. Because p≥5 the bounded index two has no effect on the projected p-primary image. The same conclusion follows already from the primitive generator results and the six-power projection-index bound, since p∤6.

Thus on the genuine singleton rows under consideration, for large N the entire p-primary Picard kernel for these integral-radical orders is exactly \(\mathbb F_p\) in degree three and \(\mathbb F_p^2\) in degree six, with the rank attributable to the one actual square owner and no other local primes. The sextic eventual result uses the previously stated classical or named effective Subspace input. This is a localization of an order-class constraint; neither vanishing of the maximal-order p-class group nor the impossibility of a single square owner is asserted.
