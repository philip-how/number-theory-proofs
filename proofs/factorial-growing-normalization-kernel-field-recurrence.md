# Growing-normalization higher-kernel recurrence and exact field-degree bound

31 December 2026. AI-assisted partial theorem, independently checked. This is an unconditional extension of the existing factorial-higher-kernel-recurrence-gaps.md argument to rational normalized factorials and growing shifts. It bounds repeated canonical k-power classes, not arbitrary prime-square owners. No claim of fixed-shift closure.

## 1. Local depth and denominator bookkeeping

Fix k≥3, X→∞, n≤m in [X,2X], integer nonzero shifts c_i,c_j with |c_i|,|c_j|≤Z, and log Z=o(X log X). Write F_i=n!/|c_i|, F_j=m!/|c_j|, s_i=sgn(c_i), s_j=sgn(c_j). All F+s are positive for large X. Suppose their canonical positive integer k-power-free kernels coincide:
F_i+s_i=D y_i^k, F_j+s_j=D y_j^k, y_i,y_j positive rational. For a positive rational v, the representative D=∏_p p^{v_p(v) mod k} uses residues 0,...,k−1, even for negative valuations.

For each prime put ℓ_p=v_p(n!), e_p=max(v_p(c_i),v_p(c_j)). Let C0=∑e_p log p=log lcm(|c_i|,|c_j|)≤2log Z. If e_p<ℓ_p, both normalized factorials are divisible by p in Z_p; thus D,y_i,y_j are units there, and with matching signs their kth power difference has valuation at least ℓ_p−e_p. Opposite signs for odd k are handled by replacing y_j by −y_j in the kth power difference. For even k opposite signs, choose any good prime p≡3 mod4; the ratio of the two normalized equations gives a unit even power congruent to −1 mod p, impossible. Such a good prime exists since the weighted full factorial mass at p≡3 mod4 is (1/2+o(1))log n!, whereas all excluded primes together cost ≤C0=o(log n!).

For d|k and p∤k with gcd(k,p−1)|d, the full unit root-lifting argument in the prior note gives v_p(y_j^d∓y_i^d)≥ℓ_p−e_p at good primes. Let L=lcm(den y_i,den y_j). A slight refinement avoids double-charging the normalization:
v_p(den y_i)=ceil((v_p(c_i)−v_p(n!))_+/k) if that excess is positive, and is zero otherwise. Indeed v_p(F_i+s_i) equals v_p(F_i)<0 in the negative-valuation case, and is nonnegative otherwise. Thus v_p(L)≤(e_p−ℓ_p)_+ for all p, including p>n (ℓ_p=0).

The integer L^d(y_j^d∓y_i^d) is nonzero unless the signs and normalized factorials are identical; the odd opposite-sign case has a strictly positive sum. At good primes L is a unit. Its absolute value is at most 2L^d ((m!+1)/D)^{d/k}. Let W be the full factorial log mass over the selected good-root prime classes, before excluding bad primes. The local loss from excluded/attenuated primes is ≤∑_{p in selected classes} min(e_p,ℓ_p)log p. Therefore, using for d≥1
d log L+∑_{selected p}min(e_p,ℓ_p)log p
≤∑_p[d(e_p−ℓ_p)_++min(e_p,ℓ_p)]log p≤d C0,
we obtain the uniform inequality
log m!−log D ≥ (k/d) W−k C0−O_k(1).
This stronger explicit error is ≤2k log Z+O_k(1); no denominator and local-valuation loss is double counted.

For k=4,8 take d=2 and selected primes p=2 or p≡3 mod4. At a good 2, rational odd units satisfy v_2(y_j²+y_i²)=v_2(y_j⁴+y_i⁴)=1 (unit squares ≡1 mod8); factoring the fourth or eighth power difference loses at most two extra powers of 2. At a bad 2 charge all ℓ_2 to e_2. The same displayed inequality holds with O_k(1). The earlier signed valuation identity gives W=(1/2)log n!+(1/2)(log 2−Cχ)n+o(n), Cχ<0 the explicit character-mass constant from that note.

## 2. Consequences

