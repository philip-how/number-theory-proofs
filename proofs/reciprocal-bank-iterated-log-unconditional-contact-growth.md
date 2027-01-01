# Critical iterated-log reciprocal bank envelope and unconditional total-contact consequence

1 January 2027. Addendum to the [full-power reciprocal growth theorem](reciprocal-native-bank-quadratic-logarithmic-growth-full-power-menu.md). For odd fixed C>1 define K and W_rec precisely as there. Put

    H_e(Y)=(log Y)^2/[(loglog Y)(log_3 Y)^2(log_4 Y)^(1+e)], e>0.

Then:
1. Under K(Y)=o(G(logY)), for each e>0 one has limsup W_rec(Y)/H_e(Y)=infinity.
2. Unconditionally, for the FIXED RECIPROCAL tame contact bank B(Y)=#{p<=Y: -2 belongs to <C mod p>}, one has limsup B(Y)/H_e(Y)=infinity for each e>0. Equivalently the set of prime divisors of one fixed shifted exponential sequence C^m+2 (odd primes not dividing 2C) cannot satisfy that envelope. This is only a growth lower bound, not a density theorem, and GRH two-variable Artin results are much stronger under their hypothesis.

Proof of 1. If W_rec(Y)<<H_e(Y), the collision log p<<sqrt E with intrinsic E=ord_p(C) implies

    N_W(L) << L/[log L (loglog L)^2 (log_3 L)^(1+e)]

for all sufficiently large L. (As usual bounded L are treated separately.) By dyadic grouping and phi(E)>>E/loglog(3E),

    sum_{p in W_rec} 1/phi(E_p) < infinity,

since its high jth dyadic contribution is O(1/[j log j (loglog j)^(1+e)]). The fixed-low-rank/tame BT deletion of predecessor §3 therefore still applies. Rank-one boxes through 2X² contribute relative O(1/[(loglog X)^2(log_3 X)^(1+e)])=o(1). For rank-two boxes on the range X^beta<E<=2X², beta fixed, predecessor prime-lattice bound gives relative incidence per dyadic band [L,2L) bounded by

    O_beta( min(1,loglog X/log(2+X²/L)) /
                   [(loglog X)^2(log_3 X)^(1+e)] ).

Across this range the sum of min factors is O((loglog X)^2) by harmonic summation, so the total is O((log_3 X)^(-1-e))=o(1). The entropy proof is identical: failure of high-E W_rec contact on a positive fraction leaves a proportional sample with W_rec sources only on a fixed finite low-rank bank, and all other nonprivate sources in K at true height <=2^(2X)+C^X. The latter bank is o(G(X)), impossible by the full-menu entropy theorem.

Thus the hypothesized envelope would force density-one original Cartesian labels to carry actual W_rec source E>2X², which is unique per label by primitive determinant elimination. The count W_rec(2^(2X)+C^X)>>X²/log X contradicts H_e. This proves 1.

Proof of 2. Every nonprivate actual source is a member of B, with the same intrinsic order E and primitive lattice. Assume B(Y)<<H_e(Y) and use precisely the same rank inventory and low/middle-band deletion as above, now on B. A positive fraction of labels without E>2X² contacts would have all nonprivate factors confined to a fixed finite low-rank source set, contradicting full-menu entropy (there is no extra K bank to handle and hence no sparsity premise). Again actual E>2X² sources are unique, and B(2^(2X)+C^X)>>X²/log X contradicts H_e. Alternatively B=K ∪ W_rec by native-status dichotomy, but combining 1 and a lower bound on K is insufficient alone for this larger unconditional threshold; the direct deletion of B is why it holds.

The proof works for any further slowly varying denominator g(loglogL) for which integral of t/g(t) converges and g(t)/t² tends to infinity, with standard scale-comparability conditions; the explicit nested logarithms above avoid unnecessary regularity assumptions. All fixed reciprocal contacts are genuine primes dividing C^m+2 at some positive m, and every source counted by high-order argument actually occurs at one of the original power shift labels. This does not solve any fixed-shift squarefree question.
