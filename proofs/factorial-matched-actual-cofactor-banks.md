# Actual factorial cofactor banks with identical prime-count vectors and close size

AI-assisted partial research, 31 December 2026. This is a follow-on to the balanced smooth-comparison theorem, but all the integers called divisors below are actual positive divisors of \(n!\). It gives exact, tightly clustered factorizations with synchronized wild digits and arbitrary exterior owner height below the quadratic polynomial cutoff. The residue construction works for every exterior prime in that range; it does not establish scarcity of actual square owners.

Fix \(1\le A<2\), \(0<\delta<1-A/2\), and a fixed positive integer \(M\). Let \(n<p\le Cn^A\), with \(p\) prime and \(C>0\) fixed. Allow arbitrary partitions of the rational primes into \(J=J_n\ge1\) classes, with the class count \(\Omega_j\) denoting prime multiplicity in class \(j\). Write
\[
 D_0=\lceil C_0\log\log n\rceil,\qquad
 K=\binom{D_0+J}{D_0}.
\]
The sufficiently large fixed constant \(C_0\) will depend only on the fixed analytic parameters. Assume \(\log K=o(\log n)\). For example this holds whenever \(J\le \exp(o(\log n/\log\log n))\); it holds in particular for every fixed \(J\), when \(K=O_J((\log\log n)^J)\). The partitions can vary and can include individual named primes as singleton classes.

For each such actual row and prime, and each prescribed nonzero tame residue \(t\bmod p\), there exists a positive integer center \(B\mid n!\), with every prime factor of \(B\) at most \(n^\beta\) for any fixed \(\beta\) chosen strictly between \(A/2+\delta\) and 1, and
\[
                        \log B\ll K\log n .
\]
For **every** lift \(u\bmod p^2\) of the same tame residue \(t\), there are at least three positive divisors \(E_{u,0}, E_{u,1}, E_{u,2}\mid n!\), mutually distinct modulo \(p^3\), such that
\[
 E_{u,j}\equiv u\pmod{p^2},\qquad
 \left|\log(E_{u,j}/B)\right|=O(n^{-\delta}),\qquad
 \Omega_i(E_{u,j})=\Omega_i(B)\quad(1\le i\le J),
\]
and \(E_{u,j}/B\equiv1\bmod M\) as a rational unit quotient. The center and every divisor have weighted logarithmic height \(O(K\log n)\). The complementary factors \(C_{u,j}=n!/E_{u,j}\) retain the entire factorial prime support, have all valuations above \(n^\beta\) unchanged from \(n!\), and have identical class-count vectors independent of \(u,j\). In particular large named singleton classes have exact matched individual valuations. The center itself has tame residue \(t\) (indeed it will have the input target lower residue chosen in the construction).

For fixed \(J\), the log height bound is \(O_J(\log n(\log\log n)^J)\); both the center and divisors are extremely small relative to \(n!\). In the case \(J=1\) the entire bank has exactly identical total prime multiplicity and log height \(O(\log n\log\log n)\). This differs from the earlier polynomial-height squarefree residual theorem: here the simultaneous exact multiplicity vector and near-equal height and entire digit bank are required, and individual divisors need not themselves be squarefree. We do not claim to improve the earlier unconstrained polynomial-height residual bound.

### Actual depth-two transfer

Specialize to an actual \(p^2\mid n!+c\), \(p\nmid c\), \(t=-c\bmod p\), and \(u=-c\bmod p^2\). Then every \(E_{u,j}\) in this bank has \(E_{u,j}+c\equiv0\bmod p^2\), and the complement \(C_{u,j}\equiv1\bmod p^2\). At most one third-digit alternative has \(p^3\mid E_{u,j}+c\); at most one has \(p^3\mid C_{u,j}-1\), because the complementary map \(E\mapsto n!/E\bmod p^3\) is injective on units. Select a third alternative avoiding both. This gives an **actual factorization** \(n!=EC\) with
\[
                    v_p(E+c)=v_p(C-1)=2
\]
even if the genuine shifted factorial has depth greater than two. More generally for \(u=-c+p z\bmod p^2\), the complements satisfy
\[
 C_{u,j}\equiv1+pz/c\pmod{p^2}
\]
at a genuine square contact. The class-count synchronization is preserved across every such wild digit. Thus an actual repeated owner is transferred to compact residuals with identical factorial-multiplicity budgets, with no uncontrolled exponent factor at the complement. This is a universal structural decomposition, not an exclusion of the original contact.

