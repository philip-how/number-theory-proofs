# Actual factorial owner: independent negative-centered fields and exact selective p-primary units

1 January 2027. Uses the centered-power norm−1 full fundamental-unit theorem (8124-byte note) to mark canonical actual units; the local identities themselves use only the explicit algebraic units, so do not depend on the regulator proof. Gives exact selective local-depth cancellation across a growing independent multiquadratic bank. It expressly does NOT make these units primary at all places over p, or eliminate arbitrary actual square owners.

Let \(F=n!/c_0\) for fixed positive integer c0 and sufficiently large n, so F divisible4. Suppose actual exterior prime p>n has \(h=v_p(F-s)\ge1\), s∈{±1}. Put \(\eta=1+\sqrt2\) (norm −1), fixed quadratic field K*=Q√2. For \(i=1,\ldots,M\), let \(m_i=2^i\), \(A_i=F^{m_i}\), \(A_i²+1=D_i z_i²\) squarefree \(D_i>1\), \(K_i=\mathbb Q(\sqrt{D_i})\), \(\eta_i=A_i+\sqrt{A_i²+1}\) (norm −1 fundamental by the centered-power proof). For every finite M the fields \(K_*,K_1,\ldots,K_M\) are independent, compositum degree \(2^{M+1}\). At p all are unramified and each has the same local split/inert character as K*.

Choose aligned p-adic embeddings into the common unramified local field \(k_p=\mathbb Q_p(\sqrt2)\), picking one square root of2 and the branches \(\sqrt{A_i²+1}\equiv\sqrt2\bmod p\). For any fixed M (or growing \(M\le c(\log p)^{1/3}\) with sufficiently small absolute c, and p large), there is an explicit nontrivial global unit \(\mathcal U_M\) in the compositum with
\[
 v_p(\mathcal U_M-1)=v_p(\log\mathcal U_M)=Mh
\]
at every aligned place (including the simultaneous conjugate alignment). If \(h\ge2\) and \(v_p(\log\eta)=1\), the fixed Pell-ordinary condition at p, then at EVERY misaligned place the p-adic logarithm of this unit has valuation exactly1. This gives exact arbitrarily deep diagonal primary behavior, while all other logarithmic components remain minimal, rather than incorrectly inferring global primary behavior from one completion.

## 1. Independent quadratic fields and local branches

The odd integers \(F^{2^{i+1}}+1\) are pairwise coprime: if i<j, at any common prime their base powers give both \(F^{2^{i+1}}\equiv-1\) and \(F^{2^{j+1}}\equiv1\), impossible for an odd prime. Each lies strictly between \(A_i²\) and \((A_i+1)²\), so each D_i>1. Their disjoint nonempty odd prime supports give independent quadratic squareclasses, independent also from 2. The degree assertion follows. At p, since \(F\equiv s\), every \(A_i\equiv1\) and \(A_i²+1\equiv2\), so p∤D_i z_i and K_i has same local character as K*. Thus all compositum completions at p are unramified of degree ≤2 and each choice of signs of the square roots gives an embedding into k_p. The aligned ones are those with all \(\sqrt{A_i²+1}\) reducing to the same square root of2 as the chosen branch of η. There are the two simultaneously conjugate aligned embeddings (one place if common type inert, two if split). This description does not presume any p-primary property at the other places.

At a single actual F+s or F−s contact the NEGATIVE-centered field with A=F itself also has local unit \(\eta_F=F+\sqrt{F²+1}\) and aligned \(\eta^s=s+\sqrt2\) (since η^-1=−1+√2). The direct relation
\[
 \eta_F/\eta^s =1+(F-s)/\sqrt2+O((F-s)^2)
\]
follows by expanding √(F²+1) at s, or rationalizing its difference from √2. The first coefficient is a p-unit, so \(v_p(\log\eta_F-s\log\eta)=h\) exactly; this comparison is a simpler M=1 signed version. If \(v_p(\log\eta)=w\ne h\), its fundamental-unit logarithm has valuation min(w,h), with no prediction in the equality/cancellation case.

## 2. Analytic coefficients and exact interpolation

