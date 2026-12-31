# Quadratic gaps between repeated shifted-dyadic power-free kernels, and actual top-end square-divisor exclusions

31 December 2026. Partial results; no fixed-shift squarefree-infinitude claim.

## 1. Statements and distinctions

For fixed nonzero integer c, let A_n=2^n+c, positive for large n. For k>=2 let D_k(n) be the unique positive k-free integer such that A_n=D_k(n)y_n^k with y_n positive integral; in particular D_2 is the parity kernel, not the radical or the largest squarefree divisor.

**Theorem A (quadratic squareclass gap).** Fix odd c nonzero. For each fixed 0<κ<2/log_2(4|c|), all sufficiently large n and n<m<=κ n^2 of the same parity have D_2(n) != D_2(m). Equivalently A_n A_m is not a square in this range. The threshold may depend on c and κ. For plus3, opposite parity is automatically impossible for repeated kernel because D_2(n) is congruent to 2^n modulo 3. Thus for c=3 all sufficiently large n have no equal parity kernel at any m with n<m<=κn^2. For even c, factor out the fixed power of 2 and replace n by n-v_2(c), which gives the same asymptotic quadratic gap.

**Theorem B (power-of-two kernel extension).** Fix k=2^s, s>=1, odd c nonzero, and 0<κ<k/log_2(2k|c|). For all sufficiently large n and n<m<=κ n^2 with m≡n mod k, D_k(n) != D_k(m). For k=2 this is A. The spacing is genuinely quadratic rather than the elementary linear gap below. In particular a fixed kernel occurs O_{c,k}(log log X) times up to X (at most k residue classes, with a finite initial segment). In any range [N,κ' N^2] with 0<κ'<κ and N sufficiently large, the kernel occurs at most once per residue class.

**Theorem C (large square divisor density exclusion, plus3).** For every α<1/2, outside o(X) n<=X the parity kernel D_2(n)>n(log n)^α. More generally, for every α<1 there exists a fixed even L such that outside o(X/L) n<=X divisible by L, D_2(n)>n(log n)^α. Consequently, on each such density-one set of rows, every actual square divisor z^2|A_n satisfies z^2 < A_n/[n(log n)^α]. This is a restriction on the actual largest square part, rather than the radical; it excludes top-end p^2 owners, but says nothing about intermediate or smaller singleton owners.

The same density conclusions hold for fixed positive odd c (not only 3). No growing-L uniformity is claimed. The power-of-two k-free kernels also satisfy these density conclusions, with z^k < A_n/[n(log n)^α]; more generally the elementary counting argument works for all fixed k>=2 without the quadratic spacing theorem.

## 2. Elementary linear gap (all fixed k>=2)

Suppose A_n=D y^k and A_m=D z^k, and m=n+kh with positive integer h. Then
 D((2^h y)^k-z^k)=c(2^{kh}-1).
The right side is nonzero. For positive integers u!=v, |u^k-v^k|>=max(u,v)^{k-1} (expand difference and choose the largest power term). In particular the left side in absolute value is at least D z^{k-1}=D^{1/k} A_m^{(k-1)/k}. Since A_m>=2^{m-1} eventually,
 |c|2^{m-n} > D^{1/k} 2^{(m-1)(k-1)/k}.
After logs this forces m>k n+log_2 D-k log_2 |c|-(k-1), hence h> (1-1/k)n-O_{c,k}(1). Every given D occurs at most O_{c,k}(1) times in [N,2N] in all k residue classes. This also works with signed c because we used absolute values and A_m positive.

## 3. Dyadic binomial denominators

If D_k(n)=D_k(m), the integer y^{k-1}zD is the positive kth root of A_n^{k-1} A_m. In the same-residue case m=n+kh it equals
 S = 2^{n+h}(1+c2^{-n})^{(k-1)/k}(1+c2^{-m})^{1/k}.
Write β=(k-1)/k and b_j=binom(β,j)c^j. For k=2^s, all j numerator factors k-1-ki in binom(β,j) are odd; after division by k^j j!, the only remaining denominator primes are 2. Indeed for each odd prime l and each l^a, i→k-1-ki mod l^a is a bijection on any block of l^a successive i, so the product of j factors contains at least floor(j/l^a) multiples of l^a. All odd primes of j! cancel. For c odd, v_2(b_j)=-(s+1)j+s_2(j), where s_2(j) is its binary digit sum. Therefore
 T_j=b_j 2^{n+h-jn}
 has exact reduced denominator 2^{E_j} if E_j>0, where
 E_j=(j-1)n-h+(s+1)j-s_2(j).
If E_j<=0 it is integer. E_j increases strictly for j>=1, because s_2(j+1)-s_2(j)<=1. The increase is at most n+s+1+log_2(j+1). T_0=2^{n+h} integer. Put J=min{j>=1:E_j>0}. Then
 J<=h/n+2, E_J<=n+s+1+log_2(J+1).
The finite sum B_J=sum_{j<=J} T_j has exact reduced denominator 2^{E_J}, since preceding terms are integers. Its distance to the nearest integer is at least 2^{-E_J}.

As 0<β<1, |binom(β,j)|<=1, so for n large
 |2^{n+h}(1+c2^{-n})^β-B_J|
 <=2 |c|^{J+1} 2^{h-Jn}.
Dividing by 2^{-E_J}, this is <=2|c| (2k|c|)^J 2^{-n}, uniformly (we discard the helpful factor 2^{-s_2(J)}). If m<=κ n^2, J<= κ n/k+2, making the last bound o(1) as n→∞ under the stated strict κ threshold.

The other factor in S causes a change
 |S-2^{n+h}(1+c2^{-n})^β| <= C_{c,k} 2^{-(k-1)h}
by the mean value theorem, for all n sufficiently large and m>=n. Relative to 2^{-E_J} this is <=C 2^{E_J-(k-1)h}.

For h>=n+C_0 with fixed sufficiently large C_0, this last ratio is <1/4 for k=2, and o(1) for k>=4, uniformly in h<=κ n^2/k. Here is the check without a hidden logarithmic loss. If J=3, E_J=2n-h+3(s+1)-2, so the exponent is 2n-kh+3s+1, <= -kC_0+3s+1 for k=2, and tends to minus infinity if k>=4. If J>=4, E_{J-1}<=0 gives h>=(J-2)n+(s+1)(J-1)-s_2(J-1)>=2n, and E_J<=n+s+1+log_2(J+1)=n+O_{k,κ}(log n). The relative correction tends to zero. J<=2 is impossible in h>=n+C_0 once C_0>2(s+1). Thus for h>=n+C_0, the total change between S and B_J is <(1/2)2^{-E_J} for all sufficiently large n. S cannot be integer.

## 4. Low and transition h

It remains h<(n+C_0), and by section 2 we may assume h>=(1-1/k)n-C_1. Expand the two binomial series, using fixed c,k:
 S - 2^{n+h} - β c 2^h
 = -[c^2(k-1)/(2k^2)] 2^{h-n} + (c/k) 2^{-(k-1)h}
 + O_{c,k}(2^{h-2n}+2^{-n-(k-1)h}+2^{-n-(2k-1)h}).
The first two subtracted terms are integers for h>=s. The error is O(2^{-n}) relative to the maximum of the two displayed leading magnitudes, uniformly in this range.

For h<=n-C_2, choose C_2 large and fixed so the total absolute deviation is <1. For k>=4, the ratio of the second signed term to the negative first magnitude is (2k/[c(k-1)])2^{n-kh}, which is o(1) by the elementary lower bound on h. Thus the deviation is nonzero. For k=2 the ratio is (4/c)2^{n-2h}. If c<0 both terms are negative. If c>0 odd other than 1 the discrete set of ratios, integer powers of 2 times 4/c, stays a fixed relative distance from 1. For c=1 the only exact leading cancellation is 2h=n+2, requiring n even. In that case m=2n+2 and exact identity
 (2^n+1)(2^{2n+2}+1)=(2^{n/2}(2*2^n+1))^2+1
excludes a square. In all other cases the deviation is nonzero and of magnitude <1. Again S is not integer.

Finally suppose h=n+d for d in the finite integer interval (-C_2,C_0). The second binomial term is
 -[c^2(k-1)/(2k^2)]2^d,
a fixed rational, with denominator a power of 2. If noninteger, its distance from integers has a positive lower bound depending only on this finite set, whereas all remaining terms tend to zero. If integer, subtract it as well. The third binomial term binom(β,3)c^3 2^{d-n} has the same sign as the second-series correction (c/k)2^{-(k-1)h}, because binom(β,3)>0. Their sum is nonzero and is of magnitude o(1); all later terms are O(2^{-n}) relative to the maximum of these two magnitudes, as seen by taking one additional term in the first series. Thus the remaining deviation lies strictly between consecutive integers. This proves A and B.

For c=3, gcd(2^n+3,3)=1 and y_n is coprime to 3, so D_2(n)≡2^n mod 3. Equality of D_2 forces same parity. For even c=2^t c_0, D_k(n) differs from D_k(n-t; c_0) by the fixed factor 2^{t mod k}, since the latter A is odd. This proves the even-c extension after reducing the threshold κ by an arbitrarily small fixed amount.

## 5. Sieve on all prime factors of the parity kernel

For c=3 and even n, any p|A_n is odd, p!=3, and -3 is a square mod p. For odd n, (2^{(n+1)/2})^2+6=2A_n, so -6 is a square mod p. Thus every prime divisor of D_k(n) is in one of two fixed splitting prime sets of quadratic fields, each of reciprocal-prime density 1/2. Same for arbitrary fixed odd positive c with -c and -2c, which are both negative nonsquares; include finitely many ramified primes if necessary.

For any prime set S with sum_{p<=Y,p in S} 1/p=δ log log Y+O(1), the count B(Y) of all positive integers <=Y supported on S (no need for squarefreeness) is O(Y/(log Y)^{1-δ}). Elementary proof: put f(n)=1 if n is S-supported and 0 otherwise. If n is supported, log n=sum_{p^j|n} log p, all p in S, and f(n)=f(n/p^j) for p in S. Therefore
 sum_{n<=Y} f(n)log n
 =sum_{m<=Y} f(m) sum_{p^j<=Y/m,p in S} log p
 <=C Y sum_{m<=Y} f(m)/m
 <=C Y product_{p<=Y,p in S}(1-1/p)^(-1).
By summation, B(Y)logY = sum f(n)log n + integral_1^Y B(t)dt/t; the latter <=Y. The prime reciprocal estimate bounds the Euler product O((log Y)^δ), proving the claim. This is a self-contained elementary upper bound via Chebyshev ψ(x)<<x; no unstated uniform sieve theorem is needed.

Combine the count with section 2: at most O_{c,k}(1) rows n in [N,2N] per D, and all D_k(n)<=Y are supported on one of the two fixed splitting sets. For Y=2N(log(2N))^α (up to a harmless larger fixed factor if α<0), the number is O_{c,k,α}(N/(log N)^{1/2-α}), which is o(N) when α<1/2. Summing dyadic ranges gives o(X) exceptional n<=X. This establishes the first density conclusion C for each fixed k.

## 6. Thin Kummer prime support on fixed index progressions

Fix odd c>0 with c>1. Choose a prime r|c. Let Q be any finite set of odd primes q not dividing 2c and not dividing v_r(c), and L=2 product_{q∈Q}q. If L|n, every p|A_n outside finitely many p|2cL satisfies that -c is an Lth power modulo p. For even n this forces splitting in K_2=Q(sqrt(-c)). For each q∈Q independently, p is either not 1 mod q, or it splits completely in K_q=Q(ζ_q,(-c)^{1/q}). The group of K_q/Q is AGL(1,q)=F_q ⋊ F_q^*, of order q(q-1): r is unramified in Q(ζ_q), so v_r(-c) is not a multiple of q there, and the qth-root extension has degree q. Full group follows from embedding in AGL and equal order. For c=3 this applies in particular to every q>3.

These K_q are linearly disjoint over Q as a collection, together with K_2. Proof by induction: K_q unramified outside primes dividing qc, and prior compositum + K_2 unramified at q. Every nontrivial Galois subfield of K_q ramifies at q. Indeed a nontrivial normal subgroup of AGL not containing the translation group must be trivial: its intersection with translation is trivial (translation has prime order), and any element with nontrivial multiplicative component has nontrivial commutator with some translation, contradicting normality. Thus a nontrivial quotient is either whole AGL or a quotient of F_q^*, the latter corresponding to a nontrivial subfield of Qζ_q, which is totally ramified at q. The whole field also ramifies at q. Intersection with prior compositum is Galois and unramified at q, hence trivial; finite Galois extensions with trivial intersection are linearly disjoint. This inductively gives product Galois group.

The proportion of excluded elements in each AGL factor is exactly 1/q: if the multiplicative component is identity (p≡1 mod q), a root exists exactly when the translation component is zero. Otherwise the q-power map on F_p^* is bijective, or equivalently the affine map has a fixed point. So the allowed prime set, enlarged by finitely many bad primes, has Chebotarev density
 δ_L = (1/2) product_{q∈Q}(1-1/q).
It satisfies the reciprocal-prime estimate in section 5. The primary reference is Lagarias and Odlyzko, Effective Versions of the Chebotarev Density Theorem, in Algebraic Number Fields (1977), pp. 409-464, Theorem 1.3 (https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf). Their fixed-field prime count, summed over the finitely many conjugacy classes, has error O_K(Y exp(-a_K sqrt(log Y))) plus a possible exceptional-zero term Li(Y^β_K) with β_K<1 fixed; partial summation gives ∑_{p<=Y}1/p=δ_L log log Y+O_K(1) on the allowed set. No growing-field uniformity or GRH is used.

Since removing finitely many primes does not spoil divergence of sum 1/q, δ_L can be made arbitrarily small by choosing a sufficiently large but fixed Q. For each α<1 choose Q so δ_L<1-α. Again apply section 5 count and section 2 per-kernel multiplicity, now on n divisible by L: in [N,2N] at most O_{c,k,L,α}(N/(log N)^{1-δ_L-α}) exceptional rows, o(N/L) since L fixed. Dyadic summation yields relative density zero on this fixed progression. For c=1, instead choose L=2^s. Any odd p|2^n+1 with L|n has ord_p(2) with 2-adic valuation at least s+1, so p≡1 mod 2^{s+1}. Its allowed prime reciprocal density is 1/2^s, also arbitrarily small. This completes C for positive odd c.

Finally if z^k|A_n, then z divides the maximal kth root y_n, so A_n/z^k>=D_k(n). Using the kernel lower bound gives the stated exclusion of all actual top-end kth power divisors. The argument does not exclude small or intermediate prime powers and cannot establish fixed-shift squarefreeness.

## 7. Attribution and scope

A direct literature search found Bérczes, Hajdu, Ostafe, Shparlinski, Multiplicative dependence in linear recurrence sequences, Canadian Mathematical Bulletin 68 (2025), 1278-1288, https://doi.org/10.4153/S0008439525000475. Their Lemma 2.1 uses Stewart's greatest square-free factor theorem and bounds rad(u(n)), a different object from D_2; their multiplicative dependence results also explicitly assume full integer multiplicative dependence, not merely quotient a square. We do not claim priority for the new elementary gap and sieve combination without more review. It also differs from previous near-square cofactor Pell obstructions and structured polynomial cofactor escape: no assumed sparse profile or near-square cofactor is used here.

AI-assisted mathematical research; independently audit before public use. Neither remaining fixed-shift case of Erdős #1102 is solved.


## 8. Extension: arbitrary fixed k, not just powers of two

Theorem B holds for every fixed integer k>=2, with the threshold
  0<κ<k/log_2(|c| B_k),  B_k=k product_{p|k} p^{1/(p-1)}.
For k=2^s, this agrees exactly with the previous statement. The same integer relation and elementary gap from section 2 still hold.

Here are all changes to the high-h denominator argument. For b_j=binom((k-1)/k,j)c^j with c odd, the numerator factors k-1-ki are coprime to every p|k. Consequently the p-valuation is exactly v_p(c)j -jv_p(k)-v_p(j!) for p|k; for p not dividing k, the binomial coefficient is p-integral by the complete residue block argument. (Thus c can only shrink odd denominators.) If 2|k, v_2(b_j)= -jv_2(k)-v_2(j!) as before. If 2 does not divide k, the numerator product has, for each power 2^a, between floor(j/2^a) and ceil(j/2^a) multiples. The absolute value of every numerator factor is <=kj, so after subtraction of v_2(j!), each nonzero difference is at most 1 and can only occur for a<=log_2(kj). In particular 0<=v_2(b_j)<=log_2(kj+1). This covers all k.

Write E_j=(j-1)n-h-v_2(b_j), and take J the first j>=1 with E_j>0. For h<=κ n^2/k, J<=h/n+3 for all sufficiently large n: choose j=floor(h/n)+3, so (j-1)n-h>n; if k odd, v_2(b_j)=O_k(log n)<n; if even it is nonpositive. As E_{J-1}<=0 (and J>=2 for sufficiently large h), E_J<=n+v_2(b_{J-1})-v_2(b_J)=n+O_k(log(J+1)), using the exact increment for even k and logarithmic bound for odd k. Every term T_j for j<J is 2-integral, though possibly has odd denominator. Define the monotone odd denominator bound
 A_j=product_{p odd, p|k} p^{j v_p(k)+v_p(j!)}.
Each previous term has odd denominator dividing A_J. Hence B_J (sum up to J) has exact 2-denominator 2^{E_J} and odd denominator dividing A_J; its distance from integers is at least 2^{-E_J}/A_J. Tail divided by this unit distance is
 <=2 |c|^{J+1} 2^{-n-v_2(b_J)} A_J
 <=2|c| (|c| B_k)^J 2^{-n},
where the second inequality uses v_p(J!)<=J/(p-1), and for k odd, v_2(b_J)>=0. Since J<=κ n/k+3 and κ below threshold, this goes to zero.

The second factor correction divided by the new unit distance is <=C_{c,k} 2^{E_J-(k-1)h} A_J, with log_2 A_J=O_k(J). For h>=n+C_0 and C_0 sufficiently large, J<=2 is impossible since E_2=n-h-v_2(b_2) has fixed second-coefficient valuation. For J=3, the exponent E_J-(k-1)h+log_2 A_J=2n-kh+O_{c,k}(1), at most a sufficiently negative constant for k=2 and tends to minus infinity for k>=3. For J>=4, E_{J-1}<=0 and the valuation bound imply h>=(J-2)n-O_k(log(J+1)). Therefore the exponent is at most
 n-(k-1)(J-2)n+O_k(J+log(J+1)),
which tends uniformly to minus infinity for all J>=4 in this range. Thus for high h the same nearest-integer contradiction holds.

For h<=n-C_2 but >=(1-1/k)n-O_{c,k}(1), the expansion in section 4 is unchanged. The first term after the leading integer, βc 2^h, has a bounded denominator dividing the odd part of k for large h. If noninteger, choose C_2 so large that all subsequent corrections together are smaller than half the least possible distance to an integer; this is possible uniformly because the first correction is O_{c,k}(2^{h-n}) and the others are o(1). If integer, subtract it, then use the previous small-but-nonzero deviation argument; k>=3 suffices for the ratio of the second displayed correction to the first to be o(1) (by n-kh<=-(k-2)n+O(1)). For k=2 use the exact cancellation treatment already given. In the transition h=n+d for bounded d, the first two terms together with the leading integer have a denominator bounded depending only on c,k,d, irrespective of n. If that sum is noninteger, the remaining corrections tending to zero cannot reach an integer. If integer, the third binomial term and second-series correction have identical signs, and later terms are smaller by O(2^{-n}) relative to their maximum; the remaining deviation is strictly nonzero and o(1). This proves the arbitrary-k extension.

Exact numerical sanity check (JS BigInt, no factorization assumptions) verified 101,978 products A_n^{k-1}A_m for c∈{-9,-7,-5,-3,-1,1,3,5,7,9}, k∈{2,4,8}, n=24,27,...,60, all m≡n mod k between n+k and min(1500, floor(0.8 k n²/log_2(2k|c|))). Binary-search integer kth roots found zero perfect powers. This only sanity-checks the argument; asymptotic proof is independent.


## 9. Local squareclass independence of entire square-root-length row blocks

For any fixed odd c nonzero and 0<γ<1, let N tend to infinity and H<=γ sqrt(N). For every nonempty subset of distinct rows n_i in [N,N+H] whose total index sum is even, the product ∏(2^{n_i}+c) is not a square, for all sufficiently large N uniformly over subsets. For c=3, the restriction on the index sum can be removed: if it is odd then the product is 2 mod 3. Thus the entire block of floor(γ sqrt(N))+1 distinct plus3 actual rows is linearly independent in Q^*/Q^{*2}. In particular their parity-kernel prime incidence matrix over F_2 has full row rank and at least that many distinct primes appear with odd valuation across the block. This implies independence modulo every power of 2 as well, by repeated division of the exponent vector after reducing a putative relation modulo squares.

Proof: write the subset size r, n_i=N+d_i, 0<=d_i<=H, Δ=∑d_i, A=(rN+Δ)/2 integral. Put
 F(t)=∏_{i=1}^r (1+c 2^{-d_i}t)^{1/2}=∑_{j>=0} b_j t^j.
Every coefficient b_j has denominator dividing 2^{(H+2)j} by the binomial denominator formula and multiplication, and absolute value at most (r|c|)^j: each weak composition of j among r summands contributes at most |c|^j and their number is at most r^j (choose a sequence assigning j labelled slots). These bounds also work for c any fixed nonzero integer. The positive square root of the product is S=2^A F(2^{-N}).

Let s=floor(r/2). For j<r/2, the term b_j 2^{A-jN} is integral since A-jN>=N/2 and the coefficient denominator exponent (H+2)j<r(H+2)/2<N/2 for all large N. Indeed r<=H+1 and r(H+2)<=γ^2 N+O(sqrt(N)).

If r is even, check j=s=r/2. If that term is noninteger, the partial sum through j=s has distance to any integer at least 2^{-(H+2)s} (earlier terms integral, A-sN=Δ/2>=0). The absolute tail from j=s+1 is <=
 2^{A+1} (r|c| 2^{-N})^{s+1}
by a geometric series, for sufficiently large N. Relative to the unit distance, this is <=2^{-N+rH+O_c(r log(r+1))}, tending uniformly to zero since γ<1, r<=H+1 and r log(r+1)=O(sqrt(N)log N)=o(N). Thus S noninteger.

In every remaining case all terms through s are integral. Some b_j with s<j<=r is nonzero: otherwise squaring the degree <=s truncation would give the polynomial ∏(1+c2^{-d_i}t) exactly (agreement through all coefficients of degree <=r), impossible since its r roots are all distinct, hence simple. Let J be the first such j. Its contribution has magnitude at least 2^{A-JN-(H+2)J} and at most 2^{A-JN+J log_2(r|c|)}. The latter is <=2^{-N/2+rH/2+O_c(r log(r+1))}=o(1), since J>r/2. The rest of the tail, divided by the former lower bound, is <=2^{-N+rH+O_c(r log(r+1))}=o(1) by the same geometric estimate. Consequently the departure from the integral leading sum is nonzero and has magnitude less than 1, so S noninteger. This covers all subsets with integral A. For c=3 and A half-integral, the product is congruent to ∏2^{n_i}=2^{∑n_i}≡2 mod 3, impossible for a square. Full block independence follows.

The quantitative independence claim is distinct from the finite pair-spacing result: it rules out arbitrary sizes of local squareclass relation, up to the entire block length. It does not imply that any row is squarefree, because a row can have both an independent parity kernel and an even prime valuation.
