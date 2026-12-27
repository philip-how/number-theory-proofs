# Prime-offset anchored sieve with unconditional growing cutoffs and primitive branch height

AI-assisted partial result, 27 December 2026. This combines the anchored mismatch witness technique with simple Brun–Titchmarsh counting of prime offsets. Unlike the fixed-stride prime-offset reduction, the stride is allowed to vary with X, but its size is small enough that the exceptional diagonal primes are still negligible.

## Statement

Keep the fixed finite affine-exponential menu F_i(n)=A_i a_i^n+B_i, a_i≥2, A_i≥1, B_i≠0, gcd(A_i a_i,B_i)=1, and a common fixed anchor n0 with all F_i(n0) nonzero and squarefree. A fixed progression n≡n0 mod H0 may be imposed. Write u_i=−B_i/(A_i a_i^{n0}) and suppose u_i≠±1 for the primitive-branch conclusion only. Fix 0<ε<1/4. There exist fixed constants ζ>0, κ>0 such that for all sufficiently large X a positive integer L=L(X)≤X^ε, divisible by H0, has the following property. With N=floor((X−n0)/L), a positive fixed proportion of prime exponents r∈[N/2,N] give distinct positive n=n0+Lr≤X satisfying all of:

1. No prime p≤Y=κ log X loglog X logloglog X owns a square in any F_i(n).
2. Every new prime p|F_i(n), p∤F_i(n0), has ord_p(a_i)>ζ log X, regardless of p's size.
3. Every remaining square owner p is odd, p∤L, and either ordinary for a_i with Q_p(u_i)≠0 and p∤r, or simultaneous nonordinary with Q_p(a_i)=Q_p(u_i)=0. Here Q_p is the rational Fermat quotient. Any fixed finite set of simultaneous nonordinary pairs is absent for large X, since Y grows. If that set is finite globally, only the ordinary alternative remains.
4. For every fixed A>0, when all u_i≠±1, we may additionally require every prime factor p with r|p−1 to exceed r^{3/2}/(log r)^A.

In particular there are ≫N/log N actual rows in each such construction, and N≥X^{1−ε}(1+o(1)). The fourth conclusion uses height measured against r, not X. This theorem is unconditional except the explicitly conditional removal of all simultaneous nonordinary pairs. Large ordinary singleton owners and unrestricted simultaneous nonordinary pairs are not excluded.

## Proof

Take Z=ζ log X, Y=κ log X loglog X logloglog X, and put
  L=∏_{q≤Z, q prime} q^{max(1,floor(log Y/log q))}.
Then H0|L for large X. Since Y≫Z and sqrt(Y)=o(Z), we have log L≤ϑ(Z)+π(sqrt Y)log Y=O(Z), where ϑ is the usual sum log q. Choose ζ small enough that L≤X^ε; then N≥(1+o(1))X^{1−ε}.

For each family and p≤Y, a solvable square contact corresponds to one class n≡b mod M_p, M_p=ord_{p²}(a_i) (omit primes dividing the base/coefficient support, which never divide positive rows). The safe anchor differs from this class. Choose a single prime power q^e exactly dividing M_p on which it differs. The wild exponent at q=p is at most one, and the tame part divides p−1 (p=2 handled by period dividing 2). If q≤Z then q^e|L, and all n=n0+Lr are safe at this chosen coordinate. The same stride freezes every possible rank contact d=ord_p(a_i)≤Z, however large p is: d|L, hence n≡n0 mod d and a new prime of that rank cannot divide F_i(n).

Each height assignment q>Z contributes one forbidden residue of r modulo q^e (L is a unit there), with weight q^{-e}≤1/q. The number of possible assignments to each q, summing over the fixed menu, is at most C(1+π(Y;q,1)); the first term accounts for a wild coordinate. Define
  W=∑_{Z<q≤Y, q prime} C(1+π(Y;q,1))/q.