Set \(x=\log_p(sF)\), of exact valuation h, and since the m_i are even, \(A_i=e^{m_i x}\) in the aligned local analytic branches. Define the formal analytic series
\[
 L(Y)=\log\frac{e^Y+\sqrt{e^{2Y}+1}}{1+\sqrt2}=\sum_{k\ge1}c_kY^k.
\]
The branch and logarithm are well-defined for p-adic Y of valuation ≥1, by formal power series convergent there (p odd). Then \(\log(\eta_i/\eta)=L(m_i x)\). Its derivative is \(f(Y)=(1+e^{-2Y})^{-1/2}\). All coefficients c_k are nonzero, with explicitly dyadic normalized derivatives. Indeed, using the binomial expansion at e^{-2Y}-1 and the exponential generating series of Stirling numbers of the second kind S(j,k),
\[
 2^j\sqrt2\, f^{(j)}(0)
 =(-1)^j\sum_{k=0}^j(-1)^k(2k-1)!!\,S(j,k)\,4^{j-k}.
\]
Here the k=0 term follows the usual conventions S(0,0)=1 and (-1)!!=1. The k=j term is odd (and equals ±(2j−1)!! with sign cancellation), all earlier terms divisible by4. Thus the right side is a nonzero odd integer B_j. Consequently
\[
 c_k=B_{k-1}/(2^{k-1}\sqrt2\,k!), \qquad
 v_p(c_k)\ge -v_p(k!)\ge-k/(p-1)
\]
at all k, with c_k a p-unit when p>k and p∤B_{k-1}. For clarity, the derivative identity comes from
\((1+e^{-2Y})^{-1/2}=2^{-1/2}\sum_{k\ge0}(-1)^k(2k-1)!!(e^{-2Y}-1)^k/(4^k k!)\);
taking derivative order j at0 yields \((-2)^j k! S(j,k)\) for the kth power. This also bounds \(|B_j|\le \exp(O(j\log(2j)))\), since S(j,k)≤k^j, double factorial≤(2j)^j, and the sum has j+1 terms.

Choose W a positive common multiple of the absolute integers
\[
 b_i=m_i\prod_{j\ne i}(m_i-m_j),\qquad
 w_i=W/b_i\in\mathbb Z
\]
(e.g. W=∏|b_i|). By the leading coefficient in Lagrange interpolation for M distinct m_i, 
\[
 \sum_i w_i m_i^k=0\quad(1\le k<M),\qquad
 \sum_i w_i m_i^M=W .
\]
Indeed these are the Lagrange leading-coefficient identities applied to X^{k-1}, multiplied by W. Define global unit
\[
 \mathcal U_M=\eta^{-\sum_i w_i}\prod_i\eta_i^{w_i}.
\]
It is nontrivial: for the quadratic automorphism changing only \(\sqrt{D_i}\), its quotient under this automorphism is a sign times \(\eta_i^{-2w_i}\ne1\), because w_i nonzero and η_i>1. No unit-generation claim for the compositum is needed.

At aligned embeddings \(\mathcal U_M\in1+p^h O\) and log is sum of \(w_i L(m_i x)\). The first M−1 coefficients cancel, while the Mth is \(W c_M x^M\). For fixed M and all sufficiently large p, W and c_M are p-units. Under the permitted growing range this still holds: \(\log W=O(M³)\) because the m_i are powers of2 and each denominator has O(M²) logsize, so choose c small ensuring \(W<p\); also \(|B_{M-1}|\le\exp(O(M\log M))<p\) and M<p. The series tail terms k≥M+1 have valuation at least \(kh-k/(p-1)>Mh\) for p sufficiently large, uniformly at all such k, since \(M+1 <p-1\) and h≥1; the interpolating power sums are integers. Hence the exact first nonzero valuation is Mh and log isometry gives identical unit depth. At simultaneous conjugation every \(\eta_i/\eta\) is inverted (both have norm −1), so the depth agrees.

## 3. Exact misaligned depth under the fixed Pell-ordinary condition

For a misaligned embedding let ε_0=±1 denote conjugation status of the reference η branch, ε_i=±1 the corresponding η_i branches relative to all-aligned initial branches. All logarithms are extended to p-adic units by killing their Teichmüller residues; signs have zero logarithm. Since conjugation takes each norm−1 unit to its negative inverse,
\[
 \log\mathcal U_M
 =(\sum_i w_i(\epsilon_i-\epsilon_0))\log\eta
     +\sum_i w_i\epsilon_i L(m_i x).
\]
The second term has valuation at least h. The first coefficient at a misalignment is ±2 times a nonempty subset sum of the w_i.

Such a subset sum cannot be zero: for m_i=2^i, \(v_2(b_i)=i+\sum_{j<i}j+(M-i)i=iM-i(i-1)/2\); consecutive differences are M−i>0 for i<M. Hence the w_i have distinct 2-adic valuations, and the term of least valuation in any nonempty subset is unique. Moreover \(|\sum_{i\in S}w_i|\le MW<p\) for fixed M and large p, or for the permitted growing M after decreasing c in its log bound. Therefore the first coefficient is a p-unit for every misalignment. If \(v_p(\log\eta)=1\) and h≥2, its first term has exact valuation1 while the second is deeper, proving selective logarithmic depth1 there.

This is a rigorous bank of independent quadratic fundamental units for each actual factorial row, with a global product having very high exact depth at aligned places of ANY actual owner p, and minimal depth at all others in the fixed Pell-ordinary repeated case. One can interpret it as a selective (not every-place) p-primary global unit if Mh≥2. No argument here converts that into an everywhere-unramified Kummer extension or forbids an actual owner. In particular the misaligned components must not be silently omitted in any global regulator or class field application.