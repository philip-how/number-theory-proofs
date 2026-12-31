# Elementary square-root common-divisor bound and effective additive dyadic bank matching

The previous arbitrary-cohort matching separated distinct primitive cores by the classical Corvaja–Zannier S-unit gcd theorem and a finite-liminf bank subsequence. In this particular **common base 2 with fixed shifts** setting, a direct simultaneous signed congruence and short integer combination gives a stronger, elementary power bound for the *entire common divisor*, not merely a shared prime. This removes the deep theorem from the additive matching and gives an explicit power error at all scales. The named inputs below are only elementary arithmetic and the previously verified finite factor labels. These are necessary bank conditions, not a solution of either fixed-shift squarefree question.

## 1. Elementary common-divisor lemma

Fix a finite menu of positive odd integers \(c>1\). Associate to each original row \(R=2^n+c\) its signed exponent \(u=n\), and to each reciprocal row \(R=c2^n+1\) the signed exponent \(u=-n\). Any integer G dividing that row is coprime to \(2c\) and satisfies
\[
2^u\equiv-c\pmod G
\]
in the unit group, giving one notation for both sides. For a list of j rows \(R_i\), \(1\le n_i\le N\), write \(u_i=\pm n_i\), \(c_i\) for their fixed shifts, and put \(G=\gcd(R_1,\ldots,R_j)\). Let
\[
v_i=(u_i, (v_q(c_i))_{q\in P})\in\mathbb Z^{1+|P|}
\]
where P is the fixed finite set of odd primes dividing any c in the menu. Suppose these augmented row vectors have rational rank \(s\ge2\). Then
\[
\boxed{\log G\ll_{\mathcal C,j} N^{1/s}.}\tag{1}
\]
The constant is effective and can be taken uniformly over the finite menu and over all choices of signed exponents of absolute value at most N.

**Proof.** Select s linearly independent augmented vectors, indexed temporarily by \(1,\ldots,s\). Put \(L=\lceil N^{1/s}\rceil\). For vectors \(a\in\{0,1,\ldots,L\}^s\) consider the integer sums \(\sum_i a_i u_i\). Their range has length at most \(s L N\). Sorting the \((L+1)^s\) sums (with repetitions allowed), two distinct vectors give a difference \(b\ne0\), \(|b_i|\le L\), with
\[
|t|=\left|\sum_i b_i u_i\right|
\le\frac{s L N}{(L+1)^s-1}\ll_s N^{1/s}.
\]
If there are repeated sums the difference t is zero, which is allowed. The s congruences imply
\[
2^t\prod_{i=1}^s(-c_i)^{-b_i}\equiv1\pmod G.
\]
The rational number on the left is not 1: if it were 1, the valuations at 2 and every \(q\in P\) would imply \(\sum_i b_i v_i=0\), contradicting the linear independence and nonzero b. Write it as A/B in lowest terms (allow A negative and choose B>0). All denominators are invertible mod G, so \(G\mid A-B\ne0\). The numerator and denominator have logarithmic size at most \(|t|\log2+\sum_i|b_i|\log c_i=O_{\mathcal C,s}(N^{1/s})\), giving (1).

In particular two rows from distinct primitive cores always have augmented rank 2, since their odd-prime valuation vectors are independent; hence
\[
\log\gcd(2^n+c,2^m+c')\ll_{c,c'}\sqrt N,
\]
and the same holds for either combination of original and reciprocal rows. For rows of one primitive core, writing \(c_i=d^{m_i}\), the pair has rank 2 whenever \(u_i/m_i\ne u_j/m_j\). Thus two distinct exponents of one fixed shift, or any original and reciprocal pair, also satisfy the elementary square-root gcd bound. Equal normalized signed ratios within a common core may instead have a large common cyclotomic factor; they are not asserted to obey this bound. For any s multiplicatively independent odd shifts, arbitrary rows through N give log gcd \(\ll N^{1/s}\). More generally the augmented rank version handles mixtures of dependent and independent shifts without treating pairwise independence as full independence.

This lemma is about the actual full divisor and holds without any squarefreeness, Wieferich or finite-depth premise. For a repeated contact shared across several rows, it bounds the minimum actual depth times \(\log p\), not merely \(\log p\).

## 2. Effective additive matching for all finite-depth cohorts, on all scales

