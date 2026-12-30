# Layerwise wild-companion transfer in fixed +1 rows

December 30, 2026. This strengthens the prime-multiplier +1 transfer of [finite-bank deeper companion capacity](actual-deeper-companion-finite-bank-capacity.md) by treating each genuine cyclotomic layer separately. In particular it constructs arbitrarily many distinct exact-once or repeated companion primes carrying nontrivial deeper wild orders at one *fixed actual exact-square owner*. The total aggregate can nevertheless have a cancelling first wild digit. It does not claim any of the new companions is a repeated factor.

## 1. Exact layer factorization and private prime ranks

Fix a seed n₀=2^s u with u odd. In the imaginary quadratic field E use
    z=i·2^(2^(s−1)) if s≥1, and z=√−2 if s=0.
Then bar z=−z, |z|>1, and z²=−2^(2^s) in both cases. Consequently
    N(1−z^u)=2^n₀+1.
Take an even class-group annihilator H as before (H=2 suffices in both fields). For each odd prime q dividing any row considered below, orient its prime ideal by 1−z^(ur) on the row n=n₀r. The two conjugate expressions sum to 2, so odd primes are split and uniquely oriented; the orientation agrees with the natural Gaussian or Q(√−2) factor up to a choice of conjugate at the initial parity. For every orientation choose γ_q generating 𝔮^H.

Let r be a prime congruent to 1 modulo 4u, excluding prime divisors of the fixed seed value M₀=2^n₀+1 (and sufficiently large compared with u). The seed factors retain their exact depths in M(r)=2^(n₀r)+1 by odd-power LTE. The factorization
    (1−z^(ur))/(1−z^u) = ∏_(d|u) Φ_(dr)(z)
is exact since r∤u, as is
    Φ_(dr)(z)=Φ_d(z^r)/Φ_d(z).
For d odd and dr>1,
    N(Φ_(dr)(z))=Φ_(dr)(z) Φ_(dr)(−z)
                 =Φ_(dr)(z²)=Φ_(2^(s+1)dr)(2).
The last identities follow by pairing roots of unity and the substitution of a 2-power into a cyclotomic polynomial of odd part dr. Each layer has only outside-seed prime factors, since the product of all layer norms is M(r)/M₀ and the seed primes retain their exact depths in M(r).

Every prime q dividing a layer is coprime to 2ur. In fact q=r cannot divide M(r) since r∤M₀ and 2^(n₀ r)+1≡M₀ mod r. If q|u, for sufficiently large r>q−1 its order cannot contain r; as q|M(r) this order divides 2n₀r, hence it divides 2n₀, and 2^n₀≡−1 follows by taking an odd r-th power, contradicting q outside the seed. The integer 2 never divides M(r). Since q does not divide the relevant conductor, reduction of the cyclotomic polynomial is separable with roots of exact order, and every such q has
    ord_q(2)=2^(s+1) d r.                              (1)
Thus distinct divisors d yield disjoint rational prime supports, and different large prime multipliers r give disjoint outside-seed supports, because gcd of their full row orders divides 2n₀. These are genuine actual prime factors, not implied square contacts.

## 2. Exact wild contribution for every layer

