# Pointwise natural cofactor residue sources for actual dyadic +1 owners

Proof note, December 30 2026. The earlier [fixed odd shift cofactor-source theorem](dyadic-actual-own-row-cofactor-residue-order.md) assumes c>1. For c=1 both natural oriented fields are class-number-one, and the actual generator source reduces to a single rational coefficient. This yields pointwise nonidentity at all even depths except a rigorously sparse exceptional Pell-prime family, and a direct wild-companion assertion when the even-row depth-two tame source is trivial. No unrestricted square-owner exclusion.

## 1. Exact source identities

Let n≥1, M=2^n+1, and let p be an actual odd prime divisor with exact even depth h=v_p(M)=2d≥2. All q|M are odd. Write C=M/p^h. For each q choose an oriented prime generator in the appropriate class-number-one imaginary quadratic field, according to the prime ideal dividing the indicated element; denote it by pi_q, with norm q. In either field the oriented factor and its conjugate are coprime at every odd prime, because their difference or sum has prime support only 2. Reduction modulo the oriented pi_p^h is the rational residue ring Z/p^h (p split, degree1, unramified).

Even row n=2m: put X=2^m, K=Q(i), lambda=X+i, norm M. Choose pi_p=a+ib (integer a,b), oriented so pi_p|lambda, and write
  pi_p^h = U_h + i V_h,    U_h²+V_h²=p^h.
Both coefficients nonzero: if one vanished the generated ideal would be conjugation-invariant, impossible for a power of a single split prime. By unique factorization of ideals and class number1,
  lambda=unit * product_q pi_q^(e_q), e_q=v_q(M).
Conjugate and reduce modulo pi_p^h, using barlambda≡−2i and barpi_p^h≡−2i V_h (difference from pi_p^h). In the quotient G=(Z/p^h)^*/im{±1,±i}, the actual ordinary-cofactor generator product is
  S=[product_(q!=p) barpi_q^(e_q)]=[1/V_h].                 (1)
V_h is a p-unit since barpi_p is a local unit. If p is the sole repeated factor then all e_q=1 in this product.

Odd row n=2m+1: put X=2^m, K=Q(s), s=sqrt(-2), lambda=1−Xs, norm M. Choose pi_p=a+b s oriented with pi_p|lambda and write
  pi_p^h=U_h+V_h s,    U_h²+2V_h²=p^h.
Both coefficients nonzero for the same reason. Again lambda=unit * product pi_q^(e_q). Since lambda+barlambda=2 and pi_p^h+barpi_p^h=2U_h, conjugation/reduction gives in G=(Z/p^h)^*/{±1}
  S=[product_(q!=p) barpi_q^(e_q)]=[1/U_h].                 (2)
U_h is a p-unit. The use of lambda of norm M (rather than 2M) avoids a ramified-two factor; Q(s) has class number1 by Minkowski bound (discriminant -8, bound 2√8/pi<2), units ±1. The Gaussian field has class number1 and units {±1,±i}.

In particular, (1)–(2) are constraints on genuinely actual companions, not arbitrary values of a moving polynomial. In every case a nontrivial aggregate order implies at least one actual q!=p with nontrivial order of its conjugate generator residue (and for each primary order depth of S, some weighted companion order carries that depth).

## 2. Full source nonidentity at every even-row even depth

Here h=2d and V_h is even because pi_p^h=(pi_p^d)^2. Also 0<|V_h|<p^d since U_h nonzero. If (1) were trivial, V_h would reduce to ±1 or ±i mod p^h. The first is impossible by evenness and size: ±1 or ±(p^h−1) are the possible representatives in |V_h|<p^h, and the latter exceed p^d for p≥5. The second requires p^h | V_h²+1. Since V_h²+1≤p^h, equality would give (p^d)^2−V_h²=1, impossible for V_h nonzero. Thus S nonidentity for every even n, every actual even depth (no singleton or native assumptions).

At depth2 specifically V_2=2ab, U_2=a²−b² odd, U_2²+V_2²=p². Suppose the source is identity in the tame quotient (Z/p)^*/im Gaussian units, i.e. V_2≡±1 or ±i mod p. The latter would give U_2²≡1 mod p, and since U_2 odd, |U_2|<p, then U_2=±1 (the representatives ±(p−1) are even). But a²−b²=±1 forces one of a,b zero, impossible for prime p>2. Hence V_2≡±1 mod p. As V_2 is even, nonzero and |V_2|<p, we get |V_2|=p−1. Equivalently (|a|−|b|)²=p−|V_2|=1.

