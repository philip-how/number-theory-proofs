# Totient-overlap thinning doubles the actual nonprivate mass constant

1 January 2027. This strengthens the [greedy order-coprime divisor/Kim theorem](fixed-shift-nonprivate-mass-greedy-composite-order.md) from c_*<1/4 to c_*<1/2 using a classical subpolynomial mean bound for gcd(n,phi(n)). It is unconditional for the actual nonprivate part of a fixed shift. It is not an isolated private squareowner rarity theorem.

Fix odd C>1, A=−2, B=C+2 and N_r=2^r+C for odd prime r. For p|N_r, define Q_p=order of A in F_p^*/<C>; this is 1 or r. M_r is the full product of p^v_p(N_r) over Q_p=1. On the fixed reduced mismatch prime AP of the [preceding theorem](fixed-shift-nonprivate-mass-greedy-composite-order.md), M_r=B mod r, M_r≠B, hence M_r=jr+B with j>=1. For each fixed 0<c_*<1/2, relative density one on this AP satisfies
  M_r>r exp(c_* log r log_3 r/log_2 r).

## 1. Prior cutoff and injectivity

Write X<r<=2X, L=log X, beta=log_3 X/log_2 X. Choose c_*<c<1/2, J=ceil(exp(c L beta)), y=J^{3/2} L^4. For rows with M_r<=XJ, j<=J. The verified complementary-factor cutoff (Sections 1–3 of the [refined smoothness theorem](fixed-shift-nonprivate-mass-smoothed-order-refined.md)) deletes o(X/logX) rows so that all factors of small M_r are <=y. Recall the intermediate rank inventory and CRT give O(JP/logP+XJ P^(−2/3)/logP) per dyadic p band up to P1=X/J², while p>P1 forces complementary h=M/p<J³ and the nonzero congruence A^(h−B)=C^j mod p gives O(J^7/logX) candidates. These estimates require only J=X^o(1); applicable here.

The map r→M_r<=XJ is injective: distinct r,s>X sharing M would force rs|M−B with 0<M−B<X². Put x=XJ. As in the [greedy theorem](fixed-shift-nonprivate-mass-greedy-composite-order.md) remove integers M<=x with rad M<X^(1−eta), for fixed eta>0. Since M>X (j>=1), their full powerful part (product of p^e, e>=2) is >X^eta. Summing the divisibilities by powerful integers using # {powerful n<=t}<<sqrt t gives O(x X^(−eta/2))=o(X/logX) possibilities.

## 2. Large totient overlap is exceptionally sparse

Use the primary classical result of P. Erdős, F. Luca and C. Pomerance, “On the proportion of numbers coprime to a given integer,” Theorem 11, available at https://math.dartmouth.edu/~carlp/PDF/gcdnphin14.pdf. It states
  (1/x) sum_{m<=x} gcd(m,phi(m)) <= x^{(1+o(1)) log_3 x/log_2 x}.
In particular the sum is x^{1+o(1)}.

Put R0=rad M and G=gcd(R0,phi(R0)); since R0|M and phi(R0)|phi(M), G|gcd(M,phi(M)). For any fixed δ>0, the number of M<=x with G>X^δ is therefore at most
  X^(−δ) sum_{m<=x} gcd(m,phi(m)) = X^(1−δ+o(1)),
which is o(X/logX). This uses only a fixed positive δ, not a bound at the much smaller J scale, and is legitimate because injection passes the exceptional integer count to prime rows.

For the surviving M, let R=R0/G, a squarefree divisor of M of size at least X^(1−eta−δ). Every prime p|R fails to divide phi(R0). Since phi(R0)=∏_{q|R0}(q−1), no p|R divides q−1 for any q|R0. In particular for any divisor d|R, D_d=ord_d(A)=lcm_{q|d} ord_q(A) is exactly coprime to d (and A itself is a unit modulo d since M odd). Unlike the greedy half-weight argument, almost all logarithmic radical mass is retained here after deleting a negligible set of candidate M.

Choose eta,δ>0 and alpha with 2c<alpha<1−eta−δ. Since individual prime factors of R are at most y=X^o(1), stop multiplying them upon crossing X^alpha, obtaining an actual squarefree d|M such that
  X^alpha<=d<=X^alpha y,  gcd(d,D_d)=1.

## 3. Composite reciprocal-order count

For any possible d,j, divisibility d|jr+B fixes r modulo d/g0, g0=gcd(d,j)|B (if solvable). The actual prime factors in d all satisfy A^r=C mod q, so A^r=C mod d; this fixes r modulo D_d (if solvable). By coprimality, the CRT modulus is (d/g0)D_d. Therefore number of integer r in the dyad per d,j is at most 1+|B|X/(d D_d). Summing additive ones gives O(J X^alpha y)=X^{alpha+o(1)}=o(X/logX).

For the reciprocal sum use S. Kim, “Average reciprocals of the order of a modulo n,” JNT (2016), DOI 10.1016/j.jnt.2016.02.009, primary publisher https://www.sciencedirect.com/science/article/pii/S0022314X16300166:
  sum_{d<=T,(d,2)=1} 1/ord_d(2) << T exp[−(1/2+o(1)) log T log_3 T/log_2 T].
Because ord_d(2)<=2D_d, this also bounds sum 1/D_d up to factor 2. For dyads T<=d<=2T inside [X^alpha,X^alpha y], main sums ∑1/(dD_d) are at most exp[−(alpha/2+o(1)) L beta]. There are O(L) bands, so over j<=J the main integer row count is
  X exp[(c−alpha/2+o(1)) L beta] = o(X/logX).
All surviving hypothetical small-M rows are counted. Thus M_r>XJ apart from o(X/logX) rows, and the fixed reduced AP plus c_*<c yields the relative density-one theorem.

## Scope

The previous constant 1/4 was forced solely by deterministic half-radical retention. The classical totient-overlap mean makes the lost radical mass arbitrarily small among candidate M<=XJ, by using the injection r→M. New constant 1/2 is the limit of the named Kim exponent with this divisor CRT method. This is still a nonprivate mass bound, not a lower bound for an arbitrary cofactor with no private decomposition, nor fixed-shift squarefree infinitude. It is useful independently of full squarefree-kernel estimates and preserves all true valuations in M_r.

AI-assisted research note; the argument has undergone independent internal AI checks but has not been externally refereed.
