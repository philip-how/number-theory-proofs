# High-depth gcd one and squarefree density under logarithmic finite-depth banks

This is a new conditional reduction, not fixed-shift squarefree infinitude. Fix odd c>1 and fixed e≥2. Suppose only finitely many primes p divide some 2^n+c to depth ≥e. Let B be the actual prime bank of these rows, equal to the reciprocal bank of c2^n+1 by exponent reflection. Suppose globally the actual base-two Wieferich part of B has size O(log X) up to X. The finite-depth theorem ensures that all primes outside a fixed finite set F of exceptional primes of B are Wieferich, with exact occurrence depths between 1 and e−1. Hence the entire actual bank has O(log X) count globally.

For any fixed C>2 and exponent cutoff N, call an actual prime high if d_p=ord_p(2)>CN, and low otherwise. In either the original or reciprocal family, all but o(N) rows with 1≤n≤N contain at least one high prime, and the gcd of the exact positive valuations of all their high primes is 1. In particular when e=3, almost every such row has a high actual valuation-one Wieferich prime (ordinary depth, not ordinary W classification). Thus there are at least (2−o(1))log_2 X distinct actual valuation-one Wieferich primes up to X from the two sides together, with tame rank above any fixed multiple of log X; a slowly diverging multiple is also possible. This does not assert that these rows themselves are squarefree.

If in addition the global bank is extremal, |B∩[1,X]|≤(2+o(1))log_2 X, then almost every row on either side has exactly one high prime and it occurs to valuation one (for every fixed e). The density of squarefree rows exists on both sides and equals the same explicit profinite probability
 Pr{Q(t) is squarefree},
where Q(t) is the finite almost-sure product of actual prime powers of the bank on profinite Haar exponent t, with the genuine local contact valuations defined below. This probability need not be positive without an additional avoidance condition. The upper bound of 2 is consistent with the raw coefficient only when the factor-height coefficient is one; the theorem does not assume that separately, as if it is larger the extremal premise is already impossible.

More generally if |B∩[1,X]|≤(M+o(1))log_2 X for fixed 2≤M<4, then for every fixed e there are at least (4−M−o(1))log_2 X distinct actual valuation-one high primes on the two sides together. The stronger 2 coefficient above applies when e=3 regardless of M.

## 1. Almost-sure actual product and finite cofactor approximation

Write w_p=v_p(2^{d_p}−1) for an odd prime p∈B, and d_{p,j}=ord_(p^j)(2)=d_p p^max(0,j−w_p). The set of original exponents yielding a depth-j contact is either empty or one residue class modulo d_{p,j}. These congruence events are nested in j by actual divisibility and therefore define an integer-valued valuation variable h_p(t) (possibly infinity on a null set) for profinite Haar t∈Zhat. Reciprocal exponent contacts at t have exactly the original depths at −t, by inversion modulo p^j. For fixed p, the event h_p(t)=infinity has probability zero since d_{p,j}→infinity. Outside F all finite h_p(t) are at most e−1, because the forbidden depth-e class is empty; F can include all exceptional primes and any fixed denominator primes. No p∈B divides 2c.

The elementary individual rank-two collision bound log p≪_c sqrt(d_p), and global O(log X) actual bank count, imply Σ_(p∈B) 1/d_p<∞ by dyadic summation in log p. In detail the primes with 2^j≤log p<2^(j+1) number O(2^j) and contribute O(2^(−j)), so the tail converges. By first Borel–Cantelli only finitely many p have h_p(t)>0 almost surely. Thus
 Q(t)=∏_(p∈B) p^{h_p(t)}
is finite and positive almost surely, allowing Q=1.

For any row n through N let Q_N(n) be the product of its actual low prime factors with their full valuations. On each fixed finite set F plus all primes ≤Z, every p is low for sufficiently large N. The remaining low primes p>Z with d_p≤CN occur in at most N/d_p+1≤(1+C)N/d_p rows of either family; hence the union of their hit rows has proportion at most (1+C)Σ_(p>Z)1/d_p. Increase Z to contain F. For p∈F truncate any valuation above a fixed integer J; the excluded row proportion has limsup ≤Σ_(p∈F)1/d_{p,J+1}, which tends to zero as J→∞. The corresponding excluded Haar probability is bounded by the same finite-prime depth tail plus Σ_(p>Z)1/d_p.

