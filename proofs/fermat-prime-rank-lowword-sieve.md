# A growing-modulus low-binary-word screen for primitive prime-rank square owners

AI-assisted proof note, 21 December 2026. This is an actual prime-rank exclusion conditional only on a prescribed low-word menu, not a generic low-word estimate. It extends the fixed-height two-prime sieve using explicit elementary 2-adic polynomial differencing; no unproved equidistribution hypothesis is used. The strongest height range is in §8: log P up to a small constant times (log X)^(3/2)/sqrt(loglog X), by applying Korolev's inverse-sum estimate after a prime-restricted Vaughan decomposition.

Fix color s>=0, C=2^(s+1), fixed e>=2, and C_1>0. For odd prime ranks r∈[X,2X], any actual nonseed owner p^e | 2^(2^s r)+1 has ord_p(2)=Cr and p=1+Cr t (t>=1), and is a genuine base-2 Wieferich prime by LTE. Write Q=(2^(2^s r)+1)/p^e. For any fixed c_0<1/3, let A=A_X, H=H_X>=1 be such that
  beta=A-1+(log H)/(log X),    1<=beta<=c_0 log_2 log X .
Here H is an integer upper bound on the number of prescribed residues of Q mod L=2^floor(beta log_2 X), chosen per dyad independent of r. Choose fixed parameters 0<kappa<1/2 and 0<rho<2/3 with c_0<kappa rho, and set Lambda=(log X)^(1-kappa)/loglog X. There is a constant c>0 depending only on fixed parameters such that if H<=exp(c Lambda), then the number of prime ranks with an actual owner p<=C_1 X^A in the menu is
  O( X / Lambda^2 ) = o(X/log X).
In particular a fixed finite menu is excluded on density-one prime ranks even for heights p<=X^(c_0 log_2 log X), using beta=A-1 (or absorbing a constant menu in H). The previous fixed-beta<1 argument gives the lower polynomial-height ranges. The current result also handles every fixed polynomial height A>=2, since beta<=c_0 log_2 log X eventually. All growth bounds are asymptotic with fixed s,e,c_0,kappa,rho,C_1.

## 1. Arithmetic reduction and small modulus case

At an actual owner p^e Q≡1 mod L, since the exponent 2^s r eventually exceeds log_2 L. Each eligible residue of Q is odd, and the unit group modulo L has at most 2*gcd(e,2^floor(log_2 L)) roots of any particular e-th-power equation (fixed e). Thus at most O_e(H) classes p≡a mod L need be counted. For convenience count all prime pairs r,p=1+Cr t with p<=C_1 X^A, whether or not the actual square congruence holds. Let T=C_2 X^(A-1) be a fixed-constant upper bound for t. Then T/L≈1/H by the definition of beta, with constants independent of X,A,H (the floor in L costs at most 2).

If a=1 mod L, then t is a multiple of L/C. There are O(1) possible t's when H is bounded and none eventually if H exceeds a fixed constant. In the former case t/phi(t) is bounded (the multiple is a pure power of two times a bounded integer). The usual two-linear-form upper sieve over r gives O(X/log^2 X), which is O(X/(H log^2 X)) on this case's bounded H.

Otherwise, v_2(Ct)=v_2(a-1)=v<log_2 L is fixed. If v<log_2 C there are no solutions. Put g=2^v=C2^j, t=2^j u with u odd, M=L/g, a'=(a-1)/g odd. The congruence is
  r u≡a' mod M,   r∈[X,2X], 1<=u<=T'=T/2^j .
Observe T'/M=C T/L≈1/H exactly up to fixed constants. If no positive u is in range there is nothing to estimate.

Fix epsilon_0=1/8. When M<=X^(1-epsilon_0), hold t fixed; the congruence fixes one odd class r mod M. The usual odd-prime dimension-two Selberg sieve gives count ≪ X/(M log^2 X)·t/phi(t), uniformly because X/M>=X^epsilon_0 and the two linear forms have distinct roots modulo every odd q not dividing t, one root if q|t. Summing over t with valuation j uses ∑_{t<=T,v_2(t)=j}t/phi(t)≪T/2^j, yielding O(X/(H log^2 X)) per p-class. This bound does not require coefficients t to have fixed polynomial heights, because the sieve remainder for a given t is just O(ν(d)) for each modulus d, with ν(q)<=2. We now treat larger M.

## 2. Explicit full differencing at a pure 2-power leading denominator

