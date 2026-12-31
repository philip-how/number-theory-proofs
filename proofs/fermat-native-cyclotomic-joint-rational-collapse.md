# Simultaneous rational residual collapse in power-of-two cyclotomic fields

31 December 2026. AI-assisted partial result for actual native repeated factors of 2^(2^k m)+1. It excludes a joint rational reconstruction profile at all nonowner local places, not individual local sources or arbitrary singleton owners.

## 1. Setup

Fix D=2^t with t≥3, d=φ(D)=2^(t−1)≥4, K=Q(ζ_D), z=ζ_D. Its ring of integers is Z[z], with integral basis 1,z,…,z^(d−1), and Φ_D(T)=T^d+1. Fix an integer a≥2 and actual odd prime p with p^h|a^d+1, h≥2. Since p is odd, a mod p has exact order 2d=D: its d-th power is −1, while a^(2d)=1, and all proper divisors of 2d divide d. Thus p≡1 mod D, p splits completely in K, and η=a−z is divisible by exactly one prime ideal P above p (its valuation is at least h). For every other prime Q above p, η is a Q-unit.

Choose an integral ideal I coprime to p, norm B, and a bounded integral ideal compensator J₀, coprime to p and norm κ, such that P^h I J₀ is principal. A fixed finite menu J₀ is enough for all sufficiently large p by finiteness of the ideal class group. Let W be a generator; multiply by a unit to balance it, so each archimedean conjugate of W has magnitude at most C_K(κ B p^h)^(1/d). Indeed the logarithmic unit lattice is cocompact in the hyperplane of sums zero; subtract a nearest fundamental-parallelepiped element from the centred vector of logarithmic embedding absolute values. This gives a bounded logarithmic error in every embedding, including conjugate pairs with their usual weights. Norm W=κ B p^h (positive in this totally imaginary field). The coefficient bound |w_i|≤C'_K(κ B p^h)^(1/d) in the integral power basis follows by inverting the fixed embedding matrix. Since W is a Q-unit at every Q≠P above p, V=η/W is a unit at those places. When I,J₀ are actual stripped factors, V is integral globally; the local statement does not require that.

Suppose a single reduced rational number r/s, with nonzero coprime integers r,s, s>0, p∤s, max(|r|,s)≤H, reconstructs V at EVERY nonowner local place:
   V≡r/s (mod Q^h) for every Q|p, Q≠P.
Here W is the chosen balanced generator, not a quotient modulo unrestricted global units. A root-of-unity correction in common at every place can be absorbed into W without changing its archimedean balance.

## 2. Exact global collapse

At all Q≠P, rW−sη≡0 mod Q^h. At P both W and η are divisible by P^h, so the same congruence holds automatically, even without a reconstruction assumption there. The distinct p-adic primes are pairwise coprime and their product is (p), so
    rW−s(a−z) ∈ p^h O_K.
Write W=Σ_{i=0}^{d−1} w_i z^i with integer w_i. The nonconstant coefficients of the left side are r w_1+s and r w_i for i≥2; each is an integer multiple of p^h. They have absolute value ≤C''_K H (κ B p^h)^(1/d). Hence if
    H (κ B)^(1/d) ≤ c_K p^(h(1−1/d)),                        (1)
for sufficiently small positive fixed c_K, all these coefficients vanish EXACTLY. Consequently r w_1=−s, w_i=0 for i≥2. As gcd(r,s)=1, r=±1. In particular W=±(u−s z) with u integer. We have u≠0, since otherwise Norm W=s^d is a p-unit, impossible. Taking norms gives
    u^d+s^d=κ B p^h.                                         (2)
Thus the joint local rational approximation forces a genuine two-term global generator, with no smallness assumption on a and no ordinary-prime hypothesis.

## 3. Square-corrected bank obstruction

If h is even and κ B is an integer square, (2) becomes u^d+s^d=y² for a nonzero integer y. Because d is divisible by four and u and s are both nonzero, setting x=|u|^(d/4), z₀=s^(d/4) gives x⁴+z₀⁴=y² with positive x,z₀. Fermat's classical right-triangle/infinite-descent theorem excludes this. Hence for every actual native owner with even h and square corrected bank norm, EVERY simultaneous rational reconstruction of the chosen balanced V has
   H > c_K p^(h(1−1/d))/(κ B)^(1/d),
in both low- and high-owner-height regimes. No ABC or prime distribution input.

For D=8, d=4, the class number of Q(ζ₈) is one: the Minkowski bound is (4/π)^2 (4!/4^4) sqrt(256)<3, so each ideal class has an ideal of norm 1 or 2. The only prime of norm2 is (1−ζ₈), since 2 is totally ramified and Norm(1−ζ₈)=2. Thus a principal generator exists for every P^h and we may take I=J₀=1, B=κ=1. In particular every actual square owner p²|2^(4m)+1 (m≥1) has a balanced integral generator W of P² whose canonical cofactor V=(2^m−ζ₈)/W cannot have a joint rational reconstructing fraction at the other three p-adic places of height below c p^(3/2). This is a pointwise obstruction to a particular multi-place residual profile, even for a singleton actual owner.

