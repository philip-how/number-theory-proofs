# Fixed residual-index depth bound for actual dyadic native divisors

AI-assisted research note, 27 December 2026, internally checked. Unconditional elementary interpolation determinant, adapting the shift mechanism of Manvir Jaswal, *The largest prime factor of a^n−b^n exceeds n^(3/2−ε) for almost all n*, December 2026 preprint, §5, Lemmas 5.2–5.3 and Remark 5.4 (https://manvirjaswal.github.io/papers/largest-prime-factor/jaswal-largest-prime-factor.pdf). The important change is that the source and target polynomial centers are different affine functions of the short exponent sites: for a fixed residual index t their difference is the large prime p. This permits a determinant of length comparable to the rank, uniformly for arbitrarily large t, rather than comparable to p. We give the proof independently and use no valuation estimate from that paper.

## Theorem

Fix integers a≥2 and C≥1. For positive integers X,t, define the set of actual contacts
\[
\mathcal E_{X,t}=\{(r,p): X<r\le2X,\ r\in\mathbf Z,\quad p=Ctr+1\text{ is prime},\quad p\mid a^{Cr}-1\}.
\]
Write h_p=v_p(a^{Cr}-1) for each such contact (r is unique given t and p), and L=log(8CtX). Uniformly in positive integers t,S and sufficiently large integers X (threshold depending only on a,C),
\[
\sum_{(r,p)\in\mathcal E_{X,t},\ h_p\ge S}\log p
\ll_{a,C} X\sqrt{L/S}.\tag{1}
\]
Consequently
\[
\sum_{(r,p)\in\mathcal E_{X,t}}h_p\log p\ll_{a,C} X^{3/2},\tag{2}
\]
and for every real η>0,
\[
\#\{(r,p)\in\mathcal E_{X,t}:h_p\log p\ge\eta X\}
\ll_{a,C}\sqrt{X/\eta}.\tag{3}
\]
The constants are independent of t, with no upper bound (polynomial or otherwise) on t. For empty contact sets there is nothing to check. This theorem concerns high depth or weighted mass, not exclusion of arbitrary valuation two.

### Proof

We may suppose the sum in (1) is nonempty. Every contributing p>CtX, and
\[
S\log p\le \log(a^{Cr}-1)<2CX\log a.
\]
Thus S L≪_{a,C}X uniformly, because L=log(8CtX) and L/log p≤2 for large X. In particular d=ceil(sqrt(S L)) satisfies 4≤d≤X/8 once X is large enough depending only on a,C; also d∼sqrt(S L) up to absolute factors.

Put B=d−1 and g_b=a^{Cb} for b=0,…,B. Use 4X integer sites x: sources −2X≤x≤−1 and targets 0≤x≤2X−1. Define the polynomial centers
\[
y_x=\begin{cases}Ct x-1 & x<0,\\ Ct x & x\ge0.\end{cases}
\]
Let
\[
A=\left\lfloor\frac{2S(2X-d+1)-1}{d}\right\rfloor,
\qquad W=d(A+1).
\]
Then 4XS−2S(d−1)≤W≤4XS and 4XS−W<2Sd.

Form the rectangular integer matrix M with rows (x,j), 0≤j<S, and columns (b,i), 0≤b≤B, 0≤i≤A, and entry
\[
M_{(x,j),(b,i)}=\gamma_x g_b^x [U^j](y_x+U)^i,
\quad
\gamma_x=\begin{cases}a^{-CBx}&x<0,\\1&x\ge0.\end{cases}
\]
The factor γ_x clears all exponential denominators. Monomial Taylor coefficients at integer y_x are integers. There are 4XS rows and W columns.

**Nonzero maximal minor.** If the columns were dependent, some polynomials Q_b(Y) of degree≤A, not all zero, would have \(\sum_b g_b^x Q_b(Y)\) vanishing to order at least S at Y=y_x for every site. Retain the d' nonzero Q_b. Consider
\[
R(Y)=\det\big(g_b^e Q_b(Y+Ct e)\big)_{0\le e<d',\ b:Q_b\ne0}.
\]
The leading coefficient at degree \(\sum_b\deg Q_b\) is the product of the leading coefficients times the nonzero Vandermonde determinant \(\det(g_b^e)\), so R is nonzero and has degree≤d'A.

For any x such that x,…,x+d'−1 stay in one source or target segment, y_{x+e}=y_x+Ct e. Multiply each column b by g_b^x and replace one column by the sum of the columns. Every entry in the replaced column then vanishes to order ≥S at Y=y_x, by the supposed dependence at site x+e. Thus R vanishes to order≥S at each such y_x. There are exactly 2(2X−d'+1) distinct centers, and
\[
d'A\le dA<2S(2X-d+1)\le 2S(2X-d'+1),
\]
contradicting the degree bound. Fix a nonzero W×W minor Δ.