We show W≪κ/ζ+o(1), with constant depending only on the menu. The wild sum ∑_{Z<q≤Y}1/q=o(1) by the prime reciprocal sum, since log Y/log Z→1. For q≤sqrt(YZ), Brun–Titchmarsh bounds π(Y;q,1)≪Y/[q log(Y/Z)] (since q≥Z and log(Y/q)≥(1/2)log(Y/Z)). The standard reciprocal prime-square tail gives contribution
  ≪ Y/[Z log Z log(Y/Z)] = O(κ/ζ)
as log(Y/Z)∼logloglog X. For q>sqrt(YZ), the elementary π(Y;q,1)≤Y/q gives contribution ≪Y/[sqrt(YZ) log sqrt(YZ)]=o(1). All asymptotics here take fixed κ,ζ positive.

For any chosen forbidden class of r modulo q^e, if its residue is divisible by q no prime r∈[N/2,N] can belong to it for sufficiently large X (q≤Y≪N). Otherwise q^e≤max(Y,2) (tame power at most p−1, wild power q=p, and p=2 is frozen), and Brun–Titchmarsh gives at most C' N/(q^e log N) primes r≤N in that class, using φ(q^e)≥q^e/2 and log(N/q^e)∼log N. A union bound therefore removes at most C' W N/log N prime exponents. Choose κ sufficiently small after ζ is fixed; this is at most N/(8 log N) for large X. PNT supplies (1/2+o(1))N/log N primes in [N/2,N], so conditions 1–2 already leave positive fixed proportion.

For the remaining owners p>Y, p∤L, the exact square congruence a_i^{Lr}≡u_i mod p² gives Lr Q_p(a_i)=Q_p(u_i) mod p. Nonordinary implies Q_p(u_i)=0. If ordinary and Q_p(u_i)=0 then p=r. Even though L varies with X, Fermat reduction then gives p|F_i(n0+L). This latter fixed-for-X integer is nonzero for large X (L grows), and its log absolute size is O(L+1). The number of its distinct prime divisors p≥N/2, summed over the families, is O((L+1)/log N). Since L≤X^ε and N≥(1+o(1))X^{1−ε}, this count is o(N/log N). Discard them. For every surviving ordinary square owner Q_p(u_i)≠0, hence p∤r. The finite chosen nonordinary pairs have p≤Y eventually.

Lastly if p|F_i(n0+Lr) and r|p−1 then p=kr+1 and u_i^k≡a_i^{L(p−1)}≡1 mod p. The numerator of u_i^k−1 is nonzero since u_i≠±1, and its logarithmic size is O_i(k) independently of L. For p≤r^{3/2}/(log r)^A in the interval r∈[N/2,N], we have k≪_A sqrt(N)/(log N)^A. The possible p≥N/2 divide that fixed numerator, hence there are O_i(k/log N) for each k, and each p,k determines r uniquely. Summing gives O(N/(log N)^{2A+1}) exceptional r, which is o(N/log N) independently of the changing stride. Discarding these retains a positive proportion, proving all conclusions.

This is a more restrictive choice of exponent offsets than the height-and-rank sieve over arbitrary integer offsets. It gives smaller height/rank cutoffs but simultaneously supplies the global Fermat-quotient reduction and a polynomial-height exclusion for the branch r|p−1. It uses no conjectural distribution of ordinary or nonordinary primes; outside this branch no analogous polynomial cutoff is claimed. Both fixed-shift cases of Erdős #1102 remain open.

## Multiplicative directions on the same prime-offset rows

The same growing-stride prime-offset construction can also avoid small orders in finitely many fixed multiplicative directions. For each family put v_i=−B_i/A_i and choose finitely many pairs of integers (b_{ij},c_{ij}) with

  u_{ij}=a_i^{b_{ij}}v_i^{c_{ij}}≠1,−1,
  k_{ij}=b_{ij}+c_{ij}n0≠0.

Here n0 is the actual good anchor of the prime-offset theorem. There exists a fixed δ>0, depending only on the finite menu of directions, such that its rows can additionally be required to satisfy

  ord_p(u_{ij}) > T = Z^(1/2+δ),  Z=ζ log X,

for every new prime p|F_i(n), p∤F_i(n0), and every selected direction j. All original height, base-rank, global nonordinary-lift and r|p−1 branch conclusions remain valid on a positive fixed proportion of the prime offsets. The constants κ,ζ in the original theorem may be chosen as there; the extra direction requirement may decrease the resulting positive proportion.