## 1. Pick one packet interval with moderate prime multiplicity

Choose fixed \(\delta<\delta_0<\beta-A/2\). With \(Y=n^\beta\), consider consecutive labels \(a\equiv1\bmod M\) lying in \([Y/4,Y/2]\); partition into full blocks of
\[
 L=\lfloor Y n^{-\delta_0}/M\rfloor
\]
labels (discard a terminal incomplete block); \(L\asymp n^{\beta-\delta_0}\). A block lies in a relative interval of log diameter \(O(n^{-\delta_0})\).

For a fixed \(z\in(1,2)\), the standard elementary Rankin bound is
\[
 \sum_{a\le Y}z^{\Omega(a)}\ll_z Y(\log Y)^z.
\]
Indeed take \(s=1+1/\log Y\) and bound by \(Y^s\prod_q(1-zq^{-s})^{-1}\ll_z Y\zeta(s)^z\), the Euler product quotient being uniformly bounded since \(z<2\) and the log of the quotient has \(O_z(q^{-2s})\) terms. Hence for sufficiently large fixed \(C_1\), the number of integers \(a\le Y\) having \(\Omega(a)>C_1\log\log n\) is \(O(Y/(\log n)^3)\). As \(M\) is fixed, some full block has fraction \(o(1)\) of such atypical labels. Fix that block \(R\), and its good subset \(R_0\) of moderate multiplicity. This choice need not depend on \(p\).