For noncritical k=3,6,12, the same prior choices d=1 (odd) or d=2 (even) give coefficient 3/2−o(1) times log n!, since log Z=o(Xlog X); therefore any two distinct normalized values with common D force m/n≥3/2−o(1). There are at most two distinct normalized values in a dyad. For each k≥5 except 6,8,12, the coefficient from the earlier note exceeds 2 and hence no repeat among distinct normalized values in a dyad. For k=8, if log Z=o(X), the refined inequality implies log m!−log(2n)!≥log D−2Cχ n−16log Z+o(n)>0, impossible in [X,2X]. For k=4, if log Z=o(X), it gives log m!−log n!≥log D+(log2−Cχ)n−8log Z+o(n), so the successive distinct normalized values have index gap ≳_k X/log X and number O(log X).

All these comparisons are between distinct normalized values, or distinct signs (odd k opposite signs use a sum). Identical normalized labels have necessarily the same sign, and for fixed F=n!/|c| and sign, c is uniquely determined by n. If n<m share F then m!/n!=|c_j|/|c_i|≤Z, so m−n≤log Z/log X. Hence each repeated normalized value contributes ≤1+log Z/log X original labels. Count for each fixed D is O_k(1+log Z/log X) for k≠4 (k≥3), and O_k((1+log Z/log X)log X) for k=4. The log Z=o(X) restriction is required only at k=4,8; others permit log Z=o(Xlog X). The explicit critical estimates also permit log Z≤η X for small positive constant η: any η<(log2−Cχ)/8 for k4 and η<−Cχ/8 for k8. For the noncritical cases small constant multiples of XlogX are permissible by retaining the strict margins above 2 (unique) or sqrt2 (at most two).

Optional rational transfer determinant: if F_j/F_i=u/v in lowest terms, the identity D(v y_j^k−u y_i^k)=v s_j−u s_i is rational; multiply by L^k before taking integer divisibility by D. The right side is nonzero for distinct normalized values/signs, so log D≤log m!−log n!+O_k(log Z). Do not omit denominator clearing when shifts grow.

## 3. Exact degree bound for positive real radical fields

Let K⊂C be a number field. Define G to be the subgroup of Q_{>0}^×/Q_{>0}^{×k} whose positive real kth root lies in K. Let F=Q(ζ_k), E=K∩F and L'=KF. The image of G in F^×/F^{×k} has cardinality dividing [L':F]=[K:E] by Kummer theory: for any finite subgroup of the image its root extension is in L', with degree the subgroup size. This also proves finiteness of the image. The degree identity follows because L'/K is Galois (F/Q is Galois) and restriction to F identifies Gal(L'/K) with Gal(F/E).

If a positive rational class lies in the kernel, its positive real root r is in F (all kth roots differ by μ_k⊂F) and thus in E. The field Q(r) is an abelian Galois subfield of F and totally real. Its conjugates are real roots of x^k−a, hence degree ≤1 for odd k and ≤2 for even k. Odd kernel is trivial; even case r²∈Q, so the kernel injects into the positive quadratic squareclasses b with √b∈E by identifying a=b^{k/2} modulo Q^{×k}. Conversely this identification works for every such b. A finite subgroup of these quadratic classes gives a multiquadratic field in E, of degree equal to its size. Hence the kernel size divides [E:Q] (and is finite), and |G| divides [K:Q]. In particular there are at most [K:Q] possible canonical positive integer k-power-free kernels D for labels whose positive normalized radical (F_i+s_i)^{1/k} belongs to K; multiplying by rational y_i does not affect membership.

Thus for arbitrary fields of degree ≤D0, the number of labels in one dyad whose positive normalized radical lies in K has the counts in §2 multiplied by at most D0. Constants are uniform in K, with no discriminant/height assumptions. This is simpler and sharper than the crude D0*k^{φ(k)} cocycle bound or previous interpolation.

## 4. Immediate k=2 containing-field improvement from earlier Gram theorem
The prior repository proof `shifted-factorial-full-height-kernel-fibres.md`, section Uniform moving-shift version, already bounds each signed class S=sf(c D_int) for the actual integer equation n!+c=D_int y² by O((1+log(2Z)/log X)log² X) labels uniformly for Z≤exp(δ0 X), some absolute δ0>0. The positive normalized rational squareclass D' of n!/|c|+sgn(c) equals |S|: indeed 1+n!/c=sgn(c)(n!/|c|+sgn(c)), while clearing c gives the signed class cD_int. Thus at most two signed classes S per positive D'. Combining §3 with that existing result immediately gives O_{D0}((1+log(2Z)/log X)log² X) labels in any degree-≤D0 field for k=2, under the stated Z range; this improves the direct divided-difference field bound's log³ by using the prior Gram theorem. This is a synthesis, not a new proof of the Gram estimate.