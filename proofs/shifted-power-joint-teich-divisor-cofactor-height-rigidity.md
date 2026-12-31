# Joint Teichmüller depth of actual shifted-power divisors is bounded by both divisor and cofactor height

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.*

An unconditional actual-size restriction on the p-adic logarithmic coefficients in [anchor period covers](anchor-all-order-mixed-difference-supported-layer-extension.md) and [their Hankel source spectrum](anchor-logarithmic-hankel-smith-source-spectrum.md). It applies to arbitrary actual divisors (ordinary, native, composite and all depths), at any fixed finite collection of auxiliary primes simultaneously. No all-good, fixed-depth, ERH, or abc assumption enters. The proof does not assert the absence of arbitrary high square owners.

## 1. Main theorem: joint divisor/cofactor Teichmüller height

Fix an integer a≥2, nonzero integer c, and a finite nonempty set S of odd primes not dividing a. For sufficiently large n write F_n=a^n+c>0. For any positive actual divisor D>1 of F_n that is coprime to every p∈S, put Q=F_n/D, and
\[
 k_p(D)=v_p(D^{p-1}-1),\qquad
 K_S(D)=\sum_{p\in S} k_p(D)\log p.
\]
The p-adic valuation v_p is normalized by v_p(p)=1; the displayed logarithms of positive reals are natural. Since D>1, all k_p are finite; by Fermat they are at least one. The conclusion is
\[
 \boxed{K_S(D)\le\min(\log D,\log Q)+o(n)}
\tag{1}
\]
as n tends to infinity, uniformly over all these actual divisors. The o(n) depends only on a,c,S. No coprimality of Q with S is needed. The same statement holds for any fixed nonempty subset of S, uniformly over the finitely many subsets.