Every nonprincipal Dirichlet character modulo \(p^2\) satisfies
\[
 \left|\sum_{a\in R}\chi(a)\right|\ll L n^{-\eta}
\]
for some fixed \(\eta>0\): primitive conductor \(p\) or \(p^2\), cubefree Burgess bound on the transformed arithmetic progression, since \(\beta-\delta_0>A/2\). See [Heath-Brown, arXiv:1203.5219, (1)](https://arxiv.org/abs/1203.5219) for the standard estimate. For a fixed sufficiently large integer \(m\), character orthogonality therefore gives
\[
 \#\{(a_1,\ldots,a_m)\in R^m:\ a_1\cdots a_m\equiv v\pmod{p^2}\}
      =(1+o(1))\,L^m/\varphi(p^2)
\]
uniformly over all units \(v\). Removing the tuples containing an atypical label deletes \(o(L^m)\) tuples overall. Thus products of \(m\) labels from \(R_0\) cover \(1-o(1)\) of the entire unit group modulo \(p^2\): every absent residue accounts for at least \((1-o(1))L^m/\varphi(p^2)\) deleted tuples. Every such product has total multiplicity at most \(D_0=\lceil m C_1\log\log n\rceil\). By stars and bars the number of nonnegative \(J\)-vectors with sum at most \(D_0\) is \(\binom{D_0+J}{D_0}=K\), a sharper count than a coordinatewise power bound. This proves the stated growth examples.

## 2. A fixed denominator via the prime-order sumset theorem

Among the \(p-1\) tame cosets, one contains at least \((1-o(1))p\) represented lifts. Choose one good packet product for every represented lift in that coset. Pigeonhole on the \(K\) count vectors; at least \(p/(2K)\) of its lifts form a residue set \(S\) having a single vector. Choose one packet \(A_0\) among these. The normalized residue set \(T=S/A_0\) lies in the order-\(p\) principal unit subgroup \(G_1=\ker((\mathbb Z/p^2)^\times\to(\mathbb Z/p)^\times)\), contains 1, and has cardinality \(|T|=|S|\ge p/(2K)\).

By the Cauchy–Davenport theorem in the cyclic prime-order group, the product of \(r\) copies of \(T\) has at least \(\min(p,1+r(|T|-1))\) elements. Thus the product of a common number \(r=O(K)\) copies is the entire \(G_1\); pad with identity elements of \(T\) if necessary. Here is a short justification of the theorem if desired. For subsets \(U,V\subset\mathbb F_p\) of cardinalities \(u,v\) with \(u+v-1\le p\), if their sumset had size \(\le u+v-2\), include it in a set \(W\) of exactly \(u+v-2\) elements. The polynomial \(\prod_{w\in W}(x+y-w)\) vanishes on \(U\times V\), but its coefficient of \(x^{u-1}y^{v-1}\) is the nonzero binomial \(\binom{u+v-2}{u-1}\bmod p\). Bivariate Lagrange coefficient extraction on the two sets makes that coefficient zero, a contradiction. For \(u+v-1>p\), every translate of \(-V\) meets \(U\) by cardinality. Iterate this bound using the isomorphism \(1+pz\mapsto z\) from \(G_1\) to the additive group \(\mathbb F_p\).

For every \(g\in G_1\), choose a product of exactly \(r\) of the normalized packets representing it. Write the positive rational representative
\[
               R_g=A_g/B_0,\qquad B_0=A_0^r,
\]
where \(A_g\) is the product of the selected packet numerators. Take \(A_1=B_0\) so \(R_1=1\). All numerators have the same exact count vector as \(B_0\), and all are 1 modulo \(M\). They have all prime factors \(\le n^\beta\), use total multiplicity \(O(K\log\log n)\), and have log height \(O(K\log n)\). Since every packet comprises \(m\) original labels in one short relative interval,
\[
               |\log R_g|\ll K n^{-\delta_0}=o(n^{-\delta}).
\]
This fixed denominator avoids any need for a dictionary or a huge simultaneous common multiple.

## 3. Three upper lifts and a simultaneous actual divisor bank

Consider the bounded-height rational ratios \(R_g\) modulo \(p^3\). If every \(R_gR_h/R_{gh}\equiv1\bmod p^3\), their restrictions define a group homomorphism section from the order-\(p\) principal unit group at depth two to its lift at depth three. This is impossible: every lift of \(1+p\bmod p^2\) has order \(p^2\) by the binomial formula. Consequently some ratio
\[
                    T_0=R_gR_h/R_{gh}=N_0/D_1
\]
is 1 modulo \(p^2\) but differs from 1 modulo \(p^3\). Take \(N_0=A_gA_h\), \(D_1=B_0A_{gh}\) without cancellation; both are positive integer packet products, share the same class-count vector, and are 1 modulo \(M\). They have log height \(O(K\log n)\) and \(|\log T_0|=o(n^{-\delta})\). Repeated powers \(j=0,1,2\) are distinct modulo \(p^3\) for \(p>2\).

For the prescribed tame residue \(t\), use the unrestricted product theorem in Section 1 to choose one fixed packet \(V\) of \(m\) labels with residue
\[
       V\equiv t(B_0D_1^2)^{-1}\pmod p .
\]
For definiteness use the packet representing the particular unit \(t(B_0D_1^2)^{-1}\bmod p^2\), where \(t\) is lifted as an ordinary integer in \([1,p-1]\). Thus the center \(B=VB_0D_1^2\) represents that chosen tame residue and its chosen lower lift modulo \(p^2\). No good-label condition is needed for the one extra packet \(V\). It remains 1 modulo \(M\) and has log height \(O(\log n)\). For every lift \(u\bmod p^2\) of \(t\), \(g=u/B\) belongs to \(G_1\). Define
\[
       E_{u,j}=V A_g\, N_0^j D_1^{2-j}\qquad(0\le j\le2).
\]
These are positive integers with
\[
       E_{u,j}/B=R_gT_0^j,\quad E_{u,j}\equiv u\bmod p^2,\quad
       E_{u,j}/B\equiv1\bmod M.
\]
All the multiplicity vectors equal that of \(B\), exactly. The three higher lifts are distinct because \(T_0\equiv1+p^2 a\bmod p^3\) with \(a\not\equiv0\bmod p\).

For every prime occurring in any of these integers, \(q\le n^\beta\) and \(v_q(n!)\ge \lfloor n^{1-\beta}\rfloor\); total multiplicity used in any center or divisor is \(O(K\log\log n+\log n)=n^{o(1)}\). For sufficiently large \(n\) this is strictly less than the available valuation. Thus all are actual divisors of \(n!\), and their complementary factors retain every original prime. The height, near-equal logarithmic precision and class counts have already been proved. This finishes the bank theorem and the stated exact-depth transfer.

### Limits

The evidence is about genuine factorial factorization, not genuine scarcity of any prime square. The product-packet theorem covers every tame unit and its wild lifts for every \(p\) in the range whether or not \(p\) owns the original shifted factorial. The selected class vector and center depend on the row and prime. It would be false to interpret the synchronized compact bank as one fixed cofactor across rows or as the original shifted factorial being squarefree. The exact complement is neutral modulo the lower exterior prime-square precisely at an actual contact, which is the structural link proved.


## Addendum: balanced factorial comparison and actual matched cofactor banks with larger inventories and local valuation congruences

AI-assisted partial work, 31 December 2026. All claims concern the comparison/structural theorems in the preceding theorem and [the balanced comparison theorem](factorial-balanced-square-digit-comparisons.md), not an exclusion of actual square owners in Erdős #1102.

## Statements

1. For the full chosen-exterior-prime balanced comparison theorem (fixed odd valuation modulus d and fixed normalized-unit modulus M), replace the former class count bound J=o(log n/(loglog n)^2) by J≤(log n)^B for any fixed B>0. All earlier conclusions, including the simultaneous choice of exterior prime before arbitrary first/second digits, two-sided comparison, exact factorial sandwich, and third-digit toggle, hold unchanged. M remains fixed here.
2. For the pointed version at every prime n<p≤C n^A (1≤A<2), and the actual matched-cofactor bank theorem at every such prime, allow M=M_n≤C_M n^μ with fixed μ≥0 and μ+δ+A/2<1. Fix any β with μ+δ+A/2<β<1. For sufficiently large fixed C0 put D0=ceil(C0 loglog n), K=binom(D0+J,D0), and assume log K=o(log n). Both preceding conclusions hold with these parameters, uniformly in primes, row-dependent partitions and M. The pointed version uses a fixed positive valuation modulus d of either parity and factorial sandwich for any β<ρ<1. The actual bank retains log height O(K log n), matching exact class-count vectors, and closeness O(n^{-δ}); it may also require v_q(E_{u,j}/B)≡0 mod d for EVERY prime q, for any fixed d≥1 of either parity. Equivalently each ratio E_{u,j}/B is a positive rational dth power. All three distinct third lifts for each u still exist and the simultaneous exact-depth-two transfer at an actual contact remains valid. In particular with d=2 all E share one parity kernel, and all complements n!/E share one parity kernel (not necessarily that of n! itself).

The assumptions in (2) include fixed J, when K=O_J((loglog n)^J), and J≤exp(o(log n/loglog n)). Constants depend only on fixed analytic parameters and d, not on row-dependent classes or M. No growing-M extension of the full chosen-prime theorem (1) is asserted, because its four small auxiliary primes and prescribed B-V progression need fixed M.

## 1. Uniform moderate-multiplicity packets even for polynomial M

Choose δ<δ0<β−μ−A/2, Y=n^β, and consider integers a≡1 mod M in [Y/4,Y/2]. Their number N asymp Y/M; this is uniform since M≤C_M n^μ and β>μ. Choose fixed 0<θ<β−μ and Z=n^θ. For each q≤Z let k_q=floor(log Z/log q)≥1. For all a≤Y,
  v_q(a) ≤ (2 log Y/log Z) min(v_q(a),k_q).
Indeed k_q≥(log Z/log q)/2, and if v_q(a)>k_q use v_q(a)≤log Y/log q to bound the ratio; otherwise the multiplier is ≥1. For primes q>Z total multiplicity ≤log Y/log Z. Consequently
  Ω(a) ≤ (2 log Y/log Z) Σ_{q^k≤Z} 1_{q^k|a} + log Y/log Z.
This elementary inequality avoids assuming equidistribution of a highly multiplicative weight in potentially large progressions.

If q|M then q^k divides none of the labels. Otherwise CRT gives one residue class modulo Mq^k, with at most O(Y/(Mq^k)+1) representatives in the interval. Sum over q^k≤Z; the reciprocal sum is O(1+loglog Z) by the prime reciprocal sum and convergence of higher powers, and counting all prime powers by Z suffices. Since Z=o(Y/M), the average truncated sum over these labels is O(loglog n), and Ω has the same bound, uniformly in M. Markov with large fixed C1 ensures at least three quarters of the labels satisfy Ω(a)≤C1 loglog n.

Partition the progression into full blocks of L=floor(Y n^{-δ0}/M) consecutive labels, losing at most one terminal incomplete block. Since L/N=O(n^{-δ0}) and L≫n^{β−δ0−μ} with exponent>A/2, some full block R has at least half its labels good. Its log diameter is O(n^{-δ0}), and its good subset R0 has |R0|≥L/2. This choice can be made before selecting p. Here all labels are <n^β<n<p and M<p since μ<1. It is not necessary to prove that almost all labels are good.

For every nonprincipal character modulo p², use induced primitive conductor p or p², both cube-free, transform arithmetic progression by multiplying by inverse M mod conductor, and apply Burgess uniform interval bound. For sufficiently large fixed r and small fixed ε the inequality β−δ0−μ>A/2 yields
  |Σ_{a∈R}χ(a)| ≪ L n^{-η}
for fixed η>0. Choose fixed m with mη>2A+1. By orthogonality, for G=(Z/p²Z)^× the unrestricted ordered m-tuples representing each residue v have count
  L^m/|G| + O(L^m n^{-mη}) = (1+o(1))L^m/|G|.
Uniformly each residue therefore has ≤2L^m/|G| tuples for sufficiently large n. Good tuples total ≥(L/2)^m. Hence their represented residue set has ≥ξ|G| elements with ξ=2^{-m−1}>0 fixed. This constant-positive density suffices both for extracting a large class-vector residue set in G and for extracting one in a tame coset. Every good product has total prime multiplicity ≤D0=ceil(mC1 loglog n); the vector count is at most K=binom(D0+J,D0). By construction all labels are 1 mod M, all prime factors ≤n^β, and each packet has O(log n) logarithmic height and log closeness to any other packet O(n^{-δ0}).

For fixed M, take μ=0 with C_M≥M. In statement (1), choose β−δ0>A/2 just as before. If J≤(log n)^B, the inequality log K≤D0 log(D0+J) gives O_B((loglog n)^2); K is n^{o(1)}.

## 2. Matched actual banks, with arbitrary fixed valuation modulus d

The good packet residues occupy ≥ξ|G|. By averaging among p−1 tame cosets, one coset has ≥ξ p represented lifts. Choose one good packet per represented lift in that coset. Pigeonhole on at most K count vectors gives S of size ≥ξ p/K with common vector, which exceeds 1 for sufficiently large n since p>n and K=n^{o(1)}. Choose a packet A0 in S. T=S/A0 is a set in order-p principal unit group G1, contains identity, cardinality |S|. Cauchy–Davenport as proved in the previous bank theorem implies r copies of T cover all G1 for r=O_ξ(K), with exact common r by padding identity. Choose A_g numerator packet products with g=A_g/A0^r mod p². Let B0=A0^r and take A_1=B0. The positive rationals R_g=A_g/B0 cover G1, share count vectors between numerator and denominator, and satisfy
  |log R_g|=O(K n^{-δ0})=o(n^{-δ}),
  log A_g, log B0=O(K log n),
  Ω(A_g), Ω(B0)=O(K loglog n).
All are supported on q≤n^β and are 1 mod M.

For any fixed d≥1, p∤d for sufficiently large n. The map g↦g^d is a bijection of G1. Replace R_g by
  R'_g=(R_{g^{1/d}})^d = A'_{g}/B'_0,
where A'_g=A_{g^{1/d}}^d and B'_0=B0^d. This scales the common class vector and heights by fixed d only, and still R'_g≡g mod p². Each is a rational dth power with R'_1=1. If all triples R'_g R'_h/R'_{gh}≡1 mod p³, the representatives define a homomorphism section lifting G1 to principal units mod p³. Impossible because every lift of the order-p generator 1+p mod p² has pth power 1+p² mod p³, hence order p². Choose a nontrivial cocycle
  T0=R'_g R'_h/R'_{gh}=N0/D1
with T0≡1 mod p² but not mod p³, N0=A'_g A'_h, D1=B'_0 A'_{gh} uncanceled. Both are positive integer dth powers with matched class-count vectors, 1 mod M, log height O(K log n), multiplicity O(K loglog n), and |log T0|=o(n^{-δ}).

For prescribed tame t use unrestricted packet theorem to choose one fixed V with residue t(B'_0 D1²)^{-1} mod p², t lifted as integer in [1,p−1]. V need not be a good packet or a dth power; it has Ω(V)=O(log n), log V=O(log n), and is 1 mod M. Define
  B=V B'_0 D1²,
  E_{u,j}= V A'_{u/B} N0^j D1^{2−j},  j=0,1,2,
where u/B∈G1 for every lift u mod p² of t. Then
  E_{u,j}/B=R'_{u/B} T0^j,
so all previous residue, class-count, M-unit, relative precision conditions hold. Three upper lifts mod p³ are distinct because T0=1+p² a mod p³ with a nonzero mod p and p>2. Every ratio E/B is a rational dth power, proving individual valuation congruences for all q. Entire support of B, E≤n^β; total prime multiplicity O(K loglog n+log n)=n^{o(1)}, below available factorial valuations floor(n^{1−β}). Hence center and bank are actual divisors and all complements retain original full prime support. Valuation congruences mod d hold also between n!/E and n!/B, since their ratio is (E/B)^{-1}. The log height is O(K log n) throughout. The earlier actual transfer chooses 1 of 3 upper lifts avoiding both p³|E+c and p³|n!/E−1, giving simultaneous valuations exactly 2 at true contact. This argument is unaffected by ratio dth-power restriction.

## 3. Pointed comparison extension

Use the same R'_g and T0 from Section 2, before center construction. For any principal-unit target g, cyclic sign argument supplies two short products of these representatives and inverses giving ratio g on opposite sides of 1: for g≠1 use consecutive reps around the finite g orbit (their logs differences telescope and none zero because their residues differ); for g=1 use a nontrivial rational cocycle and its inverse (T0 suffices). All such ratios are rational dth powers. If one falls in forbidden third-digit class, multiply by T0 or its inverse in direction preserving its sign (choose T0>1 by inversion). This changes exactly the third digit, preserving class vectors, congruence 1 mod M, individual residue valuations mod d, and log closeness. Multiplying n! by these ratios is integral and preserves prime support because adjusted multiplicities O(K loglog n)=n^{o(1)} on q≤n^β, vs factorial reserve floor(n^{1−β}); any fixed neighboring interval length ceil(n^ρ), β<ρ<1, has enough q-multiples (≥floor(n^ρ/q)) for both factorial sandwich inequalities. Thus the entire earlier pointed theorem applies with polynomial M and new J growth, preserving exact first digit and arbitrary later second-digit choices. It does not choose nontrivial tame residues when d even, consistent with prior compatibility note.

## 4. Full chosen-prime larger class counts, fixed M

For statement (1) take μ=0 fixed M and original parameter δ<δ0<β−A/2, γ∈(δ,1). Select moderate block as in §1 before choosing p. For every candidate p∈(2n^A,3n^A] good products represent at least ξ|G| residues, and one common count vector has residue set S of size ≥ξ|G|/K. Let K'=max(ceil(K/ξ),ceil(log n),d+2). Then |S|≥|G|/K', log K'=O_B((loglog n)^2). The finite-group packing lemma of the original balanced comparison now gives subgroup H generated by SS^{-1}, index≤K', and short representatives as products of O(K') matching ratios, preserving exact counts. Their log closeness O(K'n^{-δ0}) and multiplicity O(K' loglog n) remain n^{o(1)} times the original scales. Full principal group coverage of the good packets is NOT needed at this stage.

Original four-prime auxiliary ratio and sieve proof now apply without modification except replacing K by K': first 3J+1 primes q_i≥5 in fixed progression 1 mod M still satisfy q_i≪_M (J+1)log(J+2)≤(log n)^{O_B(1)}. Thus auxiliary CRT modulus Q0=4∏q_i is polylog n, required Legendre signs while excluding residues 0 and 1 are possible. Truncation t=O(1+loglog K') obeys log(Q0 (K')^t)=O_B(loglog n +(loglog n)^2 logloglog n)=o(log n), since loglog K'=O(logloglog n). The exact Bonferroni main term remains ≫X/(φ(Q0)log X log K'), X=n^A, positive over the BV maximal prime-count discrepancy sum by choosing sufficiently large fixed log power in BV (depends on B). Therefore choose p≡3 mod4 with no odd divisor≤K' of p−1 and auxiliary nonsquare ratio D. Such p is selected before arbitrary unit target u; then pick residues S for that p. Subgroup index divides p(p−1) and≤K', hence 1 or 2; D exits the square subgroup. All G representatives obtained with log closeness O(K'n^{-δ0})+n^{-γ+o(1)}=o(n^{-δ}), and auxiliary adjustment n^{γ+o(1)} at polylog primes. Since d odd fixed and gcd(d,p(p−1))=1, original dth-power argument covers all targets. Original two-sided comparison, third-digit toggle, weighted valuation bound and sandwich proof carry through; no growing-M full chosen-prime claim because the fixed-progression PNT bound for q_i would no longer supply polylog Q0.

This exact addendum concerns the same structural scope as audited preceding versions. Burgess citation: D.R. Heath-Brown, Burgess's Bounds for Character Sums, arXiv:1203.5219v2 (2012), (1), https://arxiv.org/abs/1203.5219. 