**Depth divisibility.** For a contact p=Ctr+1 with h_p≥S, every base satisfies g_b^r≡1 (mod p^S). Also p∤a. For every target 0≤x<r, the site x−r is a source and
\[
y_x-y_{x-r}=Ct r+1=p.
\]
Therefore Taylor translation gives, over Z_p,
\[
\operatorname{row}(x,j)\equiv
\frac{\gamma_x}{\gamma_{x-r}}
\sum_{\ell=j}^{S-1}\binom{\ell}{j}p^{\ell-j}
\operatorname{row}(x-r,\ell)
\pmod{p^{S-j}}
\]
for every j<S. Indeed, expand the polynomial at y_{x-r}; all terms with ℓ≥S contain p^{ℓ−j}, and the exponential ratio differs from one by a multiple of p^S. The scalar γ_x/γ_{x-r} is a p-adic unit independent of b,i.

Subtract these combinations from all target rows x<r, leaving all source rows unchanged; the operation matrix is I−T with T²=0, hence invertible over Z_p. The resulting rS target rows carry divisibilities p^{S-j}. Every W-row minor omits fewer than 2Sd rows and loses at most S in valuation per omitted row. Every such minor is therefore divisible to depth at least
\[
r\frac{S(S+1)}2-S(4XS-W)
>\frac{XS^2}2-2S^2d\ge\frac{XS^2}4.
\]
Cauchy–Binet transfers this lower bound to every W×W minor of the original M, in particular to Δ. Distinct contacts at this fixed t give distinct primes p. Hence
\[
\log|\Delta|\ge\frac{XS^2}4
\sum_{(r,p)\in\mathcal E_{X,t},\ h_p\ge S}\log p.
\]

**Size.** At all sites \(|\gamma_x g_b^x|\le a^{2CXB}\), and |y_x|≤2CtX+1. All nonzero monomial Taylor coefficients have log absolute value≤A L. Hadamard gives
\[
\log|\Delta|\le W\big(\tfrac12\log W+2CXB\log a+A L\big).
\]
Combining W≤4XS, A≤4XS/d with the valuation bound yields
\[
\sum_{\mathcal E_{X,t},h_p\ge S}\log p
\ll_{a,C}\frac{\log(4XS)}S+\frac{Xd}{S}+\frac{XL}{d}
\ll_{a,C}X\sqrt{L/S}.
\]
Here S≪_{a,C}X/log X from the initial nonempty assumption, and d∼sqrt(S L), so the initial logarithm term is absorbed. This proves (1) with constants uniform even for very large t.

For (2), set ℓ=log(CtX)>0 and H=floor(2CX log a/ℓ). Every actual contact has h_p≤H, and L/ℓ≤2 for sufficiently large X. Sum (1) for 1≤S≤H and use \(\sum_{S\le H}S^{-1/2}\le2\sqrt H\). This gives O_{a,C}(X sqrt(LH))=O_{a,C}(X^{3/2}), or zero if no contacts. For (3) choose S=max(1,ceil(ηX/log(2CtX+1))). Every counted contact has h_p≥S, so its number is bounded by (1) divided by ℓ. Since L, log(2CtX+1) and ℓ differ only by bounded additive amounts, this is O_{a,C}(sqrt(X/η)). ∎

## Actual native square owners and sparse index menus

Fix dyadic P≥1 and C=2P, base a=2. At odd prime r>F=2^P+1, put M_r=(2^{Pr}+1)/F. As in the prior native companion mass note, every p|M_r has ord_p(2)=Cr, p=1+Cr t for integer t≥1, and its exact exponent in M_r equals v_p(2^{Cr}−1). Indeed p∤F, and p is odd and divides just the plus factor of 2^{Cr}−1. Thus the theorem counts the actual exponents in the target integer, not arbitrary candidate primes.

Let \(\mathcal T_X\) be ANY menu of positive integer residual indices (may vary with dyadic X), with cardinality m_X=o(sqrt X/log X); there is no upper height bound on its entries. Sum (2) over t in the menu and restrict r to primes. This yields
\[
\sum_{X<r\le2X,\ r\text{ prime}}
\ \sum_{\substack{p\mid M_r\\(p-1)/(Cr)\in\mathcal T_X}}v_p(M_r)\log p
\ll_P m_X X^{3/2}=o(X^2/\log X).
\tag{4}
\]
Since the dyad contains asymptotically X/log X primes, Markov's inequality with a slowly vanishing threshold shows that, on a set of relative-density-one prime ranks (dyadic union), the total logarithmic mass of ALL prime powers whose indices belong to the applicable menu is o(r). More explicitly, choose ε_X→0 with m_X log X/(sqrt X ε_X)→0; exceptions to mass ≤ε_X X form o(X/log X) primes in dyad, and summing dyads gives the global density assertion. For merely pointwise absorption by one contact, summing (3) gives the stronger exceptional bound O_P(m_X sqrt(X/η)) at threshold ηX.