We require the following elementary uniform estimate for a polynomial P of integer degree m>=2 with leading coefficient exactly odd numerator divided by q=2^a. Let N be interval length. Put k=m-1, q'=2^b=q/gcd(q,m!), and assume b>=1. If k q'/N=o(1), then
  |(1/N)∑_{n∈I} e(P(n))|
  ≪ [ k/N + 3^k 2^(-b/2) + log(2q')/N ]^(1/2^k) .
The implied prefactor can be chosen absolute for this range. We only apply it when N is much larger than q', and b grows much faster than m.

Proof. Define S_h as the kth iterated signed-difference sum over the intersection of shifted original intervals. All intersections remain intervals of length<=N. For depth j let A_j=N^(-j-1)∑_{|h_i|<N}|S_h| over j shifts. The standard correlation identity gives |S/N|^2<=A_1, and Cauchy followed by the same identity gives A_j^2<=2^j A_{j+1}: there are at most (2N)^j tuples, and each correlation is over an interval of length<=N. Iterating yields |S/N|^(2^k)<=2^(2^k) A_k. At depth k=m-1 the phase is linear with coefficient m! alpha ∏h_i, where alpha is the original leading coefficient. Tuples containing zero contribute at most k 2^(k-1)/N to A_k. For nonzero signed shifts, group signs and bound the linear sum by min(N,1/(2||m! alpha∏h_i||)), interpreted as N when the norm is zero.

A uniform residue tuple mod q' has iid factors h_i, and replacing h_i in [1,N] by that uniform distribution costs at most (1+q'/N)^k in an upper bound for a nonnegative average, bounded by 2 by the stated hypothesis. Set V_i=min(v_2(h_i),b), taking value b for h_i=0. The distribution is 2^(-j-1) for 0<=j<b and 2^(-b) at j=b, so E[2^(V_i/2)]<=3. Independence and Markov give P(∑V_i>=b)<=3^k 2^(-b/2). Else, conditional on the valuations and V=∑V_i<b, the odd part of the product is uniform modulo 2^(b-V), since each projected odd factor is independently uniform on that unit group. Its average min(N,1/(2||odd/2^(b-V)||)) is O(log(2q')), by the harmonic sum over distances from zero. Thus the normalized average of the linear-sum bound is O(3^k 2^(-b/2)+log(2q')/N). Substitute in A_k (cost at most 2^k for signs). The factor 2^(2^k) and 2^k become absolute constants on taking the 2^k-th root. This proves the estimate, with explicit dependence on degree and no uncontrolled fixed-degree Weyl constants.

## 3. Modular hyperbola discrepancy at growing heights

Assume M>X^(1-epsilon_0). We count pairs satisfying ru≡a' mod M in fixed residue classes r≡r_0 mod d,u≡u_0 mod d, where d is odd and d<=X^delta for a sufficiently small fixed delta>0 (the actual sieve moduli are smaller).

The odd r progression has step 2d, length N_R=X/(2d)+O(1). Write u=u_0+d z, with z in an interval of length N_U=T'/d+O(1). For each odd r the corresponding z is uniquely fixed mod M:
  z≡d^(-1)(a' r^(-1)-u_0) mod M.
Count complete periods in the z interval exactly. For the remaining interval use Erdős–Turán on the sequence z(r)/M. Fix J=floor(X^(1/8)); for 1<=h<=J reduce the inverse exponential sum to effective modulus 2^k'=M/2^v_2(h), with odd numerator. The constant term -h d^(-1)u_0 changes only the phase outside the inverse sum. Uniformly
  (1-epsilon_0-1/8)log_2 X <= k' <= beta log_2 X+O(1).
Choose m=floor(kappa log_2 log X), eventually >=2, and ell=floor(k'/(m+1/2)). For large X,
  ell>=c_3 log X/m,   ell<=rho log_2 X,
  (m+1)ell>=k',       a:=k'-m ell=ell/2+O(m) >=ell/2.
The upper bound uses c_0<kappa rho and absorbs integer floors.

Split the parameter y of the odd progression r=R_0+2d y by its residue modulo 2^(ell-1). On each part
  r=R+d 2^ell w   (R and d odd),
and w ranges over an interval of length N comparable to X/(d 2^ell); all nonempty parts have comparable lengths, since the latter tends to infinity. The modular inverse has the exact finite geometric expansion
  (R+d 2^ell w)^(-1) ≡ ∑_{j=0}^m (-d)^j 2^(ell j) R^(-j-1) w^j (mod 2^k').
This holds because (m+1)ell>=k'. Multiplication by the odd numerator leaves leading coefficient exactly odd/2^a in the phase polynomial. The denominator after m-1 differences has b=a-v_2(m!)>=ell/2-m>=c_4 log X/m. Its upper bound is a<=ell/2+O(m)<= (rho/2)log_2 X+O(loglog X). Choose delta>0 so 1-rho-delta>rho/2, possible precisely because rho<2/3. Then N≫X^(1-rho-delta), m q'/N→0, and log q'/N is polynomially small. The estimate of §2 therefore bounds each block's normalized exponential sum by
  O(exp(-c_5 log X/(m 2^m))) = O(exp(-c_6 Lambda)).
The equality of scales uses 2^m<=(log X)^kappa and m=O(loglog X); the displayed big-O remains uniform by taking constants smaller if necessary. Sum over all residue blocks to get the same relative exponential saving for the original progression. Erdős–Turán, with J as above, gives discrepancy
  O((X/d)exp(-c_7 Lambda))
after absorbing log J and J^-1 by reducing c_7.

Thus the desired modular hyperbola count is
  XT'/(2 d^2 M) + O( (X/d)exp(-c_7 Lambda)+(X+T')/(dM)+1/M ).
The main term is N_R N_U/M expanded, including parity exactly. This is uniform in residue classes, in t's fixed valuation, in the effective modulus, and in all H satisfying the theorem. In particular T'/M≈1/H≤O(1), X/M≤X^epsilon_0, so the error in the last display is dominated by (X/d)exp(-c_7 Lambda) for d<=X^delta.

## 4. Two-dimensional sieve on the hyperbola

Count pairs (r,u) with the modular hyperbola condition. The prime values to sieve are r and p=g r u+1. For each odd q, the forbidden residue pairs mod q are r=0 (q pairs) or g r u+1=0 (q-1 pairs, disjoint), hence ν(q)=2q-1. By CRT, ν(d)=∏_{q|d}(2q-1)<=d^2, and local density ν(q)/q²=2/q-1/q². Formula §3 therefore gives for squarefree odd d the main sequence size Z=XT'/(2M)≈X/H multiplied by ν(d)/d², and remainder O(d X exp(-c_7 Lambda)).

Use Selberg upper sieve weights on odd squarefree d<=z with z=exp(c_8 Lambda), where c_8>0 is a sufficiently small constant. Their magnitudes are bounded by ∏_{q|d}(1-ν(q)/q²)^(-1)<=d for q>=3. The normalizer is ≫(log z)^2: restrict the Euler product to q<=z^(1/8); the normalized inclusion probability of q is ν(q)/q²<=2/q, so Markov on log of the divisor keeps a fixed fraction below z, and Mertens evaluates the product as ∏(1-1/q)^(-2)≫log² z. The total remainder for the quadratic sieve is
  ≪ X exp(-c_7 Lambda)∑_{d_1,d_2<=z} d_1 d_2 [d_1,d_2]
  ≪ X exp(-c_7 Lambda) z^6 .
All lcm moduli <=z² are within d<=X^delta. Choose c_8<c_7/12, and take the allowed H<=exp(c Lambda) with c<c_7/4. The remainder is then o(X/(H Lambda²)), while the normalizer gives main O(X/(H Lambda²)). This applies to actual prime pairs since r,p≥X>z eventually.

Finally sum this bound, and the small-modulus case, over O_e(H) p-classes, then count rows by the resulting pairs. We get O(X/Lambda²). Because kappa<1/2,
  (log X)/Lambda²=(loglog X)^2/(log X)^(1-2kappa)→0.
This is the claimed relative-density-one exclusion.

## 5. Audit of the simpler fixed-m Kloosterman approach

For fixed beta and large M>X^(1-epsilon_0), a simpler alternative is the classical complete Kloosterman bound. With r,u fixed mod odd d (not imposing parity separately), define R(x),U(y) to count interval AP values reducing to residues x,y mod M. Fourier expand ∑_{x∈(Z/M)^×}R(x)U(a' x^-1). Zero-zero frequency contributes phi(M)N_R N_U/M². At M=2^k a mixed zero frequency has Ramanujan sum zero except at M/2, where the nonzero AP Fourier coefficient has absolute value<=1 (odd step), so total mixed error <=(N_R+N_U)/(2M). For both frequencies nonzero use the Estermann–Weil bound |Kl(h,l a';M)|≪tau(M)sqrt(M gcd(h,l,M)); see Iwaniec–Kowalski, Analytic Number Theory, Cor. 11.12, https://people.math.ethz.ch/~kowalski/ik-ant-exp-sums.pdf . Bound sqrt(gcd) by the sum of sqrt(v) over common divisors v|M. The nonzero AP Fourier L1 sum over multiples of v is ≪(M/v)log(2M), independent of AP length, by the geometric-series bound and invertibility of odd step mod M/v. Summing v gives total error O(sqrt(M) log³(2M)), since ∑_{v|M}v^(-3/2) is uniformly bounded. Expanding the AP lengths contributes O((X+T')/(dM)+1/M).

At critical fixed beta=A-1+eta with H≈X^eta, the main scale is X^(1-eta). Whenever beta/2<1-eta, equivalently A<3(1-eta), choose small polynomial Selberg level z=X^delta. The sieve remainder is O(z^8 sqrt(M)log³ M), because ν(d)<=d² and weights<=d. This is absorbed by the main scale, giving O(X/log² X) after summing the H menu classes. This verifies the root's proposed simpler cubic-range proof, and permits polynomial menu growth in that restricted range. The growing-height method above handles arbitrary fixed A and a subpolynomial menu, with explicit degree growth.

## 6. Limit

These are exclusions for genuine repeated primitive owners whose low binary cofactors fall into prescribed sparse menus. No claim is made that an arbitrary square owner has such a low word, or that every late rank is squarefree. The result is unconditional and uniform in the prescribed residues, but it does not resolve #1102.

## 7. Stronger modular inverse estimate via Korolev

A stronger unconditional height range follows from M.A. Korolev, "Short Kloosterman sums to powerful modulus", Theorem 1, [arXiv PDF](https://arxiv.org/pdf/1604.02300), published Doklady Mathematics 94 (2016), 561–562, DOI 10.1134/S1064562416050215. The stated hypotheses are checked below. It is uniform in a,b,c integers with (a,q)=1 for sums over units c<n<=c+N. For sufficiently large q, if
  max(rad(q)^15,exp(900(log q)^(2/3))) <= N <= sqrt(q),
the inverse-plus-linear exponential sum is bounded by
  N exp(-160^(-4) (log N)^3/(log q)^2).
We use only the inverse case b=0 at a power of 2, so rad(q)=2.

Fix P>=X² and log P<=log^(5/4) X, and let Lambda=(log X)^3/(log P)^2. Prescribe H low words modulo a power of 2 L within a factor 2 of P H / X. Assume H<=exp(c Lambda), with c>0 sufficiently small absolute (fixed s and e allowed in constants). Then the number of actual primitive depth-e owner prime rows r∈[X,2X], p<=P in the prescribed menu is O(X/Lambda²), uniformly in this range. Consequently the exclusion has relative density zero if log P=o(log^(5/4) X). At P=exp(c_0 log^(5/4) X), choosing sufficiently small fixed c_0>0 gives an excluded fraction bounded below 1, i.e. positive lower proportion of certified surviving prime ranks. (Constants are uniform in c_0 and P within the range, so choose c_0 after the implied constant.) In particular for log P<=log^(5/4-eps) X, 0<eps<1/4, one can take H<=exp(c log^(1/2+2eps) X) and get O(X/log^(1+4eps) X). These still screen only prescribed low words.

Proof. Sections 1 and 4 are unchanged with T≈P/X and T'/M≈1/H. It suffices to replace the modular hyperbola discrepancy of §3 by O((X/d)exp(-c_1 Lambda)) plus its previous endpoint errors, uniformly for odd d<=exp(c_2 Lambda) with c_2 sufficiently small. Since Lambda<=log X/4, the sieve moduli are at most X^tiny. For M<=X^(1-epsilon_0) the original two-linear-form sieve already gives the stronger O(X/(H log² X)) per p class. Otherwise apply Erdős–Turán with J=exp(c_3 Lambda), for a small fixed c_3. Each h<=J yields the effective modulus q=M/2^v_2(h)>=X^(1-epsilon_0-o_small(1)), where the o_small(1) may be replaced by a fixed tiny constant since log J<=c_3 log X/4. The odd progression r=r_0+2dy remains as before.

If q<=X^4, use §3 with a sufficiently large fixed m (e.g. m=20) instead of growing degree. The split gives ell<=.2 log_2 X, ell≫log X, leading denominator 2^(k'-m ell) with exponent ≈ell/2, and the block estimate of §2 gives polynomial X power saving. This dominates exp(-c_1 Lambda), for small c_1.

If q>X^4, transform n=d^(-1)r modulo q: as y runs consecutively, n=c+2y modulo q for an odd translation representative c (shift the interval start by one if needed). Choose consecutive ordinary integer interval of length exactly N=2N_R containing exactly these N_R odd integers, reducing modulo q only in the exponential. The inverse coefficient gains the odd unit d^(-1), because r^-1=d^-1 n^-1 mod q. Thus the inverse sum is exactly a Korolev sum over units on that interval with b=0. The interval may cross a residue-period boundary; the theorem is uniform in its arbitrary integer starting point c. Since d<=exp(c_2 Lambda)<=X^tiny, log N≈log X, uniformly. We have N<=2X+O(1)<sqrt(q) for q>X^4 and large X. Also log q<=log L=log P+log H-log X+O(1)≪log P≤log^(5/4) X. Therefore 900(log q)^(2/3)=o(log X), and the required lower length condition (including 2^15) holds for large X. The saving exponent in Korolev is
  (log N)^3/(log q)^2 ≫ (log X)^3/(log P)^2=Lambda.
The extra factor 2 between N and N_R only changes the absolute constant. This proves the desired incomplete-sum bound in both modulus ranges.

The Erdős–Turán error is X/d times (J^-1 + exp(-c_1 Lambda) log J), again O((X/d)exp(-c_4 Lambda)) for smaller c_4. Here Lambda>=sqrt(log X), so the additional log J factor is absorbed. As before, the exact hyperbola main is XT'/(2 d² M); endpoint error O((X+T')/(dM)+1/M) is absorbed since M>X^(1-epsilon_0) and T'/M≈1/H. Section 4 with sieve level z=exp(c_5 Lambda) yields normalized main O(X/(H Lambda²)), and total remainder O(X exp(-c_4 Lambda) z^6) is negligible if c_5,c are small enough. Sum O_e(H) classes. This proof uses no unproved hypotheses. It subsumes the elementary quasi-polynomial range in earlier sections, though the purely elementary proof remains independently useful.

## 8. Prime-restricted inverse sums extend the height range

Fix 0<epsilon<1/2. Uniformly for P>=X² with log P<= (log X)^(3/2-epsilon), put Lambda=(log X)^3/(log P)^2. Take H<=exp(c Lambda), and L a power of two within a factor 2 of PH/X. Then the number of prime rank rows with an actual primitive owner p<=P at depth e in H prescribed cofactor words modulo L is
  O(X/(log X Lambda)).
In particular it is o(X/log X). The implied constant and a permissible c>0 depend on epsilon and fixed s,e, not the words. More generally, the same conclusion and bound hold up to log P <= c_* (log X)^(3/2)/sqrt(loglog X), for a sufficiently small absolute c_*>0, with c chosen small. Then Lambda >= c_*^-2 loglog X; this absorbs every fixed logarithmic loss in the proof when c_* is sufficiently small. This is an unconditional sparse-word screen.

**Incomplete sums in odd progressions.** In the modulus range X^(3/4)<=q<=L (q a power of two), for odd coefficients a and any odd progression modulus d<=exp(c_0 Lambda), sums of e_q(a/n) over odd n in a fixed residue class modulo d and in an interval contained in [1,2X] of physical length V>=X^(1/8) are O((V/d)exp(-c_1 Lambda)). Here and below choose c_0 sufficiently small, and inverses are modular. Indeed the progression is R+2dy over an interval of consecutive y, and its number of terms is comparable to V/d>=X^(1/9). For q>X^4, the change n→d^-1 n used in §7 gives a unit sum on a consecutive interval of length comparable to V/d. Korolev applies since log(V/d)≫log X and log q<=log L≪log P, giving (log q)^(2/3)=o(log X) throughout both stated height ranges. The saving is at least a constant times Lambda. For q<=X^4 use the fixed-degree Postnikov expansion and differencing of §§2–3: take m=200, ell=floor(log_2 q/(m+1/2)); the split blocks have length ≫X^(1/9-.021), the reduced leading denominator lies between fixed positive powers of X and X^.011 (for large X), and the differencing bound is a fixed power saving, uniformly. This dominates exp(-c_1 Lambda), since Lambda<=log X/4. Intervals of physical length <X^(1/8) will be estimated trivially below.

**Inverse sums over primes in an AP.** Uniformly for q a power of two in [X^(4/5),L], odd a, odd d<=exp(c_0 Lambda), residue t coprime to d, and X<=Y<=2X, we claim
  |sum_{X<r<=Y; r prime; r=t mod d} e_q(a/r)| ≪ (X/log X)exp(-c_2 Lambda).
Use the classical Vaughan identity with U=V=X^(1/4), applied to the function f(n)=1_{X<n<=Y; n odd; n=t mod d} e_q(a/n), zero otherwise. The small initial sum vanishes. The Type I terms are bounded by logarithmic factors times sums of absolute incomplete inner sums over products km with k<=UV=X^(1/2) (for the second Type I term k<=U and with arbitrary additional lower bound on m). If k is not an odd unit modulo d the contribution is zero. Otherwise m has a uniquely prescribed odd AP. If its allowed physical interval is shorter than X^(1/8), the bound is O(X^(1/8)+1), contributing at most O(X^(5/8) log^O(1)X). For longer intervals, the preceding estimate applies to inverse coefficient a/k, and summing the lengths O(X/k) gives O(X log^O(1)X exp(-c_1 Lambda)).

The Type II sum has coefficients a_k=sum_{h|k; h<=V}mu(h), b_m=von Mangoldt(m), with k>V, m>U, and km in (X,Y]. Partition the ranges dyadically (O(log² X) pieces), denoting dyadic scales K,M, so both ≥ X^(1/4)/2 and KM≍X for nonempty pieces. Ignore nonunit k,m modulo 2d. Partition k by its odd progression residue modulo d, which fixes one corresponding residue for m. For each such part apply Cauchy–Schwarz in k to remove a_k, using sum_{k<=2K}|a_k|²<=sum_{k<=2K}tau(k)^2≪K log³ X. Expand the square in the remaining m-sums. For each pair m1,m2 the intersection of the two allowed k-ranges is an interval in [K,2K] with an odd AP restriction; the new inverse coefficient is a(m1^-1-m2^-1). Pairs with m1=m2 or v_2(m1-m2)>(log_2 X)/32 are O(M² X^(-1/32)+M), since they require equality modulo a power of 2 of size comparable to X^(1/32). Their inner k sum is at most O(K). For all other pairs, removing the power of two from the coefficient leaves modulus q'>=X^(4/5-1/32)>X^(3/4). A k interval of length <X^(1/8) contributes O(X^(1/8)+1), which is O(K X^(-1/8)). Otherwise apply the incomplete sum estimate above, giving O(K exp(-c_1 Lambda)). Also |b_m|<=log(2X). The second moment is therefore O(K M² log² X exp(-c_3 Lambda)), with c_3>0 sufficiently small, and Cauchy bounds the Type II sum in that residue part by O(K M log^(5/2)X exp(-c_3 Lambda/2)). Summing at most d residue parts and the dyadic pieces preserves an exponential saving by choosing c_0 smaller if necessary. In the fixed-epsilon range Lambda >=(log X)^(2epsilon); in the endpoint range Lambda >=c_*^-2 loglog X, and we choose c_* after the fixed saving constants so every fixed logarithmic factor is absorbed. Removing nonprime prime powers costs O(sqrt X log² X); partial summation removes the von Mangoldt log weight uniformly in Y. This proves the prime sum claim. The only use of Vaughan is the standard decomposition into these Type I and Type II expressions; e.g. Shparlinski, "Bounds of multiplicative character sums with Fermat quotients of primes", Lemma 3, DOI 10.1017/S0004972710000198.

**Counting prime ranks directly.** As in §1, treat a=1 or M<=X^(7/8) by the original two-prime linear sieve. For larger M, in a fixed odd r residue class modulo odd d, count the inverse z(r)=d^-1(a' r^-1-u_0) mod M amongst prime ranks in (X,2X]. Erdos–Turan with J=exp(c_4 Lambda) and effective moduli M/2^v_2(h)>=X^(4/5) gives interval discrepancy O((X/log X)exp(-c_5 Lambda)), uniformly in the two residues and d<=exp(c_0 Lambda), by the preceding prime sum estimate. This counts prime ranks without requiring a prime number theorem in arithmetic progressions. Complete periods of the z interval are counted exactly. Thus for each r residue class t, the count of (r,u) with u= u_0 mod d and ru=a' mod M is
  pi_t(X) T'/(dM) + O(pi_t(X)/M + (X/log X)exp(-c_5 Lambda)),
where pi_t(X) counts primes X<r<=2X with r=t mod d. In the p-divisibility event d|(gru+1), each such t has exactly one compatible u_0 mod d (r is prime >d, and g is a power of 2). Summing over all unit residues t gives main Z/d, Z=pi(X,2X) T'/M≍X/(H log X). Crucially the AP main terms sum to the ordinary prime count, exactly, regardless of how primes are distributed among these APs. The remainder is O(d (X/log X)exp(-c_5 Lambda)+pi(X,2X)/M).

**One-dimensional sieve.** Now sieve the second prime p only, with local bad density g(q)=1/q for odd q, and odd squarefree weights supported on d<=z=exp(c_6 Lambda). The normalizer is ≫log z, by the same Euler-product Markov argument as in §4 (using inclusion probability 1/q); the weights are bounded by d. For pair moduli [d1,d2]<=z² the total error is O((X/log X)exp(-c_5 Lambda) z^6) plus O((X/log X) z^4/M). The allowable constants c,c_0,c_6 can be chosen small enough that these are o(X/(H log X Lambda)); the second bound uses M>X^(7/8), Lambda<=log X/4. Consequently the number of prime pairs in a single p residue class is O(X/(H log X Lambda)). Sum the O_e(H) residue classes. This includes actual owners and proves the result. It excludes prescribed cofactor low words only, not all Wieferich primes of these ranks.

## 9. Low binary words depending algebraically on the prime rank

This extends the fixed-menu sieve of §1. It restricts actual repeated primitive prime owners, without assuming such owners normally satisfy the low-word test.

Fix s>=0, C=2^(s+1), fixed integer e>=2, A>=1, 0<beta<1. Let r∈[X,2X] be odd prime, p^e | 2^(2^s r)+1 be a nonseed owner, and p<=C_1 X^A. As in the original note, ord_p(2)=Cr, p=Cr t+1 with integer t≤T=O(X^(A-1)), and p is Wieferich of depth at least e. Set Q=(2^(2^s r)+1)/p^e and L=2^floor(beta log_2 X). The actual low congruence is Q≡(1+Ct r)^(-e) mod L.

Let F(R,V)∈Z[R,V], and suppose F(R,1) reduced modulo 2 is nonzero. Write m for the multiplicity of R=1 in this reduction (possibly zero). Then the number of prime ranks r admitting such an owner with F(r,Q)≡0 mod L is zero for large X when m=0, and otherwise
  O_{F,s,e,beta,C_1}( X^(A-beta/m) / (log X)^2 ).
In particular, it is o(X/log X) whenever beta/m>=A-1, including equality. A fixed finite family of such tests is allowed, and a menu of at most X^eta tests with uniformly bounded degrees and root multiplicity at most m gives the exponent A+eta-beta/m, provided the reduction is nonzero for every test. Constants do not depend on coefficient heights. This includes Q≡r mod L and Q≡P(r) mod L whenever P(1),P'(1) are odd (m=1), even though the low words then range over a number of classes that grows with X.

Proof. For fixed t clear denominator:
  G_t(R)=(1+CtR)^(e d) F(R,(1+CtR)^(-e))∈Z[R],  d=deg_V F.
Its reduction modulo 2 is F(R,1), since C is even. Thus its 2-adic Gauss norm is 1 and this reduction has fixed odd residue root multiplicity m. If m=0 no odd R can solve the congruence even modulo 2.

Here is a uniform elementary root cover when m>=1. Factor G_t over an algebraic closure of Q_2 (using a finite splitting extension). Write G_t(R)=c∏(R-alpha_i), counted with multiplicity. Multiplicativity of the nonarchimedean Gauss norm gives |c|_2∏max(1,|alpha_i|_2)=1. For |R|_2=1, factors with |alpha_i|_2>1 contribute their exact constant |alpha_i|_2, so |G_t(R)|_2=∏_{|alpha_i|_2≤1}|R-alpha_i|_2. To see exactly how many factors can have nontrivial valuation at odd integers, rewrite large-root factors as (-alpha_i)(1-R/alpha_i), normalize their constants together with c to a unit, and reduce over the residue field of the splitting extension. The large-root factors reduce to 1. The remaining linear factors reduce as R-bar(alpha_i), so precisely m of the integral roots, counted with multiplicity, reduce to 1. All other integral roots have |R-alpha_i|_2=1 at odd R. Thus v_2(G_t(R))>=k for k=floor(beta log_2 X) implies v_2(R-alpha_i)>=k/m for at least one of those m designated roots. For any fixed alpha_i, two integers satisfying this latter inequality differ by a multiple of 2^ceil(k/m), by the ultrametric inequality and the integrality of v_2 on rational integers. Hence all solutions in odd integers lie in at most m residue classes modulo M=2^ceil(k/m), even when the root is not rational or is repeated. The cover is uniform in t and coefficient sizes. The argument proves a cover, not equality.

For each resulting class, write r=r_0+M y. Here M≈L^(1/m) and y ranges over an interval of length ≈X/M≥c X^(1-beta) tending polynomially to infinity. The two prime values r_0+My and C t(r_0+My)+1 again have exactly two distinct forbidden classes at every odd prime q not dividing t, and one at q|t. The uniform two-linear-form upper bound in the original note gives
  O_{s,beta}( X/(M (log X)^2) · t/phi(t) )
for each class. For completeness the Selberg normalizer lower bound follows by restricting to q<=z^(1/8) in its product ∏(1+ν(q)/(q-ν(q))), and normalizing these weights to independent Bernoulli inclusion probabilities ν(q)/q. The mean log of the resulting divisor is at most 2 log(z^(1/8))+O(1), so a constant fraction has divisor <=z by Markov. Mertens gives the product >> (log z)^2 /∏_{odd q|t}(q-1)/(q-2), and the latter correction is O(t/phi(t)). The standard Selberg weights are bounded by ∏_{q|d}q/(q-ν(q))≤d over odd squarefree d≤z, and the residue error for modulus [d_1,d_2] is O(ν([d_1,d_2]))≤O(d_1d_2). Thus total error O(z^6) is absorbed using z=(X/M)^(1/12). Uniformity holds for fixed s,beta and any t,r_0, M in this range.
Summing over at most m classes and t≤T uses ∑_{t≤T}t/phi(t)≪T and yields O(XT/(L^(1/m) (log X)^2)). The claimed row bound follows with p=1+Cr t and the prime-rank interval.

A generalization useful for changing screens: allow F=F_t(R,V) to depend arbitrarily on t provided its degrees are uniformly bounded, F_t(R,1) mod2 is nonzero and odd-root multiplicity ≤m. The same root cover and bound are unchanged. One may even directly impose any polynomial congruence in (r,p,Q,t) that after eliminating p=1+Ct r and Q=(1+Ct r)^(-e), clearing denominator, has a 2-adic unit normalized reduction with odd-root multiplicity at most m; if coefficient contents varying with t are divided out, the congruence modulus must be reduced by their valuation. This last formulation is an immediate application of the same root-cover lemma, not an unconditional incidence estimate for arbitrary screens.

No assertion is made that all actual owners satisfy a lowword algebraic condition of bounded degree, or that uncontrolled common-Wieferich owner rows are rare.

### Actual normalized cofactor quotient at prime ranks

There is a natural rank-dependent coordinate that obeys an additional exact integer identity, and is not the original cofactor low word. Write F_s=2^(2^s)+1. Fermat's little theorem at rank r and p≡1 modr imply Q≡F_s modr, so
  U=(Q-F_s)/r
is an integer at every actual owner. For fixed s, U is divisible by C=2^(s+1) on sufficiently late rows: p≡1 mod C implies Q≡1 mod C, while F_s≡1 mod C since 2^s>=s+1. A prescribed low word u≡U mod L must thus be divisible by C.

For fixed t and prescribed u, the actual necessary congruence is
  H_{t,u}(r)=(1+Ct r)^e(F_s+u r)-1≡0 mod L.
Its constant term F_s-1=2^(2^s) is independent of t and u. Thus the content valuation h of H_{t,u} is at most 2^s, and after dividing by 2^h the modulus is reduced only by the fixed factor 2^h. Moreover every coefficient of R^j for j>=1 has 2-adic valuation at least j(s+1), by the binomial expansion and C|u. Consequently the normalized reduced degree is at most
  m_* = min(e+1, floor(2^s/(s+1))).
This bound is >=1. If R=1 is not a root of the normalized reduction there are no eligible odd ranks; otherwise apply the preceding root-cover lemma with multiplicity at most m_* and modulus 2^(k-h), so there are at most m_* progressions mod a power of 2 comparable (with constants depending on s,e) to L^(1/m_*). The same uniform two-prime sieve and summation over t then give
  O( X^(A+eta-beta/m_*) / (log X)^2 )
actual prime ranks with a normalized cofactor quotient U mod L in a prescribed menu of at most X^eta residues, independent of r. All constants depend on fixed s,e,beta,C_1. The critical endpoint beta/m_*>=A-1+eta is included as before.

For s=0,1,2 the degree bound is exactly one. The simpler explanation is that all quadratic and higher terms are divisible by a larger fixed power of 2 than the constant term; a unit normalized reduction thus has an odd root only if its linear term is present with coefficient 1 mod2, and that root is simple. Therefore for the first three dyadic colors the normalized quotient lowword restriction gives the same near-quadratic cutoff as an independent prescribed cofactor lowword, despite its genuine dependence on the prime rank. For s=3 the bound m_*<=2; at larger fixed colors it never exceeds e+1.

This additional result is an exclusion on a natural actual integer coordinate U. It does not establish small lowword menus for U, and therefore does not remove unrestricted primitive square owners.
