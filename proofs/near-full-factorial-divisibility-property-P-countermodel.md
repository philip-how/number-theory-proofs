# A property-P countermodel preserving nearly the full factorial divisibility and arbitrarily tiny relative errors
1 January 2027. A complementary one-sided strengthening of [the growing-local-data countermodels](property-P-growing-local-data-countermodels.md): the modulus now has logarithmic size (1−o(1))log(n!), not a fixed lower power of the target. It preserves almost every original factorial factor with its full valuation. This does not construct an opposite non-P model at the same immense modulus; that short-progression squarefree existence issue is left open.

Let R_n be any positive integer sequence with R_n→∞ and R_n=o(n). Write X_n=n!, Q_n=(n−R_n)! for sufficiently large n. There exists an increasing positive integer sequence B_n such that
    B_n≡n! mod (n−R_n)!,
    0≤B_n−n!≤(n−R_n)! n^{o(R_n)},
    0≤B_n/n!−1≤n^{−(1−o(1))R_n},
and B_n has property P (every fixed positive integer shift eventually nonsquarefree). In fact for every n, B_n+c has a distinct exact-depth-two prime factor p_c>2n for all 1≤c≤m_n, where m_n→∞. Thus all the divisibility and truncated residue information encoded by the full factorial (n−R_n)! is retained.

Proof: choose m_n=floor(sqrt(R_n)), tending to infinity and o(R_n). By PNT select m_n distinct primes p_c in (2n,4n]. They do not divide Q_n; their number available is ≫n/log n≫m_n, since R_n=o(n). CRT impose
    B_n≡n! mod Q_n,
    B_n≡−c+p_c² mod p_c³ (1≤c≤m_n).
The period is Q_n∏p_c³≤ Q_n(4n)^(3m_n)=Q_n n^{o(R_n)}. Take a representative in [n!,n!+period). Since X_n/Q_n=∏_{n−R_n<j≤n}j=n^{(1+o(1))R_n}, the claimed relative error follows. In particular B_n/n!→1, and B_n increasing eventually since X_{n+1}/X_n=n+1. A finite initial prefix may be adjusted without affecting the conclusions. For any fixed c, eventually c≤m_n and v_{p_c}(B_n+c)=2 exactly; hence P.

This does not preserve exact values of all p-adic valuations in n! (only congruences modulo the indicated factorial), nor squares at every p in the short high-prime range above roughly n/2 that may occur only once in Q_n. The previous countermodels preserving all p² through p≤n address a different information constraint. Here the single preserved modulus has log Q_n=(1−o(1))log X_n, and R_n may diverge as slowly as desired.

## Exact recurrence on density-one transitions, still near-full factorial divisibility
For this additional conclusion assume R_n nondecreasing and 0≤R_{n+1}−R_n≤1 (one can choose such R_n diverging arbitrarily slowly). Partition late indices into blocks with start s and length K_s=floor(R_s^(1/3)), next start s+K_s. Put m_s=floor(R_s^(1/3)), so K_s,m_s→∞ and K_s m_s=o(R_s). Let W_j=(s+1)...(s+j)=X_{s+j}/X_s for 0≤j<K_s (W_0=1). Choose the common modulus
    Q=(s+K_s−R_s)!.
For each row s+j, its desired (s+j−R_{s+j})! divides Q because R_{s+j}≥R_s. Since K_s=o(R_s), Q divides X_s=s!, with X_s/Q=s^{(1+o(1))R_s}. Also R_{s+j}/R_s→1 uniformly on the block.

Choose K_s m_s distinct primes p_{j,c} in (2(s+K_s),4(s+K_s)]. There are enough by PNT since K_s m_s=o(R_s)=o(s), more specifically O(R_s^(2/3))=o(s/log s). They are coprime to Q and to every W_j. CRT at block start imposes
    B_s≡s! mod Q,
    W_j B_s≡−c+p_{j,c}² mod p_{j,c}³
