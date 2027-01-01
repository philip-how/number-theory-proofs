# Local full relative power-class rank for actual factorial labels

1 January 2027. This strengthens the published factorial-local-power-class-separation theorem by replacing its hypothesis/conclusion on SIMULTANEOUS powers of the base and shifted products with independence of the RELATIVE rational power classes themselves. The exact shared k-power-free kernel removes an apparent denominator obstruction. It applies to actual arbitrary cofactor profiles and any fixed prime-height/depth distribution; no generic owner exclusion.

Fix k≥2. Let X→∞, select m labels (n_i,c_i=a_i/b_i) with X≤n_i≤X+H, integer H≥0, a_i≠0 integer, b_i positive integer (reduced if desired). Require the normalized shifts c_i/n_i! pairwise distinct (exclude proportional labels, which necessarily have identical relative rationals). Define
\[
 F_i=b_i n_i!,\quad S_i=b_i n_i!+a_i>0,\quad W_i=S_i/F_i=1+c_i/n_i!.
\]
Put A=X!, D_i=b_i n_i!/A (integer), and B=((X+H)!/X!)\,\operatorname{lcm}_i b_i, so D_i|B. Set Z_0=max(1,max_i |a_i/D_i|). The following two conditions suffice:
1. there exists a rational prime \(\ell\in((X+H)/2,X]\) with \(\ell\nmid\prod_i a_i b_i\);
2. \(m(\log(2B)+\log(2Z_0))=o(\log A)\).

**Theorem.** Under these conditions, the relative classes \([W_i]\in\mathbb Q_{>0}^{\times}/(\mathbb Q_{>0}^{\times})^k\) have no nontrivial relation in \((\mathbb Z/k)^m\): for every vector of exponents \(e_i\in\{0,\dots,k-1\}\) not all zero,
\[
                         \prod_i W_i^{e_i}
\]
is not a rational kth power. This is full local relative-class rank, not merely that the kernels of the separate base and shifted class maps intersect trivially.

Convenient ranges: fixed finite integer/rational shifts and m(H+1)=o(X) suffice, provided labels normalized distinct. For arbitrary integer shifts |a_i|≤X^δ with fixed δ<1, same window condition suffices (the top prime is larger than each shift). Independently varying rational polynomial-height labels max(|a_i|,b_i)≤X^δ, δ<1, satisfy the conditions whenever m(H+m+1)=o(X); for denominators from a fixed palette, m(H+1)=o(X) suffices. For larger integer shifts |a_i|≤exp(X^β), β<1, sufficient m(H+1)=o(X) and m X^β=o(X), the latter guarantees a top prime avoiding all shifts by logmass. For independently varying rational heights ≤exp(X^β), sufficient m(H+1)=o(X) and m² X^β=o(X), allowing the growing common denominator. These are sufficient not sharp.

## 1. The key shared kernel, rather than assuming both products are powers

Suppose for contradiction a relation holds and omit zero e_i, retaining m as an upper bound on number of active labels. Write M=Σe_i, so 1≤M≤(k−1)m. Put
\[
 B_{\rm prod}=\prod F_i^{e_i}=A^M C,\quad C=\prod D_i^{e_i},\qquad
 S_{\rm prod}=\prod S_i^{e_i}.
\]
Our top prime has valuation exactly1 in every F_i, because \(\ell^2>X+H\), n_i≤X+H<2ℓ and ℓ avoids b_i. It has valuation zero in every S_i because ℓ∤a_i. The rational-power relation therefore gives −M≡0 modk, so M=k t for a positive integer t. (The existence condition also implies X+H<2X, hence ℓ²>X+H for large X.)

The two integer products now share the same k-power-free kernel, since their ratio is a rational kth power. Let D be the k-power-free kernel of C. Because A^{kt} already kth power, this is precisely the kernel of the base product. Set \(C_0=(C/D)^{1/k}\in\mathbb Z_{>0}\). Thus
\[
 B_{\rm prod}=D(A^t C_0)^k,\qquad S_{\rm prod}=D Q^k
\]
for positive integer Q. Crucially we do NOT require C or the shifted product itself to be a kth power. The common kernel cancels exactly, yielding
\[
 Q=A^t C_0 G(1/A),\qquad
 G(Z)=\prod_i(1+z_i Z)^{e_i/k},\quad z_i=a_i/D_i.
\]
The branches expand at Z=0 with G(0)=1 and are positive at 1/A because S_i>0 and |z_i|/A=o(1).

