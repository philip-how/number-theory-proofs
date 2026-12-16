# Covering congruences exclude whole rank cones in dyadic powers

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

Fix an integer \(K\ge1\). There is a modulus \(Q\) and a family of \(\gg_K X(\log\log X)^{K-1}/\log X\) squarefree odd \(n\in[X/2,X]\) with \(K\) prime factors such that, for **both** \(2^{2^sn}-1\) and \(2^{2^sn}+1\), simultaneously for every \(s\ge0\):

1. No prime \(p\) with \(v_p(2^{p-1}-1)=1\) divides the term to valuation two or higher.
2. If an odd prime divisor has order \(\operatorname{ord}_p(2)=2^i d\) with odd \(d>1\), then \(d\mid n\). Its residual cofactor \(a=(p-1)/(2^i d)\) cannot have the form \(2^u b\) with \(b\) odd and \(b\equiv1\bmod Q\). This holds for all sizes of \(p\) and \(a\).

For each fixed finite list of colors \(s\), the same family, minus a relative \(o(1)\) subset, also excludes every \(a\) in various growing sparse sets described below. The residual class restriction does not cover all primes, and the theorem does not prove that the terms are squarefree.

## A unit class of covering residues

The proof of [Filaseta, Finch and Kozek, Theorem 1, pp. 19–21](https://people.math.sc.edu/filaseta/papers/SierpinskiEtCoPapNew.pdf#page=19) constructs one CRT unit class \(k\equiv k_0\pmod Q\) and a fixed finite list of covering primes dividing \(Q\), such that for each \(1\le j\le K\) and \(v\ge1\), some covering prime divides \(k^{8j}2^v+1\). This is the covering part alone, before the authors find an additional prime divisor. It applies to every fixed \(K\); only existence of a primitive factor at the finitely many required indices is used.

Choose an odd prime \(\ell\nmid Q\). In the set \(\mathcal P\) of prime factors allowed for \(n\), impose \(r\equiv k_0^8\bmod Q\), \(r\equiv1\bmod\ell\), and require 2 not to be an \(\ell\)-th power modulo \(r\). Chebotarev gives a positive density of such primes. Indeed the maximal abelian subfield of \(\mathbb Q(\zeta_\ell,2^{1/\ell})\) is \(\mathbb Q(\zeta_\ell)\), from the semidirect-product Galois group and its commutator. Its intersection with \(\mathbb Q(\zeta_Q)\) is therefore trivial. In the first field use a nonidentity element fixing \(\zeta_\ell\). Exclude \(\ell\) and the finitely many covering primes themselves. Each \(r\in\mathcal P\) then has \(\ell\mid\operatorname{ord}_r(2)\).

Let \(n\) be a product of \(K\) distinct primes from \(\mathcal P\). None of its prime factors can divide the two signed powers, since their orders would require \(\ell\mid 2^{s+1}n\). At any other odd prime divisor, the order divides \(2^{s+1}n\) and the valuation of the signed power is the base-2 Fermat-quotient valuation plus \(v_p(2^{s+1}n)\), which here is zero in the second summand. This follows directly from lifting the exponent in \(2^{2^{s+1}n}-1\) and using that the two opposite signs are coprime at odd primes. This proves assertion 1.

For a nontrivial odd part \(d\mid n\), write \(j\ge1\) for its number of prime factors; \(d\equiv k_0^{8j}\pmod Q\). If \(a=2^u b\) with \(b\equiv1\pmod Q\), then \(p=2^{i+u}bd+1\) has a fixed covering prime divisor when \(i+u\ge1\). If \(i+u=0\), it is even and greater than two. In the former case it is composite once each prime factor of \(n\) is larger than the covering primes. This proves assertion 2. It also rules out any \(b\equiv k_0^{8t}\bmod Q\) if the same covering construction includes all indices \(j+t\) at issue.

## Additional sparse residuals on the same rows

Fix \(0<\delta<1\), put \(Y=\exp((\log X)^{1-\delta})\) and \(U=X^{1/(3K)}\). Choose \(K-1\) distinct primes from \(\mathcal P\cap[Y,U]\), multiply them to get \(A\), and choose one further prime \(T\in\mathcal P\cap(X/(2A),X/A]\). For \(K=1\), take \(A=1\). Chebotarev and partial summation give reciprocal mass \(\asymp\log\log X\) for the small primes and uniformly \(\gg X/(A\log X)\) choices for \(T\), producing the stated count. The largest factor is uniquely distinguished, and ordering the small factors multiplies counts by at most a fixed factorial.

Write \(g(a)=\prod_{q\mid a,\ q>2}(1+1/(q-2))\). For a fixed \(a\) and \(i\), any nonseed order gives a potential prime \(2^i a d+1\). When \(d\) contains \(T\), fixing all small factors leaves a pair of linear prime conditions on \(T\): \(T\) and \(CT+1\). The usual upper-bound two-linear-form sieve gives \(\ll g(a)X/(A\log^2 X)\) such \(T\). Indeed at primes not dividing \(C\) the two roots are distinct, at primes dividing \(C\) only one root is removed, and the extra odd prime factors of \(C\) not dividing \(a\) belong to the fixed number of already chosen primes, all at least \(Y\). If the local obstruction at 2 makes the pair impossible, the bound is immediate. The estimate is uniform in \(i\) since multiplying \(C\) by powers of 2 does not change its odd prime divisors.

When \(d\) uses only small factors, fix all except one selected \(r\mid d\). Apply the same pair sieve in each dyadic block \(R<r\le 2R\), and weight by \(1/r\), since the number of possible \(T\) is \(\ll X/(A\log X)\). The sum of the weighted sieve bounds is \(\ll g(a)/\log Y\), by summing \(1/\log^2 R\) over the dyadic blocks. The other small factors contribute harmonically. Summing the fixed number of rank choices, the relative cost per \(a,i\) is at most
\[
 O_K\big(g(a)/\log X+g(a)/(\log Y\,\log\log X)\big),
\]
with the second summand omitted for \(K=1\).

Consequently any set of residuals with \(\sum_a g(a)=o((\log X)^{1-\delta})\) can be excluded for every rank and every fixed finite color list simultaneously. Examples, for suitable \(\delta>0\), are all perfect \(h\)-th powers up to \((\log X)^{h-\epsilon}\), and all residuals supported on \(t\) fixed primes up to \(\exp((\log X)^{1/t-\epsilon})\). A growing list also works if its total number of distinct relevant order valuations \(i\), multiplied by the weighted residual count, is \(o((\log X)^{1-\delta})\). These sparse exclusions and the all-size covering cone hold on the same ordinary-square-free rows. The unrestricted residuals and possible seed squares remain.