On all nonexcluded rows, Q_N(n) equals precisely the finite product of valuations at p≤Z capped by J at exceptional primes (and capped by e−1 elsewhere). This product is a finite-valued periodic function of n: the finitely many relevant depth congruences determine it. Its empirical law in integer intervals of length N converges to its profinite Haar law by periodicity. Inversion preserves Haar law, so the reciprocal analogue has the same limiting law. Let Z,J→∞ after taking N→∞. The previous error bounds show that the empirical low-cofactor laws on both sides converge to the law of Q(t) in total variation, in particular the low cofactors belong to a fixed finite menu on proportion at least 1−δ of rows, for any preassigned δ>0 and all sufficiently large N. Here total variation follows by comparing both laws to the same finite-valued periodic truncation, whose empirical frequencies converge individually, and then using the triangle inequality. No assertion of actual independent prime contacts is used.

## 2. Fixed cofactor times a perfect power is finite (classical Ridout)

For each fixed positive integer Q and fixed integer h≥2, there are only finitely many positive n and odd positive integers z with 2^n+c=Q z^h. Write n=hm+t, 0≤t<h, and Y=2^m, pass to fixed t if an infinite sequence existed. Then α=(2^t/Q)^(1/h)>0 is fixed algebraic and the equation yields
 |z/Y−α|=O_(Q,h,c)(Y^−h)
by the mean-value theorem (z/Y→α>0). As z is odd, the fraction z/Y is in lowest terms. For irrational α, this contradicts the classical Ridout theorem for rational approximants whose denominators are powers of a fixed prime, since h≥2 makes this stronger than denominator^(-3/2) for large m. Source D. Ridout, Rational approximations to algebraic numbers, Mathematika 4 (1957), 125–131, DOI 10.1112/S0025579300001182. For rational α, nonidentical fractions have distance at least 1/(den(α)Y), so exact equality would hold eventually, giving c=0, impossible. The reciprocal equation c2^n+1=Q z^h is identical with α=(c2^t/Q)^(1/h) and fixed residual 1.

For the high-depth assertion, choose a finite menu for Q_N on all but δ N rows as above. If no high prime occurs then the full row value equals an element of that fixed menu, only finitely many possible n. If all high positive valuations have gcd>1, a prime h dividing that gcd satisfies 2≤h≤e−1 (all high primes lie outside F eventually). Their entire high prime-power product is an hth power z^h with integer odd z. The exact row thus has form Q z^h for Q in the fixed finite menu, with only finitely many n by the preceding lemma. The number of bad rows is at most δ N+O_δ(1). As δ>0 arbitrary this proves both high-prime existence and gcd one on all but o(N) rows, and the same for the reciprocal family.

When e=3, the only possible high depths are 1 or 2, and gcd one forces at least one depth-one prime. Set N=floor(log_2((X−1)/(c+1))), ensuring all original and reciprocal values through N are ≤X and N=log_2 X−O_c(1). A chosen high prime cannot occur in two rows of one side since d_p>CN>N, or on both sides since then d_p divides n+n'≤2N<CN. Choose one valuation-one prime per good row on each side, giving 2N−o(N) distinct primes. The cutoff C is any fixed number >2, so diagonalizing the asymptotic good-row bounds through an increasing sequence of fixed C proves the slowly growing multiple assertion if desired.

## 3. Extremal count and squarefree density

For global bound ≤(2+o(1))log_2 X, the preceding high-existence argument gives at least 2N−o(N) rows with high primes, and all high primes in represented rows are distinct across rows and sides. All are bank primes ≤X. The global count thus leaves only o(N) extra high primes beyond one per nonempty row; all but o(N) combined rows have exactly one high prime. The gcd-one assertion then implies that this unique high prime occurs to valuation one. In such a row the high prime is coprime to its actual low cofactor, so the row is squarefree if and only if Q_N(n) is squarefree. The total-variation convergence to the finite almost-sure product Q(t) proves the asserted density on each side, because the indicator of squarefree positive integers is a bounded test function for that convergence. The limiting probability could be zero, and the theorem does not conclude squarefree infinitude in that case.

For the more general M<4 count, on the combined 2N rows meeting the gcd-one assertion, any row without a depth-one high prime must contain at least two distinct high primes (a singleton with depth>1 contradicts gcd one). If A_N counts such rows, the total number of distinct high primes is ≥2N+A_N−o(N). Since this is at most (M+o(1))N, we have A_N≤(M−2+o(1))N. Thus at least (4−M−o(1))N rows supply a distinct high depth-one prime, proving the stated coefficient. For e=3 no such non-depth-one rows are possible, as above.