In particular, at any fixed positive odd shifted-dyadic anchor A and progression R(t)=(2^{r+Lt}+c)/A from the preceding anchor theorem, one may use any finite set S of odd primes dividing A: R(t) is coprime to them. For D>1 dividing this actual quotient, Q'=R(t)/D, applying (1) to n=r+Lt and full cofactor AQ' gives
\[
 K_S(D)\le\min(\log D,\log Q')+o(t)
\tag{2}
\]
because A is fixed. This is a bound on the joint coefficient valuation of the principal-unit logarithms log_p(D^{p-1}) at actual factorization sources: for odd p their valuations are exactly k_p(D).

### The classical arithmetic input and normalization

Use the S-adic Subspace Theorem of Schlickewei, *Die p-adische Verallgemeinerung des Satzes von Thue-Siegel-Roth-Schmidt*, J. reine angew. Math. 288 (1976), 86–105; also *On products of special linear forms with algebraic coefficients*, Acta Arith. 31 (1976), 389–398. The rational-integer formulation used here is precisely Theorem 2.3 in Yuri Bilu's Bourbaki exposition, [The many faces of the subspace theorem](https://www.numdam.org/item/AST_2008__317__1_0.pdf), Astérisque 317 (2008), p. 4. For a fixed finite set of rational places including infinity, and at each place m linearly independent linear forms in m variables with algebraic coefficients (in a fixed embedding into the respective local algebraic closure), all integer vectors x satisfying
\[
 \prod_{v}\prod_{i=1}^{m}|L_{i,v}(x)|_v<\|x\|_\infty^{-\epsilon}
\]
for fixed ε>0 lie in finitely many proper rational linear subspaces. The finite absolute values are normalized by |p|_p=p^{-1}, and the norm is the usual maximum norm. We always have a final integer coordinate 1, so the projective height also equals that maximum. The equivalent normalized form divides the product by the m-th power of this height and uses exponent -m-ε. All forms displayed below are fixed after passing to one of finitely many Teichmüller root choices; they are independent at every place, with triangular coefficient matrix and unit determinant. No approximation theorem with moving algebraic linear forms is invoked.

### Proof of the divisor side

For p∈S let ζ_p be the Teichmüller root in μ_{p-1}⊂Q_p with the residue of D. It is algebraic over Q, and the other (p−1)-st roots have distinct residues. Hensel factorization gives exactly
\[
 v_p(D-\zeta_p)=k_p(D).
\tag{3}
\]
There are only finitely many possible joint tuples (ζ_p). For any fixed tuple, apply the stated Subspace Theorem in dimension two to x=(D,1), with coordinate forms at infinity and D−ζ_p·1, 1 at p∈S. The unnormalized product of all form values is exactly D exp(-K_S(D)). Therefore for every ε>0, the integers D>1 for which
\[
 K_S(D)>(1+\epsilon)\log D
\]
lie in finitely many proper rational lines. Each such line contains at most one point (D,1), so the exceptions are finite after taking the finite union of root tuples.

As D ranges through actual divisors of F_n, we have log D≤n log a+O_c(1). The preceding conclusion and the finiteness of bounded D therefore give, uniformly,
\[
 K_S(D)\le\log D+o(n).
\tag{4}
\]
Explicitly, given any δ>0 choose ε<δ/(2 log a); the finitely many exceptional integers D have bounded K_S(D), so cannot violate an additive δn bound for sufficiently large n.

### Proof of the cofactor side

Suppose on the contrary that some fixed ε>0 admits a sequence of actual divisors at n tending to infinity with
\[
 K_S(D)\ge\log Q+\epsilon n.
\tag{5}
\]
By (4), log D≥log Q+εn−o(n), so from log F_n=log D+log Q=n log a+O_c(1) it follows that Q/a^n tends to zero exponentially. Pass to a fixed tuple of the roots ζ_p.

Put X=a^n and use x=(X,Q,1). The finite set of places is infinity, all primes dividing a, and S (these last are disjoint from the primes of a). At infinity and primes dividing a take coordinate forms. At p∈S use
\[
 X-\zeta_p Q+c\cdot1,\quad Q,\quad 1 .
\]
The first form equals Q(D−ζ_p), since X+c=DQ. Thus its p-adic absolute value is p^{-k_p(D)}|Q|_p≤p^{-k_p(D)}. The product of X's absolute values at infinity and primes dividing a is 1; all finite absolute values of the integer Q are at most 1. The entire unnormalized product is therefore at most
\[
 Q\exp(-K_S(D))\le\exp(-\epsilon n).
\]
The maximum norm is X for large n, because Q=o(X). This gives the required negative power of that norm, so the Subspace Theorem forces a proper rational linear relation uX+vQ+w=0 along an infinite subsequence. Divide by X and let n tend to infinity: u=0. The remaining nontrivial relation forces Q to be one fixed positive integer.

Now apply the same theorem in dimension two to (X,1), using coordinate forms at infinity and primes of a and the fixed forms X−(ζ_p Q−c)·1, 1 at p∈S. The product is at most exp(-K_S(D)), which is at most exp(-εn) by (5). Again this implies finitely many proper rational lines, contradicting the unbounded X with last coordinate 1. The local linear form is never zero: it equals Q(D−ζ_p), with integer D>1 and a root of unity ζ_p.

Thus (5) is impossible for every fixed ε>0, equivalently K_S(D)≤log Q+o(n) uniformly. Combine with (4) to prove (1).

## 2. Effective cofactor-sensitive bound at sublinear precision

For a fixed p∈S we also have the effective, differently normalized bound
\[
 \boxed{ k_p(D)\log p\ll_{a,c,p}
 (1+\log Q)\log\left(2+\frac{n}{1+\log Q}\right).}
\tag{6}
\]
Summing gives the same inequality for K_S(D) with a constant depending on a,c,S.

Here is the precise classical input. Kunrui Yu, [Linear forms in p-adic logarithms II](https://www.numdam.org/article/CM_1990__74_1_15_0.pdf), Compositio Math. 74 (1990), 15–113, §0.1, pp. 15–16, gives the p-adic version of Baker's Sharpening II. The printed formulas were checked directly. For two nonzero algebraic numbers α_1,α_2 generating a field of degree d, nonzero integer exponents b_1,b_2 with nonvanishing α_1^{b_1}α_2^{b_2}−1, height parameters h_1≤h_2 with h_i≥max(h(α_i),|log α_i|/(2πd),log p), and ord_p b_2=min(ord_p b_1,ord_p b_2), his formula implies for 0<η≤1
\[
 \Xi<\max\left(\Phi\log(\eta^{-1}\Phi |b_2|/h_2),\ \eta B/|b_2|\right),
\]
where Ξ is the prime-ideal valuation, B=max |b_i|, and with p,d,h_1 fixed the stated Φ is a constant times h_2 (the last logarithmic factor uses h'=max(h_1,1) under the displayed exponent condition). No multiplicative independence of the two algebraic numbers is required by this introductory corollary.

Apply this to α_1=a, α_2=ζ_p Q−c, b_1=n, b_2=−1. The latter algebraic number is a p-adic unit because X−α_2=Q(D−ζ_p) has positive valuation and X=a^n is a unit; thus α_2≠0. The expression X/α_2−1 is nonzero and has valuation at least k_p(D). The field is a subfield of the fixed cyclotomic field Q(μ_{p-1}) with a p-adic embedding in Q_p, so its degree is bounded in terms of p and the local ramification index is 1. The prime-ideal valuation equals v_p in this embedding.

Take h_1 a fixed sufficiently large constant and h_2=C_{a,c,p}(1+log Q) large enough that h_2≥h_1. This bounds the absolute logarithmic height by standard height inequalities. It also bounds the required complex logarithm: the finitely many ζ_p have modulus one, and for Q>2|c| one has Q/2≤|ζ_p Q−c|≤Q+|c|; the finitely many remaining Q giving nonzero α_2 are covered by increasing the constant. The exponent with larger height has b_2=−1, satisfying the required valuation condition. Thus Φ≤C h_2 with uniform C despite varying α_2 and its possible subfield, because p and the degree range are fixed.

Choose η=min(1,h_2/B) where B=n. The second term of Yu's maximum is at most h_2; the first is O(h_2 log(2+B/h_2)), after increasing the fixed constant if necessary. Multiplying by the fixed log p gives (6). For example polynomial-size cofactors Q≤n^C give k_p(D)=O((log n)^2), and bounded cofactors give O(log n). Unlike (1), which uses an ineffective asymptotic coefficient one, this is effective and controls sublinear depths.

## 3. Elementary exact 2-adic counterpart for dyadic rows

For a=2, any fixed nonzero odd signed c, and an actual odd divisor D>1 of F_n=2^n+c>0, write k=v_2(D²−1) and Q=F_n/D. For all large n, except the whole-row divisor D=F_n when c=±1,
\[
 \boxed{\displaystyle k-1\le
 \min(\log_2(D+1),\log_2(Q+|c|)).}
\tag{7}
\]
For an odd integer D, one of D−1,D+1 has valuation 1, and the other has valuation k−1≥2. Therefore D≡σ mod 2^{k-1} for some σ=±1. Since D>1 and D≤2^n+c<2^{n+1}−1 for all sufficiently large n, it is impossible that k−1≥n+1: no such integer lies strictly between 1 and 2^{n+1}−1 congruent to ±1 mod 2^{n+1}. Hence k−1≤n and σQ≡DQ=2^n+c≡c mod 2^{k-1}. If Q=σc then |c| divides 2^n, forcing |c|=1 (c is odd) and Q=1, the excluded whole-row case. Otherwise the nonzero Q−σc has absolute value at least 2^{k-1} and at most Q+|c|. Likewise 2^{k-1}≤|D−σ|≤D+1 since D>1. This proves (7), with base-two logarithms as indicated. No approximation theorem is used.

## 4. Actual source-mass consequences

In a fixed anchor quotient R(t) coprime to p (or a direct row coprime to p), factor R into its actual prime-power factors q^b. At a precision k(t) call a factor inactive if v_p(log_p(q^{b(p−1)}))≥k(t), i.e. q^b is a Teichmüller residue mod p^{k(t)}. The product B of all such factors remains a Teichmüller residue at that precision. Put A_active=R/B. If B>1, (2) applied to B gives
\[
 \log A_{\rm active}\ge k(t)\log p-o(t),\quad
 \log B\ge k(t)\log p-o(t).
\]
If B=1 all mass is active. Each individual inactive prime-power factor likewise has log height at least k(t)log p−o(t), with uniform error. Consequently at positive linear precision k(t)log p∼δ log R(t), 0<δ<1, at most a bounded number of prime-power factors can be inactive, and the active product has at least δ−o(1) of the row's logarithmic mass. More strongly at k(t)log p>(1/2+ε) log R(t), for every fixed ε>0 and all sufficiently late t, no factor can be inactive at all: a nontrivial B and its active cofactor cannot both have that minimum mass. A factor D with log(R/D)=o(t) has k_p(D)=o(t) at every fixed auxiliary p, and (6) gives the much smaller polylogarithmic coefficient bound when its actual cofactor is polynomial-sized.

The same reasoning works jointly over S: if a nontrivial divisor D is a Teichmüller residue at respective precisions k_p(t) simultaneously, then its log height and its actual cofactor's log height are both at least Σ_p k_p(t)log p−o(t). In particular the summed precision cannot exceed (1/2+o(1))log R(t). For a fixed factor D the total joint coefficient depth is bounded by the smaller of its actual logarithmic height and its cofactor's, not separately by that size at each prime.

These restrictions link actual factor sizes to whether the factor can remain invisible at a positive linear p-adic precision. They do not prohibit large factors with shallow coefficients, which can still carry the unrestricted native or ordinary source burdens. Thus neither the separate all-good exclusion nor fixed-shift squarefree infinitude is proved here.