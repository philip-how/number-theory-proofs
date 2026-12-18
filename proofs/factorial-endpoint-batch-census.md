# Batch endpoint census for square divisors of shifted factorials

*AI-assisted algorithm note. The complexity is for product and remainder trees with fast integer arithmetic; the reference JavaScript uses the host's BigInt implementation.*

Fix a nonzero integer \(c\), and assume \(0\le S<X\) and \(X>|c|+2\). For all primes \(X\le p\le2X\), one can find every pair \(0\le p-1-n\le S\) with \(p^2\mid n!+c\) in \(\widetilde O_c(X+S^2)\) bit operations. In particular for \(S=O(\sqrt X)\) the whole endpoint band on the prime dyad costs quasi-linear time in \(X\), with no assumption about the number of true square contacts. This is an exact finite algorithm, not a bound on their asymptotic frequency.

## Arithmetic and candidate search

Put \(s=p-1-n\), \(A_s=c(-1)^s s!-1\), \(H_s=\sum_{i\le s}1/i\), and \(W_p=((p-1)!+1)/p\bmod p\). The complementary factors give
\[
 (p-1)!\equiv n!(-1)^s s!(1-pH_s)\pmod {p^2}.
\]
Thus \(p\mid n!+c\) is exactly \(p\mid A_s\); conditional on this, \(p^2\mid n!+c\) is exactly \(W_p=H_s-A_s/p\bmod p\). The sign is retained even when \(c\) is negative. If \(A_s=0\) (possible only at \(s=0,1\)), list all primes directly for that offset.

The nonzero leaf integers \(|A_s|\) have total bit size \(O_c((S+1)^2\log(S+2))\). Form their product tree. At the root find the primes that divide its product by a remainder tree. At each branch reduce its two child products modulo only those primes reaching the branch, and keep the zero residues. A modulus \(p\) at a node can be charged to some leaf below that node that it divides. Consequently at each level the total number of modulus repetitions is at most the number of actual nonzero leaf incidences,
\[
 \ll_c (S+1)^2\log(S+2)/\log X ,
\]
by charging \(\log p\) to the size of the leaf. Product sizes at each level satisfy the same total bit-size bound as the leaves. A fast integer sieve to \(2X\), products, remainders, and candidate list traversal therefore cost \(\widetilde O_c(X+S^2)\).

One can lift the candidates directly with arbitrary-prefix accumulating remainder trees. Build products of the integers from 1 to \(2X\) on dyadic nodes. Each prefix \([1,n]\) is a disjoint union of \(O(\log X)\) such nodes. Send the modulus \(p^2\) of each candidate to those nodes and evaluate their products modulo every requesting modulus by remainder trees. Distinct levels have \(O(X\log X)\) total product bits; total requested modulus bits are \(\widetilde O_c(X+S^2)\), including the zero-marker offsets. Multiply the returned residues and compare with \(-c\bmod p^2\).

The reference checker instead lifts with the displayed Wilson identity. It evaluates \((p-1)!\bmod p^2\) for each prime once by the same prefix method, and uses \(T_s=s!H_s\) with \(T_0=0\), \(T_{s+1}=(s+1)T_s+s!\). Remainder trees give \(T_s,s!\bmod p^2\) only at the candidate moduli.

## Reproduction

Run [the exact checker](../checks/factorial_endpoint_batch_census.js) with Node.js:

    node checks/factorial_endpoint_batch_census.js --self-test
    node checks/factorial_endpoint_batch_census.js 600000 3000 1
    node checks/factorial_endpoint_batch_census.js 600000 3000 -1

The self-test compares every candidate and square answer against a direct factorial scan in 48 small cases (1,696 tame incidences and four square incidences when overlaps in the tests are counted). For \(600{,}000\le p\le1{,}200{,}000\) and \(s\le3{,}000\), the respective tame counts for \(c=1,-1\) were 44,026 and 44,023, with no square hits. Direct prefix remainder computations of \(n!\) on all 88,049 candidates independently confirmed the lift results.

## Split rational anchors and faster marker recurrences

