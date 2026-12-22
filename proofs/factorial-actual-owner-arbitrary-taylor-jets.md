# Arbitrary fixed-order local Taylor jets at actual exterior factorial owners

*AI-assisted proof note. This strengthens the [controlled local-factorization construction](factorial-actual-owner-controlled-local-factorizations.md) from reciprocal-prime mixing to arbitrary finitely many reciprocal moments. The construction changes an auxiliary polynomial but preserves its **actual** constant-term norm. It does not assert that the norm is squarefree.*

Fix a nonzero signed squarefree integer \(c\), put \(F=n!/|c|\), \(s=\operatorname{sgn}(c)\), and \(S=F+s\). Fix \(k\ge3\), \(\epsilon>0\), and an integer \(D\ge2\). For any sufficiently large \(n\) and exterior prime \(n<p\le n^{2-\epsilon}\) (the range is empty if the exponent is too small), there is a set of \(n-1\) distinct nonzero signed integer labels \(a_i\) of magnitude at most \(n\) with product of their absolute values exactly \(F\). One may prescribe independently
\[
 H_1=\sum_i a_i^{-1}\pmod{p^D},\qquad
 H_j=\sum_i a_i^{-j}\pmod p\quad(2\le j\le k).
 \tag{1}
\]
All labels are \(p\)-units because \(p>n\). The polynomial
\[
 P(X)=\prod_i(X-a_i),\quad P(0)=\sigma F,\quad f(X)=P(X)+\sigma s
\]
therefore has \(f(0)=\sigma S\) exactly; it is irreducible and totally real by the [growing split-product order theorem](factorial-monogenic-order-fundamental-units.md), since the distinct signed labels have diameter at most \(2n\). In particular, if \(p^e\parallel S\) with any \(e\ge2\), we can make its root at zero modulo \(p\) have **any specified fixed multiplicity \(k\ge3\)** for large \(n\), with a particularly simple exact \(p\)-adic redistribution:

* its zero-root component has a linear prime and a totally ramified degree-\(k-1\) component;
* the valuation of the element \(X\bmod f\) at the linear prime is \(e-1\) and at the tame prime is one, both of residue degree one;
* the local order's index in the maximal order of this component is exactly \(p\);
* there is no assertion about nonzero-root components or other primes unless controlled separately.

Thus at exact depth two the same actual integer square owner can be represented by a squarefree product of two prime ideals with one arbitrarily large fixed tame ramification degree; at larger depth only the linear component retains the excess valuation. The nontrivial index also shows why this is not integer squarefreeness.

## 1. Prouhet packets for successive moments

For each fixed \(m\ge2\), divide the integers \(1,\ldots,2^m\) according to the parity of the binary digit sum of the preceding integer. Call the two disjoint sets \(U,V\). They have equal cardinalities and
\[
 \sum_{u\in U}u^j=\sum_{v\in V}v^j\quad(0\le j<m),\qquad
 \sum_{u\in U}u^m\ne\sum_{v\in V}v^m .
 \tag{2}
\]
For a proof, their signed exponential generating function is
\(e^x\prod_{\ell=0}^{m-1}(1-e^{2^\ell x})\), whose zero at \(0\) has exact order \(m\).

Let \(L\) be a fixed common multiple of all their integers and put \(A=\{L/u:u\in U\}\), \(B=\{L/v:v\in V\}\). These are positive disjoint integer sets. By (2), their reciprocal moments agree exactly up to order \(m-1\) and differ at \(m\).

For **even \(m\)**, take a fixed integer \(b>\max(A\cup B)\), so \(A,B,bA,bB\) are all disjoint (the two scaled sets are disjoint because the originals are). A packet at a large prime label \(q\) starts with all positive labels \(q(A\cup bB)\) and may instead use all negative labels \(-q(B\cup bA)\). The product of absolute labels is unchanged, since
\[
 (\prod A)(\prod bB)=(\prod B)(\prod bA).
\]
The cardinality is unchanged. Its even reciprocal moments of orders \(j<m\) do not change; the change at order \(m\) is the fixed nonzero rational multiple
\[
 q^{-m}(1-b^{-m})\left(\sum_{v\in B}v^{-m}-\sum_{u\in A}u^{-m}\right).
\tag{3}
\]
The negative replacement labels are allowed to have the same absolute value as some untouched positive labels: they remain distinct as signed integers. Reserve these negative signs from all other sign-control packets.

For **odd \(m\ge3\)**, reserve the labels \(qA\cup qB\), initially with the \(qA\) part negative and \(qB\) positive, or the reverse. Swapping those two sign assignments preserves the product magnitude, all even moments, and all lower odd moments exactly, while changing \(H_m\) by
\[
 \pm2q^{-m}\left(\sum_{u\in A}u^{-m}-\sum_{v\in B}v^{-m}\right)\ne0.
\tag{4}
\]
The sign of the fixed coefficient depends only on the baseline convention.

