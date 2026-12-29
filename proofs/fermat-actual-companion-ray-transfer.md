# Actual infinite same-family companion-ray transfer at a fixed wild anchor

AI-assisted proof note, December 2026. Companion to [the all-even-order Chen banks](fermat-chen-same-family-companion-banks.md). This gives deterministic periodic prime-rank rays of fresh actual primitive factors with nonvanishing logarithmic signatures. It is not a square-owner transfer: the new primitive factors need not themselves be Wieferich.

## 1. Setup and exact cyclotomic telescope

Let B≥2 be even, p an odd prime of even order N=ord_p B>2, h=v_p(B^N−1), η=B modp, c=log_p(B)/p^h modp≠0 and L(x)=log_p(x/p^{v_p(x)})/p. Fix a sign, an odd d coprime to N, and an actual prime q≠p coprime to N with ord_q B=d for the minus sign or 2d for plus. Necessarily q∤d. Suppose v=v_p(L(q))<h; choose s=v+1≤h. Let f=ord_N(q), so f≤φ(N)<p, and D=ord_p(q^f), both finite. We will give a fixed nonempty periodic set of j≥1 for which Φ_(d q^j)(B) in the minus case, or Φ_(2d q^j)(B) in the plus case, contains an actual native prime q' with v_p(L(q'))≤v.

For the fixed sign define

    G(j)=Σ_(a|d) μ(d/a) L(B^(a q^j) ± 1), j≥0.

All arguments are p-units: a q^j is coprime to N, so cannot be congruent to 0 or N/2 modulo N (N>2). Möbius inversion in d and q gives for each j≥1 exactly

    G(j)−G(j−1)=L(Φ_(d q^j)(B))       (minus),
    G(j)−G(j−1)=L(Φ_(2d q^j)(B))      (plus).

Indeed B^m−1 factors over divisors of m, and for odd m, B^m+1 factors over twice the divisors of m; taking the q-j layer and Möbius inversion leaves only the indicated index.

For either sign, q divides this actual cyclotomic layer at exact valuation 1 for every j≥1 by LTE and exact native order at d. Every other prime divisor is native for all sufficiently large j. To see this, a nonnative odd factor ℓ must divide the index d q^j (or 2d q^j), and the index must equal ord_ℓ B·ℓ^a for a≥1. If ℓ|d then q^j divides ord_ℓ B≤ℓ−1, impossible once j large; q is the only remaining exception. There is no ℓ=2 because B is even. Thus for large j, if

    G(j)−G(j−1)−L(q) ≠ 0 mod p^s,

at least one actual prime q' with the full native order of this layer has L(q') nonzero modulo p^s. This follows from additivity after removing q exactly once, even with all other multiplicities unrestricted.

## 2. An explicit periodic successful set, with density independent of the wild height

Modulo p^s, G(j) is periodic in j with period fD (and with period f if s<h). Indeed q^(fD)≡1 mod Np, so a q^(j+fD)≡a q^j mod Np. Since B^N≡1 mod p^h, it follows that B^(a q^(j+fD))≡B^(a q^j) mod p^(h+1), and L of these unit arguments agrees modulo p^h. For s<h periodicity already follows from the congruence mod N in the exponent, giving equality of logs modulo p^(h−1).

Define the computable periodic set
    J={j≥1 : G(j)−G(j−1) ≠ L(q) mod p^s}.
Every sufficiently large j∈J has a fresh native companion as above. Its lower natural density is at least 1/(2f), and is at least 1/f if s<h or D=1.

For s<h, every length-f block of indices has sum of its differences G(j+f)−G(j)≡0 modp^s. If the whole block missed J, the sum would instead equal f L(q) modp^s, nonzero since f<p and v=s−1. Hence every block hits J, proving density ≥1/f.

At s=h, calculate the actual top digit of the length-f difference. Since q^f≡1 mod N, put
    A_j=Σ_(a|d) μ(d/a) a η^(a q^j)/(η^(a q^j)±1).
This is defined in F_p and depends only on j mod f. Using B^N−1≡Nc p^h mod p^(h+1) and the exponent multiple a q^j(q^f−1)/N yields

    G(j+f)−G(j) ≡ p^(h−1)c q^j(q^f−1) A_j mod p^h.