The same candidate search works when a necessary scalar marker depends on a trace label \(T\) of the prime. Partition the eligible primes according to \(T\), let \(Q_T\) be the product in a group, and let \(M_{T,h}\) be the marker for each of \(H\) offsets. For a group, one can either build the exact markers, of aggregate bit size \(L_T\), or use their scalar recurrences modulo \(Q_T\) at cost \(\widetilde O(H\log(2Q_T))\). If the exact recurrences cost \(\widetilde O(L_T)\), take the cheaper method. The product-tree pruning argument is unchanged; if \(Z\) is the total marker-hit count, including all assignments from zero leaves, exact prefix factorial lifts then cost \(\widetilde O(X+Z)\). The total, after acquiring trace labels, is
\[
 \widetilde O\left(X+Z+\sum_T\min(L_T,H\log(2Q_T))\right).
\]
Markers need only be necessary; the prefix lift tests the actual signed factorial targets.

At the split cubic and quartic anchors the trace labels \(L\) from \(4p=L^2+27V^2\) and \(b\) from \(p=a^2+b^2\) have \(O(\sqrt X)\) possibilities and can be enumerated with the prime sieve in \(\widetilde O(X)\). The fixed-degree products in the [split-anchor formulas](factorial-cubic-quartic-octic-singleton-lifts.md) give \(L_T=\widetilde O(H^2)\) and the modular costs sum to \(\widetilde O(XH)\), so the bound is \(\widetilde O(X+Z+\min(\sqrt X H^2,XH))\). The split octic labels can be grouped similarly with their full trace tuples; in general there are more than \(O(\sqrt X)\) such tuples.

There is a separate theoretical bound that works even without grouping when a marker has the form \(uR_h+v\) over \(\mathbb F_p\), with \(R_{h+1}=R_h P(h)/Q(h)\), fixed-degree polynomials \(P,Q\), and unit denominators on the offset interval. This includes the above split recurrences after absorbing fixed powers. Fix power-of-two block size \(B\asymp H^{1/4}\), and compute all block-start \(R_t\)'s by fast univariate evaluation of the length-\(B\) products of \(P\) and \(Q\) and then a prefix scan. The full-block marker product at \((t,R_t)\) is the evaluation of
\[
 F_B(t,r)=\prod_{0\le j<B}
 \left(u r\prod_{i<j}P(t+i)+v\prod_{i<j}Q(t+i)\right).
\]
The omitted denominators are all units. Its degree box is \(O(B^2)\) by \(O(B)\), and balanced multiplication costs \(\widetilde O(B^3)\): a node of \(m\) factors has box size \(O(Bm^2)\) and each level has \(O(B/m)\) such nodes. Replace each \(t^{i_0+Bi_1}\) by a monomial in \((t,t^B)\), so in the three variables \((t,t^B,r)\) each degree is \(O(B)\). [Kedlaya–Umans multipoint evaluation](https://authors.library.caltech.edu/records/m9qjm-tht77) now tests all blocks in \(O_\lambda((B^3+H/B)X^\lambda)\) bit operations per prime. Bisect only blocks with a zero product; at each depth the number of tested children is at most twice the true scalar hit count at that prime. Recompute their start ratios by univariate evaluation of the corresponding half-block products. Polynomial construction costs form a geometric sum and the depth factor is absorbed into \(X^\lambda\). A final direct prefix lift gives total \(O_\lambda(X^{1+\lambda}H^{3/4}+ZX^\lambda)\) across the prime dyad. This is a theoretical running time, not an implementation claim for the reference checker.

[The split-anchor reference](../checks/factorial_split_anchor_census.js) implements the grouped modular path and direct prefix lifts (with a primewise scalar loop for the octic markers). In \([1{,}200{,}000,2{,}400{,}000]\), through 512 offsets on either side, the four lower anchors \(1/3,1/4,1/8,3/8\) gave 170, 134, 76 and 93 necessary-marker candidates on their respective prime classes. They contained 54, 57, 25 and 18 actual \(\pm1\) tame contacts. Including reflections, all 946 direct factorial queries gave no \(\pm1\) lifts. The program also reproduces the smaller dyad \([500{,}000,1{,}000{,}000]\) through 256 offsets. These are eight local strips per appropriate split family, not a full prime-dyad square-divisor census.
