# Simultaneous squarefree factorial prefixes in shifts much shorter than a cube root

AI-assisted proof note, 21 December 2026. All statements concern moving shifts depending on the prefix length. Nothing here proves infinitely many squarefree rows at a fixed shift or the existence of a fixed entirely squarefree translate.

Write Q=N!, a_0=0, a_j=j! for 1≤j≤N. For each prime p let ν_p be the number of distinct residues -a_j modulo p², and put V_N=∏_p(1−ν_p/p²).

## Theorem A: asymptotic for an entirely squarefree finite prefix

For every fixed θ>1/5−2/90935 with θ<1/5, if H=Q^θ, the number of integers 1≤c≤H for which every c+a_j is squarefree, 0≤j≤N, is (1+o(1)) H V_N. In particular there are ≫H/(log N)² such shifts. More generally the same count holds in any [Y+1,Y+H] with 0≤Y≤Q, uniformly in Y.

For p prime, j≥2p gives p²|j!, so ν_p≤min(2p−1,N+1); there are at most 2p−1 labels before 2p and the separate value a_0=0. Consequently 1−ν_p/p²≥(1−1/p)² and the product is positive. (The number of nonzero labels j=1..2p−1 is 2p−1, so this naive count alone would give 2p. The needed saving follows because for p≤j≤2p−1 all j! are nonzero multiples of p modulo p², at most p−1 values; for 1≤j≤p−1 at most p−1 further nonzero values. Including zero gives 2p−1.) Mertens' estimate gives V(z):=∏_{p≤z}(1−ν_p/p²)≫(log z)^−2. For z=N, ∑_{p>z}ν_p/p²≪1/log N by the usual prime count, so V_N=(1+O(1/log N))V(z).

Put R=∏_{p≤N}p²=exp(O(N)). CRT gives precisely H V(N)+O(R) shifts passing all p≤N. Fix Z=N^4. For each row and each N<p≤Z, the number of these CRT survivors having p²|c+a_j is H V(N)/p²+O(R): for each safe residue modulo R there is exactly one combined class modulo Rp². Summing over rows and primes loses O(H V(N)/log N+N Z R)=o(H V(N)).

It remains to remove survivors with some p>Z. It is enough to show that on any single interval [x+1,x+H], 0≤x≤2Q, the number of integers passing the squarefree test at all p≤Z but not actually squarefree is o(H/(N(log N)²)), uniformly in x. Here x=Y+a_j. We prove this by subtracting the actual squarefree count from an upper bound for the small-prime sieve.

For the latter, first remove p≤N by exact CRT in the single row; write v_0=∏_{p≤N}(1−1/p²). For N<p≤Z, apply the Bonferroni upper bound through pairs. If λ=∑_{N<p≤Z}p^−2, the resulting count is at most H∏_{p≤Z}(1−1/p²)+O(Hλ³+R Z²): local intersections on two additional primes have exact expected density under CRT, each with rounding error at most R; the omitted terms of the Euler product have total absolute value O(λ³). This elementary upper bound is uniform in the starting point.

