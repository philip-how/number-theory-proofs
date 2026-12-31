# Archimedean square gap in growing programmed native cyclotomic banks

31 December 2026. AI-assisted proof note. This is a partial actual-owner theorem: an odd-valuation native source occurs in each sufficiently late programmed bank, without any bound on aggregate repeated coindex mass. It becomes an ordinary source unless an actual super-Wieferich prime (depth at least three) occurs at odd depth. It is not a general squarefree theorem.

## 1. Uniform elementary square gap

Let d>2 be squarefree, and F(T)=Phi_d(T). Its degree is even, say 2n=φ(d). Since F is reciprocal and its roots have modulus one, write
  F(Y)=Y^(2n) G(1/Y),    G(t)=F(t)=1+a_1 t+...
and a_1=−μ(d) is odd. Write the unique analytic branch sqrt(G(t))=sum_(k≥0)b_k t^k around zero, b_0=1. All b_k are dyadic rationals. For k≥1 the binomial expansion gives
  b_k = binom(1/2,k) a_1^k + sum_(i<k) binom(1/2,i) [t^k](G(t)−1)^i.
The first term has 2-adic valuation −k−v_2(k!), strictly less than every nonzero term with i<k because those integer coefficients have nonnegative 2-adic valuations. Accordingly
  v_2(b_k)=−k−v_2(k!),
and the exact denominator of b_n is 2^(n+v_2(n!))≤2^(2n). The same upper bound holds for all coefficients with 0≤k≤n.

If Y=2^H and H≥2n, the nonconstant terms b_k Y^(n−k), k<n, are integers, whereas the constant b_n is not, and
  dist(sum_(k=0)^n b_k Y^(n−k), Z) ≥ 2^(−2n).
Using Cauchy's coefficient bound on |t|=1/2 and the unit-circle roots, |sqrt(G(t))|≤(3/2)^n, so |b_k|≤2^k(3/2)^n for all k. The positive real square root of F(Y) differs from that truncated sum by at most
  (3/2)^n sum_(k≥n+1) 2^k Y^(n−k) = 2·3^n/(Y−2).
Thus if H≥4n+3 (a simple uniform sufficient condition), this tail is strictly less than 2^(−2n), proving Phi_d(2^H) is not a square.

## 2. Genuine growing native bank sources escaping outgoing logarithmic coindices

Fix C=2P, P=2^s, and an odd prime p (it can be a genuine original W anchor, but this particular nonsquare mechanism does not require any anchor contact). Fix 0<κ<1/2 and K_j=floor(κ j log p). Use the optimized squarefree blocker B_j from the [prior programmed ordinary-source note](fermat-anchor-linked-ordinary-source-outgoing-menu-escape.md): the product of odd primes ≤sqrt(1+C K_j) and primes ℓ≡1 mod C up to 1+C K_j, omitting p. It blocks every outgoing k≤K_j by q≡1 mod B_j p^j, and log B_j=(2κ+o(1))j log p.

For large j, the bank
  A_j=Phi_(C B_j p^j)(2)
has only actual native prime factors. Indeed any nonnative odd prime q divides the index and has order equal to the index with its q-power removed. Such q≠p is O(j) but the stripped order contains p^j; impossible. If q=p, its stripped order is C B_j, which grows without bound, hence eventually exceeds p−1. Prime 2 cannot occur. Consequently every q|A_j has actual order C B_j p^j and q≡1 modulo that order. Furthermore the bank multiplicity equals its true base-2 Wieferich depth, by LTE.

The cyclotomic composition identities give
  A_j=Phi_(C B_j p)(2^(p^(j−1))) = Phi_(2 B_j p)(2^(P p^(j−1))).
Here 2 B_j p is squarefree, with degree φ(B_j)(p−1)=2n_j≤B_j(p−1). Since log B_j=(2κ+o(1))j log p and 2κ<1,
  H_j=P p^(j−1) > 4n_j+3
for all sufficiently large j. Thus §1 proves A_j is not a square. At least one actual native q must have ODD true depth e_q≥1. Either e_q=1 (ordinary source) or e_q is odd and ≥3 (an actual super-Wieferich source). Both escape all outgoing owner coindices k≤K_j at prime rank q because 1+Cqk is divisible by an assigned blocker and eventually strictly larger. Also q≤2^(C B_j p^j) so loglog q≤(1+2κ+o(1))j log p. Taking κ arbitrarily close to 1/2 yields escape from all k≤δ loglog q for every fixed δ<1/4. Different j yield distinct ordinary or super-Wieferich primes by distinct native orders.

This dichotomy imposes no singleton, bounded repeated-depth, or aggregate coindex mass assumptions. In particular, if there are finitely many base-2 super-Wieferich primes, or merely if all repeated factors in these particular late banks have even actual depth, the sources must be ordinary for every sufficiently large j. When the color seed F_s is squarefree and outgoing repeated native owner coindices on these genuine prime ranks q are bounded by δ loglog q, the outgoing complete rows are squarefree by LTE. Without that final outgoing cutoff, there is no squarefree conclusion.

A separate necessary branching follows if all sufficiently large prime ranks of this squarefree seed are nonsquarefree: for every large j either there is an actual native odd-depth super-Wieferich q of order C B_j p^j, or there is an ordinary q of that same order and a genuine repeated outgoing owner Q of order Cq whose coindex (Q−1)/(Cq) exceeds δ loglog q. The q and Q for distinct j are distinct within each respective type; the two owner-type lists are disjoint eventually because the first type has native rank divisible by p^j while the second has odd prime rank q. This is an actual structural linkage necessity, but arbitrary outgoing coindices and odd super-Wieferich primes remain uncontrolled.
