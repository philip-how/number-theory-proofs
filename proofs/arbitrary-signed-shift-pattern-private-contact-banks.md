# Arbitrary finite signed shift AND index patterns with private reciprocal banks

*AI-assisted research note related to Erdős #1102. No priority claim.*

This removes the squareclass compatibility restriction from the [signed odd-depth nonresidue bank theorem](prime-index-odd-depth-nonresidue-banks.md), §§5–7, for ANY fixed finite pattern of signed shifts after a bounded translation. It includes arbitrary signed shifts at one common exponent and arbitrarily prescribed consecutive exponent rows in a fixed arithmetic progression. The common parameter is prime; actual translated exponent indices need not be prime.

Fix a≥2,H≥1 and a finite nonempty list of labels (Δ_i,c_i,ε_i), where Δ_i≥0 integer, c_i≥1 integer and ε_i∈{−1,+1}. Assume just that the signed scaled labels

    k_i=ε_i c_i a^{Δ_i}

are pairwise distinct. (If not, two original labels become equal up to a fixed power of a, so privacy outside a is impossible.) Set C_i=∏_{p|a}p^{v_p(c_i)}. For any sufficiently large integer t, take old menu base A=a^H and shifted target a^{t+Δ_i}c_i of sign ε_i. Its base-supported part is a^{t+Δ_i}C_i. With X=a^{t−H}, the character-defining signed number is exactly

    B_i(t)=ε_i a^{t+Δ_i+H} C_i (1+k_i X)(1+a^{2H} k_i X).

Then for every sufficiently large t the classes B_i(t) are independent in Q^*/Q^{*2}. More strongly, every nonempty subset product escapes any fixed finite set of squareclasses as t→∞.

Indeed the factors for each label correspond to an edge k_i→a^{2H} k_i in the set of nonzero signed integers. The ambient graph is a union of disjoint paths: for each sign and multiplicative orbit of a^{2H}, absolute magnitude strictly increases along these directed edges, with at most one predecessor and one successor per vertex. Distinct signed scaled labels give distinct edges, with no cycles. Thus in any nonempty finite subset of edges some vertex occurs once, giving an integer linear factor 1+κ X with root occurring exactly once in that subset product. For every other linear factor 1+λ X, λ≠κ, their value gcd divides the fixed nonzero integer λ−κ (subtract λ times the first from κ times the second). All prefactors of the subset product lie in a fixed finite set of squareclasses as t varies, since the only t-dependence is a power of a. Consequently if the subset product belongs to a prescribed fixed finite set of squareclasses, any odd valuation in |1+κ X| is supported on a fixed finite prime set (prime divisors of these determinants and finitely many prefactor/prescribed squareclasses).

Thus |1+κ X|=d y² for d in a fixed finite set of positive squarefree integers. For X large this is |κ| X+sgn(κ). Split t−H=3j+b, b∈{0,1,2}, obtaining the nonsingular elliptic integral equation

    d y²=|κ| a^b (a^j)^3+sgn(κ).

Siegel gives finitely many integral (a^j,y) for each d,b, since the cubic has three simple roots (constant nonzero). Hence only finitely many t. Take the prescribed squareclass set to be the identity and union over all nonempty subsets, proving independence outside finitely many t.

## Actual private banks

Choose any sufficiently large common t, including in a prescribed infinite arithmetic progression. Apply the prior signed compatible-menu theorem, since all B_i(t) independent implies the no-odd-subset-square condition. For every prescribed positive integer bank size J_0 and finite forbidden pool, there are J_0 distinct odd primes per label, pairwise distinct across labels, a common even modulus L and reduced class u mod L. At every sufficiently large prime n≡u mod L these primes have fixed positive odd valuations h in

    (a^H)^n+ε_i a^{t+Δ_i} c_i
      =a^{t+Δ_i}(a^{H n−t−Δ_i}+ε_i c_i),

hence the same depths in the displayed fixed-shift rows N_i=Hn−t−Δ_i, and (p/n)=−1. At every sufficiently large prime m≡u^(-1) mod L they have the same exact depths and (p/m)=−1 in

    (a^{t+Δ_i} c_i)^m+ε_i a^H.

The two prime-parameter classes have relative prime densities 1/φ(L). Exclude primes dividing H a ∏ c_i and all primes at most 2+max_{i,j}|k_i−k_j| before applying the theorem, in addition to any prescribed finite pool. As always, each h=1 or odd≥3 at a common Wieferich prime for its pair, thus common for a,c_i since q_p(a^H)=Hq_p(a) and q_p(a^{t+Δ_i}c_i)=(t+Δ_i)q_p(a)+q_p(c_i).

