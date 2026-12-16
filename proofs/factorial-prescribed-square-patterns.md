# Prescribing square divisors across consecutive factorials

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

For any assignment of “squarefree” and “nonsquarefree” to the \(K\) indices \(K+1,\ldots,2K\), there is a positive **squarefree** integer \(c\) with
\[
 \log c\le (16/3+o(1))K\log K
\]
such that \(n!+c\) follows the assignment. On each nonsquarefree row there is exactly one prime whose square divides \(n!+c\), it occurs to valuation exactly two, and these primes can be different on every nonsquarefree row. The height bound is uniform in the assignment. This is a finite construction; \(c\) can depend on the block and does not answer the fixed-shift question.

## Choosing independent witnesses

Put \(P=K^2(\log K)^2\). For each index \(i\) marked nonsquarefree, choose an unused prime \(p_i\in[P,2P]\) with \(p_i\nmid i!-j!\) for every other index \(j\) in the block. Indeed \(p_i>2K\), so the condition for each \(j\) is equivalent to avoiding prime divisors of \(\max(i,j)!/\min(i,j)!-1\). The sum of the logarithms of those positive integers over \(j\ne i\) is \(O(K^2\log K)\). At most \(O(K^2\log K/\log P)=O(K^2)\) primes in the interval are forbidden, whereas the prime number theorem supplies \(\gg K^2\log K\) primes. Greedy choices are therefore possible. Write \(q=\prod_i p_i^2\) over the marked indices and choose a single residue \(c\equiv a\bmod q\) with \(a\equiv-i!\bmod p_i^2\). The empty product is one.

Let \(u>4/3\) be fixed and take \(C=\max(2(2K)!,\lceil q^u\rceil)\); restrict \(C<c\le 2C\). The quantities required to be squarefree are \(c\) itself, \(j!+c\) at an unmarked row, and \((i!+c)/p_i^2\) at a marked row. Each runs through a unit residue class of modulus \(q\) or \(q_i=q/p_i^2\), on an interval of length \(C\) or \(C/p_i^2\), respectively. The unit assertion for marked rows uses \(p_j\nmid i!-j!\) at each other marked \(j\); for \(c\) it uses \(p_i>2K\). Each sequence has \(L+O(1)\) terms, where \(L=C/q\).

## Simultaneously removing all unwanted squares

For a single one of these \(K+1\) forms with modulus \(m\) and interval scale \(V\), the number of squarefree values is
\[
 L\prod_{\ell\nmid m}(1-\ell^{-2}) + o(L/K),
\]
uniformly in the form and the assignment. Here and below \(\ell\) runs over primes. Use the squarefree progression estimate with a fixed power saving at both endpoints: [Mangerel, Remark 1.7 and §6.1](https://doi.org/10.1017/fms.2021.67), for all sufficiently smooth moduli \(m\le V^{3/4-\epsilon}\). For the divided forms, \(q_i\le (C/p_i^2)^{1/u}\). Both endpoints are comparable to \(V\), all scales \(V\) grow exponentially in \(K\log K\), and every prime factor of \(m\) is \(K^{2+o(1)}\). Thus a fixed positive \(\epsilon\) and sufficiently small fixed smoothness parameter work uniformly. Very small moduli, including \(m=1\), are also covered by the elementary squarefree progression estimate. The coprime squarefree main term follows by Möbius inversion with error \(O(2^{\omega(m)}\sqrt V)\) before division by \(\varphi(m)\); this is negligible on the same scale.

For every prime \(\ell\le K/2\), one has \(\ell^2\mid j!\) for all rows, and none of the dividing \(p_i\) or moduli is divisible by \(\ell\). Thus avoiding \(\ell^2\) is the same condition in every form: \(\ell^2\nmid c\). Exact inclusion–exclusion puts the number of shifts surviving these small primes at
\[
 L\prod_{\ell\le K/2}(1-\ell^{-2}) + O(2^{\pi(K/2)})
   =L\prod_{\ell\le K/2}(1-\ell^{-2})+o(L/K).
\]
For a single form, the excess of this count over the fully squarefree count is at most \(L\sum_{\ell>K/2}\ell^{-2}+o(L/K)\). The union of failures in all forms therefore has size \(o(L)\), since \(K\sum_{\ell>K/2}\ell^{-2}\ll1/\log K\). Finally reject \(p_i\mid(i!+c)/p_i^2\) at each marked row: as \(p_i\nmid q_i\), this costs at most \(L\sum_i p_i^{-1}+O(K)=o(L)\). The proportion of the CRT progression giving precisely the required valuations is consequently \(6/\pi^2+o(1)\).

Since \(\log q\le (4+o(1))K\log K\) and \(\log((2K)!)=(2+o(1))K\log K\), the construction gives a height coefficient \(4u\) for every fixed \(u>4/3\). Taking the limit superior yields the stated \(16/3\).

The same argument prescribes any fixed bounded valuations \(e_i\ge2\) at the selected witnesses, using \(q=\prod_i p_i^{e_i}\) and divided forms \((i!+c)/p_i^{e_i}\). The corresponding bound is \(\log c \le \max(2K,(8/3)\sum_i e_i)\log K + o(K\log K)\).

## A longer block when only nonsquarefreeness is required

If every row is marked and other square divisors are allowed, there is no need to exclude \(p_i\mid i!-j!\). Simply take distinct primes in \([B K\log K,2B K\log K]\) with a sufficiently large fixed \(B\). Then \(\log q\le(2+o(1))K\log K\), and the same squarefree progression estimate applied to \(c\) alone gives a positive squarefree shift \(c\le\exp((8/3+o(1))K\log K)\). In particular a budget \(H\) allows a consecutive block of length \((3/8-o(1))\log H/\log\log H\) made entirely nonsquarefree by a single squarefree shift at most \(H\).

## Several offsets at once

Let \(B\) be a fixed finite set of integers, with \(\nu_B(\ell)=|\{b\bmod\ell^2:b\in B\}|<\ell^2\) for every prime \(\ell\). There is a common \(c\) for which all \(c+b\) are squarefree and all \(K|B|\) entries \(n!+c+b\) follow an arbitrary prescribed binary pattern, with exactly one squared prime to valuation two at each designated nonsquarefree entry. The witness primes are distinct. The uniform bound is \(\log c\le ((16/3)|B|+o(1))K\log K\). For instance \(B=\{-1,0,1\}\) makes the two neighboring translates available simultaneously, and one can omit the factorial pattern for \(b=0\) if only \(c\) itself is required to be squarefree.

Choose the witness for a bad entry \(n!+c+b\) to avoid dividing the difference between its constant \(n!+b\) and any other constant in the factorial table or in \(B\) itself. All these constants are distinct for large \(K\). There are \(O_B(K)\) differences of logarithmic size \(O_B(K\log K)\); the same prime pool is therefore sufficient. Apply the one-form sieve to \(c+b\), to all good entries, and to the divided bad entries. Every marginal small-prime condition for an entry with offset \(b\) is exactly \(\ell^2\nmid c+b\) for \(\ell\le K/2\). The intersection of all the small conditions has density \(\prod_{\ell\le K/2}(1-\nu_B(\ell)/\ell^2)\) in the progression, with an inclusion–exclusion error at most \((1+|B|)^{\pi(K/2)}\). A failure of a marginal condition at a large prime within this intersection is bounded by the difference between *its own* small-sieved and fully sieved counts. Summing those differences over \(O_B(K)\) forms, and excluding higher valuations on the marked witnesses, still costs \(o(L)\). The limiting fraction is the positive convergent product \(\prod_\ell (1-\nu_B(\ell)/\ell^2)\).