Fix an integer \(e\ge2\), and suppose for each designated odd shift c only finitely many primes \(p\) ever divide some original integer \(2^n+c\) to depth e or higher. Eventual squarefreeness implies this with \(e=2\) and no exceptional owner primes. As in the finite-deep-owner theorem, remove the union F of those finitely many primes and fixed resultant/coefficient primes of all the slot polynomials. Every remaining actual prime p (on either side) is W2, with actual depth at most e−1, strictly below \(w_p=v_p(2^{d_p}-1)\) where \(d_p=\operatorname{ord}_p2\). The finite F contributes \(O_{\mathcal C,F}(N)\) aggregate valuation mass through exponent N by LTE and the geometric lifted-order formula. These facts were proved in the [finite-depth companion](dyadic-eventual-powerfree-unconditional-high-order-height-matching.md) and do not require a logarithmic bank upper bound.

Write each \(c=d^{2^\nu k}\) uniquely with primitive odd d and odd k. Within each primitive core and layer use the verified homogeneous cyclotomic and fourth-power split labels, with coefficient
\[
L=\sum_{d,\nu}\Lambda(d^{2^\nu},K_{d,\nu}),\quad
\Lambda(a,K)=(1+\tfrac34\mathbf1_{a\text{ fourth power}})
\sum_{BE\mid k\text{ for some }k\in K}
\frac{\varphi(B)}{B\varphi(E)} .
\]
Let \(T=\log_2X\), \(N=\lfloor K_0T\rfloor\) with K0 fixed sufficiently large for the label packing. The distinct eligible labels (counting both sides and all cores, retaining one representative for each identical common-core reduced label) have count
\[
S(X)=2LT+O_{\mathcal C}(1).
\]
Every eligible factor has integer size at most X and logarithmic size comparable to its row exponent, uniformly in its finite type. All represented rows lie through N. These are exactly the labels from the prior arbitrary-cohort matching, including the even perfect-power layers. No new coefficient is being derived here.

Fix \(0<\epsilon<1/3\), put \(D=N^{4/3-\epsilon}\), and let \(I(X)\) be the **restricted** actual inventory of distinct \(p\le X\), \(p\notin F\), whose rank \(d_p>D\) and which divide at least one eligible represented factor-slot. Then, uniformly for all sufficiently large X,
\[
\boxed{I(X)\ge2L\log_2X-O_{\mathcal C,e,F,\epsilon}((\log X)^{1-3\epsilon/4}).}\tag{2}
\]
In particular this strengthens the former arbitrary-cohort raw liminf by an effective power error (relative to the fixed exception data), and applies to the actual high-rank inventory itself. It requires no ABC, ERH, Corvaja–Zannier, or global/logarithmic bank-count hypothesis.

Here is a stronger quantitative counting-versus-matching form. There is a disjoint assignment to actual primes in this restricted inventory for at least
\[
S(X)-O_{\mathcal C,e,F,\epsilon}\!\left(
 N^{1-3\epsilon/4}+N^{1/4}I(X)^{1/2}
\right)
\tag{3}
\]
eligible labels, interpreting a negative lower bound as vacuous. The primes are all distinct across sides and cores. In particular if \(I(X)=O(N^\beta)\) for a fixed \(1\le\beta<3/2\) on any scales, (3) is \(S(X)-O(N^{1-\eta})\) on those scales, with \(\eta=\min(3\epsilon/4,3/4-\beta/2)>0\).

**Proof.** The elementary two-generator collision bound for one fixed shift gives total low-order mass outside F, counting all occurrences on both sides through N and their multiplicities, at most
\[
O_{\mathcal C,e}\left(N\sqrt D+D^{3/2}\right)
=O_{\mathcal C,e,\epsilon}(N^{2-3\epsilon/2}).
\]
This follows from the aggregate rank-two inventory and partial summation, with the multiplicity cap e−1. Add the O(N) exceptional mass. Thus this much log mass can be discarded from all eligible factor-slots, since their factor valuations sum to no more than the full represented row valuation.

Any inventory p shared between eligible slots from two distinct primitive cores divides two represented rows through N. By (1), \(\log p\ll_{\mathcal C}\sqrt N\). Since \(d_p>D>N\), it occurs at most once per side per designated shift; there are finitely many shifts, and fixed resultant primes have been excluded, so each p occurs in only O_{\mathcal C}(1) eligible distinct slots. Discard all such shared primes from all their eligible slots. The total additional mass is bounded by
\[
O_{\mathcal C,e}(I(X)\sqrt N).
\tag{4}
\]
There is no requirement that I(X) be small for this bound.