Every selected prime is private to its label in both families. For original rows, simultaneous contact in the menu values would force p|a^t(k_i−k_j), impossible. For reciprocal rows, simultaneous contact implies (a^{Δ_i}c_i/(a^{Δ_j}c_j))^m=ε_i/ε_j modulo p. Since m odd, multiplying the ratio by ε_i/ε_j gives (k_i/k_j)^m=1. Its order divides both m and p−1, and the nonresidue (p/m)=−1 excludes m|p−1. So k_i≡k_j mod p, impossible by finite pool. This proof also handles opposite signs at same offset/shift. Privacy is for the corresponding common n or m, not across arbitrary times.

If a specific label's fixed-shift family is eventually squarefree in its progression N≡−t−Δ_i mod H, then all bank primes for that label are exact-once asymmetric Wieferich primes for a but ordinary for c_i. Indeed the progression is parametrized by N=Hn−t−Δ_i for integer n; the supplied prime p is coprime to H a c_i. If p is ordinary for a, then A=a^H is ordinary, and its order modulo p² is p times its tame order. Every mod-p contact in the menu value therefore admits a mod-p² lift in an integer arithmetic progression of n, contradicting eventual squarefreeness. If p is native for a and c_i, then both the base and shifted target are Teichmuller units modulo p², so any tame contact already lifts to p² by uniqueness of these roots of unity above each unit mod p. The same recurrence contradicts eventual squarefreeness. Thus only the asymmetric case remains, and h must be one. No simultaneous squarefree claim is made.

In particular take every Δ_i=0 and any finite set of distinct signed shifts ε_i c_i: there is no residual compatibility restriction at all. By selecting t≡−r mod H, the private odd-depth banks occur at one actual exponent N=Hn−t in any prescribed progression N≡r mod H; signs, shifts, bank sizes all prescribed finite in advance. Or take several prescribed distinct offsets with any fixed shift(s), subject only to distinct scaled signed labels. In particular, for a common shift c, choose Δ_i=0,H,2H,...,(J−1)H and include both signs at each offset: the original pattern consists of J consecutive rows in the prescribed exponent progression, each with its own arbitrarily large private odd-depth banks. All original rows lie at the prescribed fixed offsets from N. The common parameter n is prime, not necessarily the actual row index. This is unconditional odd-depth factor arithmetic, not a squarefree-infinitude or square-recurrence result. No uniform effectiveness or infinite-menu assertion is made.


## Full integer progression version

The exact-depth and private contact conclusions also hold on full progressions of integer parameters, with positive natural density, not just on the prime-parameter rows. Given a finite bank and the modulus L and reduced residue u from any of the constructions, put

    L'=lcm(L, (p−1) over all selected primes p).

Choose one sufficiently large prime n_* ≡u mod L not dividing L', and refine to u'=n_* mod L'. This is reduced, and its inverse mod L' refines the original inverse class mod L. Now allow every sufficiently large positive INTEGER n≡u' mod L' and integer m≡(u')^(-1) mod L'.

On the original side the exact depths follow from the already frozen lifted orders modulo p^(h+1); no primality of n is needed. Original privacy follows from p not dividing the fixed nonzero differences of signed scaled labels. On the reciprocal side the signed binomial transfer uses only m odd, p∤m, and nm≡1 modulo the relevant lifted order; all follow from the inverse congruence modulo L' since 4p and every lifted order divide L. For reciprocal privacy at two distinct labels, the hypothetical simultaneous contact gives (k_i/k_j)^m≡1 mod p as before. Its order divides m and p−1. But gcd(m,p−1)=1 because p−1 divides L' and m is in a reduced class modulo L'. Therefore k_i≡k_j mod p, contradicting the forbidden pool. This proves exact depths and privacy for all integer parameters in these fixed inverse progressions. The quadratic Dirichlet character χ_p remains −1 throughout since 4p|L', and on prime parameters is exactly the earlier Legendre symbol.

Each integer parameter class has natural density 1/L'. The original common exponent N=Hn−t lies in a single progression modulo H L', with natural density 1/(H L') among all positive exponents and relative density 1/L' within the originally prescribed exponent progression. All selected patterns, depths and privacy conclusions of the theorem in question hold at every sufficiently large exponent in this progression. This adds no uniform positive lower bound independent of the finite pattern or choices of witnesses. No squarefree-infinitude conclusion is asserted.