Mark a fixed finite nonempty set of seed prime factors p_i≥5, and write h_i=v_(p_i)(M₀), v_i=v_(p_i)(H). Work at the selected split p_i-adic embedding determined by 1−z^u, so z^u≡1 and bar z^u≡−1 modulo p_i. The orientation is preserved on all prime multipliers r under consideration, by 2^n₀r LTE and z^r≡z mod p_i (since r≡1 mod4u). All Φ_d(bar z) for d|u are p_i-units: their product is bar z^u−1, a unit, and the factors are integral. Put
    t_(i,d)=v_(p_i)( bar z Φ'_d(bar z) / Φ_d(bar z) ) ≥0.
This number is finite. For the chosen complex embedding with |bar z|>1, the logarithmic derivative is a sum of terms bar z/(bar z−ζ) over roots of Φ_d, each having positive real part. Hence the derivative is nonzero as an algebraic number, also in the split p_i-adic completion.

Writing r=1+4u k, observe that bar z^(4u)=2^(2n₀), so
    v_(p_i)(bar z^(r−1)−1)=h_i+v_(p_i)(k)
by LTE. Choose fixed integers K_i≥0 with h_i+K_i>max_(d|u) t_(i,d). Restrict to prime multipliers with v_(p_i)(k)=K_i for every i. Such multipliers have positive relative prime density in a fixed congruence class or finite union of classes modulo 4u ∏_i p_i^(K_i+1): choose a nonzero k digit at level K_i, avoiding the unique class making r divisible by p_i if p_i∤4u and K_i=0. This is possible at p_i≥5; r≡1 modulo all primes dividing 4u, and CRT makes the choices independent. The prime number theorem in fixed arithmetic progressions supplies the asserted positive density. All seed depths stay exactly h_i because r is not a seed prime.

At p_i denote W=h_i+K_i and Δ=bar z^(r−1)−1. Taylor expansion of the integral polynomial Φ_d at the unit bar z gives
    Φ_d(bar z^r)/Φ_d(bar z) −1
       = (bar z Φ'_d(bar z)/Φ_d(bar z)) Δ + O_(p_i)(p_i^(2W)).
Here the error is integral with valuation at least 2W, by the finite binomial expansion; the leading term has valuation W+t_(i,d)<2W. Thus its ratio is a principal unit with exact depth W+t_(i,d).

The algebraic integer Φ_(dr)(z) divides 1−z^(ur), and its norm is precisely the layer value in §1. Its oriented ideal consists of the actual primes q dividing that layer with their true rational depths e_q. Raising to H and conjugating yields, up to a global unit, the actual layer aggregate
    T_(i,d,r)= ∏_(q|Φ_(2^(s+1)dr)(2)) [barγ_q]^(e_q)
               = [ Φ_(dr)(bar z)^H ]
               = [ (Φ_d(bar z^r)/Φ_d(bar z))^H ].
In the corresponding local units modulo global units its unique principal-unit representative therefore has exact depth
    λ_(p_i)(T_(i,d,r))=h_i+K_i+t_(i,d)+v_i.             (2)
In particular at least one actual q in this layer satisfies
    λ_(p_i)([barγ_q]^(e_q)) ≤ h_i+K_i+t_(i,d)+v_i,
since otherwise the product would have larger principal-unit depth. This same actual q then has p_i-primary order at least p_i^j at every modulus p_i^(h_i+K_i+t_(i,d)+v_i+j), for every j≥1. There is one such q for each d|u, simultaneously on the same row, and they are distinct by (1). The choices may differ by anchor p_i, but if a given layer has only one prime factor that factor must meet every anchor bound. No independence of the individual prime factors is assumed.

As in the total-aggregate result, counting the positive-density prime multipliers r≤R and using q≤2^(n₀r)+1 gives ≫_(n₀,{p_i}) log Y/loglog Y actual distinct contributors q≤Y for each fixed layer and anchor, with the exact rank (1). In each row the full τ(u) distinct layer primes per anchor are obtained at once; the depth thresholds are fixed by the seed.

## 3. Unbounded same-row contributions at the first deeper layer of an exact square owner

A clean explicit family uses p=5 and s=1, so z=2i, ord_5(2)=4, w=v_5(2^4−1)=1. Choose
    u=5·ℓ₁···ℓ_b
with distinct odd primes ℓ_i≠5, ℓ_i not congruent to 1 modulo 5; for instance ℓ_i≡2 mod5 is possible in arbitrary finite quantity by Dirichlet. Then n₀=2u has 5-depth exactly h=2 by LTE. Every divisor d|u is squarefree with 5∤φ(d), including d=1. At the selected 5-adic embedding z≡1 (it has fourth-power order dividing 4 modulo 5 and odd u), hence bar z≡−1. For d>1 odd the reciprocal identity Φ_d(T)=T^φ(d)Φ_d(1/T), evaluated after differentiating at T=−1 where Φ_d(−1)≠0 modulo 5 (since the denominator is a unit as above), gives
    bar z Φ'_d(bar z)/Φ_d(bar z) ≡ φ(d)/2 mod5.
For d=1 the same formula follows directly from Φ_1(T)=T−1. Thus t_(5,d)=0 for all d|u. Choose K=0, i.e. r prime congruent to 1 modulo 4u with K_r=(r−1)/(4u) not divisible by 5. For all such sufficiently large primes r the actual 5-depth in M(r) remains exactly two, H=2 has v_5(H)=0, and by (2) each of the τ(u)=2^(b+1) distinct cyclotomic layers has aggregate of exact depth 2. Hence each layer has an actual distinct companion q with nontrivial 5-primary order modulo 5³, and equivalently this holds for its weighted natural Gaussian generator because H=2 is prime to 5. By increasing the number of chosen ℓ_i one forces arbitrarily many such same-row companions while 5 remains an actual exact-depth-two owner. These are exact exact-once or repeated factors, not extra square owners.

There is also an exact cancellation of their aggregate first wild digits. On this family put Δ=bar z^(r−1)−1, whose valuation is 2 (as 5∤K_r). Every layer has
    (T_(5,d,r)−1)/5² ≡ H · (φ(d)/2) · (Δ/5²) mod5
in its principal-unit representative, by the same Taylor calculation and H-th power expansion. All digits are nonzero, but their sum vanishes modulo 5, since Σ_(d|u) φ(d)=u and 5|u. Indeed the full outside-seed aggregate has valuation 2+v_5(r−1)=3 by the total source identity, because r−1=4u K_r and 5 divides u exactly once. It is therefore tame modulo 5³ even though every individual layer has exact nontrivial wild order there. This exact arithmetic family illustrates why a vanishing full aggregate does not imply that actual companion contributions are all tame. It is not a construction of singleton rows; the seed already contains 5² and may have other repetitions.

The proof is entirely classical (LTE, cyclotomic factorization, fixed arithmetic-progression primes, local Taylor expansion). Neither the layer count nor the cancellation supplies a prohibition on a general isolated depth-two owner, and fixed-shift squarefree infinitude remains open.