All count assumptions in this theorem are global, ensuring rank-sum convergence and the finite cofactor law. A finite-liminf count subsequence alone is not claimed to imply that convergence. The extremal part would also work along a near-minimal count subsequence if rank-sum convergence were assumed separately, yielding the corresponding squarefree density only along that subsequence. These results are restrictions on any hypothetical sparse actual bank, not a known unconditional upper bound or a resolution of general fixed-shift squarefree infinitude.

## Slotwise primitive high-valuation vectors under a logarithmic actual bank

This is a finite-fixed-depth-owner refinement under an additional sparse actual-bank hypothesis. It yields valuation-one high-prime matching for depth cap two, and a quantitative matching cost for all higher caps. The named classical input is Siegel's theorem on integral points. It is not an unconditional fixed-shift squarefree-infinitude result.

Let \(\mathcal C\) be a fixed nonempty finite menu of distinct odd shifts \(c>1\), and let \(e\ge2\) be fixed. As in the finite-deep-owner companion, assume that for each c only finitely many primes ever have \(p^e\mid2^n+c\) for any \(n\ge1\). Fix a finite exception set F containing these primes for the whole menu and all fixed coefficient/resultant primes. Outside F every actual original and reciprocal prime is base-2 Wieferich and each actual depth \(b_p\) is constant across its tame contact class, with \(1\le b_p\le e-1\) and \(b_p<w_p=v_p(2^{d_p}-1)\), \(d_p=\operatorname{ord}_p2\). Assume in addition the **global actual** logarithmic bank bound
\[
B(Y)=\#\{p\le Y:\ p\notin F,\ p\mid2^n+c\text{ for some }n,c\in\mathcal C\}
=O_{\mathcal C,e}(\log Y).
\tag{1}
\]
It is enough for (1) if the total W2 count is logarithmic, but only the actual bank is used.

**Theorem 1.** Fix any real \(A>1\). For all but \(o_{\mathcal C,e,A}(N)\) original rows and all but this many reciprocal rows through exponent N for every designated shift, **every** fixed cyclotomic or fourth-power split factor-slot from the companion matching theorem has at least one prime outside F with \(d_p>AN\). Moreover the positive multiplicities of *all such primes in that slot* have gcd one. In particular, when the depth cap is \(e=3\), each slot contains an actual valuation-one W2 prime with \(d_p>AN\). When \(e>3\), any slot with no such valuation-one prime must contain at least two distinct high primes.

Taking A sufficiently large in terms of all fixed exponent ratios gives the disjoint matching cost in one primitive core. Section 4 extends the same coefficient to genuinely distinct cores, under the global logarithmic count and the named Corvaja–Zannier theorem.

## 1. Tightness of all low-order cofactors

For each actual bank prime p, the rank-two collision bound proved in the elementary companion gives individually
\[
\log p\ll_{\mathcal C}\sqrt{d_p}.
\]
Consequently the tail series
\[
\sum_{p\notin F,\ p\text{ actual to menu}}\frac1{d_p}<\infty
\tag{2}
\]
converges under (1): the count through height \(Y=\exp u\) is O(u), and partial summation against \(u^{-2}\) gives a convergent tail O(1/u). This uses global (1), not an upper bound confined to a subsequence of height cutoffs.

Call a row-prime low if it belongs to F or \(d_p\le AN\); otherwise call it high. For any \(Z\) larger than the fixed prime exceptions, the number of rows through N in one side and one shift containing some low actual prime outside F with \(p>Z\) is at most
\[
\sum_{\substack{p>Z,\ p\notin F\\d_p\le AN}}
(N/d_p+1)
\le(1+A)N\sum_{p>Z,\ p\notin F}\frac1{d_p}.
\]
The original or reciprocal occurrence is one class modulo \(d_p\); the inequality follows from \(d_p\le AN\). By (2), this is an arbitrarily small fraction of all N rows for large fixed Z.