Every other p in the inventory can occur in at most one eligible distinct slot. Indeed within one core different layers and opposite signs are separated by the earlier exact large-order argument (the doubled sums/differences are bounded by a fixed constant times N, smaller than D). In a common layer equal normalized ratios lead to the same underlying cyclotomic labels, with distinct indices separated by separability mod p, and split polynomial factors share only fixed resultant primes. These exact same-core checks are unchanged by capped valuations.

Let M denote an upper bound \(C(N^{2-3\epsilon/2} + I(X)\sqrt N)\) for all discarded mass, with fixed C sufficiently large. If \(\sqrt M\) is a positive fraction of N or larger, the desired error in (3) is already \(O(N)\), and the estimate can be made vacuous by increasing the fixed implied constant. Otherwise remove all slots from rows \(n\le \max(1,\lceil\sqrt M\rceil)\); their count is \(O_\mathcal C(\sqrt M)\), since there are finitely many factors per row. Every remaining slot has logarithmic size bounded below by a positive fixed constant times \(\sqrt M\), for large N. A slot with no undeleted prime charges its entire mass to M, so at most \(O_\mathcal C(\sqrt M)\) additional slots are lost. Choose one surviving prime per remaining slot; no prime repeats by the preceding checks. This is (3). If \(I(X)\ge S(X)\), (2) is immediate as a count. Otherwise \(I(X)=O_\mathcal C(N)\), and the second term in (3) is \(O(N^{3/4})\), absorbed by \(N^{1-3\epsilon/4}\) because \(\epsilon<1/3\). Thus (2) holds on all scales, with no subsequence device requiring an ineffective theorem.

## 3. Global log-bank refinements without the S-unit gcd input

The following observations are formal implications of an additional global bank upper bound. Under the finite-depth premise of Section 2 this additional global bound is already incompatible with [unbounded-contact quadratic native growth](shifted-power-unbounded-contact-quadratic-native-growth.md): it is included here only to explain the slotwise combinatorial implication, not as a viable joint hypothesis. If one additionally assumes a global actual bank upper bound \(B(Y)=O(\log Y)\), the number of shared high primes across distinct primitive cores in represented rows through N is \(O(\sqrt N)\), not merely o(N). Indeed all lie below \(e^{C_{\mathcal C}\sqrt N}\) by (1). Every high p of rank \(>AN\), where A sufficiently large for the label arguments, occurs in O_\mathcal C(1) slots, so deleting every affected slot costs \(O(\sqrt N)\) by number. This replaces the former Corvaja–Zannier step in the slotwise high-valuation gcd matching and in the extremal factor-height squarefree-density law. Their other named classical input (Siegel or Ridout for fixed-cofactor perfect powers) and global-count assumptions remain exactly as stated. No claim that a global logarithmic bound is known is made.

More generally for a common set of s rows with augmented rank s, (1) bounds their shared full gcd by \(e^{O(N^{1/s})}\). Thus under a global logarithmic actual bank count, primes in any fixed such shared s-core class number \(O(N^{1/s})\); the union over all represented rows of the finite menu with that augmented rank is subject to the same uniform height bound. This latter statement requires s genuinely independent augmented vectors, not merely s pairwise distinct primitive cores. It may be used to stratify multi-owner matchings more finely.

The elementary gcd bound also applies to arbitrary actual depths without the finite-owner assumption. If two occurrences on distinct primitive cores are both heavy in the sense \(\min(v_i,v_j)\log p>C_{\mathcal C}\sqrt N\) for a sufficiently large fixed constant, they cannot share p at all by (1). Thus the cross-core uniqueness part of the earlier heavy-occurrence matching has a simpler effective proof in this fixed common-base setting. Its separate arbitrary-modulus superquadratic-order assertion still uses the uniform logarithmic rank theorem, and is not replaced by this argument.

**Scope.** Every bank/matching conclusion remains under the stated absence-of-infinitely-many depth-e owners premise. The elementary gcd inequality itself has no such premise. No upper bound on W2 or an actual eventual-good shift exclusion has been obtained.