For each of the finitely many \(m\)'s, reserve a separate prime interval of positive fixed length proportion to \(n\) lying below \(n/L_m\), where \(L_m\) is the largest fixed multiplier in that packet. These intervals can be pairwise disjoint and also disjoint from the prime bank for \(H_1\). All packet labels have magnitude at most \(n\), all primes \(q\) exceed every fixed multiplier for large \(n\), and the labels from different prime choices are disjoint: their unique large prime factor distinguishes them. The fixed deleted label \(|c|\) is avoided. Consequently one can start from the complete positive list \(1,\ldots,n\) with \(|c|\) removed and perform all the designated packet changes without accidental equality of signed labels.

## 2. Prescribing the residues

Each packet type has \(\gg_k n/\log n\) prime choices. The individual increments in (3) or (4) modulo \(p\) are nonzero for all sufficiently large \(p\), and take each value at most \(m\) times, since \(q^m\) has at most \(m\) roots in \(\mathbb F_p\). Retain one choice per increment. If the distinct increment set has size \(R\gg_k n/\log n\), the [Dias da Silva–Hamidoune restricted-sum theorem](https://doi.org/10.1112/blms/26.2.140) gives at least \(\min(p,h(R-h)+1)\) sums of \(h\) distinct increments. Taking \(h=\lfloor R/2\rfloor\), this is all \(\mathbb F_p\) since \(p\le n^{2-\epsilon}\). Thus the target for each moment can be attained by a subset of disjoint packets.

First tune all even moments in increasing order using (3). These changes may alter odd moments, which have not yet been prescribed. Next use the [reciprocal prime-bank Fourier lemma](factorial-actual-owner-controlled-local-factorizations.md) on a disjoint prime interval to prescribe \(H_1\bmod p^D\) by independent sign flips. The lemma applies since \(\log(p^D)=O_{D}(\log n)\), far below its stretched-exponential modulus budget. These flips preserve every even moment. Finally tune the odd moments \(3,5,\ldots\) in increasing order using (4); these preserve \(H_1\) as an exact rational number as well as all preceding moments. This proves (1). Product signs from any of these operations merely determine \(\sigma\), and do not affect \(F\) or the normalized constant term.

## 3. Exact local factorization at the genuine square

Suppose \(p^e\parallel F+s\), \(e\ge2\). Prescribe \(H_1\equiv p\pmod{p^2}\), \(H_j\equiv0\pmod p\) for \(2\le j<k\), and \(H_k\equiv1\pmod p\). Expanding \(P(X)/(\sigma F)=\prod_i(1-X/a_i)\) and applying Newton's identities (all orders through \(k\) are prime to \(p\)) shows that the polynomial \(f(X)/\sigma\) has constant coefficient of valuation \(e\), linear coefficient of valuation 1, coefficients at orders \(2,\ldots,k-1\) divisible by \(p\), and coefficient at order \(k\) a unit. All remaining coefficients are integral. Its Newton polygon at zero has vertices
\[
 (0,e),\ (1,1),\ (k,0).
\]
Indeed the segment from \((1,1)\) through \((k,0)\) lies strictly below ordinate 1 at intervening indices, and the remaining coefficients lie at or above the horizontal ray. Root-zero Hensel splitting isolates a monic degree-\(k\) factor; the complementary factor has unit value on every nonunit root. There is one root of valuation \(e-1\) and \(k-1\) of valuation \(1/(k-1)\). The former factor is linear and the latter is irreducible over \(\mathbb Q_p\) by the denominator of its slope, totally ramified of degree \(k-1\) and tame since \(p>k\).

Write \(A_j\) for coefficients of \(f/\sigma\). At its linear root \(\alpha\) of valuation \(e-1\), \(v_p(f'(\alpha))=1\) because \(A_1\) is the unique lowest-valuation derivative term. At each root of valuation \(1/(k-1)\), the equation implies
\[
 A_k\alpha^{k-1}=-A_1+\text{terms of valuation }>1:
\]
the constant divided by \(\alpha\), the intervening terms, and all later unit coefficients contribute strictly more than 1. Hence \(f'(\alpha)/\sigma=(1-k)A_1+\text{terms of valuation }>1\), so again \(v_p(f'(\alpha))=1\). The complementary unit factor does not affect the derivative valuations. The discriminant exponent of the isolated order is therefore \(k\), while the maximal product of its local field orders has tame discriminant exponent \(k-2\). The index is exactly \(p\).

Finally the normalized prime-ideal valuations of \(\alpha\) in the two fields are respectively \(e-1\) and \((k-1)/(k-1)=1\). Both residue degrees are one. At exact depth two the actual local norm valuation is thereby realized as two distinct simple ideal factors even when a chosen component has any fixed ramification degree \(k-1\ge2\).

This supplements the quadratic and cubic redistribution results in the preceding note. It prescribes higher moments only modulo \(p\), not arbitrary higher digits, and makes no simultaneous claim for multiple primes' higher moments. It changes the auxiliary algebraic model, not the actual shifted factorial or its integer prime-square valuation.
