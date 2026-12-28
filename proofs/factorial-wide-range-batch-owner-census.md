# Wide-range exact factorial prime-power census by flagged remainder trees

28 December 2026. AI-assisted research note; no priority claim.

This is a deterministic algorithm for actual integer shifted factorial values, not a rarity bound or a solution of #1102. It complements the [sublinear per-prime census](factorial-sublinear-square-owner-census.md) (which is faster when P is near N).

## Theorem

Fix a nonzero integer polynomial f and e>=1. Enumerate all (n,p), 1<=n<=N, p<=P prime, n!+f(n) nonzero, with p^e | n!+f(n). Optionally return only exact depth e. There is a deterministic bit algorithm with time soft-O_{f,e}(N²+P) and space soft-O_{f,e}(N²+P); logs of P,N suppressed in the tilde. No primality oracle or factorization of shifted factorials is required. The same proof handles arbitrary supplied prime-power moduli with total input bitlength B instead of P and arbitrary nonzero integer leaves with total bitlength L instead of N²; with one requested prime-power modulus per underlying prime. For multiple requested depths, flag the minimum exponent and test the other depths at surviving leaves, allowing for their input and output cost. For the factorial theorem, if desired restrict prime range p>n at output or prefilter a known interval.

## Proof

Take A_n=|n!+f(n)|, omitting zero rows (reported separately if needed). For fixed f, sum of bitlengths L=O_f(N² log(2N)). Construct all A_n sequentially by multiplying factorial by n and adding f(n). Schoolbook multiplication by an O(log N)-bit integer has bit complexity soft-O(current factorial bitlength), hence total soft-O_f(L).

Construct a balanced binary product tree of A_n. Each node v has exact positive integer T_v = product of leaves in its subtree. At each level, sum of log T_v <= sum log A_n <= L, since nodes are disjoint. Counting the bitlength of T_v=1 as one bit adds O(N) per level, harmless. Quasi-linear integer multiplication and division give soft-O(L) construction and storage of whole tree (O(L log N) bits without tilde). Sieve all primes p<=P deterministically in soft-O(P) bit operations and create p^e (total bitlength O_e(P log P) trivially, O_e(P) by Chebyshev).

Standard batch remainder lemma: to evaluate integer T modulo pairwise coprime moduli m_i, build the balanced product tree of m_i, reduce T first modulo its root, then pass the remainders down. Time soft-O(bitlen(T)+sum bitlen(m_i)); no assumption on T or on moduli being prime is needed, and even coprimality is not needed for remainder propagation. Use fast integer multiplication/division. This is standard product/remainder tree machinery.

Root test: evaluate T_root mod p^e for every supplied prime and flag exactly zeros. Every actual hit at a leaf must flag at every ancestor, because if p^e divides a leaf then it divides each ancestor product.

Recursive refinement: at a flagged node v with list S_v={p whose p^e flag survived there}, evaluate each child product T_w modulo p^e for every p in S_v using a batch remainder tree. Keep only zero results as S_w. Disjoint subtrees can both flag (and p can duplicate); retain both. A node can flag solely because p-adic valuation from multiple different leaves adds to >=e; this is harmless, and such false aggregate hits die before leaf output unless a genuine leaf is separately present. Conversely any genuine hit necessarily follows a flagged path. At a leaf, zero remainder is exactly the requested condition, so all and only such pairs output.

Weighted complexity bound: for every node v, p^e | T_v for all p in S_v, with S_v containing distinct primes. Their product divides T_v, so sum_{p in S_v} log(p^e) <= log T_v. Consequently at each depth, total bitlength of the lists is O(L) (rounding adds only a factor since each modulus >=2), regardless of duplicated primes across nodes. For testing both children this increases by at most 2. Total child-product bitlength at each depth is O(L), as before. The batch remainder lemma thus costs soft-O(L) per level, and O(log N) levels still soft-O(L). Root cost soft-O(L+P). Exact depth e can be certified at leaves by an extra batch remainder tree with p^(e+1) moduli on each already flagged prime list; total bitlength only constant-factor larger, and retain p^e divisibility with p^(e+1) nondivisibility. This proves time/space soft-O_{f,e}(L+P).

For raw integer leaves and arbitrary fixed depth prime lists, substitute their total bitlengths L and B. All arithmetic exact. The algorithm may be faster than per-prime O_f,e(N^(3/4+epsilon)(log p)^(1+epsilon)) aggregation for P much larger than N^(5/4) and in particular near-linear in the searched prime ceiling P for P>=N². It is worse for P around N, so the two methods complement one another.

## Memory trade-offs

If prime total bitlength P dominates row-product bitlength L, partition primes into batches of bitlength O(L) (or one huge individual prime), and run the root/refinement for each batch independently while reusing exact row products. Number batches O(P/L+1) and each costs soft-O(L), preserving soft-O(L+P) time with soft-O(L) additional working memory. More generally partition rows into blocks of total bitlength at most M (assuming M covers a single leaf), prime lists into blocks similarly. Test each block-pair separately with the same proof; cost soft-O(L+P+LP/M) and working storage soft-O(M), plus output/streaming sieve and factorial generation. If P huge and memory limited, this is a meaningful practical tradeoff but not free.

Multiple fixed shifts: take leaves (n,f_i) over all i (nonzero rows only), bitlength L=sum_{n,i} bitlen(n!+f_i(n)); one common prime list yields same soft-O(L+P) and exact output. This can be useful for batch actual owner census but no asymptotic squarefree proof.

## Attribution

The method fundamentally uses standard product/remainder trees (Bernstein / von zur Gathen-Gerhard). It differs from the prior #1073 author's primorial block gcd approach in its simultaneous all-row recursive flagging with exact valuation-weighted incidence bound. We make no novelty claim for product/remainder trees or their standard arithmetic complexity. It complements Harvey-style accumulating remainder trees and the KU-based per-prime census but is not a theorem of owner rarity.

## Exact validation

The [reference checker](../checks/factorial-wide-range-batch-census.js) passed 48 signed polynomial/depth cases against direct enumeration. It discarded 1,052 split aggregate flags correctly, including an explicit split 15·35 with p=5,e=2 and a zero row. The checker uses ordinary BigInt arithmetic; it is not an implementation of the asymptotic fast multiplication benchmark.