## 2. Exact Taylor nonpolynomial gap

This is the same elementary Taylor mechanism as the published local-power-class theorem, now applied to the shared-kernel square root Q. For completeness, the z_i are nonzero pairwise distinct precisely by the assumed distinct normalized shifts, since z_i/A=c_i/n_i!. Hence \(G(Z)^k=\prod(1+z_i Z)^{e_i}\) is of degree M and is NOT a kth power polynomial (each distinct root has multiplicity e_i between1 and k−1). Writing \(G=\sum_{j\ge0} c_j Z^j\) and \(P=\sum_{j=0}^t c_j Z^j\), its first nonzero coefficient beyond t occurs at some t+1≤j_0≤M. Otherwise \(G^k-P^k\) would be a polynomial degree≤M vanishing to order>M, hence identically zero, contradiction.

For each binomial coefficient of exponent e_i/k, its denominator divides k^{2j}: at primes not dividing k the exponent is p-adic integral and binom(e_i/k,j) integral; at primes dividing k the numerator expression over j! gives denominator valuation ≤j v_p(k)+v_p(j!)≤2j v_p(k). As each D_i divides B, we obtain \(\operatorname{den}(c_j)\mid(k²B)^j\). Consequently a nonzero c_j has absolute value≥(k²B)^(-j).

On |Z|=1/(2Z_0), each factor has modulus≤(3/2)^{e_i/k}, so |G|≤2^M and Cauchy's coefficient bound gives |c_j|≤2^M(2Z_0)^j. By condition 2, A>4Z_0 eventually. At Z=1/A, the sum of Taylor terms beyond j_0 has absolute value≤2^{M+1}(2Z_0)^{j_0+1} A^{−j_0−1}. Dividing by the nonzero leading term |c_{j_0}|A^(-j_0) gives ratio at most
\[
 2^{M+1}(2Z_0)^{M+1}(k²B)^M/A=o(1)
\]
by condition 2 and fixed k. Thus the tail beyond degree t is genuinely nonzero at 1/A, not merely a formal nonzero series. Its absolute value is ≤2^{M+1}(2Z_0)^{t+1}/A^{t+1}.

Set \(Q_0=A^t C_0 P(1/A)\), rational with denominator dividing (k²B)^t because A^{t-j} and C_0 are integers for j≤t. Since C_0≤C^{1/k}≤B^t, the actual nonzero gap obeys
\[
 0<|Q-Q_0|\le C_0 2^{M+1}(2Z_0)^{t+1}/A.
\]
Multiplying by (k²B)^t produces log upper bound
\[
 \le 2t\log B+O_k(M\log(2Z_0)+M)-\log A<0
\]
eventually, again by condition 2. But an integer Q and rational Q_0, if distinct, differ by at least 1/den(Q_0)≥(k²B)^(-t), contradiction. This proves full relative independence.

## 3. Actual cofactor interpretation and scope

For prime k, the map from F_k^m to rational valuation classes taking the i-th basis vector to [S_i/F_i] therefore has rank exactly m. In a profile where every repeated prime of S_i carries exponent divisible by k (e.g. exact singleton square p_i² for k=2), the relative class can be read as the class of its actual simple-factor product divided by the normalized base. If c fixed integer and b=1, relative class is the twisted squareclass of n_i!(n_i!+c_i) when k=2. Thus all such actual relative fields in the short window have independent quadratic classes and compositum of degree 2^m, far stronger than pairwise distinctness. For odd prime k the independent relative rational classes likewise give full multiradical degree k^m over Q(ζ_k) by Kummer theory: independence descends unchanged into that prime-to-k cyclotomic extension by norm.

Unlike the prior published local theorem, this excludes relative relations even when neither product is separately a kth power. It does not assert independence of the untwisted S_i classes alone: the changing actual factorial base contributes its own valuation rank. Nor does it force any individual S_i squarefree, prove fixed-shift recurrence, or exclude the unrestricted singleton p_i².
