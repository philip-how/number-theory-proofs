# High-index Fermat seeds: unconditional coindex corridor via shifted-prime lcm

Let F_s=2^(2^s)+1 for s≥2. This note gives an unconditional, simultaneous small-owner exclusion for a near-full-polynomial count of high indices; it is distinct from the prime-rank ray corridor. Write
  J(S)=log S log_2 S / log_3 S
for sufficiently large S. For every fixed η∈(0,1) and all sufficiently large S, there are ≫_η S^(1−η) distinct indices s∈[S/2,S] such that every prime q|F_s, hence every true square owner, satisfies
  q>c_η 2^(s+1) J(s).
Moreover the indices can be starts of consecutive blocks of length floor(log_2^base x)−O(1) (natural log_2 S scale), where x≈c_η J(S), throughout which every Fermat number has all prime divisors >c_η 2^s J(S). Here log_2^base denotes logarithm to base two, while log_j means iterated natural log.

## 1. Shifted-prime lcm estimate
Let L(x)=lcm_(odd prime ℓ≤x)(ℓ−1). Then
  log L(x) ≪ x loglog x / log x.
Indeed each prime power p^a dividing L(x) divides some ℓ−1 and hence ≤x. The contribution to log L from exponents a≥2, counting each such occurrence as log p, is O(sqrt(x) (log x)^2), negligible. For p≤x/log x at exponent one, all contributions total O(x/log x) by Chebyshev or PNT.

For p>x/log x, p|L(x) implies there exists prime ℓ=jp+1≤x with 1≤j<log x. For a fixed j in this range, use the basic two-linear-form upper-bound sieve on p and jp+1, giving
  #{p≤x/j: p and jp+1 prime} ≪ (j/φ(j)) (x/j)/log²(x/j) ≪ x/(φ(j)log² x).
Uniformity holds since j≤log x. The possible exceptional very small p below the sieve threshold contribute O(x^(1/2)) per j if desired, which is negligible after summing; or apply the uniform linear-form Selberg sieve from the [multicolor coindex note](fermat-native-prime-rank-multicolor-coindex-sieve.md) over an interval and sum dyadically. The singular series is bounded by an absolute constant times j/φ(j), since for p>2 exactly two forbidden residues occur unless p|j, and finitely small primes are handled separately. Multiplying by log x and summing over j≤log x gives
  ≪ (x/log x) Σ_(j≤log x)1/φ(j) ≪ x loglog x/log x.
The standard last sum bound follows from j/φ(j)=Σ_(d|j) μ²(d)/φ(d) and convergence Σ μ²(d)/(dφ(d)). Thus the claimed log L bound holds, without any unproved distribution hypothesis.

## 2. Actual native factors and the covering congruence
Every prime q|F_s has exact order 2^(s+1) of 2 mod q. In particular q≡1 mod 2^(s+1), and for s≥2 this means q≡1 mod8, so (2/q)=1. Euler's criterion then shows that the order divides (q−1)/2, yielding q=1+2^(s+2)k, integer k≥1. This is the familiar extra 2 in Fermat divisors.

Choose s≡−1 mod L(x), s large. For any odd prime ℓ≤x, Fermat's little theorem gives
  2^(s+2)≡2 mod ℓ.
Thus if 1≤k≤floor((x−1)/2), the odd integer 1+2k∈[3,x] has an odd prime divisor ℓ≤x, and
  1+2^(s+2)k≡1+2k≡0 mod ℓ.
Since s large enough that 1+2^(s+2)>x, this candidate is composite, not equal to the divisor ℓ. Hence all actual q|F_s satisfy q>1+2^(s+2)floor((x−1)/2)≫2^(s+1)x. No restriction on contact depth was used.

Take x=floor(c_η J(S)) for a sufficiently small positive constant c_η. Because x loglog x/log x≈c_η log S, section 1 yields L(x)≤S^(η/2) by reducing c_η. The number of s≡−1 mod L(x) in [S/2,S] is ≫S/L(x)≫S^(1−η), and all have s≫log x. Moreover J(S)≈J(s) uniformly on this dyadic interval. This proves the stated direct high-index bound.

## 3. Consecutive windows of actual Fermat rows
For the same starting s and any h≥0, every prime factor of F_(s+h) has form q=1+2^(s+h+2)k. Modulo an odd prime ℓ≤x,
  q≡1+2^(h+1)k.
The latter is odd and >1. If 1≤k≤floor((x−1)/2^(h+1)), it has an odd prime divisor ≤x, and the candidate q is composite exactly as before. For 2^(h+1)≤(x−1)/2, this floor is at least (x−1)/(2*2^(h+1)). Thus for every 0≤h≤floor(log_2^base(x−1))−2, simultaneously
  q>1+2^(s+h+2)floor((x−1)/2^(h+1)) ≥ 1+2^s(x−1).
This gives consecutive windows of length comparable to log x, hence to log_2 S, at ≫S^(1−η) starting indices. For each fixed h the bound also has the same coindex scale J(s+h), up to a factor depending h.

## Scope
The theorem excludes ALL primes, including any high-index isolated native Wieferich owner, up to the explicit corridor. It is not a proof that any F_s is squarefree, since its enormous size allows much larger square owners. The use of shifted-prime lcm is elementary and does not assume that owner primes or Fermat numbers are prime. No novelty or priority claim for the basic shifted-prime lcm estimate itself.

## 4. Uniform extension to every odd-rank row of each color
The proof is stronger than just the Fermat seeds. For any positive odd integer r, every prime q|2^(2^s r)+1 has the 2-adic valuation of ord_q(2) exactly s+1: its order divides 2^(s+1)r but not 2^s r. For s≥2, q≡1 mod8, so Euler's criterion again forces q−1 divisible by 2^(s+2), regardless of the odd part of its exact rank. The covering argument used only q=1+2^(s+2)k for some positive integer k, not r=1. Thus on each selected high index s, uniformly for EVERY positive odd r, the row 2^(2^s r)+1 has no prime factor below c_η 2^(s+1)J(s). The adjacent blocks in section 3 likewise hold for all odd ranks at once. In particular arbitrary inherited and native square owners alike lie beyond the same color-dependent absolute prime corridor. This is not a cutoff proportional to the unbounded full exponent 2^s r; the absolute bound depends on s alone.