A natural example: fix k≥2 and ε>0, take t a k-full integer (every prime exponent≥k) with t≤X^{k/2−ε}, provided the exponent is positive. There are O_k(T^{1/k}) k-full integers up to T. To see this, write t=u^k∏_{j=1}^{k−1}v_j^{k+j} by grouping each prime exponent e=kq+j, allocating exponent k+j to v_j if j>0 and the remaining k(q−1) to u. The v_j are squarefree and pairwise coprime, but dropping both restrictions bounds the count by
\[
T^{1/k}\prod_{j=1}^{k-1}\sum_{v\ge1}v^{-(k+j)/k}\ll_k T^{1/k}.
\]
Thus these indices are an admissible menu. Equivalently, density-one prime ranks have o(r) total actual logarithmic mass from native factors p≤r^{1+k/2−ε} with k-full residual index (absorb bounded dyadic constants in the menu). This permits polynomially much larger p than the general all-index cutoff r^{3/2−ε}; in particular for powerful indices (k=2), the cutoff is r^{2−ε}. Perfect kth power indices are a subcase.

### Exact singleton consequence

Suppose on such a nonexceptional actual rank M_r=p^e Q, e≥2, Q squarefree and coprime to p, and its unique repeated prime has index in the menu. Then
\[
e\log p=o(r),\qquad \log Q=(P\log2+o(1))r.
\]
The earlier pointwise ordinary-companion theorem (proofs/fermat-native-ordinary-companion-mass.md, commit 002d6e5c802a1ced5bfdcb1d02804205061e4494) now applies without a separate ordinary-residual-mass hypothesis: there exists an exact-once native q|Q with
\[
q\ge(5\rho_P P\log2/16-o(1))r^2,
\]
where ρ_P=2 for P=1,2 and ρ_P=2P for P≥4. This is a constraint on an actual singleton's mass and companion, including sparse index menus of unrestricted height. It does not rule out a single valuation-two owner, nor control arbitrary index menus of size comparable to or larger than sqrt X/log X. The original fixed-shift infinitude problem remains open.

## Appendix: simultaneous common-multiple index menus

We can improve (4) for a menu whose members divide a common D and have small complementary divisor D/t. This is not a bound on arbitrary menus and uses exact native order to keep contacts distinct. Fix a≥2, C≥2. Let D,K be positive integers with D≥K, and assume K≤κ_{a,C} X for a sufficiently small absolute-in-X constant κ_{a,C}>0 specified by the inequalities below. Define
\[
\mathcal N_{X,D,K}=\{(r,p):X<r\le2X,\ r\in\mathbf Z,\ p\text{ prime},\ \operatorname{ord}_p(a)=Cr,\ t=(p-1)/(Cr)\mid D,\ D/t\le K\}.
\]
For each contact let h_p=v_p(a^{Cr}−1). Put L_D=log(8CDX). There is a constant depending only on a,C, uniform in D,K,S, such that
\[
\sum_{\mathcal N_{X,D,K},h_p\ge S}\log p
\ll_{a,C}X\sqrt{K L_D/S},\tag{5}
\]
\[
\sum_{\mathcal N_{X,D,K}}h_p\log p\ll_{a,C}X^{3/2}\sqrt K,\tag{6}
\]
and
\[
\#\{(r,p)\in\mathcal N_{X,D,K}:h_p\log p\ge\eta X\}
\ll_{a,C}\sqrt{XK/\eta}\qquad(\eta>0).\tag{7}
\]
All estimates apply if the sets are empty. In (5)–(7) take X sufficiently large depending only on a,C.

### Proof of simultaneous determinant

The method extends the preceding proof by adding a short window of polynomial centers at every exponent site. Let M=2K. If the sum in (5) is nonempty, all contributing p satisfy
\[
CDX/K <p\le2CDX+1,\qquad
 S\log p<2CX\log a.
\]
Write ℓ=log(CDX/K). Since D≥K and X≥K, ℓ≥max(log(CX),log(CD)); hence L_D≤3ℓ for sufficiently large X. In particular S L_D≤6CX log a. Choose d=ceil(sqrt(S M L_D)), B=d−1. E.g. κ_{a,C}=min(1/2,1/(12288 C log a)) makes S M L_D≤X²/1024, so d≤X/16 for X large; moreover d≥4. These constants need not be optimized.