For any fixed exceptional prime p in F, the set of rows with valuation at least J has size at most \(N/d_{p,J}+1\) on each side, where \(d_{p,J}=\operatorname{ord}_{p^J}2\) when p is odd and coprime to the shift; p dividing 2c has no occurrences. By LTE, \(d_{p,J}\to\infty\) at each relevant fixed p. Summing over F and taking J large makes this exceptional fraction arbitrarily small too. On the remaining rows the low cofactor of the entire row divides the fixed integer
\[
L_{Z,J}=\prod_{p\in F}p^{J-1}
\prod_{\substack{p\le Z\\p\notin F}}p^{e-1}.
\tag{3}
\]
Thus for every \(\eta>0\) there is a finite set of cofactor integers (all divisors of (3)) containing the full low cofactor on all but at most \(\eta N+O_{\eta,\mathcal C}(1)\) rows of each side and shift. The low cofactor of each fixed factor-slot divides the full row low cofactor, so the same finite set simultaneously handles every slot.

## 2. Siegel finiteness for every fixed factor-slot

We use the following classical consequence of Siegel's theorem on S-integral points: if a smooth geometrically irreducible affine curve over a number field loses at least three geometric points in its smooth projective completion, its S-integral points for fixed finite S are finite, including in genus zero.

Here is the exact application. Let \(G(T)\in\mathbb Z[T]\) be any one of the fixed factor-slot polynomials, with positive degree, simple geometric roots, nonzero constant term, and positive leading coefficient. Every eligible slot value has the form \(G(2^m)\) with \(m\) a nonnegative integer affinely related to the row exponent on its fixed periodic subclass. Unsplit slots use \(G(T)=\Phi_{2E}(T,V)\) or \(\Phi_{2E}(VT,1)\) with fixed positive V; the split slots have fixed integral polynomial factors in \(T=2^{(n/g-2)/4}\), with disjoint simple roots and nonzero constant terms. These are precisely the slot types already verified in the matching proof. If a polynomial factor is originally taken with a negative leading coefficient, take its negative; the value is positive for large m and its absolute value serves as the matched slot.