For the actual squarefree count use Mayank Pandey, “Squarefree numbers in short intervals: explicit and formalized,” arXiv:2608.06682v1, Theorem 1.1 (https://arxiv.org/html/2608.06682v1#Thmtheorem1). Choose an allowed fixed ε>0 with θ_0=1/5−2/90935+ε<θ. The theorem gives (6/π²)h + O(h u^−σ) on [u,u+h] for h=u^θ_0, with fixed σ>0. For x≥H, tile [x+1,x+H] using integer starts u and blocks of length floor(u^θ_0)+1. Each block uses the inclusive theorem literally and differs in length from u^θ_0 by O(1). The terminal incomplete block has length O(Q^θ_0); the number of complete blocks is O(H/H^θ_0). Hence the total deviation is O(H H^−σ+H H^−θ_0+Q^θ_0)=O(H Q^−τ) for fixed τ>0. For x<H, the elementary summatory formula ∑_{n≤v} μ(n)² = (6/π²)v + O(√v), by Möbius inversion, gives the same conclusion after shrinking τ.

Subtract the two bounds. The difference is O(H/Z + Hλ³ + R Z² + H Q^−τ), and λ≪1/(N log N). After summing over N+1 rows, this is o(H/(log N)²). Every surviving shift from the previous paragraph passes the tests through Z on every row, so the removal is valid. The upper bound follows from CRT alone. This proves the asymptotic and the interval extension.

## Theorem B: exact prescribed mixed patterns at a short height

For some absolute θ<1/5 and δ>0, any prescribed subset B⊆{1,…,N} with |B|≤δN can be made exactly the set of nonsquarefree rows by shifts 1≤c≤Q^θ. The shift itself is squarefree. Every row in B has exactly one repeated prime, that prime occurs to exact valuation two, its size is between N³ and 2N³, and these primes are distinct. The claim is for all sufficiently large N. More precisely, for selected witness primes ℓ_j and d=∏_{j∈B}ℓ_j³, the number in the specified progression is (1+o(1))H V_N/d, uniformly over patterns and the choices described here.

For each j∈B choose distinct primes ℓ_j∈[N³,2N³] for which ℓ_j² divides none of the nonzero a_j−a_i (0≤i≤N, i≠j). Each difference has O(N) prime-square divisors in this interval, so for each j the excluded union is O(N²), less than the prime supply ≫N³/log N; avoiding prior choices costs at most N more. Force c≡ℓ_j²−a_j modulo ℓ_j³. This makes ℓ_j exactly depth two in row j and keeps its square out of every other row, including c. It remains to exclude every square p² for p∤d from every row.

We use a large-square estimate from Pandey, “Squarefree numbers in short intervals,” arXiv:2401.13981v2, §2.1, proof of Theorem 1.1 and equation (5), https://arxiv.org/html/2401.13981v2#S2.SS1. For suitable fixed θ<1/5 and η>0, uniformly for h≈u^θ and h u^−2η≪D≪sqrt(u), the number of integers v∈[D,2D] for which some integer b≥1 has bv²∈[u,u+h] is O(h u^−2η). This is the actual divisor estimate in that proof, not a deduction from its squarefree-count asymptotic. Shrink η if useful, so θ−2η>0. After summing dyadically, and since v²≫h in this range, the number of covered integers in such a block with a square divisor base v>P is O(h u^−2η log u), whenever P/(h u^−2η) tends to infinity.

Fix γ>0 with 3γ<θ and 2γ<θη. Take δ>0 so small that d≤Q^γ, since log d≤(9+o(1))|B|log N. Put H=Q^θ, Z=Q^(2γ), P=H Q^(−2γ). As previously, the initial CRT survivors through N count H V(N)/d+O(R), since d is coprime to R. For N<p≤Z, p∤d, each row contributes H V(N)/(d p²)+O(R). Their total is O(HV(N)/(d log N)+N Z R)=o(HV(N)/d) using 3γ<θ. For Z<p≤P, ignore initial restrictions: the total is O(N(H/Z+P))=o(HV(N)/d).

For p>P use the large-square estimate without any progression restriction. Rows with x=a_j<H have no such witness, because P²≫H. For H≤x≤Q, cover [x,x+H] by at most O(H/x^θ+1) local blocks with h≈u^θ and u≈x, allowing the last block to extend past the endpoint. Since u≥H, u≲Q and θ−2η>0,
h u^−2η ≪ Q^(θ−2η) ≪ P.
The per-row loss is O(H H^−2η log Q); the N-row total is o(HV(N)/d) since γ<2θη. Together with exact control at the ℓ_j, this proves the mixed-pattern statement.

## Elementary comparison

Without Pandey, one still gets an all-good prefix with c≪Q^(1/3)(log N)^(4/3). Take P=(Q log N)^(1/3), H=C P log N with C large. Initial CRT and conditional tail through Z=exp(N) leave (1−o(1))H V(N). For Z<p≤P, ignoring the other restrictions loses O(N(H/Z+π(P)))=O(P/log N). For p>P, write j!+c=bp², b≤(j!+H)/P². There are none if j!<H, for P²≫H. Otherwise for each b, the number of possible p is at most 1+H/(2 sqrt(j! b)); summing b then j gives O(Q/P²+NH/P)=O(P/log N), because ∑_{j≤N}j!≪Q. The two losses are smaller than the CRT main term ≫C P/log N for a sufficiently large absolute C.

## Prime banks and arbitrary exterior exact valuations

Theorem B works with pairwise disjoint finite banks A_j of exterior primes assigned to row j (empty banks are allowed; j=0 remains empty if c itself is to be squarefree). For every p assigned to j, require p²∤a_j−a_i for all i≠j, and prescribe any exponent e_p≥2; let d=∏_p p^(e_p+1)≤Q^γ. Replace the individual classes by c≡p^e_p−a_j mod p^(e_p+1). This enforces exactly e_p at its target and protects every other row from p². The rest of the proof is identical, provided all designated primes exceed N. The exact singular factor restricted to p∤d is asymptotic to V_N uniformly: (i) the local factors removed have p>N and ∑_{p>N}ν_p/p²≪1/log N, so even removing all of them changes the product by 1+O(1/log N); (ii) the restricted local count through N is unchanged. In particular, any chosen row can carry ≫N exterior primes of exact depth two while all other rows remain squarefree, by choosing a suitably small fixed constant fraction of N primes in [N³,2N³] and placing them all in its bank. Such choices can be spread arbitrarily across the rows. These row targets need not be pure squares.

## Stronger variants

A [positive square majorant](factorial-prime-shift-linear-exterior-bank.md#an-explicit-fifth-root-exponent-from-a-square-majorant) also gives the explicit range of Theorem A for the linear-size mixed patterns of Theorem B. The [prime-shift proof](factorial-prime-shift-squarefree-prefix.md) treats the all-good count among primes and prescribed finite products of distinct primes; the [linear-bank proof](factorial-prime-shift-linear-exterior-bank.md) combines prescribed prime-factor profiles with linearly many exterior witnesses, including a possibly exceptional character for a prespecified compatible bank.
