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