For every fixed positive integer Q and fixed \(k\ge2\), the equation
\[
G(2^m)=Q y^k,\qquad y\in\mathbb Z
\tag{4}
\]
holds at only finitely many m. Indeed consider the affine curve
\[
Q y^k=G(x),\qquad x\ne0.
\]
It is geometrically irreducible: at any simple root of G, the function \(G(x)/Q\) has valuation one, so \(Y^k-G(x)/Q\) is Eisenstein over the local function-field discrete valuation ring. It is smooth over \(\mathbb C\) at finite points, since a singular point would require \(y=0\), \(G=G'=0\), impossible. Its smooth projective completion has k distinct geometric points above x=0 because \(G(0)\ne0\), and at least one point above x=\infty since x is a nonconstant function. These \(k+1\ge3\) distinct points are missing from the affine curve with x inverted. Equation (4) gives S-integral points with x a positive power of 2, \(x^{-1}\) a 2-unit, and y an integer; include 2 and any fixed denominator/model primes in S. Siegel's theorem gives finitely many such points and hence finitely many m. This is exactly the same punctured-curve argument used in the earlier [primitive amplifier saturation note](fermat-primitive-amplifier-saturated-layers.md).

Fix \(\eta>0\) and the finite low-cofactor set from (3). If a slot's high part is empty, the slot equals one of these fixed cofactors; its positive degree implies only finitely many m. Otherwise, if the gcd of all its positive high multiplicities were greater than one, some integer \(2\le k\le e-1\) divides that gcd (the entire cap applies to every individual high valuation). The high part would be a perfect kth power and the slot would satisfy (4) with Q in the finite set. By finiteness for every Q,k and the fixed finite slot menu, only finitely many such row indices are possible. Hence all violating rows lie among the \(\eta N+O_\eta(1)\) cofactor exceptions and finitely many additional rows. Let \(\eta\to0\). This proves Theorem 1, including the \(e=3\) consequence because a vector indexed by values 1 or 2 has gcd one only if it contains a 1. For e>3, a vector of length one without an entry 1 cannot have gcd one.

## 3. Additional disjoint matching cost for a single primitive core

Suppose the menu \(\mathcal C\) uses only one primitive core d, but may include arbitrarily many fixed distinct \(2^\nu k\) exponents with k odd. Use the prior cohort factor-height packing, with coefficient
\[
L=\sum_{\nu}\Lambda(d^{2^\nu},K_\nu),\qquad S(X)=2L\log_2X+O_{\mathcal C}(1)
\]
eligible distinct labels on the two sides, taking one representative slot for each shared reduced cyclotomic/split label. Run this through \(N=\lfloor K_0\log_2 X\rfloor\) with fixed K0 sufficiently large. Choose A larger than all the constants required by common-core order divisibility, for example \(A>4\max_{c=d^r\in\mathcal C}r\). Then no p with \(d_p>AN\) can occur in more than one distinct eligible factor label: across original and reciprocal sides, the relation \(d_p\mid2(r_i n_j+r_j n_i)\) is impossible, and within one side the difference relation forces equal reduced ratios, after which the previous exact cyclotomic layer/slot separations apply. Fixed resultant primes are in F. This disjointness is unchanged by multiplicities.

On all but o(log X) eligible labels, Theorem 1 ensures that each label contains at least one such high p, and either has a high valuation-one p or needs at least two distinct high primes. Every selected p is ≤X by the size restriction on its own factor. Let J(X) be the number of surviving labels without a high valuation-one prime, and let \(B_1(X)\) be the number of distinct actual W2 primes \(p\le X\) outside F which are ordinary to the core d, i.e. \(v_p(d^{p-1}-1)=1\). Then
\[
B(X)\ge S(X)+J(X)-o(\log X),\qquad
B_1(X)\ge S(X)-J(X)-o(\log X). \tag{5}
\]
For the second inequality, every valuation-one actual p has \(q_p(c)\ne0\bmod p\), because \(p\) is W2 while \(2^n+c\) or \(c2^n+1\) has exact valuation one (expand the (p−1)-st power). Since \(c=d^r\), \(q_p(c)=r q_p(d)\bmod p\), and p cannot divide the fixed exponents r for large N. Thus it is ordinary to d and to all the other fixed powers in the menu, even if it is not an actual divisor for every shift. Each simple matched slot contributes a distinct such actual prime. The chosen primes also satisfy d_p>AN and are actual to an original or reciprocal labeled row through N.

In particular
\[
\boxed{ B_1(X)\ge4L\log_2X-B(X)-o(\log X). }\tag{6}
\]
If \(B(X)\le M\log_2X\) globally, this gives a positive logarithmic lower coefficient \(4L-M\) when M<4L. At the minimal bank scale \(M=2L+o(1)\), all but o(log X) eligible slots have a simple high prime; the raw high bank is asymptotically exhausted by valuation-one choices. For \(e=3\) (and trivially \(e=2\)), one has \(J(X)=0\) by Theorem 1, so without any assumption beyond global (1) and finite e-depth owners,
\[
\boxed{ \liminf_{X\to\infty}B_1(X)/\log_2X\ge2L. }\tag{7}
\]
This supplies the full sharp factor-height coefficient in the actual W2 bank *ordinary to base d*, despite possible infinitely many repeated owners of depth two when e=3.

**Limits.** The proof of tight finite cofactors initially needs a linear cutoff, but the global logarithmic count permits the near-quadratic extension in Section 5 by deleting affected slots in their entirety. The cross-core gcd method alone controls total discarded log mass but not the number of slots affected. Under global (1), Section 4 gives the required stronger count control, extending (5)–(7) to all cores with the explicit ordinary-to-own-core qualification. Condition (1) is much stronger than any known upper bound on the actual bank; no such upper bound is proved here. This is a conditional structural theorem about actual contacts, not a fixed-shift squarefree-infinitude proof.


## 4. Additive unrelated-core matching under the global logarithmic bank count

This extension is possible specifically because hypothesis (1) is global. Write the arbitrary finite menu in its primitive-core layers as in the additive cohort theorem, and now put \(L=\sum_{d,\nu}\Lambda(d^{2^\nu},K_{d,\nu})\). Let \(B_1(X)\) count distinct p≤X outside F which have a valuation-one occurrence in at least one designated original or reciprocal shift. Each such prime is ordinary to its own primitive core and corresponding fixed powers, not necessarily to an unrelated core.

Use the same horizon \(N=\lfloor K_0\log_2 X\rfloor\) and threshold \(d_p>AN\), with A exceeding four times the largest full exponent over all cores. If a high prime occurs in rows of two distinct primitive cores through N, the uniform Corvaja–Zannier S-unit gcd bound proved in the additive cohort companion gives
\[
\log p=o_{\mathcal C}(N)
\]
uniformly for all such primes. That proof depends only on multiplicative independence of the two odd primitive cores together with 2, and on fixed shift/side choices, not on their valuations. The relevant primary theorem is P. Corvaja and U. Zannier, *A lower bound for the height of a rational function at S-unit points*, Monatsh. Math. 144 (2005), 203–224, arXiv:math/0311030v2, Corollary 1. Thus these primes all lie below \(\exp(o(N))\) in the uniform sense. Since the global **actual** bank count is O(log Y), the *number* of such primes is o(N): for any fixed \(\epsilon>0\) they eventually lie below \(e^{\epsilon N}\), giving count \(O(\epsilon N)\), then let \(\epsilon\to0\). Each high prime occurs in at most one row per designated shift and side because \(d_p>AN>N\), so only o(N) row occurrences and hence only o(N) eligible slots involve such a shared high prime. Discard those slots in their entirety instead of merely their common prime mass. Every remaining slot retains the full high-valuation gcd-one property, and all its high primes are disjoint across cores, sides, rows and labels.

The proof of (5)–(7) now applies unchanged across all cores, with L the complete sum and B1 its just-defined own-core meaning. In particular for e=3,
\[
\liminf B_1(X)/\log_2X\ge2\sum_{d,\nu}\Lambda(d^{2^\nu},K_{d,\nu})\ge2|\mathcal C|,
\]
and for general e, \(B_1(X)\ge 4L\log_2 X-B(X)-o(\log X)\). The cross-core number argument would fail for a merely finite-liminf logarithmic count along sparse height scales. No such weakening is claimed.


## 5. Near-quadratic actual depth-one matching without losing the coefficient

A second improvement uses the same global count. First prove the gcd-one theorem at threshold \(d_p>AN\), as above. For fixed \(0<\epsilon<1\), all bank primes with \(AN<d_p\le N^{2-\epsilon}\) satisfy
\[
\log p\ll_{\mathcal C}\sqrt{d_p}\ll_{\mathcal C}N^{1-\epsilon/2},
\]
so (1) bounds their total number by \(O_{\mathcal C}(N^{1-\epsilon/2})=o(N)\). Every one occurs in at most one row per side per shift, so deleting all slots containing any of them removes o(N) eligible slots. On all remaining slots the original high product is unchanged, hence still nonempty with valuation gcd one, and every one of its primes has \(d_p>N^{2-\epsilon}\). This combines with the cross-core slot deletion in Section 4, preserving the full counting coefficients (5)–(7) for near-quadratic order matches.

One can instead obtain a fixed positive quadratic threshold \(d_p>\kappa N^2\), sacrificing an arbitrarily small prescribed \(\delta\log_2 X\) in the coefficient, by taking a sufficiently small fixed \(\kappa>0\): the same pointwise bound gives height at most \(\exp(O_\mathcal C(\sqrt\kappa N))\), so by the global count there are \(O_\mathcal C(\sqrt\kappa N)\) intermediate high primes, each incident to O_\mathcal C(1) slots. Delete their slots and take \(\kappa\) small in terms of \(\delta\) and the bank upper constant. No near-quadratic statement based on a merely finite-liminf logarithmic count is claimed here.


## Squarefree-row density at the full factor-height extremal bank scale

This combines the slotwise gcd-one theorem and the row-level finite-cofactor Haar law, extending the near-minimal count \(2\log_2 X\) case to every fixed finite menu with arbitrary additive factor-height coefficient. It remains conditional on a global logarithmic bank assumption.

Let a fixed nonempty finite set \(\mathcal C\) of odd shifts \(c>1\) be arbitrary, writing each uniquely as \(c=d^{2^\nu k}\) with primitive d and odd k. Fix \(e\ge2\) and assume every designated shift has only finitely many actual primes ever dividing one of its original rows \(2^n+c\) to depth at least e. As in the finite-deep-owner theorem remove a fixed finite exception set F containing them and the fixed coefficient/resultant primes; outside F all actual primes are W2 and actual depths are at most e−1. Let B(X) count their union outside F through height X. Write
\[
L=\sum_{d,\nu}\Lambda(d^{2^\nu},K_{d,\nu})
\]
for the exact additive cohort factor-height coefficient.

Assume the **global** near-minimal bank bound
\[
B(X)\le (2L+o(1))\log_2 X.
\tag{1}
\]
By the earlier matching theorem this is necessarily equality asymptotically. For each \(c\in\mathcal C\), separately define its genuine local valuation variables \(h_{p,c}(t)\) for profinite Haar \(t\in\widehat{\mathbb Z}\): \(h_{p,c}\ge j\) if t belongs to the original contact class modulo \(\operatorname{ord}_{p^j}2\), if such a class exists. Set
\[
Q_c(t)=\prod_{p\text{ actual to }c}p^{h_{p,c}(t)}.
\]
This is finite almost surely by the row-level Haar law; it includes all actual primes, including those in F, for this shift. Then the natural density of squarefree values exists on both sides \(2^n+c\) and \(c2^n+1\), and is
\[
\boxed{\delta_c=\Pr\{Q_c(t)\text{ is squarefree}\}.}
\tag{2}
\]

**Proof.** Let \(T=\log_2 X\) and use the canonical factor-height labels within each primitive core on both sides through \(N=\lfloor K_0T\rfloor\) for sufficiently large fixed K0. Their eligible count is \(2LT+O(1)\); each is represented by one chosen slot whose integer size is ≤X. Let high mean outside F with \(d_p>AN\), where A is fixed sufficiently large, e.g. greater than four times the maximum full power exponent \(2^\nu k\) in the menu. The exact same-core distinct-label and opposite-side order argument shows that any such p occurs in at most one eligible distinct label within each core. Across distinct primitive cores, the uniform Corvaja–Zannier gcd bound gives shared high primes logarithmic height o(N). By the global logarithmic bank count (1), there are o(N) such primes, each incident to O(1) rows and slots; discard all eligible labels touching them, only o(T) labels. All remaining high primes are disjoint also across cores. This is exactly the number-deletion argument in the latest slotwise companion §4. The slotwise high-valuation gcd theorem, applicable by the global O(log X) consequence of (1), gives nonempty high factor support and gcd-one multiplicity vector in all but o(T) eligible labels.

There are therefore \(2LT-o(T)\) labels with a high actual prime ≤X, and every high prime in distinct labels is disjoint. Condition (1) allows only o(T) additional high primes beyond one per nonempty label. Thus all but o(T) eligible labels have exactly one high p, to valuation one by the gcd-one theorem. This statement refers to the underlying integer slot value, not merely to a choice of a matched prime.

For any fixed c and either side, all its slot factors in every row \(1\le n\le T-C_0\) are eligible for a sufficiently large fixed \(C_0\), because their logarithmic weight is at most n and the constant term in the uniform weight error is fixed. If the same slot label is represented using another shift in the menu, the integer slot value is identical by the canonical cyclotomic label construction (and split factors are fixed by the same root orbit). Each exceptional label appears at most once in a specified shift/side: its reduced quotient \(n/k=A_0/B_0\) determines n for that fixed k. The fixed finite number of coefficient types therefore means at most o(T) rows of this shift/side fail to have every slot's high part a valuation-one singleton. High primes of distinct factors in a row are disjoint by the fixed resultant exclusions. Consequently on all other rows through \(\lfloor T-C_0\rfloor\) the entire high product is squarefree and its support is disjoint from the low product.

The row-level Haar law proved separately shows that the distribution of the low cofactor on these rows converges in total variation to \(Q_c(t)\). The threshold here is \(AN\), a fixed multiple (up to O(1)) of the actual row sample length, and the proof is unchanged: for tail low primes with \(d_p\le AN\) the occurrence estimate is at most \(O_{A,K_0}(T/d_p)\), and global (1) gives convergence of the reciprocal-rank sum. Finite exceptional depths are truncated by their increasing prime-power orders. Original and reciprocal Haar laws agree by t↦−t. Thus the squarefree indicator agrees outside o(T) rows with the low product's squarefree indicator, giving (2). Taking \(X=2^{m+C_0}\) for integer m yields all exponent cutoffs, so these are natural densities, not selected subsequence densities.

If the number \(\delta_c\) is positive, this gives squarefree infinitude for that particular shift under the finite-depth and minimal-bank assumptions. Positivity is not proved in general by the summability of ranks. For \(e=2\), squarefreeness of all nonexceptional factors is automatic, and a single squarefree row yields a full progression by the finite exceptional periods without any bank count assumption; this elementary subcase is not a new consequence of (1).

The arbitrary-core conclusion uses Corvaja–Zannier only for the shared-prime height bound and the global logarithmic assumption to turn it into o(N) shared slots by number, not merely by log mass. No unconditional bound of the form (1) is known or asserted; this is not an unconditional fixed-shift squarefree result.