### Proof

Fix one (i,j), abbreviating u=u_{ij}, b=b_{ij}, c=c_{ij}, k=k_{ij}. The set of primes p∤a_i A_i B_i with ord_p(u)≤T is finite, and its distinct prime logarithms sum to O_u(T²): write u=x/y reduced, and every such prime divides the nonzero integer product ∏_{1≤d≤⌊T⌋}(x^d−y^d), whose logarithmic absolute size is O_u(T²). Define Q_{ij} to be the union of the prime divisors q of d_{p,i}=ord_p(a_i) over this inventory. Since d_{p,i}|p−1,

  ∑_{q∈Q_{ij}} log q ≪_u T²,    |Q_{ij}|≪_u T².

The same bounds hold after summing over the fixed finite direction menu (counting repetitions if they occur).

Keep the stride L from the prime-offset theorem. Its factors and powers freeze every q≤Z. If q≤Z and q∤k, then b+c(n0+Lr)≡k≠0 mod q. If q|k, then for sufficiently large X the stride is divisible by q^{v_q(k)+1}, so v_q(b+c(n0+Lr))=v_q(k). Thus every small coordinate agrees with the valuation of the fixed nonzero k.

For each q∈Q_{ij} with q>Z additionally forbid

  b+c(n0+Lr) ≡ 0 mod q.

For sufficiently large X, q>|k| and q>|c| when c≠0. If c=0 the restriction is automatic. Otherwise gcd(cL,q)=1, since L has no prime factors >Z, giving precisely one forbidden residue of r mod q. We count the extra exclusions among prime r∈[N/2,N], with N from the original theorem.

Write θ=1/2+δ and take 0<δ<1/4 for now. For each Q_{ij},

  ∑_{q∈Q_{ij}, q>Z}1/q ≤ log(2θ)+o(1).

Indeed split at U=T²(log T)². For Z<q≤U, enlarge to all primes, obtaining log(log U/log Z)+o(1)=log(2θ)+o(1) by Mertens, since log T=θ log Z. For q>U use 1/q≤(log q)/(U log U) and the above logarithmic inventory bound to obtain O(1/(log T)^3). For each q≤√N, a reduced forbidden class removes at most C' N/(q log N) prime offsets by Brun–Titchmarsh, with an absolute C'; a nonreduced class contains no such prime offsets for large N. For q>√N (even if q>N), a single forbidden class removes at most N/q+1≤√N+1 integers. Summed over the O(T²) available q and finite directions, this last cost is O(T²(√N+1))=o(N/log N), since T is a fixed power of log X and N≥(1+o(1))X^(1−ε).

Thus the new exclusions cost at most (C' J log(1+2δ)+o(1))N/log N, where J is the total number of fixed directions (zero directions needs no extension). Choose δ>0 sufficiently small depending on J so that this is at most N/(8 log N) for large X. The original height sieve removes at most N/(8 log N), and its diagonal and primitive-branch exclusions together remove o(N/log N). Against the (1/2+o(1))N/log N prime exponents in [N/2,N], a positive fixed proportion still survive. This verifies actual counts, not just a limiting local density.

Finally, let p be a new prime divisor of F_i(n0+Lr) with ord_p(u_{ij})≤T for a selected direction. Every q|d_{p,i} appears in Q_{ij}. The small-coordinate valuation equalities and the extra restrictions for q>Z imply

  gcd(d_{p,i},b+c n) divides |k|.

Since v_i≡a_i^n mod p,

  ord_p(u_{ij}) = d_{p,i}/gcd(d_{p,i},b+c n),

and hence d_{p,i}≤|k|T. For large X, |k|T≤Z because θ<1 and k is fixed. This contradicts the original new-prime base-rank cutoff d_{p,i}>Z. The additional direction rank lower bound follows simultaneously for all selected directions.

There is still no bound on every ordinary high singleton square owner, and the nonordinary-pair obstruction remains as stated in the prime-offset theorem. The extension therefore does not settle a fixed-shift squarefree-infinitude case.
