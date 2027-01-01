# Greedy order-coprime composite divisors: stronger actual fixed-shift nonprivate mass

1 January 2027. Extends the [smoothness argument](fixed-shift-nonprivate-mass-smoothed-order-refined.md). A deterministic weighted independent set of prime factors yields exact gcd(d,ord_d A)=1 and improves the exponent from log r times (log_3/log_2)^2 to a single log_3/log_2 factor with constant approaching 1/4. Unconditional actual fixed-shift nonprivate mass; no moving shift threshold.

Fix odd C>1, N_r=2^r+C, r odd prime, A=-2, B=2+C, Q_p=ord_(F_p^*/<C>)(A) for p|N_r, and M_r the product of full prime powers of N_r with Q_p=1. The fixed mismatch progression is the one constructed in the linked smoothness argument, on which M_r≡B mod r and M_r≠B. On a fixed reduced mismatch AP, for every fixed
    0<c_*<1/4
one has on a relative-density-one set of prime rows
    M_r > r exp(c_* log r · log_3 r/log_2 r).                  (1)
Here log_j iterated natural logs. This is X^(1+o(1)) but stronger than the earlier random-overlap and sqrt-log bounds. Not a fixed-shift squarefree theorem.

## 1. Force smoothness and large radical

Fix X<r<=2X, L=log X, beta=log_3 X/log_2 X. Choose fixed c with c_*<c<1/4, and choose fixed eta>0 and alpha with
    2c < alpha < (1−eta)/2.
Set J=ceil(exp(c beta L))=X^o(1), y=J^(3/2)(logX)^4, P1=X/J². As proved in the linked smoothness argument, on the mismatch AP M_r=j r+B, j>=1; for M_r<=XJ we have j<=J. Intermediate prime q|M with y/2<=q<=P1 imposes genuine r phase modulo ord_q(A) plus r=−B/j modq. Rank-two order inventory gives total O(JP/logP+XJ P^(−2/3)/logP) per dyadic q band, o(X/logX) after summing this range. High q>P1: h=M/q<J³ and A^(h−B)=C^j modq, so fixed-power product inventory O(J^7/log X)=X^o(1). Thus except o(X/logX) rows, each such small M is y-smooth. These steps hold verbatim for the present J=X^o(1).

Also M is injective across actual prime rows in this dyad with M<=XJ, since r|M−B, M−B>0, and M−B<X². Remove all M with rad(M)<X^(1−eta): their powerful part P>=M/rad(M)>X^eta, so the number of such integers M<=XJ is O(XJ X^(−eta/2))=o(X/logX) by the usual powerfull count O(sqrt T) and reciprocal dyadic tail. Hence remaining M have W=log rad M >=(1−eta)L and each prime factor weight <=log y=o(L).

## 2. Deterministic weighted independent subset

Form the following greedy subset S of distinct prime factors of M. At each step select the LARGEST remaining prime q; remove q and every smaller remaining prime p dividing q−1. All their weights are log p. The total weight of the removed smaller neighbors is at most log(q−1)<log q, since their distinct product divides q−1. Thus each step removes total weight <=2 log q, and the selected prime set satisfies
    sum_(q∈S) log q >= W/2.
Moreover no two distinct p,q in S satisfy p|q−1: if p<q and p|q−1, then when q was selected p would have been removed. This is an exact order-coprimality property, no random model.

Since alpha<(1−eta)/2, total selected log weight exceeds alpha L. Choose a subcollection greedily until its product d first reaches X^alpha. As individual weights <=log y=o(L), this gives an actual squarefree divisor d|M with
    X^alpha <= d <= X^alpha y = X^(alpha+o(1)).
Put D_d=ord_d(A). Since d squarefree, D_d is the lcm of ord_q(A) over q|d, each ord_q(A)|q−1. If any p|d divided D_d it would divide q−1 for some other q|d, excluded by S (it cannot divide its own p−1). Therefore
    gcd(d,D_d)=1 exactly.

## 3. CRT count and Kim's composite reciprocal-order theorem

For each possible d,j, d|jr+B implies gcd(d,j)=g0 divides fixed B, and r lies in at most one residue mod d/g0. Actual A^r=C mod d gives at most one phase mod D_d. Because gcd(d,D_d)=1, the CRT intersection has full modulus (d/g0) D_d. Hence count at most
    1+|B| X/(d D_d)
integer rows per d,j. Summed additive 1 over j<=J and all d in [X^alpha,X^alpha y], this is O(J X^alpha y)=X^(alpha+o(1))=o(X/logX).

For main term use Sungjin Kim, Average reciprocals of the order of a modulo n, JNT (2016), DOI 10.1016/j.jnt.2016.02.009, primary publisher https://www.sciencedirect.com/science/article/pii/S0022314X16300166. The unconditional bound for fixed a=2 is
    sum_(d<=T,(d,2)=1) 1/ord_d(2)
      << T exp[−(1/2+o(1)) log T · log_3 T/log_2 T].
Since ord_d(2)<=2 ord_d(−2), it applies to D_d up to factor2. On any dyadic band [T,2T] inside d=X^(alpha+o(1)), divide by T to get
    sum_(d in band) 1/(d D_d)
       << exp[−(alpha/2+o(1)) L beta],
uniformly, because logT=(alpha+o(1))L and log_3T/log_2T=(1+o(1))beta. We may include all odd d in the sum, not just the selected independent divisors.

Summing over O(L) dyadic bands and j<=J gives total row count for the non-additive part
    << X exp[(c−alpha/2+o(1)) L beta]=o(X/logX),
since c<alpha/2 and L beta≫logL. The small M remaining after Section1 each admit a d satisfying Section2, so this excludes all but o(X/logX) of them. As the mismatch AP is fixed reduced, its prime rows have positive relative density before deletion, and c_*<c absorbs dyadic normalization X vs r. This proves (1).

## Scope

The key stronger deterministic step is the largest-prime greedy subset with at least half radical logmass and exact order-coprimality; no random overlap or assumption on the actual factor graph is needed. The input Kim theorem is for all composite moduli, used only as an upper bound. This is an actual fixed-shift NONPRIVATE mass lower, not a full parity-kernel bound; it may multiply independent private-kernel mass but cannot eliminate a generic isolated square prime. No fixed-shift squarefree-infinitude conclusion.