In this exact tame-trivial case the full aggregate order of S modulo p² and units is precisely p: V_2=±(p−1) and Q_p(V_2)=1, where Q_p(z)=(z^(p−1)−1)/p mod p (kills the finite Gaussian units, p odd). Thus Q_p(S)=−1!=0. The kernel of reduction from the full quotient to the tame quotient has order p. At least one actual q≠p has a conjugate generator residue of order divisible by p modulo the oriented pi_p² after quotienting units, and its exponent e_q is not divisible by p. Under singleton these exponents all equal one. This is an exact wild-companion restriction without generic nonvanishing hypotheses, in the tame-trivial sector.

## 3. Odd-row full source and exact depth-two exception

Now h=2d, write pi_p^d=A+B s so A²+2B²=p^d, A odd, B nonzero, and
  U_h=A²−2B²,   V_h=2AB.
Here U_h odd, 0<|U_h|<p^d. If (2) is identity modulo p^h and ±1, then U_h=±1 exactly by the size bound. The minus case gives p^d=4B²−1=(2|B|−1)(2|B|+1), coprime positive odd factors. A prime power is possible only |B|=1, p=3,d=1. The plus case gives
  p^d=4B²+1.
For d>1, Mihailescu's theorem (Catalan's conjecture, the unique difference of two nontrivial positive integer perfect powers equal to 1 is 9−8) excludes p^d−(2B)²=1, since 8 is not a square. Thus for EVERY odd row at genuine even depth h≥4, the full source is nonidentity pointwise. The only exceptions at even depth2 have p=3 or are the Pell-prime family below. (The native p=3 case can only have n=1 because ord_3(2)=2, and is not a depth-two contact there.)

At depth2, U_2=a²−2b², odd |U_2|<p. If U_2≡±1 mod p, its representatives in that range are ±1 and ±(p−1); only ±1 are odd. Thus tame identity in odd rows is equivalent to full identity and U_2=±1, with minus only p3. For p>3 the exceptional primes satisfy
  a²−2b²=1,  p=a²+2b²=4b²+1.
Let epsilon=3+2√2, the positive fundamental norm-one unit of Z[√2]. Classical Pell solutions (absolute values of a,b nonzero) give
  |a|+|b|√2 = epsilon^k, k≥1.
Write A_j+B_j√2=epsilon^j, A_j=(epsilon^j+epsilon^(-j))/2, B_j integral. Then
  p=A_(2k).
If k has an odd divisor e>1, A_(2k/e) divides A_(2k) by the elementary odd-multiple Lucas/Chebyshev divisibility: for odd e, (z^e+z^(-e))/(z+z^(-1)) is an integer polynomial in z+z^(-1). Both factors are >1 because strictly increasing A_j and A_(2k/e)≥A_2>1. Thus primality forces k=2^j for some j≥0. In particular all exceptional p>3 belong to the sparse sequence
  p=A_(2^(j+1)), j≥0, if prime.
The condition is necessary, not a claim these terms are prime or Wieferich, or actual owners.

The size A_l>epsilon^l/2 gives O(loglog(3Y)) such candidates p≤Y. For native odd-exponent rows with n≤X and p²|2^n+1, p≤sqrt(2^X+1). Each p has a unique possible native n=ord_p(2)/2. Hence at most O(log(2X)) such rows over ALL heights can have a trivial source at an exact depth-two native p>3. All other native rows have pointwise nontrivial companion residue order at every even depth; even rows have this unconditionally without exceptions. This is a density-zero exceptional profile only, not a squarefree recurrence theorem.

We can also exclude full order two in the odd field outside identity at any even depth: it would give U_h²≡±1 mod p^h, and 1≤U_h²<p^h with U_h²+1≤p^h. The +1 case forces U_h²=1 (identity), the −1 case forces U_h²+1=p^h, impossible difference of squares since h even. Thus every nontrivial odd-row full aggregate order is at least 3.

## 4. Native prime-rank restrictions on the Pell exception

Assume a trivial odd depth-two source at native rank 2r with r>3 prime. With the above j we have the exact recurrence
  B_(2^j)=2^j B_1 product_(i=0)^(j−1) A_(2^i)
          =2^(j+1) product_(i=0)^(j−1) A_(2^i),
  p−1=4 B_(2^j)^2.