At each source or target exponent site x from the previous proof, take M centers
\[
y_{x,j}=CD x+j,\qquad 0\le j<M.
\]
They are all distinct, since M=2K≤CD by C≥2,D≥K. Use row labels (x,j,u), 0≤u<S. Choose
\[
A=\left\lfloor\frac{2MS(2X-d+1)-1}{d}\right\rfloor,
\qquad W=d(A+1),
\]
so 4XMS−2MS(d−1)≤W≤4XMS and fewer than 2MSd rows are omitted. Use the same columns (b,i), g_b=a^{Cb}, γ_x, with integer entry γ_x g_b^x [U^u](y_{x,j}+U)^i.

The column-rank proof is identical except for the increased number of distinct centers. A hypothetical family Q_b of degree≤A gives
\[
R(Y)=\det(g_b^e Q_b(Y+CD e))_{0\le e<d',\ b:Q_b\ne0},
\]
nonzero by its leading Vandermonde term, and R has a zero of multiplicity≥S at each y_{x,j} for x with x,…,x+d'−1 in one segment. This supplies 2M(2X−d'+1) distinct centers, contradicting deg R≤d'A<2MS(2X−d+1). Fix a nonzero W-row minor Δ.

At an actual contributing p=Cr t+1, set k=D/t≤K. For every target x<r and every j≥k (j<M), its matched source is (x−r,j−k), because
\[
y_{x,j}-y_{x-r,j-k}=CD r+k=k p.
\]
The exponential quotient is still g_b^r≡1 (mod p^S). The same Taylor translation as before, now with displacement kp, produces p^{S-u} divisibility for each such target row after an invertible p-adic row operation. This works even if p divides k: displacement still has valuation at least one, which is all the proof needs.

There are r(M−k)≥rM/2 matched centers. Every W-row minor omits fewer than 2MSd rows, so its resulting depth is at least
\[
r(M-k)S(S+1)/2-S(4XMS-W)
>XM S^2/4-2M S^2 d\ge XM S^2/8
\]
using d≤X/16. Cauchy–Binet again transfers this bound to Δ. The exact order condition guarantees that each p has only one r (and then only one t), so all contacts in this simultaneous sum correspond to distinct primes; multiply divisibilities.

At every site |y_{x,j}|≤2CDX+M≤2CD(X+1), so log absolute value of any nonzero monomial coefficient is ≤A L_D for large X. The exponential entries are bounded as before by a^{2CXB}. Hadamard and the lower valuation bound yield
\[
\sum_{\mathcal N,h_p\ge S}\log p
\ll_{a,C}\frac{\log(4XMS)}{S}+\frac{Xd}S+\frac{XM L_D}d
\ll_{a,C}X\sqrt{K L_D/S},
\]
using d∼sqrt(S M L_D) and S≪_{a,C}X/log X, M≤X. This proves (5). Summing over S≤floor(2CX log a/ℓ) and L_D/ℓ≤3 gives (6). For (7) take S=max(1,ceil(ηX/log(2CDX+1))) and divide (5) by ℓ, again using the bounded ratio L_D/ℓ. ∎

### Consequence for actual native singleton owners

For base 2 and fixed C=2P as before, let K_X=o(X/log²X), and choose any D_X≥K_X (no bound on height). At actual prime ranks in (X,2X], all native primes with residual t|D_X and co-divisor D_X/t≤K_X contribute total exact logarithmic mass o(r) outside a relative-density-zero set, by (6) and the same dyadic Markov argument as (4). For singleton p in this common-multiple menu, the automatic linear ordinary residual and quadratic exact-once companion follow.

For example, take K=floor(X/log³X) and D=lcm(1,…,K). The entire menu t=D/k with 1≤k≤K is allowed. It has K distinct entries, far more than the unrestricted-menu criterion o(sqrt X/log X). Its indices are around exp((1+o(1))K) in logarithmic scale, since log D=ψ(K)∼K by the prime number theorem and k≤K. Thus this is not a polynomial-height cutoff: it controls actual ownership mass when the prime has enormous residual index from a structured common-multiple menu.

More generally (7) bounds the number of actual high-absorption contacts by O_P(sqrt(XK/η)) even before the density step, regardless of D. The hypotheses are restrictive: arbitrary residual indices need not admit a common multiple with small complementary divisors, and this argument does not control valuation two by itself. No fixed-shift squarefree-infinitude conclusion follows.