for all j,c (invert W_j modulo its prime cube). Choose B_s∈[s!,s!+Q∏p_{j,c}³). The product of cubes is s^{O(K_s m_s)}=s^{o(R_s)}; hence B_s/s!−1≤s^{−(1−o(1))R_s}. Set B_{s+j}=W_j B_s throughout the block. The desired factorial congruences hold in every row, and v_{p_{j,c}}(B_{s+j}+c)=2 exactly. Relative error is invariant under W_j, so B_n/n!−1≤n^{−(1−o(1))R_n} uniformly in the block using the ratio of R's and log s/log n→1. Since K_s→∞ the number of boundaries through N is o(N): beyond any fixed start the gaps are at least any given constant once s large. The exact recurrence B_{n+1}=(n+1)B_n holds on all internal transitions, hence on a density-one set of transitions, although all fixed shifts eventually have square owners.

This construction keeps deep factorial divisor data missing only the last arbitrarily slowly growing number of factors, plus the exact factorial recurrence at a density-one set of steps. In contrast if B_n≡n! mod n! and B_n/n!→1, integer divisibility immediately forces B_n=n! for all large n, so the zero-lag extreme cannot be perturbed in this way. More generally the earlier arbitrary Q result identifies that exact recurrence with sufficiently tiny absolute errors forces equality. No claim that bounded positive lag can or cannot support P under a matching perturbation; the present fresh-prime CRT proof specifically needs diverging R_n to fit growing menus.

We do not infer property P of n! itself or a fixed shift squarefree infinitely often. These are perturbed sequences showing that retaining near-full factorial divisibility, precise relative sizes, and even most exact recurrence steps does not decide the actual sequence.


## Dyadic analogue preserving virtually the full 2-adic divisibility, plus growing odd local data

For X_n=2^n and any R_n→∞, R_n=o(n), let L_n=floor(sqrt(R_n)) and choose fixed h≥2. Put
    Q_n=2^(n−R_n) ∏_{3≤p≤L_n}p^h
if n−R_n is nonnegative (ignore finitely many initial n). Then log(Q_n/2^(n−R_n))=O_h(L_n)=o(R_n) by PNT (Chebyshev suffices). Choose m_n=floor(R_n^(1/3)) distinct primes in (2R_n,4R_n], all odd and outside Q_n; PNT supplies ≫R_n/log R_n≫m_n. CRT as before, preserving B_n≡2^n modQ_n and imposing p_c²||B_n+c, has period
    Q_n exp(O(m_n log R_n)) = 2^(n−R_n+o(R_n)).
Choose the representative at least 2^n and within one period. Then B_n has P, B_n/2^n−1≤2^{−R_n+o(R_n)}, preserves divisibility by 2^(n−R_n) and all residues mod p^h at odd p≤sqrt(R_n). Thus arbitrarily slowly increasing loss in 2-adic precision, alongside complete growing odd-prime contact data, admits an arbitrarily accurate P perturbation of the exponential template.

As before assume R_n nondecreasing with increments ≤1 for a block version. Choose K_s=m_s=floor(R_s^(1/4)). Put common start modulus
    Q=2^(s−R_s) ∏_{3≤p≤floor(sqrt(R_{s+K_s}))} p^h .
Its odd part has log O_h(sqrt(R_s))=o(R_s), since R_{s+K_s}=R_s+O(K_s). For every block row n=s+j, multiplication by W_j=2^j takes congruence modulo the start 2-part into the required congruence mod2^(n−R_n), because R_n≥R_s. It also preserves all required growing odd residue information. Assign K_s m_s=O(R_s^(1/2)) distinct primes from (2R_s,4R_s] to all pairs (j,c), with p odd outside modulus and coprime W_j; there are enough. At start impose exact-square constraints W_j B_s≡−c+p_{j,c}² mod p_{j,c}³. CRT cost exp(O(K_s m_s log R_s))=2^{o(R_s)}. Choose start near 2^s and extend B_{s+j}=2^j B_s through block. The exact recurrence holds at all internal steps and all fixed positive shifts eventually have actual depth-two owners; density of boundaries zero. Relative perturbation bound 2^{−R_n+o(R_n)} follows uniformly since R_n/R_s→1. Increasingness follows from relative convergence. If R_n=0, by contrast B_n≡2^n mod2^n and B_n/2^n→1 force exact equality eventually. Neither model supplies an opposite safe perturbation with these near-total moduli, nor a conclusion about exact dyadic shifts.