All A_i odd, so v_2(p−1)=2j+4. Since r|p−1, r divides some earlier A_(2^i), i<j; i=0 gives only r=3. Hence i≥1, j≥2 and r²|p−1. In particular p≥2^(2j+4)r²+1≥256r²+1 and index (p−1)/(2r)≥128r.

In the finite field F_r or its quadratic extension according to whether 2 is a square, reduce epsilon=3+2√2. If r|A_(2^i), its Binet formula gives epsilon^(2^(i+1))=−1, so epsilon has exact order 2^(i+2)≥8. The Frobenius action on epsilon is epsilon if (2/r)=1 and epsilon^(-1) if (2/r)=−1 (norm-one unit). Thus 2^(i+2) divides r−(2/r). If (2/r)=−1 then r≡−1 modulo8, contradicting (2/r)=+1 by the quadratic supplementary law. Hence r≡1 mod2^(i+2), in particular r≡1 mod8.

Consequently for every native depth-two owner at odd prime rank r>3, its actual full cofactor source is nonidentity whenever r≡3,5,7 mod8, or v_r(p−1)=1, or p<256r²+1. Even without primality of n, every odd prime r>3 dividing native odd rank n must satisfy r≡1 mod8 if the exception occurs (since r divides p−1 and same predecessor argument); if n is squarefree odd then n²|p−1. These are direct arithmetic restrictions on actual native sources, not exclusion of arbitrary p².

No assumption on the distribution of companion residues, or that a nontrivial source is impossible for a squarefree ordinary cofactor, is made. Even at a singleton repeated owner, one ordinary prime could in principle carry the entire aggregate residue order.

## 5. A small-order exclusion for the full companion product

Retain the notation and hypotheses above, and suppose p>3. Put U+iV=(A+iB)^2 in the Gaussian case, or U+V√−2=(A+B√−2)^2 in the other case, where A+B√−δ=π_p^d. Thus U=A²−δB², V=2AB, and p^h=U²+δV². Neither A nor B vanishes: otherwise the element π_p^d would be associate to its conjugate although the two prime ideals are distinct. Neither p|U nor p|V, for then the norm relation forces p to divide both, contradicting primitivity.

In the Gaussian case, the full companion product cannot have order two either. Otherwise V² lies in μ4 but cannot equal ±1 modulo p^h, since that would put V itself in μ4. Hence V²≡±i, so V⁴≡−1 and U²≡−V² give (UV)²≡1 modulo p^h. The only square roots of 1 are ±1 at odd prime powers. Because |UV|≤p^h/2 and p^h>2, this would force UV=±1 as an integer, impossible since V is even.

The full companion product S cannot have order three in either quotient. Indeed, reduction to the tame quotient has p-power kernel, so an element of order three remains of order three after reduction (p>3).

For the odd row, S=[1/U] modulo ±1. If its order is three, U³≡±1 modulo p^h with U not congruent to either ±1 modulo p. Factoring U³∓1 thus shows that p^h divides U²+U+1 or U²−U+1. Yet 2V²=8A²B²>|U|+1, since A²,B² are positive integers and |A²−2B²|≤A²+2B². Both candidate factors are positive and strictly less than p^h=U²+2V². This is impossible.

For the even row, S=[1/V] modulo μ4, so V³ is congruent to a fourth root of unity modulo p^h. If V³≡±1, V not congruent to ±1 modulo p implies that p^h divides V²+V+1 or V²−V+1. Here A,B have opposite parity because p^d=A²+B² is odd, and consequently
  U²=(|A|−|B|)²(|A|+|B|)² ≥ (|A|+|B|)² > |V|+1.
Both positive factors are therefore smaller than p^h=U²+V².

Otherwise V³≡±i (using the embedded residue of i). Then V has order twelve modulo p^h: its order divides twelve, is divisible by three from the quotient, and has 2-part four since its cube has order four. Thus V^6≡−1. Since V²+1 is a unit modulo p (otherwise the tame quotient would have trivial image), factoring V^6+1 shows that p^h divides V⁴−V²+1. Now V²≡−U² modulo p^h gives
  0 ≡ U⁴+U²+1 = (U²+U+1)(U²−U+1) (mod p^h).
Their difference is 2U, a unit modulo p, so one factor must contain all of p^h. But V²=4A²B²>|U|+1, making both positive candidate factors smaller than p^h. Contradiction.

This excludes full order three, not arbitrary companion orders. In particular, in either parity the nontrivial full companion product has order at least four, using the exclusion of order two. The statement is about the all-companion product at an actual even-depth owner; it does not exclude a singleton repeated owner.
