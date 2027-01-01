# General signed coprime pair extension of reciprocal critical logarithmic growth

1 January 2027. Companion to the [full power menu primitive lattice theorem](reciprocal-native-bank-quadratic-logarithmic-growth-full-power-menu.md) and [iterated-log extension](reciprocal-bank-iterated-log-unconditional-contact-growth.md). Both proofs carry through for arbitrary fixed coprime integers a,C>=2 and sign sigma=+1 or -1. In particular, for

    B(Y)=#{odd p<=Y: p∤aC, -sigma a belongs to <C mod p>},

the fixed shifted exponential C^m+sigma a has this unconditional prime-divisor consequence:

    limsup_{Y->infty} B(Y) (loglog Y)(log_3 Y)^2(log_4 Y)^(1+e)/(log Y)^2 = infinity

for every fixed e>0. Here the correct denominator expression is as in the preceding critical iterated-log theorem; this does not claim positive prime density. Also if its fixed reciprocal recurring square-prime count K(Y)=o(G(logY)), the same limsup infinity holds for the broader native mismatch bank W_rec: those p in B with Q_p(C)=0,Q_p(a)!=0. Not a statement about the narrower bilateral unpowered-shift bank.

The only needed changes are the modular mismatch, sign convention, and possible factor 2. Let A=-sigma a. Select a fixed positive integer u0 large enough that |a+sigma C^u0|>a²-1. Then some prime power q^k divides a+sigma C^u0 but does not divide a²-1. Indeed otherwise the entire nonzero absolute integer would divide a²-1. Since a,C coprime, q∤aC. We have A=C^u0 modq^k but ord_{q^k}(A)>2. Choose fixed prime row progression r=-1 mod ord_{q^k}(A), refined to odd if needed, and power progression u=u0 mod ord_{q^k}(C). They have a positive constant relative prime density and positive integer density respectively (the first class is reduced). On these progressions

    N(r,u)=a^r+sigma C^u,
    A^r=C^u mod every prime factor p of N (r odd),
    N(r,u) not divisible by q^k,
    a+sigma C^u divisible by q^k.

The inequality is because A^r=A^{-1} != A=C^u modq^k. Restrict r∈(X,2X], 1<=u<=kappa X with fixed 0<kappa<min(1,log a/(2log C)), so N is always positive for large X including the minus sign, and r>u. There are asymptotically c X²/log X labels. The quotient Q=ord_(F_p^*/<C>)(A) is 1 or r, the latter factors being 1 modr. Thus the actual nonprivate part M(r,u) satisfies

    M(r,u)=a+sigma C^u mod r, M(r,u)!=a+sigma C^u.

The latter also follows from q^k nondivisibility: M divides N. Do not infer any lower bound M>=r+target: the target may be huge or negative.

If both a,C are odd then p=2 occurs but belongs to Q=1 and its valuation can be frozen by a fixed refinement. Specifically choose a fixed positive odd representative r0 in the above reduced prime progression. If sigma=-1 choose r0 larger so a^r0 != C^u0 (automatically by independence), and let h=v2(a^r0+sigma C^u0). Refine by r=r0 mod2^(h+1), u=u0 mod2^(h+1). The r class is still reduced and compatible with original progression; the u class is compatible as anchored at u0. The actual valuation v2(N)=h is then constant since both bases are 2-adic units and their periods mod2^(h+1) divide 2^(h+1). This fixed p=2 factor contributes no entropy. If one of a,C is even, N is odd so no factor 2.

Now all earlier estimates are identical with constants depending on a,C,kappa. Delete prime rows with ord_r(C)<X^(1/3) by the product of C^j-1; on remaining rows, every attained m=M(r,u) permits at most 1+X/ord_r(C) colors through the congruence C^u=sigma(m-a) mod r. Likewise p=r contacts occur on a negligible number of labels by C^u=-sigma a mod r. The atom bound remains O(X^-1/3) on any positive-proportion sample after these deletions. The quotient-one odd prime sources have D_b|E_b at actual depth and exact color index h_b=E_b/D_b divides u as in the original proof, using r>u,p!=r. The two-generator rank collision bound uses multiplicative independence of a,C, which follows from coprimality and both >1. No entropy from the frozen 2 factor. Primitive lattice point bound unaffected, since (r,u)=1 and the centered box |r|<=2X, |u|<=X includes the smaller power menu. High intrinsic E>2X² forces unique label by the determinant argument. Source height <=a^(2X)+C^(kappa X)=exp(O_{a,C}(X)). Consequently the exact earlier proofs of sparse-bank entropy, rank inventory deletion, critical envelope contradiction, and sharper iterated-log bound apply to B or W_rec unchanged.

With sparse K, the native status dichotomy is unchanged: if C ordinary then its reciprocating tame contact lifts; if C and a both native then their common Teichmuller contact already has depth>=2. Thus B=K ∪ W_rec for odd p∤aC. Every retained actual W_rec factor is exact simplex (r Q_p(a)=u Q_p(C) would otherwise force Q_p(a)=0 because p!=r). No squarefree statement, no implication about actual repeated private owners on original fixed rows. This theorem is a quantitative unconditional prime-divisor lower bound for a fixed shifted exponential family with general signed coprime bases, with an additional conditional native-bank alternative. Under GRH the classic two-variable Artin density results of Moree and Stevenhagen (arXiv:math/9912250) are far stronger; this proof uses no GRH. Prior-art comparison for exact unconditional rate remains incomplete; do not claim novelty priority on current checks.