If D=1, the RHS is zero and every block hits J. Otherwise partition positive indices into blocks j=j₀+t f followed by j+1,...,j+f for t≥0 (take j₀=0). Write u=L(q)/p^(h−1) modp≠0; f<p. For a block missing J, comparison with f L(q) implies the scalar equation

    c q^j(q^f−1) A_(j₀) = f u modp.

As t varies modulo D, q^j modulo p takes D distinct values. If the coefficient c(q^f−1)A_(j₀) vanishes, no block can miss J; otherwise at most one of the D blocks misses J. Thus at least D−1 blocks in each period of D blocks contain an index in J, giving density ≥(D−1)/(fD)≥1/(2f). This supplies an actual explicit periodic set, not a density conjecture on primes.

The same reasoning applies if q'=q is formally considered: it cannot be native at d q^j because q's exact native rank is d or 2d, so every extracted q' is distinct from the parent. Distinct j give distinct native ranks, hence distinct actual primes. Eventually each q' exceeds N and p, and is coprime to N.

## 3. Consequences: simultaneous rays, exact nesting and logarithmic divergence

For every sufficiently large even order N and fixed actual p as in the [Chen companion theorem](fermat-chen-same-family-companion-banks.md), there are ≫N^(1/8) initial active labels of each sign, all coprime to N, and actual distinct q with v_p(L(q))<h. Discard the O(log N) initial primes q|N; q=p was already excluded. Apply §§1–2 separately to each of the remaining initial labels d and its actual q. Thus every owner has ≫N^(1/8) persistent same-sign actual companion rays d q^j (or 2d q^j), each with a periodic set of j of density ≥1/(2φ(N)). Every sufficiently large j in the corresponding set supports a fresh actual primitive q' with v_p(L(q')) no larger than its own ancestor q.

For two distinct initial primes q,q' and fixed labels d,d', the rank rays d q^j and d' (q')^k are disjoint after a finite cutoff: equality would force j≤v_q(d'), by comparing q-valuations. This is impossible for j large. Plus/minus native orders have distinct parity of their 2-part because all d,q are odd; hence those actual primes are disjoint as well.

Each ray contains ≫_{B,N,p,d,q} log X distinct active native ranks ≤X as X→∞. More quantitatively, since the initial actual factor q satisfies log q≤N log B+log2 (it has rank dividing 2d, d<N and divides B^d±1), and f≤φ(N)≤N, summing the disjoint rays yields for each sign

    liminf_(X→∞) #{actual distinct active native ranks ≤X}/log X ≫_B N^(-15/8).

All constants are unconditional; the finite cutoff may depend on p and the initial actual factors. For each fixed initial ray the sum of 1/log(rank) over the selected native ranks diverges, because j runs through a set of positive periodic density and log(rank)=j log q+O(1). The corresponding actual prime q' divides B^(d q^j)±1, so log log q'≤log(d q^j)+O_B(1); the sum of 1/log log q' diverges as well when restricting to large primes. This is a height statement on actual active companion primes, not a construction of hypothetical square owners.

The construction can be iterated through any selected q': its native rank has odd part d q^j coprime to N, its log is still nonzero at level s≤h, and for large j it is coprime to N. Thus the new q' begins its own periodic power-rank ray, with the bound on v_p(L) nonincreasing. Moreover if we choose j≥M at one step, every later descendant inherits q^M in its native rank and consequently is congruent to 1 modulo q^M. Arbitrarily long chains with arbitrarily prescribed finite ancestor congruence depths can therefore be formed from actual primitive factors, while retaining their nonzero signature at the fixed anchor p. These chains do not use an independent assignment of residues or primes.

For B=2^P, P fixed power of 2, plus rank 2d in base B equals rank 2Pd in base 2. All descendants likewise remain in the same fixed dyadic plus family (odd indices multiplied by odd prime powers).

The limitation is essential: nonzero logarithm at p does not imply non-Wieferich or Wieferich at the new prime itself, and even infinitely many active companions do not rule out an isolated high-rank square owner. No fixed-shift squarefree infinitude theorem follows.
