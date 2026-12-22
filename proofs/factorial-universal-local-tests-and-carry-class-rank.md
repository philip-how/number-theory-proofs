# Sparse universal quadratic tests and large carry-class banks at factorial square owners

AI-assisted proof note, 22 December 2026. This is an unconditional construction of a single small factorial divisor that imposes simultaneous quadratic local obstructions on every actual exterior square owner. It gives many independent signed carry classes, with a uniform lower bound on the size of *every nontrivial class in their span*. It is not a fixed-shift squarefree-infinitude theorem.

## 1. A subpolynomial-size discriminant cutoff from a small universal test divisor

**Lemma.** For every sufficiently large Z there is a positive integer B_0 divisible by 16, supported on primes at most 16Z, with

    log B_0 ≪ log Z (loglog Z)^2,

such that for every signed squarefree integer D≠1, 0<|D|≤Z, the primitive quadratic character of Q(sqrt(D)) has χ_D(q)≠1 for at least one q|B_0.

We use the standard primitive-character multiplicative large sieve (Iwaniec–Kowalski, Theorem 7.13; also stated in Lemma 3.4 of [Smooth numbers in arithmetic progressions to large moduli](https://www.cambridge.org/core/journals/compositio-mathematica/article/smooth-numbers-in-arithmetic-progressions-to-large-moduli/D8E4EE07BDAA6D41CCD8C5455D81CD7A)). Put L=log(4Z). Every character in the lemma has conductor ≤4Z. All characters considered below are nonprincipal. For Y=exp(ℓ), C log L≤ℓ≤L, let S be the primes in [Y/2,Y], s=|S|≍Y/log Y. Take d=ceil(2L/ℓ)+1. The dth power of Σ_{q∈S}χ(q) is a character sum over integer prime products m≤M=ceil(Y^d) with coefficients a_m counting ordered products. Unique factorization gives a_m≤d!, Σa_m=s^d, Σa_m²≤d! s^d. The sieve bound is

    Σ_{f≤4Z} f/φ(f) Σ_{χ mod f primitive} |Σ_m a_m χ(m)|²
          ≪ (M+(4Z)²) d! s^d.

Since M≥(4Z)², the number of exceptional primitive characters with |Σ_{q∈S}χ(q)|>s/2 is bounded by O(4^d d!(Y/s)^d). Its logarithm is O(d log L)=O(L log L/ℓ) with an absolute constant, uniformly in these stages. Any nonexceptional character has χ(q)=1 on at most 3s/4 primes in the pool; the assertion includes zeros, since χ is real.

Now use geometrically increasing scales ℓ_j=2^j C log L up to the last ℓ_J≤L, so ℓ_J>L/2. At stage zero, sample O(L) primes from the first pool with replacement. For each nonexceptional character the probability that all samples have value 1 is at most (3/4)^k after k samples. There are O(Z) target characters, so a union bound shows some sample kills all nonexceptional characters simultaneously. Keep only the unresolved targets; they belong to the exceptional set from this stage, whose cardinality has logarithm O(L log L/ℓ_0).

At each later stage j, sample O(1+L log L/ℓ_{j−1}) primes from the new pool. The same union bound kills all of its nonexceptional characters among the remaining targets. The new remaining set belongs to the new exceptional set. Thus the total logarithmic cost of the first stage is O(L log L); each subsequent stage costs O(L log L) because ℓ_j=2ℓ_{j−1}. There are O(log L) stages. At the end only L^{O(1)} targets remain. For each such real nonprincipal character of conductor f≤4Z, a uniformly chosen integer m≤16Z has χ(m)=1 with probability at most 1/2+f/(16Z)≤3/4, by full periods. A final O(log L) random integers therefore eliminate every remaining target at logarithmic cost O(L log L).

Take B_0 to be 16 times the product of all selected integers and primes, or 16 times the radical of that product. If a selected composite integer has character different from 1, at least one of its prime factors has character different from 1. The choices are existential and can also be made by finite search. The total cost and support prove the lemma.

For arbitrary fixed δ>0 choose a sufficiently small κ=κ(δ)>0. Applying the lemma with

    Z=exp(κ log n/(loglog n)^2)

gives B_0≤n^δ and all its primes ≤16Z=n^{o(1)}. In particular B_0 divides n! for large n, with ample unused factorial valuation at every prime in its support. This substantially differs from requiring all primes up to a small consecutive cutoff to split.

## 2. True co-divisor carries realizing the obstruction

Fix nonzero integer c. Let p>n be an actual owner p²|n!+c. Fix a scale H satisfying n≤H≤p (a constant factor in H is immaterial). Choose b≥0 such that B=B_0·2^b has A=p²/B in (H/4,H/2] (possible if B_0≤n^δ with δ<1, since p²/B_0>H/2). Let t be any integer in [5A/4,7A/4]. Then the central carries

    K_t=B t−p²,   p²/4≤K_t≤3p²/4

are positive odd integers and coprime to B. Whenever Bt divides n!, let F_t=n!/(Bt). At polynomial owner heights F_t tends to infinity. Writing the actual quotient Q=(n!+c)/p²=F_t a+R_t with 0≤R_t<F_t gives p²R_t=F_t(Bt−a p²)+c; since Bt/p²∈[5/4,7/4] and |c|/(p² F_t)→0, necessarily a=1. Thus each K_t is the true canonical carry at the exact factorial co-divisor F_t.

For every finite subcollection of these labels, consider the signed rational squareclass of ∏(-K_t). For every odd q|B_0 this product is congruent to p^{2m} modulo q, where m is the number of labels, hence a unit square. At 2 the product is 1 mod 8, since B_0 is divisible by 16 and p is odd. Its signed squarefree representative D has χ_D(q)=1 at every q|B_0. By §1 it is either 1 or |D|>Z. Therefore the F_2-span of the signed carry classes has no nontrivial class of absolute representative ≤Z. The same statement holds if one includes complementary classes represented by (2p²−Bt)/2, since those are positive odd integers congruent to p² modulo each odd q|B_0 and modulo 8. No generic residue distribution or abc is used.

## 3. Rank of the bank

First choose H=n. Then t≤7n/8, so t divides n!, and the valuations of B and t fit simultaneously: B_0 has subpolynomial support with exponents O(log n), b=O(log p), and each label contributes at most O(log n) exponents. This holds uniformly for p≤n^A for any fixed A, and also for log p≤c_0 n with a fixed sufficiently small c_0>0, since v_2(n!)=n−O(log n) and b≤2log p/log 2. The same F_t→∞ then holds. There are T=Θ(n) labels.

For each possible positive squarefree D with K_t=D y², reduction modulo B yields the unit-root congruence D y²≡−p² mod B. A square-root equation in units modulo B has at most 2^{ω(B)+1} roots (at odd prime powers at most two, at powers of two at most four). Since y<p and B≥2p²/H>2p for H=n<p, each root class gives at most one y, hence one t. Here ω(B)=ω(B_0)≤O(log n/loglog n)=o(log n), independent of b. Thus the T labels give n^{1−o(1)} distinct signed classes, hence rank ≥(1−o(1))log_2 n. All their nontrivial products have the uniform lower bound from §2.

There is a linear-in-label-count lower bound when p≤n^(3/2−ε), for any fixed ε>0. If q>n and q²|K_t, write K_t=s q² with s≤p²/n². Then s q²≡−p² mod B, a unit relation. Since q<p<B, each fixed s permits at most 2^{ω(B)+1} possible q. Each such pair determines t. The number of labels with such a repeated large prime is therefore n^{o(1)}(p/n)²=o(n).

For q≤n, q∤B, the sum of its valuation log mass over all T consecutive labels is at most (T/(q−1)+2log p/log q)log q, because each q^a divisibility specifies one congruence class in t. Summing by the elementary prime estimate Σ_{q≤n}log q/(q−1)=log n+O(1) and π(n)≪n/log n gives ≤T log n+O(n). All labels have log K_t=2log p+O(1). Discarding the o(n) bad labels removes o(n log n) mass. The remaining large-prime mass (now exact-once) is ≥T(2log p−log n)−o(n log n). Each label contains at most 2log p+O(1) log mass, so at least (1/2−o(1))T labels have an exact-once prime q>n. Each such prime divides one label only: q∤B and any two labels differ by less than n. Hence those signed squareclasses are linearly independent, proved by their private parity coordinates. The rank is Ω(n), while every nontrivial member of the entire span has absolute representative >exp(κ log n/(loglog n)^2).

## 4. Extending linear rank beyond the near-row corridor

In fact fix any A_*<(3/2)exp(2/3), and assume n<p≤n^{A_*}. Choose H=max(n,p^(2/3+η)) for sufficiently small fixed η>0. Then H<p, u=log H/log n≤max(1,(2/3+η)A_*)<2. Use the same B and central interval for t as §2, of length T=Θ(H), with t≤H. Retain the n-smooth labels (all their prime factors ≤n). All such labels divide n!/B: at primes q>n^{u/2} their valuation is at most one and none is in B_0; at q≤n^{u/2} the factorial valuation is ≫n^{1-u/2}, dominating B and t's logarithmic valuations. At most

    T Σ_{n<q≤H}1/q + O(π(H)) = T(log u+o(1))

labels have a prime >n (by the elementary prime reciprocal sum and H≥n). Thus the retained count is at least (1−log u−o(1))T.

For q>H, the same unit-root argument counts labels with q²|K_t by O(2^{ω(B)+1}(p/H)²)=o(H), since H≥p^(2/3+η). Small-prime log mass over even the entire central interval is ≤T log H+O(H), by the congruence count above and log p/log H bounded. Thus after discarding bad labels, the retained large-prime log mass is at least

    T[2(1−log u)log p−log H]−o(H log n).

This is positive by a fixed factor of T log p: if H=n then u=1; otherwise log H/log p=2/3+η, and A_*<(3/2)exp(2/3) permits η sufficiently small that 1−log u>1/3+η/2 uniformly. Every large q>H with exact valuation one is private to one label (differences in t are <H). The same argument therefore gives rank Ω(H) with the universal minimum class cutoff. These are genuine factorial-origin structural constraints at each actual exterior square owner; none excludes the owner itself.

## 5. Power-of-two incomplete inverse-square sums enlarge the rank range

The elementary large-square label discard in §4 can be improved using the large power of 2 already present in B. Choose δ≤0.001 in the construction of B_0 and let

    β=16/25, H=max(n,p^β), B=B_odd·2^b≍p²/H, B_odd≤p^0.001,

with the same central interval as before. For fixed A_*<exp(1−β/2)/β≈3.084, suppose n<p≤n^{A_*}. Then u=log H/log n≤max(1,βA_*)<2; the retained n-smooth labels are still valid and have count ≥(1−log u−o(1))T.

We claim only o(H) of all central labels have q²|K_t for some q>H. Set a small fixed ε_0=1/10000 and Q_max=p H^(−1/2) p^ε_0. For q>Q_max the same unit-root count bounds bad labels by at most 2^{ω(B)+1} p²/Q_max²=H p^(−2ε_0+o(1))=o(H). For q between H and Q_max, divide into O(log p) dyadic intervals [Q,2Q] (with truncation at endpoints). Enlarge prime q to all integers coprime to B. The relation K_t=s q² implies

    s ≡ −p² q^(−2) mod B,   1≤s≤p²/Q².

Because p²/Q²<B for Q≥H, a q specifies at most one possible s in this interval and hence at most one label. Apply the classical Erdős–Turán discrepancy inequality to the fractional residues −p² q^(−2)/B mod 1, with frequency cutoff K=floor(2^(b/16)). The expected interval count is O(Q·p²/(Q² B))=O(H/Q). The discrepancy is O(Q/K+Σ_{1≤a≤K}|S_a|/a), where

    S_a=Σ_{q in the interval, gcd(q,B)=1} exp(2πi (−p² a q^(−2)/B)).

Here is an elementary double-difference estimate for these sums. Put k=ceil(b/3), M=B_odd·2^k and J=floor(2^(b/8)). Whenever Q lies in the specified range, write β'=log H/log p. The existence of such Q implies .64≤β'≤2(1+ε_0)/3. Then M J≪Q with polynomial margin, since its p-exponent is at most 0.001+(11/24)(2−β')<.64. Extend the summand by zero outside its interval and to nonunits. The standard Cauchy–Schwarz differencing inequality at shifts Mh, 1≤h≤J, gives

    |S_a|² ≪ Q²/J+(Q/J)Σ_{h≤J}|C_h|,

where C_h is the shifted self-correlation. Apply it again to each C_h with the same shifts. The unit condition is unchanged by M and the intersection of interval supports is an interval. The odd-modulus phase disappears from the second mixed difference. Modulo 2^b the identity

    (q+M(h_1+h_2))^(−2)−(q+Mh_1)^(−2)−(q+Mh_2)^(−2)+q^(−2)
         ≡ 6 M² h_1 h_2 q^(−4)

holds for odd q, because all third and higher Taylor terms vanish as 3k≥b. Thus the second correlations have phase equivalent by CRT to e_{2^(b−2k)}(6a' h_1 h_2 q^(−4)), where a' is a times a 2-adic unit. Complete sums over odds modulo 2^(b−2k) vanish: fourth powers of odd units modulo 2^m are precisely 1 mod 16 (m≥4), with equal-sized fibres, and v_2(6a' h_1h_2)≤5b/16+1 < b−2k−4 for large b. Including the unchanged coprimality with B_odd, the complete period B_odd·2^(b−2k) also has zero sum. Incomplete second correlations therefore have absolute value O(B_odd·2^(b/3)). These two differencing inequalities yield

    |S_a|/Q ≪ J^(−1/4)+(B_odd·2^(b/3)/Q)^(1/4)

uniformly in the indicated frequencies.

Since 2^b≍p²/(H B_odd), the first term saves at least p^((−(2−β'−.001)/32)); the second saves at least p^(−(2β'−1−.001)/6), and 1/K saves at least p^(−(2−β'−.001)/16). Each saving exponent strictly exceeds 1−3β'/2+ε_0, the exponent of Q_max/H, by a fixed positive margin on [.64,2(1+ε_0)/3] whenever that latter exponent is nonnegative. Consequently the discrepancy is o(H/log p), uniformly in each band. The O(log p) bands and the volume bound give o(H) labels in total. If Q_max<H the previous direct root count already suffices.

Now repeat the retained-label mass argument of §4. The coefficient 2(1−log u)log p−log H is positive by a fixed factor of log p, since if H>n the condition is 1−log u>β/2, ensured by A_*<exp(1−β/2)/β; if H=n, it is immediate. The remaining large exact-once primes q>H still give private parity coordinates. Thus the rank bound Ω(max(n,p^(16/25))) holds throughout this enlarged polynomial range, with the same universal minimum class cutoff. The proof is an exact carry-class construction, not a square-owner nonexistence argument.