If κB is nonsquare, (2) is a necessary norm equation, not generally impossible. The argument also does not force the simultaneous rational fraction to exist under arbitrary actual square divisibility. In particular this is not a proof of fixed-shift squarefree infinitude in Erdős #1102.


## ABC exclusion of joint algebraic residual profiles at actual even and odd cyclotomic depths

Appendix to the simultaneous rational residual collapse in power-of-two cyclotomic fields (31 December 2026). This extends the same exact-coordinate argument to an algebraic numerator, rational denominator, then a fully algebraic fraction. It uses the named external independently verified rational ABC theorem. Unlike the quadratic one-place result, the exponent budget at h=2 is positive because d≥4. The assumption remains joint reconstruction at all nonowner p-adic places.

Use D=2^t, t≥3, d=φ(D)≥4, K=Q(ζ_D), z=ζ_D, η=a−z, native p^h, bank and bounded compensator W with Norm W=κ B p^h, chosen balanced, as in the preceding proof. Suppose a single fraction α/b with α∈O_K nonzero, house ≤H, and positive integer b≤H, p∤b, reconstructs V=η/W at every Q≠P over p modulo Q^h. No coprimality between α and b is needed.

As before Wα−bη is divisible by p^h O_K. The coefficient magnitudes of Wα are at most C_K H(κ B p^h)^(1/d), since the multiplication map and inverse embedding matrix are fixed. The nonconstant coefficients of Wα+bz are therefore exact multiples of p^h, with magnitude less than p^h whenever H(κ B)^(1/d)≤c_K p^(h(1−1/d)). Consequently
   Wα=u−bz,   u∈Z,
and taking norms yields u^d+b^d=κ B A p^h where A=Norm α∈Z_{>0}, A≤H^d. In particular u≠0, because b is a p-unit. If h even and κ B A is square then this is already impossible by Fermat's fourth-power theorem. Unlike the earlier rational case, there is no need to force α=±1.

More generally fix h≥2 and ε,η₀≥0 satisfying
    ε/d + 2η₀ < h(1−1/d)−1.                                  (3)
Assume B≤p^ε and H≤p^η₀. Then the exact coefficient smallness follows (ε/d+η₀<h(1−1/d)). Set g=gcd(u,b), x=|u|/g>0, y=b/g>0. Because p∤b, p∤g; since g^d divides κ B A p^h, k=κ B A/g^d is a positive integer. Thus
    x^d+y^d=k p^h,   gcd(x,y)=1,   k≤κ B H^d,   y≤H.
This is a primitive positive abc triple. Its radical is at most x y k p, and x≤(k p^h)^(1/d). Apply the named independently kernel-verified rational ABC theorem (Alpöge–Anonymous–Claude, pinned d4095ece07abc1a29b3b774a14932f72dc158b13, statements/AbcInequalityRationals.lean; Sutherland report https://math.mit.edu/~drew/alpoge-anon-claude/) in the fixed-increment form C≪_δ rad(ABC)^(1+δ). Taking logs and substituting the upper bound for x gives
    h(1−1/d)−1 ≤ (log_p k)/d + log_p y + O_{h,ε,η₀,d}(δ)+o(1)
                  ≤ ε/d+2η₀+O_{h,ε,η₀,d}(δ)+o(1).
Choose a sufficiently small fixed δ>0, contradict (3). Thus for every sufficiently large actual p, at every height, no such joint fractional reconstruction with rational denominator exists under (3). At critical h=2 this is the nonempty range ε/d+2η₀<1−2/d (for D=8, ε+8η₀<2).

For a general algebraic fraction α/β with both nonzero integral, both houses ≤H, and β a unit at all places above p, rationalize the denominator:
    b=Norm β>0,   α'=α·b/β∈O_K.
The norm product identity shows both b and the house of α' are at most H^d; p∤b. Therefore the previous result with H replaced by H^d excludes joint reconstruction under
    ε/d+2dη₀ < h(1−1/d)−1.                                   (4)
If H^d<p, the global p-unit condition on β is automatic because Norm β is a positive integer ≤H^d<p. In particular in critical h=2, (4) itself implies dη₀< (1−2/d)/2<1, so no extra denominator condition is needed. For D=8 and h=2, (4) becomes ε+32η₀<2, including empty-bank positive exponents η₀<1/16. This is a quantified pointwise obstruction to all sufficiently small joint algebraic residual representations of actual square owners, not just the norm-square subfamily.

The result still says nothing about arbitrary single-place sources or guarantees the existence of a small simultaneous representation. In particular it is not an actual fixed-shift squarefree-infinitude proof.
